"use client";

import React, { useCallback, useEffect, useRef, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  doc,
  DocumentSnapshot,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  startAfter,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  Check,
  CornerDownRight,
  Edit3,
  Flag,
  Heart,
  MessageSquare,
  MoreHorizontal,
  Quote,
  Send,
  Trash2,
  X,
} from "lucide-react";
import { db } from "@/lib/firebase-client";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { formatRelativeTr } from "@/lib/content-parser";

export interface UnifiedChapterComment {
  id: string;
  userId: string;
  userName: string;
  userPic: string;
  text: string;
  quote: string;
  paragraphIndex: number | null;
  createdAt: string;
  createdAtMs: number;
  isEdited: boolean;
  isLegacyInline: boolean;
  likes: string[];
  likesCount: number;
  repliesCount: number;
  replyToName?: string;
}

interface CachedFeed {
  items: UnifiedChapterComment[];
  lastDoc: DocumentSnapshot | null;
  hasMore: boolean;
  fetchedAt: number;
}

interface CachedReplies {
  items: UnifiedChapterComment[];
  lastDoc: DocumentSnapshot | null;
  hasMore: boolean;
}

const CACHE_TTL_MS = 120_000;
const PAGE_SIZE = 25;
const LEGACY_LIMIT = 25;
const REPLIES_PAGE_SIZE = 15;
const MAX_COMMENT_CHARS = 1000;
const MAX_QUOTE_CHARS = 240;

const feedCache = new Map<string, CachedFeed>();
const repliesCache = new Map<string, CachedReplies>();
const reportedIds = new Set<string>();
let lastPostedAtMs = 0;

export function computeParagraphCommentCounts(
  items: UnifiedChapterComment[]
): Record<number, number> {
  const counts: Record<number, number> = {};
  for (const c of items) {
    if (c.paragraphIndex !== null && c.paragraphIndex >= 0) {
      counts[c.paragraphIndex] = (counts[c.paragraphIndex] || 0) + 1;
    }
  }
  return counts;
}

function parseTimestamp(raw: unknown): { iso: string; ms: number } {
  if (!raw) return { iso: new Date().toISOString(), ms: Date.now() };
  if (typeof raw === "object" && raw !== null && "toDate" in raw) {
    const d = (raw as { toDate: () => Date }).toDate();
    return { iso: d.toISOString(), ms: d.getTime() };
  }
  if (typeof raw === "string") {
    const ms = Date.parse(raw);
    if (Number.isFinite(ms)) return { iso: raw, ms };
  }
  return { iso: new Date().toISOString(), ms: Date.now() };
}

function docToComment(
  d: DocumentSnapshot,
  isLegacyInline = false
): UnifiedChapterComment {
  const data = (d.data() || {}) as Record<string, unknown>;
  const rawLikes = Array.isArray(data.likes)
    ? data.likes.map((x) => String(x))
    : [];
  const likesCount =
    typeof data.likesCount === "number"
      ? Math.max(0, data.likesCount)
      : rawLikes.length;
  const repliesCount =
    typeof data.repliesCount === "number" ? Math.max(0, data.repliesCount) : 0;
  const { iso, ms } = parseTimestamp(data.createdAt ?? data.timestamp);
  const pRaw = data.paragraphIndex;
  return {
    id: d.id,
    userId: String(data.userId || ""),
    userName: String(data.userName || "Okur"),
    userPic: String(data.userPic || data.userAvatar || ""),
    text: String(data.text || data.comment || data.content || "").trim(),
    quote: String(data.quote || data.selection || "").trim(),
    paragraphIndex: typeof pRaw === "number" ? pRaw : null,
    createdAt: iso,
    createdAtMs: ms,
    isEdited: data.isEdited === true,
    isLegacyInline,
    likes: rawLikes,
    likesCount,
    repliesCount,
    replyToName: data.replyToName ? String(data.replyToName) : undefined,
  };
}

export async function fetchUnifiedChapterComments(
  storyId: string,
  chapterId: string,
  forceRefresh = false,
  limitSize = PAGE_SIZE
): Promise<CachedFeed> {
  const key = `${storyId}::${chapterId}`;
  const existing = feedCache.get(key);
  if (!forceRefresh && existing && Date.now() - existing.fetchedAt < CACHE_TTL_MS) {
    return existing;
  }

  const chapterRef = doc(db, "stories", storyId, "chapters", chapterId);
  const [mainSnap, legacySnap] = await Promise.all([
    getDocs(
      query(
        collection(chapterRef, "comments"),
        orderBy("createdAt", "desc"),
        limit(limitSize)
      )
    ).catch(() => null),
    getDocs(
      query(
        collection(chapterRef, "inline_comments"),
        orderBy("timestamp", "desc"),
        limit(LEGACY_LIMIT)
      )
    ).catch(() =>
      getDocs(query(collection(chapterRef, "inline_comments"), limit(LEGACY_LIMIT))).catch(
        () => null
      )
    ),
  ]);

  let merged: UnifiedChapterComment[] = [];
  let lastDoc: DocumentSnapshot | null = null;
  let hasMore = false;

  if (mainSnap) {
    merged = [
      ...mainSnap.docs.map((d) => docToComment(d, false)),
      ...(legacySnap ? legacySnap.docs.map((d) => docToComment(d, true)) : []),
    ];
    lastDoc = mainSnap.docs.length > 0 ? mainSnap.docs[mainSnap.docs.length - 1] : null;
    hasMore = mainSnap.docs.length >= limitSize;
  } else {
    // Public guest fallback: read mirrored comments from publicly-readable stories/{storyId}/comments
    const storyMirrorSnap = await getDocs(
      query(
        collection(db, "stories", storyId, "comments"),
        where("chapterId", "==", chapterId),
        limit(limitSize)
      )
    ).catch(() => null);
    if (storyMirrorSnap) {
      merged = storyMirrorSnap.docs.map((d) => docToComment(d, false));
    }
    if (legacySnap) {
      merged = [...merged, ...legacySnap.docs.map((d) => docToComment(d, true))];
    }
  }

  merged.sort((a, b) => b.createdAtMs - a.createdAtMs);

  const feed: CachedFeed = {
    items: merged,
    lastDoc,
    hasMore,
    fetchedAt: Date.now(),
  };
  if (mainSnap || merged.length > 0) {
    feedCache.set(key, feed);
  }
  return feed;
}

interface WebChapterCommentsDrawerProps {
  open: boolean;
  storyId: string;
  chapterId: string;
  chapterTitle: string;
  authorId: string;
  isOwnerOrStaff: boolean;
  initialComments?: UnifiedChapterComment[];
  initialQuote: string | null;
  initialParagraphIndex: number | null;
  filterParagraphIndex: number | null;
  onClearInitialQuote: () => void;
  onClearParagraphFilter: () => void;
  onClose: () => void;
  onJumpToParagraph: (pIdx: number) => void;
  onCountsChanged: (countsByPara: Record<number, number>, total: number) => void;
}

export function WebChapterCommentsDrawer({
  open,
  storyId,
  chapterId,
  chapterTitle,
  authorId,
  isOwnerOrStaff,
  initialComments = [],
  initialQuote,
  initialParagraphIndex,
  filterParagraphIndex,
  onClearInitialQuote,
  onClearParagraphFilter,
  onClose,
  onJumpToParagraph,
  onCountsChanged,
}: WebChapterCommentsDrawerProps) {
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();

  const [comments, setComments] = useState<UnifiedChapterComment[]>(initialComments);
  const [lastDoc, setLastDoc] = useState<DocumentSnapshot | null>(null);
  const [hasMore, setHasMore] = useState(false);
  const [loading, setLoading] = useState(false);
  const [loadingMore, setLoadingMore] = useState(false);
  const [filterMode, setFilterMode] = useState<"all" | "quoted">("all");

  const [draft, setDraft] = useState("");
  const [submitting, setSubmitting] = useState(false);
  const [cooldownToast, setCooldownToast] = useState<string | null>(null);

  const [replyTarget, setReplyTarget] = useState<UnifiedChapterComment | null>(null);
  const [replyMention, setReplyMention] = useState<string | null>(null);
  const [legacyReplyQuote, setLegacyReplyQuote] = useState<string | null>(null);
  const [legacyReplyParaIdx, setLegacyReplyParaIdx] = useState<number | null>(null);

  const [expandedReplies, setExpandedReplies] = useState<Record<string, boolean>>({});
  const [loadingReplies, setLoadingReplies] = useState<Record<string, boolean>>({});
  const [loadingMoreReplies, setLoadingMoreReplies] = useState<Record<string, boolean>>({});
  const [repliesMap, setRepliesMap] = useState<Record<string, UnifiedChapterComment[]>>({});
  const [repliesLastDoc, setRepliesLastDoc] = useState<Record<string, DocumentSnapshot | null>>({});
  const [repliesHasMore, setRepliesHasMore] = useState<Record<string, boolean>>({});

  const [openMenuId, setOpenMenuId] = useState<string | null>(null);
  const [editingItem, setEditingItem] = useState<{
    item: UnifiedChapterComment;
    parentId?: string;
    text: string;
  } | null>(null);
  const [reportTarget, setReportTarget] = useState<{
    item: UnifiedChapterComment;
    parentId?: string;
  } | null>(null);
  const [reportReason, setReportReason] = useState("");
  const [reportNote, setReportNote] = useState("");
  const [sendingReport, setSendingReport] = useState(false);

  const inputRef = useRef<HTMLTextAreaElement | null>(null);
  const initialCommentsRef = useRef<UnifiedChapterComment[]>(initialComments);
  const cacheKey = `${storyId}::${chapterId}`;
  const effectiveQuote = legacyReplyQuote ?? initialQuote;

  useEffect(() => {
    initialCommentsRef.current = initialComments;
    if (initialComments.length > 0) {
      setComments((prev) => (prev.length === 0 ? initialComments : prev));
    }
  }, [initialComments]);

  const syncCounts = useCallback(
    (items: UnifiedChapterComment[]) => {
      onCountsChanged(computeParagraphCommentCounts(items), items.length);
    },
    [onCountsChanged]
  );

  // Clear local legacy reply quote state when drawer closes
  useEffect(() => {
    if (!open) {
      setLegacyReplyQuote(null);
      setLegacyReplyParaIdx(null);
    }
  }, [open]);

  // Load cached/initial comments when opened — works for BOTH guests and signed-in users!
  useEffect(() => {
    if (!open) return;
    let active = true;
    const seed = initialCommentsRef.current;
    const hasSeed = seed.length > 0;
    if (!hasSeed) setLoading(true);
    fetchUnifiedChapterComments(storyId, chapterId)
      .then((feed) => {
        if (!active) return;
        if (feed.items.length > 0 || seed.length === 0) {
          setComments(feed.items);
          setLastDoc(feed.lastDoc);
          setHasMore(feed.hasMore);
          syncCounts(feed.items);
        } else {
          setComments(seed);
          syncCounts(seed);
        }
      })
      .catch((err) => {
        console.error("Load chapter comments failed:", err);
        if (active && seed.length > 0) {
          setComments((prev) => (prev.length > 0 ? prev : seed));
        }
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [open, user?.uid, storyId, chapterId, syncCounts]);

  // Focus composer when user opens with selected text
  useEffect(() => {
    if (open && initialQuote) {
      setTimeout(() => inputRef.current?.focus(), 120);
    }
  }, [open, initialQuote]);

  // Escape closes drawer
  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") onClose();
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [open, onClose]);

  const showNotice = (msg: string) => {
    setCooldownToast(msg);
    setTimeout(() => setCooldownToast((prev) => (prev === msg ? null : prev)), 2600);
  };

  const handleLoadMore = async () => {
    if (loadingMore || !hasMore || !lastDoc) return;
    setLoadingMore(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "stories", storyId, "chapters", chapterId, "comments"),
          orderBy("createdAt", "desc"),
          startAfter(lastDoc),
          limit(PAGE_SIZE)
        )
      );
      const more = snap.docs.map((d) => docToComment(d, false));
      const existingIds = new Set(
        comments.filter((c) => !c.isLegacyInline).map((c) => c.id)
      );
      const nextItems = [...comments, ...more.filter((m) => !existingIds.has(m.id))];
      const nextLast = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : lastDoc;
      const nextHasMore = snap.docs.length >= PAGE_SIZE;
      feedCache.set(cacheKey, {
        items: nextItems,
        lastDoc: nextLast,
        hasMore: nextHasMore,
        fetchedAt: Date.now(),
      });
      setComments(nextItems);
      setLastDoc(nextLast);
      setHasMore(nextHasMore);
      syncCounts(nextItems);
    } finally {
      setLoadingMore(false);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || submitting) return;
    const rawText = draft.trim();
    if (!rawText) return;

    if (Date.now() - lastPostedAtMs < 3000) {
      showNotice(
        t("commentV2CooldownNotice", "Please wait a moment before posting again.")
      );
      return;
    }

    const text = rawText.slice(0, MAX_COMMENT_CHARS);
    const userName =
      profile?.name || user.displayName || user.email?.split("@")[0] || "Okur";
    const userPic = profile?.profilePic || user.photoURL || "";

    setSubmitting(true);
    try {
      const chapterRef = doc(db, "stories", storyId, "chapters", chapterId);

      // CASE 1: Threaded Reply
      if (replyTarget && !replyTarget.isLegacyInline) {
        const parent = replyTarget;
        const replyCol = collection(chapterRef, "comments", parent.id, "replies");
        const replyDoc = doc(replyCol);
        await setDoc(replyDoc, {
          userId: user.uid,
          userName,
          userPic,
          text,
          parentId: parent.id,
          ...(replyMention ? { replyToName: replyMention } : {}),
          likes: [],
          likesCount: 0,
          createdAt: serverTimestamp(),
        });
        await updateDoc(doc(chapterRef, "comments", parent.id), {
          repliesCount: increment(1),
        }).catch(() => {});
        lastPostedAtMs = Date.now();

        const createdReply: UnifiedChapterComment = {
          id: replyDoc.id,
          userId: user.uid,
          userName,
          userPic,
          text,
          quote: "",
          paragraphIndex: null,
          createdAt: new Date().toISOString(),
          createdAtMs: Date.now(),
          isEdited: false,
          isLegacyInline: false,
          likes: [],
          likesCount: 0,
          repliesCount: 0,
          replyToName: replyMention || undefined,
        };

        const nextComments = comments.map((c) =>
          c.id === parent.id && !c.isLegacyInline
            ? { ...c, repliesCount: c.repliesCount + 1 }
            : c
        );
        const rKey = `${cacheKey}::${parent.id}`;
        const prevCached = repliesCache.get(rKey);
        const nextReplies = [
          ...(repliesMap[parent.id] || prevCached?.items || []),
          createdReply,
        ];
        repliesCache.set(rKey, {
          items: nextReplies,
          lastDoc: repliesLastDoc[parent.id] ?? prevCached?.lastDoc ?? null,
          hasMore: repliesHasMore[parent.id] ?? prevCached?.hasMore ?? false,
        });
        feedCache.set(cacheKey, {
          items: nextComments,
          lastDoc,
          hasMore,
          fetchedAt: Date.now(),
        });
        setComments(nextComments);
        setRepliesMap((prev) => ({ ...prev, [parent.id]: nextReplies }));
        setExpandedReplies((prev) => ({ ...prev, [parent.id]: true }));
        setReplyTarget(null);
        setReplyMention(null);
        setDraft("");
        return;
      }

      // CASE 2: Top-level unified comment (with optional selected or legacy-reply quote)
      const cleanQuote = (effectiveQuote || "").trim().slice(0, MAX_QUOTE_CHARS);
      const pIdx =
        legacyReplyParaIdx !== null
          ? legacyReplyParaIdx
          : initialParagraphIndex !== null
            ? initialParagraphIndex
            : filterParagraphIndex;

      const commentDoc = doc(collection(chapterRef, "comments"));
      await setDoc(commentDoc, {
        userId: user.uid,
        userName,
        userPic,
        text,
        ...(cleanQuote ? { quote: cleanQuote } : {}),
        ...(pIdx !== null && pIdx >= 0 ? { paragraphIndex: pIdx } : {}),
        likes: [],
        likesCount: 0,
        repliesCount: 0,
        createdAt: serverTimestamp(),
      });

      // Mirror lightweight copy to story comments + increment counters (best-effort)
      setDoc(doc(db, "stories", storyId, "comments", commentDoc.id), {
        userId: user.uid,
        userName,
        userPic,
        text,
        ...(cleanQuote ? { quote: cleanQuote } : {}),
        ...(pIdx !== null && pIdx >= 0 ? { paragraphIndex: pIdx } : {}),
        chapterId,
        chapterTitle,
        createdAt: serverTimestamp(),
      }).catch(() => {});
      updateDoc(chapterRef, { comments: increment(1) }).catch(() => {});
      updateDoc(doc(db, "stories", storyId), { "stats.comments": increment(1) }).catch(
        () => {}
      );

      lastPostedAtMs = Date.now();

      const created: UnifiedChapterComment = {
        id: commentDoc.id,
        userId: user.uid,
        userName,
        userPic,
        text,
        quote: cleanQuote,
        paragraphIndex: pIdx,
        createdAt: new Date().toISOString(),
        createdAtMs: Date.now(),
        isEdited: false,
        isLegacyInline: false,
        likes: [],
        likesCount: 0,
        repliesCount: 0,
      };
      const nextComments = [created, ...comments];
      feedCache.set(cacheKey, {
        items: nextComments,
        lastDoc,
        hasMore,
        fetchedAt: Date.now(),
      });
      setComments(nextComments);
      syncCounts(nextComments);
      setDraft("");
      setLegacyReplyQuote(null);
      setLegacyReplyParaIdx(null);
      onClearInitialQuote();
    } catch (err) {
      console.error("Comment submit failed:", err);
      showNotice(t("unknownError", "Something went wrong."));
    } finally {
      setSubmitting(false);
    }
  };

  const handleToggleLike = async (
    item: UnifiedChapterComment,
    parentId?: string
  ) => {
    if (!user) return;
    const liked = item.likes.includes(user.uid);
    const nextLikes = liked
      ? item.likes.filter((id) => id !== user.uid)
      : [...item.likes, user.uid];
    const nextCount = Math.max(0, item.likesCount + (liked ? -1 : 1));
    const patched = { ...item, likes: nextLikes, likesCount: nextCount };

    if (parentId) {
      const nextReplies = (repliesMap[parentId] || []).map((r) =>
        r.id === item.id ? patched : r
      );
      setRepliesMap((p) => ({ ...p, [parentId]: nextReplies }));
      const rKey = `${cacheKey}::${parentId}`;
      const prevCached = repliesCache.get(rKey);
      repliesCache.set(rKey, {
        items: nextReplies,
        lastDoc: repliesLastDoc[parentId] ?? prevCached?.lastDoc ?? null,
        hasMore: repliesHasMore[parentId] ?? prevCached?.hasMore ?? false,
      });
    } else {
      const nextItems = comments.map((c) =>
        c.id === item.id && c.isLegacyInline === item.isLegacyInline ? patched : c
      );
      setComments(nextItems);
      feedCache.set(cacheKey, {
        items: nextItems,
        lastDoc,
        hasMore,
        fetchedAt: Date.now(),
      });
    }

    const ref = parentId
      ? doc(
          db,
          "stories",
          storyId,
          "chapters",
          chapterId,
          "comments",
          parentId,
          "replies",
          item.id
        )
      : doc(
          db,
          "stories",
          storyId,
          "chapters",
          chapterId,
          item.isLegacyInline ? "inline_comments" : "comments",
          item.id
        );
    updateDoc(ref, {
      likes: liked ? arrayRemove(user.uid) : arrayUnion(user.uid),
      likesCount: nextCount,
    }).catch((err) => console.error("Like toggle failed:", err));
  };

  const handleToggleReplies = async (parent: UnifiedChapterComment) => {
    if (parent.isLegacyInline) return;
    if (expandedReplies[parent.id]) {
      setExpandedReplies((p) => ({ ...p, [parent.id]: false }));
      return;
    }
    setExpandedReplies((p) => ({ ...p, [parent.id]: true }));
    const rKey = `${cacheKey}::${parent.id}`;
    if (repliesMap[parent.id]) return;
    const cached = repliesCache.get(rKey);
    if (cached) {
      setRepliesMap((p) => ({ ...p, [parent.id]: cached.items }));
      setRepliesLastDoc((p) => ({ ...p, [parent.id]: cached.lastDoc }));
      setRepliesHasMore((p) => ({ ...p, [parent.id]: cached.hasMore }));
      return;
    }
    setLoadingReplies((p) => ({ ...p, [parent.id]: true }));
    try {
      const snap = await getDocs(
        query(
          collection(
            db,
            "stories",
            storyId,
            "chapters",
            chapterId,
            "comments",
            parent.id,
            "replies"
          ),
          orderBy("createdAt", "asc"),
          limit(REPLIES_PAGE_SIZE)
        )
      );
      const list = snap.docs.map((d) => docToComment(d, false));
      const nextLast = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null;
      const nextHasMore = snap.docs.length >= REPLIES_PAGE_SIZE;
      repliesCache.set(rKey, { items: list, lastDoc: nextLast, hasMore: nextHasMore });
      setRepliesMap((p) => ({ ...p, [parent.id]: list }));
      setRepliesLastDoc((p) => ({ ...p, [parent.id]: nextLast }));
      setRepliesHasMore((p) => ({ ...p, [parent.id]: nextHasMore }));
    } catch (err) {
      console.error("Load replies failed:", err);
    } finally {
      setLoadingReplies((p) => ({ ...p, [parent.id]: false }));
    }
  };

  const handleLoadMoreReplies = async (parent: UnifiedChapterComment) => {
    if (parent.isLegacyInline || loadingMoreReplies[parent.id]) return;
    const cursor = repliesLastDoc[parent.id];
    if (!cursor) return;
    setLoadingMoreReplies((p) => ({ ...p, [parent.id]: true }));
    try {
      const snap = await getDocs(
        query(
          collection(
            db,
            "stories",
            storyId,
            "chapters",
            chapterId,
            "comments",
            parent.id,
            "replies"
          ),
          orderBy("createdAt", "asc"),
          startAfter(cursor),
          limit(REPLIES_PAGE_SIZE)
        )
      );
      const more = snap.docs.map((d) => docToComment(d, false));
      const existing = repliesMap[parent.id] || [];
      const existingIds = new Set(existing.map((r) => r.id));
      const merged = [...existing, ...more.filter((m) => !existingIds.has(m.id))];
      const nextLast = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : cursor;
      const nextHasMore = snap.docs.length >= REPLIES_PAGE_SIZE;
      const rKey = `${cacheKey}::${parent.id}`;
      repliesCache.set(rKey, { items: merged, lastDoc: nextLast, hasMore: nextHasMore });
      setRepliesMap((p) => ({ ...p, [parent.id]: merged }));
      setRepliesLastDoc((p) => ({ ...p, [parent.id]: nextLast }));
      setRepliesHasMore((p) => ({ ...p, [parent.id]: nextHasMore }));
    } catch (err) {
      console.error("Load more replies failed:", err);
    } finally {
      setLoadingMoreReplies((p) => ({ ...p, [parent.id]: false }));
    }
  };

  const handleSaveEdit = async () => {
    if (!editingItem || !user) return;
    const nextText = editingItem.text.trim().slice(0, MAX_COMMENT_CHARS);
    if (!nextText) return;
    const { item, parentId } = editingItem;
    const ref = parentId
      ? doc(
          db,
          "stories",
          storyId,
          "chapters",
          chapterId,
          "comments",
          parentId,
          "replies",
          item.id
        )
      : doc(
          db,
          "stories",
          storyId,
          "chapters",
          chapterId,
          item.isLegacyInline ? "inline_comments" : "comments",
          item.id
        );
    await updateDoc(ref, {
      text: nextText,
      ...(item.isLegacyInline ? { comment: nextText } : {}),
      isEdited: true,
      updatedAt: serverTimestamp(),
    });
    if (!parentId && !item.isLegacyInline) {
      updateDoc(doc(db, "stories", storyId, "comments", item.id), {
        text: nextText,
        isEdited: true,
        updatedAt: serverTimestamp(),
      }).catch(() => {});
    }
    if (parentId) {
      const nextReplies = (repliesMap[parentId] || []).map((r) =>
        r.id === item.id ? { ...r, text: nextText, isEdited: true } : r
      );
      setRepliesMap((p) => ({ ...p, [parentId]: nextReplies }));
      const rKey = `${cacheKey}::${parentId}`;
      const prevCached = repliesCache.get(rKey);
      repliesCache.set(rKey, {
        items: nextReplies,
        lastDoc: repliesLastDoc[parentId] ?? prevCached?.lastDoc ?? null,
        hasMore: repliesHasMore[parentId] ?? prevCached?.hasMore ?? false,
      });
    } else {
      const nextItems = comments.map((c) =>
        c.id === item.id && c.isLegacyInline === item.isLegacyInline
          ? { ...c, text: nextText, isEdited: true }
          : c
      );
      setComments(nextItems);
      feedCache.set(cacheKey, {
        items: nextItems,
        lastDoc,
        hasMore,
        fetchedAt: Date.now(),
      });
    }
    setEditingItem(null);
  };

  const handleDelete = async (item: UnifiedChapterComment, parentId?: string) => {
    if (!user) return;
    if (!confirm(t("confirmDeleteComment", "Permanently delete this comment?"))) {
      return;
    }
    const chapterRef = doc(db, "stories", storyId, "chapters", chapterId);
    if (parentId) {
      await deleteDoc(
        doc(chapterRef, "comments", parentId, "replies", item.id)
      ).catch(() => {});
      updateDoc(doc(chapterRef, "comments", parentId), {
        repliesCount: increment(-1),
      }).catch(() => {});
      const nextReplies = (repliesMap[parentId] || []).filter((r) => r.id !== item.id);
      setRepliesMap((p) => ({ ...p, [parentId]: nextReplies }));
      const rKey = `${cacheKey}::${parentId}`;
      const prevCached = repliesCache.get(rKey);
      repliesCache.set(rKey, {
        items: nextReplies,
        lastDoc: repliesLastDoc[parentId] ?? prevCached?.lastDoc ?? null,
        hasMore: repliesHasMore[parentId] ?? prevCached?.hasMore ?? false,
      });
      const nextItems = comments.map((c) =>
        c.id === parentId && !c.isLegacyInline
          ? { ...c, repliesCount: Math.max(0, c.repliesCount - 1) }
          : c
      );
      setComments(nextItems);
      feedCache.set(cacheKey, {
        items: nextItems,
        lastDoc,
        hasMore,
        fetchedAt: Date.now(),
      });
    } else {
      await deleteDoc(
        doc(
          chapterRef,
          item.isLegacyInline ? "inline_comments" : "comments",
          item.id
        )
      ).catch(() => {});
      if (!item.isLegacyInline) {
        deleteDoc(doc(db, "stories", storyId, "comments", item.id)).catch(() => {});
        updateDoc(chapterRef, { comments: increment(-1) }).catch(() => {});
        updateDoc(doc(db, "stories", storyId), {
          "stats.comments": increment(-1),
        }).catch(() => {});
      }
      const nextItems = comments.filter(
        (c) => !(c.id === item.id && c.isLegacyInline === item.isLegacyInline)
      );
      setComments(nextItems);
      feedCache.set(cacheKey, {
        items: nextItems,
        lastDoc,
        hasMore,
        fetchedAt: Date.now(),
      });
      syncCounts(nextItems);
    }
    setOpenMenuId(null);
  };

  const handleSubmitReport = async () => {
    if (!user || !reportTarget || sendingReport) return;
    const { item, parentId } = reportTarget;
    if (reportedIds.has(item.id)) {
      setReportTarget(null);
      showNotice(t("commentV2ReportSuccess", "Thank you. Comment reported for review."));
      return;
    }
    setSendingReport(true);
    try {
      await addDoc(collection(db, "reports"), {
        reporterId: user.uid,
        userId: user.uid,
        targetType: parentId ? "comment_reply" : "chapter_comment",
        targetId: item.id,
        targetUserId: item.userId,
        targetName: item.userName,
        storyId,
        chapterId,
        ...(parentId ? { parentCommentId: parentId } : {}),
        reason:
          reportReason ||
          t("commentV2ReportReasonInappropriate", "Inappropriate content"),
        details: reportNote.trim() || item.text,
        text: item.text,
        status: "pending",
        createdAt: serverTimestamp(),
      });
      reportedIds.add(item.id);
      setReportTarget(null);
      setReportNote("");
      showNotice(t("commentV2ReportSuccess", "Thank you. Comment reported for review."));
    } catch (err) {
      console.error("Report failed:", err);
      showNotice(t("unknownError", "Something went wrong."));
    } finally {
      setSendingReport(false);
    }
  };

  if (!open) return null;

  const quotedCount = comments.filter((c) => c.quote.length > 0).length;
  const visible = comments.filter((c) => {
    if (filterParagraphIndex !== null && c.paragraphIndex !== filterParagraphIndex) {
      return false;
    }
    if (filterMode === "quoted" && !c.quote) return false;
    return true;
  });

  const reportReasons = [
    t("commentV2ReportReasonSpam", "Spam or advertising"),
    t("commentV2ReportReasonHarassment", "Harassment or hate speech"),
    t("commentV2ReportReasonSpoiler", "Unmarked spoiler"),
    t("commentV2ReportReasonInappropriate", "Inappropriate content"),
  ];

  return (
    <div className="fixed inset-0 z-50 flex justify-end bg-black/50 backdrop-blur-[2px]">
      {/* Backdrop click to close */}
      <div className="flex-1" onClick={onClose} />

      {/* Sleek Slide-Over Drawer (desktop) / Bottom-like panel (mobile web) */}
      <aside className="relative flex h-full w-full max-w-[420px] flex-col border-l border-[var(--border-subtle)] bg-[var(--surface-card)] text-[var(--ink-primary)] shadow-2xl">
        {/* Compact Refined Header */}
        <div className="flex items-center justify-between gap-2 border-b border-[var(--border-subtle)] px-4 py-3">
          <div className="flex items-center gap-2 min-w-0">
            <MessageSquare className="h-4 w-4 text-[var(--signal-coral)] shrink-0" />
            <h2 className="text-sm font-bold tracking-tight truncate">
              {t("commentV2Title", "Comments")}
            </h2>
            <span className="folio-mono text-[11px] text-[var(--ink-muted)]">
              {visible.length}
            </span>
          </div>

          <div className="flex items-center gap-1.5">
            <button
              type="button"
              onClick={() => {
                setFilterMode("all");
                onClearParagraphFilter();
              }}
              className={`rounded-full border px-2.5 py-0.5 text-[11px] transition cursor-pointer ${
                filterMode === "all" && filterParagraphIndex === null
                  ? "border-[var(--signal-coral)]/50 bg-[var(--signal-coral)]/12 text-[var(--signal-coral)] font-semibold"
                  : "border-[var(--border-subtle)] text-[var(--ink-muted)] hover:text-[var(--ink-primary)]"
              }`}
            >
              {t("commentV2FilterAll", "All")}
            </button>
            {quotedCount > 0 && (
              <button
                type="button"
                onClick={() => {
                  setFilterMode("quoted");
                  onClearParagraphFilter();
                }}
                className={`rounded-full border px-2.5 py-0.5 text-[11px] transition cursor-pointer ${
                  filterMode === "quoted" && filterParagraphIndex === null
                    ? "border-[var(--signal-coral)]/50 bg-[var(--signal-coral)]/12 text-[var(--signal-coral)] font-semibold"
                    : "border-[var(--border-subtle)] text-[var(--ink-muted)] hover:text-[var(--ink-primary)]"
                }`}
              >
                {t("commentV2FilterQuoted", "Quoted")} ({quotedCount})
              </button>
            )}
            <button
              type="button"
              onClick={onClose}
              aria-label={t("close", "Close")}
              className="ml-1 rounded-full p-1 text-[var(--ink-muted)] hover:bg-[var(--surface-elevated)] hover:text-[var(--ink-primary)] cursor-pointer"
            >
              <X className="h-4 w-4" />
            </button>
          </div>
        </div>

        {/* Active Paragraph Filter Chip */}
        {filterParagraphIndex !== null && (
          <div className="flex items-center justify-between border-b border-[var(--border-subtle)] bg-[var(--signal-coral)]/5 px-4 py-1.5">
            <span className="folio-mono text-[11px] font-semibold text-[var(--signal-coral)]">
              {t("commentV2ParagraphLabel", "Paragraph {number}", {
                number: String(filterParagraphIndex + 1),
              })}
            </span>
            <button
              type="button"
              onClick={onClearParagraphFilter}
              className="inline-flex items-center gap-1 text-[11px] text-[var(--ink-muted)] hover:text-[var(--ink-primary)] cursor-pointer"
            >
              <span>{t("commentV2FilterAll", "All")}</span>
              <X className="h-3 w-3" />
            </button>
          </div>
        )}

        {/* Toast / Cooldown Notice */}
        {cooldownToast && (
          <div className="mx-3 mt-2 rounded-lg border border-[var(--signal-coral)]/30 bg-[var(--signal-coral)]/10 px-3 py-1.5 text-xs text-[var(--signal-coral)]">
            {cooldownToast}
          </div>
        )}

        {/* Unified Comments Feed */}
        <div className="flex-1 overflow-y-auto px-4 py-2">
          {loading ? (
            <div className="py-12 text-center text-xs text-[var(--ink-muted)]">
              {t("loading", "Loading...")}
            </div>
          ) : visible.length === 0 ? (
            <div className="flex flex-col items-center justify-center py-14 text-center px-4">
              <Quote className="h-6 w-6 text-[var(--ink-muted)]/50 mb-2" />
              <p className="text-xs leading-relaxed text-[var(--ink-muted)]">
                {t(
                  "commentV2SelectHint",
                  "Select text in the chapter to quote, or share a thought..."
                )}
              </p>
            </div>
          ) : (
            <div className="divide-y divide-[var(--border-subtle)]/70">
              {visible.map((c) => {
                const isLiked = Boolean(user && c.likes.includes(user.uid));
                const isOwner = Boolean(user && c.userId === user.uid);
                const isAuthor = c.userId === authorId;
                const repliesOpen = Boolean(expandedReplies[c.id]);
                const replies = repliesMap[c.id] || [];

                return (
                  <article key={`${c.isLegacyInline ? "L" : "M"}_${c.id}`} className="py-3">
                    <div className="flex items-start gap-2.5">
                      <div className="h-7 w-7 rounded-full border border-[var(--border-subtle)] overflow-hidden shrink-0 flex items-center justify-center text-[11px] font-bold bg-[var(--surface-elevated)]">
                        <SafeImg
                          src={c.userPic}
                          alt={c.userName}
                          className="h-full w-full object-cover"
                          fallback={c.userName.slice(0, 1).toUpperCase()}
                        />
                      </div>

                      <div className="flex-1 min-w-0">
                        <div className="flex items-center justify-between gap-2">
                          <div className="flex items-center gap-1.5 min-w-0">
                            <span className="text-xs font-semibold truncate">
                              {c.userName}
                            </span>
                            {isAuthor && (
                              <span className="folio-mono rounded bg-[var(--signal-coral)]/15 px-1.5 py-0.5 text-[9px] font-bold text-[var(--signal-coral)]">
                                {t("commentV2AuthorBadge", "Author")}
                              </span>
                            )}
                            <span className="folio-mono text-[10px] text-[var(--ink-muted)] shrink-0">
                              {formatRelativeTr(c.createdAt, t, locale)}
                            </span>
                            {c.isEdited && (
                              <span className="folio-mono text-[9.5px] text-[var(--ink-muted)]">
                                · {t("messageEdited", "edited")}
                              </span>
                            )}
                          </div>

                          {/* Compact Overflow Menu */}
                          {user && (
                            <div className="relative shrink-0">
                              <button
                                type="button"
                                onClick={() =>
                                  setOpenMenuId(openMenuId === c.id ? null : c.id)
                                }
                                className="rounded p-0.5 text-[var(--ink-muted)] hover:text-[var(--ink-primary)] cursor-pointer"
                              >
                                <MoreHorizontal className="h-3.5 w-3.5" />
                              </button>
                              {openMenuId === c.id && (
                                <div className="absolute right-0 top-6 z-20 w-36 rounded-xl border border-[var(--border-subtle)] bg-[var(--surface-card)] py-1 shadow-lg text-xs">
                                  {isOwner && (
                                    <button
                                      type="button"
                                      onClick={() => {
                                        setEditingItem({ item: c, text: c.text });
                                        setOpenMenuId(null);
                                      }}
                                      className="flex w-full items-center gap-2 px-3 py-1.5 hover:bg-[var(--surface-elevated)] cursor-pointer"
                                    >
                                      <Edit3 className="h-3.5 w-3.5" />
                                      <span>{t("edit", "Edit")}</span>
                                    </button>
                                  )}
                                  {!isOwner && (
                                    <button
                                      type="button"
                                      onClick={() => {
                                        setReportTarget({ item: c });
                                        setReportReason(reportReasons[0]);
                                        setOpenMenuId(null);
                                      }}
                                      className="flex w-full items-center gap-2 px-3 py-1.5 text-[var(--status-danger)] hover:bg-[var(--surface-elevated)] cursor-pointer"
                                    >
                                      <Flag className="h-3.5 w-3.5" />
                                      <span>{t("commentV2ActionReport", "Report")}</span>
                                    </button>
                                  )}
                                  {(isOwner || isOwnerOrStaff) && (
                                    <button
                                      type="button"
                                      onClick={() => handleDelete(c)}
                                      className="flex w-full items-center gap-2 px-3 py-1.5 text-[var(--status-danger)] hover:bg-[var(--surface-elevated)] cursor-pointer"
                                    >
                                      <Trash2 className="h-3.5 w-3.5" />
                                      <span>{t("delete", "Delete")}</span>
                                    </button>
                                  )}
                                </div>
                              )}
                            </div>
                          )}
                        </div>

                        {/* Delicate Italic Quoted Passage */}
                        {c.quote && (
                          <button
                            type="button"
                            onClick={() => {
                              if (c.paragraphIndex !== null) {
                                onClose();
                                onJumpToParagraph(c.paragraphIndex);
                              }
                            }}
                            className="mt-1.5 block w-full text-left rounded-r-md border-l-2 border-[var(--signal-coral)]/75 bg-[var(--signal-coral)]/[0.06] px-2.5 py-1.5 text-[11.5px] italic leading-snug text-[var(--ink-secondary)] line-clamp-2 hover:bg-[var(--signal-coral)]/[0.11] transition cursor-pointer"
                          >
                            “{c.quote}”
                          </button>
                        )}

                        {/* Inline Edit Mode or Comment Body */}
                        {editingItem && !editingItem.parentId && editingItem.item.id === c.id ? (
                          <div className="mt-1.5 space-y-1.5">
                            <textarea
                              value={editingItem.text}
                              onChange={(e) =>
                                setEditingItem({ ...editingItem, text: e.target.value })
                              }
                              rows={2}
                              maxLength={MAX_COMMENT_CHARS}
                              className="w-full rounded-lg border border-[var(--border-subtle)] bg-[var(--surface-elevated)] px-2.5 py-1.5 text-xs focus:border-[var(--signal-coral)] focus:outline-none"
                            />
                            <div className="flex justify-end gap-1.5">
                              <button
                                type="button"
                                onClick={() => setEditingItem(null)}
                                className="rounded-md px-2 py-1 text-[11px] text-[var(--ink-muted)] hover:bg-[var(--surface-elevated)] cursor-pointer"
                              >
                                {t("cancel", "Cancel")}
                              </button>
                              <button
                                type="button"
                                onClick={handleSaveEdit}
                                className="inline-flex items-center gap-1 rounded-md bg-[var(--signal-coral)] px-2.5 py-1 text-[11px] font-semibold text-white cursor-pointer"
                              >
                                <Check className="h-3 w-3" />
                                <span>{t("save", "Save")}</span>
                              </button>
                            </div>
                          </div>
                        ) : (
                          <p className="mt-1 text-[13px] leading-relaxed whitespace-pre-wrap break-words text-[var(--ink-primary)]">
                            {c.text}
                          </p>
                        )}

                        {/* Subtle Micro Action Row: Like · Reply · Report */}
                        <div className="mt-1.5 flex items-center gap-3.5 text-[11px] text-[var(--ink-muted)]">
                          <button
                            type="button"
                            onClick={() => handleToggleLike(c)}
                            className={`inline-flex items-center gap-1 transition cursor-pointer ${
                              isLiked
                                ? "text-[var(--signal-coral)] font-semibold"
                                : "hover:text-[var(--ink-primary)]"
                            }`}
                          >
                            <Heart
                              className={`h-3.5 w-3.5 ${isLiked ? "fill-current" : ""}`}
                            />
                            {c.likesCount > 0 && (
                              <span className="folio-mono text-[10.5px]">
                                {c.likesCount}
                              </span>
                            )}
                          </button>

                          {user && (
                            <button
                              type="button"
                              onClick={() => {
                                if (c.isLegacyInline) {
                                  // Preserve quoted passage & paragraphIndex when replying to legacy inline_comments!
                                  setReplyTarget(null);
                                  setReplyMention(null);
                                  setLegacyReplyQuote(c.quote || null);
                                  setLegacyReplyParaIdx(c.paragraphIndex);
                                  setDraft(`@${c.userName} `);
                                } else {
                                  setReplyTarget(c);
                                  setReplyMention(c.userName);
                                  setLegacyReplyQuote(null);
                                  setLegacyReplyParaIdx(null);
                                }
                                inputRef.current?.focus();
                              }}
                              className="font-medium hover:text-[var(--ink-primary)] cursor-pointer"
                            >
                              {t("commentV2ActionReply", "Reply")}
                            </button>
                          )}

                          {user && !isOwner && (
                            <button
                              type="button"
                              onClick={() => {
                                setReportTarget({ item: c });
                                setReportReason(reportReasons[0]);
                              }}
                              className="opacity-75 hover:opacity-100 hover:text-[var(--status-danger)] cursor-pointer"
                            >
                              {t("commentV2ActionReport", "Report")}
                            </button>
                          )}
                        </div>

                        {/* Collapsible Replies Toggle */}
                        {!c.isLegacyInline && c.repliesCount > 0 && (
                          <button
                            type="button"
                            onClick={() => handleToggleReplies(c)}
                            className="mt-2 inline-flex items-center gap-1.5 text-[11px] font-semibold text-[var(--signal-coral)] hover:underline cursor-pointer"
                          >
                            <span className="inline-block h-px w-3.5 bg-[var(--border-subtle)]" />
                            <span>
                              {repliesOpen
                                ? t("commentV2HideReplies", "Hide replies")
                                : t("commentV2ViewReplies", "View replies ({count})", {
                                    count: String(c.repliesCount),
                                  })}
                            </span>
                          </button>
                        )}

                        {/* Indented Replies Thread */}
                        {repliesOpen && (
                          <div className="mt-2 ml-1 border-l border-[var(--border-subtle)] pl-3 space-y-2.5">
                            {loadingReplies[c.id] ? (
                              <div className="text-[11px] text-[var(--ink-muted)]">
                                {t("loading", "Loading...")}
                              </div>
                            ) : (
                              replies.map((r) => {
                                const rLiked = Boolean(user && r.likes.includes(user.uid));
                                const rOwner = Boolean(user && r.userId === user.uid);
                                return (
                                  <div key={r.id} className="flex items-start gap-2">
                                    <div className="h-5 w-5 rounded-full border border-[var(--border-subtle)] overflow-hidden shrink-0 flex items-center justify-center text-[9px] font-bold bg-[var(--surface-elevated)]">
                                      <SafeImg
                                        src={r.userPic}
                                        alt={r.userName}
                                        className="h-full w-full object-cover"
                                        fallback={r.userName.slice(0, 1).toUpperCase()}
                                      />
                                    </div>
                                    <div className="flex-1 min-w-0">
                                      <div className="flex items-center gap-1.5 text-[11px]">
                                        <span className="font-semibold truncate">
                                          {r.userName}
                                        </span>
                                        {r.userId === authorId && (
                                          <span className="folio-mono rounded bg-[var(--signal-coral)]/15 px-1 py-0.2 text-[8.5px] font-bold text-[var(--signal-coral)]">
                                            {t("commentV2AuthorBadge", "Author")}
                                          </span>
                                        )}
                                        <span className="folio-mono text-[9.5px] text-[var(--ink-muted)]">
                                          {formatRelativeTr(r.createdAt, t, locale)}
                                        </span>
                                        {r.isEdited && (
                                          <span className="folio-mono text-[9px] text-[var(--ink-muted)]">
                                            · {t("messageEdited", "edited")}
                                          </span>
                                        )}
                                      </div>
                                      {editingItem &&
                                      editingItem.parentId === c.id &&
                                      editingItem.item.id === r.id ? (
                                        <div className="mt-1.5 space-y-1.5">
                                          <textarea
                                            value={editingItem.text}
                                            onChange={(e) =>
                                              setEditingItem({
                                                ...editingItem,
                                                text: e.target.value,
                                              })
                                            }
                                            rows={2}
                                            maxLength={MAX_COMMENT_CHARS}
                                            className="w-full rounded-lg border border-[var(--border-subtle)] bg-[var(--surface-elevated)] px-2.5 py-1.5 text-xs focus:border-[var(--signal-coral)] focus:outline-none"
                                          />
                                          <div className="flex justify-end gap-1.5">
                                            <button
                                              type="button"
                                              onClick={() => setEditingItem(null)}
                                              className="rounded-md px-2 py-1 text-[11px] text-[var(--ink-muted)] hover:bg-[var(--surface-elevated)] cursor-pointer"
                                            >
                                              {t("cancel", "Cancel")}
                                            </button>
                                            <button
                                              type="button"
                                              onClick={handleSaveEdit}
                                              className="inline-flex items-center gap-1 rounded-md bg-[var(--signal-coral)] px-2.5 py-1 text-[11px] font-semibold text-white cursor-pointer"
                                            >
                                              <Check className="h-3 w-3" />
                                              <span>{t("save", "Save")}</span>
                                            </button>
                                          </div>
                                        </div>
                                      ) : (
                                        <p className="mt-0.5 text-[12px] leading-snug break-words text-[var(--ink-primary)]">
                                          {r.replyToName && (
                                            <span className="mr-1 font-semibold text-[var(--signal-coral)]">
                                              @{r.replyToName}
                                            </span>
                                          )}
                                          {r.text}
                                        </p>
                                      )}
                                      <div className="mt-1 flex items-center gap-3 text-[10.5px] text-[var(--ink-muted)]">
                                        <button
                                          type="button"
                                          onClick={() => handleToggleLike(r, c.id)}
                                          className={`inline-flex items-center gap-0.5 cursor-pointer ${
                                            rLiked ? "text-[var(--signal-coral)]" : ""
                                          }`}
                                        >
                                          <Heart
                                            className={`h-3 w-3 ${rLiked ? "fill-current" : ""}`}
                                          />
                                          {r.likesCount > 0 && (
                                            <span className="folio-mono">{r.likesCount}</span>
                                          )}
                                        </button>
                                        {user && (
                                          <button
                                            type="button"
                                            onClick={() => {
                                              setReplyTarget(c);
                                              setReplyMention(r.userName);
                                              setLegacyReplyQuote(null);
                                              setLegacyReplyParaIdx(null);
                                              inputRef.current?.focus();
                                            }}
                                            className="hover:text-[var(--ink-primary)] cursor-pointer"
                                          >
                                            {t("commentV2ActionReply", "Reply")}
                                          </button>
                                        )}
                                        {user && rOwner && (
                                          <button
                                            type="button"
                                            onClick={() =>
                                              setEditingItem({
                                                item: r,
                                                parentId: c.id,
                                                text: r.text,
                                              })
                                            }
                                            className="hover:text-[var(--ink-primary)] cursor-pointer"
                                          >
                                            {t("edit", "Edit")}
                                          </button>
                                        )}
                                        {user && !rOwner && (
                                          <button
                                            type="button"
                                            onClick={() => {
                                              setReportTarget({ item: r, parentId: c.id });
                                              setReportReason(reportReasons[0]);
                                            }}
                                            className="hover:text-[var(--status-danger)] cursor-pointer"
                                          >
                                            {t("commentV2ActionReport", "Report")}
                                          </button>
                                        )}
                                        {user && (rOwner || isOwnerOrStaff) && (
                                          <button
                                            type="button"
                                            onClick={() => handleDelete(r, c.id)}
                                            className="hover:text-[var(--status-danger)] cursor-pointer"
                                          >
                                            {t("delete", "Delete")}
                                          </button>
                                        )}
                                      </div>
                                    </div>
                                  </div>
                                );
                              })
                            )}
                            {!loadingReplies[c.id] && repliesHasMore[c.id] && (
                              <button
                                type="button"
                                disabled={loadingMoreReplies[c.id]}
                                onClick={() => handleLoadMoreReplies(c)}
                                className="pt-1 text-[11px] font-semibold text-[var(--signal-coral)] hover:underline disabled:opacity-50 cursor-pointer"
                              >
                                {loadingMoreReplies[c.id]
                                  ? t("loading", "Loading...")
                                  : t("commentV2LoadMoreReplies", "Load more replies")}
                              </button>
                            )}
                          </div>
                        )}
                      </div>
                    </div>
                  </article>
                );
              })}

              {hasMore && (
                <div className="py-3 text-center">
                  <button
                    type="button"
                    disabled={loadingMore}
                    onClick={handleLoadMore}
                    className="text-xs font-semibold text-[var(--signal-coral)] hover:underline disabled:opacity-50 cursor-pointer"
                  >
                    {loadingMore
                      ? t("loading", "Loading...")
                      : t("commentV2LoadMore", "Load older comments")}
                  </button>
                </div>
              )}
            </div>
          )}
        </div>

        {/* Sticky Refined Composer */}
        <div className="border-t border-[var(--border-subtle)] bg-[var(--surface-card)] px-3.5 py-2.5">
          {user ? (
            <form onSubmit={handleSubmit} className="space-y-2">
              {effectiveQuote && (
                <div className="flex items-start justify-between gap-2 rounded-lg border-l-2 border-[var(--signal-coral)] bg-[var(--signal-coral)]/[0.08] px-2.5 py-1.5">
                  <div className="min-w-0">
                    <div className="folio-mono text-[9.5px] font-bold text-[var(--signal-coral)]">
                      {t("commentV2SelectedPassage", "Selected passage")}
                    </div>
                    <p className="text-[11px] italic text-[var(--ink-secondary)] line-clamp-2">
                      “{effectiveQuote}”
                    </p>
                  </div>
                  <button
                    type="button"
                    onClick={() => {
                      setLegacyReplyQuote(null);
                      setLegacyReplyParaIdx(null);
                      onClearInitialQuote();
                    }}
                    className="text-[var(--ink-muted)] hover:text-[var(--ink-primary)] cursor-pointer shrink-0"
                  >
                    <X className="h-3.5 w-3.5" />
                  </button>
                </div>
              )}

              {replyTarget && (
                <div className="flex items-center justify-between gap-2 rounded-md bg-[var(--surface-elevated)] px-2.5 py-1 text-[11px] text-[var(--ink-secondary)]">
                  <span className="inline-flex items-center gap-1 truncate">
                    <CornerDownRight className="h-3 w-3 text-[var(--signal-coral)] shrink-0" />
                    {t("commentV2ReplyingTo", "Replying to {name}", {
                      name: replyMention || replyTarget.userName,
                    })}
                  </span>
                  <button
                    type="button"
                    onClick={() => {
                      setReplyTarget(null);
                      setReplyMention(null);
                    }}
                    className="text-[var(--ink-muted)] hover:text-[var(--ink-primary)] cursor-pointer"
                  >
                    <X className="h-3 w-3" />
                  </button>
                </div>
              )}

              <div className="flex items-end gap-2">
                <textarea
                  ref={inputRef}
                  value={draft}
                  onChange={(e) => setDraft(e.target.value)}
                  onKeyDown={(e) => {
                    if (e.key === "Enter" && !e.shiftKey) {
                      e.preventDefault();
                      handleSubmit(e);
                    }
                  }}
                  rows={1}
                  maxLength={MAX_COMMENT_CHARS}
                  placeholder={
                    replyTarget
                      ? t("commentV2ReplyPlaceholder", "Reply to {name}...", {
                          name: replyMention || replyTarget.userName,
                        })
                      : t("commentV2WritePlaceholder", "Write a comment...")
                  }
                  className="max-h-24 flex-1 resize-none rounded-2xl border border-[var(--border-subtle)] bg-[var(--surface-elevated)] px-3.5 py-2 text-[13px] focus:border-[var(--signal-coral)] focus:outline-none"
                />
                <button
                  type="submit"
                  disabled={!draft.trim() || submitting}
                  className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-[var(--signal-coral)] text-white transition hover:opacity-90 disabled:opacity-40 cursor-pointer"
                >
                  <Send className="h-3.5 w-3.5" />
                </button>
              </div>
            </form>
          ) : (
            <div className="flex items-center justify-between gap-2 py-1">
              <span className="text-xs text-[var(--ink-muted)]">
                {t("loginNeededSubtitle", "You need to log in to perform this action.")}
              </span>
              <Link
                prefetch={false}
                href={`/login?next=${encodeURIComponent(`/read/${storyId}/${chapterId}`)}`}
                className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs"
              >
                {t("login", "Login")}
              </Link>
            </div>
          )}
        </div>

        {/* Compact Report Reason Overlay inside Drawer */}
        {reportTarget && (
          <div className="absolute inset-0 z-30 flex items-end justify-center bg-black/45 p-3">
            <div className="w-full rounded-2xl border border-[var(--border-subtle)] bg-[var(--surface-card)] p-4 shadow-xl space-y-3">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-1.5 text-sm font-bold text-[var(--status-danger)]">
                  <Flag className="h-4 w-4" />
                  <span>{t("commentV2ReportTitle", "Report Comment")}</span>
                </div>
                <button
                  type="button"
                  onClick={() => setReportTarget(null)}
                  className="text-[var(--ink-muted)] cursor-pointer"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>
              <div className="flex flex-wrap gap-1.5">
                {reportReasons.map((reason) => (
                  <button
                    key={reason}
                    type="button"
                    onClick={() => setReportReason(reason)}
                    className={`rounded-full border px-2.5 py-1 text-[11.5px] transition cursor-pointer ${
                      reportReason === reason
                        ? "border-[var(--status-danger)] bg-[var(--status-danger)] text-white font-semibold"
                        : "border-[var(--border-subtle)] text-[var(--ink-secondary)]"
                    }`}
                  >
                    {reason}
                  </button>
                ))}
              </div>
              <textarea
                value={reportNote}
                onChange={(e) => setReportNote(e.target.value)}
                rows={2}
                maxLength={300}
                placeholder={t("reportReason", "Details (optional)...")}
                className="w-full rounded-xl border border-[var(--border-subtle)] bg-[var(--surface-elevated)] p-2.5 text-xs focus:outline-none"
              />
              <button
                type="button"
                disabled={sendingReport}
                onClick={handleSubmitReport}
                className="w-full rounded-xl bg-[var(--status-danger)] py-2 text-xs font-bold text-white disabled:opacity-50 cursor-pointer"
              >
                {sendingReport
                  ? t("loading", "Loading...")
                  : t("commentV2ActionReport", "Report")}
              </button>
            </div>
          </div>
        )}
      </aside>
    </div>
  );
}
