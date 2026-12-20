"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState, useSyncExternalStore } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { httpsCallable } from "firebase/functions";
import {
  addDoc,
  arrayUnion,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  ArrowLeft,
  ArrowRight,
  BarChart3,
  BookOpen,
  Coins,
  Copy,
  Crown,
  Gift,
  Headphones,
  Heart,
  Lock,
  MessageSquare,
  Mic,
  Pause,
  Play,
  RotateCcw,
  ScrollText,
  Send,
  SlidersHorizontal,
  SmilePlus,
  Sparkles,
  Square,
  Timer,
  Trash2,
  Undo2,
  Users,
  Volume2,
  X,
} from "lucide-react";
import { AdSenseSlot } from "./AdSenseSlot";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { WebAudiobookPlayer } from "./WebAudiobookPlayer";
import {
  computeParagraphCommentCounts,
  fetchUnifiedChapterComments,
  UnifiedChapterComment,
  WebChapterCommentsDrawer,
} from "./WebChapterCommentsDrawer";
import { WriterSubscriberBadge } from "./WriterSubscriberBadge";
import { isActivePremiumUser, parseTimestampMs } from "@/lib/auth-helpers";
import { getStoryAuthorsRoster, hexToRgba } from "@/lib/co-author";
import {
  FocusPomodoroModal,
  QuoteShareAction,
  StoryRecapModal,
} from "./ReaderToolsModal";
import {
  formatLocaleNumber,
  getAuthorNameDisplay,
  getChapterTitleDisplay,
  getStoryTitleDisplay,
} from "@/lib/i18n/helpers";
import { ContentBlock, formatRelativeTr, parseChapterBlocks } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";
import { Chapter, ChapterOption, StoryComment } from "@/lib/types";

type ReaderSurface =
  | "paper"
  | "light"
  | "dark"
  | "sepia"
  | "sakura"
  | "lavender"
  | "mint"
  | "peach"
  | "berry";
type ReaderFont =
  | "literata"
  | "merriweather"
  | "playfair"
  | "cormorant"
  | "lora"
  | "outfit"
  | "montserrat";

const PREFS_EVENT = "codex-reader-prefs-change";

function subscribePrefs(cb: () => void): () => void {
  if (typeof window === "undefined") return () => {};
  window.addEventListener(PREFS_EVENT, cb);
  return () => window.removeEventListener(PREFS_EVENT, cb);
}

const VALID_SURFACES = new Set<ReaderSurface>([
  "paper",
  "light",
  "dark",
  "sepia",
  "sakura",
  "lavender",
  "mint",
  "peach",
  "berry",
]);

function getSurfaceSnapshot(): ReaderSurface {
  if (typeof window === "undefined") return "paper";
  try {
    const s = localStorage.getItem("codex_reader_surface");
    if (s === "limestone") return "paper";
    if (s === "obsidian") return "dark";
    if (s && VALID_SURFACES.has(s as ReaderSurface)) return s as ReaderSurface;
  } catch {}
  return "paper";
}

const VALID_FONTS = new Set<ReaderFont>([
  "literata",
  "merriweather",
  "playfair",
  "cormorant",
  "lora",
  "outfit",
  "montserrat",
]);

function getFontSnapshot(): ReaderFont {
  if (typeof window === "undefined") return "merriweather";
  try {
    const f = localStorage.getItem("codex_reader_font");
    if (f === "serif") return "literata";
    if (f === "sans") return "outfit";
    if (f && VALID_FONTS.has(f as ReaderFont)) return f as ReaderFont;
  } catch {}
  return "merriweather";
}

function getWarmthSnapshot(): number {
  if (typeof window === "undefined") return 0;
  try {
    const w = Number(localStorage.getItem("codex_reader_warmth"));
    if (Number.isFinite(w) && w >= 0 && w <= 0.45) return w;
  } catch {}
  return 0;
}

function getSizeSnapshot(): number {
  if (typeof window === "undefined") return 19;
  try {
    const sz = Number(localStorage.getItem("codex_reader_size"));
    if (sz >= 15 && sz <= 26) return sz;
  } catch {}
  return 19;
}

interface ChapterReaderClientProps {
  storyId: string;
  storyTitle: string;
  storyCover?: string;
  storySummary?: string;
  authorId: string;
  authorName: string;
  storyFormat?: string;
  hasAudio?: boolean;
  storyCategories?: string[];
  coAuthorIds?: string[];
  coAuthorNames?: Record<string, string>;
  coAuthorColors?: Record<string, string>;
  coAuthorList?: Array<{ uid: string; name: string; photoUrl?: string; color?: string }>;
  isOriginal?: boolean;
  freeChapters?: number;
  chapterPrice?: number;
  buyAllDiscount?: number;
  requiresPaywall?: boolean;
  chapterId: string;
  chapterTitle: string;
  chapterIndex: number;
  initialBlocks: ContentBlock[];
  hasPrivateContent: boolean;
  isPaidLocked: boolean;
  isPremiumOnly?: boolean;
  authorNoteAudioUrl?: string;
  isEndNode?: boolean;
  endingType?: "good" | "bad" | "secret" | "neutral";
  rootChapterId?: string;
  totalEndingsCount?: number;
  options?: ChapterOption[];
  chaptersList: Array<
    Pick<Chapter, "id" | "title" | "index"> & {
      isPaidLocked?: boolean;
      isPremiumOnly?: boolean;
    }
  >;
  prevChapter: Pick<Chapter, "id" | "title"> | null;
  nextChapter: Pick<Chapter, "id" | "title"> | null;
  initialLikes: number;
  initialComments: StoryComment[];
  initialUnifiedComments?: UnifiedChapterComment[];
  initialParagraphCounts?: Record<number, number>;
}

export function ChapterReaderClient({
  storyId,
  storyTitle,
  storyCover,
  storySummary = "",
  authorId,
  authorName,
  storyFormat,
  hasAudio = false,
  storyCategories = [],
  coAuthorIds = [],
  coAuthorNames,
  coAuthorColors,
  coAuthorList,
  isOriginal = false,
  freeChapters = 3,
  chapterPrice = 5,
  buyAllDiscount = 20,
  requiresPaywall = false,
  chapterId,
  chapterTitle,
  chapterIndex,
  initialBlocks,
  hasPrivateContent,
  isPaidLocked,
  isPremiumOnly = false,
  authorNoteAudioUrl,
  isEndNode = false,
  endingType,
  rootChapterId,
  totalEndingsCount = 0,
  options = [],
  chaptersList,
  prevChapter,
  nextChapter,
  initialLikes,
  initialComments,
  initialUnifiedComments,
  initialParagraphCounts,
}: ChapterReaderClientProps) {
  const router = useRouter();
  const { user, profile, loading: authLoading } = useAuth();
  const { t, locale } = useI18n();
  const savedProgressKeyRef = useRef<string>("");

  const unlockKey = `${storyId}_${chapterId}`;
  const isInteractiveStory = storyFormat === "interactive";
  const [discoveredEndingsCount, setDiscoveredEndingsCount] = useState(0);

  useEffect(() => {
    if (!isInteractiveStory && !isEndNode) return;
    try {
      const storageKey = `codex_inter_endings_${storyId}`;
      const raw = localStorage.getItem(storageKey);
      const parsed: string[] = raw ? JSON.parse(raw) : [];
      const set = new Set<string>(Array.isArray(parsed) ? parsed : []);
      if (isEndNode) {
        set.add(chapterId);
        localStorage.setItem(storageKey, JSON.stringify(Array.from(set)));
      }
      setDiscoveredEndingsCount(set.size);
    } catch {
      // ignore storage errors
    }
  }, [storyId, chapterId, isEndNode, isInteractiveStory]);
  const isOwnerOrStaff = Boolean(
    user &&
      (user.uid === authorId ||
        coAuthorIds.includes(user.uid) ||
        profile?.isAdmin === true ||
        profile?.role === "admin")
  );
  const isUnlockedInProfile = Boolean(
    profile?.unlockedChapters &&
      Object.prototype.hasOwnProperty.call(profile.unlockedChapters, unlockKey)
  );
  const [unlockedLocally, setUnlockedLocally] = useState(false);
  const [unlocking, setUnlocking] = useState(false);
  const [unlockError, setUnlockError] = useState<string | null>(null);
  const [insufficientFundsCost, setInsufficientFundsCost] = useState<number | null>(
    null
  );
  const [paragraphAuthors, setParagraphAuthors] = useState<string[]>([]);
  const [chapterAuthorId, setChapterAuthorId] = useState<string>(authorId);
  const [showAuthorColors, setShowAuthorColors] = useState<boolean>(true);

  const authorsRoster = getStoryAuthorsRoster({
    authorId,
    authorName,
    coAuthorIds,
    coAuthorNames,
    coAuthorColors,
    coAuthorList,
  });
  const isCoAuthored = authorsRoster.length > 1;
  const authorByUid = new Map(authorsRoster.map((a) => [a.uid, a]));

  const [subCheck, setSubCheck] = useState<{ key: string; active: boolean }>({
    key: "",
    active: false,
  });
  const subCheckKey =
    user && authorId && isPremiumOnly ? `${user.uid}|${authorId}` : "";
  const isSubscribedToAuthor = Boolean(
    subCheckKey && subCheck.key === subCheckKey && subCheck.active
  );

  const chapterIsPaywalled =
    requiresPaywall ||
    (isOriginal &&
      (isPaidLocked || hasPrivateContent || chapterIndex >= freeChapters));

  const isPremiumLocked = Boolean(
    isPremiumOnly &&
      !isActivePremiumUser(profile) &&
      !isSubscribedToAuthor &&
      !isOwnerOrStaff
  );

  const hasReadAccess =
    Boolean(user) &&
    !isPremiumLocked &&
    (!chapterIsPaywalled ||
      isOwnerOrStaff ||
      isUnlockedInProfile ||
      unlockedLocally);

  const [blocks, setBlocks] = useState<ContentBlock[]>(
    hasReadAccess ? initialBlocks : []
  );
  const needsPrivateFetch = hasReadAccess && blocks.length === 0;
  const [privateCheckedForId, setPrivateCheckedForId] = useState<string | null>(null);
  const [privateDenied, setPrivateDenied] = useState(false);

  const surface = useSyncExternalStore<ReaderSurface>(
    subscribePrefs,
    getSurfaceSnapshot,
    () => "paper"
  );
  const fontStyle = useSyncExternalStore<ReaderFont>(
    subscribePrefs,
    getFontSnapshot,
    () => "merriweather"
  );
  const fontSize = useSyncExternalStore<number>(
    subscribePrefs,
    getSizeSnapshot,
    () => 19
  );
  const warmth = useSyncExternalStore<number>(
    subscribePrefs,
    getWarmthSnapshot,
    () => 0
  );

  const [liveAuthorNoteAudioUrl, setLiveAuthorNoteAudioUrl] = useState<
    string | undefined
  >(undefined);
  const effectiveAuthorNoteAudioUrl =
    liveAuthorNoteAudioUrl !== undefined
      ? liveAuthorNoteAudioUrl
      : authorNoteAudioUrl;
  const isAudiobook = storyFormat === "audio" || hasAudio === true;

  // Mobile-parity Reader Tools state
  const [recapOpen, setRecapOpen] = useState(false);
  const [focusOpen, setFocusOpen] = useState(false);
  const [focusRemainingSec, setFocusRemainingSec] = useState(0);
  const [focusRunning, setFocusRunning] = useState(false);
  const [focusPaused, setFocusPaused] = useState(false);
  const [focusFinishedToast, setFocusFinishedToast] = useState(false);

  const [autoScrollOpen, setAutoScrollOpen] = useState(false);
  const [autoScrollPlaying, setAutoScrollPlaying] = useState(false);
  const [autoScrollSpeed, setAutoScrollSpeed] = useState(2);

  const [ttsPlaying, setTtsPlaying] = useState(false);
  const [ttsParaIdx, setTtsParaIdx] = useState<number | null>(null);
  const [ttsRate, setTtsRate] = useState(1.0);
  const [prevChoiceId, setPrevChoiceId] = useState<string | null>(null);

  const [showSettings, setShowSettings] = useState(false);
  const [scrollProgress, setScrollProgress] = useState(0);

  const resolvedInitialComments = useMemo<UnifiedChapterComment[]>(() => {
    if (initialUnifiedComments && initialUnifiedComments.length > 0) {
      return initialUnifiedComments;
    }
    return initialComments.map((c) => {
      const parsedMs = c.createdAt ? Date.parse(c.createdAt) : NaN;
      return {
        id: c.id,
        userId: c.userId,
        userName: c.userName,
        userPic: c.userPic,
        text: c.text,
        quote: "",
        paragraphIndex: null,
        createdAt: c.createdAt,
        createdAtMs: Number.isFinite(parsedMs) ? parsedMs : Date.now(),
        isEdited: false,
        isLegacyInline: false,
        likes: [],
        likesCount: 0,
        repliesCount: 0,
      };
    });
  }, [initialUnifiedComments, initialComments]);

  const [isLiked, setIsLiked] = useState(false);
  const [likesCount, setLikesCount] = useState(initialLikes);
  const [commentsDrawerOpen, setCommentsDrawerOpen] = useState(false);
  const [commentsTotalCount, setCommentsTotalCount] = useState(() =>
    Math.max(initialComments.length, initialUnifiedComments?.length ?? 0)
  );
  const [paraCommentCounts, setParaCommentCounts] = useState<Record<number, number>>(
    () => initialParagraphCounts ?? computeParagraphCommentCounts(resolvedInitialComments)
  );
  const [drawerQuote, setDrawerQuote] = useState<string | null>(null);
  const [drawerQuoteParaIdx, setDrawerQuoteParaIdx] = useState<number | null>(null);
  const [drawerFilterParaIdx, setDrawerFilterParaIdx] = useState<number | null>(null);
  const [highlightedParaIdx, setHighlightedParaIdx] = useState<number | null>(null);
  const [selectionBar, setSelectionBar] = useState<{
    text: string;
    paragraphIndex: number;
    top: number;
    left: number;
  } | null>(null);

  // Audio Narration & Poll & Paragraph Interactions & Gift
  const [narrations, setNarrations] = useState<
    Array<{ id: string; narratorName: string; audioUrl: string }>
  >([]);
  const [poll, setPoll] = useState<{
    question: string;
    options: string[];
    votes: Record<string, number>;
    userVotes: Record<string, number>;
  } | null>(null);
  const [votingPoll, setVotingPoll] = useState(false);
  const [reactionsMap, setReactionsMap] = useState<
    Record<number, Record<string, number>>
  >({});
  const [myReactions, setMyReactions] = useState<Record<number, string>>({});
  const [activeParaIdx, setActiveParaIdx] = useState<number | null>(null);
  const [giftOpen, setGiftOpen] = useState(false);
  const [giftQuery, setGiftQuery] = useState("");
  const [giftUsers, setGiftUsers] = useState<Array<{ uid: string; name: string; username: string }>>([]);
  const [giftStatus, setGiftStatus] = useState("");

  const loadingPrivate =
    authLoading ||
    (hasReadAccess &&
      needsPrivateFetch &&
      blocks.length === 0 &&
      privateCheckedForId !== chapterId);
  const lockedNotice =
    !authLoading &&
    (!user || !hasReadAccess || (privateDenied && blocks.length === 0));

  // Preload paragraph comment counts immediately on chapter mount (1 lightweight batched query, cached for drawer!)
  useEffect(() => {
    let active = true;
    fetchUnifiedChapterComments(storyId, chapterId, false, 100)
      .then((feed) => {
        if (!active) return;
        if (feed.items.length > 0) {
          setParaCommentCounts(computeParagraphCommentCounts(feed.items));
          setCommentsTotalCount((prev) => Math.max(prev, feed.items.length));
        }
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, [storyId, chapterId, user?.uid]);

  const handleDrawerCountsChanged = useCallback(
    (countsByPara: Record<number, number>, total: number) => {
      setParaCommentCounts(countsByPara);
      setCommentsTotalCount(total);
    },
    []
  );

  // Scroll reading progress indicator
  useEffect(() => {
    const onScroll = () => {
      const total =
        document.documentElement.scrollHeight - window.innerHeight;
      if (total <= 0) {
        setScrollProgress(100);
        return;
      }
      const pct = Math.min(100, Math.max(0, (window.scrollY / total) * 100));
      setScrollProgress(Math.round(pct));
    };
    window.addEventListener("scroll", onScroll, { passive: true });
    onScroll();
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  // Pomodoro focus countdown + Auto-Scroll + Interactive path back-stack + TTS cleanup
  useEffect(() => {
    let nextPrev: string | null = null;
    try {
      const rawStack = sessionStorage.getItem(`codex_interactive_path_${storyId}`);
      if (rawStack) {
        const arr = JSON.parse(rawStack) as string[];
        const idx = arr.lastIndexOf(chapterId);
        if (idx > 0) {
          nextPrev = arr[idx - 1];
        } else if (arr.length > 0 && arr[arr.length - 1] !== chapterId) {
          nextPrev = arr[arr.length - 1];
        }
      }
    } catch {}
    const timer = window.setTimeout(() => {
      if (nextPrev) setPrevChoiceId(nextPrev);
    }, 0);
    return () => {
      window.clearTimeout(timer);
      if (typeof window !== "undefined" && "speechSynthesis" in window) {
        window.speechSynthesis.cancel();
      }
    };
  }, [storyId, chapterId]);

  useEffect(() => {
    if (!focusRunning || focusPaused) return;
    const timer = setInterval(() => {
      setFocusRemainingSec((prev) => {
        if (prev <= 1) {
          setFocusRunning(false);
          setFocusPaused(false);
          setFocusFinishedToast(true);
          return 0;
        }
        return prev - 1;
      });
    }, 1000);
    return () => clearInterval(timer);
  }, [focusRunning, focusPaused]);

  useEffect(() => {
    if (!autoScrollOpen || !autoScrollPlaying) return;
    const id = setInterval(() => {
      window.scrollBy({ top: autoScrollSpeed, behavior: "auto" });
    }, 28);
    return () => clearInterval(id);
  }, [autoScrollOpen, autoScrollPlaying, autoScrollSpeed]);

  // Save reading progress & resolve private chapter content if unlocked
  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    // 1. Update user's reading progress ONCE per opened chapter (avoids duplicate write when blocks load)
    const progressKey = `${user.uid}|${storyId}|${chapterId}`;
    if (hasReadAccess && savedProgressKeyRef.current !== progressKey) {
      savedProgressKeyRef.current = progressKey;
      setDoc(
        doc(db, "users", user.uid, "library", storyId),
        {
          storyId,
          title: storyTitle,
          ...(storyCover ? { coverUrl: storyCover } : {}),
          ...(authorName ? { authorName } : {}),
          ...(authorId ? { authorId } : {}),
          storyFormat: storyFormat || "standard",
          totalChapters: Math.max(1, chaptersList.length),
          hasAudio: Boolean(hasAudio),
          ...(storyCategories[0] ? { category: storyCategories[0] } : {}),
          lastChapterId: chapterId,
          lastChapterIndex: chapterIndex,
          lastChapterTitle: chapterTitle,
          readChapters: arrayUnion(chapterId),
          lastReadAt: serverTimestamp(),
          updatedAt: serverTimestamp(),
        },
        { merge: true }
      ).catch(() => {});
    }

    // 2. Check chapter like status
    getDoc(doc(db, "stories", storyId, "chapters", chapterId, "chapter_likes", user.uid))
      .then((snap) => {
        if (!cancelled) setIsLiked(snap.exists());
      })
      .catch(() => {});

    // 2b. Load chapter voice note, narrations, active poll, paragraph reactions & inline comments
    if (hasReadAccess) {
      Promise.all([
        getDoc(doc(db, "stories", storyId, "chapters", chapterId)).catch(
          () => null
        ),
        getDocs(
          query(
            collection(db, "stories", storyId, "chapters", chapterId, "narrations"),
            limit(5)
          )
        ).catch(() => null),
        getDoc(
          doc(db, "stories", storyId, "chapters", chapterId, "polls", "active_poll")
        ).catch(() => null),
        getDocs(
          query(
            collection(db, "stories", storyId, "chapters", chapterId, "reactions"),
            limit(50)
          )
        ).catch(() => null),
      ]).then(([chapSnap, narSnap, pollSnap, reactSnap]) => {
        if (cancelled) return;
        let fallbackChapterAudioUrl = "";
        if (chapSnap && chapSnap.exists()) {
          const rawUrl = String(chapSnap.data()?.authorNoteAudioUrl || "").trim();
          setLiveAuthorNoteAudioUrl(rawUrl);
          fallbackChapterAudioUrl = String(chapSnap.data()?.audioUrl || "").trim();
          const liveCount = Number(chapSnap.data()?.comments ?? 0);
          if (Number.isFinite(liveCount) && liveCount > 0) {
            setCommentsTotalCount((prev) => Math.max(prev, liveCount));
          }
        }
        const loadedNarrations = narSnap
          ? narSnap.docs
              .map((d) => ({
                id: d.id,
                narratorName: String(d.data().narratorName || t("voiceMappingNarrator", "Narrator")),
                audioUrl: String(d.data().audioUrl || ""),
              }))
              .filter((n) => n.audioUrl.startsWith("http"))
          : [];
        if (loadedNarrations.length > 0) {
          setNarrations(loadedNarrations);
        } else if (fallbackChapterAudioUrl.startsWith("http")) {
          setNarrations([
            {
              id: chapterId,
              narratorName: authorName || t("voiceMappingNarrator", "Narrator"),
              audioUrl: fallbackChapterAudioUrl,
            },
          ]);
        } else {
          setNarrations([]);
        }
        if (pollSnap && pollSnap.exists()) {
          const pd = pollSnap.data();
          const opts = Array.isArray(pd.options) ? pd.options.map(String) : [];
          if (pd.question && opts.length >= 2) {
            const rawVotes: Record<string, number> = {};
            if (pd.votes && typeof pd.votes === "object") {
              for (const [k, v] of Object.entries(pd.votes)) {
                rawVotes[k] = Number(v || 0);
              }
            } else {
              // Normalize legacy votesA/votesB... fields if present
              ["A", "B", "C", "D"].forEach((letter, idx) => {
                if (typeof pd[`votes${letter}`] === "number") {
                  rawVotes[String(idx)] = Number(pd[`votes${letter}`]);
                }
              });
            }
            const uVotes: Record<string, number> = {};
            if (pd.userVotes && typeof pd.userVotes === "object") {
              for (const [k, v] of Object.entries(pd.userVotes)) {
                uVotes[k] = Number(v);
              }
            }
            setPoll({
              question: String(pd.question),
              options: opts,
              votes: rawVotes,
              userVotes: uVotes,
            });
          }
        }
        if (reactSnap) {
          const rMap: Record<number, Record<string, number>> = {};
          const mine: Record<number, string> = {};
          for (const d of reactSnap.docs) {
            const rd = d.data();
            const pIdx = Number(rd.paragraphIndex ?? -1);
            const emoji = String(rd.emoji || "");
            if (pIdx < 0 || !emoji) continue;
            if (!rMap[pIdx]) rMap[pIdx] = {};
            rMap[pIdx][emoji] = (rMap[pIdx][emoji] || 0) + 1;
            if (rd.userId === user.uid) mine[pIdx] = emoji;
          }
          setReactionsMap(rMap);
          setMyReactions(mine);
        }
      });
    }

    // 3. Load private paywalled chapter content ONLY if access is verified
    if (needsPrivateFetch && blocks.length === 0) {
      const getChapterContent = httpsCallable<
        { storyId: string; chapterId: string },
        {
          content?: string;
          paragraphAuthors?: string[];
          authorId?: string;
          lastEditedBy?: string;
        }
      >(functions, "getChapterContent");
      getChapterContent({ storyId, chapterId })
        .then((res) => {
          if (cancelled) return;
          const parsed = parseChapterBlocks(res.data?.content || "");
          if (parsed.length > 0) {
            setBlocks(parsed);
          }
          if (Array.isArray(res.data?.paragraphAuthors)) {
            setParagraphAuthors(res.data.paragraphAuthors.map(String));
          }
          if (res.data?.authorId) {
            setChapterAuthorId(String(res.data.authorId));
          }
          setPrivateDenied(false);
          setPrivateCheckedForId(chapterId);
        })
        .catch(() => {
          if (!cancelled) {
            setPrivateDenied(true);
            setPrivateCheckedForId(chapterId);
          }
        });
    }

    return () => {
      cancelled = true;
    };
  }, [
    user,
    storyId,
    chapterId,
    chapterIndex,
    chapterTitle,
    hasReadAccess,
    needsPrivateFetch,
    blocks.length,
  ]);

  useEffect(() => {
    if (!subCheckKey || !user || !authorId) return;
    let cancelled = false;
    getDoc(doc(db, "users", user.uid, "activeSubscriptions", authorId))
      .then((snap) => {
        if (cancelled) return;
        if (!snap.exists()) {
          setSubCheck({ key: subCheckKey, active: false });
          return;
        }
        const expMs = parseTimestampMs(snap.data()?.expiryDate);
        setSubCheck({
          key: subCheckKey,
          active: expMs !== null && expMs > Date.now(),
        });
      })
      .catch(() => {
        if (!cancelled) setSubCheck({ key: subCheckKey, active: false });
      });
    return () => {
      cancelled = true;
    };
  }, [subCheckKey, user, authorId]);

  // Real Dwell + Scroll Depth + Server-Validated Reader Telemetry (replaces fake 0s heatmap & client XP tampering!)
  useEffect(() => {
    if (!hasReadAccess || blocks.length === 0) return;
    const readWords = blocks.reduce((acc, b) => {
      if (!b.text) return acc;
      return acc + b.text.trim().split(/\s+/).filter(Boolean).length;
    }, 0);
    if (readWords <= 0) return;

    const startedAt = Date.now();
    let maxScrollPct = 0;
    let flushed = false;
    const paragraphDwell: Record<string, number> = {};
    let lastTickMs = Date.now();
    let activeParaIdx = 0;

    const sessionKey = `codex_session_opened_${storyId}_${chapterId}`;
    let isFirstOpen = true;
    try {
      if (sessionStorage.getItem(sessionKey)) isFirstOpen = false;
      else sessionStorage.setItem(sessionKey, "1");
    } catch {
      // Ignore storage failures
    }

    // Track real scroll depth & active paragraph dwell every 2s while tab is visible
    const handleScroll = () => {
      const docEl = document.documentElement;
      const maxScrollable = Math.max(1, docEl.scrollHeight - window.innerHeight);
      const pct = Math.min(1, Math.max(0, window.scrollY / maxScrollable));
      if (pct > maxScrollPct) maxScrollPct = pct;
      activeParaIdx = Math.min(
        Math.max(0, blocks.length - 1),
        Math.floor(pct * blocks.length)
      );
    };

    const tickInterval = window.setInterval(() => {
      if (document.visibilityState !== "visible") {
        lastTickMs = Date.now();
        return;
      }
      const now = Date.now();
      const dtSec = Math.min(5, Math.max(1, Math.round((now - lastTickMs) / 1000)));
      lastTickMs = now;
      const key = String(activeParaIdx);
      paragraphDwell[key] = Math.min(600, (paragraphDwell[key] || 0) + dtSec);
    }, 2000);

    window.addEventListener("scroll", handleScroll, { passive: true });
    handleScroll();

    const flushTelemetry = () => {
      if (flushed) return;
      flushed = true;
      const dwellSeconds = Math.max(1, Math.round((Date.now() - startedAt) / 1000));
      const reachedEnd = maxScrollPct >= 0.85 && dwellSeconds >= 8;
      const now = new Date();
      const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;

      const recordFn = httpsCallable(functions, "recordChapterSession");
      recordFn({
        storyId,
        chapterId,
        chapterIndex: chapterIndex >= 0 ? chapterIndex : 0,
        chapterTitle: chapterTitle || "",
        dwellSeconds,
        wordsRead: readWords,
        reachedEnd,
        isFirstOpen,
        platform: "web",
        mode: hasAudio ? "audio" : "text",
        locale: locale || "tr",
        totalParagraphs: blocks.length,
        lastActiveParagraph: activeParaIdx,
        paragraphDwell,
        dateKey: todayKey,
      }).catch(() => {});

      // Safe non-tamperable genre affinity update for signed-in users
      if (user && isFirstOpen && storyCategories.length > 0) {
        const cleanCats = storyCategories.slice(0, 3).map((c) => c.trim()).filter(Boolean);
        if (cleanCats.length > 0) {
          const catPayload: Record<string, unknown> = {
            read_genres_list: arrayUnion(...cleanCats),
          };
          for (const rawCat of cleanCats) {
            const safeCat = rawCat.replace(/[.~*/[\]]/g, "_").trim();
            if (safeCat) catPayload[`stats.genre_affinity.${safeCat}`] = increment(1);
          }
          updateDoc(doc(db, "users", user.uid), catPayload).catch(() => {});
        }
      }
    };

    const handleVisChange = () => {
      if (document.visibilityState === "hidden") flushTelemetry();
    };
    document.addEventListener("visibilitychange", handleVisChange);

    // Also flush after 12s if user is actively reading (captures open views cleanly)
    const initialFlushTimer = window.setTimeout(() => {
      if (!flushed && maxScrollPct >= 0.85) flushTelemetry();
    }, 12000);

    return () => {
      window.clearInterval(tickInterval);
      window.clearTimeout(initialFlushTimer);
      window.removeEventListener("scroll", handleScroll);
      document.removeEventListener("visibilitychange", handleVisChange);
      flushTelemetry();
    };
  }, [user, hasReadAccess, blocks, storyId, chapterId, storyCategories, chapterIndex, chapterTitle, hasAudio, locale]);

  const fetchUnlockedChapterBody = async () => {
    const getChapterContent = httpsCallable<
      { storyId: string; chapterId: string },
      {
        content?: string;
        paragraphAuthors?: string[];
        authorId?: string;
      }
    >(functions, "getChapterContent");
    const contentRes = await getChapterContent({ storyId, chapterId });
    const parsed = parseChapterBlocks(contentRes.data?.content || "");
    setBlocks(parsed);
    if (Array.isArray(contentRes.data?.paragraphAuthors)) {
      setParagraphAuthors(contentRes.data.paragraphAuthors.map(String));
    }
    if (contentRes.data?.authorId) {
      setChapterAuthorId(String(contentRes.data.authorId));
    }
    setPrivateDenied(false);
    setPrivateCheckedForId(chapterId);
  };

  const handleUnlockSingleChapter = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`);
      return;
    }
    setUnlocking(true);
    setUnlockError(null);
    setInsufficientFundsCost(null);
    try {
      const unlockFn = httpsCallable<
        { storyId: string; chapterId: string },
        { success?: boolean; error?: string; message?: string }
      >(functions, "unlockChapter");
      const res = await unlockFn({ storyId, chapterId });
      if (res.data?.success) {
        setUnlockedLocally(true);
        await fetchUnlockedChapterBody();
        return;
      }
      if (res.data?.error === "INSUFFICIENT_FUNDS") {
        setInsufficientFundsCost(chapterPrice);
        return;
      }
      setUnlockError(
        res.data?.message || t("webChapterUnlockFailed", "Chapter could not be unlocked.")
      );
    } catch {
      setUnlockError(t("webOperationErrorRetry", "An error occurred. Please try again."));
    } finally {
      setUnlocking(false);
    }
  };

  const handlePurchaseEntireStory = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`);
      return;
    }
    setUnlocking(true);
    setUnlockError(null);
    setInsufficientFundsCost(null);
    try {
      const purchaseFn = httpsCallable<
        { storyId: string },
        { success?: boolean; error?: string; price?: number }
      >(functions, "purchaseStory");
      const res = await purchaseFn({ storyId });
      if (res.data?.success) {
        setUnlockedLocally(true);
        await fetchUnlockedChapterBody();
        return;
      }
      if (res.data?.error === "INSUFFICIENT_FUNDS") {
        setInsufficientFundsCost(Number(res.data?.price || chapterPrice));
        return;
      }
      setUnlockError(
        t("webUnlockAllError", "Could not complete unlocking all chapters.")
      );
    } catch {
      setUnlockError(t("webPurchaseError", "An error occurred during purchase."));
    } finally {
      setUnlocking(false);
    }
  };

  const updateSurface = (next: ReaderSurface) => {
    try {
      localStorage.setItem("codex_reader_surface", next);
      window.dispatchEvent(new Event(PREFS_EVENT));
    } catch {}
  };

  const updateFont = (next: ReaderFont) => {
    try {
      localStorage.setItem("codex_reader_font", next);
      window.dispatchEvent(new Event(PREFS_EVENT));
    } catch {}
  };

  const updateFontSize = (next: number) => {
    const clamped = Math.min(26, Math.max(15, next));
    try {
      localStorage.setItem("codex_reader_size", String(clamped));
      window.dispatchEvent(new Event(PREFS_EVENT));
    } catch {}
  };

  const updateWarmth = (next: number) => {
    const clamped = Math.min(0.45, Math.max(0, Number(next.toFixed(2))));
    try {
      localStorage.setItem("codex_reader_warmth", String(clamped));
      window.dispatchEvent(new Event(PREFS_EVENT));
    } catch {}
  };

  const stopTts = () => {
    if (typeof window !== "undefined" && "speechSynthesis" in window) {
      window.speechSynthesis.cancel();
    }
    setTtsPlaying(false);
    setTtsParaIdx(null);
  };

  const speakParagraphFrom = (startIndex: number) => {
    if (typeof window === "undefined" || !("speechSynthesis" in window)) return;
    window.speechSynthesis.cancel();
    const list = blocks;
    if (startIndex >= list.length) {
      setTtsPlaying(false);
      setTtsParaIdx(null);
      return;
    }
    const blk = list[startIndex];
    const utterance = new SpeechSynthesisUtterance(blk.text);
    utterance.rate = ttsRate;
    utterance.lang = locale || "en-US";
    utterance.onend = () => {
      speakParagraphFrom(startIndex + 1);
    };
    utterance.onerror = () => {
      setTtsPlaying(false);
    };
    setTtsParaIdx(startIndex);
    setTtsPlaying(true);
    window.speechSynthesis.speak(utterance);
  };

  const toggleTts = () => {
    if (ttsPlaying) {
      stopTts();
    } else if (blocks.length > 0) {
      speakParagraphFrom(ttsParaIdx ?? 0);
    }
  };

  const pushInteractivePath = (nextNodeId: string) => {
    try {
      const key = `codex_interactive_path_${storyId}`;
      const raw = sessionStorage.getItem(key);
      const arr = raw ? (JSON.parse(raw) as string[]) : [];
      if (arr[arr.length - 1] !== chapterId) arr.push(chapterId);
      if (arr[arr.length - 1] !== nextNodeId) arr.push(nextNodeId);
      sessionStorage.setItem(key, JSON.stringify(arr.slice(-30)));
    } catch {}
  };

  const handleToggleChapterLike = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`);
      return;
    }
    const likeRef = doc(
      db,
      "stories",
      storyId,
      "chapters",
      chapterId,
      "chapter_likes",
      user.uid
    );
    const chapRef = doc(db, "stories", storyId, "chapters", chapterId);
    const next = !isLiked;
    setIsLiked(next);
    setLikesCount((p) => Math.max(0, p + (next ? 1 : -1)));
    try {
      if (next) {
        await setDoc(likeRef, { likedAt: serverTimestamp() });
        await updateDoc(chapRef, { likes: increment(1) });
      } else {
        await deleteDoc(likeRef);
        await updateDoc(chapRef, { likes: increment(-1) });
      }
    } catch {
      setIsLiked(!next);
      setLikesCount((p) => Math.max(0, p + (next ? -1 : 1)));
    }
  };

  const openCommentsDrawer = (opts?: {
    quote?: string | null;
    paragraphIndex?: number | null;
    filterParagraphIndex?: number | null;
  }) => {
    setSelectionBar(null);
    if (opts && "quote" in opts) {
      setDrawerQuote(opts.quote ?? null);
      setDrawerQuoteParaIdx(opts.paragraphIndex ?? null);
    } else {
      setDrawerQuote(null);
      setDrawerQuoteParaIdx(null);
    }
    setDrawerFilterParaIdx(opts?.filterParagraphIndex ?? null);
    setCommentsDrawerOpen(true);
  };

  const handleParagraphTextSelect = (pIdx: number) => {
    if (typeof window === "undefined") return;
    const sel = window.getSelection();
    if (!sel || sel.isCollapsed) {
      setSelectionBar(null);
      return;
    }
    const text = sel.toString().trim().replace(/\s+/g, " ");
    if (text.length < 2) {
      setSelectionBar(null);
      return;
    }
    try {
      const range = sel.getRangeAt(0);
      const rect = range.getBoundingClientRect();
      if (!rect.width && !rect.height) return;
      const top = Math.max(56, rect.top - 48);
      const left = Math.min(
        window.innerWidth - 110,
        Math.max(110, rect.left + rect.width / 2)
      );
      setSelectionBar({
        text: text.slice(0, 240),
        paragraphIndex: pIdx,
        top,
        left,
      });
    } catch {
      setSelectionBar(null);
    }
  };

  const handleJumpToParagraph = (pIdx: number) => {
    const el = document.getElementById(`reader-para-${pIdx}`);
    if (el) {
      el.scrollIntoView({ behavior: "smooth", block: "center" });
      setHighlightedParaIdx(pIdx);
      setTimeout(() => {
        setHighlightedParaIdx((prev) => (prev === pIdx ? null : prev));
      }, 2200);
    }
  };

  const handleVotePoll = async (optionIdx: number) => {
    if (!user || votingPoll || !poll) return;
    if (typeof poll.userVotes[user.uid] === "number") return;
    setVotingPoll(true);
    try {
      const voteFn = httpsCallable<
        { storyId: string; chapterId: string; optionIndex: number },
        { success?: boolean }
      >(functions, "castStoryPollVote");
      await voteFn({ storyId, chapterId, optionIndex: optionIdx });
      setPoll((prev) => {
        if (!prev) return prev;
        const nextVotes = { ...prev.votes };
        nextVotes[String(optionIdx)] = (nextVotes[String(optionIdx)] || 0) + 1;
        return {
          ...prev,
          votes: nextVotes,
          userVotes: { ...prev.userVotes, [user.uid]: optionIdx },
        };
      });
    } catch {
      // Already voted or poll closed
    } finally {
      setVotingPoll(false);
    }
  };

  const handleParagraphReact = async (pIdx: number, emoji: string) => {
    if (!user) return;
    const prevMine = myReactions[pIdx];
    const docRef = doc(
      db,
      "stories",
      storyId,
      "chapters",
      chapterId,
      "reactions",
      `${user.uid}_${pIdx}`
    );
    if (prevMine === emoji) {
      await deleteDoc(docRef).catch(() => {});
      setMyReactions((p) => {
        const copy = { ...p };
        delete copy[pIdx];
        return copy;
      });
      setReactionsMap((p) => {
        const cur = { ...(p[pIdx] || {}) };
        cur[emoji] = Math.max(0, (cur[emoji] || 1) - 1);
        if (cur[emoji] === 0) delete cur[emoji];
        return { ...p, [pIdx]: cur };
      });
    } else {
      await setDoc(docRef, {
        userId: user.uid,
        paragraphIndex: pIdx,
        emoji,
        updatedAt: serverTimestamp(),
      }).catch(() => {});
      setMyReactions((p) => ({ ...p, [pIdx]: emoji }));
      setReactionsMap((p) => {
        const cur = { ...(p[pIdx] || {}) };
        if (prevMine) {
          cur[prevMine] = Math.max(0, (cur[prevMine] || 1) - 1);
          if (cur[prevMine] === 0) delete cur[prevMine];
        }
        cur[emoji] = (cur[emoji] || 0) + 1;
        return { ...p, [pIdx]: cur };
      });
    }
  };

  const handleSearchGiftUsers = async (e: React.FormEvent) => {
    e.preventDefault();
    const qStr = giftQuery.trim().toLowerCase();
    if (!qStr) return;
    const snap = await getDocs(
      query(
        collection(db, "users"),
        orderBy("name_lowercase"),
        where("name_lowercase", ">=", qStr),
        where("name_lowercase", "<=", `${qStr}\uf8ff`),
        limit(8)
      )
    ).catch(() => null);
    if (!snap) return;
    setGiftUsers(
      snap.docs
        .filter((d) => d.id !== user?.uid)
        .map((d) => ({
          uid: d.id,
          name: String(d.data().name || t("okur", "Reader")),
          username: String(d.data().username || ""),
        }))
    );
  };

  const handleGiftToUser = async (receiverId: string, receiverName: string) => {
    if (!user) return;
    setGiftStatus(t("webSending", "Sending..."));
    try {
      const fn = httpsCallable<
        { storyId: string; chapterId: string; receiverId: string },
        { success: boolean; error?: string }
      >(functions, "giftChapter");
      const res = await fn({ storyId, chapterId, receiverId });
      if (!res.data.success) {
        setGiftStatus(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? t("yetersizBakiyeHata", "Insufficient balance.")
            : t("webGiftSendFailed", "Gift could not be sent.")
        );
        return;
      }
      setGiftStatus(
        t("giftSent", "Gift sent to: {name}", { name: receiverName })
      );
    } catch {
      setGiftStatus(t("webGiftSendFailed", "Gift could not be sent."));
    }
  };

  const surfaceStyles: Record<
    ReaderSurface,
    { bg: string; card: string; text: string; muted: string; border: string; label: string }
  > = {
    paper: {
      bg: "#F8F5F2",
      card: "#FFFFFF",
      text: "#2C2C2C",
      muted: "#6B6B65",
      border: "#DCD8D0",
      label: t("kagit", "Paper"),
    },
    light: {
      bg: "#FFFFFF",
      card: "#F6F6F4",
      text: "#1A1A1A",
      muted: "#666666",
      border: "#E2E2DE",
      label: t("appearanceThemeBright", "Light"),
    },
    sepia: {
      bg: "#F4ECD8",
      card: "#EFE4CC",
      text: "#5B4636",
      muted: "#705D43",
      border: "#D6C5A4",
      label: t("appearanceThemeSepia", "Sepia"),
    },
    sakura: {
      bg: "#FFF0F5",
      card: "#FFE4ED",
      text: "#4A2A32",
      muted: "#8C5865",
      border: "#F3CBD8",
      label: t("appearanceThemeSakura", "Sakura"),
    },
    lavender: {
      bg: "#F5F0FF",
      card: "#EBE2FC",
      text: "#36284F",
      muted: "#6C588C",
      border: "#DACCF5",
      label: t("appearanceThemeLavender", "Lavender"),
    },
    mint: {
      bg: "#F0F7F4",
      card: "#E3EFE9",
      text: "#1D382B",
      muted: "#4C7561",
      border: "#C9E0D4",
      label: t("appearanceThemeMint", "Mint"),
    },
    peach: {
      bg: "#FFF5EE",
      card: "#FCE9DA",
      text: "#4D3628",
      muted: "#87634D",
      border: "#F0D5C2",
      label: t("seftali", "Peach"),
    },
    berry: {
      bg: "#1E1424",
      card: "#2B1D33",
      text: "#EBDDF5",
      muted: "#B39CC4",
      border: "#442F52",
      label: t("murdum", "Berry"),
    },
    dark: {
      bg: "#0F0F0F",
      card: "#191B20",
      text: "#E0E0E0",
      muted: "#8E929B",
      border: "#2B2F37",
      label: t("themeDark", "Dark"),
    },
  };

  const palette = surfaceStyles[surface] || surfaceStyles.paper;
  const fontFamilyMap: Record<ReaderFont, string> = {
    merriweather: "var(--font-merriweather), Georgia, serif",
    literata: "var(--font-literata), Georgia, serif",
    playfair: "var(--font-playfair), Georgia, serif",
    cormorant: "var(--font-cormorant), Georgia, serif",
    lora: "var(--font-lora), Georgia, serif",
    outfit: "var(--font-outfit), sans-serif",
    montserrat: "var(--font-montserrat), sans-serif",
  };
  const focusBadgeLabel = `${String(Math.floor(focusRemainingSec / 60)).padStart(2, "0")}:${String(
    focusRemainingSec % 60
  ).padStart(2, "0")}`;

  return (
    <div
      style={{ backgroundColor: palette.bg, color: palette.text }}
      className="min-h-screen transition-colors duration-200 pb-24 relative"
    >
      {/* Blue-Light Warmth Filter Overlay */}
      {warmth > 0 && (
        <div
          aria-hidden="true"
          className="fixed inset-0 z-[70] pointer-events-none"
          style={{ backgroundColor: `rgba(217, 119, 6, ${warmth})` }}
        />
      )}

      {/* Focus Complete Banner */}
      {focusFinishedToast && (
        <div className="fixed bottom-6 right-6 z-[75] folio-bento p-4 bg-card border-coral shadow-xl flex items-center gap-3">
          <Timer className="h-5 w-5 text-coral" />
          <span className="text-xs font-bold text-ink-primary">
            {t("focusModeCompleted", "Focus timer completed!")}
          </span>
          <button
            type="button"
            onClick={() => setFocusFinishedToast(false)}
            className="cursor-pointer"
          >
            <X className="h-4 w-4 text-ink-muted" />
          </button>
        </div>
      )}
      {/* Reading Progress Line */}
      <div className="fixed top-[70px] left-0 right-0 z-40 h-1 bg-transparent">
        <div
          className="h-full bg-[var(--signal-coral)] transition-all duration-150"
          style={{ width: `${scrollProgress}%` }}
        />
      </div>

      {/* Sub-header Reader Bar */}
      <div
        style={{
          backgroundColor: palette.card,
          borderColor: palette.border,
        }}
        className="border-b px-4 py-3 sm:px-6"
      >
        <div className="mx-auto flex max-w-[920px] flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-3 min-w-0">
            <Link
              prefetch={false}
              href={`/story/${storyId}`}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs shrink-0"
            >
              <ArrowLeft className="h-3.5 w-3.5" />
              <span>{t("webBackToStory", "Back to Story")}</span>
            </Link>
            <div className="min-w-0">
              <div className="truncate text-sm font-bold">
                {getStoryTitleDisplay(storyTitle, t)}
              </div>
              <div style={{ color: palette.muted }} className="text-xs truncate">
                {authorId ? (
                  <Link prefetch={false} href={`/user/${authorId}`} className="hover:underline">
                    {authorName}
                  </Link>
                ) : (
                  authorName
                )}
              </div>
            </div>
          </div>

          <div className="flex items-center gap-2">
            {/* Reader Utility Tools + Chapter Selector */}
            {hasReadAccess && (
              <div className="flex items-center gap-1.5">
                <button
                  type="button"
                  onClick={() => setRecapOpen(true)}
                  title={t("webStoryRecapTitle", "Story Recap")}
                  className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                >
                  <ScrollText className="h-3.5 w-3.5 text-coral" />
                </button>
                <button
                  type="button"
                  onClick={() => setFocusOpen(true)}
                  title={t("focusModeTitle", "Focus Mode")}
                  className={`folio-btn !py-1.5 !px-2.5 !text-xs cursor-pointer ${
                    focusRunning ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <Timer className="h-3.5 w-3.5" />
                  {focusRunning && (
                    <span className="folio-mono text-[11px] font-bold">
                      {focusBadgeLabel}
                    </span>
                  )}
                </button>
                <button
                  type="button"
                  onClick={() => {
                    setAutoScrollOpen((p) => {
                      const next = !p;
                      setAutoScrollPlaying(next);
                      return next;
                    });
                  }}
                  title={t("autoScroll", "Auto Scroll")}
                  className={`folio-btn !py-1.5 !px-2.5 !text-xs cursor-pointer ${
                    autoScrollOpen ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <ScrollText className="h-3.5 w-3.5" />
                </button>
                <button
                  type="button"
                  onClick={toggleTts}
                  title={t("listenBtn", "Read Aloud")}
                  className={`folio-btn !py-1.5 !px-2.5 !text-xs cursor-pointer ${
                    ttsPlaying ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  {ttsPlaying ? (
                    <Square className="h-3.5 w-3.5" />
                  ) : (
                    <Volume2 className="h-3.5 w-3.5" />
                  )}
                </button>
              </div>
            )}

            {/* Native Chapter Selector */}
            {chaptersList.length > 0 && (
              <select
                aria-label={t("webSelectChapter", "Select chapter")}
                value={chapterId}
                onChange={(e) => router.push(`/read/${storyId}/${e.target.value}`)}
                style={{
                  backgroundColor: palette.bg,
                  borderColor: palette.border,
                  color: palette.text,
                }}
                className="h-9 max-w-[190px] rounded-[10px] border px-2.5 text-xs font-semibold focus:outline-none"
              >
                {chaptersList.map((ch, idx) => {
                  const lockedItem =
                    isOriginal && (ch.isPaidLocked || idx >= freeChapters);
                  return (
                    <option key={ch.id} value={ch.id}>
                      {String(idx + 1).padStart(2, "0")}.{" "}
                      {getChapterTitleDisplay(ch.title, idx, t)}
                      {lockedItem ? " 🔒" : ""}
                    </option>
                  );
                })}
              </select>
            )}

            <button
              type="button"
              onClick={() => setShowSettings((prev) => !prev)}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
            >
              <SlidersHorizontal className="h-3.5 w-3.5 text-coral" />
              <span className="hidden sm:inline">
                {t("appearance", "Appearance")}
              </span>
            </button>
          </div>
        </div>

        {/* Reader Appearance Controls (9 Themes + Warmth + 7 Fonts + Size) */}
        {showSettings && (
          <div
            style={{ borderColor: palette.border }}
            className="mx-auto mt-3 max-w-[920px] border-t pt-3 space-y-3"
          >
            {/* 9 Mobile Reading Themes */}
            <div className="flex flex-wrap items-center gap-1.5">
              <span className="folio-mono text-[11px] uppercase mr-1" style={{ color: palette.muted }}>
                {t("webSurfaceLabel", "THEME")}:
              </span>
              {(Object.keys(surfaceStyles) as ReaderSurface[]).map((s) => {
                const st = surfaceStyles[s];
                return (
                  <button
                    key={s}
                    type="button"
                    onClick={() => updateSurface(s)}
                    style={{
                      backgroundColor: st.bg,
                      color: st.text,
                    }}
                    className={`rounded-[9px] px-2.5 py-1 text-xs font-semibold border cursor-pointer transition-transform ${
                      surface === s
                        ? "border-2 border-[var(--signal-coral)] scale-105 shadow-xs"
                        : "border-current/25 opacity-85"
                    }`}
                  >
                    {st.label}
                  </button>
                );
              })}
            </div>

            <div className="flex flex-wrap items-center justify-between gap-4">
              {/* 7 Mobile Fonts */}
              <div className="flex flex-wrap items-center gap-1.5">
                <span className="folio-mono text-[11px] uppercase mr-1" style={{ color: palette.muted }}>
                  {t("webFontLabel", "FONT")}:
                </span>
                {[
                  { id: "merriweather" as const, label: "Merriweather" },
                  { id: "literata" as const, label: "Literata" },
                  { id: "playfair" as const, label: "Playfair" },
                  { id: "cormorant" as const, label: "Cormorant" },
                  { id: "lora" as const, label: "Lora" },
                  { id: "outfit" as const, label: "Outfit" },
                  { id: "montserrat" as const, label: "Montserrat" },
                ].map((f) => (
                  <button
                    key={f.id}
                    type="button"
                    onClick={() => updateFont(f.id)}
                    className={`rounded-[8px] px-2.5 py-1 text-xs font-semibold border cursor-pointer ${
                      fontStyle === f.id
                        ? "border-[var(--signal-coral)] text-[var(--signal-coral)]"
                        : "border-current/20 opacity-75"
                    }`}
                  >
                    {f.label}
                  </button>
                ))}
              </div>

              {/* Font Size & Blue-Light Warmth & TTS Speed */}
              <div className="flex flex-wrap items-center gap-4">
                <div className="flex items-center gap-1.5">
                  <span className="folio-mono text-[11px] uppercase" style={{ color: palette.muted }}>
                    {t("webWarmthLabel", "WARMTH")}:
                  </span>
                  <input
                    type="range"
                    min={0}
                    max={0.45}
                    step={0.05}
                    value={warmth}
                    onChange={(e) => updateWarmth(Number(e.target.value))}
                    className="w-20 accent-[var(--signal-coral)]"
                  />
                </div>

                <div className="flex items-center gap-1.5">
                  <span className="folio-mono text-[11px] uppercase" style={{ color: palette.muted }}>
                    TTS:
                  </span>
                  <select
                    value={ttsRate}
                    onChange={(e) => setTtsRate(Number(e.target.value))}
                    style={{ backgroundColor: palette.bg, borderColor: palette.border }}
                    className="rounded-[7px] border px-1.5 py-0.5 text-xs font-mono"
                  >
                    {[0.8, 1.0, 1.25, 1.5].map((r) => (
                      <option key={r} value={r}>
                        {r}x
                      </option>
                    ))}
                  </select>
                </div>

                <div className="flex items-center gap-1.5">
                  <span className="folio-mono text-[11px] uppercase" style={{ color: palette.muted }}>
                    {fontSize}px
                  </span>
                  <button
                    type="button"
                    onClick={() => updateFontSize(fontSize - 1)}
                    className="rounded-[8px] border border-current/20 px-2.5 py-0.5 text-sm font-bold cursor-pointer"
                  >
                    A-
                  </button>
                  <button
                    type="button"
                    onClick={() => updateFontSize(fontSize + 1)}
                    className="rounded-[8px] border border-current/20 px-2.5 py-0.5 text-sm font-bold cursor-pointer"
                  >
                    A+
                  </button>
                </div>
              </div>
            </div>
          </div>
        )}
      </div>

      {/* Main Literary Column */}
      <article className="mx-auto max-w-[760px] px-5 sm:px-8 pt-10 space-y-8">
        <header className="space-y-3 border-b pb-6" style={{ borderColor: palette.border }}>
          <div className="flex items-center gap-2">
            <span className="folio-badge folio-badge-coral uppercase">
              {t("chapter", "CHAPTER")} {String(chapterIndex + 1).padStart(2, "0")}
            </span>
            <span className="folio-mono text-xs uppercase" style={{ color: palette.muted }}>
              {t("webPercentRead", "{pct}% READ", { pct: scrollProgress })}
            </span>
          </div>
          <h1 className="folio-display text-2xl sm:text-4xl font-bold leading-tight">
            {getChapterTitleDisplay(chapterTitle, chapterIndex, t)}
          </h1>
          {hasReadAccess &&
            effectiveAuthorNoteAudioUrl &&
            effectiveAuthorNoteAudioUrl.startsWith("http") && (
              <div className="pt-1">
                <a
                  href="#author-voice-note"
                  className="folio-badge folio-badge-coral inline-flex items-center gap-1.5 hover:opacity-90"
                >
                  <Mic className="h-3.5 w-3.5" />
                  <span>{t("webAuthorVoiceNoteTitle", "Author's Voice Note")}</span>
                </a>
              </div>
            )}
          {hasReadAccess && (isAudiobook || narrations.length > 0) && narrations.length > 0 && (
            <div className="mt-5">
              <WebAudiobookPlayer
                storyTitle={getStoryTitleDisplay(storyTitle, t)}
                chapterTitle={getChapterTitleDisplay(chapterTitle, chapterIndex, t)}
                coverUrl={storyCover}
                narrations={narrations}
              />
            </div>
          )}
        </header>

        {loadingPrivate ? (
          <div className="py-12 text-center text-sm opacity-75">
            {t("webVerifyingChapterAccess", "Verifying session and chapter content...")}
          </div>
        ) : !user ? (
          <div
            style={{ backgroundColor: palette.card, borderColor: palette.border }}
            className="rounded-[24px] border p-8 text-center space-y-5 shadow-sm"
          >
            <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-[var(--signal-coral)]/15 text-[var(--signal-coral)]">
              <Lock className="h-7 w-7" />
            </div>
            <div className="space-y-2">
              <span className="folio-badge folio-badge-coral">
                {t("mustLogin", "You Must Login")}
              </span>
              <h2 className="folio-display text-2xl font-bold">
                {t("loginNeededTitle", "Login Required")}
              </h2>
              <p style={{ color: palette.muted }} className="text-sm max-w-md mx-auto">
                {t(
                  "loginNeededSubtitle",
                  "You need to log in to perform this action."
                )}
              </p>
            </div>
            <div className="flex flex-wrap justify-center gap-3 pt-2">
              <Link
                prefetch={false}
                href={`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                className="folio-btn folio-btn-coral"
              >
                {t("login", "Login")}
              </Link>
              <Link
                prefetch={false}
                href={`/register?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                className="folio-btn folio-btn-outline"
              >
                {t("signup", "Sign Up")}
              </Link>
              <Link prefetch={false} href={`/story/${storyId}`} className="folio-btn folio-btn-outline">
                {t("chapter", "Chapter")}
              </Link>
            </div>
          </div>
        ) : isPremiumLocked ? (
          <div
            style={{ backgroundColor: palette.card, borderColor: palette.border }}
            className="rounded-[24px] border p-8 text-center space-y-5 shadow-sm"
          >
            <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-[var(--signal-coral)]/15 text-[var(--signal-coral)]">
              <Crown className="h-7 w-7" />
            </div>
            <div className="space-y-2">
              <span className="folio-badge folio-badge-coral">
                CODEX PREMIUM · PRO
              </span>
              <h2 className="folio-display text-2xl font-bold">
                {t("premiumMembership", "Premium Exclusive Chapter")}
              </h2>
              <p style={{ color: palette.muted }} className="text-sm max-w-md mx-auto">
                {t("premiumBenefit", "Upgrade to Codex Premium to unlock VIP chapters and exclusive benefits.")}
              </p>
            </div>
            <div className="flex flex-wrap justify-center gap-3 pt-2">
              <Link prefetch={false} href="/wallet?tab=store&focus=premium" className="folio-btn folio-btn-coral">
                <Crown className="h-4 w-4" />
                <span>{t("premiumMembership", "Premium")}</span>
              </Link>
              {authorId && (
                <Link prefetch={false} href={`/user/${authorId}`} className="folio-btn folio-btn-outline">
                  <span>{t("yazaraAboneOl", "Subscribe to Author")}</span>
                </Link>
              )}
              <Link prefetch={false} href={`/story/${storyId}`} className="folio-btn folio-btn-outline">
                {t("chapter", "Chapters")}
              </Link>
            </div>
          </div>
        ) : lockedNotice || (!hasReadAccess && blocks.length === 0) ? (
          <div
            style={{ backgroundColor: palette.card, borderColor: palette.border }}
            className="rounded-[24px] border p-8 text-center space-y-5 shadow-sm"
          >
            <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-[var(--signal-coral)]/15 text-[var(--signal-coral)]">
              <Lock className="h-7 w-7" />
            </div>
            <div className="space-y-2">
              <span className="folio-badge folio-badge-coral">
                CODEX ORIGINALS · {chapterPrice} {t("coin", "Coin").toUpperCase()}
              </span>
              <h2 className="folio-display text-2xl font-bold">
                {t("chapterLockedTitle", "Chapter Locked")}
              </h2>
              <p style={{ color: palette.muted }} className="text-sm max-w-md mx-auto">
                {t(
                  "chapterLockedDesc",
                  "You must unlock this Codex Original chapter to read."
                )}
              </p>
            </div>

            {user && (
              <div className="mx-auto inline-flex items-center gap-2 rounded-full border border-current/15 px-4 py-1.5 text-xs font-semibold">
                <Coins className="h-3.5 w-3.5 text-[var(--signal-coral)]" />
                <span>
                  {t("webCurrentBalance", "Current Balance: {coins} Coin", {
                    coins: formatLocaleNumber(
                      (Number(profile?.codexCoins || 0) || 0) +
                        (Number(profile?.bonusCoins || 0) || 0),
                      locale
                    ),
                  })}
                </span>
              </div>
            )}

            {insufficientFundsCost !== null && (
              <div className="mx-auto max-w-md rounded-[16px] border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/10 p-4 text-sm space-y-2.5">
                <p className="font-semibold">
                  {t("webInsufficientCoinsNeed", "Insufficient Coin Balance ({coins} Coins needed).", {
                    coins: insufficientFundsCost,
                  })}
                </p>
                <p style={{ color: palette.muted }} className="text-xs">
                  {t(
                    "webInsufficientCoinsDesc",
                    "Your current Codex Coin balance is not enough to unlock this chapter."
                  )}
                </p>
                <Link
                  prefetch={false}
                  href="/wallet"
                  className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                >
                  <Coins className="h-3.5 w-3.5" />
                  <span>{t("webGoToWallet", "Go to Wallet")}</span>
                </Link>
              </div>
            )}

            {unlockError && (
              <p className="text-xs font-semibold text-[var(--status-danger)]">
                {unlockError}
              </p>
            )}

            <div className="flex flex-wrap justify-center gap-3 pt-2">
              {!user ? (
                <Link
                  prefetch={false}
                  href={`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                  className="folio-btn folio-btn-coral"
                >
                  {t("login", "Log In")}
                </Link>
              ) : (
                <>
                  <button
                    type="button"
                    disabled={unlocking}
                    onClick={handleUnlockSingleChapter}
                    className="folio-btn folio-btn-coral cursor-pointer"
                  >
                    <Coins className="h-4 w-4" />
                    <span>
                      {unlocking
                        ? t("webUnlocking", "Unlocking...")
                        : t("webUnlockChapterPrice", "Unlock Chapter ({coins} Coins)", {
                            coins: chapterPrice,
                          })}
                    </span>
                  </button>
                  <button
                    type="button"
                    disabled={unlocking}
                    onClick={handlePurchaseEntireStory}
                    className="folio-btn folio-btn-outline cursor-pointer"
                  >
                    <Sparkles className="h-4 w-4 text-[var(--signal-coral)]" />
                    <span>
                      {t("webUnlockAllChaptersDiscount", "Unlock All Chapters ({discount}% Off)", {
                        discount: buyAllDiscount,
                      })}
                    </span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setGiftOpen(true)}
                    className="folio-btn folio-btn-outline cursor-pointer"
                  >
                    <Gift className="h-4 w-4 text-[var(--signal-coral)]" />
                    <span>{t("webGiftToFriend", "Gift to a Friend")}</span>
                  </button>
                </>
              )}
              <Link prefetch={false} href={`/story/${storyId}`} className="folio-btn folio-btn-outline">
                {t("chapter", "Chapter")}
              </Link>
            </div>
          </div>
        ) : blocks.length > 0 ? (
          <div className="space-y-5">
            {isCoAuthored && (
              <div
                style={{
                  backgroundColor: palette.card,
                  borderColor: palette.border,
                }}
                className="rounded-[16px] border px-4 py-3 flex flex-wrap items-center justify-between gap-3"
              >
                <div className="flex flex-wrap items-center gap-3">
                  <span className="folio-mono text-[10.5px] font-bold uppercase tracking-wider inline-flex items-center gap-1.5 text-[#2563EB] dark:text-blue-400">
                    <Users className="h-3.5 w-3.5" />
                    {t("coAuthorColorsTitle", "Co-Author Colors")}
                  </span>
                  <div className="flex flex-wrap items-center gap-2">
                    {authorsRoster.map((entry) => (
                      <Link
                        prefetch={false}
                        key={entry.uid}
                        href={`/user/${entry.uid}`}
                        className="inline-flex items-center gap-1.5 rounded-full border px-2.5 py-0.5 text-xs font-semibold hover:opacity-85 transition-opacity"
                        style={{
                          borderColor: hexToRgba(entry.color, 0.45),
                          backgroundColor: hexToRgba(entry.color, 0.12),
                        }}
                      >
                        <span
                          className="h-2.5 w-2.5 rounded-full shrink-0"
                          style={{ backgroundColor: entry.color }}
                        />
                        <span>{entry.name}</span>
                      </Link>
                    ))}
                  </div>
                </div>
                <button
                  type="button"
                  onClick={() => setShowAuthorColors((v) => !v)}
                  className="folio-mono text-[11px] font-bold px-2.5 py-1 rounded-full border border-current/20 hover:opacity-80 cursor-pointer"
                >
                  {showAuthorColors
                    ? t("coAuthorHideColors", "Hide Colors")
                    : t("coAuthorShowColors", "Show Colors")}
                </button>
              </div>
            )}

            <div
              style={{
                fontSize: `${fontSize}px`,
                fontFamily: fontFamilyMap[fontStyle] || fontFamilyMap.merriweather,
              }}
              className="space-y-4 leading-[1.82]"
            >
              {blocks.map((block, i) => {
                const resolvedAuthorUid =
                  (i < paragraphAuthors.length && paragraphAuthors[i]) ||
                  chapterAuthorId ||
                  authorId;
                const prevAuthorUid =
                  i > 0
                    ? (i - 1 < paragraphAuthors.length && paragraphAuthors[i - 1]) ||
                      chapterAuthorId ||
                      authorId
                    : "";
                const authorEntry =
                  isCoAuthored && showAuthorColors
                    ? authorByUid.get(resolvedAuthorUid) || authorsRoster[0]
                    : null;
                const showAuthorTag =
                  Boolean(authorEntry) &&
                  (i === 0 || resolvedAuthorUid !== prevAuthorUid);

                if (block.type === "heading") {
                  return (
                    <h2
                      key={i}
                      style={
                        authorEntry
                          ? {
                              borderLeft: `3px solid ${authorEntry.color}`,
                              paddingLeft: "12px",
                            }
                          : undefined
                      }
                      className="folio-display text-2xl font-bold pt-4"
                    >
                      {block.text}
                    </h2>
                  );
                }
                if (block.type === "quote") {
                  return (
                    <blockquote
                      key={i}
                      style={{
                        borderColor: authorEntry?.color || "var(--signal-coral)",
                        color: palette.muted,
                        backgroundColor: authorEntry
                          ? hexToRgba(authorEntry.color, 0.06)
                          : undefined,
                      }}
                      className="border-l-4 pl-4 py-1.5 rounded-r-[10px] italic my-4"
                    >
                      {block.text}
                    </blockquote>
                  );
                }
                const pReacts = reactionsMap[i] || {};
                const reactEntries = Object.entries(pReacts).filter(([, cnt]) => cnt > 0);
                const pCommentCount = paraCommentCounts[i] || 0;
                const isExpanded = activeParaIdx === i;
                const isTtsActive = ttsPlaying && ttsParaIdx === i;
                const isJumpHighlighted = highlightedParaIdx === i;
                return (
                  <div
                    key={i}
                    id={`reader-para-${i}`}
                    data-paragraph-index={i}
                    style={
                      !isTtsActive && !isJumpHighlighted && authorEntry
                        ? {
                            borderLeft: `3px solid ${authorEntry.color}`,
                            backgroundColor: hexToRgba(authorEntry.color, 0.07),
                          }
                        : undefined
                    }
                    className={`group space-y-1.5 rounded-[10px] transition-colors ${
                      isTtsActive || isJumpHighlighted
                        ? "bg-[var(--signal-coral)]/12 px-3 py-2 -mx-3"
                        : authorEntry
                          ? "px-3.5 py-2"
                          : ""
                    }`}
                  >
                    {showAuthorTag && authorEntry && (
                      <div className="flex items-center gap-1.5 pb-0.5">
                        <span
                          className="h-2 w-2 rounded-full shrink-0"
                          style={{ backgroundColor: authorEntry.color }}
                        />
                        <span
                          className="folio-mono text-[10.5px] font-bold tracking-wide"
                          style={{ color: authorEntry.color }}
                        >
                          {authorEntry.name}
                        </span>
                      </div>
                    )}
                    <div className="flex items-start gap-2">
                      <p
                        className="flex-1 select-text"
                        onMouseUp={() => handleParagraphTextSelect(i)}
                        onTouchEnd={() => handleParagraphTextSelect(i)}
                      >
                        {block.text}
                      </p>
                      <div className="mt-1 flex shrink-0 items-center gap-1">
                        {pCommentCount > 0 && (
                          <button
                            type="button"
                            onClick={() =>
                              openCommentsDrawer({
                                filterParagraphIndex: i,
                              })
                            }
                            title={t("commentV2Title", "Comments")}
                            className="rounded-full border border-[var(--signal-coral)]/35 bg-[var(--signal-coral)]/10 px-1.5 py-0.5 text-[10px] text-[var(--signal-coral)] inline-flex items-center gap-0.5 cursor-pointer"
                          >
                            <MessageSquare className="h-2.5 w-2.5" />
                            <span className="folio-mono font-bold">{pCommentCount}</span>
                          </button>
                        )}
                        <button
                          type="button"
                          onClick={() => setActiveParaIdx(isExpanded ? null : i)}
                          title={t("webInlineCommentTooltip", "Add reaction or inline comment")}
                          className={`rounded-full border px-1.5 py-0.5 text-[11px] flex items-center gap-1 cursor-pointer transition-opacity ${
                            isExpanded || reactEntries.length > 0
                              ? "opacity-100 border-current/25"
                              : "opacity-0 group-hover:opacity-75 border-current/15"
                          }`}
                        >
                          <SmilePlus className="h-3 w-3 text-[var(--signal-coral)]" />
                          {reactEntries.length > 0 && (
                            <span className="folio-mono text-[10px]">
                              {reactEntries.reduce((s, [, c]) => s + c, 0)}
                            </span>
                          )}
                        </button>
                      </div>
                    </div>

                  {isExpanded && (
                    <div
                      style={{ backgroundColor: palette.card, borderColor: palette.border }}
                      className="rounded-[14px] border p-3 text-sm space-y-2.5"
                    >
                      <div className="flex flex-wrap gap-1.5">
                        {["😍", "🔥", "😢", "😱", "❤️", "😂", "👏", "🤯"].map((em) => (
                          <button
                            key={em}
                            type="button"
                            onClick={() => handleParagraphReact(i, em)}
                            className={`rounded-full border px-2.5 py-1 text-xs cursor-pointer ${
                              myReactions[i] === em
                                ? "border-[var(--signal-coral)] bg-[var(--signal-coral)]/15"
                                : "border-current/15"
                            }`}
                          >
                            {em} {pReacts[em] ? <span className="folio-mono ml-0.5">{pReacts[em]}</span> : null}
                          </button>
                        ))}
                      </div>

                      <div className="flex flex-wrap items-center justify-between gap-2 pt-1.5 border-t" style={{ borderColor: palette.border }}>
                        <div className="flex items-center gap-2">
                          <button
                            type="button"
                            onClick={() => {
                              setActiveParaIdx(null);
                              openCommentsDrawer({
                                filterParagraphIndex: i,
                              });
                            }}
                            className="inline-flex items-center gap-1.5 rounded-full bg-[var(--signal-coral)]/12 px-3 py-1 text-xs font-semibold text-[var(--signal-coral)] hover:bg-[var(--signal-coral)]/20 cursor-pointer"
                          >
                            <MessageSquare className="h-3 w-3" />
                            <span>
                              {t("commentV2ActionQuoteComment", "Comment")}
                              {pCommentCount > 0 ? ` (${pCommentCount})` : ""}
                            </span>
                          </button>
                          <QuoteShareAction
                            quote={block.text}
                            storyTitle={getStoryTitleDisplay(storyTitle, t)}
                            authorName={authorName}
                          />
                        </div>
                        <button
                          type="button"
                          onClick={() => speakParagraphFrom(i)}
                          className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px] inline-flex items-center gap-1 cursor-pointer"
                        >
                          <Volume2 className="h-3 w-3 text-coral" />
                          <span>{t("listenBtn", "Read from here")}</span>
                        </button>
                      </div>
                    </div>
                  )}
                </div>
              );
            })}
            </div>
          </div>
        ) : (
          <div className="py-10 text-center opacity-70">
            <BookOpen className="h-8 w-8 mx-auto mb-2" />
            {t("webEmptyChapterBody", "No text content in this chapter yet.")}
          </div>
        )}

        {/* Author's Voice Note inside chapter */}
        {!loadingPrivate &&
          hasReadAccess &&
          effectiveAuthorNoteAudioUrl &&
          effectiveAuthorNoteAudioUrl.startsWith("http") && (
            <div
              id="author-voice-note"
              style={{ backgroundColor: palette.card, borderColor: palette.border }}
              className="mt-8 rounded-[20px] border border-[var(--signal-coral)]/40 p-5 space-y-3 shadow-sm"
            >
              <div className="flex items-center gap-3">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-[12px] bg-[var(--signal-coral)]/15 text-[var(--signal-coral)]">
                  <Mic className="h-5 w-5" />
                </div>
                <div className="min-w-0">
                  <div className="text-sm font-bold flex items-center gap-2 flex-wrap">
                    <span>{t("webAuthorVoiceNoteTitle", "Author's Voice Note")}</span>
                    <span className="folio-mono text-[11px] font-semibold text-[var(--signal-coral)]">
                      · {getAuthorNameDisplay(authorName, t)}
                    </span>
                  </div>
                  <p className="text-xs" style={{ color: palette.muted }}>
                    {t("webAuthorVoiceNoteDesc", "Voice note recorded by the author for readers")}
                  </p>
                </div>
              </div>
              <audio
                controls
                preload="metadata"
                src={effectiveAuthorNoteAudioUrl}
                className="w-full h-10"
              />
            </div>
          )}

        {/* Chapter Poll Voting */}
        {!loadingPrivate &&
          hasReadAccess &&
          !(lockedNotice && blocks.length === 0) &&
          poll && (
          <div
            style={{ backgroundColor: palette.card, borderColor: palette.border }}
            className="rounded-[20px] border p-6 space-y-4 mt-8"
          >
            <div className="flex items-center gap-2">
              <BarChart3 className="h-4 w-4 text-[var(--signal-coral)]" />
              <span className="folio-badge folio-badge-coral uppercase">
                {t("webChapterPollBadge", "CHAPTER POLL")}
              </span>
            </div>
            <h3 className="folio-display text-lg font-bold">{poll.question}</h3>
            {(() => {
              const total = poll.options.reduce(
                (acc, _, idx) => acc + (poll.votes[String(idx)] || 0),
                0
              );
              const myChoice = user ? poll.userVotes[user.uid] : undefined;
              return (
                <div className="space-y-2.5">
                  {poll.options.map((opt, idx) => {
                    const count = poll.votes[String(idx)] || 0;
                    const pct = total > 0 ? Math.round((count / total) * 100) : 0;
                    const chosen = myChoice === idx;
                    return (
                      <button
                        key={idx}
                        type="button"
                        disabled={!user || votingPoll}
                        onClick={() => handleVotePoll(idx)}
                        className={`w-full text-left rounded-[12px] border p-3 text-sm cursor-pointer transition-colors ${
                          chosen
                            ? "border-[var(--signal-coral)] bg-[var(--signal-coral)]/12 font-bold"
                            : "border-current/15 hover:border-[var(--signal-coral)]/60"
                        }`}
                      >
                        <div className="flex items-center justify-between gap-2">
                          <span>{opt}</span>
                          <span className="folio-mono text-xs">{pct}% ({count})</span>
                        </div>
                      </button>
                    );
                  })}
                </div>
              );
            })()}
          </div>
        )}

        {/* Interactive Story Branching Choices & Ending Celebration */}
        {!loadingPrivate &&
          hasReadAccess &&
          !(lockedNotice && blocks.length === 0) &&
          (options.length > 0 || isEndNode || isInteractiveStory) && (
          <div
            style={{ backgroundColor: palette.card, borderColor: palette.border }}
            className="rounded-[22px] border p-6 space-y-5 mt-8 shadow-sm"
          >
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex flex-wrap items-center gap-2">
                <span className="folio-badge folio-badge-coral">
                  {t("badgeInteractive", "INTERACTIVE")}
                </span>
                {totalEndingsCount > 0 && (
                  <span className="folio-badge folio-badge-petrol !text-[11px]">
                    🏆{" "}
                    {t(
                      "interactiveV2EndingsDiscovered",
                      "{found}/{total} Endings Discovered",
                      {
                        found: discoveredEndingsCount,
                        total: totalEndingsCount,
                      }
                    )}
                  </span>
                )}
              </div>
              {!isEndNode && options.length > 0 && (
                <span className="folio-mono text-xs" style={{ color: palette.muted }}>
                  {t("kaderiniSec", "Choose Your Path")} · {options.length}
                </span>
              )}
            </div>

            {isEndNode ? (
              (() => {
                const em =
                  endingType === "good"
                    ? {
                        emoji: "✨",
                        label: t("interactiveV2EndingGood", "Good Ending"),
                        cls: "border-emerald-500/45 bg-emerald-500/10 text-emerald-600 dark:text-emerald-400",
                      }
                    : endingType === "bad"
                      ? {
                          emoji: "💀",
                          label: t("interactiveV2EndingBad", "Dark Ending"),
                          cls: "border-red-500/45 bg-red-500/10 text-red-600 dark:text-red-400",
                        }
                      : endingType === "secret"
                        ? {
                            emoji: "🔮",
                            label: t("interactiveV2EndingSecret", "Secret Ending"),
                            cls: "border-amber-500/45 bg-amber-500/10 text-amber-600 dark:text-amber-400",
                          }
                        : {
                            emoji: "🏁",
                            label: t("interactiveV2EndingNeutral", "Classic Ending"),
                            cls: "border-[var(--signal-coral)]/45 bg-[var(--signal-coral)]/10 text-coral",
                          };
                return (
                  <div className={`rounded-[18px] border p-6 text-center space-y-3 ${em.cls}`}>
                    <div className="text-3xl">{em.emoji}</div>
                    <div className="folio-mono text-xs font-bold uppercase tracking-widest">
                      {em.label}
                    </div>
                    <h3 className="folio-display text-xl font-bold text-ink-primary">
                      {t("storyEnd", "The End")}
                    </h3>
                    <p className="text-sm text-ink-secondary">
                      {t("storyEndChoices", "Your choices led you to this ending.")}
                    </p>
                    {rootChapterId && (
                      <div className="pt-2 flex flex-wrap items-center justify-center gap-2.5">
                        <Link
                          prefetch={false}
                          href={`/read/${storyId}/${rootChapterId}`}
                          className="folio-btn folio-btn-coral !text-xs"
                        >
                          <RotateCcw className="h-3.5 w-3.5" />
                          <span>
                            {t("playAgainDiff", "Play Again & Try Other Choices")}
                          </span>
                        </Link>
                      </div>
                    )}
                  </div>
                );
              })()
            ) : options.length > 0 ? (
              <div className="grid grid-cols-1 gap-3">
                {options.map((opt, idx) => {
                  const letter = ["A", "B", "C", "D"][idx] || String(idx + 1);
                  return opt.targetNodeId ? (
                    <Link
                      prefetch={false}
                      key={opt.id}
                      href={`/read/${storyId}/${opt.targetNodeId}`}
                      onClick={() => pushInteractivePath(opt.targetNodeId)}
                      className="flex items-center gap-3.5 rounded-[14px] border border-[var(--signal-coral)]/35 bg-[var(--signal-coral)]/5 px-4 py-3.5 text-sm sm:text-base font-semibold hover:bg-[var(--signal-coral)] hover:text-white transition-all group"
                    >
                      <span className="inline-flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-[var(--contrast-block)] text-[var(--contrast-ink)] group-hover:bg-white group-hover:text-[var(--signal-coral)] font-mono text-xs font-extrabold transition-colors">
                        {letter}
                      </span>
                      <span className="flex-1">{opt.text}</span>
                      <ArrowRight className="h-4 w-4 shrink-0 transition-transform group-hover:translate-x-1" />
                    </Link>
                  ) : (
                    <div
                      key={opt.id}
                      className="flex items-center gap-3 rounded-[14px] border border-current/15 px-4 py-3 text-sm opacity-60"
                    >
                      <span className="inline-flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-current/10 font-mono text-xs font-bold">
                        {letter}
                      </span>
                      <span>
                        {opt.text} ({t("unlinkedOptions", "Unlinked")})
                      </span>
                    </div>
                  );
                })}
              </div>
            ) : (
              <p className="text-sm font-medium text-center py-2" style={{ color: palette.muted }}>
                {t("yolunSonuBelirsiz", "No choices have been added to this scene yet.")}
              </p>
            )}

            {(prevChoiceId || (isInteractiveStory && rootChapterId && rootChapterId !== chapterId)) && (
              <div
                className="pt-3 border-t flex flex-wrap items-center justify-between gap-3"
                style={{ borderColor: palette.border }}
              >
                {prevChoiceId ? (
                  <Link
                    prefetch={false}
                    href={`/read/${storyId}/${prevChoiceId}`}
                    className="inline-flex items-center gap-1.5 text-xs font-bold text-coral hover:underline"
                  >
                    <Undo2 className="h-3.5 w-3.5" />
                    <span>{t("webGoBackChoice", "Go Back to Previous Choice")}</span>
                  </Link>
                ) : (
                  <span />
                )}
                {isInteractiveStory && rootChapterId && rootChapterId !== chapterId && (
                  <Link
                    prefetch={false}
                    href={`/read/${storyId}/${rootChapterId}`}
                    className="inline-flex items-center gap-1.5 text-xs font-semibold hover:text-coral"
                    style={{ color: palette.muted }}
                  >
                    <RotateCcw className="h-3.5 w-3.5" />
                    <span>{t("playAgainDiff", "Restart from Beginning")}</span>
                  </Link>
                )}
              </div>
            )}
          </div>
        )}

        {/* Chapter Footer Navigation & Like */}
        <div
          style={{ borderColor: palette.border }}
          className="border-t pt-8 flex flex-wrap items-center justify-between gap-4"
        >
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={handleToggleChapterLike}
              className={`folio-btn ${
                isLiked ? "folio-btn-coral" : "folio-btn-outline"
              }`}
            >
              <Heart className={`h-4 w-4 ${isLiked ? "fill-current" : ""}`} />
              <span>{t("likes", "Likes")}</span>
              <span className="folio-mono">({likesCount})</span>
            </button>
            {user && chapterIsPaywalled && (
              <button
                type="button"
                onClick={() => setGiftOpen(true)}
                className="folio-btn folio-btn-outline"
              >
                <Gift className="h-4 w-4 text-[var(--signal-coral)]" />
                <span>{t("webGiftBtn", "Gift")}</span>
              </button>
            )}
          </div>

          {!isInteractiveStory && (
            <div className="flex flex-wrap items-center gap-3">
              {prevChapter && (
                <Link
                  prefetch={false}
                  href={`/read/${storyId}/${prevChapter.id}`}
                  className="folio-btn folio-btn-outline"
                >
                  <ArrowLeft className="h-4 w-4" />
                  <span>{prevChapter.title}</span>
                </Link>
              )}
              {nextChapter ? (
                <Link
                  prefetch={false}
                  href={`/read/${storyId}/${nextChapter.id}`}
                  className="folio-btn folio-btn-coral"
                >
                  <span>{nextChapter.title}</span>
                  <ArrowRight className="h-4 w-4" />
                </Link>
              ) : (
                <Link prefetch={false} href={`/story/${storyId}`} className="folio-btn folio-btn-contrast">
                  <span>{t("chapters", "Chapters")}</span>
                </Link>
              )}
            </div>
          )}
        </div>

        <AdSenseSlot variant="inline" className="mt-6" />

        {/* Refined Compact Unified Comments Trigger */}
        <section
          style={{ backgroundColor: palette.card, borderColor: palette.border }}
          className="rounded-[18px] border px-5 py-4 mt-8 flex flex-wrap items-center justify-between gap-3"
        >
          <div className="space-y-0.5 min-w-0">
            <div className="flex items-center gap-2">
              <MessageSquare className="h-4 w-4 text-[var(--signal-coral)]" />
              <h2 className="text-sm font-bold">
                {t("commentV2Title", "Comments")}
                {commentsTotalCount > 0 ? ` (${commentsTotalCount})` : ""}
              </h2>
            </div>
            <p className="text-xs" style={{ color: palette.muted }}>
              {t(
                "commentV2SelectHint",
                "Select text in the chapter to quote, or share a thought..."
              )}
            </p>
          </div>
          <button
            type="button"
            onClick={() => openCommentsDrawer()}
            className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer shrink-0"
          >
            <MessageSquare className="h-3.5 w-3.5" />
            <span>{t("commentV2ActionQuoteComment", "Comment")}</span>
          </button>
        </section>

        {/* Gift Chapter Modal */}
        {giftOpen && (
          <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
            <div
              style={{ backgroundColor: palette.card, color: palette.text, borderColor: palette.border }}
              className="w-full max-w-md rounded-[22px] border p-6 space-y-4"
            >
              <div className="flex items-center justify-between">
                <h3 className="folio-display text-lg font-bold">
                  {t("webGiftChapterFriendTitle", "Gift Chapter to a Friend")}
                </h3>
                <button type="button" onClick={() => setGiftOpen(false)} className="cursor-pointer">
                  <X className="h-5 w-5" />
                </button>
              </div>
              <form onSubmit={handleSearchGiftUsers} className="flex gap-2">
                <input
                  type="search"
                  value={giftQuery}
                  onChange={(e) => setGiftQuery(e.target.value)}
                  placeholder={t("searchByUsername", "Search by username...")}
                  style={{ backgroundColor: palette.bg, borderColor: palette.border }}
                  className="h-10 flex-1 rounded-[12px] border px-3 text-sm"
                />
                <button type="submit" className="folio-btn folio-btn-coral !px-4 !text-xs">
                  {t("search", "Search")}
                </button>
              </form>
              {giftStatus && <p className="text-xs font-semibold text-[var(--signal-coral)]">{giftStatus}</p>}
              <div className="space-y-2 max-h-60 overflow-y-auto">
                {giftUsers.map((gu) => (
                  <div
                    key={gu.uid}
                    style={{ borderColor: palette.border }}
                    className="flex items-center justify-between rounded-[12px] border p-2.5 text-sm"
                  >
                    <div className="min-w-0">
                      <div className="font-bold truncate">{gu.name}</div>
                      {gu.username && <div className="text-xs opacity-70 truncate">{gu.username}</div>}
                    </div>
                    <button
                      type="button"
                      onClick={() => handleGiftToUser(gu.uid, gu.name)}
                      className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs shrink-0"
                    >
                      {t("webGiftCoinsBtn", "Gift ({coins} Coins)", { coins: chapterPrice })}
                    </button>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}
        {/* Floating Auto-Scroll Controller Pill */}
        {autoScrollOpen && (
          <div className="fixed bottom-6 left-1/2 -translate-x-1/2 z-[65] folio-bento bg-[var(--contrast-block)] text-[var(--contrast-ink)] border border-white/15 px-4 py-2.5 rounded-full shadow-2xl flex items-center gap-3">
            <button
              type="button"
              onClick={() => setAutoScrollPlaying((p) => !p)}
              className="h-8 w-8 rounded-full bg-[var(--signal-coral)] text-white flex items-center justify-center cursor-pointer"
            >
              {autoScrollPlaying ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
            </button>
            <input
              type="range"
              min={1}
              max={6}
              step={1}
              value={autoScrollSpeed}
              onChange={(e) => setAutoScrollSpeed(Number(e.target.value))}
              className="w-24 accent-[var(--signal-coral)]"
            />
            <span className="folio-mono text-xs font-bold">{autoScrollSpeed}x</span>
            <button
              type="button"
              onClick={() => {
                setAutoScrollPlaying(false);
                setAutoScrollOpen(false);
              }}
              className="opacity-75 hover:opacity-100 cursor-pointer"
            >
              <X className="h-4 w-4" />
            </button>
          </div>
        )}

        <FocusPomodoroModal
          open={focusOpen}
          remainingSec={focusRemainingSec}
          isRunning={focusRunning}
          isPaused={focusPaused}
          onStart={(mins) => {
            setFocusRemainingSec(mins * 60);
            setFocusPaused(false);
            setFocusRunning(true);
            setFocusFinishedToast(false);
          }}
          onPauseResume={() => setFocusPaused((p) => !p)}
          onStop={() => {
            setFocusRunning(false);
            setFocusPaused(false);
            setFocusRemainingSec(0);
          }}
          onClose={() => setFocusOpen(false)}
        />

        <StoryRecapModal
          open={recapOpen}
          storyTitle={getStoryTitleDisplay(storyTitle, t)}
          storySummary={storySummary}
          chapterIndex={chapterIndex}
          totalChapters={chaptersList.length}
          onClose={() => setRecapOpen(false)}
        />

        {/* Floating Text Selection Toolbar on Web */}
        {selectionBar && (
          <div
            style={{
              position: "fixed",
              top: `${selectionBar.top}px`,
              left: `${selectionBar.left}px`,
              transform: "translateX(-50%)",
            }}
            className="z-40 flex items-center gap-1 rounded-full border border-white/15 bg-[#141722] px-1.5 py-1 text-[#FAF7F2] shadow-xl"
          >
            <button
              type="button"
              onMouseDown={(e) => e.preventDefault()}
              onClick={() => {
                const { text, paragraphIndex } = selectionBar;
                window.getSelection()?.removeAllRanges();
                openCommentsDrawer({
                  quote: text,
                  paragraphIndex,
                });
              }}
              className="inline-flex items-center gap-1.5 rounded-full bg-[var(--signal-coral)] px-3 py-1 text-xs font-bold text-white hover:opacity-95 cursor-pointer"
            >
              <MessageSquare className="h-3.5 w-3.5" />
              <span>{t("commentV2ActionQuoteComment", "Comment")}</span>
            </button>
            <button
              type="button"
              onMouseDown={(e) => e.preventDefault()}
              onClick={() => {
                navigator.clipboard?.writeText(selectionBar.text).catch(() => {});
                window.getSelection()?.removeAllRanges();
                setSelectionBar(null);
              }}
              title={t("copy", "Copy")}
              className="rounded-full p-1.5 text-white/80 hover:bg-white/10 hover:text-white cursor-pointer"
            >
              <Copy className="h-3.5 w-3.5" />
            </button>
            <button
              type="button"
              onMouseDown={(e) => e.preventDefault()}
              onClick={() => setSelectionBar(null)}
              className="rounded-full p-1.5 text-white/60 hover:bg-white/10 hover:text-white cursor-pointer"
            >
              <X className="h-3.5 w-3.5" />
            </button>
          </div>
        )}

        <WebChapterCommentsDrawer
          open={commentsDrawerOpen}
          storyId={storyId}
          chapterId={chapterId}
          chapterTitle={getChapterTitleDisplay(chapterTitle, chapterIndex, t)}
          authorId={authorId}
          isOwnerOrStaff={isOwnerOrStaff}
          initialComments={resolvedInitialComments}
          initialQuote={drawerQuote}
          initialParagraphIndex={drawerQuoteParaIdx}
          filterParagraphIndex={drawerFilterParaIdx}
          onClearInitialQuote={() => {
            setDrawerQuote(null);
            setDrawerQuoteParaIdx(null);
          }}
          onClearParagraphFilter={() => setDrawerFilterParaIdx(null)}
          onClose={() => setCommentsDrawerOpen(false)}
          onJumpToParagraph={handleJumpToParagraph}
          onCountsChanged={handleDrawerCountsChanged}
        />
      </article>
    </div>
  );
}
