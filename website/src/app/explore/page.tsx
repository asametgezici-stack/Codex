import React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import {
  BookOpen,
  CheckCircle2,
  Compass,
  Flame,
  Headphones,
  Layers,
  Search,
  SlidersHorizontal,
  Sparkles,
  Tag,
  Users,
  X,
} from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { ExploreUsersSearchClient } from "@/components/ExploreUsersSearchClient";
import { StoryCard } from "@/components/StoryCard";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getExploreIndex, searchExploreAuthors, searchExploreStories } from "@/lib/public-data";
import { SITE_URL } from "@/lib/firebase-config";
import {
  buildHreflangAlternates,
  buildOpenGraph,
  buildTwitterCard,
} from "@/lib/seo";
import { ALL_CATEGORIES } from "@/lib/types";

export async function generateMetadata({
  searchParams,
}: ExplorePageProps): Promise<Metadata> {
  const [resolved, { locale, dict }] = await Promise.all([
    searchParams,
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);
  const q = (resolved.q || "").trim();
  const tag = (resolved.tag || "").trim();
  const category = (resolved.category || "").trim();
  const isFacetCombo = Boolean(
    q ||
    resolved.mood ||
    resolved.collection ||
    (resolved.sort && resolved.sort !== "popular") ||
    (resolved.format && resolved.format !== "all") ||
    (resolved.status && resolved.status !== "all") ||
    (resolved.mode && resolved.mode !== "stories")
  );

  const baseTitle = t("webExploreMetaTitle", "Explore — Stories, Novels & Genres").trim();
  const title = category && category !== "Tümü"
    ? `${getTranslatedCategory(category, t)} — ${baseTitle}`
    : tag
      ? `#${tag} — ${baseTitle}`
      : baseTitle;
  const description = t(
    "webExploreMetaDesc",
    "Explore stories in the Codex library by category, popularity and keyword."
  ).trim();

  return {
    title,
    description,
    alternates: buildHreflangAlternates("/explore", !isFacetCombo),
    // Search + facet combinations are an infinite crawl trap; only curated/category/tag URLs stay indexable
    robots: isFacetCombo
      ? { index: false, follow: true }
      : { index: true, follow: true },
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/explore`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

function buildExploreUrl(params: {
  q?: string;
  tag?: string;
  category?: string;
  sort?: string;
  format?: string;
  status?: string;
  mood?: string;
  collection?: string;
  mode?: string;
}): string {
  const sp = new URLSearchParams();
  if (params.q) sp.set("q", params.q);
  if (params.tag) sp.set("tag", params.tag);
  if (params.category && params.category !== "Tümü") sp.set("category", params.category);
  if (params.sort && params.sort !== "popular") sp.set("sort", params.sort);
  if (params.format && params.format !== "all") sp.set("format", params.format);
  if (params.status && params.status !== "all") sp.set("status", params.status);
  if (params.mood) sp.set("mood", params.mood);
  if (params.collection) sp.set("collection", params.collection);
  if (params.mode && params.mode !== "stories") sp.set("mode", params.mode);
  const qs = sp.toString();
  return qs ? `/explore?${qs}` : "/explore";
}

interface ExplorePageProps {
  searchParams: Promise<{
    q?: string;
    tag?: string;
    category?: string;
    sort?: string;
    format?: string;
    status?: string;
    mood?: string;
    collection?: string;
    mode?: string;
  }>;
}

export default async function ExplorePage({ searchParams }: ExplorePageProps) {
  const resolved = await searchParams;
  const q = (resolved.q || "").trim();
  const tag = (resolved.tag || "").trim();
  const category = (resolved.category || "Tümü").trim();
  const sort = (resolved.sort || "popular").trim();
  const format = (resolved.format || "all").trim();
  const status = (resolved.status || "all").trim();
  const mood = (resolved.mood || "").trim();
  const collection = (resolved.collection || "").trim();
  const rawMode = (resolved.mode || "stories").trim();
  const isUsersMode = rawMode === "authors" || rawMode === "users";
  const mode = isUsersMode ? "authors" : "stories";

  const { locale, dict } = await getRequestLocaleAndDict();
  const [exploreIndex, stories, authors] = await Promise.all([
    isUsersMode
      ? Promise.resolve({
        trendingTags: [] as Array<{ slug: string; label: string; count: number }>,
        moodCounts: {} as Record<string, number>,
      })
      : getExploreIndex(locale),
    isUsersMode
      ? Promise.resolve([])
      : searchExploreStories({
        q,
        tag,
        category,
        sort,
        format,
        status,
        mood,
        collection,
        limit: 24,
      }),
    isUsersMode || q.length > 0 ? searchExploreAuthors(q) : Promise.resolve([]),
  ]);
  const t = createServerTranslator(dict);

  const sortOptions = [
    { key: "popular", label: t("popularTrend", "Popular & Trending") },
    { key: "newest", label: t("webSortNewest", "Newest") },
    { key: "likes", label: t("webSortMostLiked", "Most Liked") },
  ];

  const specialFilters = [
    { key: "Tümü", label: t("all", "All"), icon: Compass },
    { key: "filter:original", label: "Codex Originals", icon: Sparkles },
    { key: "filter:audio", label: t("audioStory", "Audio Stories"), icon: Headphones },
  ];

  const collectionCards = [
    { key: "weekly_best", label: t("popularTrend", "Weekly Best") },
    { key: "editors_choice", label: t("editorsChoice", "Editor's Choice") },
    { key: "hidden_gems", label: t("hiddenGems", "Hidden Gems") },
    { key: "short_stories", label: t("webShortReadsCollection", "Short Reads") },
  ];

  const moodChips = [
    { key: "sad", label: t("moodSad", "Sad") },
    { key: "action", label: t("moodExciting", "Exciting") },
    { key: "romance", label: t("moodRomantic", "Romantic") },
    { key: "mystery", label: t("moodMysterious", "Mysterious") },
    { key: "calm", label: t("moodRelaxing", "Relaxing") },
    { key: "horror", label: t("moodScary", "Scary") },
    { key: "comedy", label: t("moodFunny", "Funny") },
  ];

  const popularQuickGenres = ["Fantastik", "Bilim Kurgu", "Romantik", "Gerilim", "Tarihi Kurgu"];
  const visibleCategories = ALL_CATEGORIES.filter((c) => c !== "Yetişkin");

  const hasActiveFilter = Boolean(
    q ||
    tag ||
    category !== "Tümü" ||
    sort !== "popular" ||
    format !== "all" ||
    status !== "all" ||
    mood ||
    collection ||
    mode === "authors"
  );

  return (
    <div className="mx-auto max-w-[1400px] px-4 py-8 sm:px-6 lg:px-8 space-y-7">
      {/* Contrast Hero Discovery Showcase */}
      <section className="relative overflow-hidden rounded-[28px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-10 border border-white/10">
        <div className="pointer-events-none absolute -right-14 -top-14 h-56 w-56 rounded-full border-[24px] border-[var(--signal-coral)]/20" />
        <div className="pointer-events-none absolute -left-10 -bottom-16 h-44 w-44 rounded-full bg-[var(--petrol-teal)]/25 blur-2xl" />

        <div className="relative z-10 max-w-3xl mx-auto text-center space-y-5">
          <h1 className="sr-only">
            {category !== "Tümü"
              ? `${getTranslatedCategory(category, t)} — ${t("explore", "Explore")}`
              : tag
                ? `#${tag} — ${t("explore", "Explore")}`
                : t("webExploreMetaTitle", "Explore — Stories, Novels & Genres")}
          </h1>
          <div className="flex flex-wrap items-center justify-center gap-2">
            <Link
              prefetch={false}
              rel="nofollow"
              href={buildExploreUrl({ q, category, sort, format, status, mood, collection, mode: "stories" })}
              className={`rounded-full px-4 py-1.5 folio-mono text-xs font-bold transition-colors ${mode !== "authors"
                  ? "bg-[var(--signal-coral)] text-white"
                  : "border border-white/20 bg-white/8 hover:border-[var(--signal-coral)]"
                }`}
            >
              <BookOpen className="h-3.5 w-3.5 inline mr-1.5" />
              {t("stories", "Stories")}
            </Link>
            <Link
              prefetch={false}
              rel="nofollow"
              href={buildExploreUrl({ q, mode: "authors" })}
              className={`rounded-full px-4 py-1.5 folio-mono text-xs font-bold transition-colors ${mode === "authors"
                  ? "bg-[var(--signal-coral)] text-white"
                  : "border border-white/20 bg-white/8 hover:border-[var(--signal-coral)]"
                }`}
            >
              <Users className="h-3.5 w-3.5 inline mr-1.5" />
              {t("users", "Users")}
            </Link>
          </div>

          <form
            action="/explore"
            method="GET"
            className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5 max-w-2xl mx-auto pt-1"
          >
            {category !== "Tümü" && <input type="hidden" name="category" value={category} />}
            {sort !== "popular" && <input type="hidden" name="sort" value={sort} />}
            {mode === "authors" && <input type="hidden" name="mode" value="authors" />}
            {tag && <input type="hidden" name="tag" value={tag} />}
            {format && <input type="hidden" name="format" value={format} />}
            {status && <input type="hidden" name="status" value={status} />}
            {mood && <input type="hidden" name="mood" value={mood} />}
            {collection && <input type="hidden" name="collection" value={collection} />}
            <div className="relative flex-1">
              <Search className="pointer-events-none absolute left-4 top-3.5 h-5 w-5 text-ink-muted" />
              <input
                type="search"
                name="q"
                defaultValue={q}
                placeholder={
                  mode === "authors"
                    ? t("searchByUsername", "Search author name or @username...")
                    : t("searchHint", "Search book, topic or tag...")
                }
                className="h-12 w-full rounded-[16px] border border-border-subtle bg-card pl-11 pr-4 text-sm font-medium text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none shadow-lg"
              />
            </div>
            <button
              type="submit"
              className="folio-btn folio-btn-coral h-12 px-7 shrink-0 rounded-[16px] shadow-lg"
            >
              <Search className="h-4 w-4" />
              <span>{t("search", "Search")}</span>
            </button>
          </form>

          {mode !== "authors" && (
            <div className="flex flex-wrap items-center justify-center gap-2 pt-1 text-xs">
              <span className="opacity-65 flex items-center gap-1">
                <Flame className="h-3.5 w-3.5 text-[var(--signal-coral)]" />
                {t("webQuickSelect", "Quick Picks:")}
              </span>
              {popularQuickGenres.map((tag) => (
                <Link
                  prefetch={false}
                  key={tag}
                  rel="nofollow"
                  href={buildExploreUrl({ q, category: tag, sort, format, status })}
                  className={`rounded-full border px-3 py-1 transition-colors ${category === tag
                      ? "border-[var(--signal-coral)] bg-[var(--signal-coral)] text-white font-semibold"
                      : "border-white/15 bg-white/8 hover:border-[var(--signal-coral)]"
                    }`}
                >
                  {getTranslatedCategory(tag, t)}
                </Link>
              ))}
            </div>
          )}
        </div>
      </section>

      {mode !== "authors" && (
        <section className="folio-bento p-5 sm:p-6 space-y-5">
          {/* Curated Collections Row */}
          <div className="space-y-2">
            <div className="flex items-center gap-1.5 folio-mono text-[11px] font-bold uppercase text-ink-muted">
              <Layers className="h-3.5 w-3.5 text-coral" />
              <span>{t("collections", "Collections")}</span>
            </div>
            <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5">
              {collectionCards.map((c) => {
                const active = collection === c.key;
                return (
                  <Link
                    prefetch={false}
                    key={c.key}
                    rel="nofollow"
                    href={buildExploreUrl({
                      q,
                      category,
                      sort,
                      format,
                      status,
                      mood,
                      collection: active ? "" : c.key,
                    })}
                    className={`rounded-[14px] border p-3 text-xs font-bold text-center transition-colors ${active
                        ? "border-coral bg-[var(--signal-coral)] text-white"
                        : "border-border-subtle bg-canvas text-ink-primary hover:border-coral"
                      }`}
                  >
                    {c.label}
                  </Link>
                );
              })}
            </div>
          </div>

          <div className="flex flex-wrap items-center justify-between gap-4 border-t border-border-subtle pt-4">
            {/* Format & Status Chips */}
            <div className="flex flex-wrap items-center gap-2">
              {specialFilters.map((f) => {
                const Icon = f.icon;
                const active = category === f.key && format === "all" && status === "all";
                return (
                  <Link
                    prefetch={false}
                    key={f.key}
                    rel="nofollow"
                    href={buildExploreUrl({ q, category: f.key, sort, mood, collection })}
                    className={`inline-flex items-center gap-1.5 rounded-[12px] border px-3 py-2 text-xs font-bold transition-all ${active
                        ? "border-[var(--signal-coral)] bg-[var(--signal-coral)] text-white shadow-sm"
                        : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral"
                      }`}
                  >
                    <Icon className="h-3.5 w-3.5" />
                    <span>{f.label}</span>
                  </Link>
                );
              })}
              <Link
                prefetch={false}
                rel="nofollow"
                href={buildExploreUrl({
                  q,
                  category,
                  sort,
                  format: format === "interactive" ? "all" : "interactive",
                  status,
                  mood,
                  collection,
                })}
                className={`inline-flex items-center gap-1.5 rounded-[12px] border px-3 py-2 text-xs font-bold transition-all ${format === "interactive"
                    ? "border-[var(--signal-coral)] bg-[var(--signal-coral)] text-white shadow-sm"
                    : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral"
                  }`}
              >
                <Compass className="h-3.5 w-3.5" />
                <span>{t("formatInteractive", "Interactive")}</span>
              </Link>
              <Link
                prefetch={false}
                rel="nofollow"
                href={buildExploreUrl({
                  q,
                  category,
                  sort,
                  format,
                  status: status === "completed" ? "all" : "completed",
                  mood,
                  collection,
                })}
                className={`inline-flex items-center gap-1.5 rounded-[12px] border px-3 py-2 text-xs font-bold transition-all ${status === "completed"
                    ? "border-emerald-500 bg-emerald-600 text-white shadow-sm"
                    : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral"
                  }`}
              >
                <CheckCircle2 className="h-3.5 w-3.5" />
                <span>{t("completed", "Completed")}</span>
              </Link>
            </div>

            {/* Sort Segmented Control */}
            <div className="flex flex-wrap items-center gap-1.5 rounded-[14px] border border-border-subtle bg-canvas p-1">
              <span className="px-2 text-ink-muted">
                <SlidersHorizontal className="h-3.5 w-3.5" />
              </span>
              {sortOptions.map((opt) => {
                const active = sort === opt.key;
                return (
                  <Link
                    prefetch={false}
                    key={opt.key}
                    rel="nofollow"
                    href={buildExploreUrl({ q, category, sort: opt.key, format, status, mood, collection })}
                    className={`rounded-[10px] px-3 py-1.5 text-xs font-bold transition-colors ${active
                        ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)]"
                        : "text-ink-secondary hover:text-ink-primary"
                      }`}
                  >
                    {opt.label}
                  </Link>
                );
              })}
            </div>
          </div>

          {/* Wattpad-Style Trending Tags Rail */}
          {exploreIndex.trendingTags.length > 0 && (
            <div className="border-t border-border-subtle pt-4 space-y-2.5">
              <div className="flex items-center gap-1.5 folio-mono text-[11px] font-bold uppercase text-ink-muted">
                <Flame className="h-3.5 w-3.5 text-coral" />
                <span>{t("trendingTagsTitle", "Trending Tags")}</span>
              </div>
              <div className="flex flex-wrap gap-2">
                {exploreIndex.trendingTags.map((tg, idx) => {
                  const active = tag.toLowerCase() === tg.slug;
                  const isHot = idx < 3;
                  return (
                    <Link
                      prefetch={false}
                      key={tg.slug}
                      rel="nofollow"
                      href={buildExploreUrl({
                        q,
                        tag: active ? "" : tg.slug,
                        category,
                        sort,
                        format,
                        status,
                        mood,
                        collection,
                      })}
                      className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-semibold transition-all ${active
                          ? "border-coral bg-[var(--signal-coral)] text-white shadow-xs"
                          : isHot
                            ? "border-[var(--signal-coral)]/35 bg-[var(--signal-coral)]/8 text-ink-primary hover:border-coral"
                            : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral hover:text-coral"
                        }`}
                    >
                      {isHot && !active && (
                        <Flame className="h-3 w-3 text-[var(--signal-coral)]" />
                      )}
                      <span>#{tg.label}</span>
                      {tg.count > 0 && (
                        <span
                          className={`rounded-full px-1.5 py-0.5 folio-mono text-[10px] font-bold ${active
                              ? "bg-white/20 text-white"
                              : "bg-elevated text-ink-muted"
                            }`}
                        >
                          {tg.count}
                        </span>
                      )}
                    </Link>
                  );
                })}
              </div>
            </div>
          )}

          {/* 7 Mood Filter Chips (with live matched book counts) */}
          <div className="flex flex-wrap items-center gap-2 border-t border-border-subtle pt-4">
            <span className="folio-mono text-[11px] font-bold uppercase text-ink-muted mr-1">
              {t("webMoodLabel", "Mood")}:
            </span>
            {moodChips.map((m) => {
              const active = mood === m.key;
              const cnt = exploreIndex.moodCounts[m.key] || 0;
              return (
                <Link
                  prefetch={false}
                  key={m.key}
                  rel="nofollow"
                  href={buildExploreUrl({
                    q,
                    tag,
                    category,
                    sort,
                    format,
                    status,
                    mood: active ? "" : m.key,
                    collection,
                  })}
                  className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-semibold transition-colors ${active
                      ? "border-coral bg-[var(--signal-coral)] text-white"
                      : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral"
                    }`}
                >
                  <span>#{m.label}</span>
                  {cnt > 0 && (
                    <span
                      className={`rounded-full px-1.5 py-0.5 folio-mono text-[10px] font-bold ${active ? "bg-white/20 text-white" : "bg-elevated text-ink-muted"
                        }`}
                    >
                      {cnt}
                    </span>
                  )}
                </Link>
              );
            })}
          </div>

          {/* All Categories Strip */}
          <div className="border-t border-border-subtle pt-4 space-y-2.5">
            <div className="flex items-center gap-1.5 folio-mono text-[11px] font-bold uppercase text-ink-muted">
              <Tag className="h-3.5 w-3.5 text-coral" />
              <span>{t("webCategoriesLabel", "Categories")}</span>
            </div>
            <div className="flex flex-wrap gap-2">
              {visibleCategories.map((cat) => {
                const active = category === cat;
                return (
                  <Link
                    prefetch={false}
                    key={cat}
                    rel="nofollow"
                    href={buildExploreUrl({ q, category: cat, sort, format, status, mood, collection })}
                    className={`rounded-full border px-3 py-1 text-xs font-semibold transition-all ${active
                        ? "border-coral bg-[var(--signal-coral)]/14 text-coral shadow-xs"
                        : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral hover:text-coral"
                      }`}
                  >
                    {getTranslatedCategory(cat, t)}
                  </Link>
                );
              })}
            </div>
          </div>
        </section>
      )}

      {/* Active Filter Status Bar */}
      {mode !== "authors" && (
        <div className="flex flex-wrap items-center justify-between gap-3 px-1">
          <div className="flex flex-wrap items-center gap-2">
            <span className="inline-flex items-center gap-1.5 rounded-full border border-border-subtle bg-card px-3 py-1 folio-mono text-xs font-bold text-ink-primary">
              <BookOpen className="h-3.5 w-3.5 text-coral" />
              <span>
                {t("webStoriesFound", "{count} Stories Found", {
                  count: stories.length,
                })}
              </span>
            </span>
            {q && (
              <span className="rounded-full bg-[var(--signal-coral)]/12 text-coral px-3 py-1 text-xs font-semibold">
                “{q}”
              </span>
            )}
            {tag && (
              <Link
                prefetch={false}
                rel="nofollow"
                href={buildExploreUrl({ q, category, sort, format, status, mood, collection })}
                className="inline-flex items-center gap-1 rounded-full bg-[var(--signal-coral)]/14 text-coral px-3 py-1 text-xs font-bold hover:bg-[var(--signal-coral)]/22 transition-colors"
              >
                <span>#{tag}</span>
                <X className="h-3 w-3" />
              </Link>
            )}
            {mood && (
              <Link
                prefetch={false}
                rel="nofollow"
                href={buildExploreUrl({ q, tag, category, sort, format, status, collection })}
                className="inline-flex items-center gap-1 rounded-full bg-[var(--petrol-teal)]/14 text-[var(--petrol-teal)] px-3 py-1 text-xs font-bold hover:opacity-80 transition-opacity"
              >
                <span>#{moodChips.find((m) => m.key === mood)?.label || mood}</span>
                <X className="h-3 w-3" />
              </Link>
            )}
          </div>

          {hasActiveFilter && (
            <Link
              prefetch={false}
              href="/explore"
              className="inline-flex items-center gap-1 rounded-full border border-border-subtle bg-card px-3 py-1 text-xs font-semibold text-coral hover:border-coral transition-colors"
            >
              <X className="h-3.5 w-3.5" />
              <span>{t("clearAll", "Clear Filters")}</span>
            </Link>
          )}
        </div>
      )}

      {/* Inline Matching Users Strip whenever a keyword is searched in default mode */}
      {mode !== "authors" && q && (
        <ExploreUsersSearchClient
          variant="inline"
          queryText={q}
          initialAuthors={authors}
        />
      )}

      {/* Results Grid (Users vs Stories) */}
      {mode === "authors" ? (
        <ExploreUsersSearchClient
          variant="full"
          queryText={q}
          initialAuthors={authors}
        />
      ) : stories.length > 0 ? (
        <div className="space-y-8">
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6">
            {stories.map((story, idx) => {
              const adOffsets = [5, 13, 21, 31, 41, 51];
              const showCardAd = adOffsets.includes(idx);
              return (
                <React.Fragment key={story.id}>
                  <StoryCard story={story} rank={sort === "popular" ? idx + 1 : undefined} />
                  {showCardAd && <AdSenseSlot key={`explore-ad-${idx}`} variant="card" />}
                </React.Fragment>
              );
            })}
          </div>
          <AdSenseSlot variant="banner" />
        </div>
      ) : (
        <div className="folio-bento p-12 text-center space-y-4">
          <Compass className="h-10 w-10 text-coral mx-auto opacity-80" />
          <div className="space-y-1">
            <h2 className="folio-display text-xl font-bold text-ink-primary">
              {t("bookNotFound", "BOOK NOT FOUND.")}
            </h2>
            <p className="text-sm text-ink-secondary max-w-md mx-auto">
              {t(
                "webExploreEmptyHint",
                "Try a different keyword or reset all categories to browse the newest stories."
              )}
            </p>
          </div>
          <div className="pt-1 flex justify-center gap-3">
            <Link prefetch={false} href="/explore?sort=newest" className="folio-btn folio-btn-coral">
              {t("webViewNewestStories", "View Newest Stories")}
            </Link>
            <Link prefetch={false} href="/explore" className="folio-btn folio-btn-outline">
              {t("seeAll", "See All")}
            </Link>
          </div>
        </div>
      )}
    </div>
  );
}
