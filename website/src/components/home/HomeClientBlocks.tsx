"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
} from "firebase/firestore";
import {
  ArrowRight,
  Bookmark,
  BookOpen,
  Check,
  CheckCircle2,
  ChevronLeft,
  ChevronRight,
  Compass,
  Copy,
  Eye,
  Flame,
  GitBranch,
  Headphones,
  Heart,
  MessageSquare,
  Quote as QuoteIcon,
  Search,
  Share2,
  Sparkles,
  Star,
} from "lucide-react";
import { db } from "@/lib/firebase-client";
import { isActivePremiumUser } from "@/lib/auth-helpers";
import { useAuth } from "../AuthProvider";
import { useI18n } from "../LocaleProvider";
import { SafeImg } from "../SafeImg";
import { AdSenseSlot } from "../AdSenseSlot";
import { usePlatformConfig } from "../PlatformChrome";
import {
  formatCompactNumber,
  formatRelativeTr,
  getStoryHref,
  sanitizeCoverUrl,
} from "@/lib/content-parser";
import {
  getAuthorNameDisplay,
  getStoryTitleDisplay,
  getTranslatedCategory,
} from "@/lib/i18n/helpers";
import { Discussion, Story } from "@/lib/types";
import { DailyQuoteItem, StoryTeaserSummary } from "@/lib/home-feed";

/* ─── 1. Home Genre Chips Bar ─── */
export function HomeGenreChipsBar() {
  const { t } = useI18n();
  const items = [
    { href: "/explore", label: t("all", "All"), icon: Compass },
    {
      href: "/explore?format=text",
      label: t("homeGenreFiction", "Fiction"),
      icon: BookOpen,
    },
    {
      href: "/explore?category=filter%3Aaudio",
      label: t("audioStory", "Audio Story"),
      icon: Headphones,
    },
    {
      href: "/explore?format=interactive",
      label: t("formatInteractive", "Interactive Story"),
      icon: Sparkles,
    },
    {
      href: `/explore?category=${encodeURIComponent("Fantastik")}`,
      label: getTranslatedCategory("Fantastik", t),
      icon: BookOpen,
    },
    {
      href: `/explore?category=${encodeURIComponent("Gizem & Polisiye")}`,
      label: getTranslatedCategory("Gizem & Polisiye", t),
      icon: Search,
    },
    {
      href: `/explore?category=${encodeURIComponent("Romantik")}`,
      label: getTranslatedCategory("Romantik", t),
      icon: Heart,
    },
    {
      href: "/explore?sort=popular",
      label: t("popularTrend", "POPULAR & TRENDING"),
      icon: Flame,
    },
  ];

  return (
    <div className="flex items-center gap-2 overflow-x-auto folio-scroll pb-1">
      {items.map((item) => {
        const Icon = item.icon;
        return (
          <Link
            prefetch={false}
            key={item.href}
            href={item.href}
            className="inline-flex items-center gap-1.5 shrink-0 rounded-[12px] border border-border-subtle bg-card px-3.5 py-2 text-xs font-semibold text-ink-primary hover:border-coral hover:text-coral transition-colors"
          >
            <Icon className="h-3.5 w-3.5 text-coral shrink-0" />
            <span className="whitespace-nowrap">{item.label}</span>
          </Link>
        );
      })}
    </div>
  );
}

/* ─── 2. Community Activity Ticker ─── */
export function CommunityActivityTicker({
  teasers,
  discussions,
}: {
  teasers: StoryTeaserSummary[];
  discussions: Discussion[];
}) {
  const { t } = useI18n();
  const [idx, setIdx] = useState(0);

  const feedItems = [
    ...teasers.slice(0, 4).map((ts) => ({
      id: `t_${ts.id}`,
      href: ts.storyId ? `/story/${ts.storyId}` : "/codys",
      tag: t("codyTitle", "Cody's"),
      text: `${ts.storyTitle ? `${ts.storyTitle}: ` : ""}"${ts.quoteText.slice(0, 100)}"`,
      author: ts.authorName,
    })),
    ...discussions.slice(0, 4).map((d) => ({
      id: `d_${d.id}`,
      href: `/discussion/${d.id}`,
      tag: t("discussionTitle", "Forum"),
      text: d.title || d.content.slice(0, 100),
      author: d.authorName,
    })),
  ];

  useEffect(() => {
    if (feedItems.length <= 1) return;
    const timer = setInterval(() => {
      setIdx((prev) => (prev + 1) % feedItems.length);
    }, 4500);
    return () => clearInterval(timer);
  }, [feedItems.length]);

  if (feedItems.length === 0) return null;
  const active = feedItems[idx % feedItems.length];

  return (
    <Link
      prefetch={false}
      href={active.href}
      className="folio-bento flex items-center justify-between gap-3 px-4 py-2.5 hover:border-coral transition-colors group"
    >
      <div className="flex items-center gap-2.5 min-w-0">
        <span className="relative flex h-2.5 w-2.5 shrink-0">
          <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-[var(--signal-coral)] opacity-75" />
          <span className="relative inline-flex rounded-full h-2.5 w-2.5 bg-[var(--signal-coral)]" />
        </span>
        <span className="folio-badge folio-badge-coral !text-[10px] shrink-0">
          {active.tag}
        </span>
        <span className="text-xs font-medium text-ink-primary truncate group-hover:text-coral transition-colors">
          {active.text}
        </span>
      </div>
      <div className="hidden sm:flex items-center gap-2 shrink-0 folio-mono text-[11px] text-ink-muted">
        <span className="truncate max-w-[120px]">
          {getAuthorNameDisplay(active.author, t)}
        </span>
        <ArrowRight className="h-3.5 w-3.5 text-coral" />
      </div>
    </Link>
  );
}

/* ─── 3. Continue Reading Client Shelf (Matches home_view.dart) ─── */
interface ContinueItem {
  storyId: string;
  title: string;
  coverUrl: string;
  lastChapterId: string;
  lastChapterTitle: string;
  progress: number;
  isAudio: boolean;
  isInteractive: boolean;
}

export function ContinueReadingClient() {
  const { user, loading } = useAuth();
  const { t } = useI18n();
  const [items, setItems] = useState<ContinueItem[] | null>(null);

  useEffect(() => {
    if (loading) return;
    if (!user) {
      const id = window.setTimeout(() => setItems(null), 0);
      return () => window.clearTimeout(id);
    }

    let cancelled = false;
    const loadLibrary = async () => {
      try {
        const snap = await getDocs(
          query(
            collection(db, "users", user.uid, "library"),
            orderBy("lastReadAt", "desc"),
            limit(8)
          )
        );
        if (cancelled) return;
        if (snap.empty) {
          setItems([]);
          return;
        }
        const rows = await Promise.all(
          snap.docs.map(async (d) => {
            const lib = d.data() as Record<string, unknown>;
            const storyId = String(lib.storyId || d.id);
            let totalChapters = 1;
            let title = String(lib.title || "");
            let coverUrl = sanitizeCoverUrl(lib.coverUrl);
            let isInteractive = false;
            try {
              const sDoc = await getDoc(doc(db, "stories", storyId));
              if (sDoc.exists()) {
                const sd = sDoc.data() as Record<string, unknown>;
                const stats = (sd.stats as Record<string, unknown>) || {};
                totalChapters = Math.max(
                  1,
                  Number(stats.chapters || sd.chapterCount || 1)
                );
                title = String(sd.title || title);
                coverUrl = sanitizeCoverUrl(sd.coverUrl) || coverUrl;
                isInteractive = String(sd.storyFormat || "") === "interactive";
              }
            } catch {}
            const lastIdx = Number(lib.lastChapterIndex || 0);
            const pct = Math.min(1, Math.max(0.08, (lastIdx + 1) / totalChapters));
            return {
              storyId,
              title,
              coverUrl,
              lastChapterId: String(lib.lastChapterId || ""),
              lastChapterTitle: String(lib.lastChapterTitle || ""),
              progress: pct,
              isAudio: lib.isAudioLast === true,
              isInteractive,
            };
          })
        );
        if (!cancelled) {
          setItems(rows.filter((r) => Boolean(r.storyId)));
        }
      } catch {
        if (!cancelled) setItems([]);
      }
    };

    loadLibrary();
    return () => {
      cancelled = true;
    };
  }, [user, loading]);

  if (!user) return null;

  if (items !== null && items.length === 0) {
    return (
      <Link
        prefetch={false}
        href="/explore"
        className="folio-bento p-4 flex items-center justify-between gap-4 hover:border-coral transition-colors group"
      >
        <div className="flex items-center gap-3.5 min-w-0">
          <div className="h-11 w-11 rounded-[12px] bg-[var(--signal-coral)]/12 text-coral flex items-center justify-center shrink-0">
            <BookOpen className="h-5 w-5" />
          </div>
          <div className="min-w-0">
            <div className="folio-display text-sm font-bold text-ink-primary">
              {t("startReading", "Start Reading")}
            </div>
            <p className="text-xs text-ink-secondary truncate">
              {t("waitingToBeDiscovered", "Waiting to be discovered")}
            </p>
          </div>
        </div>
        <ArrowRight className="h-4 w-4 text-coral shrink-0 group-hover:translate-x-0.5 transition-transform" />
      </Link>
    );
  }

  if (!items || items.length === 0) return null;

  return (
    <section className="space-y-3.5">
      <div className="flex items-center justify-between gap-2">
        <div className="flex items-center gap-2.5">
          <span className="h-5 w-1.5 rounded-full bg-[var(--signal-coral)]" />
          <h2 className="folio-display text-lg sm:text-xl font-bold text-ink-primary">
            {t("continueReading", "CONTINUE READING")}
          </h2>
        </div>
        <Link
          prefetch={false}
          href="/library"
          className="text-xs font-semibold text-ink-secondary hover:text-coral transition-colors inline-flex items-center gap-1"
        >
          <span>{t("library", "Library")}</span>
          <ArrowRight className="h-3.5 w-3.5" />
        </Link>
      </div>

      <div className="flex gap-3.5 overflow-x-auto folio-scroll pb-2">
        {items.map((item) => {
          const href = item.lastChapterId
            ? `/read/${item.storyId}/${item.lastChapterId}`
            : `/story/${item.storyId}`;
          const pctLabel = Math.round(item.progress * 100);
          return (
            <Link
              prefetch={false}
              key={item.storyId}
              href={href}
              className="folio-bento folio-bento-interactive w-[265px] shrink-0 p-3 flex items-center gap-3 group"
            >
              <div className="folio-cover-wrap h-20 w-14 shrink-0 rounded-[8px]">
                <SafeImg
                  src={item.coverUrl}
                  alt={getStoryTitleDisplay(item.title, t)}
                  className="h-full w-full object-cover"
                  fallback={
                    <div className="h-full w-full flex items-center justify-center bg-elevated">
                      <BookOpen className="h-5 w-5 text-coral" />
                    </div>
                  }
                />
              </div>
              <div className="min-w-0 flex-1 space-y-1.5">
                <div className="flex items-center gap-1.5">
                  {item.isAudio && (
                    <span className="folio-badge folio-badge-petrol !text-[9px] !py-0.5">
                      <Headphones className="h-2.5 w-2.5" />
                      {t("webAudioBadge", "AUDIO")}
                    </span>
                  )}
                  {item.isInteractive && (
                    <span className="folio-badge folio-badge-coral !text-[9px] !py-0.5">
                      {t("badgeInteractive", "INTERACTIVE")}
                    </span>
                  )}
                </div>
                <div className="folio-display text-xs sm:text-sm font-bold text-ink-primary truncate group-hover:text-coral transition-colors">
                  {getStoryTitleDisplay(item.title, t)}
                </div>
                <div className="text-[11px] text-ink-secondary truncate">
                  {item.lastChapterTitle || t("whereYouLeftOff", "Where you left off")}
                </div>
                <div className="flex items-center gap-2 pt-0.5">
                  <div className="h-1.5 flex-1 rounded-full bg-elevated overflow-hidden">
                    <div
                      className="h-full rounded-full bg-[var(--signal-coral)]"
                      style={{ width: `${pctLabel}%` }}
                    />
                  </div>
                  <span className="folio-mono text-[10px] font-bold text-ink-muted">
                    %{pctLabel}
                  </span>
                </div>
              </div>
            </Link>
          );
        })}
      </div>
    </section>
  );
}

/* ─── 4. Cinematic Layered Hero Stage + Community Pulse Contrast Column ─── */
export function HeroCarouselSlider({
  featured,
  discussions,
  teasers,
}: {
  featured: Story[];
  discussions: Discussion[];
  teasers: StoryTeaserSummary[];
}) {
  const { t } = useI18n();
  const { user, savedStoryIds, setSavedStoryLocal } = useAuth();
  const router = useRouter();
  const [activeSlide, setActiveSlide] = useState(0);
  const [savingId, setSavingId] = useState<string | null>(null);

  useEffect(() => {
    if (featured.length <= 1) return;
    const timer = setInterval(() => {
      setActiveSlide((prev) => (prev + 1) % featured.length);
    }, 7000);
    return () => clearInterval(timer);
  }, [featured.length]);

  const currentStory = featured[activeSlide % Math.max(1, featured.length)] || null;

  const isSaved = Boolean(user?.uid && currentStory && savedStoryIds.has(currentStory.id));

  const handleToggleHeroSave = async () => {
    if (!currentStory) return;
    if (!user?.uid) {
      router.push("/login");
      return;
    }
    if (savingId === currentStory.id) return;
    const sid = currentStory.id;
    const nextVal = !isSaved;
    setSavingId(sid);
    setSavedStoryLocal(sid, nextVal);
    try {
      const ref = doc(db, "users", user.uid, "library", sid);
      if (nextVal) {
        await setDoc(
          ref,
          {
            storyId: sid,
            title: currentStory.title,
            coverUrl: currentStory.coverUrl || "",
            authorName: currentStory.authorName || "",
            isSaved: true,
            addedAt: serverTimestamp(),
            lastReadAt: serverTimestamp(),
          },
          { merge: true }
        );
      } else {
        await deleteDoc(ref);
      }
    } catch {
      setSavedStoryLocal(sid, !nextVal);
    } finally {
      setSavingId(null);
    }
  };

  return (
    <section className="grid grid-cols-1 gap-5 lg:grid-cols-12">
      {/* Main Cinematic Layered Hero Stage */}
      <div className="lg:col-span-8 folio-dark-stage p-5 sm:p-8 flex flex-col justify-between min-h-[380px]">
        {/* Blurred Cover Ambient Backdrop */}
        {currentStory?.coverUrl && (
          <div
            aria-hidden="true"
            className="pointer-events-none absolute inset-0 overflow-hidden"
          >
            <SafeImg
              src={currentStory.coverUrl}
              alt=""
              className="h-full w-full object-cover scale-125 blur-3xl opacity-35 saturate-150 transition-all duration-700"
            />
            <div className="absolute inset-0 bg-gradient-to-br from-[#0D0F14]/90 via-[#121621]/82 to-[#1D1214]/92" />
          </div>
        )}
        {/* Coral / Petrol Editorial Ambient Glows */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-24 -right-20 h-72 w-72 rounded-full bg-[#FF623D]/20 blur-3xl"
        />
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -bottom-24 -left-20 h-64 w-64 rounded-full bg-[#3FA7B8]/18 blur-3xl"
        />

        {currentStory ? (
          <div className="relative z-10 flex flex-col justify-between h-full gap-6">
            <div className="flex flex-col sm:flex-row gap-6 items-start">
              {/* 3D Shadowed Cover Bookplate */}
              <Link
                prefetch={false}
                href={getStoryHref(currentStory)}
                className="folio-cover-wrap folio-book-3d !border-white/20 w-44 sm:w-52 aspect-[2/3] shrink-0 mx-auto sm:mx-0 block group transition-transform duration-300 hover:-translate-y-1 hover:rotate-[-0.8deg]"
              >
                <SafeImg
                  src={currentStory.coverUrl}
                  alt={getStoryTitleDisplay(currentStory.title, t)}
                  loading="eager"
                  className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.04]"
                  fallback={
                    <div className="flex h-full w-full items-center justify-center bg-[#1A1E28] p-4">
                      <BookOpen className="h-10 w-10 text-[#FF623D]" />
                    </div>
                  }
                />
                <span className="absolute left-2.5 top-2.5 rounded-[7px] bg-black/75 border border-white/20 px-2 py-0.5 folio-mono text-[10px] font-extrabold text-white backdrop-blur-md">
                  #{activeSlide + 1}
                </span>
              </Link>

              <div className="flex-1 min-w-0 space-y-3.5">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex flex-wrap items-center gap-1.5">
                    <span className="inline-flex items-center gap-1.5 rounded-[7px] bg-[#FF623D] px-2.5 py-1 folio-mono text-[10px] font-extrabold uppercase tracking-wider text-white shadow-sm">
                      <Sparkles className="h-3 w-3" />
                      {t("editorsChoice", "EDITOR'S CHOICE")}
                    </span>
                    {currentStory.categories[0] && (
                      <Link
                        prefetch={false}
                        href={`/explore?category=${encodeURIComponent(currentStory.categories[0])}`}
                        className="inline-flex items-center rounded-[7px] bg-white/10 border border-white/15 px-2.5 py-1 folio-mono text-[10px] font-bold uppercase text-white/90 hover:border-[#FF623D] hover:text-white transition-colors backdrop-blur-sm"
                      >
                        {getTranslatedCategory(currentStory.categories[0], t)}
                      </Link>
                    )}
                    {currentStory.isOriginal && (
                      <span className="inline-flex items-center rounded-[7px] bg-[#3FA7B8]/25 border border-[#3FA7B8]/40 px-2 py-1 folio-mono text-[10px] font-bold uppercase text-[#8BE4F2]">
                        {t("badgeOriginal", "ORIGINAL")}
                      </span>
                    )}
                    {currentStory.hasAudio && (
                      <span className="inline-flex items-center gap-1 rounded-[7px] bg-[#0E4D64]/80 border border-[#3FA7B8]/40 px-2 py-1 folio-mono text-[10px] font-bold uppercase text-white">
                        <Headphones className="h-3 w-3" />
                        {t("webAudioBadge", "AUDIO")}
                      </span>
                    )}
                    {currentStory.storyFormat === "interactive" && (
                      <span className="inline-flex items-center gap-1 rounded-[7px] bg-violet-500/30 border border-violet-400/40 px-2 py-1 folio-mono text-[10px] font-bold uppercase text-violet-200">
                        <GitBranch className="h-3 w-3" />
                        {t("badgeInteractive", "INTERACTIVE")}
                      </span>
                    )}
                    {currentStory.isCompleted && (
                      <span className="inline-flex items-center gap-1 rounded-[7px] bg-emerald-500/25 border border-emerald-400/40 px-2 py-1 folio-mono text-[10px] font-bold uppercase text-emerald-200">
                        <CheckCircle2 className="h-3 w-3" />
                        {t("completed", "COMPLETED")}
                      </span>
                    )}
                  </div>

                  {featured.length > 1 && (
                    <div className="flex items-center gap-1 shrink-0">
                      <button
                        type="button"
                        onClick={() =>
                          setActiveSlide((prev) =>
                            (prev - 1 + featured.length) % featured.length
                          )
                        }
                        aria-label={t("previous", "Previous")}
                        className="h-8 w-8 rounded-lg border border-white/15 bg-white/10 flex items-center justify-center text-white/80 hover:text-white hover:border-[#FF623D] hover:bg-[#FF623D]/20 transition-colors cursor-pointer backdrop-blur-sm"
                      >
                        <ChevronLeft className="h-4 w-4" />
                      </button>
                      <button
                        type="button"
                        onClick={() =>
                          setActiveSlide((prev) => (prev + 1) % featured.length)
                        }
                        aria-label={t("next", "Next")}
                        className="h-8 w-8 rounded-lg border border-white/15 bg-white/10 flex items-center justify-center text-white/80 hover:text-white hover:border-[#FF623D] hover:bg-[#FF623D]/20 transition-colors cursor-pointer backdrop-blur-sm"
                      >
                        <ChevronRight className="h-4 w-4" />
                      </button>
                    </div>
                  )}
                </div>

                <h1 className="folio-display text-2xl sm:text-3xl lg:text-[38px] font-extrabold leading-[1.08] tracking-tight text-white">
                  <Link
                    prefetch={false}
                    href={getStoryHref(currentStory)}
                    className="hover:text-[#FF7E5F] transition-colors"
                  >
                    {getStoryTitleDisplay(currentStory.title, t)}
                  </Link>
                </h1>

                <div className="flex flex-wrap items-center gap-3 text-xs sm:text-sm text-white/75">
                  <span>
                    {t("author", "Author")}:{" "}
                    {currentStory.authorId ? (
                      <Link
                        prefetch={false}
                        href={`/user/${currentStory.authorId}`}
                        className="font-semibold text-white hover:text-[#FF623D] transition-colors"
                      >
                        {getAuthorNameDisplay(currentStory.authorName, t)}
                      </Link>
                    ) : (
                      <strong className="text-white">
                        {getAuthorNameDisplay(currentStory.authorName, t)}
                      </strong>
                    )}
                  </span>
                  <span className="folio-mono text-xs text-white/70 inline-flex items-center gap-1">
                    <Eye className="h-3.5 w-3.5 text-white/60" />
                    {formatCompactNumber(currentStory.stats.views)}
                  </span>
                  <span className="folio-mono text-xs text-white/70 inline-flex items-center gap-1">
                    <Heart className="h-3.5 w-3.5 text-[#FF623D]" />
                    {formatCompactNumber(currentStory.stats.likes)}
                  </span>
                  {currentStory.stats.chapters > 0 && (
                    <span className="folio-mono text-xs text-white/70 inline-flex items-center gap-1">
                      <BookOpen className="h-3.5 w-3.5 text-[#3FA7B8]" />
                      {t("homeChaptersShort", "{count} ch", {
                        count: currentStory.stats.chapters,
                      })}
                    </span>
                  )}
                  {typeof currentStory.stats.rating === "number" &&
                    currentStory.stats.rating > 0 && (
                      <span className="folio-mono text-xs text-amber-300 inline-flex items-center gap-1 font-bold">
                        <Star className="h-3.5 w-3.5 fill-amber-300" />
                        {currentStory.stats.rating.toFixed(1)}
                      </span>
                    )}
                </div>

                {currentStory.summary && (
                  <p className="text-sm leading-relaxed text-white/80 line-clamp-3 max-w-2xl">
                    {currentStory.summary}
                  </p>
                )}

                <div className="flex flex-wrap items-center gap-2.5 pt-1.5">
                  <Link
                    prefetch={false}
                    href={getStoryHref(currentStory)}
                    className="folio-btn !bg-[#FF623D] !text-white hover:brightness-110 !py-2.5 !px-5 !text-xs sm:!text-sm shadow-lg shadow-[#FF623D]/25"
                  >
                    <span>{t("startReading", "Start Reading")}</span>
                    <ArrowRight className="h-4 w-4" />
                  </Link>
                  <button
                    type="button"
                    onClick={handleToggleHeroSave}
                    className={`folio-btn !py-2.5 !px-4 !text-xs sm:!text-sm border backdrop-blur-md transition-colors ${
                      isSaved
                        ? "!bg-white !text-[#111110] !border-white"
                        : "!bg-white/10 !text-white !border-white/20 hover:!bg-white/20"
                    }`}
                  >
                    <Bookmark
                      className={`h-4 w-4 ${isSaved ? "fill-current text-[#E84A27]" : ""}`}
                    />
                    <span>
                      {isSaved
                        ? t("homeSavedToLibrary", "Saved")
                        : t("homeQuickSave", "Save")}
                    </span>
                  </button>
                  <Link
                    prefetch={false}
                    href="/explore"
                    className="folio-btn !bg-transparent !text-white/85 !border-white/15 hover:!border-white/40 hover:!text-white !py-2.5 !px-4 !text-xs sm:!text-sm"
                  >
                    <Compass className="h-4 w-4 text-[#3FA7B8]" />
                    <span>{t("explore", "Explore")}</span>
                  </Link>
                </div>
              </div>
            </div>

            {/* Glassmorphic Thumbnail Switcher Bar */}
            {featured.length > 1 && (
              <div className="pt-4 border-t border-white/12">
                <div className="grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-5 gap-2.5">
                  {featured.slice(0, 5).map((item, idx) => {
                    const isCurr = idx === activeSlide;
                    return (
                      <button
                        key={item.id}
                        type="button"
                        onClick={() => setActiveSlide(idx)}
                        className={`flex items-center gap-2 rounded-[12px] border p-1.5 text-left transition-all cursor-pointer backdrop-blur-sm ${
                          isCurr
                            ? "border-[#FF623D] bg-[#FF623D]/20 shadow-md"
                            : "border-white/12 bg-white/[0.06] hover:bg-white/[0.12] hover:border-white/25"
                        }`}
                      >
                        <div className="h-10 w-7 shrink-0 overflow-hidden rounded-[6px] bg-black/40">
                          <SafeImg
                            src={item.coverUrl}
                            alt={getStoryTitleDisplay(item.title, t)}
                            className="h-full w-full object-cover"
                          />
                        </div>
                        <div className="min-w-0">
                          <div className="truncate text-[11px] font-bold text-white">
                            {getStoryTitleDisplay(item.title, t)}
                          </div>
                          <div className="truncate text-[10px] text-white/60">
                            {getAuthorNameDisplay(item.authorName, t)}
                          </div>
                        </div>
                      </button>
                    );
                  })}
                </div>
              </div>
            )}
          </div>
        ) : (
          <div className="relative z-10 py-12 text-center space-y-4">
            <span className="folio-badge folio-badge-coral">CODEX</span>
            <h1 className="folio-display text-3xl font-bold text-white">
              {t("webTagline", "Read, Write & Explore")}
            </h1>
            <Link prefetch={false} href="/explore" className="folio-btn folio-btn-coral">
              {t("explore", "Explore")}
            </Link>
          </div>
        )}
      </div>

      {/* Right Side Contrast Dark Community Pulse Column */}
      <div className="lg:col-span-4 flex flex-col gap-4">
        <div className="folio-dark-stage p-5 sm:p-6 flex-1 flex flex-col justify-between">
          <div className="space-y-4">
            <div className="flex items-center justify-between">
              <span className="inline-flex items-center gap-1.5 rounded-[6px] bg-[#FF623D] px-2.5 py-1 folio-mono text-[10px] font-bold text-white uppercase">
                {t("tutorialHomeForumTitle", "Forum & Discussion")}
              </span>
              <Link
                prefetch={false}
                href="/discussions"
                className="text-xs font-semibold text-white/75 hover:text-white inline-flex items-center gap-1"
              >
                <span>{t("discussionsTab", "Forum")}</span>
                <ArrowRight className="h-3.5 w-3.5" />
              </Link>
            </div>

            <div className="space-y-2.5">
              {discussions.slice(0, 4).map((post) => (
                <Link
                  prefetch={false}
                  key={post.id}
                  href={`/discussion/${post.id}`}
                  className="block rounded-[13px] border border-white/12 bg-white/[0.05] p-3 hover:border-[#FF623D]/70 hover:bg-white/[0.09] transition-colors"
                >
                  <p className="text-xs sm:text-sm font-medium text-white line-clamp-2 leading-snug">
                    {post.title || post.content}
                  </p>
                  <div className="mt-1.5 flex items-center justify-between text-[11px] text-white/60 folio-mono">
                    <span className="truncate max-w-[140px]">
                      {getAuthorNameDisplay(post.authorName, t)}
                    </span>
                    <span className="inline-flex items-center gap-1">
                      <MessageSquare className="h-3 w-3" />
                      {post.commentCount} · {formatRelativeTr(post.timestamp, t)}
                    </span>
                  </div>
                </Link>
              ))}
            </div>

            {teasers[0] && (
              <Link
                prefetch={false}
                href="/codys"
                className="flex items-center justify-between gap-2 rounded-[13px] border border-[#FF623D]/40 bg-[#FF623D]/15 px-3.5 py-3 text-xs font-semibold text-white hover:bg-[#FF623D]/25 transition-colors"
              >
                <span className="flex items-center gap-2 min-w-0">
                  <Flame className="h-4 w-4 text-[#FF623D] shrink-0" />
                  <span className="truncate">
                    {teasers[0].storyTitle || t("codyTitle", "Cody's")}
                  </span>
                </span>
                <ArrowRight className="h-3.5 w-3.5 text-[#FF623D] shrink-0" />
              </Link>
            )}
          </div>
        </div>
      </div>
    </section>
  );
}

/* ─── 5. Community Daily Quote Card (Matches CommunityQuoteCard) ─── */
export function DailyQuoteInteractive({ quote }: { quote: DailyQuoteItem }) {
  const { t } = useI18n();
  const [copied, setCopied] = useState(false);

  const handleCopy = async () => {
    try {
      await navigator.clipboard.writeText(`"${quote.quote}" — ${quote.author}`);
      setCopied(true);
      setTimeout(() => setCopied(false), 1800);
    } catch {}
  };

  const handleShare = async () => {
    try {
      if (navigator.share) {
        await navigator.share({
          title: quote.storyTitle || "Codex",
          text: `"${quote.quote}" — ${quote.author}`,
          url: window.location.href,
        });
        return;
      }
      await handleCopy();
    } catch {}
  };

  return (
    <section className="folio-bento p-5 sm:p-7 relative overflow-hidden">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div className="space-y-2.5 flex-1">
          <div className="flex items-center gap-2">
            <span className="folio-badge folio-badge-coral">
              <QuoteIcon className="h-3 w-3" />
              {t("webDailyQuoteBadge", "QUOTE OF THE DAY")}
            </span>
            {quote.storyTitle && (
              <span className="folio-mono text-[11px] text-ink-muted truncate">
                {quote.storyTitle}
              </span>
            )}
          </div>
          <blockquote className="folio-serif text-lg sm:text-2xl italic font-medium leading-relaxed text-ink-primary">
            “{quote.quote}”
          </blockquote>
          <div className="flex items-center justify-between gap-3 pt-1">
            <cite className="not-italic folio-mono text-xs font-bold uppercase tracking-wider text-coral">
              — {quote.author}
            </cite>
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={handleCopy}
                className="h-8 px-2.5 rounded-[9px] border border-border-subtle bg-canvas text-xs font-semibold text-ink-secondary hover:text-coral hover:border-coral inline-flex items-center gap-1 cursor-pointer"
              >
                {copied ? <Check className="h-3.5 w-3.5 text-emerald-500" /> : <Copy className="h-3.5 w-3.5" />}
                <span>{copied ? t("copied", "Copied") : t("copy", "Copy")}</span>
              </button>
              <button
                type="button"
                onClick={handleShare}
                className="h-8 px-2.5 rounded-[9px] border border-border-subtle bg-canvas text-xs font-semibold text-ink-secondary hover:text-coral hover:border-coral inline-flex items-center gap-1 cursor-pointer"
              >
                <Share2 className="h-3.5 w-3.5" />
                <span>{t("share", "Share")}</span>
              </button>
              {quote.storyId && (
                <Link
                  prefetch={false}
                  href={`/story/${quote.storyId}`}
                  className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                >
                  {t("read", "Read")}
                </Link>
              )}
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}

/* ─── 6. Reading Streak Client Monolith (Matches ReadingStreakCard) ─── */
export function ReadingStreakClient() {
  const { user, profile } = useAuth();
  const { t } = useI18n();

  if (!user) return null;

  // Reuse AuthProvider's live users/{uid} stream + fix midnight reset & custom target!
  const rawProfile = (profile || {}) as Record<string, unknown>;
  const rawStats = (profile?.stats || {}) as Record<string, unknown>;
  const rawStreaks = (rawProfile.streaks as Record<string, unknown> | undefined) || {};
  const rStreak = (rawStreaks.reading as Record<string, unknown> | undefined) || {};
  const streak =
    Number(
      rStreak.current ??
        rawProfile.readingStreak ??
        rawProfile.streak ??
        rawStats.readingStreak ??
        rawStats.streak ??
        0
    ) || 0;
  const now = new Date();
  const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
  const lastReadDate = String(rStreak.lastDate || rawProfile.lastReadingDate || "");
  const rawMins =
    Number(
      rStreak.todayMinutes ??
        rawProfile.dailyReadingMinutes ??
        rawProfile.todayMinutes ??
        rawStats.dailyReadingMinutes ??
        0
    ) || 0;
  const mins = lastReadDate === todayKey ? rawMins : 0;
  const targetMins = Math.max(
    5,
    Math.min(180, Number(rStreak.dailyTargetMinutes ?? rawStats.dailyTargetMinutes ?? 25) || 25)
  );
  const pct = Math.min(100, Math.round((mins / targetMins) * 100));

  return (
    <Link
      prefetch={false}
      href="/challenges"
      className="folio-bento folio-bento-interactive p-4 flex items-center gap-4 border-coral/40"
    >
      <div className="h-14 w-14 rounded-[14px] bg-[var(--signal-coral)] text-white flex flex-col items-center justify-center shrink-0 shadow-sm">
        <Flame className="h-4.5 w-4.5" />
        <span className="folio-mono text-sm font-extrabold leading-none mt-0.5">
          {streak}
        </span>
      </div>
      <div className="min-w-0 flex-1 space-y-1.5">
        <div className="flex items-center justify-between gap-2">
          <span className="folio-display text-sm sm:text-base font-bold text-ink-primary">
            {t("webReadingStreakTitle", "Daily Reading Goal")}
          </span>
          <span className="folio-mono text-xs font-bold text-coral">
            {mins} / {targetMins} {t("minutesShort", "min")} (%{pct})
          </span>
        </div>
        <div className="h-2 w-full rounded-full bg-elevated overflow-hidden">
          <div
            className="h-full rounded-full bg-[var(--signal-coral)] transition-all duration-300"
            style={{ width: `${pct}%` }}
          />
        </div>
      </div>
      <ArrowRight className="h-4 w-4 text-coral shrink-0" />
    </Link>
  );
}

/* ─── 7. Admin Banner Ad Slot ─── */
export function AdminBannerAdSlot() {
  const { user, profile, loading: authLoading } = useAuth();
  const {
    adsEnabled,
    adBannerImageUrl,
    adBannerTitle,
    adBannerDescription,
    adBannerTargetUrl,
  } = usePlatformConfig();
  const { t } = useI18n();

  if (
    !adsEnabled ||
    authLoading ||
    (Boolean(user) && profile === null) ||
    isActivePremiumUser(profile)
  ) {
    return null;
  }

  if (adBannerImageUrl && adBannerTargetUrl) {
    return (
      <a
        href={adBannerTargetUrl}
        target="_blank"
        rel="noopener noreferrer"
        className="folio-bento p-3.5 sm:p-4 flex items-center justify-between gap-4 hover:border-coral transition-colors group"
      >
        <div className="flex items-center gap-3.5 min-w-0">
          <SafeImg
            src={adBannerImageUrl}
            alt={adBannerTitle || "Sponsored"}
            className="h-14 w-24 rounded-[10px] object-cover shrink-0 border border-border-subtle"
          />
          <div className="min-w-0">
            <span className="folio-mono text-[9px] uppercase text-ink-muted">
              {t("sponsored", "SPONSORED")}
            </span>
            {adBannerTitle && (
              <div className="folio-display text-sm font-bold text-ink-primary truncate group-hover:text-coral">
                {adBannerTitle}
              </div>
            )}
            {adBannerDescription && (
              <p className="text-xs text-ink-secondary truncate">
                {adBannerDescription}
              </p>
            )}
          </div>
        </div>
        <ArrowRight className="h-4 w-4 text-coral shrink-0" />
      </a>
    );
  }

  return <AdSenseSlot variant="banner" />;
}
