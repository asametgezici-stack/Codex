"use client";

import React, { useMemo, useState } from "react";
import {
  collection,
  getDocs,
  limit,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import {
  CheckCircle2,
  Clock,
  Compass,
  Flame,
  Heart,
  Loader2,
  Plus,
} from "lucide-react";
import { db } from "@/lib/firebase-client";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import {
  parseCoAuthorIds,
  parseCoAuthorNamesMap,
  resolveCoAuthorColorMap,
} from "@/lib/co-author";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { Story } from "@/lib/types";
import { useI18n } from "../LocaleProvider";
import { StoryCard } from "../StoryCard";

type SortMode = "popular" | "newest" | "likes" | "completed";

function mapClientStory(id: string, raw: Record<string, unknown>): Story {
  const stats =
    raw.stats && typeof raw.stats === "object"
      ? (raw.stats as Record<string, unknown>)
      : {};
  const categories = Array.isArray(raw.categories)
    ? raw.categories.map(String).filter(Boolean)
    : raw.category
      ? [String(raw.category)]
      : [];
  const coIds = parseCoAuthorIds(raw.coAuthorIds);
  const coNames = parseCoAuthorNamesMap(raw.coAuthorNames, coIds, raw.coAuthorList);
  const coColors = resolveCoAuthorColorMap({
    authorId: String(raw.authorId || ""),
    coAuthorIds: coIds,
    coAuthorColors:
      raw.coAuthorColors && typeof raw.coAuthorColors === "object"
        ? (raw.coAuthorColors as Record<string, string>)
        : undefined,
  });

  const toIso = (val: unknown): string => {
    if (!val) return "";
    if (typeof val === "string") return val;
    if (typeof val === "number") return new Date(val).toISOString();
    if (typeof val === "object" && val !== null && "toDate" in val) {
      try {
        return (val as { toDate: () => Date }).toDate().toISOString();
      } catch {
        return "";
      }
    }
    return "";
  };

  return {
    id,
    title: String(raw.title || "").trim(),
    summary: String(raw.summary || raw.synopsis || "").trim(),
    coverUrl: sanitizeCoverUrl(raw.coverUrl || raw.imageUrl),
    authorId: String(raw.authorId || "").trim(),
    authorName: String(raw.authorName || raw.author || "Codex Author").trim(),
    authorUsername: raw.authorUsername ? String(raw.authorUsername).trim() : undefined,
    authorImage: sanitizeCoverUrl(raw.authorImage) || undefined,
    categories,
    category: categories[0] || String(raw.category || ""),
    tags: Array.isArray(raw.tags) ? raw.tags.map(String).filter(Boolean) : [],
    language: String(raw.language || "tr").toLowerCase(),
    isPublished: raw.isPublished !== false,
    isOriginal: Boolean(raw.isOriginal),
    isFeatured: Boolean(raw.isFeatured),
    isCompleted: Boolean(raw.isCompleted),
    isMature: Boolean(raw.isMature) || categories.includes("Yetişkin"),
    hasAudio: Boolean(raw.hasAudio),
    storyFormat: raw.storyFormat ? String(raw.storyFormat).toLowerCase() : undefined,
    coAuthorIds: coIds,
    coAuthorNames: coNames,
    coAuthorColors: coColors,
    isDuet: coIds.length > 0 || raw.isDuet === true,
    freeChapters: Number.isFinite(Number(raw.freeChapters))
      ? Math.max(0, Number(raw.freeChapters))
      : 3,
    chapterPrice: Number(raw.customChapterPrice ?? raw.chapterPrice ?? 5) || 5,
    buyAllDiscount: Number(raw.buyAllDiscount ?? 0) || 0,
    copyright: String(raw.copyright || "allRightsReserved"),
    targetAudience: String(raw.targetAudience || ""),
    mainCharacters: Array.isArray(raw.mainCharacters)
      ? raw.mainCharacters.map(String)
      : [],
    publishedDate: toIso(raw.publishedDate || raw.lastChapterAt),
    createdAt: toIso(raw.createdAt),
    updatedAt: toIso(raw.updatedAt),
    stats: {
      views: Number(stats.views ?? 0) || 0,
      likes: Number(stats.likes ?? 0) || 0,
      comments: Number(stats.comments ?? 0) || 0,
      totalComments: Number(stats.totalComments ?? stats.comments ?? 0) || 0,
      chapters: Number(stats.chapters ?? raw.chapterCount ?? 0) || 0,
      totalWords: Number(stats.totalWords ?? raw.totalWords ?? 0) || 0,
      rating: typeof stats.rating === "number" ? stats.rating : undefined,
    },
  };
}

export function HomeExploreGrid({
  initialStories,
  topCategories,
}: {
  initialStories: Story[];
  topCategories: string[];
}) {
  const { t } = useI18n();
  const [pool, setPool] = useState<Story[]>(initialStories);
  const [selectedGenre, setSelectedGenre] = useState<string>("ALL");
  const [sortMode, setSortMode] = useState<SortMode>("popular");
  const [visibleCount, setVisibleCount] = useState<number>(15);
  const [loadingMore, setLoadingMore] = useState<boolean>(false);
  const [fetchedRemoteExtra, setFetchedRemoteExtra] = useState<boolean>(false);

  const genreTabs = useMemo(() => {
    const clean = topCategories
      .filter((c) => c && c !== "Yetişkin")
      .slice(0, 8);
    return ["ALL", ...clean];
  }, [topCategories]);

  const filteredStories = useMemo(() => {
    let list = pool.filter((s) => !s.isMature);
    if (selectedGenre !== "ALL") {
      list = list.filter(
        (s) =>
          s.categories.includes(selectedGenre) || s.category === selectedGenre
      );
    }
    if (sortMode === "completed") {
      list = list.filter((s) => s.isCompleted);
    }
    const sorted = [...list];
    if (sortMode === "popular") {
      sorted.sort((a, b) => (b.stats.views || 0) - (a.stats.views || 0));
    } else if (sortMode === "likes") {
      sorted.sort((a, b) => (b.stats.likes || 0) - (a.stats.likes || 0));
    } else if (sortMode === "newest") {
      sorted.sort((a, b) =>
        (b.publishedDate || b.createdAt || "").localeCompare(
          a.publishedDate || a.createdAt || ""
        )
      );
    } else if (sortMode === "completed") {
      sorted.sort((a, b) => (b.stats.views || 0) - (a.stats.views || 0));
    }
    return sorted;
  }, [pool, selectedGenre, sortMode]);

  const visibleStories = filteredStories.slice(0, visibleCount);
  const hasMoreInPool = visibleCount < filteredStories.length;

  const handleLoadMore = async () => {
    if (hasMoreInPool) {
      setVisibleCount((prev) => prev + 15);
      return;
    }
    if (fetchedRemoteExtra || loadingMore) return;
    setLoadingMore(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "stories"),
          where("isPublished", "==", true),
          orderBy("publishedDate", "desc"),
          limit(120)
        )
      );
      const existing = new Set(pool.map((s) => s.id));
      const added: Story[] = [];
      for (const docSnap of snap.docs) {
        if (existing.has(docSnap.id)) continue;
        const mapped = mapClientStory(
          docSnap.id,
          docSnap.data() as Record<string, unknown>
        );
        if (!mapped.isMature && mapped.title) {
          existing.add(mapped.id);
          added.push(mapped);
        }
      }
      if (added.length > 0) {
        setPool((prev) => [...prev, ...added]);
        setVisibleCount((prev) => prev + 15);
      }
      setFetchedRemoteExtra(true);
    } catch {
      setFetchedRemoteExtra(true);
    } finally {
      setLoadingMore(false);
    }
  };

  if (initialStories.length === 0) return null;

  const sortButtons: Array<{
    id: SortMode;
    label: string;
    icon: React.ComponentType<{ className?: string }>;
  }> = [
    { id: "popular", label: t("popularTrend", "Popular"), icon: Flame },
    { id: "newest", label: t("homeFreshlyUpdated", "Freshly Updated"), icon: Clock },
    { id: "likes", label: t("likes", "Likes"), icon: Heart },
    { id: "completed", label: t("completed", "Completed"), icon: CheckCircle2 },
  ];

  return (
    <section className="space-y-5">
      {/* Header + Filter Controls */}
      <div className="folio-bento p-5 sm:p-6 space-y-4">
        <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
          <div className="space-y-1">
            <div className="flex items-center gap-2.5">
              <span className="h-5 w-1.5 rounded-full bg-[var(--signal-coral)]" />
              <h2 className="folio-display text-xl sm:text-2xl font-extrabold text-ink-primary">
                {t("homeExploreAllTitle", "Explore Full Catalog")}
              </h2>
            </div>
            <p className="text-sm text-ink-secondary pl-4">
              {t(
                "homeExploreAllSub",
                "Browse, filter and discover more stories"
              )}
            </p>
          </div>
          <span className="folio-badge folio-badge-petrol self-start sm:self-end">
            <Compass className="h-3 w-3" />
            {t("homeShowingStoriesCount", "Showing {count} stories", {
              count: visibleStories.length,
            })}
          </span>
        </div>

        {/* Sort & Category Row */}
        <div className="flex flex-col gap-3 pt-1">
          <div className="flex flex-wrap items-center gap-2">
            {sortButtons.map((btn) => {
              const Icon = btn.icon;
              const active = sortMode === btn.id;
              return (
                <button
                  key={btn.id}
                  type="button"
                  onClick={() => {
                    setSortMode(btn.id);
                    setVisibleCount(15);
                  }}
                  className={`inline-flex items-center gap-1.5 rounded-[10px] px-3 py-1.5 text-xs font-semibold border transition-colors cursor-pointer ${
                    active
                      ? "bg-[var(--signal-coral)] text-white border-transparent shadow-sm"
                      : "bg-canvas text-ink-secondary border-border-subtle hover:border-coral hover:text-ink-primary"
                  }`}
                >
                  <Icon className="h-3.5 w-3.5" />
                  <span>{btn.label}</span>
                </button>
              );
            })}
          </div>

          <div className="flex items-center gap-1.5 overflow-x-auto folio-scroll pb-1">
            {genreTabs.map((cat) => {
              const active = selectedGenre === cat;
              const label =
                cat === "ALL"
                  ? t("all", "All")
                  : getTranslatedCategory(cat, t);
              return (
                <button
                  key={cat}
                  type="button"
                  onClick={() => {
                    setSelectedGenre(cat);
                    setVisibleCount(15);
                  }}
                  className={`shrink-0 rounded-[9px] px-3 py-1.5 text-xs font-semibold border transition-colors cursor-pointer ${
                    active
                      ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)] border-transparent"
                      : "bg-card text-ink-secondary border-border-subtle hover:border-coral hover:text-coral"
                  }`}
                >
                  {label}
                </button>
              );
            })}
          </div>
        </div>
      </div>

      {/* Responsive Story Grid */}
      {visibleStories.length > 0 ? (
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
          {visibleStories.map((story) => (
            <StoryCard key={story.id} story={story} />
          ))}
        </div>
      ) : (
        <div className="folio-bento p-8 text-center text-sm text-ink-secondary">
          {t("homeNoMoreStories", "You've reached the end of this list")}
        </div>
      )}

      {/* Load More CTA */}
      <div className="flex justify-center pt-2">
        {hasMoreInPool || !fetchedRemoteExtra ? (
          <button
            type="button"
            onClick={handleLoadMore}
            disabled={loadingMore}
            className="folio-btn folio-btn-contrast !px-7 !py-3 !text-sm shadow-md hover:scale-[1.01]"
          >
            {loadingMore ? (
              <Loader2 className="h-4 w-4 animate-spin" />
            ) : (
              <Plus className="h-4 w-4 text-[#FF623D]" />
            )}
            <span>{t("homeLoadMoreStories", "Load More Stories")}</span>
          </button>
        ) : (
          <span className="folio-mono text-xs text-ink-muted">
            {t("homeNoMoreStories", "You've reached the end of this list")}
          </span>
        )}
      </div>
    </section>
  );
}
