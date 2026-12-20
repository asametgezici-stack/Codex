"use client";

import React, { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  doc,
  getCountFromServer,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  Award,
  BookMarked,
  BookOpen,
  Check,
  Compass,
  Eye,
  Feather,
  Film,
  Flame,
  Heart,
  HeartHandshake,
  ImagePlus,
  Layers,
  Lock,
  MessageSquare,
  Plus,
  Send,
  Share2,
  Sparkles,
  Trash2,
  Trophy,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { StoryCard } from "./StoryCard";
import { isPioneerMember, parseTimestampMs } from "@/lib/auth-helpers";
import {
  formatCompactNumber,
  formatRelativeTr,
  sanitizeCoverUrl,
} from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { Discussion, Story } from "@/lib/types";

type ProfileTabKey =
  | "stories"
  | "boards"
  | "discussions"
  | "collections"
  | "subscriptions"
  | "achievements";

interface PublicSubscriptionItem {
  writerId: string;
  writerName: string;
  writerPic: string;
  subscribedAtMs: number;
  expiryMs: number;
}

interface BoardPost {
  id: string;
  content: string;
  imageUrl?: string;
  likes?: string[];
  createdAt: string;
  createdMs: number;
}

interface TeaserItem {
  id: string;
  storyId: string;
  storyTitle: string;
  teaserText: string;
  backgroundImageUrl: string;
  gradientColors: string[];
  likesCount: number;
  viewsCount: number;
}

interface BoardCommentItem {
  id: string;
  userId: string;
  userName: string;
  userPic: string;
  text: string;
}

interface CollectionItem {
  id: string;
  title: string;
  isPublic: boolean;
  count: number;
  source: "reading_lists" | "legacy";
}

function StoryDnaRadarSvg({
  items,
  translateGenre,
  ariaLabel,
}: {
  items: Array<{ genre: string; count: number; pct: number }>;
  translateGenre: (g: string) => string;
  ariaLabel: string;
}) {
  const n = items.length;
  if (n < 3) return null;
  const size = 250;
  const cx = size / 2;
  const cy = size / 2;
  const radius = 78;
  const maxVal = Math.max(...items.map((x) => x.count), 1);

  const pointAt = (idx: number, ratio: number) => {
    const angle = (Math.PI * 2 * idx) / n - Math.PI / 2;
    return {
      x: cx + Math.cos(angle) * radius * ratio,
      y: cy + Math.sin(angle) * radius * ratio,
    };
  };

  const ringPolygons = [0.25, 0.5, 0.75, 1].map((r) =>
    items
      .map((_, i) => {
        const p = pointAt(i, r);
        return `${p.x.toFixed(1)},${p.y.toFixed(1)}`;
      })
      .join(" ")
  );

  const dataPoints = items.map((item, i) =>
    pointAt(i, Math.max(0.14, item.count / maxVal))
  );
  const dataPolygon = dataPoints
    .map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`)
    .join(" ");

  return (
    <svg
      viewBox={`0 0 ${size} ${size}`}
      className="w-full max-w-[260px] mx-auto h-auto select-none"
      role="img"
      aria-label={ariaLabel}
    >
      {ringPolygons.map((pts, idx) => (
        <polygon
          key={idx}
          points={pts}
          fill="none"
          stroke="currentColor"
          strokeOpacity={idx === 3 ? 0.22 : 0.12}
          strokeWidth={1}
        />
      ))}
      {items.map((_, i) => {
        const edge = pointAt(i, 1);
        return (
          <line
            key={i}
            x1={cx}
            y1={cy}
            x2={edge.x}
            y2={edge.y}
            stroke="currentColor"
            strokeOpacity={0.14}
            strokeWidth={1}
          />
        );
      })}
      <polygon
        points={dataPolygon}
        fill="rgba(15, 118, 110, 0.24)"
        stroke="#0F766E"
        strokeWidth={2}
        strokeLinejoin="round"
      />
      {dataPoints.map((p, i) => (
        <circle
          key={i}
          cx={p.x}
          cy={p.y}
          r={3.5}
          fill="#E84A27"
          stroke="var(--surface-card)"
          strokeWidth={1.5}
        />
      ))}
      {items.map((item, i) => {
        const lbl = pointAt(i, 1.24);
        const rawText = translateGenre(item.genre);
        const shortText =
          rawText.length > 13 ? `${rawText.slice(0, 12)}…` : rawText;
        const anchor =
          Math.abs(lbl.x - cx) < 12
            ? "middle"
            : lbl.x > cx
              ? "start"
              : "end";
        return (
          <text
            key={item.genre}
            x={lbl.x}
            y={lbl.y}
            textAnchor={anchor}
            dominantBaseline="middle"
            className="fill-current text-[9.5px] font-bold opacity-85"
          >
            {shortText}
          </text>
        );
      })}
    </svg>
  );
}

interface ReaderLevelDef {
  level: number;
  nameKey: string;
  defaultName: string;
  requiredXp: number;
  color: string;
}

const READER_LEVELS: ReaderLevelDef[] = [
  { level: 1, nameKey: "webRankRookie", defaultName: "Novice", requiredXp: 0, color: "#9E9E9E" },
  { level: 2, nameKey: "webRankReader", defaultName: "Reader", requiredXp: 100, color: "#8D6E63" },
  { level: 3, nameKey: "webRankBookworm", defaultName: "Bookworm", requiredXp: 500, color: "#66BB6A" },
  { level: 4, nameKey: "webRankScholar", defaultName: "Scholar", requiredXp: 1500, color: "#42A5F5" },
  { level: 5, nameKey: "webRankSilver", defaultName: "Silver", requiredXp: 3000, color: "#B0BEC5" },
  { level: 6, nameKey: "webRankGold", defaultName: "Gold", requiredXp: 6000, color: "#FFD54F" },
  { level: 7, nameKey: "webRankPlatinum", defaultName: "Platinum", requiredXp: 12000, color: "#80DEEA" },
  { level: 8, nameKey: "webRankDiamond", defaultName: "Diamond", requiredXp: 25000, color: "#B388FF" },
  { level: 9, nameKey: "webRankLegend", defaultName: "Legend", requiredXp: 50000, color: "#FF8A65" },
  { level: 10, nameKey: "webRankMythic", defaultName: "Mythic", requiredXp: 100000, color: "#E040FB" },
];

interface BadgeComputed {
  id: string;
  name: string;
  description: string;
  level: number;
  current: number;
  target: number;
  progress: number;
  isMax: boolean;
}

function buildBadge(
  id: string,
  name: string,
  description: string,
  currentValue: number,
  thresholds: number[]
): BadgeComputed {
  let level = 0;
  let nextTarget = thresholds[0];
  for (let i = 0; i < thresholds.length; i++) {
    if (currentValue >= thresholds[i]) {
      level = i + 1;
      nextTarget = i + 1 < thresholds.length ? thresholds[i + 1] : thresholds[thresholds.length - 1];
    } else {
      nextTarget = thresholds[i];
      break;
    }
  }
  let progress = 0;
  if (level === thresholds.length || currentValue >= thresholds[thresholds.length - 1]) {
    progress = 1;
  } else {
    const prev = level > 0 ? thresholds[level - 1] : 0;
    const range = Math.max(1, nextTarget - prev);
    progress = Math.min(1, Math.max(0, (currentValue - prev) / range));
  }
  return {
    id,
    name,
    description,
    level,
    current: currentValue,
    target: nextTarget,
    progress,
    isMax: level === thresholds.length,
  };
}

const TIER_META: Record<
  number,
  { labelKey: string; defaultLabel: string; border: string; text: string }
> = {
  0: { labelKey: "webTierLocked", defaultLabel: "LOCKED", border: "border-border-subtle", text: "text-ink-muted" },
  1: { labelKey: "webTierBronze", defaultLabel: "BRONZE", border: "border-[#CD7F32]/60", text: "text-[#CD7F32]" },
  2: { labelKey: "webTierSilver", defaultLabel: "SILVER", border: "border-[#9EA7B3]/70", text: "text-[#9EA7B3]" },
  3: { labelKey: "webTierGold", defaultLabel: "GOLD", border: "border-[#E6B800]/70", text: "text-[#E6B800]" },
  4: { labelKey: "webTierDiamond", defaultLabel: "DIAMOND", border: "border-[#00B8D4]/70", text: "text-[#00B8D4]" },
};

interface Props {
  targetUid: string;
  stories: Story[];
  discussions: Discussion[];
  initialStats?: Record<string, unknown>;
  isFounder?: boolean;
  isFoundingAuthor?: boolean;
  foundingAuthorNumber?: number;
  joinIndex?: number;
  followersCount?: number;
  totalLikes?: number;
}

export function UserProfileExtraTabs({
  targetUid,
  stories,
  discussions,
  initialStats = {},
  isFounder = false,
  isFoundingAuthor = false,
  foundingAuthorNumber,
  joinIndex,
  followersCount = 0,
  totalLikes = 0,
}: Props) {
  const { user, profile: authProfile } = useAuth();
  const { locale, t } = useI18n();
  const isOwn = Boolean(user && user.uid === targetUid);

  const [activeTab, setActiveTab] = useState<ProfileTabKey>("stories");
  const [boards, setBoards] = useState<BoardPost[]>([]);
  const [teasers, setTeasers] = useState<TeaserItem[]>([]);
  const [collections, setCollections] = useState<CollectionItem[]>([]);
  const [copiedListId, setCopiedListId] = useState<string | null>(null);
  const [publicSubs, setPublicSubs] = useState<PublicSubscriptionItem[]>([]);
  const [liveStats, setLiveStats] = useState<Record<string, unknown>>(initialStats);
  const [liveFounder, setLiveFounder] = useState<boolean>(isFounder);
  const [liveFoundingAuthor, setLiveFoundingAuthor] = useState<boolean>(isFoundingAuthor);
  const [liveFoundingNumber, setLiveFoundingNumber] = useState<number | undefined>(
    foundingAuthorNumber
  );
  const [liveJoinIndex, setLiveJoinIndex] = useState<number | undefined>(joinIndex);
  const [liveTopXp, setLiveTopXp] = useState<number>(0);
  const [liveReadGenres, setLiveReadGenres] = useState<string[]>([]);
  const [liveLibraryMetrics, setLiveLibraryMetrics] = useState<{
    savedCount: number;
    booksRead: number;
    chaptersRead: number;
  } | null>(null);
  const [liveReadingDaysCount, setLiveReadingDaysCount] = useState<number>(0);
  const [globalRankInfo, setGlobalRankInfo] = useState<{
    rank: number | null;
    topPercent: number | null;
    loading: boolean;
  }>({ rank: null, topPercent: null, loading: true });

  // Boards state
  const [boardDraft, setBoardDraft] = useState("");
  const [boardImageFile, setBoardImageFile] = useState<File | null>(null);
  const [boardImagePreview, setBoardImagePreview] = useState("");
  const [postingBoard, setPostingBoard] = useState(false);

  // Collections create modal state
  const [newListOpen, setNewListOpen] = useState(false);
  const [newListTitle, setNewListTitle] = useState("");
  const [newListPublic, setNewListPublic] = useState(true);
  const [savingList, setSavingList] = useState(false);

  // Interactive Board Lightbox Modal state
  const [activeBoard, setActiveBoard] = useState<BoardPost | null>(null);
  const [boardComments, setBoardComments] = useState<BoardCommentItem[]>([]);
  const [boardCommentDraft, setBoardCommentDraft] = useState("");
  const [sendingBoardComment, setSendingBoardComment] = useState(false);

  const loadedTabsRef = useRef<Set<string>>(new Set());

  // Lazy-load secondary profile tabs strictly on demand (cuts 240-600 eager reads -> 0 on default Stories tab!)
  useEffect(() => {
    if (activeTab === "stories" || activeTab === "discussions") return;
    const key = `${targetUid}:${activeTab}:${isOwn ? "own" : "pub"}`;
    if (loadedTabsRef.current.has(key)) return;
    loadedTabsRef.current.add(key);
    let cancelled = false;

    const loadPublicLists =
      activeTab === "collections"
        ? getDocs(
            isOwn
              ? query(
                  collection(db, "reading_lists"),
                  where("creatorId", "==", targetUid),
                  limit(40)
                )
              : query(
                  collection(db, "reading_lists"),
                  where("creatorId", "==", targetUid),
                  where("isPublic", "==", true),
                  limit(40)
                )
          ).catch(() => null)
        : Promise.resolve(null);

    const loadTeasers =
      activeTab === "boards"
        ? getDocs(
            query(
              collection(db, "story_teasers"),
              where("authorId", "==", targetUid),
              orderBy("createdAt", "desc"),
              limit(20)
            )
          ).catch(() =>
            getDocs(
              query(
                collection(db, "story_teasers"),
                where("authorId", "==", targetUid),
                limit(20)
              )
            ).catch(() => null)
          )
        : Promise.resolve(null);

    const loadSubs =
      activeTab === "subscriptions"
        ? getDocs(
            query(
              collection(db, "users", targetUid, "activeSubscriptions"),
              orderBy("subscribedAt", "desc"),
              limit(60)
            )
          ).catch(() => null)
        : Promise.resolve(null);

    Promise.all([loadSubs, loadPublicLists, loadTeasers]).then(
      async ([subsSnap, listsSnap, teasersSnap]) => {
        if (cancelled) return;

        if (listsSnap) {
          const fromReadingLists: CollectionItem[] = listsSnap.docs.map((d) => {
            const data = d.data() as Record<string, unknown>;
            return {
              id: d.id,
              title: String(data.name || data.title || ""),
              isPublic: data.isPublic !== false,
              count: Array.isArray(data.storyIds) ? data.storyIds.length : 0,
              source: "reading_lists",
            };
          });
          setCollections((prev) => {
            const legacyOnly = prev.filter(
              (p) =>
                p.source === "legacy" &&
                !fromReadingLists.some((rl) => rl.id === p.id)
            );
            return [...fromReadingLists, ...legacyOnly];
          });
        }

        if (teasersSnap) {
          const rows: TeaserItem[] = teasersSnap.docs.map((d) => {
            const data = d.data() as Record<string, unknown>;
            const grad = Array.isArray(data.gradientColors)
              ? data.gradientColors.map(String).filter(Boolean)
              : [];
            return {
              id: d.id,
              storyId: String(data.storyId || ""),
              storyTitle: String(data.storyTitle || ""),
              teaserText: String(data.teaserText || data.description || ""),
              backgroundImageUrl: sanitizeCoverUrl(data.backgroundImageUrl),
              gradientColors: grad.length >= 2 ? grad : ["#141413", "#E84A27"],
              likesCount: Number(data.likesCount || 0) || 0,
              viewsCount: Number(data.viewsCount || 0) || 0,
            };
          });
          setTeasers(rows);
        }

        if (subsSnap) {
          const nowMs = Date.now();
          const rows = await Promise.all(
            subsSnap.docs.map(async (d) => {
              const data = d.data();
              const expiryMs = parseTimestampMs(data.expiryDate);
              if (expiryMs === null || expiryMs <= nowMs) return null;
              const writerId = String(data.writerId || d.id).trim();
              let writerName = String(data.writerName || "").trim();
              let writerPic = sanitizeCoverUrl(data.writerPic);
              if (!writerName) {
                try {
                  const statsSnap = await getDoc(doc(db, "user_stats", writerId));
                  if (statsSnap.exists()) {
                    writerName = String(
                      statsSnap.data()?.name || statsSnap.data()?.username || ""
                    ).trim();
                    if (!writerPic) {
                      writerPic = sanitizeCoverUrl(statsSnap.data()?.profilePic);
                    }
                  }
                } catch {}
              }
              return {
                writerId,
                writerName: writerName || "Codex Author",
                writerPic,
                subscribedAtMs:
                  parseTimestampMs(data.firstSubscribedAt ?? data.subscribedAt) || 0,
                expiryMs,
              } as PublicSubscriptionItem;
            })
          );
          if (!cancelled) {
            setPublicSubs(rows.filter((r): r is PublicSubscriptionItem => r !== null));
          }
        }
      }
    );

    return () => {
      cancelled = true;
    };
  }, [targetUid, isOwn, activeTab]);

  useEffect(() => {
    if (!user) return;
    if (activeTab !== "boards" && activeTab !== "collections" && activeTab !== "achievements") {
      return;
    }
    const authKey = `auth:${targetUid}:${activeTab}`;
    if (loadedTabsRef.current.has(authKey)) return;
    loadedTabsRef.current.add(authKey);
    let cancelled = false;

    Promise.all([
      activeTab === "boards"
        ? getDocs(query(collection(db, "users", targetUid, "boards"), limit(40))).catch(() => null)
        : Promise.resolve(null),
      activeTab === "collections"
        ? getDocs(
            isOwn
              ? query(collection(db, "users", targetUid, "collections"), limit(30))
              : query(
                  collection(db, "users", targetUid, "collections"),
                  where("isPublic", "==", true),
                  limit(30)
                )
          ).catch(() => null)
        : Promise.resolve(null),
      activeTab === "achievements"
        ? getDoc(doc(db, "users", targetUid)).catch(() => null)
        : Promise.resolve(null),
      activeTab === "achievements" && isOwn
        ? getDocs(query(collection(db, "users", targetUid, "library"), limit(250))).catch(() => null)
        : Promise.resolve(null),
      activeTab === "achievements" && isOwn
        ? getCountFromServer(
            collection(db, "users", targetUid, "reading_days")
          ).catch(() => null)
        : Promise.resolve(null),
    ]).then(([bSnap, legacyColSnap, uSnap, libSnap, readingDaysSnap]) => {
      if (cancelled) return;
      if (bSnap) {
        const mappedBoards: BoardPost[] = bSnap.docs
          .map((d) => {
            const data = d.data() as Record<string, unknown>;
            const ms = parseTimestampMs(data.uploadedAt ?? data.createdAt) || 0;
            return {
              id: d.id,
              content: String(data.description || data.content || data.message || ""),
              imageUrl: sanitizeCoverUrl(data.imageUrl || data.photoUrl),
              likes: Array.isArray(data.likes) ? data.likes.map(String) : [],
              createdMs: ms,
              createdAt: ms > 0 ? new Date(ms).toISOString() : "",
            };
          })
          .sort((a, b) => b.createdMs - a.createdMs);
        setBoards(mappedBoards);
      }
      if (legacyColSnap && !legacyColSnap.empty) {
        const legacyItems: CollectionItem[] = legacyColSnap.docs.map((d) => ({
          id: d.id,
          title: String(d.data().title || d.data().name || ""),
          isPublic: d.data().isPublic !== false,
          count: Array.isArray(d.data().storyIds) ? d.data().storyIds.length : 0,
          source: "legacy",
        }));
        setCollections((prev) => {
          const existingIds = new Set(prev.map((x) => x.id));
          return [...prev, ...legacyItems.filter((li) => !existingIds.has(li.id))];
        });
      }
      if (uSnap && uSnap.exists()) {
        const uData = uSnap.data() as Record<string, unknown>;
        if (uData.stats && typeof uData.stats === "object") {
          setLiveStats(uData.stats as Record<string, unknown>);
        }
        if (uData.isFounder === true) {
          setLiveFounder(true);
        }
        if (uData.isFoundingAuthor === true) {
          setLiveFoundingAuthor(true);
        }
        if (typeof uData.foundingAuthorNumber === "number" && uData.foundingAuthorNumber > 0) {
          setLiveFoundingNumber(uData.foundingAuthorNumber);
        }
        if (typeof uData.joinIndex === "number" && uData.joinIndex > 0) {
          setLiveJoinIndex(uData.joinIndex);
        } else if (typeof uData.joinIndex === "string") {
          const parsed = Number.parseInt(uData.joinIndex, 10);
          if (Number.isFinite(parsed) && parsed > 0) setLiveJoinIndex(parsed);
        }
        const topXpVal = Number(uData.xp ?? 0) || 0;
        if (topXpVal > 0) setLiveTopXp(topXpVal);
        if (Array.isArray(uData.read_genres_list)) {
          setLiveReadGenres(
            uData.read_genres_list
              .map((g) => String(g || "").trim().toLowerCase())
              .filter(Boolean)
          );
        }
      }
      if (libSnap) {
        let savedCount = 0;
        let booksRead = 0;
        let chaptersRead = 0;
        libSnap.docs.forEach((d) => {
          const data = d.data() as Record<string, unknown>;
          const isSavedFlag = data.isSaved;
          const hasAddedAt = data.addedAt !== undefined && data.addedAt !== null;
          if (isSavedFlag === true || (isSavedFlag !== false && hasAddedAt)) {
            savedCount++;
          }
          const readChapters = Array.isArray(data.readChapters) ? data.readChapters : [];
          const hasRead =
            Boolean(data.lastReadAt) ||
            Boolean(data.lastChapterId) ||
            readChapters.length > 0 ||
            (Number(data.progress || 0) || 0) > 0;
          if (hasRead) {
            booksRead++;
            chaptersRead += readChapters.length > 0 ? readChapters.length : 1;
          }
        });
        setLiveLibraryMetrics({ savedCount, booksRead, chaptersRead });
      }
      if (readingDaysSnap) {
        setLiveReadingDaysCount(readingDaysSnap.data().count || 0);
      }
    });

    return () => {
      cancelled = true;
    };
  }, [user, targetUid, isOwn, activeTab]);

  const effectiveStats = useMemo(() => {
    const authStats =
      isOwn && authProfile?.stats && typeof authProfile.stats === "object"
        ? (authProfile.stats as Record<string, unknown>)
        : {};
    return { ...initialStats, ...liveStats, ...authStats };
  }, [initialStats, liveStats, isOwn, authProfile]);

  const numStat = (key: string): number => Number(effectiveStats[key] || 0) || 0;

  // Unified XP: max(top-level xp, stats.xp) — eliminates Mobile vs Web split-brain
  const xp = Math.max(
    liveTopXp,
    isOwn ? Number((authProfile as Record<string, unknown> | null)?.xp ?? 0) || 0 : 0,
    numStat("xp")
  );

  const [nowMs] = useState<number>(() => Date.now());
  // Real Global XP Ranking (matches Mobile _RankCard)
  useEffect(() => {
    let cancelled = false;
    if (xp <= 0) {
      const id = window.setTimeout(() => {
        if (!cancelled) {
          setGlobalRankInfo({ rank: null, topPercent: null, loading: false });
        }
      }, 0);
      return () => {
        cancelled = true;
        window.clearTimeout(id);
      };
    }

    const loadRank = async () => {
      if (user) {
        try {
          const [higherSnap, totalSnap] = await Promise.all([
            getCountFromServer(
              query(collection(db, "users"), where("stats.xp", ">", xp))
            ),
            getCountFromServer(
              query(collection(db, "users"), where("stats.xp", ">", 0))
            ),
          ]);
          if (cancelled) return;
          const computedRank = (higherSnap.data().count || 0) + 1;
          const totalRanked = Math.max(totalSnap.data().count || 1, computedRank);
          const pct = Math.max(1, Math.min(100, Math.ceil((computedRank / totalRanked) * 100)));
          setGlobalRankInfo({ rank: computedRank, topPercent: pct, loading: false });
          return;
        } catch {}
      }

      // Public fallback for signed-out guests via app_config/leaderboards
      try {
        const lbSnap = await getDoc(doc(db, "app_config", "leaderboards"));
        if (cancelled) return;
        const topXpRows = (lbSnap.data()?.topXp as Array<{ id?: string }> | undefined) || [];
        const idx = topXpRows.findIndex((r) => r.id === targetUid);
        if (idx >= 0) {
          setGlobalRankInfo({ rank: idx + 1, topPercent: null, loading: false });
          return;
        }
      } catch {}

      if (!cancelled) {
        setGlobalRankInfo({ rank: null, topPercent: null, loading: false });
      }
    };

    loadRank();
    return () => {
      cancelled = true;
    };
  }, [xp, user, targetUid]);

  const currentLevel = useMemo(() => {
    let cur = READER_LEVELS[0];
    for (const lvl of READER_LEVELS) {
      if (xp >= lvl.requiredXp) cur = lvl;
      else break;
    }
    return cur;
  }, [xp]);
  const nextLevel = useMemo(() => {
    const idx = READER_LEVELS.findIndex((l) => l.level === currentLevel.level);
    return idx >= 0 && idx < READER_LEVELS.length - 1 ? READER_LEVELS[idx + 1] : null;
  }, [currentLevel]);

  const xpProgress = useMemo(() => {
    if (!nextLevel) return 1;
    const span = Math.max(1, nextLevel.requiredXp - currentLevel.requiredXp);
    return Math.min(1, Math.max(0, (xp - currentLevel.requiredXp) / span));
  }, [xp, currentLevel, nextLevel]);

  const genreAffinityList = useMemo(() => {
    const raw = effectiveStats.genre_affinity;
    if (!raw || typeof raw !== "object") return [];
    const entries = Object.entries(raw as Record<string, unknown>)
      .map(([genre, val]) => ({ genre, count: Number(val || 0) || 0 }))
      .filter((item) => item.count > 0)
      .sort((a, b) => b.count - a.count)
      .slice(0, 6);
    const total = entries.reduce((sum, x) => sum + x.count, 0) || 1;
    return entries.map((e) => ({
      ...e,
      pct: Math.round((e.count / total) * 100),
    }));
  }, [effectiveStats]);

  // Real reconciled metrics shared identically by Stats Grid and all 14 Badges
  const realMetrics = useMemo(() => {
    const wordsRead = Math.max(0, Math.round(numStat("words")));
    const chaptersRead = Math.max(
      0,
      Math.round(numStat("chapters")),
      liveLibraryMetrics?.chaptersRead ?? 0
    );
    const worksPublished = Math.max(0, Math.round(numStat("works")), stories.length);
    const storiesWordTotal = stories.reduce(
      (sum, st) => sum + (Number(st.stats?.totalWords || 0) || 0),
      0
    );
    const writtenWords = Math.max(
      0,
      Math.round(numStat("written_words")),
      storiesWordTotal
    );
    const currentStreak = Math.max(0, Math.round(numStat("streak")));
    const maxStreak = Math.max(Math.round(numStat("max_streak")), currentStreak);
    const libraryCount = liveLibraryMetrics
      ? liveLibraryMetrics.savedCount
      : Math.max(0, Math.round(numStat("library_count")));
    const booksRead = Math.max(
      0,
      Math.round(numStat("books")),
      liveLibraryMetrics?.booksRead ?? 0
    );

    const distinctGenreSet = new Set<string>();
    const rawAffinity = effectiveStats.genre_affinity;
    if (rawAffinity && typeof rawAffinity === "object") {
      Object.entries(rawAffinity as Record<string, unknown>).forEach(([k, v]) => {
        if ((Number(v || 0) || 0) > 0 && k.trim()) {
          distinctGenreSet.add(k.trim().toLowerCase());
        }
      });
    }
    liveReadGenres.forEach((g) => distinctGenreSet.add(g));
    const distinctGenres = distinctGenreSet.size;

    const totalReadMins = Math.max(0, Math.round(numStat("total_read_minutes")));
    const daysActive = Math.max(
      Math.round(numStat("days_active")),
      liveReadingDaysCount,
      maxStreak,
      currentStreak,
      wordsRead > 0 || chaptersRead > 0 ? 1 : 0
    );
    const totalSales = Math.max(0, Math.round(numStat("total_sales")));
    const giftsSent = Math.max(0, Math.round(numStat("gifts_sent")));
    const sharesCount = Math.max(0, Math.round(numStat("shares_count")));

    const effectiveJoinIndex =
      liveJoinIndex ??
      joinIndex ??
      (isOwn
        ? Number((authProfile as Record<string, unknown> | null)?.joinIndex ?? 0) || undefined
        : undefined);
    const founderFlag = isPioneerMember({
      isFounder: liveFounder || isFounder || (isOwn && authProfile?.isFounder === true),
      joinIndex: effectiveJoinIndex,
    });
    const foundingAuthorFlag = Boolean(
      liveFoundingAuthor ||
        isFoundingAuthor ||
        (isOwn && authProfile?.isFoundingAuthor === true)
    );
    const effectiveFoundingNumber =
      liveFoundingNumber ??
      foundingAuthorNumber ??
      (isOwn && typeof authProfile?.foundingAuthorNumber === "number"
        ? authProfile.foundingAuthorNumber
        : undefined);

    return {
      wordsRead,
      chaptersRead,
      worksPublished,
      writtenWords,
      currentStreak,
      maxStreak,
      libraryCount,
      booksRead,
      distinctGenres,
      totalReadMins,
      daysActive,
      totalSales,
      giftsSent,
      sharesCount,
      founderFlag,
      foundingAuthorFlag,
      effectiveFoundingNumber,
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [
    effectiveStats,
    stories,
    liveLibraryMetrics,
    liveReadGenres,
    liveReadingDaysCount,
    liveFounder,
    isFounder,
    liveFoundingAuthor,
    isFoundingAuthor,
    liveFoundingNumber,
    foundingAuthorNumber,
    liveJoinIndex,
    joinIndex,
    isOwn,
    authProfile,
  ]);

  const computedBadges: BadgeComputed[] = useMemo(() => {
    const m = realMetrics;
    return [
      buildBadge(
        "word_hunter",
        t("wordHunter", "Word Hunter"),
        t("wordHunterDesc", "Earned based on total words read"),
        m.wordsRead,
        [5000, 25000, 100000, 250000]
      ),
      buildBadge(
        "chapter_beast",
        t("chapterBeast", "Chapter Beast"),
        t("chapterBeastDesc", "Earned based on total chapters read"),
        m.chaptersRead,
        [5, 20, 50, 150]
      ),
      buildBadge(
        "genre_traveler",
        t("genreTraveler", "Genre Traveler"),
        t("genreTravelerDesc", "Earned by exploring different story genres"),
        m.distinctGenres,
        [2, 4, 7, 12]
      ),
      buildBadge(
        "marathon_runner",
        t("marathonRunner", "Marathon Runner"),
        t("marathonRunnerDesc", "Earned based on your total reading time (minutes)"),
        m.totalReadMins,
        [60, 180, 600, 1500]
      ),
      buildBadge(
        "speed_reader",
        t("speedReader", "Speed Reader"),
        t("speedReaderDesc", "Earned based on total distinct books you have read"),
        m.booksRead,
        [1, 5, 15, 30]
      ),
      buildBadge(
        "library_worm",
        t("libraryWorm", "Library Worm"),
        t("libraryWormDesc", "Based on the number of books saved in your library"),
        m.libraryCount,
        [3, 10, 25, 50]
      ),
      buildBadge(
        "loyal_reader",
        t("loyalReader", "Loyal Reader"),
        t("loyalReaderDesc", "Based on total days active on Codex"),
        m.daysActive,
        [7, 30, 90, 180]
      ),
      buildBadge(
        "consistency_king",
        t("consistencyKing", "Consistency King"),
        t("consistencyKingDesc", "Longest reading/writing streak achieved"),
        m.maxStreak,
        [7, 14, 30, 60]
      ),
      buildBadge(
        "best_seller",
        t("bestSeller", "Bestseller"),
        t("bestSellerDesc", "Your paid chapter or writer subscription sales"),
        m.totalSales,
        [1, 10, 50, 100]
      ),
      buildBadge(
        "lord_of_words",
        t("lordOfWords", "Lord of Words"),
        t("lordOfWordsDesc", "Based on total words you have written"),
        m.writtenWords,
        [5000, 25000, 100000, 250000]
      ),
      buildBadge(
        "first_step",
        t("firstStep", "First Step"),
        t("firstStepDesc", "Earned based on the number of works you published"),
        m.worksPublished,
        [1, 2, 5, 10]
      ),
      buildBadge(
        "sharer",
        t("sharer", "Sharer"),
        t("sharerDesc", "Levels up as you share stories with friends"),
        m.sharesCount,
        [3, 10, 25, 50]
      ),
      buildBadge(
        "patron",
        t("patron", "Patron"),
        t("patronDesc", "Earned by supporting writers with subscriptions or gifts"),
        m.giftsSent,
        [1, 5, 15, 50]
      ),
      {
        id: "founder",
        name: t("founder", "Founding Member"),
        description: t(
          "founderDesc",
          "One of the first 1,000 early pioneer members of the Codex community"
        ),
        level: m.founderFlag ? 4 : 0,
        current: m.founderFlag ? 1 : 0,
        target: 1,
        progress: m.founderFlag ? 1 : 0,
        isMax: m.founderFlag,
      },
      ...(m.foundingAuthorFlag
        ? [
            {
              id: "founding_author",
              name: m.effectiveFoundingNumber
                ? t("foundingAuthorBadgeNum", "Founding Author #{num}", {
                    num: m.effectiveFoundingNumber,
                  })
                : t("foundingAuthorBadge", "Verified Founding Author"),
              description: t(
                "foundingAuthorBenefitBadgeDesc",
                "Stand out with a numbered gold Founding Author badge on your profile and stories."
              ),
              level: 4,
              current: 1,
              target: 1,
              progress: 1,
              isMax: true,
            },
          ]
        : []),
    ];
  }, [realMetrics, t]);

  const submitBoard = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !isOwn || postingBoard) return;
    if (!boardDraft.trim() && !boardImageFile) return;

    setPostingBoard(true);
    try {
      let imageUrl = "";
      if (boardImageFile) {
        const path = `user_boards/${user.uid}/${Date.now()}.jpg`;
        imageUrl = await uploadCompressedWebImage({
          file: boardImageFile,
          storagePath: path,
          preset: "post",
        });
      }
      const cleanText = boardDraft.trim();
      const ref = await addDoc(collection(db, "users", targetUid, "boards"), {
        content: cleanText,
        description: cleanText,
        ...(imageUrl ? { imageUrl } : {}),
        createdAt: serverTimestamp(),
        uploadedAt: serverTimestamp(),
      });
      const nowMs = Date.now();
      setBoards((prev) => [
        {
          id: ref.id,
          content: cleanText,
          ...(imageUrl ? { imageUrl } : {}),
          createdMs: nowMs,
          createdAt: new Date(nowMs).toISOString(),
        },
        ...prev,
      ]);
      setBoardDraft("");
      setBoardImageFile(null);
      setBoardImagePreview("");
    } finally {
      setPostingBoard(false);
    }
  };

  const handleDeleteBoard = async (boardId: string) => {
    if (!user || !isOwn) return;
    await deleteDoc(doc(db, "users", targetUid, "boards", boardId)).catch(() => {});
    setBoards((prev) => prev.filter((b) => b.id !== boardId));
  };

  const handleCreateCollection = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !isOwn || !newListTitle.trim() || savingList) return;
    setSavingList(true);
    try {
      const cleanTitle = newListTitle.trim();
      const creatorName =
        authProfile?.name || user.displayName || t("codexUyesi", "Codex Member");
      // Write to top-level reading_lists so Mobile & Web /playlist/[id] stay 100% synced!
      const ref = await addDoc(collection(db, "reading_lists"), {
        name: cleanTitle,
        title: cleanTitle,
        creatorId: user.uid,
        creatorName,
        isPublic: newListPublic,
        storyIds: [],
        createdAt: serverTimestamp(),
      });
      setCollections((prev) => [
        {
          id: ref.id,
          title: cleanTitle,
          isPublic: newListPublic,
          count: 0,
          source: "reading_lists",
        },
        ...prev,
      ]);
      setNewListTitle("");
      setNewListOpen(false);
    } finally {
      setSavingList(false);
    }
  };

  const handleDeleteCollection = async (col: CollectionItem) => {
    if (!user || !isOwn) return;
    const ref =
      col.source === "reading_lists"
        ? doc(db, "reading_lists", col.id)
        : doc(db, "users", targetUid, "collections", col.id);
    await deleteDoc(ref).catch(() => {});
    setCollections((prev) => prev.filter((c) => c.id !== col.id));
  };

  const handleShareCollection = async (col: CollectionItem) => {
    const url = `https://codexstories.com/playlist/${col.id}`;
    try {
      if (navigator.share) {
        await navigator.share({ title: col.title, url });
        return;
      }
    } catch {}
    try {
      await navigator.clipboard.writeText(url);
      setCopiedListId(col.id);
      setTimeout(() => setCopiedListId(null), 2000);
    } catch {}
  };

  const upperLocale = locale === "tr" ? "tr-TR" : locale;
  const toUpperTab = (s: string) => s.toLocaleUpperCase(upperLocale);

  const tabs: Array<{ key: ProfileTabKey; label: string; count?: number }> = [
    { key: "stories", label: toUpperTab(t("stories", "Stories")), count: stories.length },
    { key: "boards", label: toUpperTab(t("boards", "Boards")), count: boards.length + teasers.length },
    { key: "discussions", label: toUpperTab(t("discussions", "Discussions")), count: discussions.length },
    { key: "collections", label: toUpperTab(t("readingLists", "Reading Lists")), count: collections.length },
    {
      key: "subscriptions",
      label: toUpperTab(t("subProfileTabUpper", "SUBSCRIPTIONS")),
      count: publicSubs.length,
    },
    { key: "achievements", label: toUpperTab(t("achievements", "Achievements")) },
  ];

  return (
    <div id="profile-tabs-section" className="space-y-6">
      {/* 6-Tab Switcher matching Mobile Profile Screen (Folio Mono Uppercase + Contrast Block Pill) */}
      <div className="folio-bento p-1.5 flex flex-wrap items-center gap-1.5">
        {tabs.map((tab) => {
          const active = activeTab === tab.key;
          return (
            <button
              key={tab.key}
              type="button"
              onClick={() => setActiveTab(tab.key)}
              className={`folio-mono inline-flex items-center gap-1.5 rounded-[11px] px-3.5 py-2 text-[11.5px] font-bold tracking-wide transition-colors cursor-pointer ${
                active
                  ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)] shadow-sm"
                  : "text-ink-secondary hover:bg-elevated hover:text-ink-primary"
              }`}
            >
              <span>{tab.label}</span>
              {typeof tab.count === "number" && (
                <span
                  className={`folio-mono text-[10.5px] rounded-full px-1.5 py-0.5 ${
                    active ? "bg-white/15 text-[var(--contrast-ink)]" : "bg-elevated text-ink-muted"
                  }`}
                >
                  {tab.count}
                </span>
              )}
            </button>
          );
        })}
      </div>

      {/* TAB 1: STORIES */}
      {activeTab === "stories" && (
        <section className="space-y-4">
          {stories.length > 0 ? (
            <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
              {stories.map((story) => (
                <StoryCard key={story.id} story={story} />
              ))}
            </div>
          ) : (
            <div className="folio-bento p-10 text-center space-y-3">
              <BookOpen className="h-8 w-8 mx-auto text-ink-muted" />
              <p className="text-sm text-ink-muted">
                {t("webUserNoPublishedStories", "This user has no published stories yet.")}
              </p>
              {isOwn && (
                <Link prefetch={false} href="/studio" className="folio-btn folio-btn-coral inline-flex">
                  {t("webWriteFirstStoryAction", "Write Your First Story")}
                </Link>
              )}
            </div>
          )}
        </section>
      )}

      {/* TAB 2: BOARDS */}
      {activeTab === "boards" && (
        <section className="folio-bento p-6 space-y-5">
          <div className="flex items-center gap-2">
            <MessageSquare className="h-4 w-4 text-coral" />
            <h2 className="folio-display text-lg font-bold">
              {t("webWriterBoardHeading", "Writer Board")} ({boards.length})
            </h2>
          </div>

          {!user ? (
            <div className="folio-bento-elevated p-6 text-center space-y-3">
              <p className="text-sm text-ink-secondary">
                {t(
                  "webBoardLoginPrompt",
                  "You must sign in to view board announcements."
                )}
              </p>
              <Link prefetch={false} href="/login" className="folio-btn folio-btn-coral">
                {t("login", "Sign In")}
              </Link>
            </div>
          ) : (
            <>
              {isOwn && (
                <form onSubmit={submitBoard} className="space-y-3">
                  <div className="flex flex-wrap gap-2">
                    <input
                      type="text"
                      value={boardDraft}
                      onChange={(e) => setBoardDraft(e.target.value)}
                      placeholder={t(
                        "webBoardInputPlaceholder",
                        "Leave a board announcement or photo for your readers..."
                      )}
                      className="h-11 flex-1 min-w-[220px] rounded-[12px] border border-border-subtle bg-canvas px-3.5 text-sm"
                    />
                    <label className="folio-btn folio-btn-outline !px-3.5 cursor-pointer">
                      <ImagePlus className="h-4 w-4 text-coral" />
                      <span>{t("webImageLabel", "Image")}</span>
                      <input
                        type="file"
                        accept="image/*"
                        className="sr-only"
                        onChange={(e) => {
                          const f = e.target.files?.[0];
                          if (!f) return;
                          setBoardImageFile(f);
                          setBoardImagePreview(URL.createObjectURL(f));
                        }}
                      />
                    </label>
                    <button
                      type="submit"
                      disabled={postingBoard}
                      className="folio-btn folio-btn-coral !px-5"
                    >
                      {postingBoard ? t("webSharingBtn", "Sharing...") : t("share", "Share")}
                    </button>
                  </div>
                  {boardImagePreview && (
                    <div className="relative inline-block">
                      <SafeImg
                        src={boardImagePreview}
                        alt={t("webSelectedImageAlt", "Selected image")}
                        className="h-28 rounded-[12px] border border-border-subtle object-cover"
                      />
                      <button
                        type="button"
                        onClick={() => {
                          setBoardImageFile(null);
                          setBoardImagePreview("");
                        }}
                        className="absolute -top-2 -right-2 h-6 w-6 rounded-full bg-[var(--status-danger)] text-white flex items-center justify-center cursor-pointer"
                      >
                        <X className="h-3.5 w-3.5" />
                      </button>
                    </div>
                  )}
                </form>
              )}

              {boards.length === 0 ? (
                <p className="text-sm text-ink-muted py-4">
                  {t("boardEmpty", "No board posts shared yet.")}
                </p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {boards.map((b) => (
                    <div key={b.id} className="py-4 space-y-2">
                      <div className="flex items-start justify-between gap-3">
                        <p className="text-sm text-ink-primary whitespace-pre-wrap flex-1">
                          {b.content}
                        </p>
                        {isOwn && (
                          <button
                            type="button"
                            onClick={() => handleDeleteBoard(b.id)}
                            className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                            title={t("webDeleteBoardPostTitle", "Delete board post")}
                          >
                            <Trash2 className="h-4 w-4" />
                          </button>
                        )}
                      </div>
                      {b.imageUrl && (
                        <button
                          type="button"
                          onClick={async () => {
                            setActiveBoard(b);
                            setBoardComments([]);
                            try {
                              const cSnap = await getDocs(
                                query(
                                  collection(db, "users", targetUid, "boards", b.id, "comments"),
                                  orderBy("createdAt", "desc"),
                                  limit(40)
                                )
                              );
                              setBoardComments(
                                cSnap.docs.map((cd) => ({
                                  id: cd.id,
                                  userId: String(cd.data().userId || ""),
                                  userName: String(cd.data().userName || ""),
                                  userPic: sanitizeCoverUrl(cd.data().userPic),
                                  text: String(cd.data().text || ""),
                                }))
                              );
                            } catch {}
                          }}
                          className="block max-w-md overflow-hidden rounded-[14px] border border-border-subtle cursor-pointer hover:border-coral transition-colors"
                        >
                          <SafeImg
                            src={b.imageUrl}
                            alt={t("webBoardImageAlt", "Board image")}
                            className="max-h-72 w-full object-cover"
                          />
                        </button>
                      )}
                      <span className="block folio-mono text-[11px] text-ink-muted">
                        {formatRelativeTr(b.createdAt, t, locale)}
                      </span>
                    </div>
                  ))}
                </div>
              )}
            </>
          )}

          {/* Cody's Teasers Section (Matches Mobile BoardsTab _buildCodysSection) */}
          <div className="pt-4 border-t border-border-subtle space-y-4">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2">
                <Film className="h-4 w-4 text-coral" />
                <h3 className="folio-display text-base font-bold">
                  {t("codysTeasersTitle", "Cody's Teasers")} ({teasers.length})
                </h3>
              </div>
              <Link
                prefetch={false}
                href="/codys"
                className="folio-mono text-[11px] font-bold text-coral hover:underline"
              >
                {t("profileCodysFeedLink", "Cody's Feed →")}
              </Link>
            </div>

            {teasers.length === 0 ? (
              <div className="folio-bento-elevated p-6 text-center text-xs text-ink-muted">
                {t("codyEmpty", "No Cody's story teasers shared yet.")}
              </div>
            ) : (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3.5">
                {teasers.map((teaser) => (
                  <Link
                    prefetch={false}
                    key={teaser.id}
                    href={teaser.storyId ? `/story/${teaser.storyId}` : "/codys"}
                    className="group relative overflow-hidden rounded-[16px] border border-border-subtle min-h-[156px] p-4 flex flex-col justify-between text-white transition-transform hover:-translate-y-0.5"
                    style={{
                      background: teaser.backgroundImageUrl
                        ? "#141413"
                        : `linear-gradient(135deg, ${teaser.gradientColors[0] || "#141413"}, ${teaser.gradientColors[1] || "#E84A27"})`,
                    }}
                  >
                    {teaser.backgroundImageUrl && (
                      <>
                        <SafeImg
                          src={teaser.backgroundImageUrl}
                          alt={teaser.storyTitle || "Cody's teaser"}
                          className="absolute inset-0 h-full w-full object-cover opacity-55 group-hover:scale-105 transition-transform duration-300"
                        />
                        <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-black/25" />
                      </>
                    )}
                    <div className="relative z-10 space-y-1.5">
                      {teaser.storyTitle && (
                        <span className="inline-block rounded-full bg-black/45 backdrop-blur-sm px-2.5 py-0.5 folio-mono text-[10px] font-bold tracking-wide">
                          {teaser.storyTitle}
                        </span>
                      )}
                      <p className="text-sm font-semibold leading-snug line-clamp-3 drop-shadow-sm">
                        {teaser.teaserText}
                      </p>
                    </div>
                    <div className="relative z-10 flex items-center gap-3 pt-3 folio-mono text-[11px] text-white/85">
                      <span className="inline-flex items-center gap-1">
                        <Heart className="h-3.5 w-3.5 text-[#E84A27] fill-[#E84A27]" />
                        {formatCompactNumber(teaser.likesCount)}
                      </span>
                      <span className="inline-flex items-center gap-1">
                        <Eye className="h-3.5 w-3.5" />
                        {formatCompactNumber(teaser.viewsCount)}
                      </span>
                    </div>
                  </Link>
                ))}
              </div>
            )}
          </div>
        </section>
      )}

      {/* TAB 3: DISCUSSIONS */}
      {activeTab === "discussions" && (
        <section className="space-y-4">
          {discussions.length > 0 ? (
            <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
              {discussions.map((post) => (
                <Link
                  prefetch={false}
                  key={post.id}
                  href={`/discussion/${post.id}`}
                  className="folio-bento folio-bento-interactive p-5 space-y-2.5"
                >
                  <div className="flex items-center justify-between text-xs">
                    <span className="folio-badge">
                      {getTranslatedCategory(post.category, t)}
                    </span>
                    <span className="folio-mono text-ink-muted">
                      {formatRelativeTr(post.timestamp, t, locale)}
                    </span>
                  </div>
                  {post.title && (
                    <h3 className="folio-display text-base font-bold">{post.title}</h3>
                  )}
                  <p className="text-sm text-ink-secondary line-clamp-3">
                    {post.content}
                  </p>
                  <div className="flex items-center gap-4 pt-1 folio-mono text-xs text-ink-muted">
                    <span className="inline-flex items-center gap-1">
                      <Heart className="h-3.5 w-3.5 text-coral" />
                      {post.likes.length}
                    </span>
                    <span className="inline-flex items-center gap-1">
                      <MessageSquare className="h-3.5 w-3.5" />
                      {post.commentCount}
                    </span>
                  </div>
                </Link>
              ))}
            </div>
          ) : (
            <div className="folio-bento p-10 text-center text-sm text-ink-muted">
              {t("webUserNoDiscussions", "This user has not shared any discussions yet.")}
            </div>
          )}
        </section>
      )}

      {/* TAB 4: COLLECTIONS / READING LISTS */}
      {activeTab === "collections" && (
        <section className="folio-bento p-6 space-y-5">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div className="flex items-center gap-2">
              <BookMarked className="h-4 w-4 text-petrol" />
              <h2 className="folio-display text-lg font-bold">
                {t("webCollectionsAndListsHeading", "Collections & Reading Lists")} ({collections.length})
              </h2>
            </div>
            {isOwn && (
              <button
                type="button"
                onClick={() => setNewListOpen(true)}
                className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
              >
                <Plus className="h-3.5 w-3.5" />
                <span>{t("newReadingListTitle", "New Reading List")}</span>
              </button>
            )}
          </div>

          {collections.length === 0 ? (
            <p className="text-sm text-ink-muted py-4">
              {isOwn
                ? t("noReadingListsCreated", "You have not created any reading lists yet.")
                : t("noPublicReadingLists", "No public reading lists.")}
            </p>
          ) : (
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
              {collections.map((c) => (
                <div
                  key={`${c.source}-${c.id}`}
                  className="folio-bento-elevated p-4 flex items-center justify-between gap-2 hover:border-coral transition-colors"
                >
                  <Link prefetch={false} href={`/playlist/${c.id}`} className="min-w-0 flex-1">
                    <div className="flex items-center gap-2 font-bold text-sm">
                      <Layers className="h-4 w-4 text-coral shrink-0" />
                      <span className="truncate">
                        {c.title || t("readingList", "Reading List")}
                      </span>
                      {!c.isPublic && <Lock className="h-3.5 w-3.5 text-ink-muted shrink-0" />}
                    </div>
                    <div className="folio-mono text-[11px] text-ink-muted mt-1">
                      {t("webListStoriesVisibilityCount", "{count} stories · {visibility}", {
                        count: c.count,
                        visibility: c.isPublic
                          ? t("webVisibilityPublic", "Public")
                          : t("webVisibilityPrivate", "Private"),
                      })}
                    </div>
                  </Link>
                  <div className="flex items-center gap-1 shrink-0">
                    {c.isPublic && (
                      <button
                        type="button"
                        onClick={() => handleShareCollection(c)}
                        className="text-ink-muted hover:text-coral cursor-pointer p-1"
                        title={t("share", "Share")}
                      >
                        {copiedListId === c.id ? (
                          <Check className="h-4 w-4 text-[var(--status-success)]" />
                        ) : (
                          <Share2 className="h-4 w-4" />
                        )}
                      </button>
                    )}
                    {isOwn && (
                      <button
                        type="button"
                        onClick={() => handleDeleteCollection(c)}
                        className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                        title={t("webDeleteListTitle", "Delete list")}
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                    )}
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>
      )}

      {/* TAB 5: ACHIEVEMENTS (Mobile AchievementsTab Full Parity + Real XP Rank & Story DNA Radar) */}
      {activeTab === "achievements" && (
        <section className="space-y-6">
          {/* 1. Real Global XP Ranking Hero Card (Matches Mobile _RankCard) */}
          <div className="rounded-[20px] border border-[#E84A27]/35 bg-[var(--contrast-block)] p-6 text-[var(--contrast-ink)] flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div className="flex items-center gap-4">
              <div className="h-14 w-14 rounded-[16px] bg-[#E84A27]/16 border border-[#E84A27]/35 flex items-center justify-center shrink-0">
                <Trophy className="h-7 w-7 text-[#E84A27]" />
              </div>
              <div>
                <div className="folio-mono text-[10.5px] font-bold tracking-[0.14em] uppercase opacity-70">
                  {t("globalRanking", "GLOBAL RANKING")}
                </div>
                <div className="folio-display text-3xl sm:text-4xl font-black leading-tight">
                  {globalRankInfo.loading
                    ? "..."
                    : globalRankInfo.rank
                      ? `#${globalRankInfo.rank}`
                      : "—"}
                </div>
                <div className="folio-mono text-xs font-bold text-[#E84A27] mt-0.5">
                  {globalRankInfo.loading
                    ? t("profileCalculatingRank", "Calculating rank...")
                    : globalRankInfo.rank
                      ? globalRankInfo.topPercent
                        ? t("profileTopPercentXp", "Top {percent}% • {xp} XP", {
                            percent: globalRankInfo.topPercent,
                            xp: formatCompactNumber(xp),
                          })
                        : `${formatCompactNumber(xp)} XP`
                      : t(
                          "profileEarnXpForRank",
                          "Earn XP by reading to enter global rankings"
                        )}
                </div>
              </div>
            </div>
            <Link
              prefetch={false}
              href="/leaderboard"
              className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs self-start sm:self-center shrink-0"
            >
              <span>{t("leaderboard", "Leaderboard")}</span>
            </Link>
          </div>

          {/* Reader Level & XP Card */}
          <div className="folio-bento p-6 flex flex-col sm:flex-row sm:items-center gap-5">
            <div
              className="h-16 w-16 rounded-[18px] flex items-center justify-center border shrink-0"
              style={{
                borderColor: currentLevel.color,
                backgroundColor: `${currentLevel.color}1F`,
              }}
            >
              <Trophy className="h-8 w-8" style={{ color: currentLevel.color }} />
            </div>
            <div className="flex-1 space-y-2">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div>
                  <span className="folio-mono text-[11px] text-ink-muted">
                    {t("webLevelUpper", "LEVEL")} {currentLevel.level}
                  </span>
                  <h3 className="folio-display text-xl font-bold">
                    {t(currentLevel.nameKey, currentLevel.defaultName)}
                  </h3>
                </div>
                <div className="folio-mono text-xs font-bold text-coral">
                  {formatCompactNumber(xp)} XP
                  {nextLevel
                    ? ` / ${formatCompactNumber(nextLevel.requiredXp)} XP`
                    : ` (${t("webMaxUpper", "MAX")})`}
                </div>
              </div>
              <div className="h-2.5 w-full rounded-full bg-elevated overflow-hidden">
                <div
                  className="h-full rounded-full transition-all"
                  style={{
                    width: `${Math.round(xpProgress * 100)}%`,
                    backgroundColor: currentLevel.color,
                  }}
                />
              </div>
              <p className="text-xs text-ink-muted">
                {nextLevel
                  ? t("webNextLevelRemaining", "Next level: {rank} ({xp} XP left)", {
                      rank: t(nextLevel.nameKey, nextLevel.defaultName),
                      xp: formatCompactNumber(Math.max(0, nextLevel.requiredXp - xp)),
                    })
                  : t("webMaxReaderRankReached", "Highest reader rank reached!")}
              </p>
            </div>
          </div>

          {/* Stats Overview Grid (Reconciled Real Values) */}
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
            {[
              { label: t("webStatChaptersRead", "CHAPTERS READ"), val: formatCompactNumber(realMetrics.chaptersRead), icon: Layers },
              { label: t("webStatWordsRead", "WORDS READ"), val: formatCompactNumber(realMetrics.wordsRead), icon: BookOpen },
              {
                label: t("webStatMinutesRead", "MINUTES READ"),
                val: t("webMinutesShortValue", "{min} min", {
                  min: formatCompactNumber(realMetrics.totalReadMins),
                }),
                icon: Compass,
              },
              { label: t("webStatWordsWritten", "WORDS WRITTEN"), val: formatCompactNumber(realMetrics.writtenWords), icon: Feather },
              {
                label: t("webStatCurrentStreak", "CURRENT STREAK"),
                val: t("webDaysShortValue", "{days} days", { days: realMetrics.currentStreak }),
                icon: Flame,
              },
              {
                label: t("webStatActiveDays", "ACTIVE DAYS"),
                val: t("webDaysShortValue", "{days} days", { days: realMetrics.daysActive }),
                icon: Sparkles,
              },
              { label: t("webStatShares", "SHARES"), val: formatCompactNumber(realMetrics.sharesCount), icon: Share2 },
              {
                label: t("webStatFollowersLikes", "FOLLOWERS / LIKES"),
                val: `${formatCompactNumber(followersCount)} / ${formatCompactNumber(totalLikes)}`,
                icon: Award,
              },
            ].map((stat) => {
              const Icon = stat.icon;
              return (
                <div key={stat.label} className="folio-bento-elevated p-4 space-y-1">
                  <div className="folio-mono text-[10px] text-ink-muted flex items-center gap-1">
                    <Icon className="h-3 w-3 text-coral" />
                    <span>{stat.label}</span>
                  </div>
                  <div className="folio-display text-lg font-bold">{stat.val}</div>
                </div>
              );
            })}
          </div>

          {/* Story DNA (SVG Polygon Radar Chart + Genre Affinity Bars — Matches Mobile StoryDnaCard) */}
          {genreAffinityList.length > 0 && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex items-center justify-between gap-2">
                <div className="flex items-center gap-2">
                  <Compass className="h-4 w-4 text-petrol" />
                  <h3 className="folio-display text-base font-bold uppercase tracking-wider">
                    {t("webStoryDnaTitle", "Story DNA (Genre Affinity)")}
                  </h3>
                </div>
                <span className="folio-mono text-[11px] text-ink-muted">
                  {realMetrics.distinctGenres}{" "}
                  {t("profileGenresUnit", "genres")}
                </span>
              </div>

              <div
                className={
                  genreAffinityList.length >= 3
                    ? "grid grid-cols-1 md:grid-cols-[260px_1fr] gap-6 items-center"
                    : ""
                }
              >
                {genreAffinityList.length >= 3 && (
                  <div className="text-ink-primary">
                    <StoryDnaRadarSvg
                      items={genreAffinityList}
                      translateGenre={(g) => getTranslatedCategory(g, t)}
                      ariaLabel={t("storyDnaRadarAria", "Story DNA Radar Chart")}
                    />
                  </div>
                )}
                <div className="space-y-3">
                  {genreAffinityList.map((g) => (
                    <div key={g.genre} className="space-y-1">
                      <div className="flex items-center justify-between text-xs font-semibold">
                        <span>{getTranslatedCategory(g.genre, t)}</span>
                        <span className="folio-mono text-ink-muted">{g.pct}%</span>
                      </div>
                      <div className="h-2 rounded-full bg-elevated overflow-hidden">
                        <div
                          className="h-full rounded-full bg-[var(--petrol-teal)]"
                          style={{ width: `${g.pct}%` }}
                        />
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            </div>
          )}

          {/* Badge Collection (14 Mobile-Synced Badges) */}
          <div className="folio-bento p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold uppercase tracking-wider">
                {t("badgeCollection", "Badge Collection")}
              </h3>
              <span className="folio-mono text-xs text-ink-muted">
                {t("webBadgesUnlockedCount", "{unlocked} / {total} Unlocked", {
                  unlocked: computedBadges.filter((b) => b.level > 0).length,
                  total: computedBadges.length,
                })}
              </span>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
              {computedBadges.map((badge) => {
                const tier = TIER_META[badge.level] || TIER_META[0];
                const pct = badge.isMax ? 100 : Math.round(badge.progress * 100);
                return (
                  <div
                    key={badge.id}
                    className={`rounded-[16px] border bg-canvas p-4 space-y-2.5 ${tier.border}`}
                  >
                    <div className="flex items-start justify-between gap-2">
                      <div>
                        <div className="font-bold text-sm">{badge.name}</div>
                        <p className="text-[11px] text-ink-secondary mt-0.5 leading-snug">
                          {badge.description}
                        </p>
                      </div>
                      <span className={`folio-mono text-[10px] font-bold shrink-0 ${tier.text}`}>
                        {t(tier.labelKey, tier.defaultLabel)}
                      </span>
                    </div>
                    <div className="h-1.5 rounded-full bg-elevated overflow-hidden">
                      <div
                        className={`h-full rounded-full transition-all ${
                          badge.level > 0
                            ? "bg-[var(--signal-coral)]"
                            : "bg-[var(--petrol-teal)]"
                        }`}
                        style={{ width: `${pct}%` }}
                      />
                    </div>
                    <div className="folio-mono text-[10px] text-ink-muted flex justify-between gap-2">
                      <span>
                        {badge.isMax
                          ? `MAX (${formatCompactNumber(badge.current)})`
                          : `${formatCompactNumber(badge.current)} / ${formatCompactNumber(badge.target)}`}
                      </span>
                      <span className={badge.level > 0 ? "font-bold text-coral" : ""}>
                        {pct}%
                      </span>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        </section>
      )}

      {/* TAB 6: PUBLIC SUBSCRIPTIONS ("Abonelikleri") */}
      {activeTab === "subscriptions" && (
        <section className="folio-bento p-6 space-y-5">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2">
              <HeartHandshake className="h-4 w-4 text-coral" />
              <h2 className="folio-display text-lg font-bold">
                {`${t("webSubscriptionsTab", "Subscriptions")} (${publicSubs.length})`}
              </h2>
            </div>
            <span className="folio-mono text-[11px] text-ink-muted">
              {t("subActiveWritersListLabel", "Active writer subscriptions")}
            </span>
          </div>

          {publicSubs.length === 0 ? (
            <div className="folio-bento-elevated p-8 text-center space-y-2">
              <HeartHandshake className="h-8 w-8 mx-auto text-ink-muted" />
              <p className="text-sm font-semibold text-ink-primary">
                {isOwn
                  ? t("henuzHicbirYazaraAboneDegilsiniz", "You are not subscribed to any writer yet.")
                  : t("subEmptyOtherTitle", "No active writer subscriptions")}
              </p>
              <p className="text-xs text-ink-secondary">
                {t(
                  "subEmptyPublicDesc",
                  "Subscribed writers appear here publicly on the profile."
                )}
              </p>
            </div>
          ) : (
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3.5">
              {publicSubs.map((sub) => {
                const daysLeft = Math.max(
                  0,
                  Math.ceil((sub.expiryMs - nowMs) / (24 * 60 * 60 * 1000))
                );
                return (
                  <Link
                    prefetch={false}
                    key={sub.writerId}
                    href={`/user/${sub.writerId}`}
                    className="folio-bento-elevated p-4 flex items-center gap-3 hover:border-coral transition-colors"
                  >
                    <div className="h-12 w-12 rounded-full border border-border-subtle bg-canvas overflow-hidden shrink-0 flex items-center justify-center font-bold text-sm text-ink-secondary">
                      <SafeImg
                        src={sub.writerPic}
                        alt={sub.writerName}
                        className="h-full w-full object-cover"
                        fallback={sub.writerName.slice(0, 1).toUpperCase()}
                      />
                    </div>
                    <div className="min-w-0 flex-1">
                      <div className="text-sm font-bold text-ink-primary truncate">
                        {sub.writerName}
                      </div>
                      <div className="folio-mono text-[11px] text-ink-muted truncate mt-0.5">
                        {sub.subscribedAtMs > 0
                          ? new Date(sub.subscribedAtMs).toLocaleDateString(
                              locale === "tr" ? "tr-TR" : locale,
                              { day: "numeric", month: "short", year: "numeric" }
                            )
                          : t("subActiveWriterLabel", "Active Writer Subscription")}
                      </div>
                    </div>
                    {isOwn && daysLeft <= 3 ? (
                      <span className="folio-mono text-[10px] font-bold rounded-full border border-amber-500/40 bg-amber-500/12 text-amber-700 dark:text-amber-300 px-2 py-0.5 shrink-0">
                        {t("subDaysLeftShort", "{days}d left", { days: daysLeft })}
                      </span>
                    ) : (
                      <span className="folio-mono text-[10px] font-bold rounded-full border border-emerald-500/40 bg-emerald-500/12 text-emerald-700 dark:text-emerald-300 px-2 py-0.5 shrink-0">
                        {t("subBadgeUpper", "SUBSCRIBED")}
                      </span>
                    )}
                  </Link>
                );
              })}
            </div>
          )}
        </section>
      )}

      {/* Create Reading List Modal */}
      {newListOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleCreateCollection} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("newReadingListTitle", "New Reading List")}
              </h3>
              <button type="button" onClick={() => setNewListOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div>
              <label className="text-xs font-semibold text-ink-secondary">
                {t("webListNameLabel", "List Name")}
              </label>
              <input
                type="text"
                required
                value={newListTitle}
                onChange={(e) => setNewListTitle(e.target.value)}
                placeholder={t("webListNamePlaceholder", "e.g., My Favorite Fantasy Series")}
                className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>
            <label className="flex items-center gap-2 text-sm cursor-pointer">
              <input
                type="checkbox"
                checked={newListPublic}
                onChange={(e) => setNewListPublic(e.target.checked)}
                className="rounded border-border-subtle accent-[var(--signal-coral)]"
              />
              <span>{t("webShowPubliclyOnProfile", "Show publicly on my profile")}</span>
            </label>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setNewListOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={savingList}
                className="folio-btn folio-btn-coral"
              >
                {savingList ? t("webCreatingBtn", "Creating...") : t("create", "Create")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Board Photo Detail Lightbox (Matches photo_detail_screen.dart) */}
      {activeBoard && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => setActiveBoard(null)}
        >
          <div
            className="folio-bento w-full max-w-2xl max-h-[88vh] flex flex-col overflow-hidden bg-card"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-center justify-between px-5 py-3.5 border-b border-border-subtle">
              <span className="folio-mono text-xs font-bold uppercase text-coral">
                {t("webWriterBoardHeading", "Writer Board")}
              </span>
              <button type="button" onClick={() => setActiveBoard(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="flex-1 overflow-y-auto p-5 space-y-4">
              {activeBoard.imageUrl && (
                <div className="rounded-[16px] overflow-hidden border border-border-subtle bg-black/20 flex items-center justify-center">
                  <SafeImg
                    src={activeBoard.imageUrl}
                    alt={t("webBoardImageAlt", "Board image")}
                    className="max-h-[420px] w-auto object-contain"
                  />
                </div>
              )}
              {activeBoard.content && (
                <p className="text-sm text-ink-primary whitespace-pre-wrap">{activeBoard.content}</p>
              )}

              <div className="flex items-center gap-3 pt-1">
                <button
                  type="button"
                  onClick={async () => {
                    if (!user) return;
                    const likesArr = activeBoard.likes || [];
                    const isLiked = likesArr.includes(user.uid);
                    const nextLikes = isLiked
                      ? likesArr.filter((x) => x !== user.uid)
                      : [...likesArr, user.uid];
                    setActiveBoard({ ...activeBoard, likes: nextLikes });
                    setBoards((prev) =>
                      prev.map((bp) =>
                        bp.id === activeBoard.id ? { ...bp, likes: nextLikes } : bp
                      )
                    );
                    await updateDoc(doc(db, "users", targetUid, "boards", activeBoard.id), {
                      likes: isLiked ? arrayRemove(user.uid) : arrayUnion(user.uid),
                    }).catch(() => {});
                  }}
                  className={`folio-btn !py-1.5 !px-3 !text-xs cursor-pointer ${
                    user && (activeBoard.likes || []).includes(user.uid)
                      ? "folio-btn-coral"
                      : "folio-btn-outline"
                  }`}
                >
                  <Heart className="h-3.5 w-3.5" />
                  <span className="folio-mono">{(activeBoard.likes || []).length}</span>
                </button>
              </div>

              <div className="border-t border-border-subtle pt-3 space-y-3">
                <div className="folio-mono text-[11px] font-bold uppercase text-ink-muted">
                  {t("comments", "Comments")} ({boardComments.length})
                </div>
                {boardComments.map((bc) => (
                  <div key={bc.id} className="flex gap-2.5 text-xs">
                    <span className="font-bold text-ink-primary shrink-0">{bc.userName}:</span>
                    <span className="text-ink-secondary">{bc.text}</span>
                  </div>
                ))}
              </div>
            </div>

            {user && (
              <form
                onSubmit={async (e) => {
                  e.preventDefault();
                  const text = boardCommentDraft.trim();
                  if (!text || sendingBoardComment) return;
                  setSendingBoardComment(true);
                  try {
                    const userName = authProfile?.name || user.displayName || "Reader";
                    const userPic = authProfile?.profilePic || user.photoURL || "";
                    const ref = await addDoc(
                      collection(db, "users", targetUid, "boards", activeBoard.id, "comments"),
                      {
                        userId: user.uid,
                        userName,
                        userPic,
                        text,
                        createdAt: serverTimestamp(),
                      }
                    );
                    setBoardComments((prev) => [
                      { id: ref.id, userId: user.uid, userName, userPic, text },
                      ...prev,
                    ]);
                    setBoardCommentDraft("");
                  } finally {
                    setSendingBoardComment(false);
                  }
                }}
                className="border-t border-border-subtle p-3 flex gap-2"
              >
                <input
                  type="text"
                  value={boardCommentDraft}
                  onChange={(e) => setBoardCommentDraft(e.target.value)}
                  placeholder={t("discussionPlaceholder", "Write a comment...")}
                  className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <button
                  type="submit"
                  disabled={!boardCommentDraft.trim() || sendingBoardComment}
                  className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                >
                  <Send className="h-3.5 w-3.5" />
                </button>
              </form>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
