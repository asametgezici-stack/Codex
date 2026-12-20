"use client";

import React, { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import { httpsCallable } from "firebase/functions";
import {
  Award,
  BookOpen,
  ChevronLeft,
  ChevronRight,
  Compass,
  Download,
  Flame,
  Heart,
  PenTool,
  RefreshCw,
  Share2,
  Sparkles,
} from "lucide-react";
import { functions } from "@/lib/firebase-client";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";

interface WrappedData {
  periodKey: string;
  isMonthly?: boolean;
  storiesRead: number;
  chaptersRead: number;
  savedBooksCount: number;
  wordsRead: number;
  wordsWritten: number;
  totalReadMinutes: number;
  maxStreak: number;
  topPercentile: number;
  topGenre: string;
  topAuthor: string;
  genreBreakdown?: Array<{ genre: string; score: number }>;
  coverCollage?: string[];
  novelsEquivalent?: number;
  archetype?: string;
  coinsSupported?: number;
  authorsSupportedCount?: number;
}

export default function CodexWrappedPage() {
  const { user, loading } = useAuth();
  const { t } = useI18n();

  const now = new Date();
  const [monthlyMode, setMonthlyMode] = useState(false);
  const periodKey = monthlyMode
    ? `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}`
    : `${now.getFullYear()}`;

  const [data, setData] = useState<WrappedData | null>(null);
  const [fetching, setFetching] = useState(true);
  const [slideIdx, setSlideIdx] = useState(0);
  const [bonusClaimed, setBonusClaimed] = useState(false);
  const [statusMsg, setStatusMsg] = useState("");

  const loadWrapped = useCallback(
    async (forceRefresh = false) => {
      if (!user) return;
      setFetching(true);
      try {
        const fn = httpsCallable(functions, "getOrBuildWrappedSnapshot");
        const res = (await fn({ periodKey, forceRefresh })) as {
          data?: { wrapped?: WrappedData };
        };
        if (res.data?.wrapped) {
          setData(res.data.wrapped);
          setSlideIdx(0);
        }
      } catch (_) {
        // graceful empty
      } finally {
        setFetching(false);
      }
    },
    [user, periodKey]
  );

  useEffect(() => {
    if (!loading && user) {
      loadWrapped(false);
    } else if (!loading) {
      setFetching(false);
    }
  }, [loading, user, loadWrapped]);

  const formatDuration = (mins: number) => {
    if (mins < 60) return `${mins} ${t("ecoV2WrappedMinUnit", "min")}`;
    const h = Math.floor(mins / 60);
    const m = mins % 60;
    return m === 0
      ? `${h} ${t("ecoV2WrappedHourUnit", "h")}`
      : `${h} ${t("ecoV2WrappedHourUnit", "h")} ${m} ${t("ecoV2WrappedMinUnit", "min")}`;
  };

  const archetypeLabel = (k?: string) => {
    switch (k) {
      case "architect":
        return t("ecoV2WrappedArchArchitect", "World Architect");
      case "flame_keeper":
        return t("ecoV2WrappedArchFlameKeeper", "Flame Keeper");
      case "marathoner":
        return t("ecoV2WrappedArchMarathoner", "Chapter Marathoner");
      case "polymath":
        return t("ecoV2WrappedArchPolymath", "Genre Polymath");
      case "night_owl":
        return t("ecoV2WrappedArchNightOwl", "Midnight Page-Turner");
      default:
        return t("ecoV2WrappedArchExplorer", "Story Explorer");
    }
  };

  const exportNocturnalPng = async (ratio: "square" | "story") => {
    if (!data) return;
    const w = 1080;
    const h = ratio === "story" ? 1920 : 1080;
    const canvas = document.createElement("canvas");
    canvas.width = w;
    canvas.height = h;
    const ctx = canvas.getContext("2d");
    if (!ctx) return;

    const grad = ctx.createLinearGradient(0, 0, w, h);
    grad.addColorStop(0, "#0E1017");
    grad.addColorStop(0.55, "#1A1412");
    grad.addColorStop(1, "#0B0D13");
    ctx.fillStyle = grad;
    ctx.fillRect(0, 0, w, h);

    // Subtle coral/gold border frame
    ctx.strokeStyle = "rgba(249, 115, 22, 0.55)";
    ctx.lineWidth = 4;
    ctx.strokeRect(48, 48, w - 96, h - 96);

    ctx.fillStyle = "#F97316";
    ctx.font = "700 28px monospace";
    ctx.fillText(`CODEX WRAPPED · ${data.periodKey}`, 96, 150);

    ctx.fillStyle = "#FAF7F2";
    ctx.font = "700 68px Georgia, serif";
    ctx.fillText(archetypeLabel(data.archetype), 96, 250);

    ctx.fillStyle = "#D4AF37";
    ctx.font = "700 36px monospace";
    ctx.fillText(
      t("wrappedTopPercentile", "Top {percentile}%", {
        percentile: String(data.topPercentile || 50),
      }),
      96,
      320
    );

    const rows = [
      [t("stories", "Stories"), String(data.storiesRead)],
      [t("chapters", "Chapters"), String(data.chaptersRead)],
      [t("words", "Words Read"), data.wordsRead.toLocaleString()],
      [t("ecoV2AnalyticsAvgReadTime", "Read Time"), formatDuration(data.totalReadMinutes)],
      [t("ecoV2ReadingStreakTab", "Best Streak"), `${data.maxStreak}d`],
      [t("ecoV2WrappedGenreDna", "Top Genre"), data.topGenre || "—"],
    ];

    let y = ratio === "story" ? 500 : 420;
    const step = ratio === "story" ? 165 : 92;
    for (const [label, val] of rows) {
      ctx.fillStyle = "rgba(255,255,255,0.06)";
      ctx.fillRect(96, y - 48, w - 192, step - 24);
      ctx.fillStyle = "#B2B7C4";
      ctx.font = "600 26px sans-serif";
      ctx.fillText(label, 128, y);
      ctx.fillStyle = "#FAF7F2";
      ctx.font = "700 36px Georgia, serif";
      ctx.fillText(val, 520, y + 4);
      y += step;
    }

    ctx.fillStyle = "#72788A";
    ctx.font = "700 24px monospace";
    ctx.fillText("codexstories.com · READ & WRITE", 96, h - 90);

    canvas.toBlob(async (blob) => {
      if (!blob) return;
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = `codex-wrapped-${data.periodKey}-${ratio}.png`;
      a.click();
      URL.revokeObjectURL(url);

      if (!bonusClaimed) {
        try {
          const claimFn = httpsCallable(functions, "claimGrowthReward");
          const r = (await claimFn({
            kind: "wrapped_share",
            periodKey: data.periodKey,
          })) as { data?: { bonusCoinsAwarded?: number; alreadyClaimed?: boolean } };
          setBonusClaimed(true);
          if (!r.data?.alreadyClaimed && (r.data?.bonusCoinsAwarded || 0) > 0) {
            setStatusMsg(t("ecoV2WrappedShareBonusClaimed", "Wrapped Share Bonus Claimed (+5 Bonus Coins)!"));
          }
        } catch (_) {}
      }
    }, "image/png");
  };

  if (loading || fetching) {
    return (
      <div className="mx-auto max-w-4xl px-4 py-16">
        <div className="h-[460px] rounded-[28px] bg-[#0E1017] animate-pulse border border-coral/25" />
      </div>
    );
  }

  if (!user) {
    return (
      <div className="mx-auto max-w-xl px-4 py-20 text-center space-y-4">
        <div className="folio-bento p-8 space-y-4">
          <Sparkles className="h-10 w-10 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">Codex Wrapped</h1>
          <Link prefetch={false} href="/login" className="folio-btn folio-btn-coral inline-flex">
            {t("girisYap", "Sign In")}
          </Link>
        </div>
      </div>
    );
  }

  const hasActivity =
    data &&
    (data.storiesRead > 0 ||
      data.wordsRead > 0 ||
      data.wordsWritten > 0 ||
      data.totalReadMinutes > 0);

  const slides = data
    ? [
        {
          eyebrow: `CODEX WRAPPED · ${data.periodKey}`,
          bigStat: String(data.storiesRead),
          title: archetypeLabel(data.archetype),
          desc: `${data.chaptersRead} ${t("chapters", "chapters").toLowerCase()} · ${formatDuration(data.totalReadMinutes)}`,
          accent: "#F97316",
          icon: BookOpen,
        },
        {
          eyebrow: t("ecoV2WrappedArchetypeTitle", "READER ARCHETYPE").toUpperCase(),
          bigStat:
            data.wordsRead >= 1000
              ? `${(data.wordsRead / 1000).toFixed(1)}K`
              : String(data.wordsRead),
          title: t("wrappedTopPercentile", "Top {percentile}%", {
            percentile: String(data.topPercentile || 50),
          }),
          desc: t("ecoV2WrappedNovelsEq", "Equivalent to {count} full novels", {
            count: String(data.novelsEquivalent ?? 0),
          }),
          accent: "#D4AF37",
          icon: Award,
        },
        {
          eyebrow: t("ecoV2WrappedGenreDna", "STORY DNA").toUpperCase(),
          bigStat: data.topGenre || "—",
          title: data.topAuthor
            ? `${t("ecoV2WrappedTopAuthor", "Favorite Author")}: ${data.topAuthor}`
            : `${data.maxStreak}d ${t("ecoV2ReadingStreakTab", "Streak")}`,
          desc:
            data.wordsWritten > 0
              ? `${data.wordsWritten.toLocaleString()} ${t("words", "words").toLowerCase()} ${t("writer", "written").toLowerCase()}`
              : `${data.savedBooksCount} ${t("libraryV2SavedTab", "Saved")}`,
          accent: "#3FA7B8",
          icon: Compass,
        },
      ]
    : [];

  const cur = slides[Math.min(slideIdx, Math.max(0, slides.length - 1))];

  return (
    <div className="mx-auto max-w-5xl px-4 py-8 sm:px-6 space-y-6">
      {/* Header + Period Toggle */}
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <span className="folio-mono text-[11px] font-bold uppercase tracking-wider text-coral">
            CODEX WRAPPED · {periodKey}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("codexWrappedTitle", "Your Literary Year in Review")}
          </h1>
        </div>
        <div className="flex items-center gap-2">
          <div className="inline-flex rounded-[12px] border border-border-subtle bg-card p-1 text-xs font-bold">
            <button
              type="button"
              onClick={() => setMonthlyMode(false)}
              className={`rounded-[9px] px-3 py-1.5 cursor-pointer ${
                !monthlyMode ? "bg-coral text-white" : "text-ink-muted"
              }`}
            >
              {t("ecoV2WrappedAnnual", "Annual")}
            </button>
            <button
              type="button"
              onClick={() => setMonthlyMode(true)}
              className={`rounded-[9px] px-3 py-1.5 cursor-pointer ${
                monthlyMode ? "bg-coral text-white" : "text-ink-muted"
              }`}
            >
              {t("ecoV2WrappedMonthly", "Monthly")}
            </button>
          </div>
          <button
            type="button"
            onClick={() => loadWrapped(true)}
            className="folio-btn folio-btn-outline !p-2 cursor-pointer"
            title={t("refresh", "Refresh")}
          >
            <RefreshCw className="h-4 w-4 text-coral" />
          </button>
        </div>
      </div>

      {statusMsg && (
        <div className="rounded-[14px] border border-emerald-500/40 bg-emerald-500/12 px-4 py-2.5 text-xs font-bold text-emerald-600 dark:text-emerald-300">
          {statusMsg}
        </div>
      )}

      {!hasActivity || !data ? (
        <div className="rounded-[26px] bg-[#0E1017] text-[#FAF7F2] border border-coral/30 p-12 text-center space-y-4">
          <BookOpen className="h-12 w-12 text-coral mx-auto" />
          <h2 className="folio-display text-2xl font-bold">
            {t("wrappedNotEnoughData", "Read a story to unlock your Codex Wrapped!")}
          </h2>
          <Link prefetch={false} href="/explore" className="folio-btn folio-btn-coral inline-flex">
            {t("explore", "Explore")}
          </Link>
        </div>
      ) : (
        <>
          {/* Nocturnal Obsidian & Gold Foil Interactive Slide Deck */}
          {cur && (
            <div className="relative overflow-hidden rounded-[28px] border border-coral/40 bg-gradient-to-br from-[#151824] via-[#0E1017] to-[#1A1310] text-[#FAF7F2] p-8 sm:p-12 text-center space-y-5 shadow-2xl">
              <div className="flex items-center justify-center gap-1.5 max-w-md mx-auto">
                {slides.map((_, i) => (
                  <button
                    key={i}
                    type="button"
                    onClick={() => setSlideIdx(i)}
                    className={`h-1.5 flex-1 rounded-full cursor-pointer transition-all ${
                      i <= slideIdx ? "bg-coral" : "bg-white/15"
                    }`}
                  />
                ))}
              </div>

              <div
                className="mx-auto flex h-16 w-16 items-center justify-center rounded-full border"
                style={{
                  borderColor: `${cur.accent}88`,
                  backgroundColor: `${cur.accent}22`,
                }}
              >
                <cur.icon className="h-8 w-8" style={{ color: cur.accent }} />
              </div>

              <div
                className="folio-mono text-xs font-bold uppercase tracking-[0.18em]"
                style={{ color: cur.accent }}
              >
                {cur.eyebrow}
              </div>

              <div className="folio-display text-5xl sm:text-6xl font-black tracking-tight text-[#FAF7F2]">
                {cur.bigStat}
              </div>

              <h2 className="folio-display text-2xl font-bold text-[#FAF7F2]">
                {cur.title}
              </h2>
              <p className="text-sm text-[#B2B7C4] max-w-md mx-auto">{cur.desc}</p>

              {slideIdx === 0 && Array.isArray(data.coverCollage) && data.coverCollage.length > 0 && (
                <div className="flex items-center justify-center gap-2.5 pt-2 flex-wrap">
                  {data.coverCollage
                    .map((u) => sanitizeCoverUrl(u))
                    .filter(Boolean)
                    .slice(0, 6)
                    .map((url, idx) => (
                      <div
                        key={`${url}-${idx}`}
                        className="h-24 w-16 rounded-[10px] overflow-hidden border border-[#F97316]/45 shadow-lg bg-white/5"
                      >
                        <SafeImg
                          src={url}
                          alt={`Book ${idx + 1}`}
                          className="h-full w-full object-cover"
                        />
                      </div>
                    ))}
                </div>
              )}

              <div className="flex items-center justify-center gap-3 pt-4">
                <button
                  type="button"
                  disabled={slideIdx === 0}
                  onClick={() => setSlideIdx((i) => Math.max(0, i - 1))}
                  className="rounded-full border border-white/15 bg-white/8 p-2.5 text-white hover:border-coral disabled:opacity-30 cursor-pointer"
                >
                  <ChevronLeft className="h-5 w-5" />
                </button>
                <button
                  type="button"
                  disabled={slideIdx >= slides.length - 1}
                  onClick={() => setSlideIdx((i) => Math.min(slides.length - 1, i + 1))}
                  className="rounded-full border border-white/15 bg-white/8 p-2.5 text-white hover:border-coral disabled:opacity-30 cursor-pointer"
                >
                  <ChevronRight className="h-5 w-5" />
                </button>
              </div>
            </div>
          )}

          {/* Export & +5 Bonus Coins Share Ribbon */}
          <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-3">
            <div className="flex items-center gap-2.5">
              <Share2 className="h-5 w-5 text-coral" />
              <span className="text-sm font-bold">
                {bonusClaimed
                  ? t("ecoV2WrappedShareBonusClaimed", "Wrapped Share Bonus Claimed")
                  : t("ecoV2WrappedShareBonusBtn", "Share & Claim +5 Bonus Coins")}
              </span>
            </div>
            <div className="flex flex-wrap gap-2">
              <button
                type="button"
                onClick={() => exportNocturnalPng("story")}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
              >
                <Download className="h-3.5 w-3.5" />
                <span>{t("ecoV2QuoteRatioStory", "9:16 Story")} PNG</span>
              </button>
              <button
                type="button"
                onClick={() => exportNocturnalPng("square")}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                <Download className="h-3.5 w-3.5" />
                <span>{t("ecoV2QuoteRatioSquare", "1:1 Square")} PNG</span>
              </button>
            </div>
          </div>

          {/* Bento Summary Grid + Genre DNA + Patronage */}
          <div className="grid grid-cols-2 md:grid-cols-4 gap-3.5">
            <div className="folio-bento p-4 space-y-1">
              <Flame className="h-4 w-4 text-coral" />
              <div className="folio-display text-2xl font-bold">{data.maxStreak}d</div>
              <div className="folio-mono text-[10px] text-ink-muted uppercase">
                {t("ecoV2ReadingStreakTab", "Best Streak")}
              </div>
            </div>
            <div className="folio-bento p-4 space-y-1">
              <PenTool className="h-4 w-4 text-petrol" />
              <div className="folio-display text-2xl font-bold">
                {data.wordsWritten.toLocaleString()}
              </div>
              <div className="folio-mono text-[10px] text-ink-muted uppercase">
                {t("ecoV2WritingStreakTab", "Words Written")}
              </div>
            </div>
            <div className="folio-bento p-4 space-y-1">
              <Award className="h-4 w-4 text-amber-500" />
              <div className="folio-display text-2xl font-bold">
                Top {data.topPercentile}%
              </div>
              <div className="folio-mono text-[10px] text-ink-muted uppercase">
                {t("leaderboard", "Global Rank")}
              </div>
            </div>
            <div className="folio-bento p-4 space-y-1">
              <Heart className="h-4 w-4 text-rose-500" />
              <div className="folio-display text-2xl font-bold">
                {data.coinsSupported || 0} C
              </div>
              <div className="folio-mono text-[10px] text-ink-muted uppercase">
                {t("ecoV2WrappedPatronageTitle", "Creators Supported")}
              </div>
            </div>
          </div>

          {data.genreBreakdown && data.genreBreakdown.length > 0 && (
            <div className="folio-bento p-5 space-y-3">
              <h3 className="folio-display text-base font-bold">
                {t("ecoV2WrappedGenreDna", "Story DNA")}
              </h3>
              <div className="space-y-2">
                {data.genreBreakdown.map((g) => {
                  const mx = Math.max(1, data.genreBreakdown?.[0]?.score || 1);
                  const pct = Math.max(6, Math.round((g.score / mx) * 100));
                  return (
                    <div key={g.genre} className="space-y-1">
                      <div className="flex justify-between text-xs font-semibold">
                        <span>{g.genre}</span>
                        <span className="folio-mono text-ink-muted">{g.score}</span>
                      </div>
                      <div className="h-2 rounded-full bg-elevated overflow-hidden">
                        <div
                          className="h-full rounded-full bg-gradient-to-r from-coral to-amber-500"
                          style={{ width: `${pct}%` }}
                        />
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          )}
        </>
      )}
    </div>
  );
}
