"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  documentId,
  DocumentData,
  getDoc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  QueryDocumentSnapshot,
  runTransaction,
  serverTimestamp,
  setDoc,
  startAfter,
  updateDoc,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  Bookmark,
  BookOpen,
  Check,
  ChevronDown,
  ChevronUp,
  Clock,
  Coins,
  Eye,
  Flag,
  Flame,
  Headphones,
  Heart,
  Image as ImageIcon,
  LayoutGrid,
  Loader2,
  MessageCircle,
  Pause,
  Play,
  Plus,
  Rocket,
  Send,
  Share2,
  Sparkles,
  Trash2,
  UserCheck,
  UserPlus,
  Volume2,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { formatRelativeTr, sanitizeCoverUrl } from "@/lib/content-parser";
import { foldTaxonomyText } from "@/lib/discovery-taxonomy";
import { db, functions } from "@/lib/firebase-client";
import {
  getAuthorNameDisplay,
  getTranslatedCategory,
} from "@/lib/i18n/helpers";
import { uploadCompressedWebImage } from "@/lib/image-compression";

const PAGE_SIZE = 10;
const VIEW_FLUSH_BATCH_SIZE = 5;

const TIP_CHIPS = [5, 10, 25, 50] as const;

const BOOST_TIERS = [
  { duration: "24h" as const, cost: 15, multiplier: "2.2×" },
  { duration: "48h" as const, cost: 30, multiplier: "2.6×" },
  { duration: "72h" as const, cost: 50, multiplier: "3.0×" },
] as const;

const GRADIENT_PRESETS: string[][] = [
  ["#0E1017", "#EA580C"],
  ["#0E4D64", "#0E1017"],
  ["#2B1D0F", "#B45309"],
  ["#2E1065", "#9D174D"],
  ["#111827", "#F97316"],
];

interface GenrePillDef {
  slug: string;
  canonicalCategory: string;
  aliases: string[];
}

const GENRE_PILLS: GenrePillDef[] = [
  { slug: "fantasy", canonicalCategory: "Fantastik", aliases: ["fantastik", "fantasy"] },
  { slug: "romance", canonicalCategory: "Romantik", aliases: ["romantik", "romance", "ask"] },
  { slug: "scifi", canonicalCategory: "Bilim Kurgu", aliases: ["bilim kurgu", "bilimkurgu", "scifi", "sci-fi"] },
  { slug: "mystery", canonicalCategory: "Gizem & Polisiye", aliases: ["gizem & polisiye", "gizem", "polisiye", "mystery"] },
  { slug: "thriller", canonicalCategory: "Gerilim", aliases: ["gerilim", "thriller"] },
  { slug: "horror", canonicalCategory: "Korku", aliases: ["korku", "horror"] },
  { slug: "drama", canonicalCategory: "Dram", aliases: ["dram", "drama"] },
  { slug: "action", canonicalCategory: "Aksiyon & Macera", aliases: ["aksiyon & macera", "aksiyon", "macera", "action", "action & adventure"] },
  { slug: "historical", canonicalCategory: "Tarihi Kurgu", aliases: ["tarihi kurgu", "historical fiction", "historical"] },
  { slug: "poetry", canonicalCategory: "Şiir", aliases: ["siir", "poetry"] },
];

interface Teaser {
  id: string;
  storyId: string;
  authorId: string;
  authorName: string;
  authorPic: string;
  storyTitle: string;
  storyAuthorName: string;
  teaserText: string;
  description: string;
  backgroundImageUrl: string;
  audioUrl: string;
  gradientColors: string[];
  category: string;
  likesCount: number;
  viewsCount: number;
  commentsCount: number;
  isBoosted: boolean;
  isFanCody: boolean;
  createdAt: string;
}

interface StoryMeta {
  category: string;
  readingMinutes: number | null;
  authorId: string;
  authorName: string;
}

interface TeaserComment {
  id: string;
  userId?: string;
  userName: string;
  userPic?: string;
  text: string;
  createdAt: string;
}

interface MyStoryOption {
  id: string;
  title: string;
  category: string;
}

function sanitizeMediaUrl(raw: unknown): string {
  const url = String(raw || "").trim();
  if (!url) return "";
  if (url.startsWith("https://") || url.startsWith("http://")) return url;
  return "";
}

function resolveGenreSlug(rawCategory: string): string {
  const folded = foldTaxonomyText(rawCategory);
  if (!folded) return "";
  for (const pill of GENRE_PILLS) {
    if (
      pill.slug === folded ||
      pill.aliases.some((alias) => folded === alias || folded.includes(alias))
    ) {
      return pill.slug;
    }
  }
  return folded;
}

function formatCompactCount(n: number): string {
  const safe = Math.max(0, Number(n || 0));
  if (safe >= 1_000_000) {
    const v = safe / 1_000_000;
    return `${v.toFixed(v % 1 === 0 ? 0 : 1)}M`;
  }
  if (safe >= 1_000) {
    const v = safe / 1_000;
    return `${v.toFixed(v % 1 === 0 ? 0 : 1)}K`;
  }
  return String(safe);
}

function parseTimestampMs(raw: unknown): number | null {
  if (!raw) return null;
  if (typeof raw === "object" && raw !== null && "toMillis" in raw) {
    const fn = (raw as { toMillis?: () => number }).toMillis;
    if (typeof fn === "function") return fn();
  }
  if (typeof raw === "string") {
    const ms = Date.parse(raw);
    return Number.isFinite(ms) ? ms : null;
  }
  return null;
}

function parseTeaserDoc(id: string, data: Record<string, unknown>): Teaser {
  const tsRaw = data.createdAt as { toDate?: () => Date } | string | undefined;
  const createdAt =
    typeof tsRaw === "object" && tsRaw !== null && typeof tsRaw.toDate === "function"
      ? tsRaw.toDate().toISOString()
      : typeof tsRaw === "string"
        ? tsRaw
        : "";

  const boostExpMs = parseTimestampMs(data.boostExpiresAt);
  const isBoosted =
    data.isBoosted === true && (boostExpMs === null || boostExpMs > Date.now());

  const authorName = String(data.authorName || "").trim();
  const storyAuthorName = String(data.storyAuthorName || "").trim();
  const storyId = String(data.storyId || "").trim();
  const explicitFan = data.isFanCody === true;
  const inferredFan =
    Boolean(storyId) &&
    Boolean(storyAuthorName) &&
    Boolean(authorName) &&
    storyAuthorName.toLowerCase() !== authorName.toLowerCase();

  return {
    id,
    storyId,
    authorId: String(data.authorId || "").trim(),
    authorName: authorName || storyAuthorName || "",
    authorPic: sanitizeCoverUrl(data.authorPic),
    storyTitle: String(data.storyTitle || "").trim(),
    storyAuthorName,
    teaserText: String(data.teaserText || "").trim(),
    description: String(data.description || "").trim(),
    backgroundImageUrl: sanitizeCoverUrl(data.backgroundImageUrl),
    audioUrl: sanitizeMediaUrl(data.audioUrl || data.backgroundAudioUrl),
    gradientColors:
      Array.isArray(data.gradientColors) && data.gradientColors.length > 0
        ? data.gradientColors.map(String)
        : ["#0E1017", "#F97316"],
    category: String(data.category || data.genre || "").trim(),
    likesCount: Math.max(0, Number(data.likesCount || 0)),
    viewsCount: Math.max(0, Number(data.viewsCount || 0)),
    commentsCount: Math.max(0, Number(data.commentsCount || 0)),
    isBoosted,
    isFanCody: explicitFan || inferredFan,
    createdAt,
  };
}

function HighlightedQuote({ text }: { text: string }) {
  const parts = text.split(/(\*[^*]+\*)/g);
  return (
    <>
      {parts.map((part, idx) => {
        if (part.startsWith("*") && part.endsWith("*") && part.length > 2) {
          return (
            <span key={idx} className="text-[#F97316] font-extrabold not-italic">
              {part.slice(1, -1)}
            </span>
          );
        }
        return <React.Fragment key={idx}>{part}</React.Fragment>;
      })}
    </>
  );
}

export default function CodysPage() {
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();

  const [tab, setTab] = useState<"feed" | "saved">("feed");
  const [viewMode, setViewMode] = useState<"reel" | "grid">("reel");
  const [selectedFilter, setSelectedFilter] = useState<string>("all");
  const [activeReelIdx, setActiveReelIdx] = useState(0);

  // Bounded pagination state (limit(10) + startAfter, zero onSnapshot)
  const [teasers, setTeasers] = useState<Teaser[]>([]);
  const [lastCursor, setLastCursor] =
    useState<QueryDocumentSnapshot<DocumentData> | null>(null);
  const [hasMore, setHasMore] = useState(false);
  const [loading, setLoading] = useState(true);
  const [loadingMore, setLoadingMore] = useState(false);

  // User social & engagement state
  const [savedTeasers, setSavedTeasers] = useState<Teaser[]>([]);
  const [savedIds, setSavedIds] = useState<Set<string>>(() => new Set());
  const [likedIds, setLikedIds] = useState<Set<string>>(() => new Set());
  const [followingIds, setFollowingIds] = useState<Set<string>>(() => new Set());
  const [followBusyIds, setFollowBusyIds] = useState<Set<string>>(() => new Set());
  const [storyMetaMap, setStoryMetaMap] = useState<Record<string, StoryMeta>>({});

  // Double-tap heart burst feedback
  const [heartBurstId, setHeartBurstId] = useState<string | null>(null);

  // Toast feedback banner
  const [toast, setToast] = useState<{
    type: "success" | "error" | "info";
    text: string;
  } | null>(null);

  // Audio Cody playback
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const [playingAudioId, setPlayingAudioId] = useState<string | null>(null);
  const playingAudioIdRef = useRef<string | null>(null);
  const [audioLoadingId, setAudioLoadingId] = useState<string | null>(null);

  const stopAudioPlayback = useCallback(() => {
    if (audioRef.current) {
      audioRef.current.pause();
    }
    playingAudioIdRef.current = null;
    setPlayingAudioId(null);
  }, []);

  // Refs for scroll-snap container, deduplication, and batched view flushing
  const reelContainerRef = useRef<HTMLDivElement | null>(null);
  const cardRefsMap = useRef<Map<string, HTMLElement>>(new Map());
  const checkedLikeIdsRef = useRef<Set<string>>(new Set());
  const fetchedStoryMetaIdsRef = useRef<Set<string>>(new Set());
  const flushedViewsRef = useRef<Set<string>>(new Set());
  const pendingViewsRef = useRef<Set<string>>(new Set());

  // Comments Drawer
  const [activeCommentTeaser, setActiveCommentTeaser] = useState<Teaser | null>(
    null
  );
  const [comments, setComments] = useState<TeaserComment[]>([]);
  const [loadingComments, setLoadingComments] = useState(false);
  const [commentDraft, setCommentDraft] = useState("");
  const [submittingComment, setSubmittingComment] = useState(false);

  // Create Modal
  const [createOpen, setCreateOpen] = useState(false);
  const [myStories, setMyStories] = useState<MyStoryOption[]>([]);
  const [selectedStoryId, setSelectedStoryId] = useState("");
  const [quoteText, setQuoteText] = useState("");
  const [descriptionText, setDescriptionText] = useState("");
  const [gradientIdx, setGradientIdx] = useState(0);
  const [bgFile, setBgFile] = useState<File | null>(null);
  const [creating, setCreating] = useState(false);

  // One-Tap Tip Modal (5 / 10 / 25 / 50 coins)
  const [tipTarget, setTipTarget] = useState<Teaser | null>(null);
  const [tipAmount, setTipAmount] = useState<number>(10);
  const [sendingTip, setSendingTip] = useState(false);
  const [tipFeedback, setTipFeedback] = useState<string | null>(null);

  // Boost Cody Modal (author only, purchaseGrowthItem itemType: 'teaser_boost')
  const [boostTarget, setBoostTarget] = useState<Teaser | null>(null);
  const [boostDuration, setBoostDuration] = useState<"24h" | "48h" | "72h">("24h");
  const [boosting, setBoosting] = useState(false);
  const [boostError, setBoostError] = useState<string | null>(null);

  // Report Modal (inline Folio modal writing to reports)
  const [reportTarget, setReportTarget] = useState<Teaser | null>(null);
  const [reportReason, setReportReason] = useState("");
  const [reportDetails, setReportDetails] = useState("");
  const [submittingReport, setSubmittingReport] = useState(false);

  // Delete confirmation modal (zero window.confirm)
  const [deleteTarget, setDeleteTarget] = useState<Teaser | null>(null);
  const [deleting, setDeleting] = useState(false);

  const showToast = useCallback(
    (type: "success" | "error" | "info", text: string) => {
      setToast({ type, text });
    },
    []
  );

  useEffect(() => {
    if (!toast) return;
    const timer = setTimeout(() => setToast(null), 3600);
    return () => clearTimeout(timer);
  }, [toast]);

  // --- Batched & Deduped View Telemetry (`flushTeaserViews`) ---
  const flushPendingViews = useCallback((force = false) => {
    if (pendingViewsRef.current.size === 0) return;
    if (!force && pendingViewsRef.current.size < VIEW_FLUSH_BATCH_SIZE) return;

    const batchIds = Array.from(pendingViewsRef.current).slice(0, 30);
    batchIds.forEach((id) => {
      pendingViewsRef.current.delete(id);
      flushedViewsRef.current.add(id);
    });

    const flushFn = httpsCallable<
      { teaserIds: string[] },
      { success: boolean; updated: number }
    >(functions, "flushTeaserViews");
    flushFn({ teaserIds: batchIds }).catch(() => {});
  }, []);

  const markTeaserViewed = useCallback(
    (teaserId: string) => {
      const cleanId = teaserId.trim();
      if (!cleanId) return;
      if (
        flushedViewsRef.current.has(cleanId) ||
        pendingViewsRef.current.has(cleanId)
      ) {
        return;
      }
      pendingViewsRef.current.add(cleanId);
      if (pendingViewsRef.current.size >= VIEW_FLUSH_BATCH_SIZE) {
        flushPendingViews(false);
      }
    },
    [flushPendingViews]
  );

  // Flush remaining viewed teasers on unmount, pagehide, or tab hide
  useEffect(() => {
    const onPageHide = () => flushPendingViews(true);
    const onVisibilityChange = () => {
      if (document.visibilityState === "hidden") flushPendingViews(true);
    };
    window.addEventListener("pagehide", onPageHide);
    document.addEventListener("visibilitychange", onVisibilityChange);
    return () => {
      window.removeEventListener("pagehide", onPageHide);
      document.removeEventListener("visibilitychange", onVisibilityChange);
      flushPendingViews(true);
    };
  }, [flushPendingViews]);

  // Stop & clean up audio on unmount
  useEffect(() => {
    return () => {
      if (audioRef.current) {
        audioRef.current.pause();
        audioRef.current.src = "";
        audioRef.current = null;
      }
    };
  }, []);

  // --- Chunked Story Metadata Hydration (10 stories per where-in query, cached) ---
  const hydrateStoryMetaForBatch = useCallback(async (batch: Teaser[]) => {
    const uncached = Array.from(
      new Set(
        batch
          .map((item) => item.storyId)
          .filter((sid) => sid && !fetchedStoryMetaIdsRef.current.has(sid))
      )
    );
    if (uncached.length === 0) return;
    uncached.forEach((sid) => fetchedStoryMetaIdsRef.current.add(sid));

    const updates: Record<string, StoryMeta> = {};
    for (let i = 0; i < uncached.length; i += 10) {
      const chunk = uncached.slice(i, i + 10);
      try {
        const snap = await getDocs(
          query(collection(db, "stories"), where(documentId(), "in", chunk))
        );
        snap.docs.forEach((d) => {
          const sd = d.data() as Record<string, unknown>;
          const stats = (sd.stats as Record<string, unknown> | undefined) || {};
          const totalWords = Math.max(0, Number(stats.totalWords || 0));
          const rawCat = String(sd.category || "").trim();
          const rawCats = Array.isArray(sd.categories)
            ? sd.categories.map(String).filter(Boolean)
            : [];
          updates[d.id] = {
            category: rawCat || rawCats[0] || "",
            readingMinutes: totalWords > 0 ? Math.ceil(totalWords / 200) : null,
            authorId: String(sd.authorId || "").trim(),
            authorName: String(sd.authorName || sd.author || "").trim(),
          };
        });
      } catch {
        // ignore metadata lookup failure
      }
    }

    if (Object.keys(updates).length > 0) {
      setStoryMetaMap((prev) => ({ ...prev, ...updates }));
    }
  }, []);

  // --- Hydrate Likes Once Per Loaded Batch ---
  const hydrateLikesForBatch = useCallback(
    async (batch: Teaser[], uid: string) => {
      const unchecked = batch
        .map((item) => item.id)
        .filter((id) => id && !checkedLikeIdsRef.current.has(id));
      if (unchecked.length === 0) return;
      unchecked.forEach((id) => checkedLikeIdsRef.current.add(id));

      const results = await Promise.all(
        unchecked.map((id) =>
          getDoc(doc(db, "story_teasers", id, "likes", uid))
            .then((s) => (s.exists() ? id : null))
            .catch(() => null)
        )
      );
      const found = results.filter((id): id is string => Boolean(id));
      if (found.length > 0) {
        setLikedIds((prev) => {
          const next = new Set(prev);
          found.forEach((id) => next.add(id));
          return next;
        });
      }
    },
    []
  );

  // --- Bounded Initial Feed Fetch (limit(10), zero onSnapshot) ---
  const loadInitialTeasers = useCallback(async () => {
    setLoading(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "story_teasers"),
          orderBy("createdAt", "desc"),
          limit(PAGE_SIZE)
        )
      );
      const parsed: Teaser[] = snap.docs
        .filter((d) => d.data()?.moderationHidden !== true)
        .map((d) => parseTeaserDoc(d.id, d.data() as Record<string, unknown>));

      // Support shared deep-link `/codys?cody=<id>`
      let finalList = parsed;
      if (typeof window !== "undefined") {
        const sharedId = new URLSearchParams(window.location.search)
          .get("cody")
          ?.trim();
        if (sharedId && !parsed.some((x) => x.id === sharedId)) {
          const sharedSnap = await getDoc(
            doc(db, "story_teasers", sharedId)
          ).catch(() => null);
          if (
            sharedSnap &&
            sharedSnap.exists() &&
            sharedSnap.data()?.moderationHidden !== true
          ) {
            finalList = [
              parseTeaserDoc(
                sharedSnap.id,
                sharedSnap.data() as Record<string, unknown>
              ),
              ...parsed,
            ];
          }
        }
      }

      setTeasers(finalList);
      setLastCursor(
        snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null
      );
      setHasMore(snap.docs.length >= PAGE_SIZE);
      void hydrateStoryMetaForBatch(finalList);
    } catch {
      setTeasers([]);
      setHasMore(false);
    } finally {
      setLoading(false);
    }
  }, [hydrateStoryMetaForBatch]);

  // --- Bounded Cursor Pagination (`startAfter` + `limit(10)`) ---
  const handleLoadMore = async () => {
    if (!lastCursor || loadingMore || !hasMore) return;
    setLoadingMore(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "story_teasers"),
          orderBy("createdAt", "desc"),
          startAfter(lastCursor),
          limit(PAGE_SIZE)
        )
      );
      const nextBatch: Teaser[] = snap.docs
        .filter((d) => d.data()?.moderationHidden !== true)
        .map((d) => parseTeaserDoc(d.id, d.data() as Record<string, unknown>));

      setTeasers((prev) => {
        const seen = new Set(prev.map((x) => x.id));
        const deduped = nextBatch.filter((x) => !seen.has(x.id));
        return [...prev, ...deduped];
      });
      setLastCursor(
        snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : lastCursor
      );
      setHasMore(snap.docs.length >= PAGE_SIZE);
      void hydrateStoryMetaForBatch(nextBatch);
      if (user) void hydrateLikesForBatch(nextBatch, user.uid);
    } catch {
      showToast("error", t("webLoadMoreFailed", "Could not load more Codys."));
    } finally {
      setLoadingMore(false);
    }
  };

  useEffect(() => {
    const timer = setTimeout(() => {
      void loadInitialTeasers();
    }, 0);
    return () => clearTimeout(timer);
  }, [loadInitialTeasers]);

  // Reset per-user caches when user changes & hydrate bounded user collections
  useEffect(() => {
    let cancelled = false;

    const hydrateUserCollections = async () => {
      await Promise.resolve();
      if (cancelled) return;
      checkedLikeIdsRef.current.clear();
      setLikedIds(new Set());
      setSavedIds(new Set());
      setSavedTeasers([]);
      setFollowingIds(new Set());
      setMyStories([]);

      if (!user) return;

      // 1. Saved teasers (bounded limit(40))
      getDocs(
        query(collection(db, "users", user.uid, "saved_teasers"), limit(40))
      )
        .then((snap) => {
          if (cancelled) return;
          const ids = new Set<string>();
          const parsed: Teaser[] = snap.docs.map((d) => {
            ids.add(d.id);
            return parseTeaserDoc(d.id, d.data() as Record<string, unknown>);
          });
          setSavedIds(ids);
          setSavedTeasers(parsed);
          void hydrateStoryMetaForBatch(parsed);
        })
        .catch(() => {});

      // 2. Following list (bounded limit(100))
      getDocs(query(collection(db, "users", user.uid, "following"), limit(100)))
        .then((snap) => {
          if (cancelled) return;
          setFollowingIds(new Set(snap.docs.map((d) => d.id)));
        })
        .catch(() => {});

      // 3. Author's published stories for Create Cody modal (bounded limit(50))
      getDocs(
        query(
          collection(db, "stories"),
          where("authorId", "==", user.uid),
          where("isPublished", "==", true),
          limit(50)
        )
      )
        .then((snap) => {
          if (cancelled) return;
          setMyStories(
            snap.docs.map((d) => {
              const sd = d.data() as Record<string, unknown>;
              const rawCat = String(sd.category || "").trim();
              const rawCats = Array.isArray(sd.categories)
                ? sd.categories.map(String).filter(Boolean)
                : [];
              return {
                id: d.id,
                title: String(sd.title || ""),
                category: rawCat || rawCats[0] || "",
              };
            })
          );
        })
        .catch(() => {});
    };

    void hydrateUserCollections();
    return () => {
      cancelled = true;
    };
  }, [user, hydrateStoryMetaForBatch]);

  // Hydrate likes for loaded teasers whenever user signs in or feed grows
  useEffect(() => {
    if (!user || teasers.length === 0) return;
    void hydrateLikesForBatch(teasers, user.uid);
  }, [user, teasers, hydrateLikesForBatch]);

  // Enrich teasers with story metadata (category, reading time, Fan-Cody attribution)
  const resolveTeaserMeta = useCallback(
    (item: Teaser) => {
      const meta = item.storyId ? storyMetaMap[item.storyId] : undefined;
      const effectiveCategory = item.category || meta?.category || "";
      const effectiveStoryAuthorName =
        item.storyAuthorName || meta?.authorName || "";
      const isFanCody =
        item.isFanCody ||
        (Boolean(item.storyId) &&
          ((Boolean(meta?.authorId) && meta!.authorId !== item.authorId) ||
            (Boolean(effectiveStoryAuthorName) &&
              Boolean(item.authorName) &&
              effectiveStoryAuthorName.toLowerCase() !==
                item.authorName.toLowerCase())));

      return {
        category: effectiveCategory,
        genreSlug: resolveGenreSlug(effectiveCategory),
        readingMinutes: meta?.readingMinutes ?? null,
        storyAuthorName: effectiveStoryAuthorName,
        isFanCody,
      };
    },
    [storyMetaMap]
  );

  // Filtered visible list (All, Genre pills, Audio filter)
  const baseList = tab === "saved" ? savedTeasers : teasers;
  const visibleList = useMemo(() => {
    if (selectedFilter === "all") return baseList;
    if (selectedFilter === "audio") {
      return baseList.filter((item) => Boolean(item.audioUrl));
    }
    return baseList.filter((item) => {
      const meta = resolveTeaserMeta(item);
      return meta.genreSlug === selectedFilter;
    });
  }, [baseList, selectedFilter, resolveTeaserMeta]);

  // IntersectionObserver for snap-y Reel active card + batched flushTeaserViews
  useEffect(() => {
    if (visibleList.length === 0) return;
    const rootEl = viewMode === "reel" ? reelContainerRef.current : null;
    const observer = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          if (entry.isIntersecting && entry.intersectionRatio >= 0.6) {
            const el = entry.target as HTMLElement;
            const tid = el.dataset.teaserId || "";
            const idxStr = el.dataset.reelIndex;
            if (tid) markTeaserViewed(tid);
            if (viewMode === "reel" && idxStr !== undefined) {
              const parsedIdx = Number(idxStr);
              if (Number.isFinite(parsedIdx)) {
                setActiveReelIdx(parsedIdx);
                if (
                  playingAudioIdRef.current &&
                  tid &&
                  playingAudioIdRef.current !== tid
                ) {
                  stopAudioPlayback();
                }
              }
            }
          }
        }
      },
      {
        root: rootEl,
        threshold: [0.6, 0.8],
      }
    );

    visibleList.forEach((item) => {
      const node = cardRefsMap.current.get(item.id);
      if (node) observer.observe(node);
    });

    return () => observer.disconnect();
  }, [visibleList, viewMode, markTeaserViewed, stopAudioPlayback]);

  // Smooth keyboard ArrowUp / ArrowDown navigation in Reel mode
  const scrollToReelIndex = useCallback(
    (nextIdx: number) => {
      const clamped = Math.max(0, Math.min(visibleList.length - 1, nextIdx));
      const target = visibleList[clamped];
      if (!target) return;
      if (playingAudioIdRef.current && playingAudioIdRef.current !== target.id) {
        stopAudioPlayback();
      }
      const node = cardRefsMap.current.get(target.id);
      if (node) {
        node.scrollIntoView({ behavior: "smooth", block: "start" });
      }
      setActiveReelIdx(clamped);
    },
    [visibleList, stopAudioPlayback]
  );

  useEffect(() => {
    if (viewMode !== "reel") return;
    const onKeyDown = (e: KeyboardEvent) => {
      const tag = (e.target as HTMLElement | null)?.tagName?.toLowerCase();
      if (tag === "input" || tag === "textarea" || tag === "select") return;
      if (
        createOpen ||
        activeCommentTeaser ||
        tipTarget ||
        boostTarget ||
        reportTarget ||
        deleteTarget
      ) {
        return;
      }
      if (e.key === "ArrowDown") {
        e.preventDefault();
        scrollToReelIndex(activeReelIdx + 1);
      } else if (e.key === "ArrowUp") {
        e.preventDefault();
        scrollToReelIndex(activeReelIdx - 1);
      }
    };
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [
    viewMode,
    activeReelIdx,
    scrollToReelIndex,
    createOpen,
    activeCommentTeaser,
    tipTarget,
    boostTarget,
    reportTarget,
    deleteTarget,
  ]);

  // --- Audio Cody Playback Toggle ---
  const toggleAudio = async (item: Teaser) => {
    if (!item.audioUrl) return;
    try {
      if (playingAudioIdRef.current === item.id && audioRef.current) {
        stopAudioPlayback();
        return;
      }
      setAudioLoadingId(item.id);
      if (!audioRef.current) {
        audioRef.current = new Audio();
        audioRef.current.onended = () => {
          playingAudioIdRef.current = null;
          setPlayingAudioId(null);
        };
        audioRef.current.onerror = () => {
          playingAudioIdRef.current = null;
          setPlayingAudioId(null);
          setAudioLoadingId(null);
        };
      }
      const el = audioRef.current;
      el.pause();
      el.src = item.audioUrl;
      await el.play();
      playingAudioIdRef.current = item.id;
      setPlayingAudioId(item.id);
    } catch {
      showToast(
        "error",
        t("webAudioPlaybackError", "Could not play audio clip.")
      );
      playingAudioIdRef.current = null;
      setPlayingAudioId(null);
    } finally {
      setAudioLoadingId(null);
    }
  };

  // --- Like Toggle ---
  const toggleLike = async (item: Teaser) => {
    if (!user) {
      router.push("/login?next=%2Fcodys");
      return;
    }
    const nextLiked = !likedIds.has(item.id);
    setLikedIds((prev) => {
      const next = new Set(prev);
      if (nextLiked) next.add(item.id);
      else next.delete(item.id);
      return next;
    });
    const delta = nextLiked ? 1 : -1;
    setTeasers((prev) =>
      prev.map((x) =>
        x.id === item.id
          ? { ...x, likesCount: Math.max(0, x.likesCount + delta) }
          : x
      )
    );
    setSavedTeasers((prev) =>
      prev.map((x) =>
        x.id === item.id
          ? { ...x, likesCount: Math.max(0, x.likesCount + delta) }
          : x
      )
    );

    const likeRef = doc(db, "story_teasers", item.id, "likes", user.uid);
    const teaserRef = doc(db, "story_teasers", item.id);
    try {
      if (nextLiked) {
        await setDoc(likeRef, { createdAt: serverTimestamp() });
        await updateDoc(teaserRef, { likesCount: increment(1) });
      } else {
        await deleteDoc(likeRef);
        if (item.likesCount > 0) {
          await updateDoc(teaserRef, { likesCount: increment(-1) });
        }
      }
    } catch {
      // ignore conflict
    }
  };

  const handleCardDoubleClick = (item: Teaser) => {
    if (!likedIds.has(item.id)) {
      void toggleLike(item);
    }
    setHeartBurstId(item.id);
    setTimeout(() => {
      setHeartBurstId((cur) => (cur === item.id ? null : cur));
    }, 750);
  };

  // --- Save / Bookmark Toggle ---
  const toggleSave = async (item: Teaser) => {
    if (!user) {
      router.push("/login?next=%2Fcodys");
      return;
    }
    const nextSaved = !savedIds.has(item.id);
    setSavedIds((prev) => {
      const next = new Set(prev);
      if (nextSaved) next.add(item.id);
      else next.delete(item.id);
      return next;
    });
    if (nextSaved) {
      setSavedTeasers((prev) =>
        prev.some((x) => x.id === item.id) ? prev : [item, ...prev]
      );
    } else {
      setSavedTeasers((prev) => prev.filter((x) => x.id !== item.id));
    }

    const saveRef = doc(db, "users", user.uid, "saved_teasers", item.id);
    try {
      if (nextSaved) {
        await setDoc(saveRef, {
          teaserId: item.id,
          storyId: item.storyId || "",
          authorId: item.authorId || "",
          authorPic: item.authorPic || "",
          teaserText: item.teaserText,
          description: item.description || "",
          storyTitle: item.storyTitle || "",
          storyAuthorName: item.storyAuthorName || "",
          authorName: item.authorName || "",
          backgroundImageUrl: item.backgroundImageUrl || "",
          backgroundAudioUrl: item.audioUrl || "",
          audioUrl: item.audioUrl || "",
          category: item.category || "",
          gradientColors: item.gradientColors,
          likesCount: item.likesCount,
          viewsCount: item.viewsCount,
          savedAt: serverTimestamp(),
          createdAt: serverTimestamp(),
        });
        showToast("success", t("postSaved", "Post saved!"));
      } else {
        await deleteDoc(saveRef);
        showToast("info", t("postUnsaved", "Post removed from saved."));
      }
    } catch {
      showToast("error", t("unknownError", "Something went wrong."));
    }
  };

  // --- Follow Author (strictly complies with firestore.rules followerCount + stats.followers) ---
  const toggleFollowAuthor = async (authorId: string) => {
    if (!user) {
      router.push("/login?next=%2Fcodys");
      return;
    }
    if (!authorId || authorId === user.uid || followBusyIds.has(authorId)) {
      return;
    }

    const nextFollow = !followingIds.has(authorId);
    setFollowBusyIds((prev) => {
      const n = new Set(prev);
      n.add(authorId);
      return n;
    });
    setFollowingIds((prev) => {
      const n = new Set(prev);
      if (nextFollow) n.add(authorId);
      else n.delete(authorId);
      return n;
    });

    const followerRef = doc(db, "users", authorId, "followers", user.uid);
    const followingRef = doc(db, "users", user.uid, "following", authorId);
    const currentUserRef = doc(db, "users", user.uid);
    const targetUserRef = doc(db, "users", authorId);

    try {
      await runTransaction(db, async (tx) => {
        const [followerSnap, targetSnap] = await Promise.all([
          tx.get(followerRef),
          tx.get(targetUserRef),
        ]);
        const alreadyFollowing = followerSnap.exists();
        const targetData = targetSnap.exists()
          ? (targetSnap.data() as Record<string, unknown>)
          : null;
        const targetStats =
          (targetData?.stats as Record<string, unknown> | undefined) || {};
        const curFc = Number(targetData?.followerCount ?? 0);
        const curSf = Number(targetStats.followers ?? 0);

        if (nextFollow && !alreadyFollowing) {
          tx.set(followerRef, {
            timestamp: serverTimestamp(),
            followedAt: serverTimestamp(),
          });
          tx.set(followingRef, {
            timestamp: serverTimestamp(),
            followedAt: serverTimestamp(),
          });
          tx.set(
            currentUserRef,
            { stats: { following: increment(1) } },
            { merge: true }
          );
          if (targetSnap.exists()) {
            tx.set(
              targetUserRef,
              {
                followerCount: increment(1),
                stats: { followers: increment(1) },
              },
              { merge: true }
            );
          }
        } else if (!nextFollow && alreadyFollowing) {
          tx.delete(followerRef);
          tx.delete(followingRef);
          tx.set(
            currentUserRef,
            { stats: { following: increment(-1) } },
            { merge: true }
          );
          if (targetSnap.exists() && curFc >= 1 && curSf >= 1) {
            tx.set(
              targetUserRef,
              {
                followerCount: increment(-1),
                stats: { followers: increment(-1) },
              },
              { merge: true }
            );
          }
        }
      });

      if (nextFollow) {
        const senderName =
          profile?.name || user.displayName || t("webAReader", "A Reader");
        const senderImg = profile?.profilePic || user.photoURL || "";
        addDoc(collection(db, "users", authorId, "notifications"), {
          senderId: user.uid,
          title: t("webUserStartedFollowingYou", "{name} started following you", {
            name: senderName,
          }),
          body: t("webUserStartedFollowingYou", "{name} started following you", {
            name: senderName,
          }),
          type: "follow",
          senderName,
          senderImg,
          relatedId: user.uid,
          timestamp: serverTimestamp(),
          isRead: false,
          needsUnreadIncrement: true,
        }).catch(() => {});
      }
    } catch {
      // Revert optimistic state on rules/network error
      setFollowingIds((prev) => {
        const n = new Set(prev);
        if (nextFollow) n.delete(authorId);
        else n.add(authorId);
        return n;
      });
      showToast("error", t("unknownError", "Could not update follow status."));
    } finally {
      setFollowBusyIds((prev) => {
        const n = new Set(prev);
        n.delete(authorId);
        return n;
      });
    }
  };

  // --- Share (Web Share API with Clipboard fallback) ---
  const handleShare = async (item: Teaser) => {
    const origin =
      typeof window !== "undefined" ? window.location.origin : "https://codex.app";
    const shareUrl = `${origin}/codys?cody=${encodeURIComponent(item.id)}`;
    const cleanQuote = item.teaserText.replace(/\*/g, "");
    const title = item.storyTitle || t("codyTitle", "Cody's");
    const text = `“${cleanQuote}” — ${getAuthorNameDisplay(item.authorName, t)}`;

    try {
      if (typeof navigator !== "undefined" && typeof navigator.share === "function") {
        await navigator.share({ title, text, url: shareUrl });
        return;
      }
    } catch (err: unknown) {
      // Ignore user cancellation on native share sheet
      if ((err as { name?: string } | null)?.name === "AbortError") return;
    }

    try {
      await navigator.clipboard.writeText(shareUrl);
      showToast(
        "success",
        t("codyBaglantisiKopyalandi", "Cody's link copied to clipboard!")
      );
    } catch {
      showToast("info", shareUrl);
    }
  };

  // --- Comments Drawer (bounded limit(30)) ---
  const openComments = async (item: Teaser) => {
    setActiveCommentTeaser(item);
    setComments([]);
    setLoadingComments(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "story_teasers", item.id, "comments"),
          orderBy("createdAt", "desc"),
          limit(30)
        )
      );
      setComments(
        snap.docs.map((d) => {
          const cd = d.data() as Record<string, unknown>;
          const ts = cd.createdAt as { toDate?: () => Date } | undefined;
          return {
            id: d.id,
            userId: cd.userId ? String(cd.userId) : undefined,
            userName: String(cd.userName || ""),
            userPic: sanitizeCoverUrl(cd.userPic),
            text: String(cd.text || ""),
            createdAt:
              ts && typeof ts.toDate === "function"
                ? ts.toDate().toISOString()
                : "",
          };
        })
      );
    } catch {
      setComments([]);
    } finally {
      setLoadingComments(false);
    }
  };

  const submitComment = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !activeCommentTeaser || !commentDraft.trim() || submittingComment) {
      return;
    }
    setSubmittingComment(true);
    const text = commentDraft.trim().slice(0, 1000);
    const userName =
      profile?.name || user.displayName || t("webAReader", "Reader");
    const userPic = profile?.profilePic || user.photoURL || "";
    try {
      const ref = await addDoc(
        collection(db, "story_teasers", activeCommentTeaser.id, "comments"),
        {
          userId: user.uid,
          userName,
          userPic,
          text,
          createdAt: serverTimestamp(),
        }
      );
      setComments((prev) => [
        {
          id: ref.id,
          userId: user.uid,
          userName,
          userPic,
          text,
          createdAt: new Date().toISOString(),
        },
        ...prev,
      ]);
      setCommentDraft("");
    } catch {
      showToast("error", t("unknownError", "Could not post comment."));
    } finally {
      setSubmittingComment(false);
    }
  };

  const handleDeleteComment = async (commentId: string) => {
    if (!user || !activeCommentTeaser) return;
    try {
      await deleteDoc(
        doc(db, "story_teasers", activeCommentTeaser.id, "comments", commentId)
      );
      setComments((prev) => prev.filter((c) => c.id !== commentId));
    } catch {
      showToast("error", t("unknownError", "Could not delete comment."));
    }
  };

  // --- One-Tap Tip Author (`sendTip`) ---
  const handleSendTip = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !tipTarget || sendingTip) return;
    if (tipTarget.authorId === user.uid) return;
    setSendingTip(true);
    setTipFeedback(null);
    try {
      const tipFn = httpsCallable<
        {
          authorId: string;
          amount: number;
          storyId?: string;
          storyTitle: string;
          chapterTitle: string;
        },
        { success: boolean; error?: string; message?: string }
      >(functions, "sendTip");
      const res = await tipFn({
        authorId: tipTarget.authorId,
        amount: tipAmount,
        ...(tipTarget.storyId ? { storyId: tipTarget.storyId } : {}),
        storyTitle: tipTarget.storyTitle || "Cody's",
        chapterTitle: "Cody's",
      });
      if (res.data?.success) {
        const recipient = getAuthorNameDisplay(tipTarget.authorName, t);
        setTipTarget(null);
        showToast(
          "success",
          t("webTipSentAuthor", "Sent {amount} Coins to {author}!", {
            amount: tipAmount,
            author: recipient,
          })
        );
      } else if (res.data?.error === "INSUFFICIENT_FUNDS") {
        setTipFeedback(
          t("insufficientCoins", "Insufficient Codex Coins balance.")
        );
      } else {
        setTipFeedback(t("providerTipFailed", "Could not send tip."));
      }
    } catch {
      setTipFeedback(t("providerTipFailed", "Could not send tip."));
    } finally {
      setSendingTip(false);
    }
  };

  // --- Boost Cody (`purchaseGrowthItem` with `itemType: 'teaser_boost'`, `itemId: teaser.id`) ---
  const handleBoostCody = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !boostTarget || boosting) return;
    if (boostTarget.authorId !== user.uid) return;
    setBoosting(true);
    setBoostError(null);
    try {
      const boostFn = httpsCallable<
        { itemType: "teaser_boost"; itemId: string; duration: "24h" | "48h" | "72h" },
        { success: boolean; error?: string; required?: number }
      >(functions, "purchaseGrowthItem");
      const res = await boostFn({
        itemType: "teaser_boost",
        itemId: boostTarget.id,
        duration: boostDuration,
      });
      if (res.data?.success) {
        const boostedId = boostTarget.id;
        setTeasers((prev) =>
          prev.map((x) => (x.id === boostedId ? { ...x, isBoosted: true } : x))
        );
        setSavedTeasers((prev) =>
          prev.map((x) => (x.id === boostedId ? { ...x, isBoosted: true } : x))
        );
        setBoostTarget(null);
        showToast(
          "success",
          t("webCodyBoostSuccess", "Your Cody is now boosted for {duration}!", {
            duration: boostDuration,
          })
        );
      } else if (res.data?.error === "INSUFFICIENT_FUNDS") {
        setBoostError(
          t("insufficientCoins", "Insufficient Codex Coins balance.")
        );
      } else {
        setBoostError(t("unknownError", "Could not boost Cody."));
      }
    } catch {
      setBoostError(t("unknownError", "Could not boost Cody."));
    } finally {
      setBoosting(false);
    }
  };

  // --- Report Cody (inline Folio modal writing to `reports`) ---
  const reportPresets = useMemo(
    () => [
      t("reportReasonSpam", "Spam or misleading"),
      t("reportReasonHarassment", "Harassment or hate speech"),
      t("reportReasonInappropriateProfile", "Inappropriate content"),
      t("reportReasonImpersonation", "Impersonation or copyright"),
    ],
    [t]
  );

  const handleSubmitReport = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !reportTarget || submittingReport) return;
    const cleanReason = reportReason.trim();
    if (!cleanReason) return;
    setSubmittingReport(true);
    try {
      await addDoc(collection(db, "reports"), {
        userId: user.uid,
        reporterId: user.uid,
        reportedUserId: reportTarget.authorId,
        targetType: "teaser",
        targetId: reportTarget.id,
        storyId: reportTarget.storyId || "",
        targetName: (reportTarget.storyTitle || reportTarget.authorName || "")
          .trim()
          .slice(0, 200),
        reason: cleanReason.slice(0, 500),
        details: reportDetails.trim().slice(0, 1000),
        type: "teaser_report",
        status: "pending",
        timestamp: serverTimestamp(),
        createdAt: serverTimestamp(),
      });
      setReportTarget(null);
      setReportReason("");
      setReportDetails("");
      showToast("success", t("reportSent", "Report sent."));
    } catch {
      showToast("error", t("unknownError", "Could not submit report."));
    } finally {
      setSubmittingReport(false);
    }
  };

  // --- Delete Teaser (author or admin) ---
  const handleConfirmDelete = async () => {
    if (!user || !deleteTarget || deleting) return;
    const isAdminUser = profile?.role === "admin" || profile?.isAdmin === true;
    if (deleteTarget.authorId !== user.uid && !isAdminUser) return;
    setDeleting(true);
    try {
      await deleteDoc(doc(db, "story_teasers", deleteTarget.id));
      setTeasers((prev) => prev.filter((x) => x.id !== deleteTarget.id));
      setSavedTeasers((prev) => prev.filter((x) => x.id !== deleteTarget.id));
      setDeleteTarget(null);
      showToast("info", t("webCodyDeleted", "Cody deleted."));
    } catch {
      showToast("error", t("unknownError", "Could not delete Cody."));
    } finally {
      setDeleting(false);
    }
  };

  // --- Create Cody ---
  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !quoteText.trim() || creating) return;
    setCreating(true);
    try {
      let bgUrl = "";
      if (bgFile) {
        const folder = selectedStoryId || "independent";
        bgUrl = await uploadCompressedWebImage({
          file: bgFile,
          storagePath: `story_teasers_media/${folder}/${user.uid}_${Date.now()}.jpg`,
          preset: "post",
        });
      }
      const chosenStory = myStories.find((s) => s.id === selectedStoryId);
      const authorName =
        profile?.name || user.displayName || t("codexAuthor", "Codex Author");
      await addDoc(collection(db, "story_teasers"), {
        ...(selectedStoryId ? { storyId: selectedStoryId } : {}),
        authorId: user.uid,
        authorName,
        authorPic: profile?.profilePic || user.photoURL || "",
        storyTitle: chosenStory?.title || "",
        storyAuthorName: authorName,
        category: chosenStory?.category || "",
        teaserText: quoteText.trim().slice(0, 300),
        description: descriptionText.trim().slice(0, 160),
        backgroundImageUrl: bgUrl,
        gradientColors: GRADIENT_PRESETS[gradientIdx],
        likesCount: 0,
        viewsCount: 0,
        createdAt: serverTimestamp(),
      });
      setQuoteText("");
      setDescriptionText("");
      setSelectedStoryId("");
      setBgFile(null);
      setCreateOpen(false);
      showToast("success", t("codySuccess", "Cody published!"));
      await loadInitialTeasers();
    } catch {
      showToast("error", t("unknownError", "Could not publish Cody."));
    } finally {
      setCreating(false);
    }
  };

  const isAdminUser = profile?.role === "admin" || profile?.isAdmin === true;

  // --- Shared Right Action Rail for Reel Card ---
  const renderReelCard = (item: Teaser, idx: number) => {
    const c1 = item.gradientColors[0] || "#0E1017";
    const c2 = item.gradientColors[1] || "#F97316";
    const liked = likedIds.has(item.id);
    const saved = savedIds.has(item.id);
    const isOwner = Boolean(user && item.authorId === user.uid);
    const canDelete = Boolean(user && (isOwner || isAdminUser));
    const isFollowing = followingIds.has(item.authorId);
    const followBusy = followBusyIds.has(item.authorId);
    const meta = resolveTeaserMeta(item);
    const isAudioPlaying = playingAudioId === item.id;
    const isAudioLoading = audioLoadingId === item.id;
    const displayAuthor = getAuthorNameDisplay(item.authorName, t);
    const categoryLabel = meta.category
      ? getTranslatedCategory(meta.category, t)
      : item.storyId
        ? t("story", "Story")
        : t("independentPost", "Independent");

    return (
      <article
        key={item.id}
        ref={(el) => {
          if (el) cardRefsMap.current.set(item.id, el);
          else cardRefsMap.current.delete(item.id);
        }}
        data-teaser-id={item.id}
        data-reel-index={idx}
        onDoubleClick={() => handleCardDoubleClick(item)}
        style={{ background: `linear-gradient(155deg, ${c1}, ${c2})` }}
        className="relative h-full min-h-[560px] w-full snap-start snap-always rounded-[26px] overflow-hidden border border-white/15 bg-[#0E1017] text-[#FAF7F2] shadow-2xl flex flex-col justify-between select-none"
      >
        {/* Background Cover + Nocturnal Literary Vignette Scrim */}
        {item.backgroundImageUrl && (
          <SafeImg
            src={item.backgroundImageUrl}
            alt={item.storyTitle || displayAuthor}
            className="absolute inset-0 h-full w-full object-cover"
          />
        )}
        <div
          className="absolute inset-0 pointer-events-none"
          style={{
            background:
              "linear-gradient(to bottom, rgba(14,16,23,0.72) 0%, rgba(14,16,23,0.42) 45%, rgba(14,16,23,0.95) 100%)",
          }}
        />

        {/* Top Bar: Badges + Reel Counter */}
        <div className="relative z-10 flex items-center justify-between gap-2 px-5 pt-5">
          <div className="flex flex-wrap items-center gap-1.5 min-w-0">
            <span className="rounded-[6px] border border-[#F97316]/45 bg-[#F97316]/20 px-2 py-0.5 folio-mono text-[10px] font-bold uppercase text-[#F97316] backdrop-blur-md">
              {categoryLabel}
            </span>
            {item.isBoosted && (
              <span className="inline-flex items-center gap-1 rounded-[6px] border border-amber-400/50 bg-amber-400/20 px-2 py-0.5 folio-mono text-[10px] font-bold uppercase text-amber-300 backdrop-blur-md">
                <Rocket className="h-3 w-3" />
                {t("ecoV2CodysBoostedBadge", "FEATURED")}
              </span>
            )}
            {meta.isFanCody && (
              <span className="inline-flex items-center gap-1 rounded-[6px] border border-[#3FA7B8]/50 bg-[#0E4D64]/70 px-2 py-0.5 folio-mono text-[10px] font-bold uppercase text-[#7DD3FC] backdrop-blur-md">
                <Sparkles className="h-3 w-3" />
                {t("webFanCodyBadge", "FAN-CODY")}
              </span>
            )}
          </div>
          <div className="flex items-center gap-2 shrink-0">
            <span className="inline-flex items-center gap-1 rounded-full border border-white/15 bg-[#0E1017]/75 px-2.5 py-1 folio-mono text-[10px] text-[#FAF7F2]/85 backdrop-blur-md">
              <Eye className="h-3 w-3 text-[#F97316]" />
              {formatCompactCount(item.viewsCount)}
            </span>
            <span className="rounded-full border border-white/15 bg-[#0E1017]/75 px-2.5 py-1 folio-mono text-[10px] text-[#FAF7F2]/80 backdrop-blur-md">
              {idx + 1} / {visibleList.length}
            </span>
          </div>
        </div>

        {/* Center Editorial Literary Quote Stage */}
        <div className="relative z-10 my-auto px-6 pr-20 text-center space-y-4">
          <div className="mx-auto h-[3px] w-8 rounded-full bg-[#F97316]" />
          <p className="font-serif italic text-xl sm:text-[26px] leading-snug text-[#FAF7F2] drop-shadow-[0_2px_12px_rgba(0,0,0,0.65)] line-clamp-7">
            “<HighlightedQuote text={item.teaserText} />”
          </p>
          <div className="mx-auto h-[3px] w-8 rounded-full bg-[#F97316]" />

          {/* Audio Cody Playback Toggle (when audioUrl is present) */}
          {item.audioUrl && (
            <div className="pt-1 flex justify-center">
              <button
                type="button"
                onClick={(e) => {
                  e.stopPropagation();
                  void toggleAudio(item);
                }}
                className={`inline-flex items-center gap-2 rounded-full border px-4 py-2 folio-mono text-[11px] font-bold uppercase transition-all cursor-pointer backdrop-blur-md ${
                  isAudioPlaying
                    ? "border-[#F97316] bg-[#F97316]/25 text-[#FAF7F2] shadow-[0_0_20px_rgba(249,115,22,0.35)]"
                    : "border-white/20 bg-[#0E1017]/75 text-[#FAF7F2] hover:border-[#F97316]/60"
                }`}
              >
                {isAudioLoading ? (
                  <Loader2 className="h-4 w-4 animate-spin text-[#F97316]" />
                ) : isAudioPlaying ? (
                  <Pause className="h-4 w-4 text-[#F97316]" />
                ) : (
                  <Volume2 className="h-4 w-4 text-[#F97316]" />
                )}
                <span>
                  {isAudioPlaying
                    ? t("webPauseAudioCody", "Pause Audio")
                    : t("webPlayAudioCody", "Listen Audio Cody")}
                </span>
              </button>
            </div>
          )}
        </div>

        {/* Double-Tap Heart Burst */}
        {heartBurstId === item.id && (
          <div className="pointer-events-none absolute inset-0 z-20 flex items-center justify-center">
            <Heart className="h-20 w-20 fill-[#F97316] text-[#F97316] animate-ping" />
          </div>
        )}

        {/* Right Action Rail: Follow, Like, Comment, Save, Share, Tip/Boost, Report, Delete */}
        <div className="absolute right-3 bottom-28 z-20 flex flex-col items-center gap-2.5">
          {/* Author Avatar + Follow Toggle */}
          {item.authorId && (
            <div className="relative flex flex-col items-center">
              <Link
                prefetch={false}
                href={`/user/${encodeURIComponent(item.authorId)}`}
                className="h-11 w-11 rounded-full overflow-hidden border-2 border-[#FAF7F2]/80 bg-[#161923] flex items-center justify-center shadow-lg"
                title={displayAuthor}
              >
                <SafeImg
                  src={item.authorPic}
                  alt={displayAuthor}
                  className="h-full w-full object-cover"
                  fallback={
                    <span className="folio-display text-sm font-bold text-[#F97316]">
                      {displayAuthor.slice(0, 1).toUpperCase()}
                    </span>
                  }
                />
              </Link>
              {!isOwner && (
                <button
                  type="button"
                  disabled={followBusy}
                  onClick={() => void toggleFollowAuthor(item.authorId)}
                  aria-label={
                    isFollowing
                      ? t("following", "Following")
                      : t("follow", "Follow")
                  }
                  title={
                    isFollowing
                      ? t("following", "Following")
                      : t("follow", "Follow")
                  }
                  className={`-mt-2.5 h-6 w-6 rounded-full border flex items-center justify-center transition-colors cursor-pointer ${
                    isFollowing
                      ? "border-emerald-400 bg-emerald-600 text-white"
                      : "border-[#0E1017] bg-[#F97316] text-[#0E1017] hover:bg-[#EA580C] hover:text-white"
                  }`}
                >
                  {isFollowing ? (
                    <UserCheck className="h-3.5 w-3.5" />
                  ) : (
                    <UserPlus className="h-3.5 w-3.5" />
                  )}
                </button>
              )}
            </div>
          )}

          {/* Like */}
          <button
            type="button"
            onClick={() => void toggleLike(item)}
            aria-label={t("like", "Like")}
            className="flex flex-col items-center gap-0.5 cursor-pointer group"
          >
            <span
              className={`h-11 w-11 rounded-full border backdrop-blur-md flex items-center justify-center transition-transform group-active:scale-90 ${
                liked
                  ? "border-[#F97316] bg-[#F97316]/25 text-[#F97316]"
                  : "border-white/20 bg-[#0E1017]/65 text-[#FAF7F2] hover:border-[#F97316]/60"
              }`}
            >
              <Heart className={`h-5 w-5 ${liked ? "fill-current" : ""}`} />
            </span>
            <span className="folio-mono text-[10px] font-bold text-[#FAF7F2]/90">
              {formatCompactCount(item.likesCount)}
            </span>
          </button>

          {/* Comment */}
          <button
            type="button"
            onClick={() => void openComments(item)}
            aria-label={t("comments", "Comment")}
            className="flex flex-col items-center gap-0.5 cursor-pointer group"
          >
            <span className="h-11 w-11 rounded-full border border-white/20 bg-[#0E1017]/65 text-[#FAF7F2] backdrop-blur-md flex items-center justify-center hover:border-[#F97316]/60 transition-transform group-active:scale-90">
              <MessageCircle className="h-5 w-5" />
            </span>
            <span className="folio-mono text-[9.5px] text-[#FAF7F2]/80">
              {item.commentsCount > 0
                ? formatCompactCount(item.commentsCount)
                : t("comments", "Comment")}
            </span>
          </button>

          {/* Save */}
          <button
            type="button"
            onClick={() => void toggleSave(item)}
            aria-label={t("saved", "Save")}
            className="flex flex-col items-center gap-0.5 cursor-pointer group"
          >
            <span
              className={`h-11 w-11 rounded-full border backdrop-blur-md flex items-center justify-center transition-transform group-active:scale-90 ${
                saved
                  ? "border-[#F97316] bg-[#F97316]/25 text-[#F97316]"
                  : "border-white/20 bg-[#0E1017]/65 text-[#FAF7F2] hover:border-[#F97316]/60"
              }`}
            >
              <Bookmark className={`h-5 w-5 ${saved ? "fill-current" : ""}`} />
            </span>
            <span className="folio-mono text-[9.5px] text-[#FAF7F2]/80">
              {t("saved", "Saved")}
            </span>
          </button>

          {/* Share */}
          <button
            type="button"
            onClick={() => void handleShare(item)}
            aria-label={t("quoteShare", "Share")}
            className="flex flex-col items-center gap-0.5 cursor-pointer group"
          >
            <span className="h-11 w-11 rounded-full border border-white/20 bg-[#0E1017]/65 text-[#FAF7F2] backdrop-blur-md flex items-center justify-center hover:border-[#F97316]/60 transition-transform group-active:scale-90">
              <Share2 className="h-5 w-5" />
            </span>
            <span className="folio-mono text-[9.5px] text-[#FAF7F2]/80">
              {t("quoteShare", "Share")}
            </span>
          </button>

          {/* Boost Cody (Author) OR One-Tap Tip + Report (Viewer) */}
          {isOwner ? (
            <button
              type="button"
              onClick={() => {
                setBoostDuration("24h");
                setBoostError(null);
                setBoostTarget(item);
              }}
              aria-label={t("ecoV2CodysBoostBtn", "Boost Cody")}
              className="flex flex-col items-center gap-0.5 cursor-pointer group"
            >
              <span className="h-11 w-11 rounded-full border border-amber-400/55 bg-amber-500/20 text-amber-300 backdrop-blur-md flex items-center justify-center hover:bg-amber-500/35 transition-transform group-active:scale-90">
                <Rocket className="h-5 w-5" />
              </span>
              <span className="folio-mono text-[9.5px] font-bold text-amber-300">
                {t("webBoostShort", "Boost")}
              </span>
            </button>
          ) : (
            <>
              {item.authorId && (
                <button
                  type="button"
                  onClick={() => {
                    if (!user) {
                      router.push("/login?next=%2Fcodys");
                      return;
                    }
                    setTipAmount(10);
                    setTipFeedback(null);
                    setTipTarget(item);
                  }}
                  aria-label={t("ecoV2CodysTipAuthor", "Tip Author")}
                  className="flex flex-col items-center gap-0.5 cursor-pointer group"
                >
                  <span className="h-11 w-11 rounded-full border border-[#F97316]/60 bg-[#F97316]/25 text-[#F97316] backdrop-blur-md flex items-center justify-center hover:bg-[#F97316]/40 transition-transform group-active:scale-90">
                    <Coins className="h-5 w-5" />
                  </span>
                  <span className="folio-mono text-[9.5px] font-bold text-[#F97316]">
                    {t("webTipShort", "Tip")}
                  </span>
                </button>
              )}

              <button
                type="button"
                onClick={() => {
                  if (!user) {
                    router.push("/login?next=%2Fcodys");
                    return;
                  }
                  setReportReason(reportPresets[0] || "");
                  setReportDetails("");
                  setReportTarget(item);
                }}
                aria-label={t("ecoV2CodysReportBtn", "Report Cody")}
                className="flex flex-col items-center gap-0.5 cursor-pointer group"
              >
                <span className="h-10 w-10 rounded-full border border-white/15 bg-[#0E1017]/65 text-[#FAF7F2]/75 backdrop-blur-md flex items-center justify-center hover:text-red-400 hover:border-red-400/50 transition-transform group-active:scale-90">
                  <Flag className="h-4 w-4" />
                </span>
                <span className="folio-mono text-[9px] text-[#FAF7F2]/70">
                  {t("report", "Report")}
                </span>
              </button>
            </>
          )}

          {canDelete && (
            <button
              type="button"
              onClick={() => setDeleteTarget(item)}
              aria-label={t("webDeleteCody", "Delete Cody")}
              className="h-9 w-9 rounded-full border border-white/15 bg-[#0E1017]/65 text-[#FAF7F2]/70 backdrop-blur-md flex items-center justify-center hover:text-red-400 hover:border-red-400/50 cursor-pointer"
            >
              <Trash2 className="h-4 w-4" />
            </button>
          )}
        </div>

        {/* Bottom Nocturnal Literary Bento Meta Bar */}
        <div className="relative z-10 p-4 pr-16">
          <div className="rounded-[18px] border border-white/12 bg-[#0E1017]/88 backdrop-blur-md p-3.5 space-y-2.5">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2 min-w-0">
                <Link
                  prefetch={false}
                  href={`/user/${encodeURIComponent(item.authorId)}`}
                  className="text-xs font-bold text-[#FAF7F2] hover:text-[#F97316] truncate"
                >
                  {displayAuthor}
                </Link>
                {item.createdAt && (
                  <span className="folio-mono text-[10px] text-[#FAF7F2]/55 shrink-0">
                    · {formatRelativeTr(item.createdAt, t, locale)}
                  </span>
                )}
              </div>
              {meta.readingMinutes && meta.readingMinutes > 0 && (
                <span className="inline-flex items-center gap-1 folio-mono text-[10px] text-[#FAF7F2]/65 shrink-0">
                  <Clock className="h-3 w-3 text-[#F97316]" />
                  {t("sleepTimerDk", "{minutes} min", {
                    minutes: meta.readingMinutes,
                  })}
                </span>
              )}
            </div>

            {item.description && (
              <p className="text-xs text-[#FAF7F2]/80 line-clamp-2 leading-relaxed">
                {item.description}
              </p>
            )}

            {item.storyId && item.storyTitle && (
              <Link
                prefetch={false}
                href={`/story/${encodeURIComponent(item.storyId)}`}
                className="flex items-center justify-between gap-2 rounded-[12px] border border-[#F97316]/45 bg-[#F97316]/15 hover:bg-[#F97316]/25 px-3 py-2 transition-colors group"
              >
                <div className="flex items-center gap-2 min-w-0">
                  <BookOpen className="h-4 w-4 text-[#F97316] shrink-0" />
                  <div className="min-w-0">
                    <div className="folio-display text-xs font-bold text-[#FAF7F2] truncate">
                      {item.storyTitle}
                    </div>
                    {meta.isFanCody && meta.storyAuthorName && (
                      <div className="folio-mono text-[9.5px] text-[#7DD3FC] truncate">
                        {t("webFanCodyOriginalAuthor", "Story by {author}", {
                          author: meta.storyAuthorName,
                        })}
                      </div>
                    )}
                  </div>
                </div>
                <span className="folio-mono text-[10px] font-bold uppercase text-[#F97316] shrink-0 group-hover:translate-x-0.5 transition-transform">
                  {t("readNow", "Read")} →
                </span>
              </Link>
            )}
          </div>
        </div>
      </article>
    );
  };

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-6 sm:px-6 lg:px-8 space-y-5">
      {/* Nocturnal Literary Header Hero */}
      <section className="rounded-[24px] border border-[#2C3245] bg-[#0E1017] text-[#FAF7F2] p-5 sm:p-7 flex flex-wrap items-center justify-between gap-4 shadow-xl">
        <div className="space-y-1.5">
          <span className="inline-flex items-center gap-1.5 rounded-[6px] border border-[#F97316]/40 bg-[#F97316]/15 px-2.5 py-1 folio-mono text-[10.5px] font-bold uppercase text-[#F97316]">
            <Flame className="h-3.5 w-3.5" />
            {t("webCodysBadge", "QUOTES & TEASER FEED")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold text-[#FAF7F2]">
            {t("codyTitle", "Cody's")}
          </h1>
          <p className="text-xs sm:text-sm text-[#B2B7C4] max-w-xl">
            {t(
              "webCodysSubtitle",
              "Striking quotes from stories, short teasers and visual cards."
            )}
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => {
              setTab("feed");
              setActiveReelIdx(0);
            }}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "feed"
                ? "folio-btn-coral"
                : "!bg-white/8 !text-[#FAF7F2] !border-white/15 hover:!bg-white/15"
            }`}
          >
            {t("webExploreFeed", "Discover Feed")}
          </button>
          <button
            type="button"
            onClick={() => {
              setTab("saved");
              setActiveReelIdx(0);
            }}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "saved"
                ? "folio-btn-coral"
                : "!bg-white/8 !text-[#FAF7F2] !border-white/15 hover:!bg-white/15"
            }`}
          >
            {t("saved", "Saved")} ({savedIds.size})
          </button>
          <button
            type="button"
            onClick={() => {
              setViewMode((m) => (m === "reel" ? "grid" : "reel"));
              setActiveReelIdx(0);
            }}
            className="folio-btn !py-2 !px-3.5 !text-xs !bg-white/8 !text-[#FAF7F2] !border-white/15 hover:!border-[#F97316]/60 cursor-pointer"
          >
            {viewMode === "reel" ? (
              <LayoutGrid className="h-3.5 w-3.5 text-[#F97316]" />
            ) : (
              <Play className="h-3.5 w-3.5 text-[#F97316]" />
            )}
            <span>
              {viewMode === "reel"
                ? t("webGridView", "Grid")
                : t("webReelView", "Reels")}
            </span>
          </button>
          <button
            type="button"
            onClick={() => {
              if (!user) {
                router.push("/login?next=%2Fcodys");
                return;
              }
              setCreateOpen(true);
            }}
            className="folio-btn !py-2 !px-4 !text-xs !bg-[#FAF7F2] !text-[#0E1017] !border-[#FAF7F2] hover:!bg-[#F97316] hover:!text-[#0E1017] hover:!border-[#F97316] cursor-pointer"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>{t("createCody", "Create Cody")}</span>
          </button>
        </div>
      </section>

      {/* Category & Audio Filter Pills */}
      <div className="flex items-center gap-2 overflow-x-auto pb-1 folio-scroll">
        <button
          type="button"
          onClick={() => {
            setSelectedFilter("all");
            setActiveReelIdx(0);
          }}
          className={`shrink-0 rounded-full border px-3.5 py-1.5 folio-mono text-[11px] font-bold uppercase transition-colors cursor-pointer ${
            selectedFilter === "all"
              ? "border-[#F97316] bg-[#F97316] text-[#0E1017]"
              : "border-border-subtle bg-card text-ink-secondary hover:border-[#F97316]/50"
          }`}
        >
          {t("all", "All")}
        </button>
        <button
          type="button"
          onClick={() => {
            setSelectedFilter("audio");
            setActiveReelIdx(0);
          }}
          className={`shrink-0 inline-flex items-center gap-1.5 rounded-full border px-3.5 py-1.5 folio-mono text-[11px] font-bold uppercase transition-colors cursor-pointer ${
            selectedFilter === "audio"
              ? "border-[#F97316] bg-[#F97316] text-[#0E1017]"
              : "border-border-subtle bg-card text-ink-secondary hover:border-[#F97316]/50"
          }`}
        >
          <Headphones className="h-3.5 w-3.5" />
          <span>{t("audioUpper", "AUDIO")}</span>
        </button>
        {GENRE_PILLS.map((genre) => {
          const active = selectedFilter === genre.slug;
          return (
            <button
              key={genre.slug}
              type="button"
              onClick={() => {
                setSelectedFilter(genre.slug);
                setActiveReelIdx(0);
              }}
              className={`shrink-0 rounded-full border px-3.5 py-1.5 folio-mono text-[11px] font-bold uppercase transition-colors cursor-pointer ${
                active
                  ? "border-[#F97316] bg-[#F97316] text-[#0E1017]"
                  : "border-border-subtle bg-card text-ink-secondary hover:border-[#F97316]/50"
              }`}
            >
              {getTranslatedCategory(genre.canonicalCategory, t)}
            </button>
          );
        })}
      </div>

      {/* Inline Toast Feedback */}
      {toast && (
        <div
          className={`fixed bottom-5 right-5 z-50 rounded-[14px] border px-4 py-2.5 text-xs font-bold shadow-2xl flex items-center gap-2 backdrop-blur-md ${
            toast.type === "error"
              ? "border-red-500/50 bg-[#0E1017]/95 text-red-400"
              : toast.type === "success"
                ? "border-emerald-500/50 bg-[#0E1017]/95 text-emerald-400"
                : "border-[#F97316]/50 bg-[#0E1017]/95 text-[#FAF7F2]"
          }`}
        >
          <span>{toast.text}</span>
          <button
            type="button"
            onClick={() => setToast(null)}
            className="cursor-pointer opacity-75 hover:opacity-100"
          >
            <X className="h-3.5 w-3.5" />
          </button>
        </div>
      )}

      {/* Main Content Area: Loading / Empty / Snap-Y Reel Feed / Grid View */}
      {loading ? (
        <div className="mx-auto max-w-[460px]">
          <div className="h-[68vh] min-h-[540px] rounded-[26px] border border-[#2C3245] bg-[#161923] animate-pulse" />
        </div>
      ) : visibleList.length === 0 ? (
        <div className="folio-bento p-12 text-center space-y-3">
          <p className="text-sm text-ink-muted">
            {tab === "saved"
              ? t("noSavedTeasers", "You haven't saved any Codys yet.")
              : selectedFilter !== "all"
                ? t("webNoCodysInFilter", "No Codys matched this filter yet.")
                : t("codyEmpty", "No Codys yet.")}
          </p>
          {selectedFilter !== "all" && (
            <button
              type="button"
              onClick={() => setSelectedFilter("all")}
              className="folio-btn folio-btn-outline !text-xs cursor-pointer"
            >
              {t("all", "All")}
            </button>
          )}
          {tab === "feed" && hasMore && selectedFilter !== "all" && (
            <button
              type="button"
              disabled={loadingMore}
              onClick={() => void handleLoadMore()}
              className="folio-btn folio-btn-coral !text-xs cursor-pointer ml-2"
            >
              {loadingMore ? (
                <Loader2 className="h-3.5 w-3.5 animate-spin" />
              ) : (
                t("loadMore", "Load More")
              )}
            </button>
          )}
        </div>
      ) : viewMode === "reel" ? (
        <div className="relative mx-auto max-w-[460px] flex items-center gap-3">
          {/* Smooth Vertical snap-y snap-mandatory Reel Container */}
          <div
            ref={reelContainerRef}
            className="h-[76vh] min-h-[560px] max-h-[820px] w-full overflow-y-auto snap-y snap-mandatory scroll-smooth rounded-[26px] space-y-4 folio-scroll"
          >
            {visibleList.map((item, idx) => renderReelCard(item, idx))}

            {tab === "feed" && hasMore && (
              <div className="snap-start py-6 flex justify-center">
                <button
                  type="button"
                  disabled={loadingMore}
                  onClick={() => void handleLoadMore()}
                  className="folio-btn folio-btn-coral !py-2.5 !px-6 !text-xs cursor-pointer disabled:opacity-50"
                >
                  {loadingMore ? (
                    <Loader2 className="h-4 w-4 animate-spin" />
                  ) : (
                    t("loadMore", "Load More")
                  )}
                </button>
              </div>
            )}
          </div>

          {/* Desktop Vertical Reel Stepper Controls */}
          <div className="hidden sm:flex flex-col gap-2 shrink-0">
            <button
              type="button"
              disabled={activeReelIdx <= 0}
              onClick={() => scrollToReelIndex(activeReelIdx - 1)}
              aria-label={t("previous", "Previous")}
              className="h-11 w-11 rounded-full border border-[#2C3245] bg-[#0E1017] text-[#FAF7F2] flex items-center justify-center hover:border-[#F97316] disabled:opacity-35 cursor-pointer"
            >
              <ChevronUp className="h-5 w-5" />
            </button>
            <button
              type="button"
              disabled={activeReelIdx >= visibleList.length - 1}
              onClick={() => scrollToReelIndex(activeReelIdx + 1)}
              aria-label={t("next", "Next")}
              className="h-11 w-11 rounded-full border border-[#F97316] bg-[#F97316] text-[#0E1017] flex items-center justify-center hover:bg-[#EA580C] hover:text-white disabled:opacity-35 cursor-pointer"
            >
              <ChevronDown className="h-5 w-5" />
            </button>
          </div>
        </div>
      ) : (
        <div className="space-y-6">
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            {visibleList.map((item, idx) => {
              const c1 = item.gradientColors[0] || "#0E1017";
              const c2 = item.gradientColors[1] || "#F97316";
              const liked = likedIds.has(item.id);
              const saved = savedIds.has(item.id);
              const isOwner = Boolean(user && item.authorId === user.uid);
              const canDelete = Boolean(user && (isOwner || isAdminUser));
              const isFollowing = followingIds.has(item.authorId);
              const meta = resolveTeaserMeta(item);
              const isAudioPlaying = playingAudioId === item.id;
              const displayAuthor = getAuthorNameDisplay(item.authorName, t);
              const categoryLabel = meta.category
                ? getTranslatedCategory(meta.category, t)
                : "";

              return (
                <article
                  key={item.id}
                  ref={(el) => {
                    if (el) cardRefsMap.current.set(item.id, el);
                    else cardRefsMap.current.delete(item.id);
                  }}
                  data-teaser-id={item.id}
                  data-reel-index={idx}
                  className="rounded-[22px] border border-[#2C3245] bg-[#0E1017] text-[#FAF7F2] overflow-hidden flex flex-col shadow-lg"
                >
                  <div
                    style={{
                      background: `linear-gradient(145deg, ${c1}, ${c2})`,
                    }}
                    className="relative p-5 min-h-[280px] flex flex-col justify-between overflow-hidden"
                  >
                    {item.backgroundImageUrl && (
                      <SafeImg
                        src={item.backgroundImageUrl}
                        alt={item.storyTitle || displayAuthor}
                        className="absolute inset-0 h-full w-full object-cover"
                      />
                    )}
                    <div
                      className="absolute inset-0 pointer-events-none"
                      style={{
                        background:
                          "linear-gradient(to top, rgba(14,16,23,0.92), rgba(14,16,23,0.38))",
                      }}
                    />

                    <div className="relative z-10 flex items-center justify-between gap-2 text-xs">
                      <div className="flex items-center gap-2 min-w-0">
                        <Link
                          prefetch={false}
                          href={`/user/${encodeURIComponent(item.authorId)}`}
                          className="font-bold text-[#FAF7F2] hover:text-[#F97316] truncate"
                        >
                          {displayAuthor}
                        </Link>
                        {!isOwner && item.authorId && (
                          <button
                            type="button"
                            onClick={() => void toggleFollowAuthor(item.authorId)}
                            className={`rounded-full px-2 py-0.5 folio-mono text-[9.5px] font-bold cursor-pointer ${
                              isFollowing
                                ? "bg-emerald-500/20 text-emerald-300 border border-emerald-400/40"
                                : "bg-[#F97316] text-[#0E1017]"
                            }`}
                          >
                            {isFollowing
                              ? t("following", "Following")
                              : t("follow", "Follow")}
                          </button>
                        )}
                      </div>
                      <span className="folio-mono text-[10px] text-[#FAF7F2]/70 shrink-0">
                        {formatRelativeTr(item.createdAt, t, locale)}
                      </span>
                    </div>

                    <div className="relative z-10 flex flex-wrap gap-1.5 mt-2">
                      {categoryLabel && (
                        <span className="rounded-[6px] border border-[#F97316]/40 bg-[#F97316]/15 px-2 py-0.5 folio-mono text-[9.5px] font-bold uppercase text-[#F97316]">
                          {categoryLabel}
                        </span>
                      )}
                      {item.isBoosted && (
                        <span className="inline-flex items-center gap-1 rounded-[6px] border border-amber-400/50 bg-amber-400/20 px-2 py-0.5 folio-mono text-[9.5px] font-bold text-amber-300">
                          <Rocket className="h-3 w-3" />
                          {t("ecoV2CodysBoostedBadge", "FEATURED")}
                        </span>
                      )}
                      {meta.isFanCody && (
                        <span className="inline-flex items-center gap-1 rounded-[6px] border border-[#3FA7B8]/50 bg-[#0E4D64]/70 px-2 py-0.5 folio-mono text-[9.5px] font-bold text-[#7DD3FC]">
                          <Sparkles className="h-3 w-3" />
                          {t("webFanCodyBadge", "FAN-CODY")}
                        </span>
                      )}
                    </div>

                    <p className="relative z-10 font-serif italic text-lg leading-relaxed my-4 text-[#FAF7F2] line-clamp-5">
                      “<HighlightedQuote text={item.teaserText} />”
                    </p>

                    <div className="relative z-10 flex flex-wrap items-center justify-between gap-2">
                      {item.storyId && item.storyTitle ? (
                        <Link
                          prefetch={false}
                          href={`/story/${encodeURIComponent(item.storyId)}`}
                          className="inline-flex items-center gap-1.5 rounded-[10px] border border-[#F97316]/40 bg-[#0E1017]/75 px-3 py-1.5 text-xs font-bold text-[#FAF7F2] hover:border-[#F97316] max-w-[230px]"
                        >
                          <BookOpen className="h-3.5 w-3.5 text-[#F97316] shrink-0" />
                          <span className="truncate">{item.storyTitle}</span>
                        </Link>
                      ) : (
                        <span />
                      )}

                      {item.audioUrl && (
                        <button
                          type="button"
                          onClick={() => void toggleAudio(item)}
                          className="inline-flex items-center gap-1.5 rounded-full border border-[#F97316]/50 bg-[#0E1017]/80 px-3 py-1 folio-mono text-[10px] font-bold text-[#F97316] cursor-pointer"
                        >
                          {isAudioPlaying ? (
                            <Pause className="h-3.5 w-3.5" />
                          ) : (
                            <Volume2 className="h-3.5 w-3.5" />
                          )}
                          <span>{t("audioUpper", "AUDIO")}</span>
                        </button>
                      )}
                    </div>
                  </div>

                  {/* Card Footer Actions */}
                  <div className="p-3 flex flex-wrap items-center justify-between gap-2 bg-[#161923] border-t border-white/10">
                    <div className="flex items-center gap-1.5">
                      <button
                        type="button"
                        onClick={() => void toggleLike(item)}
                        className={`inline-flex items-center gap-1 rounded-[10px] border px-2.5 py-1.5 text-xs font-bold cursor-pointer ${
                          liked
                            ? "border-[#F97316] bg-[#F97316]/20 text-[#F97316]"
                            : "border-white/15 bg-white/5 text-[#FAF7F2] hover:border-[#F97316]/50"
                        }`}
                      >
                        <Heart className={`h-3.5 w-3.5 ${liked ? "fill-current" : ""}`} />
                        <span className="folio-mono text-[11px]">
                          {formatCompactCount(item.likesCount)}
                        </span>
                      </button>
                      <button
                        type="button"
                        onClick={() => void openComments(item)}
                        className="inline-flex items-center gap-1 rounded-[10px] border border-white/15 bg-white/5 px-2.5 py-1.5 text-xs text-[#FAF7F2] hover:border-[#F97316]/50 cursor-pointer"
                      >
                        <MessageCircle className="h-3.5 w-3.5" />
                      </button>
                      <button
                        type="button"
                        onClick={() => void handleShare(item)}
                        className="inline-flex items-center gap-1 rounded-[10px] border border-white/15 bg-white/5 px-2.5 py-1.5 text-xs text-[#FAF7F2] hover:border-[#F97316]/50 cursor-pointer"
                      >
                        <Share2 className="h-3.5 w-3.5" />
                      </button>
                    </div>

                    <div className="flex items-center gap-1.5">
                      {isOwner ? (
                        <button
                          type="button"
                          onClick={() => {
                            setBoostDuration("24h");
                            setBoostError(null);
                            setBoostTarget(item);
                          }}
                          title={t("ecoV2CodysBoostBtn", "Boost Cody")}
                          className="inline-flex items-center gap-1 rounded-[10px] border border-amber-400/45 bg-amber-400/15 px-2.5 py-1.5 folio-mono text-[10.5px] font-bold text-amber-300 cursor-pointer"
                        >
                          <Rocket className="h-3.5 w-3.5" />
                          <span>{t("webBoostShort", "Boost")}</span>
                        </button>
                      ) : (
                        <>
                          {item.authorId && (
                            <button
                              type="button"
                              onClick={() => {
                                if (!user) {
                                  router.push("/login?next=%2Fcodys");
                                  return;
                                }
                                setTipAmount(10);
                                setTipFeedback(null);
                                setTipTarget(item);
                              }}
                              title={t("ecoV2CodysTipAuthor", "Tip Author")}
                              className="inline-flex items-center gap-1 rounded-[10px] border border-[#F97316]/45 bg-[#F97316]/15 px-2.5 py-1.5 folio-mono text-[10.5px] font-bold text-[#F97316] cursor-pointer"
                            >
                              <Coins className="h-3.5 w-3.5" />
                            </button>
                          )}
                          <button
                            type="button"
                            onClick={() => {
                              if (!user) {
                                router.push("/login?next=%2Fcodys");
                                return;
                              }
                              setReportReason(reportPresets[0] || "");
                              setReportDetails("");
                              setReportTarget(item);
                            }}
                            title={t("ecoV2CodysReportBtn", "Report Cody")}
                            className="inline-flex items-center rounded-[10px] border border-white/15 bg-white/5 p-1.5 text-[#FAF7F2]/75 hover:text-red-400 cursor-pointer"
                          >
                            <Flag className="h-3.5 w-3.5" />
                          </button>
                        </>
                      )}

                      <button
                        type="button"
                        onClick={() => void toggleSave(item)}
                        title={t("saved", "Saved")}
                        className={`inline-flex items-center rounded-[10px] border p-1.5 cursor-pointer ${
                          saved
                            ? "border-[#F97316] bg-[#F97316]/20 text-[#F97316]"
                            : "border-white/15 bg-white/5 text-[#FAF7F2]/80"
                        }`}
                      >
                        <Bookmark className={`h-3.5 w-3.5 ${saved ? "fill-current" : ""}`} />
                      </button>

                      {canDelete && (
                        <button
                          type="button"
                          onClick={() => setDeleteTarget(item)}
                          title={t("webDeleteCody", "Delete Cody")}
                          className="inline-flex items-center rounded-[10px] border border-white/15 bg-white/5 p-1.5 text-[#FAF7F2]/70 hover:text-red-400 cursor-pointer"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      )}
                    </div>
                  </div>
                </article>
              );
            })}
          </div>

          {tab === "feed" && hasMore && (
            <div className="flex justify-center pt-2">
              <button
                type="button"
                disabled={loadingMore}
                onClick={() => void handleLoadMore()}
                className="folio-btn folio-btn-coral !py-2.5 !px-6 !text-xs cursor-pointer disabled:opacity-50"
              >
                {loadingMore ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("loadMore", "Load More")
                )}
              </button>
            </div>
          )}
        </div>
      )}

      {/* Create Cody Modal */}
      {createOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => !creating && setCreateOpen(false)}
        >
          <form
            onSubmit={handleCreate}
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-lg rounded-[22px] border border-[#2C3245] bg-[#161923] text-[#FAF7F2] p-6 space-y-4 shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <h2 className="folio-display text-xl font-bold">
                {t("createCody", "Create Cody")}
              </h2>
              <button
                type="button"
                onClick={() => setCreateOpen(false)}
                className="p-1 text-[#B2B7C4] hover:text-white cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div>
              <label className="block text-xs font-semibold text-[#B2B7C4] mb-1">
                {t("selectStoryOptional", "1. Select Story (Optional)")}
              </label>
              <select
                value={selectedStoryId}
                onChange={(e) => setSelectedStoryId(e.target.value)}
                className="h-10 w-full rounded-[12px] border border-[#2C3245] bg-[#0E1017] px-3 text-sm text-[#FAF7F2]"
              >
                <option value="">
                  {t("independentPost", "Independent Post")}
                </option>
                {myStories.map((s) => (
                  <option key={s.id} value={s.id}>
                    {s.title}
                  </option>
                ))}
              </select>
            </div>

            <div>
              <label className="block text-xs font-semibold text-[#B2B7C4] mb-1">
                {t("webQuoteText", "Quote Text")}
              </label>
              <textarea
                required
                rows={4}
                maxLength={300}
                value={quoteText}
                onChange={(e) => setQuoteText(e.target.value)}
                placeholder={t("quoteHint", "Write a striking quote here...")}
                className="w-full rounded-[12px] border border-[#2C3245] bg-[#0E1017] p-3 text-sm text-[#FAF7F2] focus:border-[#F97316] focus:outline-none"
              />
            </div>

            <div>
              <label className="block text-xs font-semibold text-[#B2B7C4] mb-1">
                {t("yourComment", "Short Caption (Optional)")}
              </label>
              <input
                type="text"
                maxLength={160}
                value={descriptionText}
                onChange={(e) => setDescriptionText(e.target.value)}
                placeholder={t("addShortNoteOrContext", "Add a brief note or context...")}
                className="h-10 w-full rounded-[12px] border border-[#2C3245] bg-[#0E1017] px-3 text-sm text-[#FAF7F2] focus:border-[#F97316] focus:outline-none"
              />
            </div>

            <div className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2">
                {GRADIENT_PRESETS.map((g, idx) => (
                  <button
                    key={idx}
                    type="button"
                    onClick={() => setGradientIdx(idx)}
                    style={{
                      background: `linear-gradient(135deg, ${g[0]}, ${g[1]})`,
                    }}
                    className={`h-8 w-8 rounded-full border-2 cursor-pointer transition-transform ${
                      gradientIdx === idx
                        ? "border-[#F97316] scale-110"
                        : "border-white/15"
                    }`}
                  />
                ))}
              </div>

              <label className="inline-flex items-center gap-1.5 rounded-[10px] border border-[#2C3245] bg-[#0E1017] px-3 py-1.5 text-xs font-semibold text-[#FAF7F2] hover:border-[#F97316] cursor-pointer">
                <ImageIcon className="h-3.5 w-3.5 text-[#F97316]" />
                <span>
                  {bgFile
                    ? t("webImageSelected", "Image Selected")
                    : t("webBackgroundImage", "Background Image")}
                </span>
                <input
                  type="file"
                  accept="image/*"
                  onChange={(e) => setBgFile(e.target.files?.[0] || null)}
                  className="sr-only"
                />
              </label>
            </div>

            <div className="flex justify-end gap-2 pt-2">
              <button
                type="button"
                onClick={() => setCreateOpen(false)}
                className="folio-btn !py-2 !px-4 !text-xs !bg-white/8 !text-[#FAF7F2] !border-white/15 cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={creating}
                className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs cursor-pointer disabled:opacity-50"
              >
                {creating
                  ? t("publishing", "Publishing...")
                  : t("publish", "Publish")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Comments Drawer Modal */}
      {activeCommentTeaser && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => setActiveCommentTeaser(null)}
        >
          <div
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-md rounded-[22px] border border-[#2C3245] bg-[#161923] text-[#FAF7F2] p-6 space-y-4 max-h-[82vh] flex flex-col shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("webCodyComments", "Cody Comments")}
              </h3>
              <button
                type="button"
                onClick={() => setActiveCommentTeaser(null)}
                className="p-1 text-[#B2B7C4] hover:text-white cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="flex-1 overflow-y-auto divide-y divide-white/10 folio-scroll">
              {loadingComments ? (
                <div className="py-8 flex justify-center">
                  <Loader2 className="h-5 w-5 animate-spin text-[#F97316]" />
                </div>
              ) : comments.length === 0 ? (
                <p className="text-xs text-[#B2B7C4] py-8 text-center">
                  {t("noComments", "No comments yet.")}
                </p>
              ) : (
                comments.map((c) => (
                  <div
                    key={c.id}
                    className="py-3 flex items-start justify-between gap-2"
                  >
                    <div className="min-w-0">
                      <div className="flex items-center gap-2">
                        <span className="text-xs font-bold text-[#FAF7F2]">
                          {getAuthorNameDisplay(c.userName, t)}
                        </span>
                        {c.createdAt && (
                          <span className="folio-mono text-[9.5px] text-[#72788A]">
                            {formatRelativeTr(c.createdAt, t, locale)}
                          </span>
                        )}
                      </div>
                      <p className="text-sm text-[#B2B7C4] mt-0.5 break-words">
                        {c.text}
                      </p>
                    </div>
                    {user && (c.userId === user.uid || isAdminUser) && (
                      <button
                        type="button"
                        onClick={() => void handleDeleteComment(c.id)}
                        title={t("webDeleteComment", "Delete Comment")}
                        className="text-[#72788A] hover:text-red-400 cursor-pointer shrink-0 p-1"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
                    )}
                  </div>
                ))
              )}
            </div>

            {user ? (
              <form onSubmit={submitComment} className="flex gap-2 pt-1">
                <input
                  type="text"
                  maxLength={1000}
                  value={commentDraft}
                  onChange={(e) => setCommentDraft(e.target.value)}
                  placeholder={t("webAddCommentHint", "Add comment...")}
                  className="h-10 flex-1 rounded-[12px] border border-[#2C3245] bg-[#0E1017] px-3 text-sm text-[#FAF7F2] focus:border-[#F97316] focus:outline-none"
                />
                <button
                  type="submit"
                  disabled={submittingComment || !commentDraft.trim()}
                  className="folio-btn folio-btn-coral !px-3.5 cursor-pointer disabled:opacity-50"
                >
                  {submittingComment ? (
                    <Loader2 className="h-4 w-4 animate-spin" />
                  ) : (
                    <Send className="h-4 w-4" />
                  )}
                </button>
              </form>
            ) : (
              <Link
                prefetch={false}
                href="/login?next=%2Fcodys"
                className="folio-btn folio-btn-coral w-full justify-center !text-xs"
              >
                {t("login", "Sign In")}
              </Link>
            )}
          </div>
        </div>
      )}

      {/* One-Tap Tip Author Modal (5 / 10 / 25 / 50 Coin chips) */}
      {tipTarget && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => !sendingTip && setTipTarget(null)}
        >
          <form
            onSubmit={handleSendTip}
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-sm rounded-[22px] border border-[#2C3245] bg-[#161923] text-[#FAF7F2] p-6 space-y-4 shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <div className="h-9 w-9 rounded-[10px] border border-[#F97316]/40 bg-[#F97316]/15 flex items-center justify-center">
                  <Coins className="h-4 w-4 text-[#F97316]" />
                </div>
                <div>
                  <h3 className="folio-display text-lg font-bold">
                    {t("ecoV2CodysTipAuthor", "Tip Author")}
                  </h3>
                  <p className="text-xs text-[#B2B7C4]">
                    {getAuthorNameDisplay(tipTarget.authorName, t)}
                  </p>
                </div>
              </div>
              <button
                type="button"
                disabled={sendingTip}
                onClick={() => setTipTarget(null)}
                className="p-1 text-[#B2B7C4] hover:text-white cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="grid grid-cols-4 gap-2">
              {TIP_CHIPS.map((amt) => {
                const picked = tipAmount === amt;
                return (
                  <button
                    key={amt}
                    type="button"
                    onClick={() => {
                      setTipAmount(amt);
                      setTipFeedback(null);
                    }}
                    className={`rounded-[12px] border py-3 flex flex-col items-center justify-center transition-all cursor-pointer ${
                      picked
                        ? "border-[#F97316] bg-[#F97316]/20 text-[#F97316]"
                        : "border-[#2C3245] bg-[#0E1017] text-[#FAF7F2] hover:border-[#F97316]/50"
                    }`}
                  >
                    <span className="folio-display text-base font-bold">
                      {amt}
                    </span>
                    <span className="folio-mono text-[9.5px] uppercase text-[#B2B7C4]">
                      {t("coin", "Coin")}
                    </span>
                  </button>
                );
              })}
            </div>

            {tipFeedback && (
              <div className="rounded-[10px] border border-amber-500/40 bg-amber-500/10 px-3 py-2 text-xs font-semibold text-amber-300">
                {tipFeedback}
              </div>
            )}

            <div className="flex justify-end gap-2 pt-1">
              <button
                type="button"
                disabled={sendingTip}
                onClick={() => setTipTarget(null)}
                className="folio-btn !py-2 !px-4 !text-xs !bg-white/8 !text-[#FAF7F2] !border-white/15 cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={sendingTip}
                className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs cursor-pointer disabled:opacity-50"
              >
                {sendingTip ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("webSendTipAmount", "Send {amount} Coins", {
                    amount: tipAmount,
                  })
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Boost Cody Modal (Author Only) */}
      {boostTarget && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => !boosting && setBoostTarget(null)}
        >
          <form
            onSubmit={handleBoostCody}
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-sm rounded-[22px] border border-[#2C3245] bg-[#161923] text-[#FAF7F2] p-6 space-y-4 shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2.5">
                <div className="h-9 w-9 rounded-[10px] border border-amber-400/45 bg-amber-400/15 flex items-center justify-center">
                  <Rocket className="h-4 w-4 text-amber-400" />
                </div>
                <div>
                  <h3 className="folio-display text-lg font-bold">
                    {t("ecoV2CodysBoostBtn", "Boost Cody")}
                  </h3>
                  <p className="text-xs text-[#B2B7C4]">
                    {t(
                      "webBoostCodySubtitle",
                      "Promote your quote higher in the discovery reel."
                    )}
                  </p>
                </div>
              </div>
              <button
                type="button"
                disabled={boosting}
                onClick={() => setBoostTarget(null)}
                className="p-1 text-[#B2B7C4] hover:text-white cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="grid grid-cols-3 gap-2">
              {BOOST_TIERS.map((tier) => {
                const picked = boostDuration === tier.duration;
                return (
                  <button
                    key={tier.duration}
                    type="button"
                    onClick={() => {
                      setBoostDuration(tier.duration);
                      setBoostError(null);
                    }}
                    className={`rounded-[12px] border py-3 px-2 flex flex-col items-center gap-0.5 transition-all cursor-pointer ${
                      picked
                        ? "border-amber-400 bg-amber-400/20 text-amber-300"
                        : "border-[#2C3245] bg-[#0E1017] text-[#FAF7F2] hover:border-amber-400/50"
                    }`}
                  >
                    <span className="folio-display text-base font-bold">
                      {tier.duration}
                    </span>
                    <span className="folio-mono text-[10.5px] font-bold">
                      {tier.cost} {t("coin", "Coin")}
                    </span>
                    <span className="folio-mono text-[9.5px] text-[#B2B7C4]">
                      {tier.multiplier}
                    </span>
                  </button>
                );
              })}
            </div>

            {boostError && (
              <div className="rounded-[10px] border border-amber-500/40 bg-amber-500/10 px-3 py-2 text-xs font-semibold text-amber-300">
                {boostError}
              </div>
            )}

            <div className="flex justify-end gap-2 pt-1">
              <button
                type="button"
                disabled={boosting}
                onClick={() => setBoostTarget(null)}
                className="folio-btn !py-2 !px-4 !text-xs !bg-white/8 !text-[#FAF7F2] !border-white/15 cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={boosting}
                className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs cursor-pointer disabled:opacity-50"
              >
                {boosting ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  <>
                    <Rocket className="h-3.5 w-3.5" />
                    <span>
                      {t("ecoV2CodysBoostBtn", "Boost Cody")} ({boostDuration})
                    </span>
                  </>
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Report Cody Inline Folio Modal */}
      {reportTarget && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => !submittingReport && setReportTarget(null)}
        >
          <form
            onSubmit={handleSubmitReport}
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-md rounded-[22px] border border-[#2C3245] bg-[#161923] text-[#FAF7F2] p-6 space-y-4 shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <Flag className="h-4 w-4 text-[#F97316]" />
                <h3 className="folio-display text-lg font-bold">
                  {t("ecoV2CodysReportBtn", "Report Cody")}
                </h3>
              </div>
              <button
                type="button"
                disabled={submittingReport}
                onClick={() => setReportTarget(null)}
                className="p-1 text-[#B2B7C4] hover:text-white cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="flex flex-wrap gap-2">
              {reportPresets.map((preset) => {
                const picked = reportReason === preset;
                return (
                  <button
                    key={preset}
                    type="button"
                    onClick={() => setReportReason(preset)}
                    className={`inline-flex items-center gap-1 rounded-[10px] border px-3 py-1.5 text-xs font-semibold transition-colors cursor-pointer ${
                      picked
                        ? "border-[#F97316] bg-[#F97316]/20 text-[#F97316]"
                        : "border-[#2C3245] bg-[#0E1017] text-[#B2B7C4] hover:border-[#F97316]/50"
                    }`}
                  >
                    {picked && <Check className="h-3 w-3" />}
                    <span>{preset}</span>
                  </button>
                );
              })}
            </div>

            <div>
              <label className="block text-xs font-semibold text-[#B2B7C4] mb-1">
                {t("reportReason", "Additional details (optional)")}
              </label>
              <textarea
                rows={3}
                maxLength={500}
                value={reportDetails}
                onChange={(e) => setReportDetails(e.target.value)}
                placeholder={t(
                  "reportReasonDesc",
                  "Please state your reason..."
                )}
                className="w-full rounded-[12px] border border-[#2C3245] bg-[#0E1017] p-3 text-sm text-[#FAF7F2] focus:border-[#F97316] focus:outline-none"
              />
            </div>

            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={submittingReport}
                onClick={() => setReportTarget(null)}
                className="folio-btn !py-2 !px-4 !text-xs !bg-white/8 !text-[#FAF7F2] !border-white/15 cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={submittingReport || !reportReason.trim()}
                className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs cursor-pointer disabled:opacity-50"
              >
                {submittingReport ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("send", "Send")
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Delete Cody Inline Confirmation Modal */}
      {deleteTarget && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => !deleting && setDeleteTarget(null)}
        >
          <div
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-sm rounded-[22px] border border-[#2C3245] bg-[#161923] text-[#FAF7F2] p-6 space-y-4 shadow-2xl"
          >
            <h3 className="folio-display text-lg font-bold">
              {t("webDeleteCody", "Delete Cody")}
            </h3>
            <p className="text-xs text-[#B2B7C4] leading-relaxed">
              {t(
                "webConfirmDeleteCody",
                "Do you want to permanently delete this Cody?"
              )}
            </p>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={deleting}
                onClick={() => setDeleteTarget(null)}
                className="folio-btn !py-2 !px-4 !text-xs !bg-white/8 !text-[#FAF7F2] !border-white/15 cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={deleting}
                onClick={() => void handleConfirmDelete()}
                className="folio-btn !py-2 !px-5 !text-xs !bg-red-600 !text-white !border-red-500 hover:!bg-red-700 cursor-pointer disabled:opacity-50"
              >
                {deleting ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("delete", "Delete")
                )}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
