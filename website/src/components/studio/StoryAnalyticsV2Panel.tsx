"use client";

import React, { useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { doc, getDoc } from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  Activity,
  BarChart3,
  Clock,
  Coins,
  Eye,
  Flame,
  Globe,
  Headphones,
  Heart,
  Layers,
  Lock,
  MessageSquare,
  RefreshCw,
  Smartphone,
  Sparkles,
  TrendingUp,
  Users,
  Wallet,
} from "lucide-react";
import { db, functions } from "@/lib/firebase-client";
import { useI18n } from "@/components/LocaleProvider";

interface ChapterMetric {
  index?: number;
  title?: string;
  isPaid?: boolean;
  isPremiumOnly?: boolean;
  views?: number;
  completions?: number;
  totalDwellSec?: number;
  likes?: number;
  comments?: number;
  unlocks?: number;
  grossCoins?: number;
  netEarnedCoins?: number;
  reactions?: Record<string, number>;
}

interface DailyPoint {
  views?: number;
  completions?: number;
  dwellSec?: number;
  unlocks?: number;
  netEarnedCoins?: number;
}

interface AnalyticsSummaryDoc {
  schemaVersion?: number;
  totals?: {
    storyViews?: number;
    chapterReads?: number;
    chapterCompletions?: number;
    totalDwellSeconds?: number;
    likes?: number;
    comments?: number;
    libraryAdds?: number;
  };
  revenue?: {
    grossCoins?: number;
    paidCoinsSpent?: number;
    bonusCoinsSpent?: number;
    netEarnedCoins?: number;
    estimatedPayoutTL?: number;
    estimatedPayoutUSD?: number;
    singleChapterUnlocks?: number;
    bulkPurchases?: number;
    bulkChaptersUnlocked?: number;
    tipsCoinsGross?: number;
    tipsCoinsNet?: number;
    patronageCoinsGross?: number;
    patronageCoinsNet?: number;
    lorePassSales?: number;
  };
  chapters?: Record<string, ChapterMetric>;
  daily30?: Record<string, DailyPoint>;
  hourlyUtc?: Record<string, number>;
  audience?: {
    gender?: Record<string, number>;
    age?: Record<string, number>;
    languages?: Record<string, number>;
    platforms?: Record<string, number>;
    modes?: Record<string, number>;
    tiers?: Record<string, number>;
  };
}

interface HeatmapDoc {
  totalSessions?: number;
  completions?: number;
  bucketSize?: number;
  totalParagraphs?: number;
  views?: Record<string, number>;
  totalDwell?: Record<string, number>;
  dropOffs?: Record<string, number>;
}

const summaryCache = new Map<string, { at: number; data: AnalyticsSummaryDoc }>();

function formatMMSS(totalSec: number): string {
  const s = Math.max(0, Math.round(totalSec));
  const m = Math.floor(s / 60);
  const rem = s % 60;
  return `${m}:${String(rem).padStart(2, "0")}`;
}

export default function StoryAnalyticsV2Panel({
  storyId,
  freeChapters = 3,
  isPaidStory = false,
  fallbackViews = 0,
  fallbackLikes = 0,
  fallbackComments = 0,
  fallbackWords = 0,
}: {
  storyId: string;
  freeChapters?: number;
  isPaidStory?: boolean;
  fallbackViews?: number;
  fallbackLikes?: number;
  fallbackComments?: number;
  fallbackWords?: number;
}) {
  const { t, locale } = useI18n();
  const [summary, setSummary] = useState<AnalyticsSummaryDoc | null>(null);
  const [loading, setLoading] = useState(true);
  const [syncing, setSyncing] = useState(false);
  const [trendMetric, setTrendMetric] = useState<"views" | "completions" | "netEarnedCoins">("views");
  const [selectedChapterId, setSelectedChapterId] = useState<string | null>(null);
  const [heatmap, setHeatmap] = useState<HeatmapDoc | null>(null);
  const [loadingHeatmap, setLoadingHeatmap] = useState(false);

  const loadSummary = useCallback(
    async (force = false) => {
      if (!force) {
        const cached = summaryCache.get(storyId);
        if (cached && Date.now() - cached.at < 5 * 60 * 1000) {
          setSummary(cached.data);
          setLoading(false);
          return;
        }
      }
      setLoading(true);
      try {
        const snap = await getDoc(doc(db, "stories", storyId, "analytics", "summary"));
        if (snap.exists()) {
          const d = snap.data() as AnalyticsSummaryDoc;
          summaryCache.set(storyId, { at: Date.now(), data: d });
          setSummary(d);
        } else {
          // Auto-seed 1-read summary from historical data once
          const fn = httpsCallable(functions, "backfillStoryAnalyticsSummary");
          const res = (await fn({ storyId })) as { data?: { summary?: AnalyticsSummaryDoc } };
          if (res.data?.summary) {
            summaryCache.set(storyId, { at: Date.now(), data: res.data.summary });
            setSummary(res.data.summary);
          }
        }
      } catch (_) {
        // Fallback smoothly to story stats
      } finally {
        setLoading(false);
      }
    },
    [storyId]
  );

  useEffect(() => {
    loadSummary(false);
  }, [loadSummary]);

  const handleBackfill = async () => {
    if (syncing) return;
    setSyncing(true);
    try {
      const fn = httpsCallable(functions, "backfillStoryAnalyticsSummary");
      const res = (await fn({ storyId })) as { data?: { summary?: AnalyticsSummaryDoc } };
      if (res.data?.summary) {
        summaryCache.set(storyId, { at: Date.now(), data: res.data.summary });
        setSummary(res.data.summary);
      }
    } finally {
      setSyncing(false);
    }
  };

  const openChapterHeatmap = async (cid: string) => {
    if (selectedChapterId === cid) {
      setSelectedChapterId(null);
      return;
    }
    setSelectedChapterId(cid);
    setLoadingHeatmap(true);
    setHeatmap(null);
    try {
      const snap = await getDoc(
        doc(db, "stories", storyId, "chapters", cid, "analytics", "heatmap")
      );
      setHeatmap(snap.exists() ? (snap.data() as HeatmapDoc) : null);
    } catch (_) {
      setHeatmap(null);
    } finally {
      setLoadingHeatmap(false);
    }
  };

  const totals = summary?.totals || {};
  const rev = summary?.revenue || {};
  const storyViews = Math.max(Number(totals.storyViews || 0), fallbackViews);
  const chapterReads = Math.max(Number(totals.chapterReads || 0), storyViews);
  const chapterCompletions = Number(totals.chapterCompletions || 0);
  const completionPct =
    chapterReads > 0 ? Math.min(100, Math.round((chapterCompletions / chapterReads) * 100)) : 0;
  const avgDwellSec =
    chapterReads > 0 ? Number(totals.totalDwellSeconds || 0) / chapterReads : 0;
  const likes = Math.max(Number(totals.likes || 0), fallbackLikes);
  const comments = Math.max(Number(totals.comments || 0), fallbackComments);
  const netEarnedCoins = Number(rev.netEarnedCoins || 0);
  const payoutTL = Number(rev.estimatedPayoutTL || netEarnedCoins);
  const payoutUSD = Number(rev.estimatedPayoutUSD || netEarnedCoins * 0.025);

  const chapterRows = useMemo(() => {
    const map = summary?.chapters || {};
    return Object.entries(map)
      .map(([id, m]) => ({ id, ...m }))
      .sort((a, b) => Number(a.index ?? 999) - Number(b.index ?? 999));
  }, [summary]);

  const maxChapterViews = Math.max(1, ...chapterRows.map((c) => Number(c.views || 0)));

  const dailySeries = useMemo(() => {
    const d30 = summary?.daily30 || {};
    return Object.entries(d30)
      .sort(([a], [b]) => a.localeCompare(b)) // Chronological Left -> Right!
      .slice(-30)
      .map(([date, point]) => ({
        date,
        views: Number(point.views || 0),
        completions: Number(point.completions || 0),
        netEarnedCoins: Number(point.netEarnedCoins || 0),
      }));
  }, [summary]);

  const maxDailyVal = Math.max(
    1,
    ...dailySeries.map((d) => Number(d[trendMetric] || 0))
  );

  const hourlyBars = useMemo(() => {
    const hMap = summary?.hourlyUtc || {};
    return Array.from({ length: 24 }, (_, h) => {
      const k = String(h).padStart(2, "0");
      return { hour: k, count: Number(hMap[k] || 0) };
    });
  }, [summary]);
  const maxHourCount = Math.max(1, ...hourlyBars.map((x) => x.count));

  const renderDistBars = (map: Record<string, number> | undefined, colorClass: string) => {
    const entries = Object.entries(map || {})
      .filter(([, v]) => Number(v || 0) > 0)
      .sort((a, b) => b[1] - a[1])
      .slice(0, 6);
    if (entries.length === 0) {
      return <p className="text-xs text-ink-muted">—</p>;
    }
    const sum = Math.max(
      1,
      entries.reduce((acc, [, v]) => acc + Number(v || 0), 0)
    );
    return (
      <div className="space-y-2">
        {entries.map(([k, v]) => {
          const pct = Math.round((Number(v) / sum) * 100);
          return (
            <div key={k} className="space-y-1">
              <div className="flex items-center justify-between text-xs">
                <span className="font-semibold uppercase tracking-wide">{k}</span>
                <span className="folio-mono text-ink-muted">
                  {v.toLocaleString()} ({pct}%)
                </span>
              </div>
              <div className="h-1.5 rounded-full bg-elevated overflow-hidden">
                <div
                  className={`h-full rounded-full ${colorClass}`}
                  style={{ width: `${Math.max(4, pct)}%` }}
                />
              </div>
            </div>
          );
        })}
      </div>
    );
  };

  return (
    <div className="space-y-6">
      {/* Nocturnal Executive Telemetry Header */}
      <div className="rounded-[22px] border border-coral/30 bg-[#0E1017] text-[#FAF7F2] p-5 sm:p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="inline-flex items-center gap-1.5 rounded-full bg-coral/20 border border-coral/40 px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-coral">
            <Sparkles className="h-3 w-3" />
            {t("ecoV2Analytics1ReadBadge", "1-READ REAL ANALYTICS")}
          </span>
          <h2 className="folio-display text-xl sm:text-2xl font-bold text-[#FAF7F2]">
            {t("webAnalyticsTab", "Analytics")}
          </h2>
          <p className="text-xs text-[#B2B7C4]">
            {fallbackWords.toLocaleString()} {t("words", "words").toLowerCase()} ·{" "}
            {likes.toLocaleString()} {t("likes", "Likes").toLowerCase()} ·{" "}
            {comments.toLocaleString()} {t("comments", "Comments").toLowerCase()}
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            disabled={syncing || loading}
            onClick={handleBackfill}
            className="inline-flex items-center gap-1.5 rounded-[12px] border border-white/15 bg-white/8 px-3.5 py-2 text-xs font-bold text-[#FAF7F2] hover:border-coral transition-colors cursor-pointer disabled:opacity-50"
          >
            <RefreshCw className={`h-3.5 w-3.5 text-coral ${syncing ? "animate-spin" : ""}`} />
            <span>{t("ecoV2AnalyticsBackfillBtn", "Sync Historical Data")}</span>
          </button>
          <Link
            prefetch={false}
            href="/wallet"
            className="inline-flex items-center gap-1.5 rounded-[12px] bg-coral px-3.5 py-2 text-xs font-bold text-[#FAF7F2] hover:opacity-90 transition-opacity"
          >
            <Wallet className="h-3.5 w-3.5" />
            <span>{t("ecoV2AnalyticsOpenWallet", "Open Wallet")}</span>
          </Link>
        </div>
      </div>

      {/* 4 Executive KPI Cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3.5">
        <div className="folio-bento p-4 space-y-1.5">
          <div className="flex items-center justify-between text-ink-muted">
            <span className="folio-mono text-[10px] font-bold uppercase">
              {t("views", "Reads")}
            </span>
            <Eye className="h-4 w-4 text-coral" />
          </div>
          <div className="folio-display text-2xl font-bold">
            {storyViews.toLocaleString()}
          </div>
          <div className="text-[11px] text-ink-muted">
            {chapterReads.toLocaleString()} {t("chapters", "chapters").toLowerCase()}
          </div>
        </div>

        <div className="folio-bento p-4 space-y-1.5">
          <div className="flex items-center justify-between text-ink-muted">
            <span className="folio-mono text-[10px] font-bold uppercase">
              {t("ecoV2AnalyticsCompletionRate", "Completion Rate")}
            </span>
            <TrendingUp className="h-4 w-4 text-emerald-500" />
          </div>
          <div className="folio-display text-2xl font-bold">{completionPct}%</div>
          <div className="text-[11px] text-ink-muted">
            {chapterCompletions.toLocaleString()} {t("completed", "completed").toLowerCase()}
          </div>
        </div>

        <div className="folio-bento p-4 space-y-1.5">
          <div className="flex items-center justify-between text-ink-muted">
            <span className="folio-mono text-[10px] font-bold uppercase">
              {t("ecoV2AnalyticsAvgReadTime", "Avg Read Time")}
            </span>
            <Clock className="h-4 w-4 text-petrol" />
          </div>
          <div className="folio-display text-2xl font-bold">
            {formatMMSS(avgDwellSec)}
          </div>
          <div className="text-[11px] text-ink-muted">
            {Math.round(Number(totals.totalDwellSeconds || 0) / 60).toLocaleString()}{" "}
            {t("ecoV2WrappedMinUnit", "min")}
          </div>
        </div>

        <div className="folio-bento p-4 space-y-1.5 border-coral/35">
          <div className="flex items-center justify-between text-ink-muted">
            <span className="folio-mono text-[10px] font-bold uppercase">
              {t("ecoV2AnalyticsNetRevenue", "Net Coin Revenue")}
            </span>
            <Coins className="h-4 w-4 text-amber-500" />
          </div>
          <div className="folio-display text-2xl font-bold text-coral">
            {netEarnedCoins.toFixed(1)} C
          </div>
          <div className="folio-mono text-[11px] text-ink-secondary font-semibold">
            {locale === "tr"
              ? `≈ ${payoutTL.toFixed(2)} ₺`
              : `≈ $${payoutUSD.toFixed(2)}`}
          </div>
        </div>
      </div>

      {/* 30-Day Chronological Trend Chart + Revenue Breakdown */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-5">
        <div className="folio-bento p-5 lg:col-span-2 space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2">
              <BarChart3 className="h-4 w-4 text-coral" />
              <h3 className="folio-display text-base font-bold">
                {t("webDailyViewsTitle", "30-Day Performance Trend")}
              </h3>
            </div>
            <div className="flex items-center gap-1 rounded-[10px] bg-elevated p-1 text-[11px] font-bold">
              {(
                [
                  ["views", t("views", "Reads")],
                  ["completions", t("completed", "Done")],
                  ["netEarnedCoins", "Coins"],
                ] as const
              ).map(([k, lbl]) => (
                <button
                  key={k}
                  type="button"
                  onClick={() => setTrendMetric(k)}
                  className={`rounded-[8px] px-2.5 py-1 cursor-pointer transition-colors ${
                    trendMetric === k
                      ? "bg-coral text-white"
                      : "text-ink-muted hover:text-ink-primary"
                  }`}
                >
                  {lbl}
                </button>
              ))}
            </div>
          </div>

          {dailySeries.length === 0 ? (
            <p className="py-10 text-center text-xs text-ink-muted">
              {t("webNoDailyStatsYet", "No daily trend records yet.")}
            </p>
          ) : (
            <div className="space-y-2">
              <div className="flex items-end gap-1 h-40 pt-4">
                {dailySeries.map((pt) => {
                  const val = Number(pt[trendMetric] || 0);
                  const hPct = Math.max(4, Math.round((val / maxDailyVal) * 100));
                  return (
                    <div
                      key={pt.date}
                      title={`${pt.date}: ${val}`}
                      className="flex-1 flex flex-col items-center justify-end h-full group"
                    >
                      <div
                        className="w-full rounded-t-[4px] bg-coral/80 group-hover:bg-coral transition-all"
                        style={{ height: `${hPct}%` }}
                      />
                    </div>
                  );
                })}
              </div>
              <div className="flex items-center justify-between folio-mono text-[10px] text-ink-muted">
                <span>{dailySeries[0]?.date}</span>
                <span>{dailySeries[dailySeries.length - 1]?.date}</span>
              </div>
            </div>
          )}
        </div>

        {/* Monetization Breakdown (Paid 70% vs Bonus 10%) */}
        <div className="folio-bento p-5 space-y-4">
          <div className="flex items-center gap-2">
            <Coins className="h-4 w-4 text-amber-500" />
            <h3 className="folio-display text-base font-bold">
              {t("ecoV2AnalyticsPaidVsBonus", "Paid (70%) vs Bonus (10%)")}
            </h3>
          </div>
          <div className="space-y-2.5 text-xs">
            <div className="flex items-center justify-between rounded-[10px] bg-elevated/70 px-3 py-2">
              <span className="text-ink-secondary">Gross Coins</span>
              <span className="folio-mono font-bold">{Number(rev.grossCoins || 0)} C</span>
            </div>
            <div className="flex items-center justify-between rounded-[10px] bg-elevated/70 px-3 py-2">
              <span className="text-ink-secondary">Paid Coins (70%)</span>
              <span className="folio-mono font-bold text-emerald-600 dark:text-emerald-400">
                {Number(rev.paidCoinsSpent || 0)} C
              </span>
            </div>
            <div className="flex items-center justify-between rounded-[10px] bg-elevated/70 px-3 py-2">
              <span className="text-ink-secondary">Bonus Coins (10%)</span>
              <span className="folio-mono font-bold text-amber-600 dark:text-amber-400">
                {Number(rev.bonusCoinsSpent || 0)} C
              </span>
            </div>
            <div className="grid grid-cols-2 gap-2 pt-1">
              <div className="rounded-[10px] border border-border-subtle p-2.5 text-center">
                <div className="folio-mono text-[10px] text-ink-muted">UNLOCKS</div>
                <div className="text-sm font-bold">
                  {Number(rev.singleChapterUnlocks || 0)}
                </div>
              </div>
              <div className="rounded-[10px] border border-border-subtle p-2.5 text-center">
                <div className="folio-mono text-[10px] text-ink-muted">BULK</div>
                <div className="text-sm font-bold">
                  {Number(rev.bulkPurchases || 0)}
                </div>
              </div>
              <div className="rounded-[10px] border border-border-subtle p-2.5 text-center">
                <div className="folio-mono text-[10px] text-ink-muted">TIPS</div>
                <div className="text-sm font-bold">
                  {Number(rev.tipsCoinsNet || 0).toFixed(1)} C
                </div>
              </div>
              <div className="rounded-[10px] border border-border-subtle p-2.5 text-center">
                <div className="folio-mono text-[10px] text-ink-muted">LORE / PATRON</div>
                <div className="text-sm font-bold">
                  {(Number(rev.patronageCoinsNet || 0) + Number(rev.lorePassSales || 0)).toFixed(1)}
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Chapter Retention & Paywall Funnel + Paragraph Heatmap Drill-down */}
      <div className="folio-bento p-5 space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2">
            <Layers className="h-4 w-4 text-coral" />
            <h3 className="folio-display text-base font-bold">
              {t("ecoV2AnalyticsPaywallFunnel", "Chapter Retention & Paywall Funnel")}
            </h3>
          </div>
          {isPaidStory && (
            <span className="folio-badge folio-badge-coral !text-[10px]">
              <Lock className="h-3 w-3" />
              Paywall: Ch. #{freeChapters + 1}+
            </span>
          )}
        </div>

        {chapterRows.length === 0 ? (
          <p className="py-6 text-center text-xs text-ink-muted">
            {t("webNoChaptersYet", "No chapter telemetry yet.")}
          </p>
        ) : (
          <div className="space-y-2.5">
            {chapterRows.map((ch, idx) => {
              const views = Number(ch.views || 0);
              const comps = Number(ch.completions || 0);
              const compRate = views > 0 ? Math.min(100, Math.round((comps / views) * 100)) : 0;
              const widthPct = Math.max(4, Math.round((views / maxChapterViews) * 100));
              const isPaywallStart = isPaidStory && idx === freeChapters;
              const isSelected = selectedChapterId === ch.id;

              return (
                <div key={ch.id} className="space-y-2">
                  {isPaywallStart && (
                    <div className="flex items-center gap-2 py-1 text-[10px] folio-mono font-bold uppercase text-amber-600 dark:text-amber-400">
                      <div className="h-px flex-1 bg-amber-500/40" />
                      <Lock className="h-3 w-3" />
                      <span>PAYWALL BOUNDARY (CH. {idx + 1}+)</span>
                      <div className="h-px flex-1 bg-amber-500/40" />
                    </div>
                  )}
                  <button
                    type="button"
                    onClick={() => openChapterHeatmap(ch.id)}
                    className={`w-full text-left rounded-[12px] border p-3 transition-colors cursor-pointer ${
                      isSelected
                        ? "border-coral bg-coral/5"
                        : "border-border-subtle hover:border-coral/40"
                    }`}
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2 text-xs mb-1.5">
                      <div className="flex items-center gap-2 min-w-0">
                        <span className="folio-badge !text-[10px]">
                          {String(idx + 1).padStart(2, "0")}
                        </span>
                        <span className="font-bold truncate">
                          {ch.title || `Chapter ${idx + 1}`}
                        </span>
                        {ch.isPaid && <Lock className="h-3 w-3 text-amber-500 shrink-0" />}
                      </div>
                      <div className="flex items-center gap-3 folio-mono text-[11px] text-ink-secondary">
                        <span>{views.toLocaleString()} views</span>
                        <span className="text-emerald-600 dark:text-emerald-400">
                          {compRate}% done
                        </span>
                        {Number(ch.netEarnedCoins || 0) > 0 && (
                          <span className="text-coral font-bold">
                            +{Number(ch.netEarnedCoins).toFixed(1)} C
                          </span>
                        )}
                      </div>
                    </div>
                    <div className="h-2 rounded-full bg-elevated overflow-hidden">
                      <div
                        className="h-full rounded-full bg-gradient-to-r from-coral to-amber-500"
                        style={{ width: `${widthPct}%` }}
                      />
                    </div>
                  </button>

                  {isSelected && (
                    <div className="rounded-[12px] border border-coral/30 bg-[#0E1017] text-[#FAF7F2] p-4 space-y-2.5">
                      <div className="flex items-center justify-between text-xs">
                        <span className="folio-mono font-bold uppercase text-coral inline-flex items-center gap-1.5">
                          <Flame className="h-3.5 w-3.5" />
                          Paragraph Retention Heatmap
                        </span>
                        {heatmap && (
                          <span className="folio-mono text-[11px] text-[#B2B7C4]">
                            {Number(heatmap.totalSessions || 0)} sessions ·{" "}
                            {Number(heatmap.completions || 0)} finished
                          </span>
                        )}
                      </div>
                      {loadingHeatmap ? (
                        <p className="text-xs text-[#B2B7C4]">Loading heatmap...</p>
                      ) : !heatmap || !heatmap.views || Object.keys(heatmap.views).length === 0 ? (
                        <p className="text-xs text-[#B2B7C4]">
                          No paragraph dwell telemetry collected for this chapter yet.
                        </p>
                      ) : (
                        <div className="flex items-end gap-1 h-24">
                          {Object.entries(heatmap.views)
                            .sort(([a], [b]) => Number(a) - Number(b))
                            .slice(0, 60)
                            .map(([pKey, pViews]) => {
                              const maxV = Math.max(1, ...Object.values(heatmap.views || {}));
                              const hPct = Math.max(8, Math.round((Number(pViews) / maxV) * 100));
                              const drops = Number(heatmap.dropOffs?.[pKey] || 0);
                              return (
                                <div
                                  key={pKey}
                                  title={`P${Number(pKey) + 1}: ${pViews} reads, ${drops} drop-offs`}
                                  className="flex-1 h-full flex items-end"
                                >
                                  <div
                                    className={`w-full rounded-t-[3px] ${
                                      drops > Number(pViews) * 0.25
                                        ? "bg-red-500"
                                        : "bg-coral/85"
                                    }`}
                                    style={{ height: `${hPct}%` }}
                                  />
                                </div>
                              );
                            })}
                        </div>
                      )}
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        )}
      </div>

      {/* Audience, Platforms & Peak Reading Hours */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div className="folio-bento p-5 space-y-3">
          <div className="flex items-center gap-2 text-sm font-bold">
            <Smartphone className="h-4 w-4 text-coral" />
            <span>{t("ecoV2AnalyticsAudiencePlatforms", "Platforms & Modes")}</span>
          </div>
          {renderDistBars(summary?.audience?.platforms, "bg-coral")}
          <div className="border-t border-border-subtle pt-3">
            {renderDistBars(summary?.audience?.modes, "bg-petrol")}
          </div>
        </div>

        <div className="folio-bento p-5 space-y-3">
          <div className="flex items-center gap-2 text-sm font-bold">
            <Users className="h-4 w-4 text-petrol" />
            <span>{t("audience", "Audience & Tiers")}</span>
          </div>
          {renderDistBars(summary?.audience?.tiers, "bg-amber-500")}
          <div className="border-t border-border-subtle pt-3">
            {renderDistBars(summary?.audience?.age, "bg-emerald-500")}
          </div>
        </div>

        <div className="folio-bento p-5 space-y-3">
          <div className="flex items-center gap-2 text-sm font-bold">
            <Globe className="h-4 w-4 text-emerald-500" />
            <span>{t("ecoV2AnalyticsPeakHours", "Peak Reading Hours (UTC)")}</span>
          </div>
          <div className="flex items-end gap-0.5 h-24 pt-2">
            {hourlyBars.map((hb) => {
              const hPct = Math.max(6, Math.round((hb.count / maxHourCount) * 100));
              return (
                <div
                  key={hb.hour}
                  title={`${hb.hour}:00 UTC — ${hb.count}`}
                  className="flex-1 h-full flex items-end"
                >
                  <div
                    className="w-full rounded-t-[2px] bg-petrol/80 hover:bg-coral transition-colors"
                    style={{ height: `${hPct}%` }}
                  />
                </div>
              );
            })}
          </div>
          <div className="flex justify-between folio-mono text-[10px] text-ink-muted">
            <span>00h</span>
            <span>06h</span>
            <span>12h</span>
            <span>18h</span>
            <span>23h</span>
          </div>
          <div className="border-t border-border-subtle pt-3">
            {renderDistBars(summary?.audience?.languages, "bg-coral")}
          </div>
        </div>
      </div>
    </div>
  );
}
