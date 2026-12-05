"use client";

import React, { useEffect, useState, useSyncExternalStore } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { httpsCallable } from "firebase/functions";
import {
  addDoc,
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
  Gift,
  Headphones,
  Heart,
  Lock,
  MessageSquare,
  Send,
  SlidersHorizontal,
  SmilePlus,
  Sparkles,
  Trash2,
  X,
} from "lucide-react";
import { AdSenseSlot } from "./AdSenseSlot";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { ContentBlock, formatRelativeTr, parseChapterBlocks } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";
import { Chapter, ChapterOption, StoryComment } from "@/lib/types";

type ReaderSurface = "limestone" | "sepia" | "obsidian";
type ReaderFont = "sans" | "serif";

const PREFS_EVENT = "codex-reader-prefs-change";

function subscribePrefs(cb: () => void): () => void {
  if (typeof window === "undefined") return () => {};
  window.addEventListener(PREFS_EVENT, cb);
  return () => window.removeEventListener(PREFS_EVENT, cb);
}

function getSurfaceSnapshot(): ReaderSurface {
  if (typeof window === "undefined") return "limestone";
  try {
    const s = localStorage.getItem("codex_reader_surface");
    if (s === "limestone" || s === "sepia" || s === "obsidian") return s;
  } catch {}
  return "limestone";
}

function getFontSnapshot(): ReaderFont {
  if (typeof window === "undefined") return "serif";
  try {
    const f = localStorage.getItem("codex_reader_font");
    if (f === "sans" || f === "serif") return f;
  } catch {}
  return "serif";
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
  authorId: string;
  authorName: string;
  coAuthorIds?: string[];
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
  isEndNode?: boolean;
  options?: ChapterOption[];
  chaptersList: Array<
    Pick<Chapter, "id" | "title" | "index"> & { isPaidLocked?: boolean }
  >;
  prevChapter: Pick<Chapter, "id" | "title"> | null;
  nextChapter: Pick<Chapter, "id" | "title"> | null;
  initialLikes: number;
  initialComments: StoryComment[];
}

export function ChapterReaderClient({
  storyId,
  storyTitle,
  authorId,
  authorName,
  coAuthorIds = [],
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
  isEndNode = false,
  options = [],
  chaptersList,
  prevChapter,
  nextChapter,
  initialLikes,
  initialComments,
}: ChapterReaderClientProps) {
  const router = useRouter();
  const { user, profile, loading: authLoading } = useAuth();
  const { t } = useI18n();

  const unlockKey = `${storyId}_${chapterId}`;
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

  const chapterIsPaywalled =
    requiresPaywall ||
    (isOriginal &&
      (isPaidLocked || hasPrivateContent || chapterIndex >= freeChapters));

  const hasReadAccess =
    Boolean(user) &&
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
    () => "limestone"
  );
  const fontStyle = useSyncExternalStore<ReaderFont>(
    subscribePrefs,
    getFontSnapshot,
    () => "serif"
  );
  const fontSize = useSyncExternalStore<number>(
    subscribePrefs,
    getSizeSnapshot,
    () => 19
  );

  const [showSettings, setShowSettings] = useState(false);
  const [scrollProgress, setScrollProgress] = useState(0);

  const [isLiked, setIsLiked] = useState(false);
  const [likesCount, setLikesCount] = useState(initialLikes);
  const [comments, setComments] = useState<StoryComment[]>(initialComments);
  const [commentDraft, setCommentDraft] = useState("");
  const [sendingComment, setSendingComment] = useState(false);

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
  const [inlineComments, setInlineComments] = useState<
    Record<
      number,
      Array<{ id: string; userId: string; userName: string; userPic: string; text: string }>
    >
  >({});
  const [activeParaIdx, setActiveParaIdx] = useState<number | null>(null);
  const [inlineDraft, setInlineDraft] = useState("");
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

  // Save reading progress & resolve private chapter content if unlocked
  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    // 1. Update user's library reading bookmark only if user can actually read it
    if (hasReadAccess) {
      setDoc(
        doc(db, "users", user.uid, "library", storyId),
        {
          storyId,
          lastChapterId: chapterId,
          lastChapterIndex: chapterIndex,
          lastChapterTitle: chapterTitle,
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

    // 2b. Load narrations, active poll, paragraph reactions & inline comments
    if (hasReadAccess) {
      Promise.all([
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
            limit(120)
          )
        ).catch(() => null),
        getDocs(
          query(
            collection(db, "stories", storyId, "chapters", chapterId, "inline_comments"),
            orderBy("createdAt", "desc"),
            limit(80)
          )
        ).catch(() => null),
      ]).then(([narSnap, pollSnap, reactSnap, inlineSnap]) => {
        if (cancelled) return;
        if (narSnap) {
          setNarrations(
            narSnap.docs
              .map((d) => ({
                id: d.id,
                narratorName: String(d.data().narratorName || "Seslendirmen"),
                audioUrl: String(d.data().audioUrl || ""),
              }))
              .filter((n) => n.audioUrl.startsWith("http"))
          );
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
        if (inlineSnap) {
          const iMap: Record<
            number,
            Array<{ id: string; userId: string; userName: string; userPic: string; text: string }>
          > = {};
          for (const d of inlineSnap.docs) {
            const idata = d.data();
            const pIdx = Number(idata.paragraphIndex ?? -1);
            if (pIdx < 0) continue;
            if (!iMap[pIdx]) iMap[pIdx] = [];
            iMap[pIdx].push({
              id: d.id,
              userId: String(idata.userId || ""),
              userName: String(idata.userName || "Okur"),
              userPic: String(idata.userPic || ""),
              text: String(idata.text || ""),
            });
          }
          setInlineComments(iMap);
        }
      });
    }

    // 3. Load private paywalled chapter content ONLY if access is verified
    if (needsPrivateFetch && blocks.length === 0) {
      const getChapterContent = httpsCallable<
        { storyId: string; chapterId: string },
        { content?: string }
      >(functions, "getChapterContent");
      getChapterContent({ storyId, chapterId })
        .then((res) => {
          if (cancelled) return;
          const parsed = parseChapterBlocks(res.data?.content || "");
          if (parsed.length > 0) {
            setBlocks(parsed);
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

  const fetchUnlockedChapterBody = async () => {
    const getChapterContent = httpsCallable<
      { storyId: string; chapterId: string },
      { content?: string }
    >(functions, "getChapterContent");
    const contentRes = await getChapterContent({ storyId, chapterId });
    const parsed = parseChapterBlocks(contentRes.data?.content || "");
    setBlocks(parsed);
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
      setUnlockError(res.data?.message || "Bölüm kilidi açılamadı.");
    } catch {
      setUnlockError("İşlem sırasında hata oluştu. Lütfen tekrar dene.");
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
      setUnlockError("Tüm kitabı açma işlemi tamamlanamadı.");
    } catch {
      setUnlockError("Satın alma sırasında hata oluştu.");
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

  const handleSendComment = async (e: React.FormEvent) => {
    e.preventDefault();
    const text = commentDraft.trim();
    if (!text || !user || sendingComment) return;
    setSendingComment(true);
    try {
      const userName =
        profile?.name ||
        user.displayName ||
        user.email?.split("@")[0] ||
        "Okur";
      const userPic = profile?.profilePic || user.photoURL || "";
      const ref = await addDoc(
        collection(db, "stories", storyId, "chapters", chapterId, "comments"),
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
    } finally {
      setSendingComment(false);
    }
  };

  const handleDeleteComment = async (cid: string) => {
    if (!user || !confirm("Bu yorumu kalıcı olarak silmek istiyor musun?")) return;
    await deleteDoc(
      doc(db, "stories", storyId, "chapters", chapterId, "comments", cid)
    ).catch(() => {});
    setComments((prev) => prev.filter((x) => x.id !== cid));
  };

  const handleVotePoll = async (optionIdx: number) => {
    if (!user || votingPoll || !poll) return;
    setVotingPoll(true);
    try {
      const voteFn = httpsCallable<
        { storyId: string; chapterId: string; optionIndex: number },
        { success?: boolean }
      >(functions, "castStoryPollVote");
      await voteFn({ storyId, chapterId, optionIndex: optionIdx });
      setPoll((prev) => {
        if (!prev) return prev;
        const oldVote = prev.userVotes[user.uid];
        const nextVotes = { ...prev.votes };
        if (typeof oldVote === "number") {
          nextVotes[String(oldVote)] = Math.max(0, (nextVotes[String(oldVote)] || 1) - 1);
        }
        nextVotes[String(optionIdx)] = (nextVotes[String(optionIdx)] || 0) + 1;
        return {
          ...prev,
          votes: nextVotes,
          userVotes: { ...prev.userVotes, [user.uid]: optionIdx },
        };
      });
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

  const handleAddInlineComment = async (pIdx: number) => {
    if (!user || !inlineDraft.trim()) return;
    const text = inlineDraft.trim();
    const userName = profile?.name || user.displayName || "Okur";
    const userPic = profile?.profilePic || user.photoURL || "";
    const ref = await addDoc(
      collection(db, "stories", storyId, "chapters", chapterId, "inline_comments"),
      {
        userId: user.uid,
        userName,
        userPic,
        paragraphIndex: pIdx,
        text,
        createdAt: serverTimestamp(),
      }
    );
    setInlineComments((p) => ({
      ...p,
      [pIdx]: [
        { id: ref.id, userId: user.uid, userName, userPic, text },
        ...(p[pIdx] || []),
      ],
    }));
    setInlineDraft("");
  };

  const handleDeleteInlineComment = async (pIdx: number, icId: string) => {
    if (!user || !confirm("Bu satır içi yorumu silmek istiyor musun?")) return;
    await deleteDoc(
      doc(db, "stories", storyId, "chapters", chapterId, "inline_comments", icId)
    ).catch(() => {});
    setInlineComments((p) => ({
      ...p,
      [pIdx]: (p[pIdx] || []).filter((c) => c.id !== icId),
    }));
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
          name: String(d.data().name || "Okur"),
          username: String(d.data().username || ""),
        }))
    );
  };

  const handleGiftToUser = async (receiverId: string, receiverName: string) => {
    if (!user) return;
    setGiftStatus("Gönderiliyor...");
    try {
      const fn = httpsCallable<
        { storyId: string; chapterId: string; receiverId: string },
        { success: boolean; error?: string }
      >(functions, "giftChapter");
      const res = await fn({ storyId, chapterId, receiverId });
      if (!res.data.success) {
        setGiftStatus(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? "Yetersiz Codex Coin bakiyesi."
            : "Hediye gönderilemedi."
        );
        return;
      }
      setGiftStatus(`${receiverName} kullanıcısına bu bölüm hediye edildi!`);
    } catch {
      setGiftStatus("Hediye gönderilirken hata oluştu.");
    }
  };

  const surfaceStyles: Record<
    ReaderSurface,
    { bg: string; card: string; text: string; muted: string; border: string }
  > = {
    limestone: {
      bg: "#F2F2EE",
      card: "#FFFFFF",
      text: "#181816",
      muted: "#6B6B65",
      border: "#D4D4CB",
    },
    sepia: {
      bg: "#F4ECD8",
      card: "#EFE4CC",
      text: "#322719",
      muted: "#705D43",
      border: "#D6C5A4",
    },
    obsidian: {
      bg: "#0A0B0D",
      card: "#141619",
      text: "#ECECE6",
      muted: "#8C9199",
      border: "#2B2F37",
    },
  };

  const palette = surfaceStyles[surface];

  return (
    <div
      style={{ backgroundColor: palette.bg, color: palette.text }}
      className="min-h-screen transition-colors duration-200 pb-20"
    >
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
              href={`/story/${storyId}`}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs shrink-0"
            >
              <ArrowLeft className="h-3.5 w-3.5" />
              <span>Hikayeye Dön</span>
            </Link>
            <div className="min-w-0">
              <div className="truncate text-sm font-bold">{storyTitle}</div>
              <div style={{ color: palette.muted }} className="text-xs truncate">
                {authorId ? (
                  <Link href={`/user/${authorId}`} className="hover:underline">
                    {authorName}
                  </Link>
                ) : (
                  authorName
                )}
              </div>
            </div>
          </div>

          <div className="flex items-center gap-2">
            {/* Native Chapter Selector */}
            {chaptersList.length > 0 && (
              <select
                aria-label="Bölüm seç"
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
                      {String(idx + 1).padStart(2, "0")}. {ch.title}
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
              <span className="hidden sm:inline">Görünüm</span>
            </button>
          </div>
        </div>

        {/* Reader Appearance Controls */}
        {showSettings && (
          <div
            style={{ borderColor: palette.border }}
            className="mx-auto mt-3 max-w-[920px] border-t pt-3 flex flex-wrap items-center justify-between gap-4"
          >
            <div className="flex items-center gap-2">
              <span className="folio-mono text-[11px]" style={{ color: palette.muted }}>
                ZEMİN:
              </span>
              {(["limestone", "sepia", "obsidian"] as ReaderSurface[]).map((s) => (
                <button
                  key={s}
                  type="button"
                  onClick={() => updateSurface(s)}
                  className={`rounded-[8px] px-2.5 py-1 text-xs font-semibold border cursor-pointer ${
                    surface === s
                      ? "border-[var(--signal-coral)] text-[var(--signal-coral)]"
                      : "border-current/20 opacity-75"
                  }`}
                >
                  {s === "limestone" ? "Limestone" : s === "sepia" ? "Sepia" : "Obsidian"}
                </button>
              ))}
            </div>

            <div className="flex items-center gap-2">
              <span className="folio-mono text-[11px]" style={{ color: palette.muted }}>
                FONT:
              </span>
              <button
                type="button"
                onClick={() => updateFont("serif")}
                className={`rounded-[8px] px-2.5 py-1 text-xs font-semibold border cursor-pointer ${
                  fontStyle === "serif"
                    ? "border-[var(--signal-coral)] text-[var(--signal-coral)]"
                    : "border-current/20 opacity-75"
                }`}
              >
                Literata (Kitap)
              </button>
              <button
                type="button"
                onClick={() => updateFont("sans")}
                className={`rounded-[8px] px-2.5 py-1 text-xs font-semibold border cursor-pointer ${
                  fontStyle === "sans"
                    ? "border-[var(--signal-coral)] text-[var(--signal-coral)]"
                    : "border-current/20 opacity-75"
                }`}
              >
                Outfit (Modern)
              </button>
            </div>

            <div className="flex items-center gap-2">
              <span className="folio-mono text-[11px]" style={{ color: palette.muted }}>
                BOYUT ({fontSize}px):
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
        )}
      </div>

      {/* Main Literary Column */}
      <article className="mx-auto max-w-[760px] px-5 sm:px-8 pt-10 space-y-8">
        <header className="space-y-3 border-b pb-6" style={{ borderColor: palette.border }}>
          <div className="flex items-center gap-2">
            <span className="folio-badge folio-badge-coral">
              BÖLÜM {String(chapterIndex + 1).padStart(2, "0")}
            </span>
            <span className="folio-mono text-xs" style={{ color: palette.muted }}>
              %{scrollProgress} OKUNDU
            </span>
          </div>
          <h1 className="folio-display text-2xl sm:text-4xl font-bold leading-tight">
            {chapterTitle}
          </h1>
          {hasReadAccess && narrations.length > 0 && (
            <div
              style={{ backgroundColor: palette.card, borderColor: palette.border }}
              className="mt-4 rounded-[16px] border p-3.5 space-y-2"
            >
              <div className="flex items-center gap-2 text-xs font-bold">
                <Headphones className="h-4 w-4 text-[var(--signal-coral)]" />
                <span>Sesli Anlatım · {narrations[0].narratorName}</span>
              </div>
              <audio controls src={narrations[0].audioUrl} className="w-full h-9" />
            </div>
          )}
        </header>

        {loadingPrivate ? (
          <div className="py-12 text-center text-sm opacity-75">
            Oturum ve bölüm içeriği doğrulanıyor...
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
                {t("mustLogin", "GİRİŞ GEREKLİ")}
              </span>
              <h2 className="folio-display text-2xl font-bold">
                {t("loginNeededTitle", "Hikayeyi Okumak İçin Giriş Yap")}
              </h2>
              <p style={{ color: palette.muted }} className="text-sm max-w-md mx-auto">
                {t(
                  "loginNeededSubtitle",
                  "Codex'teki hikaye ve bölümleri okumak, yorum yapmak ve ilerlemeni kaydetmek için hesabına giriş yapmalısın."
                )}
              </p>
            </div>
            <div className="flex flex-wrap justify-center gap-3 pt-2">
              <Link
                href={`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                className="folio-btn folio-btn-coral"
              >
                {t("login", "Giriş Yap")}
              </Link>
              <Link
                href={`/register?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                className="folio-btn folio-btn-outline"
              >
                {t("signup", "Kayıt Ol")}
              </Link>
              <Link href={`/story/${storyId}`} className="folio-btn folio-btn-outline">
                {t("chapter", "Bölüm Listesi")}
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
                CODEX ORIGINALS · {chapterPrice} COİN
              </span>
              <h2 className="folio-display text-2xl font-bold">
                {t("chapterLockedTitle", "Ücretli Codex Originals Bölümü")}
              </h2>
              <p style={{ color: palette.muted }} className="text-sm max-w-md mx-auto">
                {t(
                  "chapterLockedDesc",
                  "Bu bölüm yalnızca kilidi açan veya hikayeyi satın alan okuyuculara açıktır."
                )}
              </p>
            </div>

            {user && (
              <div className="mx-auto inline-flex items-center gap-2 rounded-full border border-current/15 px-4 py-1.5 text-xs font-semibold">
                <Coins className="h-3.5 w-3.5 text-[var(--signal-coral)]" />
                <span>
                  Mevcut Bakiyen: {Number(profile?.codexCoins || 0).toLocaleString("tr-TR")} Coin
                </span>
              </div>
            )}

            {insufficientFundsCost !== null && (
              <div className="mx-auto max-w-md rounded-[16px] border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/10 p-4 text-sm space-y-2.5">
                <p className="font-semibold">
                  Yetersiz Coin Bakiyesi ({insufficientFundsCost} Coin gerekli).
                </p>
                <p style={{ color: palette.muted }} className="text-xs">
                  Mevcut Codex Coin bakiyen bu bölümü açmak için yeterli değil.
                </p>
                <Link
                  href="/wallet"
                  className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                >
                  <Coins className="h-3.5 w-3.5" />
                  <span>Cüzdanıma Git</span>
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
                  href={`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                  className="folio-btn folio-btn-coral"
                >
                  {t("login", "Kilidi Açmak İçin Giriş Yap")}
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
                        ? "Açılıyor..."
                        : `Bölümü Aç (${chapterPrice} Coin)`}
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
                      Tüm Bölümleri Aç (%{buyAllDiscount} İndirim)
                    </span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setGiftOpen(true)}
                    className="folio-btn folio-btn-outline cursor-pointer"
                  >
                    <Gift className="h-4 w-4 text-[var(--signal-coral)]" />
                    <span>Arkadaşına Hediye Et</span>
                  </button>
                </>
              )}
              <Link href={`/story/${storyId}`} className="folio-btn folio-btn-outline">
                {t("chapter", "Bölüm Listesi")}
              </Link>
            </div>
          </div>
        ) : blocks.length > 0 ? (
          <div
            style={{
              fontSize: `${fontSize}px`,
              fontFamily:
                fontStyle === "serif"
                  ? "var(--font-literata), Georgia, serif"
                  : "var(--font-outfit), sans-serif",
            }}
            className="space-y-5 leading-[1.82]"
          >
            {blocks.map((block, i) => {
              if (block.type === "heading") {
                return (
                  <h2
                    key={i}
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
                    style={{ borderColor: "var(--signal-coral)", color: palette.muted }}
                    className="border-l-4 pl-4 italic my-4"
                  >
                    {block.text}
                  </blockquote>
                );
              }
              const pReacts = reactionsMap[i] || {};
              const reactEntries = Object.entries(pReacts).filter(([, cnt]) => cnt > 0);
              const pInline = inlineComments[i] || [];
              const isExpanded = activeParaIdx === i;
              return (
                <div key={i} className="group space-y-2">
                  <div className="flex items-start gap-2">
                    <p className="flex-1">{block.text}</p>
                    <button
                      type="button"
                      onClick={() => setActiveParaIdx(isExpanded ? null : i)}
                      title="Tepki veya satır içi yorum ekle"
                      className={`mt-1 shrink-0 rounded-full border px-2 py-0.5 text-[11px] flex items-center gap-1 cursor-pointer transition-opacity ${
                        isExpanded || reactEntries.length > 0 || pInline.length > 0
                          ? "opacity-100 border-current/25"
                          : "opacity-0 group-hover:opacity-80 border-current/15"
                      }`}
                    >
                      <SmilePlus className="h-3 w-3 text-[var(--signal-coral)]" />
                      {(reactEntries.length > 0 || pInline.length > 0) && (
                        <span className="folio-mono text-[10px]">
                          {reactEntries.reduce((s, [, c]) => s + c, 0) + pInline.length}
                        </span>
                      )}
                    </button>
                  </div>

                  {isExpanded && (
                    <div
                      style={{ backgroundColor: palette.card, borderColor: palette.border }}
                      className="rounded-[14px] border p-3.5 text-sm space-y-3"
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

                      {pInline.length > 0 && (
                        <div className="space-y-2 border-t pt-2" style={{ borderColor: palette.border }}>
                          {pInline.map((ic) => (
                            <div key={ic.id} className="flex items-start justify-between gap-2 text-xs">
                              <div>
                                <span className="font-bold mr-1.5">{ic.userName}:</span>
                                <span style={{ color: palette.muted }}>{ic.text}</span>
                              </div>
                              {user && (ic.userId === user.uid || isOwnerOrStaff) && (
                                <button
                                  type="button"
                                  onClick={() => handleDeleteInlineComment(i, ic.id)}
                                  className="hover:text-[var(--status-danger)] cursor-pointer shrink-0"
                                >
                                  <Trash2 className="h-3 w-3" />
                                </button>
                              )}
                            </div>
                          ))}
                        </div>
                      )}

                      {user && (
                        <div className="flex gap-2">
                          <input
                            type="text"
                            value={inlineDraft}
                            onChange={(e) => setInlineDraft(e.target.value)}
                            placeholder="Bu paragrafa satır içi yorum yaz..."
                            style={{ backgroundColor: palette.bg, borderColor: palette.border }}
                            className="h-9 flex-1 rounded-[10px] border px-3 text-xs"
                          />
                          <button
                            type="button"
                            onClick={() => handleAddInlineComment(i)}
                            className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                          >
                            Ekle
                          </button>
                        </div>
                      )}
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        ) : (
          <div className="py-10 text-center opacity-70">
            <BookOpen className="h-8 w-8 mx-auto mb-2" />
            Bu bölümde henüz metin içeriği yok.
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
              <span className="folio-badge folio-badge-coral">BÖLÜM ANKETİ</span>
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

        {/* Interactive Story Branching Choices */}
        {!loadingPrivate &&
          hasReadAccess &&
          !(lockedNotice && blocks.length === 0) &&
          (options.length > 0 || isEndNode) && (
          <div
            style={{ backgroundColor: palette.card, borderColor: palette.border }}
            className="rounded-[20px] border p-6 space-y-4 mt-8"
          >
            <div className="flex items-center justify-between">
              <span className="folio-badge folio-badge-coral">
                {t("badgeInteractive", "İNTERAKTİF SEÇİM")}
              </span>
              {options.length > 0 && (
                <span className="folio-mono text-xs" style={{ color: palette.muted }}>
                  {options.length} {t("options", "Seçenek")}
                </span>
              )}
            </div>

            {options.length > 0 ? (
              <div className="grid grid-cols-1 gap-3">
                {options.map((opt) =>
                  opt.targetNodeId ? (
                    <Link
                      key={opt.id}
                      href={`/read/${storyId}/${opt.targetNodeId}`}
                      className="flex items-center justify-between gap-3 rounded-[14px] border border-[var(--signal-coral)]/35 bg-[var(--signal-coral)]/5 px-4 py-3.5 text-sm sm:text-base font-semibold hover:bg-[var(--signal-coral)] hover:text-white transition-colors group"
                    >
                      <span>{opt.text}</span>
                      <ArrowRight className="h-4 w-4 shrink-0 transition-transform group-hover:translate-x-1" />
                    </Link>
                  ) : (
                    <div
                      key={opt.id}
                      className="rounded-[14px] border border-current/15 px-4 py-3 text-sm opacity-60"
                    >
                      {opt.text} ({t("unlinkedOptions", "Bağlanmamış")})
                    </div>
                  )
                )}
              </div>
            ) : (
              <p className="text-sm font-medium" style={{ color: palette.muted }}>
                {t("storyEndChoices", "Yaptığın seçimler seni bu sona ulaştırdı.")}
              </p>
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
              <span>{t("likes", "Beğen")}</span>
              <span className="folio-mono">({likesCount})</span>
            </button>
            {user && chapterIsPaywalled && (
              <button
                type="button"
                onClick={() => setGiftOpen(true)}
                className="folio-btn folio-btn-outline"
              >
                <Gift className="h-4 w-4 text-[var(--signal-coral)]" />
                <span>Hediye Et</span>
              </button>
            )}
          </div>

          <div className="flex flex-wrap items-center gap-3">
            {prevChapter && (
              <Link
                href={`/read/${storyId}/${prevChapter.id}`}
                className="folio-btn folio-btn-outline"
              >
                <ArrowLeft className="h-4 w-4" />
                <span>{prevChapter.title}</span>
              </Link>
            )}
            {nextChapter ? (
              <Link
                href={`/read/${storyId}/${nextChapter.id}`}
                className="folio-btn folio-btn-coral"
              >
                <span>{nextChapter.title}</span>
                <ArrowRight className="h-4 w-4" />
              </Link>
            ) : (
              <Link href={`/story/${storyId}`} className="folio-btn folio-btn-contrast">
                <span>{t("chapters", "Bölümler")}</span>
              </Link>
            )}
          </div>
        </div>

        <AdSenseSlot variant="inline" className="mt-6" />

        {/* Chapter Comments */}
        <section
          style={{ backgroundColor: palette.card, borderColor: palette.border }}
          className="rounded-[22px] border p-6 space-y-5 mt-8"
        >
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-2">
              <MessageSquare className="h-4 w-4 text-[var(--signal-coral)]" />
              <h2 className="folio-display text-lg font-bold">
                {t("chapterComments", "Bölüm Yorumları")} ({comments.length})
              </h2>
            </div>
          </div>

          {user ? (
            <form onSubmit={handleSendComment} className="space-y-2.5">
              <textarea
                value={commentDraft}
                onChange={(e) => setCommentDraft(e.target.value)}
                rows={3}
                placeholder={t("discussionPlaceholder", "Düşüncelerini paylaş...")}
                style={{
                  backgroundColor: palette.bg,
                  borderColor: palette.border,
                  color: palette.text,
                }}
                className="w-full rounded-[14px] border p-3 text-sm focus:border-[var(--signal-coral)] focus:outline-none"
              />
              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={!commentDraft.trim() || sendingComment}
                  className="folio-btn folio-btn-coral disabled:opacity-50"
                >
                  <Send className="h-4 w-4" />
                  <span>{t("send", "Gönder")}</span>
                </button>
              </div>
            </form>
          ) : (
            <div className="flex items-center justify-between gap-3 rounded-[14px] border border-current/15 p-4">
              <span className="text-sm" style={{ color: palette.muted }}>
                {t("loginNeededSubtitle", "Bu işlemi yapabilmek için giriş yapmanız gerekiyor.")}
              </span>
              <Link
                href={`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                className="folio-btn folio-btn-coral !py-2 !px-4"
              >
                {t("login", "Giriş Yap")}
              </Link>
            </div>
          )}

          <div className="divide-y" style={{ borderColor: palette.border }}>
            {comments.map((c) => (
              <div key={c.id} className="py-3 flex gap-3">
                <div className="h-8 w-8 rounded-full border border-current/20 overflow-hidden shrink-0 flex items-center justify-center text-xs font-bold">
                  <SafeImg
                    src={c.userPic}
                    alt={c.userName}
                    className="h-full w-full object-cover"
                    fallback={c.userName.slice(0, 1).toUpperCase()}
                  />
                </div>
                <div className="flex-1 min-w-0">
                  <div className="flex items-center justify-between gap-2">
                    <span className="text-sm font-semibold">{c.userName}</span>
                    <div className="flex items-center gap-2 shrink-0">
                      <span className="folio-mono text-[11px]" style={{ color: palette.muted }}>
                        {formatRelativeTr(c.createdAt)}
                      </span>
                      {user && (c.userId === user.uid || isOwnerOrStaff) && (
                        <button
                          type="button"
                          onClick={() => handleDeleteComment(c.id)}
                          title="Yorumu Sil"
                          className="hover:text-[var(--status-danger)] cursor-pointer"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      )}
                    </div>
                  </div>
                  <p className="text-sm mt-1 whitespace-pre-wrap" style={{ color: palette.muted }}>
                    {c.text}
                  </p>
                </div>
              </div>
            ))}
          </div>
        </section>

        {/* Gift Chapter Modal */}
        {giftOpen && (
          <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
            <div
              style={{ backgroundColor: palette.card, color: palette.text, borderColor: palette.border }}
              className="w-full max-w-md rounded-[22px] border p-6 space-y-4"
            >
              <div className="flex items-center justify-between">
                <h3 className="folio-display text-lg font-bold">Arkadaşına Bölüm Hediye Et</h3>
                <button type="button" onClick={() => setGiftOpen(false)} className="cursor-pointer">
                  <X className="h-5 w-5" />
                </button>
              </div>
              <form onSubmit={handleSearchGiftUsers} className="flex gap-2">
                <input
                  type="search"
                  value={giftQuery}
                  onChange={(e) => setGiftQuery(e.target.value)}
                  placeholder="Kullanıcı adı ile ara..."
                  style={{ backgroundColor: palette.bg, borderColor: palette.border }}
                  className="h-10 flex-1 rounded-[12px] border px-3 text-sm"
                />
                <button type="submit" className="folio-btn folio-btn-coral !px-4 !text-xs">
                  Ara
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
                      Hediye Et ({chapterPrice} Coin)
                    </button>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}
      </article>
    </div>
  );
}
