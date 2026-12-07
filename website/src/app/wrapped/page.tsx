"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, getDocs } from "firebase/firestore";
import {
  BookOpen,
  ChevronLeft,
  ChevronRight,
  Clock,
  Download,
  Flame,
  Sparkles,
  Trophy,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { formatLocaleNumber, getTranslatedCategory } from "@/lib/i18n/helpers";
import { db } from "@/lib/firebase-client";

function formatReadingDuration(
  rawMinutes: unknown,
  hUnit: string,
  mUnit: string
): string {
  const totalMins = Math.max(0, Math.round(Number(rawMinutes || 0) || 0));
  const hours = Math.floor(totalMins / 60);
  const mins = totalMins % 60;
  if (hours <= 0) {
    return `${totalMins} ${mUnit}`;
  }
  if (mins === 0) {
    return `${hours} ${hUnit}`;
  }
  return `${hours} ${hUnit} ${mins} ${mUnit}`;
}

export default function CodexWrappedPage() {
  const { user, profile, loading } = useAuth();
  const { t, locale } = useI18n();

  const [savedLibraryCount, setSavedLibraryCount] = useState(0);
  const [storiesReadCount, setStoriesReadCount] = useState(0);
  const [chaptersReadCount, setChaptersReadCount] = useState(0);
  const [slide, setSlide] = useState(0);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;
    const year = new Date().getFullYear();

    getDocs(collection(db, "users", user.uid, "library"))
      .then((snap) => {
        if (cancelled) return;
        let saved = 0;
        let readStories = 0;
        let readChapters = 0;

        for (const d of snap.docs) {
          const data = d.data() as Record<string, unknown>;
          const addedAt = data.addedAt;
          const isSaved =
            data.isSaved === true || (data.isSaved !== false && Boolean(addedAt));
          if (isSaved) saved++;

          const chaptersArr = Array.isArray(data.readChapters) ? data.readChapters : [];
          const lastReadDate =
            (data.lastReadAt as { toDate?: () => Date } | undefined)?.toDate?.() ??
            (data.updatedAt as { toDate?: () => Date } | undefined)?.toDate?.() ??
            null;
          const wasRead = Boolean(
            chaptersArr.length > 0 || data.lastChapterId || lastReadDate
          );
          if (wasRead && (!lastReadDate || lastReadDate.getFullYear() === year)) {
            readStories++;
            readChapters += Math.max(chaptersArr.length, data.lastChapterId ? 1 : 0);
          }
        }

        setSavedLibraryCount(saved);
        setStoriesReadCount(readStories);
        setChaptersReadCount(readChapters);
      })
      .catch(() => {});

    return () => {
      cancelled = true;
    };
  }, [user]);

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <Sparkles className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">Codex Wrapped</h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webWrappedLoginDesc",
              "Sign in to view your reading minutes, word stats and favorite genres."
            )}
          </p>
          <Link href="/login?next=%2Fwrapped" className="folio-btn folio-btn-coral">
            {t("login", "Log In")}
          </Link>
        </div>
      </div>
    );
  }

  const stats = (profile?.stats || {}) as Record<string, unknown>;
  const wordsRead = Math.max(0, Math.floor(Number(stats.words || 0) || 0));
  const wordsWritten = Math.max(0, Math.floor(Number(stats.written_words || 0) || 0));
  const readMinsRounded = Math.max(0, Math.round(Number(stats.total_read_minutes || 0) || 0));
  const formattedReadTime = formatReadingDuration(
    readMinsRounded,
    t("durationHourShort", "h"),
    t("durationMinShort", "min")
  );
  const maxStreak = Math.max(
    0,
    Math.floor(Number(stats.max_streak || stats.streak || 0) || 0)
  );
  const effectiveChaptersRead = Math.max(
    chaptersReadCount,
    Math.floor(Number(stats.chapters || 0) || 0)
  );

  // Resolve top genre cleanly from real `genre_affinity`
  let topGenreRaw = "";
  let topGenreScore = 0;
  const rawAffinity = stats.genre_affinity;
  if (rawAffinity && typeof rawAffinity === "object") {
    for (const [g, c] of Object.entries(rawAffinity as Record<string, unknown>)) {
      const n = Number(c || 0) || 0;
      if (n > topGenreScore && g.trim()) {
        topGenreScore = n;
        topGenreRaw = g.trim();
      }
    }
  }
  const topGenreLabel = topGenreRaw ? getTranslatedCategory(topGenreRaw, t) : "";

  const displayName = profile?.name || user?.displayName || t("okur", "Reader");
  const year = new Date().getFullYear();

  const slides = [
    {
      badge: `${year} CODEX WRAPPED`,
      title: t("webWrappedJourneyTitle", "{name} — Your Literary Journey", {
        name: displayName,
      }),
      bigStat: formattedReadTime,
      subtitle: t("webTotalReadingTimeUpper", "TOTAL READING TIME"),
      desc: t(
        "wrappedExploredYearDesc",
        "This year you explored {stories} stories and {chapters} chapters.",
        {
          stories: storiesReadCount,
          chapters: formatLocaleNumber(effectiveChaptersRead, locale),
        }
      ),
      accent: "#E84A27",
    },
    {
      badge: t("wrappedWordMarathon", "WORD MARATHON"),
      title: formatLocaleNumber(wordsRead, locale),
      bigStat: t("webWordsReadUpper", "WORDS READ"),
      subtitle: topGenreLabel
        ? `${t("wrappedTopGenre", "Top Genre").toLocaleUpperCase(locale === "tr" ? "tr-TR" : locale)} · ${topGenreLabel.toLocaleUpperCase(locale === "tr" ? "tr-TR" : locale)}`
        : `${formatLocaleNumber(wordsWritten, locale)} ${t("webWordsWrittenUpper", "WORDS WRITTEN")}`,
      desc: t("wrappedWriterSoulDesc", "Every sentence read and written shaped your unique story DNA."),
      accent: "#0E4D64",
    },
    {
      badge: t("wrappedLongestStreak", "STREAK RECORD"),
      title: t("webDaysCount", "{count} days", { count: maxStreak }),
      bigStat: t("webLongestStreakUpper", "LONGEST STREAK"),
      subtitle: t("webLibraryBooksSaved", "{count} books saved in your library", {
        count: savedLibraryCount,
      }),
      desc: t("wrappedKeepExploring", "Keep the daily reading streak alive!"),
      accent: "#D97706",
    },
  ];

  const activeSlide = slides[slide];

  const exportWrappedPng = () => {
    const canvas = document.createElement("canvas");
    canvas.width = 1080;
    canvas.height = 1080;
    const ctx = canvas.getContext("2d");
    if (!ctx) return;

    ctx.fillStyle = "#111319";
    ctx.fillRect(0, 0, 1080, 1080);

    ctx.fillStyle = "#E84A27";
    ctx.fillRect(80, 100, 920, 12);
    ctx.font = "700 32px monospace";
    ctx.fillText(`CODEX WRAPPED ${year}`, 80, 175);

    ctx.fillStyle = "#FFFFFF";
    ctx.font = "800 54px sans-serif";
    ctx.fillText(displayName.slice(0, 32), 80, 265);

    const cards = [
      { label: t("wrappedReadingTimeUpper", "READING TIME"), val: formattedReadTime, y: 400 },
      { label: t("webWordsReadUpper", "WORDS READ"), val: formatLocaleNumber(wordsRead, locale), y: 560 },
      { label: t("webWordsWrittenUpper", "WORDS WRITTEN"), val: formatLocaleNumber(wordsWritten, locale), y: 720 },
      { label: t("webLongestStreakUpper", "LONGEST STREAK"), val: `${maxStreak} ${t("durationDaysShort", "days")}`, y: 880 },
    ];
    for (const c of cards) {
      ctx.fillStyle = "#A0A6B0";
      ctx.font = "700 24px monospace";
      ctx.fillText(c.label, 80, c.y);
      ctx.fillStyle = "#E84A27";
      ctx.font = "800 52px sans-serif";
      ctx.fillText(c.val, 80, c.y + 56);
    }

    canvas.toBlob((blob) => {
      if (!blob) return;
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = `codex-wrapped-${year}.png`;
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
    }, "image/png");
  };

  return (
    <div className="mx-auto max-w-[1040px] px-4 py-10 sm:px-6 lg:px-8 space-y-8">
      {/* Interactive Multi-Slide Story Deck */}
      <div className="rounded-[28px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-10 space-y-6 border border-white/10 shadow-xl">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <span
            className="folio-badge !text-white !border-transparent uppercase"
            style={{ backgroundColor: activeSlide.accent }}
          >
            {activeSlide.badge}
          </span>
          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={exportWrappedPng}
              className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
            >
              <Download className="h-3.5 w-3.5" />
              <span>{t("webDownloadWrappedCard", "Download Summary Card")}</span>
            </button>
          </div>
        </div>

        <div className="py-4 space-y-3">
          <div className="folio-mono text-xs uppercase tracking-widest opacity-70">
            {activeSlide.subtitle}
          </div>
          <h1 className="folio-display text-3xl sm:text-5xl font-black leading-tight">
            {activeSlide.title}
          </h1>
          <div className="folio-mono text-lg sm:text-xl font-bold text-coral">
            {activeSlide.bigStat}
          </div>
          <p className="text-sm sm:text-base opacity-80 max-w-2xl">
            {activeSlide.desc}
          </p>
        </div>

        {/* Slide Controls */}
        <div className="flex items-center justify-between pt-3 border-t border-white/15">
          <div className="flex items-center gap-1.5">
            {slides.map((_, idx) => (
              <button
                key={idx}
                type="button"
                onClick={() => setSlide(idx)}
                className={`h-2 rounded-full transition-all cursor-pointer ${
                  slide === idx ? "w-8 bg-[var(--signal-coral)]" : "w-2 bg-white/30"
                }`}
              />
            ))}
          </div>
          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setSlide((s) => (s - 1 + slides.length) % slides.length)}
              className="h-9 w-9 rounded-full border border-white/20 flex items-center justify-center hover:border-coral cursor-pointer"
            >
              <ChevronLeft className="h-4 w-4" />
            </button>
            <button
              type="button"
              onClick={() => setSlide((s) => (s + 1) % slides.length)}
              className="h-9 w-9 rounded-full bg-[var(--signal-coral)] text-white flex items-center justify-center cursor-pointer"
            >
              <ChevronRight className="h-4 w-4" />
            </button>
          </div>
        </div>
      </div>

      {/* Summary Bento Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="folio-bento p-6 space-y-2">
          <Clock className="h-5 w-5 text-coral" />
          <div className="folio-mono text-xs text-ink-muted uppercase">
            {t("webTotalReadingTimeUpper", "TOTAL READING TIME")}
          </div>
          <div className="folio-display text-2xl sm:text-3xl font-bold tabular-nums">
            {formattedReadTime}
          </div>
        </div>
        <div className="folio-bento p-6 space-y-2">
          <BookOpen className="h-5 w-5 text-petrol" />
          <div className="folio-mono text-xs text-ink-muted uppercase">
            {t("webWordsReadUpper", "WORDS READ")}
          </div>
          <div className="folio-display text-2xl sm:text-3xl font-bold tabular-nums">
            {formatLocaleNumber(wordsRead, locale)}
          </div>
        </div>
        <div className="folio-bento p-6 space-y-2">
          <Trophy className="h-5 w-5 text-coral" />
          <div className="folio-mono text-xs text-ink-muted uppercase">
            {t("webWordsWrittenUpper", "WORDS WRITTEN")}
          </div>
          <div className="folio-display text-2xl sm:text-3xl font-bold tabular-nums">
            {formatLocaleNumber(wordsWritten, locale)}
          </div>
        </div>
        <div className="folio-bento p-6 space-y-2">
          <Flame className="h-5 w-5 text-petrol" />
          <div className="folio-mono text-xs text-ink-muted uppercase">
            {t("webLongestStreakUpper", "LONGEST STREAK")}
          </div>
          <div className="folio-display text-2xl sm:text-3xl font-bold tabular-nums">
            {t("webDaysCount", "{count} days", { count: maxStreak })}
          </div>
        </div>
      </div>

      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div>
          <div className="folio-mono text-xs text-ink-muted uppercase">
            {t("myLibrary", "MY LIBRARY")}
          </div>
          <div className="folio-display text-xl font-bold mt-0.5">
            {savedLibraryCount === 0
              ? t("wrappedNoLibraryBooks", "No books saved to your library yet")
              : t("webLibraryBooksSaved", "{count} books saved in your library", {
                  count: savedLibraryCount,
                })}
          </div>
          {storiesReadCount > 0 && (
            <p className="folio-mono text-xs text-ink-muted mt-1">
              {t(
                "wrappedReadThisYearStats",
                "Read this year: {stories} stories · {chapters} chapters",
                {
                  stories: storiesReadCount,
                  chapters: formatLocaleNumber(effectiveChaptersRead, locale),
                }
              )}
            </p>
          )}
        </div>
        <div className="flex flex-wrap gap-3">
          <Link href="/library" className="folio-btn folio-btn-coral">
            {t("webGoToMyLibrary", "Go to My Library")}
          </Link>
          <Link href="/explore" className="folio-btn folio-btn-outline">
            {t("webDiscoverNewWork", "Discover New Works")}
          </Link>
        </div>
      </div>
    </div>
  );
}
