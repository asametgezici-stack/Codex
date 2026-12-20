"use client";

import React, { Suspense, useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import {
  addDoc,
  collection,
  deleteDoc,
  deleteField,
  doc,
  getDoc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
  where,
  writeBatch,
} from "firebase/firestore";
import {
  ArrowRight,
  BookMarked,
  BookOpen,
  CheckCircle2,
  Flame,
  GitBranch,
  Headphones,
  History,
  ListMusic,
  Plus,
  RefreshCw,
  Search,
  Sparkles,
  Trash2,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import {
  formatRelativeTr,
  getStoryHref,
  sanitizeCoverUrl,
} from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import {
  getAuthorNameDisplay,
  getStoryTitleDisplay,
} from "@/lib/i18n/helpers";

type LibraryTab = "library" | "history" | "lists" | "codys";
type FormatFilter = "all" | "in_progress" | "completed" | "audio" | "interactive";
type SortMode = "recent" | "added" | "title";

interface LibraryEntry {
  storyId: string;
  title: string;
  authorName: string;
  coverUrl: string;
  storyFormat: string;
  hasAudio: boolean;
  isAudioLast: boolean;
  lastChapterId?: string;
  lastChapterTitle?: string;
  lastChapterIndex?: number;
  readChaptersCount: number;
  totalChapters: number;
  lastReadMs: number;
  addedAtMs: number;
  isSaved: boolean;
  hasHistory: boolean;
}

interface SavedTeaserEntry {
  id: string;
  storyId: string;
  storyTitle: string;
  authorName: string;
  coverUrl: string;
  gradientColors: string[];
  quoteText: string;
  savedAtMs: number;
}

interface ReadingListEntry {
  id: string;
  title: string;
  description: string;
  storyIds: string[];
  isPublic: boolean;
  coverUrl: string;
}

function LibraryInner() {
  const router = useRouter();
  const sp = useSearchParams();
  const rawTab = sp.get("tab");
  const tab: LibraryTab =
    rawTab === "history"
      ? "history"
      : rawTab === "codys"
        ? "codys"
        : rawTab === "lists"
          ? "lists"
          : "library";

  const { user, profile, loading, setSavedStoryLocal } = useAuth();
  const { t, locale } = useI18n();

  const [items, setItems] = useState<LibraryEntry[]>([]);
  const [savedTeasers, setSavedTeasers] = useState<SavedTeaserEntry[]>([]);
  const [readingLists, setReadingLists] = useState<ReadingListEntry[]>([]);
  const [loadedUid, setLoadedUid] = useState<string | null>(null);
  const [teasersLoadedUid, setTeasersLoadedUid] = useState<string | null>(null);
  const [listsLoadedUid, setListsLoadedUid] = useState<string | null>(null);
  const [fetchError, setFetchError] = useState(false);

  const [searchTerm, setSearchTerm] = useState("");
  const [filterMode, setFilterMode] = useState<FormatFilter>("all");
  const [sortMode, setSortMode] = useState<SortMode>(
    tab === "history" ? "recent" : "added"
  );
  const [busyId, setBusyId] = useState<string | null>(null);
  const [confirmClearHistory, setConfirmClearHistory] = useState(false);
  const [clearingHistory, setClearingHistory] = useState(false);
  const [confirmRemoveTarget, setConfirmRemoveTarget] = useState<{
    storyId: string;
    title: string;
    mode: "library" | "history";
  } | null>(null);
  const [createListOpen, setCreateListOpen] = useState(false);
  const [newListTitle, setNewListTitle] = useState("");
  const [newListPublic, setNewListPublic] = useState(true);
  const [creatingList, setCreatingList] = useState(false);

  const loadLibrary = useCallback(async () => {
    if (!user) return;
    setFetchError(false);
    try {
      const snap = await getDocs(
        query(collection(db, "users", user.uid, "library"), limit(80))
      );

      // Zero N+1 for denormalized entries; hydrate only legacy entries missing title (capped at 15)
      let legacyHydrations = 0;
      const rows = await Promise.all(
        snap.docs.map(async (libDoc) => {
          const d = libDoc.data() as Record<string, unknown>;
          const storyId = String(d.storyId || libDoc.id);
          const addedAtMs =
            (d.addedAt as { toMillis?: () => number } | undefined)?.toMillis?.() ?? 0;
          const lastReadMs =
            (d.lastReadAt as { toMillis?: () => number } | undefined)?.toMillis?.() ??
            (d.updatedAt as { toMillis?: () => number } | undefined)?.toMillis?.() ??
            0;
          const readChaptersArr = Array.isArray(d.readChapters) ? d.readChapters : [];
          const isSaved =
            d.isSaved === true || (d.isSaved !== false && addedAtMs > 0);
          const hasHistory = Boolean(
            d.lastChapterId || lastReadMs > 0 || readChaptersArr.length > 0
          );
          if (!isSaved && !hasHistory) return null;

          let title = String(d.title || "").trim();
          let authorName = String(d.authorName || "").trim();
          let coverUrl = sanitizeCoverUrl(d.coverUrl);
          let storyFormat = String(d.storyFormat || "standard");
          let hasAudio = d.hasAudio === true || d.isAudioLast === true || storyFormat === "audio";
          let totalChapters = Math.max(
            1,
            Number(d.totalChapters || readChaptersArr.length || 1)
          );

          if (!title && legacyHydrations < 15) {
            legacyHydrations++;
            try {
              const sSnap = await getDoc(doc(db, "stories", storyId));
              if (!sSnap.exists()) return null;
              const sd = sSnap.data() as Record<string, unknown>;
              if (sd.isPublished === false || sd.moderationHidden === true) return null;
              const stats = (sd.stats as Record<string, unknown>) || {};
              title = String(sd.title || "");
              authorName = String(sd.authorName || "");
              coverUrl = sanitizeCoverUrl(sd.coverUrl);
              storyFormat = String(sd.storyFormat || storyFormat);
              hasAudio = hasAudio || sd.hasAudio === true || storyFormat === "audio";
              totalChapters = Math.max(
                1,
                Number(stats.chapters || sd.chapterCount || totalChapters)
              );
            } catch {
              // keep fallback fields
            }
          }

          return {
            storyId,
            title,
            authorName,
            coverUrl,
            storyFormat,
            hasAudio,
            isAudioLast: d.isAudioLast === true,
            lastChapterId: d.lastChapterId ? String(d.lastChapterId) : undefined,
            lastChapterTitle: d.lastChapterTitle
              ? String(d.lastChapterTitle)
              : undefined,
            lastChapterIndex:
              typeof d.lastChapterIndex === "number"
                ? d.lastChapterIndex
                : undefined,
            readChaptersCount: readChaptersArr.length,
            totalChapters,
            lastReadMs,
            addedAtMs,
            isSaved,
            hasHistory,
          } as LibraryEntry;
        })
      );

      setItems(rows.filter((x): x is LibraryEntry => Boolean(x)));
      setLoadedUid(user.uid);
    } catch {
      setFetchError(true);
      setLoadedUid(user.uid);
    }
  }, [user]);

  useEffect(() => {
    if (loading || !user || loadedUid === user.uid) return;
    loadLibrary();
  }, [user, loading, loadedUid, loadLibrary]);

  // Lazy load Saved Cody's ONLY when Codys tab is active
  useEffect(() => {
    if (loading || !user || tab !== "codys" || teasersLoadedUid === user.uid) return;
    let cancelled = false;
    getDocs(
      query(
        collection(db, "users", user.uid, "saved_teasers"),
        orderBy("savedAt", "desc"),
        limit(60)
      )
    )
      .catch(() =>
        getDocs(query(collection(db, "users", user.uid, "saved_teasers"), limit(60)))
      )
      .then((snap) => {
        if (cancelled) return;
        setSavedTeasers(
          snap.docs.map((td) => {
            const d = td.data() as Record<string, unknown>;
            return {
              id: td.id,
              storyId: String(d.storyId || ""),
              storyTitle: String(d.storyTitle || ""),
              authorName: String(d.authorName || ""),
              coverUrl: sanitizeCoverUrl(d.backgroundImageUrl || d.coverUrl),
              gradientColors: Array.isArray(d.gradientColors)
                ? d.gradientColors.map((c) => String(c))
                : [],
              quoteText: String(d.teaserText || d.quoteText || d.text || ""),
              savedAtMs:
                (d.savedAt as { toMillis?: () => number } | undefined)?.toMillis?.() ??
                0,
            };
          })
        );
        setTeasersLoadedUid(user.uid);
      })
      .catch(() => {
        if (!cancelled) setTeasersLoadedUid(user.uid);
      });
    return () => {
      cancelled = true;
    };
  }, [user, loading, tab, teasersLoadedUid]);

  // Lazy load Reading Lists ONLY when Lists tab is active
  useEffect(() => {
    if (loading || !user || tab !== "lists" || listsLoadedUid === user.uid) return;
    let cancelled = false;
    getDocs(
      query(
        collection(db, "reading_lists"),
        where("creatorId", "==", user.uid),
        limit(40)
      )
    )
      .then((snap) => {
        if (cancelled) return;
        setReadingLists(
          snap.docs.map((d) => {
            const data = d.data() as Record<string, unknown>;
            return {
              id: d.id,
              title: String(data.title || ""),
              description: String(data.description || ""),
              storyIds: Array.isArray(data.storyIds)
                ? data.storyIds.map((x) => String(x))
                : [],
              isPublic: data.isPublic !== false,
              coverUrl: sanitizeCoverUrl(data.coverUrl),
            };
          })
        );
        setListsLoadedUid(user.uid);
      })
      .catch(() => {
        if (!cancelled) setListsLoadedUid(user.uid);
      });
    return () => {
      cancelled = true;
    };
  }, [user, loading, tab, listsLoadedUid]);

  const computeProgress = (entry: LibraryEntry) => {
    const readCnt = Math.max(
      entry.readChaptersCount,
      entry.lastChapterIndex != null ? entry.lastChapterIndex + 1 : 0
    );
    if (!entry.hasHistory || readCnt <= 0) return 0;
    return Math.min(100, Math.round((readCnt / Math.max(1, entry.totalChapters)) * 100));
  };

  const savedCount = useMemo(() => items.filter((i) => i.isSaved).length, [items]);
  const historyItems = useMemo(
    () =>
      items
        .filter((i) => i.hasHistory)
        .sort((a, b) => b.lastReadMs - a.lastReadMs),
    [items]
  );
  const completedCount = useMemo(
    () => items.filter((i) => computeProgress(i) >= 100).length,
    [items]
  );
  const inProgressCount = useMemo(
    () =>
      items.filter((i) => {
        const p = computeProgress(i);
        return p > 0 && p < 100;
      }).length,
    [items]
  );
  const lastReadHero = historyItems[0] || null;

  const queryFold = searchTerm.trim().toLowerCase();

  const visibleItems = useMemo(() => {
    const base = tab === "history" ? historyItems : items.filter((i) => i.isSaved);
    const filtered = base.filter((i) => {
      if (queryFold) {
        const hit =
          i.title.toLowerCase().includes(queryFold) ||
          i.authorName.toLowerCase().includes(queryFold);
        if (!hit) return false;
      }
      if (filterMode === "in_progress") {
        const p = computeProgress(i);
        return p > 0 && p < 100;
      }
      if (filterMode === "completed") return computeProgress(i) >= 100;
      if (filterMode === "audio") return i.hasAudio || i.storyFormat === "audio";
      if (filterMode === "interactive") return i.storyFormat === "interactive";
      return true;
    });

    return [...filtered].sort((a, b) => {
      if (sortMode === "title") return a.title.localeCompare(b.title);
      if (sortMode === "added") return b.addedAtMs - a.addedAtMs;
      return b.lastReadMs - a.lastReadMs;
    });
  }, [tab, historyItems, items, queryFold, filterMode, sortMode]);

  const groupedHistory = useMemo(() => {
    if (tab !== "history") return [];
    const now = Date.now();
    const dayMs = 24 * 60 * 60 * 1000;
    const today: LibraryEntry[] = [];
    const week: LibraryEntry[] = [];
    const earlier: LibraryEntry[] = [];
    for (const entry of visibleItems) {
      const diff = now - entry.lastReadMs;
      if (entry.lastReadMs > 0 && diff < dayMs) today.push(entry);
      else if (entry.lastReadMs > 0 && diff < 7 * dayMs) week.push(entry);
      else earlier.push(entry);
    }
    const groups: Array<{ label: string; entries: LibraryEntry[] }> = [];
    if (today.length)
      groups.push({ label: t("libraryV2GroupToday", "TODAY"), entries: today });
    if (week.length)
      groups.push({
        label: t("libraryV2GroupThisWeek", "THIS WEEK"),
        entries: week,
      });
    if (earlier.length)
      groups.push({
        label: t("libraryV2GroupEarlier", "EARLIER"),
        entries: earlier,
      });
    return groups;
  }, [tab, visibleItems, t]);

  const visibleTeasers = useMemo(
    () =>
      savedTeasers.filter((ts) =>
        !queryFold
          ? true
          : ts.storyTitle.toLowerCase().includes(queryFold) ||
            ts.quoteText.toLowerCase().includes(queryFold) ||
            ts.authorName.toLowerCase().includes(queryFold)
      ),
    [savedTeasers, queryFold]
  );

  const handleRemove = async (storyId: string, mode: "library" | "history") => {
    if (!user || busyId) return;
    const entry = items.find((item) => item.storyId === storyId);
    if (!entry) return;
    setBusyId(storyId);

    const prevItems = items;
    const ref = doc(db, "users", user.uid, "library", storyId);
    try {
      if (mode === "history") {
        // Clear ALL history fields (including readChapters & audio flags -> eliminates Zombie History bug!)
        if (entry.isSaved) {
          setItems((prev) =>
            prev.map((x) =>
              x.storyId === storyId
                ? {
                    ...x,
                    hasHistory: false,
                    lastChapterId: undefined,
                    lastChapterTitle: undefined,
                    lastChapterIndex: undefined,
                    readChaptersCount: 0,
                    lastReadMs: 0,
                    isAudioLast: false,
                  }
                : x
            )
          );
          await updateDoc(ref, {
            lastChapterId: deleteField(),
            lastChapterTitle: deleteField(),
            lastChapterIndex: deleteField(),
            lastReadAt: deleteField(),
            updatedAt: deleteField(),
            readChapters: deleteField(),
            isAudioLast: deleteField(),
            lastAudioPositionMs: deleteField(),
          });
        } else {
          setItems((prev) => prev.filter((x) => x.storyId !== storyId));
          await deleteDoc(ref);
        }
      } else {
        setSavedStoryLocal(storyId, false);
        if (entry.hasHistory) {
          setItems((prev) =>
            prev.map((x) =>
              x.storyId === storyId ? { ...x, isSaved: false, addedAtMs: 0 } : x
            )
          );
          await updateDoc(ref, {
            isSaved: false,
            addedAt: deleteField(),
          });
        } else {
          setItems((prev) => prev.filter((x) => x.storyId !== storyId));
          await deleteDoc(ref);
        }
        updateDoc(doc(db, "users", user.uid), {
          "stats.library_count": increment(-1),
        }).catch(() => {});
      }
    } catch {
      setItems(prevItems);
      if (mode === "library") setSavedStoryLocal(storyId, true);
    } finally {
      setBusyId(null);
    }
  };

  const handleClearAllHistory = async () => {
    if (!user || clearingHistory) return;
    setClearingHistory(true);
    try {
      const batch = writeBatch(db);
      for (const entry of historyItems.slice(0, 450)) {
        const ref = doc(db, "users", user.uid, "library", entry.storyId);
        if (entry.isSaved) {
          batch.update(ref, {
            lastChapterId: deleteField(),
            lastChapterTitle: deleteField(),
            lastChapterIndex: deleteField(),
            lastReadAt: deleteField(),
            updatedAt: deleteField(),
            readChapters: deleteField(),
            isAudioLast: deleteField(),
            lastAudioPositionMs: deleteField(),
          });
        } else {
          batch.delete(ref);
        }
      }
      await batch.commit();
      setItems((prev) =>
        prev
          .filter((x) => x.isSaved)
          .map((x) => ({
            ...x,
            hasHistory: false,
            lastChapterId: undefined,
            lastChapterTitle: undefined,
            lastChapterIndex: undefined,
            readChaptersCount: 0,
            lastReadMs: 0,
            isAudioLast: false,
          }))
      );
      setConfirmClearHistory(false);
    } finally {
      setClearingHistory(false);
    }
  };

  const handleRemoveTeaser = async (teaserId: string) => {
    if (!user || busyId) return;
    setBusyId(teaserId);
    const prev = savedTeasers;
    setSavedTeasers((p) => p.filter((tItem) => tItem.id !== teaserId));
    try {
      await deleteDoc(doc(db, "users", user.uid, "saved_teasers", teaserId));
    } catch {
      setSavedTeasers(prev);
    } finally {
      setBusyId(null);
    }
  };

  const handleCreateReadingList = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || creatingList || !newListTitle.trim()) return;
    setCreatingList(true);
    try {
      const ref = await addDoc(collection(db, "reading_lists"), {
        creatorId: user.uid,
        creatorName: profile?.name || user.displayName || "Codex",
        title: newListTitle.trim().slice(0, 80),
        description: "",
        storyIds: [],
        isPublic: newListPublic,
        createdAt: serverTimestamp(),
      });
      setReadingLists((prev) => [
        {
          id: ref.id,
          title: newListTitle.trim().slice(0, 80),
          description: "",
          storyIds: [],
          isPublic: newListPublic,
          coverUrl: "",
        },
        ...prev,
      ]);
      setNewListTitle("");
      setCreateListOpen(false);
    } finally {
      setCreatingList(false);
    }
  };

  const isLoadingScreen = loading || Boolean(user && loadedUid !== user.uid);
  const nextLoginPath = encodeURIComponent(
    tab === "library" ? "/library" : `/library?tab=${tab}`
  );

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[1320px] px-4 py-14 sm:px-6 lg:px-8">
        <div className="folio-bento p-10 text-center space-y-4 max-w-lg mx-auto">
          <BookMarked className="mx-auto h-10 w-10 text-coral" />
          <h1 className="folio-display text-2xl font-bold">
            {t("myLibrary", "My Library")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webLibraryLoginPrompt",
              "Sign in to sync your saved stories, reading lists, and reading progress across all devices."
            )}
          </p>
          <Link
            prefetch={false}
            href={`/login?next=${nextLoginPath}`}
            className="folio-btn folio-btn-coral"
          >
            {t("login", "Login")}
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-7 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Literary Reader Desk Hero */}
      <section className="rounded-[24px] border border-[#F97316]/30 bg-gradient-to-br from-[#0E1017] via-[#131722] to-[#1E1512] p-6 sm:p-7 text-[#FAF7F2] shadow-lg space-y-5">
        <div className="flex flex-wrap items-start justify-between gap-4">
          <div className="space-y-1.5">
            <span className="inline-flex items-center gap-1.5 rounded-full border border-[#F97316]/40 bg-[#F97316]/15 px-3 py-0.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-[#F97316]">
              <BookMarked className="h-3 w-3" />
              {t("libraryV2ReaderDeskBadge", "READER DESK")}
            </span>
            {Number((profile as unknown as Record<string, unknown> | null)?.readingStreak || 0) > 0 && (
              <span className="ml-2 inline-flex items-center gap-1 rounded-full border border-amber-400/35 bg-amber-400/15 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-amber-300">
                <Flame className="h-3 w-3" />
                {Number((profile as unknown as Record<string, unknown> | null)?.readingStreak || 0)}
              </span>
            )}
            <h1 className="folio-display text-2xl sm:text-3xl font-bold">
              {tab === "history"
                ? t("readingHistory", "Reading History")
                : tab === "codys"
                  ? t("libraryV2TabCodys", "Cody’s")
                  : tab === "lists"
                    ? t("libraryV2TabLists", "Lists")
                    : t("myLibrary", "My Library")}
            </h1>
          </div>

          {/* Zero-Extra-Read Reader Telemetry */}
          <div className="flex flex-wrap items-center gap-2.5">
            {[
              {
                label: t("libraryV2StatSaved", "Saved"),
                val: savedCount,
                accent: "text-[#F97316]",
              },
              {
                label: t("libraryV2StatInProgress", "In Progress"),
                val: inProgressCount,
                accent: "text-[#3FA7B8]",
              },
              {
                label: t("libraryV2StatCompleted", "Completed"),
                val: completedCount,
                accent: "text-emerald-400",
              },
            ].map((s) => (
              <div
                key={s.label}
                className="rounded-[14px] border border-white/10 bg-white/[0.05] px-3.5 py-2 min-w-[84px]"
              >
                <div className={`folio-mono text-lg font-bold leading-none ${s.accent}`}>
                  {s.val}
                </div>
                <div className="text-[10px] uppercase tracking-wider text-[#FAF7F2]/60 mt-1">
                  {s.label}
                </div>
              </div>
            ))}
          </div>
        </div>

        {/* Resume Last Read Spotlight */}
        {lastReadHero && !isLoadingScreen && (
          <div className="rounded-[18px] border border-white/12 bg-white/[0.05] p-4 flex flex-wrap sm:flex-nowrap items-center gap-4">
            <Link
              prefetch={false}
              href={getStoryHref({
                id: lastReadHero.storyId,
              })}
              className="relative h-24 w-16 shrink-0 rounded-[10px] overflow-hidden border border-white/15 shadow-md"
            >
              <SafeImg
                src={lastReadHero.coverUrl}
                alt={getStoryTitleDisplay(lastReadHero.title, t)}
                className="h-full w-full object-cover"
                fallback={
                  <div className="h-full w-full flex items-center justify-center bg-white/10">
                    <BookOpen className="h-5 w-5 text-white/60" />
                  </div>
                }
              />
            </Link>
            <div className="min-w-0 flex-1 space-y-1.5">
              <div className="flex flex-wrap items-center gap-2">
                <span className="folio-mono text-[10px] font-bold uppercase tracking-wider text-[#F97316]">
                  {lastReadHero.isAudioLast
                    ? t("libraryV2ResumeAudio", "Resume Audio")
                    : t("libraryV2ResumeReading", "Resume Reading")}
                </span>
                {lastReadHero.lastReadMs > 0 && (
                  <span className="folio-mono text-[10px] text-[#FAF7F2]/55">
                    · {formatRelativeTr(new Date(lastReadHero.lastReadMs).toISOString(), t, locale)}
                  </span>
                )}
              </div>
              <div className="folio-display text-lg font-bold truncate">
                {getStoryTitleDisplay(lastReadHero.title, t)}
              </div>
              <div className="text-xs text-[#FAF7F2]/70 truncate">
                {lastReadHero.lastChapterTitle ||
                  getAuthorNameDisplay(lastReadHero.authorName, t)}
              </div>
              <div className="flex items-center gap-3 pt-1">
                <div className="h-1.5 flex-1 max-w-xs rounded-full bg-white/15 overflow-hidden">
                  <div
                    className={`h-full rounded-full ${
                      lastReadHero.isAudioLast ? "bg-[#3FA7B8]" : "bg-[#F97316]"
                    }`}
                    style={{ width: `${computeProgress(lastReadHero)}%` }}
                  />
                </div>
                <span className="folio-mono text-[11px] font-bold text-[#FAF7F2]/80">
                  {computeProgress(lastReadHero)}%
                </span>
              </div>
            </div>
            <Link
              prefetch={false}
              href={
                lastReadHero.lastChapterId
                  ? `/read/${lastReadHero.storyId}/${lastReadHero.lastChapterId}`
                  : getStoryHref({
                      id: lastReadHero.storyId,
                    })
              }
              className={`shrink-0 inline-flex items-center gap-1.5 rounded-[12px] px-4 py-2.5 text-xs font-bold text-white transition-transform hover:-translate-y-0.5 ${
                lastReadHero.isAudioLast
                  ? "bg-[#0E4D64] hover:bg-[#13607D]"
                  : "bg-[#F97316] hover:bg-[#EA580C]"
              }`}
            >
              {lastReadHero.isAudioLast ? (
                <Headphones className="h-3.5 w-3.5" />
              ) : (
                <ArrowRight className="h-3.5 w-3.5" />
              )}
              <span>
                {lastReadHero.isAudioLast
                  ? t("libraryV2ResumeAudio", "Resume Audio")
                  : t("libraryV2ResumeReading", "Resume Reading")}
              </span>
            </Link>
          </div>
        )}

        {/* Unified 4-Tab Segmented Bar */}
        <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
          <div className="flex flex-wrap items-center gap-2">
            {(
              [
                [
                  "library",
                  t("libraryV2TabSaved", "Saved"),
                  savedCount,
                  BookMarked,
                  "/library",
                ],
                [
                  "history",
                  t("libraryV2TabHistory", "History"),
                  historyItems.length,
                  History,
                  "/library?tab=history",
                ],
                [
                  "lists",
                  t("libraryV2TabLists", "Lists"),
                  listsLoadedUid ? readingLists.length : null,
                  ListMusic,
                  "/library?tab=lists",
                ],
                [
                  "codys",
                  t("libraryV2TabCodys", "Cody’s"),
                  teasersLoadedUid ? savedTeasers.length : null,
                  Flame,
                  "/library?tab=codys",
                ],
              ] as const
            ).map(([id, label, count, Icon, href]) => {
              const active = tab === id;
              return (
                <button
                  key={id}
                  type="button"
                  onClick={() => {
                    if (id === "history") setSortMode("recent");
                    else if (id === "library") setSortMode("added");
                    router.replace(href, { scroll: false });
                  }}
                  className={`inline-flex items-center gap-1.5 rounded-[12px] px-3.5 py-2 text-xs font-bold transition-colors cursor-pointer ${
                    active
                      ? "bg-[#F97316] text-white shadow-sm"
                      : "bg-white/[0.07] text-[#FAF7F2]/80 hover:bg-white/[0.13]"
                  }`}
                >
                  <Icon className="h-3.5 w-3.5" />
                  <span>{label}</span>
                  {count !== null && (
                    <span
                      className={`rounded-full px-1.5 py-0.5 folio-mono text-[10px] ${
                        active ? "bg-black/20 text-white" : "bg-white/10 text-[#FAF7F2]/75"
                      }`}
                    >
                      {count}
                    </span>
                  )}
                </button>
              );
            })}
          </div>

          {tab === "history" && historyItems.length > 0 && (
            <button
              type="button"
              onClick={() => setConfirmClearHistory(true)}
              className="inline-flex items-center gap-1.5 rounded-[10px] border border-rose-500/35 bg-rose-500/10 px-3 py-1.5 text-xs font-bold text-rose-300 hover:bg-rose-500/20 cursor-pointer"
            >
              <Trash2 className="h-3.5 w-3.5" />
              <span>{t("libraryV2ClearHistoryTitle", "Clear Reading History")}</span>
            </button>
          )}
          {tab === "lists" && (
            <button
              type="button"
              onClick={() => setCreateListOpen(true)}
              className="inline-flex items-center gap-1.5 rounded-[10px] bg-[#F97316] px-3 py-1.5 text-xs font-bold text-white hover:bg-[#EA580C] cursor-pointer"
            >
              <Plus className="h-3.5 w-3.5" />
              <span>{t("createReadingList", "New List")}</span>
            </button>
          )}
        </div>
      </section>

      {/* Search + Filter Chips + Sort Rail */}
      {(tab === "library" || tab === "history" || tab === "codys") && (
        <div className="folio-bento p-3.5 flex flex-wrap items-center gap-3">
          <div className="relative flex-1 min-w-[220px]">
            <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
            <input
              type="search"
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              placeholder={t("searchHint", "Search title or author...")}
              className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none"
            />
          </div>

          {tab !== "codys" && (
            <>
              <div className="flex flex-wrap items-center gap-1.5">
                {(
                  [
                    ["all", t("libraryV2FilterAll", "All")],
                    ["in_progress", t("libraryV2StatInProgress", "In Progress")],
                    ["completed", t("libraryV2StatCompleted", "Completed")],
                    ["audio", t("libraryV2FilterAudio", "Audio")],
                    ["interactive", t("libraryV2FilterInteractive", "Interactive")],
                  ] as Array<[FormatFilter, string]>
                ).map(([fId, fLabel]) => (
                  <button
                    key={fId}
                    type="button"
                    onClick={() => setFilterMode(fId)}
                    className={`rounded-full px-3 py-1 text-xs font-semibold border transition-colors cursor-pointer ${
                      filterMode === fId
                        ? "border-coral bg-[var(--signal-coral)]/15 text-coral"
                        : "border-border-subtle bg-elevated/60 text-ink-secondary hover:border-coral/40"
                    }`}
                  >
                    {fLabel}
                  </button>
                ))}
              </div>

              <select
                value={sortMode}
                onChange={(e) => setSortMode(e.target.value as SortMode)}
                className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs font-semibold text-ink-primary"
              >
                <option value="recent">{t("libraryV2SortRecent", "Recently Read")}</option>
                <option value="added">{t("libraryV2SortAdded", "Recently Added")}</option>
                <option value="title">{t("libraryV2SortTitle", "Title A–Z")}</option>
              </select>
            </>
          )}
        </div>
      )}

      {/* Error State with Retry */}
      {fetchError && (
        <div className="folio-bento p-8 text-center space-y-3 border-[var(--status-danger)]/40">
          <p className="text-sm text-ink-secondary">
            {t("webLoadError", "Could not load your library. Please try again.")}
          </p>
          <button
            type="button"
            onClick={() => loadLibrary()}
            className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs inline-flex items-center gap-1.5"
          >
            <RefreshCw className="h-3.5 w-3.5" />
            <span>{t("retry", "Retry")}</span>
          </button>
        </div>
      )}

      {/* Content Area */}
      {isLoadingScreen ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {Array.from({ length: 6 }).map((_, idx) => (
            <div key={idx} className="folio-bento p-4 flex gap-3.5 animate-pulse">
              <div className="h-28 w-20 rounded-[12px] bg-elevated shrink-0" />
              <div className="flex-1 space-y-2.5 py-1">
                <div className="h-4 w-3/4 rounded bg-elevated" />
                <div className="h-3 w-1/2 rounded bg-elevated" />
                <div className="h-2 w-full rounded bg-elevated mt-4" />
              </div>
            </div>
          ))}
        </div>
      ) : tab === "codys" ? (
        visibleTeasers.length === 0 ? (
          <div className="folio-bento p-12 text-center space-y-4">
            <Flame className="mx-auto h-10 w-10 text-coral opacity-70" />
            <h2 className="folio-display text-xl font-bold">
              {t("noSavedTeasers", "No saved Cody’s yet")}
            </h2>
            <Link prefetch={false} href="/codys" className="folio-btn folio-btn-coral">
              {t("codyTitle", "Cody’s")}
            </Link>
          </div>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {visibleTeasers.map((ts) => {
              const grad =
                ts.gradientColors.length >= 2
                  ? `linear-gradient(135deg, ${ts.gradientColors[0]}, ${ts.gradientColors[1]})`
                  : undefined;
              return (
                <article
                  key={ts.id}
                  className="rounded-[20px] border border-border-subtle overflow-hidden flex flex-col justify-between shadow-sm"
                  style={
                    grad
                      ? { background: grad }
                      : { background: "linear-gradient(135deg, #0E1017, #1F1720)" }
                  }
                >
                  <div className="p-5 space-y-3 text-[#FAF7F2]">
                    <div className="flex items-start justify-between gap-2">
                      <span className="inline-flex items-center gap-1 rounded-full bg-black/30 px-2.5 py-0.5 folio-mono text-[10px] font-bold">
                        <Sparkles className="h-3 w-3 text-[#F97316]" /> CODY’S
                      </span>
                      <button
                        type="button"
                        disabled={busyId === ts.id}
                        onClick={() => handleRemoveTeaser(ts.id)}
                        aria-label={t("remove", "Remove")}
                        className="rounded-lg bg-black/30 p-1.5 text-white/75 hover:text-rose-400 cursor-pointer"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
                    </div>
                    <p className="font-serif italic text-base leading-relaxed line-clamp-5">
                      “{ts.quoteText}”
                    </p>
                  </div>
                  <div className="px-5 py-3 bg-black/35 border-t border-white/10 flex items-center justify-between gap-3 text-[#FAF7F2]">
                    <div className="min-w-0">
                      <div className="text-xs font-bold truncate">
                        {getStoryTitleDisplay(ts.storyTitle, t)}
                      </div>
                      <div className="text-[11px] text-white/65 truncate">
                        {getAuthorNameDisplay(ts.authorName, t)}
                      </div>
                    </div>
                    {ts.storyId && (
                      <Link
                        prefetch={false}
                        href={getStoryHref({ id: ts.storyId })}
                        className="shrink-0 inline-flex items-center gap-1 rounded-[10px] bg-[#F97316] px-3 py-1.5 text-xs font-bold text-white"
                      >
                        <span>{t("read", "Read")}</span>
                        <ArrowRight className="h-3 w-3" />
                      </Link>
                    )}
                  </div>
                </article>
              );
            })}
          </div>
        )
      ) : tab === "lists" ? (
        readingLists.length === 0 ? (
          <div className="folio-bento p-12 text-center space-y-4">
            <ListMusic className="mx-auto h-10 w-10 text-coral opacity-70" />
            <h2 className="folio-display text-xl font-bold">
              {t("libraryV2TabLists", "Lists")}
            </h2>
            <button
              type="button"
              onClick={() => setCreateListOpen(true)}
              className="folio-btn folio-btn-coral"
            >
              <Plus className="h-4 w-4" />
              <span>{t("createReadingList", "New List")}</span>
            </button>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            {readingLists.map((lst) => (
              <Link
                prefetch={false}
                key={lst.id}
                href={`/playlist/${lst.id}`}
                className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-3"
              >
                <div className="min-w-0 space-y-1">
                  <div className="folio-display text-base font-bold truncate">
                    {lst.title}
                  </div>
                  <div className="folio-mono text-[11px] text-ink-muted">
                    {lst.storyIds.length} ·{" "}
                    {lst.isPublic
                      ? t("publicList", "Public")
                      : t("privateList", "Private")}
                  </div>
                </div>
                <ArrowRight className="h-4 w-4 text-coral shrink-0" />
              </Link>
            ))}
          </div>
        )
      ) : visibleItems.length === 0 ? (
        <div className="folio-bento p-12 text-center space-y-4">
          <BookOpen className="mx-auto h-10 w-10 text-ink-muted opacity-60" />
          <h2 className="folio-display text-xl font-bold">
            {searchTerm.trim() || filterMode !== "all"
              ? t("libraryV2NoSearchMatch", "No matching stories found in your library.")
              : tab === "history"
                ? t("noReadingHistory", "No reading history yet")
                : t("webLibraryEmptyTitle", "Your library is still empty")}
          </h2>
          {searchTerm.trim() || filterMode !== "all" ? (
            <button
              type="button"
              onClick={() => {
                setSearchTerm("");
                setFilterMode("all");
              }}
              className="folio-btn folio-btn-outline"
            >
              {t("libraryV2ResetFilters", "Reset Filters")}
            </button>
          ) : (
            <Link prefetch={false} href="/explore" className="folio-btn folio-btn-coral">
              {t("webExploreStoriesCta", "Explore Stories")}
            </Link>
          )}
        </div>
      ) : tab === "history" ? (
        /* Chronological Grouped Reading History */
        <div className="space-y-6">
          {groupedHistory.map((group) => (
            <div key={group.label} className="space-y-3">
              <div className="flex items-center gap-3">
                <span className="folio-mono text-[11px] font-bold uppercase tracking-widest text-coral">
                  {group.label}
                </span>
                <div className="h-px flex-1 bg-border-subtle" />
              </div>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-3.5">
                {group.entries.map((entry) => {
                  const pct = computeProgress(entry);
                  const resumeHref = entry.lastChapterId
                    ? `/read/${entry.storyId}/${entry.lastChapterId}`
                    : getStoryHref({ id: entry.storyId });
                  return (
                    <article
                      key={entry.storyId}
                      className="folio-bento p-4 flex gap-4 items-center"
                    >
                      <Link
                        prefetch={false}
                        href={getStoryHref({ id: entry.storyId })}
                        className="relative h-28 w-20 shrink-0 rounded-[12px] overflow-hidden border border-border-subtle bg-elevated"
                      >
                        <SafeImg
                          src={entry.coverUrl}
                          alt={getStoryTitleDisplay(entry.title, t)}
                          className="h-full w-full object-cover"
                        />
                        {entry.storyFormat === "interactive" && (
                          <span className="absolute top-1 left-1 rounded bg-black/75 px-1 py-0.5 text-[9px] text-[#F97316]">
                            <GitBranch className="h-2.5 w-2.5" />
                          </span>
                        )}
                        {(entry.hasAudio || entry.isAudioLast) && (
                          <span className="absolute top-1 right-1 rounded bg-[#0E4D64]/90 px-1 py-0.5 text-[9px] text-white">
                            <Headphones className="h-2.5 w-2.5" />
                          </span>
                        )}
                      </Link>
                      <div className="min-w-0 flex-1 space-y-1.5">
                        <div className="flex items-start justify-between gap-2">
                          <Link
                            prefetch={false}
                            href={getStoryHref({ id: entry.storyId })}
                            className="folio-display text-base font-bold hover:text-coral truncate"
                          >
                            {getStoryTitleDisplay(entry.title, t)}
                          </Link>
                          <button
                            type="button"
                            disabled={busyId === entry.storyId}
                            onClick={() =>
                              setConfirmRemoveTarget({
                                storyId: entry.storyId,
                                title: getStoryTitleDisplay(entry.title, t),
                                mode: "history",
                              })
                            }
                            title={t("libraryV2RemoveFromHistory", "Remove from History")}
                            aria-label={t("libraryV2RemoveFromHistory", "Remove from History")}
                            className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer shrink-0"
                          >
                            <Trash2 className="h-3.5 w-3.5" />
                          </button>
                        </div>
                        <div className="text-xs text-ink-secondary truncate">
                          {entry.lastChapterTitle ||
                            getAuthorNameDisplay(entry.authorName, t)}
                        </div>
                        <div className="flex items-center gap-2 text-[11px] folio-mono text-ink-muted">
                          <span>
                            {entry.readChaptersCount}/{entry.totalChapters} CH
                          </span>
                          {entry.lastReadMs > 0 && (
                            <span>· {formatRelativeTr(new Date(entry.lastReadMs).toISOString(), t, locale)}</span>
                          )}
                        </div>
                        <div className="flex items-center gap-2.5 pt-1">
                          <div className="h-1.5 flex-1 rounded-full bg-elevated overflow-hidden">
                            <div
                              className={`h-full rounded-full ${
                                pct >= 100 ? "bg-emerald-500" : "bg-[var(--signal-coral)]"
                              }`}
                              style={{ width: `${pct}%` }}
                            />
                          </div>
                          <span className="folio-mono text-[10px] font-bold text-ink-secondary">
                            {pct}%
                          </span>
                          <Link
                            prefetch={false}
                            href={resumeHref}
                            className="folio-btn folio-btn-coral !py-1 !px-2.5 !text-[11px]"
                          >
                            {t("continueReading", "Continue")}
                          </Link>
                        </div>
                      </div>
                    </article>
                  );
                })}
              </div>
            </div>
          ))}
        </div>
      ) : (
        /* Saved Library Shelf */
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {visibleItems.map((entry) => {
            const pct = computeProgress(entry);
            const resumeHref = entry.lastChapterId
              ? `/read/${entry.storyId}/${entry.lastChapterId}`
              : getStoryHref({ id: entry.storyId });
            return (
              <article
                key={entry.storyId}
                className="folio-bento folio-bento-interactive p-4 flex gap-4 items-stretch"
              >
                <Link
                  prefetch={false}
                  href={getStoryHref({ id: entry.storyId })}
                  className="relative h-32 w-22 shrink-0 rounded-[12px] overflow-hidden border border-border-subtle bg-elevated"
                >
                  <SafeImg
                    src={entry.coverUrl}
                    alt={getStoryTitleDisplay(entry.title, t)}
                    className="h-full w-full object-cover"
                  />
                  {pct >= 100 && (
                    <span className="absolute top-1.5 left-1.5 rounded-full bg-emerald-600/95 p-0.5 text-white">
                      <CheckCircle2 className="h-3 w-3" />
                    </span>
                  )}
                  {pct > 0 && (
                    <div className="absolute inset-x-0 bottom-0 h-1 bg-black/40">
                      <div
                        className="h-full bg-[#F97316]"
                        style={{ width: `${pct}%` }}
                      />
                    </div>
                  )}
                </Link>
                <div className="min-w-0 flex-1 flex flex-col justify-between gap-2">
                  <div>
                    <div className="flex items-start justify-between gap-2">
                      <Link
                        prefetch={false}
                        href={getStoryHref({ id: entry.storyId })}
                        className="folio-display text-base font-bold hover:text-coral line-clamp-2"
                      >
                        {getStoryTitleDisplay(entry.title, t)}
                      </Link>
                      <button
                        type="button"
                        disabled={busyId === entry.storyId}
                        onClick={() =>
                          setConfirmRemoveTarget({
                            storyId: entry.storyId,
                            title: getStoryTitleDisplay(entry.title, t),
                            mode: "library",
                          })
                        }
                        title={t("webRemoveFromLibrary", "Remove from Library")}
                        aria-label={t("webRemoveFromLibrary", "Remove from Library")}
                        className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer shrink-0"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
                    </div>
                    <div className="text-xs text-ink-secondary truncate mt-0.5">
                      {getAuthorNameDisplay(entry.authorName, t)}
                    </div>
                    <div className="flex flex-wrap gap-1.5 mt-2">
                      {entry.hasAudio && (
                        <span className="folio-badge !text-[10px] inline-flex items-center gap-1">
                          <Headphones className="h-2.5 w-2.5" />{" "}
                          {t("libraryV2FilterAudio", "Audio")}
                        </span>
                      )}
                      {entry.storyFormat === "interactive" && (
                        <span className="folio-badge folio-badge-coral !text-[10px] inline-flex items-center gap-1">
                          <GitBranch className="h-2.5 w-2.5" />{" "}
                          {t("libraryV2FilterInteractive", "Interactive")}
                        </span>
                      )}
                    </div>
                  </div>

                  <div className="flex items-center justify-between gap-2 pt-1">
                    <span className="folio-mono text-[11px] text-ink-muted">
                      {pct > 0 ? `${pct}%` : `${entry.totalChapters} CH`}
                    </span>
                    <Link
                      prefetch={false}
                      href={resumeHref}
                      className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                    >
                      {entry.hasHistory
                        ? t("continueReading", "Continue")
                        : t("read", "Read")}
                    </Link>
                  </div>
                </div>
              </article>
            );
          })}
        </div>
      )}

      {/* Confirm Single Item Remove Modal */}
      {confirmRemoveTarget && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4">
            <h3 className="folio-display text-lg font-bold">
              {confirmRemoveTarget.mode === "history"
                ? t("libraryV2RemoveFromHistory", "Remove from History")
                : t("webRemoveFromLibrary", "Remove from Library")}
            </h3>
            <p className="text-sm text-ink-secondary">
              {confirmRemoveTarget.title}
            </p>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setConfirmRemoveTarget(null)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={busyId === confirmRemoveTarget.storyId}
                onClick={async () => {
                  const target = confirmRemoveTarget;
                  setConfirmRemoveTarget(null);
                  await handleRemove(target.storyId, target.mode);
                }}
                className="folio-btn !bg-[var(--status-danger)] !text-white"
              >
                {t("remove", "Remove")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Clear All History Modal */}
      {confirmClearHistory && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4">
            <h3 className="folio-display text-lg font-bold">
              {t("libraryV2ClearHistoryTitle", "Clear Reading History")}
            </h3>
            <p className="text-sm text-ink-secondary">
              {t(
                "libraryV2ClearHistoryConfirm",
                "This clears your reading history while keeping your saved library books."
              )}
            </p>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setConfirmClearHistory(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={clearingHistory}
                onClick={handleClearAllHistory}
                className="folio-btn !bg-[var(--status-danger)] !text-white"
              >
                {clearingHistory ? "..." : t("clearAll", "Clear All")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Create Reading List Modal */}
      {createListOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleCreateReadingList}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("createReadingList", "New Reading List")}
              </h3>
              <button
                type="button"
                onClick={() => setCreateListOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              required
              maxLength={80}
              value={newListTitle}
              onChange={(e) => setNewListTitle(e.target.value)}
              placeholder={t("listNameHint", "List title...")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <label className="flex items-center gap-2 text-xs font-semibold text-ink-secondary cursor-pointer">
              <input
                type="checkbox"
                checked={newListPublic}
                onChange={(e) => setNewListPublic(e.target.checked)}
                className="accent-[var(--signal-coral)]"
              />
              <span>{t("publicList", "Public")}</span>
            </label>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCreateListOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={creatingList}
                className="folio-btn folio-btn-coral"
              >
                {creatingList ? "..." : t("save", "Save")}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}

export default function LibraryPage() {
  return (
    <Suspense
      fallback={
        <div className="mx-auto max-w-[1320px] px-4 py-12">
          <div className="h-44 rounded-[24px] bg-elevated animate-pulse" />
        </div>
      }
    >
      <LibraryInner />
    </Suspense>
  );
}
