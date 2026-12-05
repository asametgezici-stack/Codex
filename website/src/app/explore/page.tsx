import React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import {
  BookOpen,
  Compass,
  Flame,
  Headphones,
  Search,
  SlidersHorizontal,
  Sparkles,
  Tag,
  X,
} from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { StoryCard } from "@/components/StoryCard";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { searchExploreStories } from "@/lib/public-data";
import { ALL_CATEGORIES } from "@/lib/types";

export const metadata: Metadata = {
  title: "Keşfet — Hikayeler, Romanlar ve Türler",
  description:
    "Codex kütüphanesindeki hikayeleri kategoriye, popülerliğe ve anahtar kelimeye göre keşfet.",
};

function buildExploreUrl(params: {
  q?: string;
  category?: string;
  sort?: string;
}): string {
  const sp = new URLSearchParams();
  if (params.q) sp.set("q", params.q);
  if (params.category && params.category !== "Tümü") {
    sp.set("category", params.category);
  }
  if (params.sort && params.sort !== "popular") {
    sp.set("sort", params.sort);
  }
  const qs = sp.toString();
  return qs ? `/explore?${qs}` : "/explore";
}

export default async function ExplorePage({
  searchParams,
}: {
  searchParams: Promise<{ q?: string; category?: string; sort?: string }>;
}) {
  const resolved = await searchParams;
  const q = (resolved.q || "").trim();
  const category = (resolved.category || "Tümü").trim();
  const sort = (resolved.sort || "popular").trim();

  const [stories, { dict }] = await Promise.all([
    searchExploreStories({ q, category, sort, limit: 60 }),
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);

  const sortOptions = [
    { key: "popular", label: t("popularTrend", "En Popüler") },
    { key: "newest", label: t("freshAuthors", "En Yeni") },
    { key: "likes", label: t("likes", "En Çok Beğenilen") },
  ];

  const specialFilters = [
    { key: "Tümü", label: t("all", "Tümü"), icon: Compass },
    { key: "filter:original", label: "Codex Originals", icon: Sparkles },
    { key: "filter:audio", label: t("audioStory", "Sesli Hikayeler"), icon: Headphones },
  ];

  const popularQuickGenres = ["Fantastik", "Bilim Kurgu", "Romantik", "Gerilim", "Tarihi Kurgu"];

  return (
    <div className="mx-auto max-w-[1400px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      {/* Contrast Hero Discovery Showcase */}
      <section className="relative overflow-hidden rounded-[28px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-10 border border-white/10">
        <div className="pointer-events-none absolute -right-14 -top-14 h-56 w-56 rounded-full border-[24px] border-[var(--signal-coral)]/20" />
        <div className="pointer-events-none absolute -left-10 -bottom-16 h-44 w-44 rounded-full bg-[var(--petrol-teal)]/25 blur-2xl" />

        <div className="relative z-10 max-w-3xl mx-auto text-center space-y-5">
          <div className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-white/10 px-3.5 py-1 folio-mono text-[11px] font-bold uppercase tracking-wider text-[var(--signal-coral)]">
            <Compass className="h-3.5 w-3.5" />
            <span>{t("exploreTab", "Keşfet")}</span>
          </div>

          <h1 className="folio-display text-3xl sm:text-5xl font-extrabold tracking-tight">
            {t("explore", "Hikayeleri Keşfet")}
          </h1>

          <p className="text-sm sm:text-base opacity-80 max-w-2xl mx-auto leading-relaxed">
            {t("webTagline", "Edebiyatın Yeni Nesil Okuma ve Yazarlık Platformu — yeni dünyalar, yazarlar ve türler arasında gezin.")}
          </p>

          {/* Elevated Search Form */}
          <form
            action="/explore"
            method="GET"
            className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5 max-w-2xl mx-auto pt-2"
          >
            {category !== "Tümü" && (
              <input type="hidden" name="category" value={category} />
            )}
            {sort !== "popular" && (
              <input type="hidden" name="sort" value={sort} />
            )}
            <div className="relative flex-1">
              <Search className="pointer-events-none absolute left-4 top-3.5 h-5 w-5 text-ink-muted" />
              <input
                type="search"
                name="q"
                defaultValue={q}
                placeholder={t("searchHint", "Hikaye adı, yazar, kullanıcı adı veya etiket ara...")}
                className="h-12 w-full rounded-[16px] border border-border-subtle bg-card pl-11 pr-4 text-sm font-medium text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none shadow-lg"
              />
            </div>
            <button
              type="submit"
              className="folio-btn folio-btn-coral h-12 px-7 shrink-0 rounded-[16px] shadow-lg"
            >
              <Search className="h-4 w-4" />
              <span>Ara</span>
            </button>
          </form>

          {/* Quick Suggested Searches / Genres */}
          <div className="flex flex-wrap items-center justify-center gap-2 pt-1 text-xs">
            <span className="opacity-65 flex items-center gap-1">
              <Flame className="h-3.5 w-3.5 text-[var(--signal-coral)]" />
              Hızlı Seçim:
            </span>
            {popularQuickGenres.map((tag) => (
              <Link
                key={tag}
                href={buildExploreUrl({ q, category: tag, sort })}
                className={`rounded-full border px-3 py-1 transition-colors ${
                  category === tag
                    ? "border-[var(--signal-coral)] bg-[var(--signal-coral)] text-white font-semibold"
                    : "border-white/15 bg-white/8 hover:border-[var(--signal-coral)]"
                }`}
              >
                {tag}
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* Filter & Categories Controls */}
      <section className="folio-bento p-5 sm:p-6 space-y-5">
        <div className="flex flex-wrap items-center justify-between gap-4">
          {/* Special Format Chips */}
          <div className="flex flex-wrap items-center gap-2">
            {specialFilters.map((f) => {
              const Icon = f.icon;
              const active = category === f.key;
              return (
                <Link
                  key={f.key}
                  href={buildExploreUrl({ q, category: f.key, sort })}
                  className={`inline-flex items-center gap-1.5 rounded-[12px] border px-3.5 py-2 text-xs font-bold transition-all ${
                    active
                      ? "border-[var(--signal-coral)] bg-[var(--signal-coral)] text-white shadow-sm"
                      : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral hover:text-ink-primary"
                  }`}
                >
                  <Icon className="h-3.5 w-3.5" />
                  <span>{f.label}</span>
                </Link>
              );
            })}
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
                  key={opt.key}
                  href={buildExploreUrl({ q, category, sort: opt.key })}
                  className={`rounded-[10px] px-3 py-1.5 text-xs font-bold transition-colors ${
                    active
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

        {/* All Categories Strip */}
        <div className="border-t border-border-subtle pt-4 space-y-2.5">
          <div className="flex items-center gap-1.5 folio-mono text-[11px] font-bold uppercase text-ink-muted">
            <Tag className="h-3.5 w-3.5 text-coral" />
            <span>Kategoriler</span>
          </div>
          <div className="flex flex-wrap gap-2">
            {ALL_CATEGORIES.map((cat) => {
              const active = category === cat;
              return (
                <Link
                  key={cat}
                  href={buildExploreUrl({ q, category: cat, sort })}
                  className={`rounded-full border px-3 py-1 text-xs font-semibold transition-all ${
                    active
                      ? "border-coral bg-[var(--signal-coral)]/14 text-coral shadow-xs"
                      : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral hover:text-coral"
                  }`}
                >
                  {cat}
                </Link>
              );
            })}
          </div>
        </div>
      </section>

      {/* Active Filter Status Bar */}
      <div className="flex flex-wrap items-center justify-between gap-3 px-1">
        <div className="flex flex-wrap items-center gap-2">
          <span className="inline-flex items-center gap-1.5 rounded-full border border-border-subtle bg-card px-3 py-1 folio-mono text-xs font-bold text-ink-primary">
            <BookOpen className="h-3.5 w-3.5 text-coral" />
            <span>{stories.length} Eser Bulundu</span>
          </span>
          {category !== "Tümü" && (
            <span className="rounded-full bg-[var(--petrol-teal)]/12 text-petrol px-3 py-1 text-xs font-semibold">
              {category}
            </span>
          )}
          {q && (
            <span className="rounded-full bg-[var(--signal-coral)]/12 text-coral px-3 py-1 text-xs font-semibold">
              “{q}”
            </span>
          )}
        </div>

        {(q || category !== "Tümü" || sort !== "popular") && (
          <Link
            href="/explore"
            className="inline-flex items-center gap-1 rounded-full border border-border-subtle bg-card px-3 py-1 text-xs font-semibold text-coral hover:border-coral transition-colors"
          >
            <X className="h-3.5 w-3.5" />
            <span>{t("clearAll", "Filtreleri Temizle")}</span>
          </Link>
        )}
      </div>

      {/* Results Grid */}
      {stories.length > 0 ? (
        <div className="space-y-8">
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6">
            {stories.map((story, idx) => {
              const adOffsets = [5, 13, 21, 31, 41, 51];
              const showCardAd = adOffsets.includes(idx);
              return (
                <React.Fragment key={story.id}>
                  <StoryCard story={story} rank={sort === "popular" ? idx + 1 : undefined} />
                  {showCardAd && (
                    <AdSenseSlot
                      key={`explore-ad-${idx}`}
                      variant="card"
                    />
                  )}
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
              {t("bookNotFound", "Aramana uygun yayınlanmış hikaye bulunamadı")}
            </h2>
            <p className="text-sm text-ink-secondary max-w-md mx-auto">
              Farklı bir anahtar kelime deneyebilir veya tüm kategorileri sıfırlayarak en yeni
              hikayelere göz atabilirsin.
            </p>
          </div>
          <div className="pt-1 flex justify-center gap-3">
            <Link href="/explore?sort=newest" className="folio-btn folio-btn-coral">
              En Yeni Hikayeleri Gör
            </Link>
            <Link href="/explore" className="folio-btn folio-btn-outline">
              {t("seeAll", "Tümünü Göster")}
            </Link>
          </div>
        </div>
      )}
    </div>
  );
}
