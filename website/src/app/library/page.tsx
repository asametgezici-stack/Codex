"use client";

import React, { Suspense, useEffect, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import {
  collection,
  deleteDoc,
  deleteField,
  doc,
  getDoc,
  getDocs,
  orderBy,
  query,
  updateDoc,
} from "firebase/firestore";
import {
  ArrowRight,
  BookMarked,
  BookOpen,
  Flame,
  History,
  Search,
  Trash2,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { getAuthorNameDisplay, getStoryTitleDisplay } from "@/lib/i18n/helpers";

interface LibraryEntry {
  storyId: string;
  title: string;
  authorName: string;
  coverUrl: string;
  lastChapterId?: string;
  lastChapterTitle?: string;
  lastChapterIndex?: number;
  totalChapters?: number;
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
  quoteText: string;
  savedAtMs: number;
}

function LibraryInner() {
  const router = useRouter();
  const sp = useSearchParams();
  const rawTab = sp.get("tab");
  const tab: "library" | "history" | "codys" =
    rawTab === "history" ? "history" : rawTab === "codys" ? "codys" : "library";

  const { user, loading } = useAuth();
  const { t } = useI18n();
  const [items, setItems] = useState<LibraryEntry[]>([]);
  const [savedTeasers, setSavedTeasers] = useState<SavedTeaserEntry[]>([]);
  const [loadedUid, setLoadedUid] = useState<string | null>(null);
  const [searchTerm, setSearchTerm] = useState("");

  useEffect(() => {
    if (loading || !user) return;
    let cancelled = false;
    Promise.all([
      getDocs(collection(db, "users", user.uid, "library")),
      getDocs(
        query(collection(db, "users", user.uid, "saved_teasers"), orderBy("savedAt", "desc"))
      ).catch(() => getDocs(collection(db, "users", user.uid, "saved_teasers"))),
    ])
      .then(async ([snap, teaserSnap]) => {
        if (cancelled) return;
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
            const isSaved =
              d.isSaved === true || (d.isSaved !== false && addedAtMs > 0);
            const hasHistory = Boolean(
              d.lastChapterId ||
                lastReadMs > 0 ||
                (Array.isArray(d.readChapters) && d.readChapters.length > 0)
            );
            if (!isSaved && !hasHistory) return null;
            try {
              const sSnap = await getDoc(doc(db, "stories", storyId));
              if (!sSnap.exists()) return null;
              const sd = sSnap.data() as Record<string, unknown>;
              const stats = (sd.stats as Record<string, unknown>) || {};
              return {
                storyId,
                title: String(sd.title || d.title || ""),
                authorName: String(sd.authorName || d.authorName || ""),
                coverUrl: sanitizeCoverUrl(sd.coverUrl || d.coverUrl),
                lastChapterId: d.lastChapterId ? String(d.lastChapterId) : undefined,
                lastChapterTitle: d.lastChapterTitle ? String(d.lastChapterTitle) : undefined,
                lastChapterIndex:
                  typeof d.lastChapterIndex === "number" ? d.lastChapterIndex : undefined,
                totalChapters: Math.max(
                  1,
                  Number(stats.chapters || sd.chapterCount || 1)
                ),
                lastReadMs,
                addedAtMs,
                isSaved,
                hasHistory,
              } as LibraryEntry;
            } catch {
              return {
                storyId,
                title: String(d.title || ""),
                authorName: String(d.authorName || ""),
                coverUrl: sanitizeCoverUrl(d.coverUrl),
                lastChapterId: d.lastChapterId ? String(d.lastChapterId) : undefined,
                lastChapterTitle: d.lastChapterTitle ? String(d.lastChapterTitle) : undefined,
                lastChapterIndex:
                  typeof d.lastChapterIndex === "number" ? d.lastChapterIndex : undefined,
                totalChapters: 1,
                lastReadMs,
                addedAtMs,
                isSaved,
                hasHistory,
              } as LibraryEntry;
            }
          })
        );
        if (!cancelled) {
          setItems(rows.filter((x): x is LibraryEntry => Boolean(x)));
          setSavedTeasers(
            teaserSnap.docs.map((td) => {
              const d = td.data() as Record<string, unknown>;
              return {
                id: td.id,
                storyId: String(d.storyId || ""),
                storyTitle: String(d.storyTitle || ""),
                authorName: String(d.authorName || ""),
                coverUrl: sanitizeCoverUrl(d.coverUrl),
                quoteText: String(d.quoteText || d.text || ""),
                savedAtMs:
                  (d.savedAt as { toMillis?: () => number } | undefined)?.toMillis?.() ?? 0,
              };
            })
          );
          setLoadedUid(user.uid);
        }
      })
      .catch(() => {
        if (!cancelled) setLoadedUid(user.uid);
      });

    return () => {
      cancelled = true;
    };
  }, [user, loading]);

  const fetching = Boolean(user && loadedUid !== user.uid);
  const queryFold = searchTerm.trim().toLowerCase();

  const visibleItems = (
    tab === "history"
      ? [...items]
          .filter((i) => i.hasHistory)
          .sort((a, b) => b.lastReadMs - a.lastReadMs)
      : [...items]
          .filter((i) => i.isSaved)
          .sort((a, b) => b.addedAtMs - a.addedAtMs)
  ).filter((i) =>
    !queryFold
      ? true
      : i.title.toLowerCase().includes(queryFold) ||
        i.authorName.toLowerCase().includes(queryFold)
  );

  const visibleTeasers = savedTeasers.filter((ts) =>
    !queryFold
      ? true
      : ts.storyTitle.toLowerCase().includes(queryFold) ||
        ts.quoteText.toLowerCase().includes(queryFold) ||
        ts.authorName.toLowerCase().includes(queryFold)
  );

  const handleRemove = async (storyId: string) => {
    if (!user) return;
    const entry = items.find((item) => item.storyId === storyId);
    const ref = doc(db, "users", user.uid, "library", storyId);
    if (tab === "library") {
      if (entry?.hasHistory) {
        setItems((prev) =>
          prev.map((item) =>
            item.storyId === storyId ? { ...item, isSaved: false, addedAtMs: 0 } : item
          )
        );
        await updateDoc(ref, { isSaved: false, addedAt: deleteField() }).catch(() => {});
      } else {
        setItems((prev) => prev.filter((item) => item.storyId !== storyId));
        await deleteDoc(ref).catch(() => {});
      }
      return;
    }
    // tab === "history"
    if (entry?.isSaved) {
      setItems((prev) =>
        prev.map((item) =>
          item.storyId === storyId
            ? { ...item, hasHistory: false, lastReadMs: 0, lastChapterId: undefined }
            : item
        )
      );
      await updateDoc(ref, {
        lastChapterId: deleteField(),
        lastChapterTitle: deleteField(),
        lastChapterIndex: deleteField(),
        lastReadAt: deleteField(),
        updatedAt: deleteField(),
      }).catch(() => {});
    } else {
      setItems((prev) => prev.filter((item) => item.storyId !== storyId));
      await deleteDoc(ref).catch(() => {});
    }
  };

  const handleRemoveTeaser = async (teaserId: string) => {
    if (!user) return;
    setSavedTeasers((prev) => prev.filter((tItem) => tItem.id !== teaserId));
    await deleteDoc(doc(db, "users", user.uid, "saved_teasers", teaserId)).catch(() => {});
  };

  const switchTab = (next: "library" | "history" | "codys") => {
    router.replace(next === "library" ? "/library" : `/library?tab=${next}`);
  };

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-[var(--signal-coral)]/12 text-coral">
            <BookMarked className="h-6 w-6" />
          </div>
          <h1 className="folio-display text-2xl font-bold">
            {t("library", "My Library")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webLibraryLoginDesc",
              "Sign in to sync your reading list and progress with the mobile app."
            )}
          </p>
          <div className="flex justify-center gap-3 pt-2">
            <Link href="/login?next=%2Flibrary" className="folio-btn folio-btn-coral">
              {t("login", "Log In")}
            </Link>
            <Link href="/explore" className="folio-btn folio-btn-outline">
              {t("webExploreStories", "Explore Stories")}
            </Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1300px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral uppercase">
            {t("webReaderSpaceUpper", "READER SPACE")}
          </span>
          <h1 className="folio-display text-3xl font-bold">
            {t("library", "My Library")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webLibrarySyncedDesc",
              "Your saved books and last read chapters are synced directly with mobile."
            )}
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => switchTab("library")}
            className={`folio-btn !py-2 !px-3.5 !text-xs cursor-pointer ${
              tab === "library" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <BookMarked className="h-3.5 w-3.5" />
            <span>{t("readingList", "Reading List")}</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("history")}
            className={`folio-btn !py-2 !px-3.5 !text-xs cursor-pointer ${
              tab === "history" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <History className="h-3.5 w-3.5" />
            <span>{t("readingHistory", "Reading History")}</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("codys")}
            className={`folio-btn !py-2 !px-3.5 !text-xs cursor-pointer ${
              tab === "codys" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Flame className="h-3.5 w-3.5" />
            <span>{t("savedTeasersSubtitle", "Saved Cody's")}</span>
          </button>
        </div>
      </div>

      {/* Filter Bar */}
      <div className="relative max-w-md">
        <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
        <input
          type="search"
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
          placeholder={t("searchHint", "Search stories or authors...")}
          className="h-10 w-full rounded-[12px] border border-border-subtle bg-card pl-9 pr-3 text-sm"
        />
      </div>

      {fetching ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-40 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : tab === "codys" ? (
        visibleTeasers.length > 0 ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            {visibleTeasers.map((ts) => (
              <div key={ts.id} className="folio-bento p-4 flex flex-col justify-between gap-3">
                <div className="space-y-2">
                  <div className="flex items-center justify-between gap-2">
                    <span className="folio-badge folio-badge-coral !text-[10px]">
                      {t("codyTitle", "Cody's")}
                    </span>
                    <button
                      type="button"
                      onClick={() => handleRemoveTeaser(ts.id)}
                      className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                    >
                      <Trash2 className="h-4 w-4" />
                    </button>
                  </div>
                  <p className="folio-serif italic text-sm text-ink-primary line-clamp-4">
                    “{ts.quoteText}”
                  </p>
                </div>
                <div className="flex items-center justify-between border-t border-border-subtle pt-2.5 text-xs">
                  <div className="min-w-0">
                    <div className="font-bold truncate">{ts.storyTitle}</div>
                    <div className="text-ink-muted truncate">{ts.authorName}</div>
                  </div>
                  {ts.storyId && (
                    <Link
                      href={`/story/${ts.storyId}`}
                      className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs shrink-0"
                    >
                      {t("readNow", "Read")}
                    </Link>
                  )}
                </div>
              </div>
            ))}
          </div>
        ) : (
          <div className="folio-bento p-12 text-center space-y-3">
            <Flame className="h-9 w-9 text-coral mx-auto opacity-75" />
            <p className="folio-display text-lg font-bold">
              {t("noSavedTeasers", "No saved Cody's moments yet.")}
            </p>
            <Link href="/codys" className="folio-btn folio-btn-coral">
              {t("codyTitle", "Explore Cody's")}
            </Link>
          </div>
        )
      ) : visibleItems.length > 0 ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
          {visibleItems.map((item) => {
            const dTitle = getStoryTitleDisplay(item.title, t);
            const dAuthor = getAuthorNameDisplay(item.authorName, t);
            const pct =
              typeof item.lastChapterIndex === "number" && item.totalChapters
                ? Math.min(
                    100,
                    Math.max(5, Math.round(((item.lastChapterIndex + 1) / item.totalChapters) * 100))
                  )
                : 0;
            return (
              <div key={item.storyId} className="folio-bento p-4 flex gap-4">
                <Link
                  href={`/story/${item.storyId}`}
                  className="folio-cover-wrap h-36 w-24 shrink-0 flex items-center justify-center"
                >
                  <SafeImg
                    src={item.coverUrl}
                    alt={dTitle}
                    className="h-full w-full object-cover"
                    fallback={<BookOpen className="h-7 w-7 text-coral" />}
                  />
                </Link>

                <div className="flex-1 min-w-0 flex flex-col justify-between">
                  <div className="space-y-1">
                    <Link
                      href={`/story/${item.storyId}`}
                      className="folio-display text-base font-bold text-ink-primary hover:text-coral line-clamp-2"
                    >
                      {dTitle}
                    </Link>
                    <p className="text-xs text-ink-secondary truncate">{dAuthor}</p>
                    {item.lastChapterTitle && (
                      <p className="folio-mono text-[11px] text-coral truncate pt-1">
                        {t("webLastReadPrefix", "Left off:")} {item.lastChapterTitle}
                      </p>
                    )}
                    {pct > 0 && (
                      <div className="flex items-center gap-2 pt-1">
                        <div className="h-1.5 flex-1 rounded-full bg-elevated overflow-hidden">
                          <div
                            className="h-full rounded-full bg-[var(--signal-coral)]"
                            style={{ width: `${pct}%` }}
                          />
                        </div>
                        <span className="folio-mono text-[10px] text-ink-muted">%{pct}</span>
                      </div>
                    )}
                  </div>

                  <div className="flex items-center justify-between gap-2 pt-3">
                    <Link
                      href={
                        item.lastChapterId
                          ? `/read/${item.storyId}/${item.lastChapterId}`
                          : `/story/${item.storyId}`
                      }
                      className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                    >
                      {item.lastChapterId ? t("continueAction", "Continue") : t("openAction", "Open")}
                    </Link>
                    <button
                      type="button"
                      onClick={() => handleRemove(item.storyId)}
                      title={t("webRemoveFromLibrary", "Remove from Library")}
                      className="rounded-[10px] border border-border-subtle p-2 text-ink-muted hover:text-[var(--status-danger)] hover:border-[var(--status-danger)] transition-colors cursor-pointer"
                    >
                      <Trash2 className="h-4 w-4" />
                    </button>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      ) : (
        <div className="folio-bento p-12 text-center space-y-3">
          <p className="folio-display text-lg font-bold">
            {tab === "history"
              ? t("webHistoryEmptyTitle", "No reading history yet")
              : t("webLibraryEmptyTitle", "Your library is still empty")}
          </p>
          <p className="text-sm text-ink-secondary">
            {t("webLibraryEmptyDesc", "Stories you save will appear here.")}
          </p>
          <Link href="/explore" className="folio-btn folio-btn-coral inline-flex items-center gap-1.5">
            <span>{t("webStartExploring", "Start Exploring")}</span>
            <ArrowRight className="h-4 w-4" />
          </Link>
        </div>
      )}
    </div>
  );
}

export default function LibraryPage() {
  return (
    <Suspense fallback={<div className="mx-auto max-w-[1300px] px-4 py-12" />}>
      <LibraryInner />
    </Suspense>
  );
}
