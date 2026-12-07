"use client";

import React, { useMemo, useState } from "react";
import {
  BadgeCheck,
  BookOpen,
  Check,
  Eye,
  Heart,
  Library,
  Search,
  Share2,
  Sparkles,
} from "lucide-react";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { StoryCard } from "./StoryCard";
import { formatCompactNumber } from "@/lib/content-parser";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { PublicProfileBundle } from "@/lib/types";

interface OfficialCodexProfileClientProps {
  profile: PublicProfileBundle;
}

type CatalogSort = "views" | "newest" | "title";

/**
 * Dedicated museum/archive-grade showcase for the official `codex_library_official` system profile.
 * Intentionally distinct from regular member profiles:
 * - No Follow / Following / Message / Block / Subscribe / Tip controls
 * - No Boards / Discussions / Collections / Subscriptions / Achievements user tabs
 * - Editorial obsidian masthead + official Codex crest + searchable & filterable library catalog
 */
export function OfficialCodexProfileClient({
  profile,
}: OfficialCodexProfileClientProps) {
  const { locale, t } = useI18n();

  const [copied, setCopied] = useState(false);
  const [searchQuery, setSearchQuery] = useState("");
  const [selectedCategory, setSelectedCategory] = useState<string>("ALL");
  const [sortBy, setSortBy] = useState<CatalogSort>("views");

  const categories = useMemo(() => {
    const counts = new Map<string, number>();
    for (const s of profile.stories) {
      const cat = String(s.category || "").trim();
      if (!cat) continue;
      counts.set(cat, (counts.get(cat) || 0) + 1);
    }
    return Array.from(counts.entries())
      .sort((a, b) => b[1] - a[1])
      .map(([cat, count]) => ({ cat, count }));
  }, [profile.stories]);

  const filteredStories = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    const list = profile.stories.filter((s) => {
      if (selectedCategory !== "ALL" && s.category !== selectedCategory) {
        return false;
      }
      if (!q) return true;
      return (
        s.title.toLowerCase().includes(q) ||
        (s.summary || "").toLowerCase().includes(q) ||
        (s.category || "").toLowerCase().includes(q)
      );
    });

    return [...list].sort((a, b) => {
      if (sortBy === "title") {
        return a.title.localeCompare(b.title, locale);
      }
      if (sortBy === "newest") {
        return (
          Date.parse(b.publishedDate || "") - Date.parse(a.publishedDate || "")
        );
      }
      return (b.stats?.views || 0) - (a.stats?.views || 0);
    });
  }, [profile.stories, searchQuery, selectedCategory, sortBy, locale]);

  const handleShare = async () => {
    const shareUrl = `https://codexstories.com/user/${profile.uid}`;
    try {
      if (navigator.share) {
        await navigator.share({ title: "Codex Library", url: shareUrl });
        return;
      }
    } catch {}
    try {
      await navigator.clipboard.writeText(shareUrl);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {}
  };

  return (
    <div className="space-y-8">
      {/* ─── BESPOKE OFFICIAL ARCHIVE MASTHEAD ─── */}
      <section className="relative overflow-hidden rounded-[26px] border border-[#D9A441]/30 bg-[#141413] text-[#F5F1E8] shadow-xl">
        {/* Architectural editorial background glow & subtle rule grid */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-0 opacity-90"
          style={{
            backgroundImage:
              "radial-gradient(circle at 12% 18%, rgba(232, 74, 39, 0.24), transparent 46%), radial-gradient(circle at 88% 82%, rgba(217, 164, 65, 0.18), transparent 48%), linear-gradient(rgba(255,255,255,0.035) 1px, transparent 1px), linear-gradient(90deg, rgba(255,255,255,0.035) 1px, transparent 1px)",
            backgroundSize: "100% 100%, 100% 100%, 36px 36px, 36px 36px",
          }}
        />
        {/* Top gold editorial hairline */}
        <div className="relative h-1 w-full bg-gradient-to-r from-[#E84A27] via-[#D9A441] to-[#268B8A]" />

        <div className="relative z-10 p-6 sm:p-10 lg:p-12 flex flex-col lg:flex-row lg:items-center justify-between gap-8">
          <div className="flex flex-col sm:flex-row items-start sm:items-center gap-6 max-w-2xl">
            {/* Sculpted Official Codex Crest */}
            <div className="relative shrink-0">
              <div className="h-24 w-24 sm:h-28 sm:w-28 rounded-[24px] border-2 border-[#D9A441]/55 bg-[#1D1C1A] p-3.5 shadow-2xl flex items-center justify-center ring-4 ring-[#E84A27]/15">
                <SafeImg
                  src="/logo.png"
                  alt="Codex Library"
                  className="h-full w-full object-contain"
                />
              </div>
              <span
                title={t("officialArchiveTooltip", "Official Codex System Archive")}
                className="absolute -bottom-2 -right-2 inline-flex h-8 w-8 items-center justify-center rounded-full border-2 border-[#141413] bg-[#E84A27] text-white shadow-md"
              >
                <BadgeCheck className="h-4 w-4" />
              </span>
            </div>

            <div className="space-y-3 min-w-0">
              <div className="flex flex-wrap items-center gap-2">
                <span className="folio-mono inline-flex items-center gap-1.5 rounded-full border border-[#D9A441]/45 bg-[#D9A441]/15 px-3 py-1 text-[10.5px] font-bold tracking-[0.14em] text-[#F2C97D] uppercase">
                  <Library className="h-3 w-3" />
                  {t("officialArchiveBadgeUpper", "OFFICIAL CODEX ARCHIVE")}
                </span>
                <span className="folio-mono rounded-full border border-white/15 bg-white/5 px-2.5 py-1 text-[10.5px] font-semibold text-white/75">
                  @codex
                </span>
              </div>

              <div className="flex items-center gap-2.5">
                <h1 className="folio-display text-3xl sm:text-4xl lg:text-5xl font-bold tracking-tight text-white">
                  Codex Library
                </h1>
              </div>

              <p className="text-sm sm:text-base text-[#D6D0C4] leading-relaxed">
                {t(
                  "officialArchiveFullDesc",
                  "Timeless world classics, editorial curations, and Codex official releases. A permanent curated library archive for all readers."
                )}
              </p>

              <div className="pt-1 flex flex-wrap items-center gap-3">
                <button
                  type="button"
                  onClick={handleShare}
                  className="inline-flex items-center gap-2 rounded-[12px] border border-white/20 bg-white/10 hover:bg-white/18 px-4 py-2 text-xs font-bold text-white transition-colors cursor-pointer"
                >
                  {copied ? (
                    <>
                      <Check className="h-3.5 w-3.5 text-emerald-400" />
                      <span>
                        {t("webProfileLinkCopied", "Profile Link Copied")}
                      </span>
                    </>
                  ) : (
                    <>
                      <Share2 className="h-3.5 w-3.5 text-[#F2C97D]" />
                      <span>
                        {t("officialArchiveShareBtn", "Share Library")}
                      </span>
                    </>
                  )}
                </button>
                <span className="folio-mono inline-flex items-center gap-1.5 text-[11px] text-white/60">
                  <Sparkles className="h-3.5 w-3.5 text-[#E84A27]" />
                  {t(
                    "officialArchiveCatalogNote",
                    "Official System Archive · Curated Catalog"
                  )}
                </span>
              </div>
            </div>
          </div>

          {/* 3-Pillar Archive Metrics (NO Followers / Following clutter) */}
          <div className="grid grid-cols-3 lg:grid-cols-1 xl:grid-cols-3 gap-3 shrink-0 lg:min-w-[260px] xl:min-w-[360px]">
            <div className="rounded-[16px] border border-white/12 bg-white/[0.05] px-4 py-4 text-center backdrop-blur-sm">
              <div className="folio-mono text-[10px] tracking-[0.12em] text-[#F2C97D] inline-flex items-center justify-center gap-1 uppercase">
                <BookOpen className="h-3 w-3" />
                {t("webWorksStatUpper", "WORKS")}
              </div>
              <div className="folio-display text-2xl sm:text-3xl font-bold text-white mt-1">
                {profile.stories.length}
              </div>
            </div>

            <div className="rounded-[16px] border border-white/12 bg-white/[0.05] px-4 py-4 text-center backdrop-blur-sm">
              <div className="folio-mono text-[10px] tracking-[0.12em] text-[#8CE0DD] inline-flex items-center justify-center gap-1 uppercase">
                <Eye className="h-3 w-3" />
                {t("webReadsStatUpper", "READS")}
              </div>
              <div className="folio-display text-2xl sm:text-3xl font-bold text-white mt-1">
                {formatCompactNumber(profile.totalViews)}
              </div>
            </div>

            <div className="rounded-[16px] border border-white/12 bg-white/[0.05] px-4 py-4 text-center backdrop-blur-sm">
              <div className="folio-mono text-[10px] tracking-[0.12em] text-[#FF8A70] inline-flex items-center justify-center gap-1 uppercase">
                <Heart className="h-3 w-3" />
                {t("likes", "Likes")}
              </div>
              <div className="folio-display text-2xl sm:text-3xl font-bold text-white mt-1">
                {formatCompactNumber(profile.totalLikes)}
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* ─── CURATED OFFICIAL CATALOG (No user tabs bar) ─── */}
      <section className="space-y-5">
        <div className="folio-bento p-4 sm:p-5 flex flex-col gap-4">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div className="flex items-center gap-2.5">
              <div className="h-9 w-9 rounded-[11px] bg-[#141413] text-[#F2C97D] flex items-center justify-center border border-[#D9A441]/30">
                <BookOpen className="h-4 w-4" />
              </div>
              <div>
                <h2 className="folio-display text-lg font-bold text-ink-primary">
                  {t("officialArchiveCatalogTitle", "Official Library Catalog")}
                </h2>
                <p className="folio-mono text-[11px] text-ink-muted">
                  {t(
                    "officialArchiveCatalogCount",
                    "Showing {shown} of {total} curated works",
                    {
                      shown: filteredStories.length,
                      total: profile.stories.length,
                    }
                  )}
                </p>
              </div>
            </div>

            <div className="flex flex-wrap items-center gap-2 w-full sm:w-auto">
              <div className="relative flex-1 sm:w-64">
                <Search className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 h-3.5 w-3.5 text-ink-muted" />
                <input
                  type="text"
                  value={searchQuery}
                  onChange={(e) => setSearchQuery(e.target.value)}
                  placeholder={t(
                    "officialArchiveSearchPlaceholder",
                    "Search catalog works..."
                  )}
                  className="h-9 w-full rounded-[11px] border border-border-subtle bg-canvas pl-8 pr-3 text-xs focus:border-coral focus:outline-none"
                />
              </div>

              <select
                value={sortBy}
                onChange={(e) => setSortBy(e.target.value as CatalogSort)}
                className="h-9 rounded-[11px] border border-border-subtle bg-canvas px-3 text-xs font-semibold text-ink-primary"
              >
                <option value="views">
                  {t("webSortMostRead", "Most Read")}
                </option>
                <option value="newest">
                  {t("webSortNewest", "Newest")}
                </option>
                <option value="title">
                  {t("webSortTitleAZ", "Title (A-Z)")}
                </option>
              </select>
            </div>
          </div>

          {categories.length > 1 && (
            <div className="flex flex-wrap items-center gap-1.5 pt-1 border-t border-border-subtle">
              <button
                type="button"
                onClick={() => setSelectedCategory("ALL")}
                className={`rounded-full px-3 py-1 text-[11px] font-bold transition-colors cursor-pointer ${
                  selectedCategory === "ALL"
                    ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)]"
                    : "border border-border-subtle bg-elevated text-ink-secondary hover:text-ink-primary"
                }`}
              >
                {t("all", "All")} ({profile.stories.length})
              </button>
              {categories.map(({ cat, count }) => (
                <button
                  key={cat}
                  type="button"
                  onClick={() => setSelectedCategory(cat)}
                  className={`rounded-full px-3 py-1 text-[11px] font-bold transition-colors cursor-pointer ${
                    selectedCategory === cat
                      ? "bg-[var(--signal-coral)] text-white"
                      : "border border-border-subtle bg-elevated text-ink-secondary hover:text-ink-primary"
                  }`}
                >
                  {getTranslatedCategory(cat, t)} ({count})
                </button>
              ))}
            </div>
          )}
        </div>

        {filteredStories.length > 0 ? (
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
            {filteredStories.map((story) => (
              <StoryCard key={story.id} story={story} />
            ))}
          </div>
        ) : (
          <div className="folio-bento p-10 text-center space-y-2">
            <BookOpen className="h-8 w-8 mx-auto text-ink-muted" />
            <p className="text-sm text-ink-secondary">
              {t("officialArchiveNoMatch", "No works match your filter.")}
            </p>
          </div>
        )}
      </section>
    </div>
  );
}
