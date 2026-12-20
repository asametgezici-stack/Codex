"use client";

import React, { useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  arrayUnion,
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { Award, CheckCircle2, Flame, Flag, Minus, Plus, ShieldCheck } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { formatLocaleNumber } from "@/lib/i18n/helpers";
import { db, functions } from "@/lib/firebase-client";

interface ChallengeDoc {
  id: string;
  type: string;
  target: number;
  current: number;
  year: number;
  isCompleted: boolean;
}

interface WritingDayDoc {
  date: string;
  words: number;
  rescued?: boolean;
}

interface MarathonEvent {
  id: string;
  title: string;
  description: string;
  target: number;
  participants: string[];
}

interface LiveReadingMetrics {
  yearlyBooks: number;
  chaptersRead: number;
  readingMinutes: number;
  genresExplored: number;
  authorsDiscovered: number;
}

const CHALLENGE_TYPES = [
  { key: "yearly_books", labelKey: "webChallengeYearlyBooks", fallback: "Annual Books Read", defaultTarget: 24, step: 5 },
  { key: "chapters_read", labelKey: "webChallengeChaptersRead", fallback: "Chapters Read", defaultTarget: 120, step: 10 },
  { key: "reading_hours", labelKey: "webChallengeReadingHours", fallback: "Reading Hours", defaultTarget: 50, step: 5 },
  { key: "monthly_genres", labelKey: "webChallengeGenresExplored", fallback: "Genres Explored", defaultTarget: 8, step: 2 },
  { key: "new_authors", labelKey: "webChallengeNewAuthors", fallback: "New Authors Discovered", defaultTarget: 15, step: 5 },
];

function formatDurationClean(
  totalMinutes: number,
  hUnit: string,
  mUnit: string
): string {
  const rounded = Math.max(0, Math.round(totalMinutes));
  const hrs = Math.floor(rounded / 60);
  const mins = rounded % 60;
  if (hrs <= 0) return `${mins} ${mUnit}`;
  if (mins === 0) return `${hrs} ${hUnit}`;
  return `${hrs} ${hUnit} ${mins} ${mUnit}`;
}

export default function ChallengesPage() {
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();

  const [tab, setTab] = useState<"reading" | "streak" | "marathon">("reading");
  const [challenges, setChallenges] = useState<ChallengeDoc[]>([]);
  const [liveMetrics, setLiveMetrics] = useState<LiveReadingMetrics>({
    yearlyBooks: 0,
    chaptersRead: 0,
    readingMinutes: 0,
    genresExplored: 0,
    authorsDiscovered: 0,
  });
  const [writingDays, setWritingDays] = useState<WritingDayDoc[]>([]);
  const [readingDays, setReadingDays] = useState<Array<{ date: string; minutes: number }>>([]);
  const [events, setEvents] = useState<MarathonEvent[]>([]);
  const [leaders, setLeaders] = useState<Array<{ uid: string; name: string; words: number }>>([]);
  const [statusMsg, setStatusMsg] = useState("");
  const [busyFrame, setBusyFrame] = useState<string | null>(null);
  const currentYear = new Date().getFullYear();

  const reloadAll = useCallback(
    async (uid?: string) => {
      // 1. Active marathon events
      getDocs(
        query(
          collection(db, "events"),
          where("status", "==", "active"),
          orderBy("startDate", "desc")
        )
      )
        .then((snap) =>
          setEvents(
            snap.docs.map((d) => ({
              id: d.id,
              title: String(d.data().title || t("writingMarathon", "Writing Marathon")),
              description: String(d.data().description || ""),
              target: Number(d.data().target || 0),
              participants: Array.isArray(d.data().participants)
                ? d.data().participants.map(String)
                : [],
            }))
          )
        )
        .catch(() => {});

      // 2. Real marathon scoreboard (server-verified `app_config/leaderboards.author_words` first!)
      try {
        const lbSnap = await getDoc(doc(db, "app_config", "leaderboards"));
        const rawList = lbSnap.exists() ? lbSnap.data()?.author_words : null;
        if (Array.isArray(rawList) && rawList.length > 0) {
          const clean = rawList
            .map((r: Record<string, unknown>) => ({
              uid: String(r.uid || ""),
              name: String(r.name || ""),
              words: Math.floor(Number(r.score || 0) || 0),
            }))
            .filter(
              (x) => x.uid && x.uid !== "codex_library_official" && x.name && x.words > 0
            )
            .slice(0, 20);
          setLeaders(clean);
        } else if (uid) {
          const snap = await getDocs(
            query(collection(db, "users"), orderBy("stats.written_words", "desc"), limit(30))
          );
          setLeaders(
            snap.docs
              .map((d) => {
                const u = d.data() as Record<string, unknown>;
                if (
                  d.id === "codex_library_official" ||
                  u.isDeleted === true ||
                  u.deleted === true ||
                  u.status === "deleted"
                ) {
                  return null;
                }
                const w = Math.floor(Number((u.stats as Record<string, unknown> | undefined)?.written_words || 0) || 0);
                const name = String(u.name || u.username || "").trim();
                if (!name || w <= 0) return null;
                return { uid: d.id, name, words: w };
              })
              .filter((x): x is { uid: string; name: string; words: number } => x !== null)
              .slice(0, 20)
          );
        }
      } catch {}

      if (!uid) return;

      // 3. Load saved challenge targets + compute REAL live reading progress from Firestore
      try {
        const [chSnap, libSnap, userSnap] = await Promise.all([
          getDocs(
            query(collection(db, "users", uid, "challenges"), where("year", "==", currentYear))
          ),
          getDocs(query(collection(db, "users", uid, "library"), limit(100))),
          getDoc(doc(db, "users", uid)),
        ]);

        setChallenges(
          chSnap.docs.map((d) => ({
            id: d.id,
            type: String(d.data().type || ""),
            target: Number(d.data().target || 10),
            current: Number(d.data().current || 0),
            year: Number(d.data().year || currentYear),
            isCompleted: d.data().isCompleted === true,
          }))
        );

        const uStats =
          ((userSnap.exists() ? userSnap.data()?.stats : null) as Record<string, unknown> | null) ||
          {};
        const genreSet = new Set<string>();
        const authorSet = new Set<string>();
        const rawAffinity = uStats.genre_affinity;
        if (rawAffinity && typeof rawAffinity === "object") {
          for (const [g, count] of Object.entries(rawAffinity as Record<string, unknown>)) {
            if (Number(count || 0) > 0 && g.trim()) genreSet.add(g.trim().toLowerCase());
          }
        }

        let yearlyBooks = 0;
        let chaptersFromLib = 0;
        const missingMetaStoryIds: string[] = [];

        for (const d of libSnap.docs) {
          const data = d.data() as Record<string, unknown>;
          const readChaptersArr = Array.isArray(data.readChapters) ? data.readChapters : [];
          const lastReadTs =
            (data.lastReadAt as { toDate?: () => Date } | undefined)?.toDate?.() ??
            (data.updatedAt as { toDate?: () => Date } | undefined)?.toDate?.() ??
            null;
          const wasRead = Boolean(
            readChaptersArr.length > 0 || data.lastChapterId || lastReadTs
          );
          if (!wasRead) continue;

          if (!lastReadTs || lastReadTs.getFullYear() === currentYear) {
            yearlyBooks++;
          }
          chaptersFromLib += Math.max(readChaptersArr.length, data.lastChapterId ? 1 : 0);

          const cachedAuthor = String(data.authorId || "").trim();
          const cachedCat = String(data.category || "").trim();
          if (cachedAuthor) authorSet.add(cachedAuthor);
          if (cachedCat) genreSet.add(cachedCat.toLowerCase());
          if (!cachedAuthor || !cachedCat) {
            missingMetaStoryIds.push(String(data.storyId || d.id));
          }
        }

        // Resolve authorId & category for at most 12 stories ONLY if denormalized stats/fields are missing
        if (missingMetaStoryIds.length > 0 && genreSet.size === 0) {
          await Promise.all(
            missingMetaStoryIds.slice(0, 12).map(async (sid) => {
              try {
                const sSnap = await getDoc(doc(db, "stories", sid));
                if (!sSnap.exists()) return;
                const sd = sSnap.data() as Record<string, unknown>;
                const aid = String(sd.authorId || "").trim();
                if (aid) authorSet.add(aid);
                const cat = String(
                  sd.category || (Array.isArray(sd.categories) ? sd.categories[0] : "") || ""
                ).trim();
                if (cat) genreSet.add(cat.toLowerCase());
              } catch {}
            })
          );
        }

        const statsChapters = Math.floor(Number(uStats.chapters || 0) || 0);
        const totalReadMinutes = Math.max(
          0,
          Math.round(Number(uStats.total_read_minutes || 0) || 0)
        );

        setLiveMetrics({
          yearlyBooks,
          chaptersRead: Math.max(statsChapters, chaptersFromLib),
          readingMinutes: totalReadMinutes,
          genresExplored: genreSet.size,
          authorsDiscovered: authorSet.size,
        });
      } catch {}

      // 4. Writing streak heatmap days (112 days = 16 weeks rendered; saves 253 reads/visit!)
      const heatmapStart = new Date();
      heatmapStart.setDate(heatmapStart.getDate() - 118);
      const heatmapStartKey = `${heatmapStart.getFullYear()}-${String(heatmapStart.getMonth() + 1).padStart(2, "0")}-${String(heatmapStart.getDate()).padStart(2, "0")}`;
      getDocs(
        query(
          collection(db, "users", uid, "writing_days"),
          where("date", ">=", heatmapStartKey),
          orderBy("date")
        )
      )
        .then((snap) =>
          setWritingDays(
            snap.docs.map((d) => ({
              date: String(d.data().date || d.id),
              words: Number(d.data().words || 0),
              rescued: d.data().rescued === true,
            }))
          )
        )
        .catch(() => {});

      // 5. Real reading_days 16-week heatmap (bounded query, billing-safe!)
      getDocs(
        query(
          collection(db, "users", uid, "reading_days"),
          where("date", ">=", heatmapStartKey),
          orderBy("date"),
          limit(120)
        )
      )
        .then((snap) =>
          setReadingDays(
            snap.docs.map((d) => ({
              date: String(d.data().date || d.id),
              minutes: Number(d.data().minutes || d.data().chapters || 1),
            }))
          )
        )
        .catch(() => {});
    },
    [currentYear, t]
  );

  useEffect(() => {
    const id = setTimeout(() => {
      const param = new URLSearchParams(window.location.search).get("tab");
      if (param === "streak" || param === "marathon" || param === "reading") {
        setTab(param);
      }
    }, 0);
    return () => clearTimeout(id);
  }, []);

  useEffect(() => {
    let active = true;
    const id = setTimeout(() => {
      if (active) {
        void reloadAll(user?.uid);
      }
    }, 0);
    return () => {
      active = false;
      clearTimeout(id);
    };
  }, [user?.uid, reloadAll]);

  const liveProgressByType = useMemo<Record<string, number>>(() => {
    return {
      yearly_books: liveMetrics.yearlyBooks,
      chapters_read: liveMetrics.chaptersRead,
      reading_hours: Math.floor(liveMetrics.readingMinutes / 60),
      monthly_genres: liveMetrics.genresExplored,
      new_authors: liveMetrics.authorsDiscovered,
    };
  }, [liveMetrics]);

  const setChallengeGoal = async (typeKey: string, nextTarget: number) => {
    if (!user) return;
    const target = Math.max(1, Math.min(10000, Math.round(nextTarget)));
    const id = `${typeKey}_${currentYear}`;
    const existing = challenges.find((c) => c.type === typeKey);
    const cur = Math.max(existing?.current || 0, liveProgressByType[typeKey] || 0);
    const payload: Record<string, unknown> = {
      type: typeKey,
      target,
      current: cur,
      year: currentYear,
      isCompleted: cur >= target,
      lastUpdated: serverTimestamp(),
    };
    if (!existing) {
      payload.startDate = new Date().toISOString();
    }
    await setDoc(doc(db, "users", user.uid, "challenges", id), payload, { merge: true });
    // Optimistic local state update (eliminates 400+ Firestore reads on every +/- click!)
    setChallenges((prev) => {
      const idx = prev.findIndex((c) => c.type === typeKey);
      const nextItem = {
        id,
        type: typeKey,
        target,
        current: cur,
        year: currentYear,
        isCompleted: cur >= target,
      };
      if (idx >= 0) {
        const copy = [...prev];
        copy[idx] = { ...copy[idx], ...nextItem };
        return copy;
      }
      return [...prev, nextItem];
    });
    setStatusMsg(t("webGoalUpdated", "Goal updated."));
  };

  const claimDailyQuestChest = async () => {
    if (!user) return;
    const now = new Date();
    const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
    try {
      const fn = httpsCallable(functions, "claimGrowthReward");
      const res = (await fn({ kind: "daily_quest_chest", periodKey: todayKey, dateKey: todayKey })) as {
        data?: { alreadyClaimed?: boolean; bonusCoinsAwarded?: number };
      };
      if (res.data?.alreadyClaimed) {
        setStatusMsg(t("ecoV2WrappedShareBonusClaimed", "Already claimed today!"));
      } else {
        setStatusMsg(`+${res.data?.bonusCoinsAwarded || 2} Bonus Coins + 50 XP!`);
      }
    } catch (err: unknown) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    }
  };

  const buyDoubleXpBoost = async () => {
    if (!user) return;
    try {
      const fn = httpsCallable(functions, "purchaseGrowthItem");
      const res = (await fn({ itemType: "double_xp_48h" })) as {
        data?: { success?: boolean; error?: string };
      };
      if (res.data?.success) {
        setStatusMsg("48h 2x XP Boost activated!");
      } else {
        setStatusMsg(t("webStreakRescueMinCoins", "Insufficient Codex Coins (15 Coins required)."));
      }
    } catch (err: unknown) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    }
  };

  const rescueStreak = async () => {
    if (!user) return;
    const now = new Date();
    const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
    try {
      const fn = httpsCallable<
        { dateKey: string },
        { success: boolean; error?: string }
      >(functions, "rescueWritingStreak");
      const res = await fn({ dateKey: todayKey });
      if (!res.data?.success) {
        setStatusMsg(t("webStreakRescueMinCoins", "At least 10 Coins are needed to rescue your streak."));
        return;
      }
      setStatusMsg(t("webStreakRescued", "Your writing streak was rescued with 10 Coins!"));
      await reloadAll(user.uid);
    } catch {
      setStatusMsg(t("webStreakRescueMinCoins", "At least 10 Coins are needed to rescue your streak."));
    }
  };

  const joinMarathon = async (eventId: string) => {
    if (!user) return;
    await updateDoc(doc(db, "events", eventId), {
      participants: arrayUnion(user.uid),
    }).catch(() => {});
    await reloadAll(user.uid);
  };

  const stats = profile?.stats || {};

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 sm:p-8 flex flex-col gap-5">
        <div className="space-y-1.5">
          <span className="folio-badge folio-badge-coral uppercase">
            {t("webProgressMotivationBadge", "GROWTH & MOTIVATION")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("challengeGrowthMotivationTitle", "Growth & Motivation")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "challengeLiveSubtitle",
              "Annual reading goals synced with your live activity, daily writing streak, and marathons."
            )}
          </p>
        </div>

        <div className="flex flex-wrap gap-2">
          <button
            type="button"
            onClick={() => setTab("reading")}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "reading" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Flag className="h-3.5 w-3.5" />
            <span>{t("challengeReadingGoalsTab", "Reading Goals")}</span>
          </button>
          <button
            type="button"
            onClick={() => setTab("streak")}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "streak" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Flame className="h-3.5 w-3.5" />
            <span>{t("webWritingStreak", "Writing Streak")}</span>
          </button>
          <button
            type="button"
            onClick={() => setTab("marathon")}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "marathon" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Award className="h-3.5 w-3.5" />
            <span>{t("writingMarathon", "Writing Marathon")}</span>
          </button>
        </div>
      </div>

      {statusMsg && (
        <div className="folio-bento p-4 text-sm font-semibold text-coral">{statusMsg}</div>
      )}

      {!user && tab !== "marathon" ? (
        <div className="folio-bento p-8 text-center space-y-4">
          <p className="text-sm text-ink-secondary">
            {t("webChallengesLoginDesc", "Log in to manage your personal reading goals and writing streak.")}
          </p>
          <Link prefetch={false} href="/login?next=%2Fchallenges" className="folio-btn folio-btn-coral">
            {t("login", "Log In")}
          </Link>
        </div>
      ) : tab === "reading" ? (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {CHALLENGE_TYPES.map((ct) => {
            const docItem = challenges.find((c) => c.type === ct.key);
            const target = docItem?.target || ct.defaultTarget;
            const current = Math.max(docItem?.current || 0, liveProgressByType[ct.key] || 0);
            const pct = Math.min(100, Math.round((current / Math.max(1, target)) * 100));
            const completed = current >= target;
            return (
              <div
                key={ct.key}
                className={`folio-bento p-5 space-y-4 ${
                  completed ? "!border-emerald-500/50" : ""
                }`}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="folio-badge folio-badge-petrol">{currentYear}</span>
                  <span
                    className={`folio-mono text-xs font-bold inline-flex items-center gap-1 ${
                      completed ? "text-emerald-600 dark:text-emerald-400" : "text-coral"
                    }`}
                  >
                    {completed && <CheckCircle2 className="h-3.5 w-3.5" />}
                    {pct}%
                  </span>
                </div>
                <div>
                  <h2 className="folio-display text-lg font-bold">
                    {t(ct.labelKey, ct.fallback)}
                  </h2>
                  {ct.key === "reading_hours" && liveMetrics.readingMinutes > 0 && (
                    <p className="folio-mono text-[11px] text-ink-muted mt-0.5">
                      {t("challengeTotalTimePrefix", "Total time:")}{" "}
                      {formatDurationClean(
                        liveMetrics.readingMinutes,
                        t("durationHourShort", "h"),
                        t("durationMinShort", "min")
                      )}
                    </p>
                  )}
                </div>
                <div className="h-2.5 w-full rounded-full bg-elevated overflow-hidden">
                  <div
                    className={`h-full transition-all ${
                      completed ? "bg-emerald-500" : "bg-coral"
                    }`}
                    style={{ width: `${pct}%` }}
                  />
                </div>
                <div className="flex items-center justify-between text-xs text-ink-secondary folio-mono">
                  <span className="font-bold text-ink-primary">
                    {formatLocaleNumber(current, locale)} / {formatLocaleNumber(target, locale)}
                  </span>
                  <div className="flex items-center gap-1.5">
                    <button
                      type="button"
                      disabled={target <= ct.step}
                      onClick={() => setChallengeGoal(ct.key, Math.max(1, target - ct.step))}
                      title={t("challengeDecreaseTarget", "Decrease target")}
                      className="folio-badge hover:border-coral cursor-pointer disabled:opacity-40 !px-2"
                    >
                      <Minus className="h-3 w-3" />
                    </button>
                    <button
                      type="button"
                      onClick={() => setChallengeGoal(ct.key, target + ct.step)}
                      className="folio-badge hover:border-coral cursor-pointer inline-flex items-center gap-1"
                    >
                      <Plus className="h-3 w-3" />
                      <span>
                        {ct.step} {t("challengeGoalUnit", "Goal")}
                      </span>
                    </button>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      ) : tab === "streak" ? (
        (() => {
          const rawProfile = (profile || {}) as Record<string, unknown>;
          const streaksObj = (rawProfile.streaks as Record<string, Record<string, unknown>> | undefined) || {};
          const wStreakObj = streaksObj.writing || {};
          const currentStreak = Number(wStreakObj.current ?? stats.streak ?? 0);
          const maxStreak = Math.max(currentStreak, Number(wStreakObj.max ?? stats.max_streak ?? 0));
          const totalWords = Number(stats.written_words || 0);
          const dailyGoal = Number(stats.daily_goal || 200);
          const hasStreak = currentStreak > 0;
          const now = new Date();
          const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
          const lastWriteDate = String(
            wStreakObj.lastDate ||
              (profile?.stats as Record<string, unknown> | undefined)?.last_write_date ||
              ""
          );
          const isActiveToday = lastWriteDate === todayKey;
          const wordsByDay = new Map(writingDays.map((d) => [d.date, d.words]));

          // Snap heatmap start cleanly to Monday so weekday labels align 100%!
          const weeks = 16;
          const mondayOffset = (now.getDay() + 6) % 7;
          const currentMonday = new Date(now.getFullYear(), now.getMonth(), now.getDate() - mondayOffset);
          const startDate = new Date(currentMonday);
          startDate.setDate(startDate.getDate() - (weeks - 1) * 7);
          const dayLabels = [
            t("webDayMonShort", "Mo"),
            "",
            t("webDayWedShort", "We"),
            "",
            t("webDayFriShort", "Fr"),
            "",
            t("webDaySunShort", "Su"),
          ];

          return (
            <div className="mx-auto max-w-[760px] space-y-5">
              {/* Streak Hero */}
              <div
                className={`folio-bento p-8 text-center space-y-2 ${
                  hasStreak ? "!bg-contrast-block !border-contrast-block" : ""
                }`}
              >
                <div className="flex items-center justify-between">
                  <span
                    className={`folio-badge uppercase ${
                      hasStreak ? "folio-badge-coral !bg-coral !text-white !border-coral" : ""
                    }`}
                  >
                    {hasStreak ? t("webStreakBadge", "STREAK") : t("webBreakBadge", "BREAK")}
                  </span>
                  <span className="text-3xl">{hasStreak ? "🔥" : "❄️"}</span>
                </div>
                <div
                  className={`folio-display text-6xl font-bold tracking-tight ${
                    hasStreak ? "text-contrast-ink" : ""
                  }`}
                >
                  {currentStreak}
                </div>
                <div
                  className={`text-[15px] font-semibold ${
                    hasStreak ? "text-contrast-ink/75" : "text-ink-secondary"
                  }`}
                >
                  {t("webConsecutiveDays", "consecutive days")}
                </div>
                {maxStreak > currentStreak && (
                  <div
                    className={`folio-mono text-xs ${
                      hasStreak ? "text-contrast-ink/60" : "text-ink-muted"
                    }`}
                  >
                    {t("webLongestStreakVal", "Longest: {days} days", { days: maxStreak })}
                  </div>
                )}
              </div>

              {/* Stats Grid */}
              <div className="grid grid-cols-3 gap-3">
                {[
                  { emoji: "📝", value: formatLocaleNumber(totalWords, locale), label: t("words", "Words") },
                  { emoji: "🎯", value: dailyGoal, label: t("webDailyGoal", "Daily Goal") },
                  { emoji: "🏆", value: maxStreak, label: t("webRecordStreak", "Record Streak") },
                ].map((s) => (
                  <div key={s.label} className="folio-bento px-2 py-4 text-center">
                    <div className="text-[22px]">{s.emoji}</div>
                    <div className="folio-display mt-1 text-lg font-bold">{s.value}</div>
                    <div className="folio-mono mt-0.5 text-[10px] uppercase text-ink-secondary">
                      {s.label}
                    </div>
                  </div>
                ))}
              </div>

              {/* Heatmap Calendar */}
              <div className="folio-bento p-5 space-y-3.5">
                <h2 className="folio-display text-base font-bold">
                  {t("webWritingCalendar", "Writing Calendar")}
                </h2>
                <div className="flex gap-1.5">
                  <div className="flex flex-col">
                    {dayLabels.map((d, i) => (
                      <span
                        key={i}
                        className="folio-mono flex h-4 items-center text-[9px] text-ink-muted"
                      >
                        {d}
                      </span>
                    ))}
                  </div>
                  <div className="folio-scroll flex-1 overflow-x-auto">
                    <div className="flex gap-[2px] w-max ml-auto">
                      {Array.from({ length: weeks }, (_, weekIdx) => (
                        <div key={weekIdx} className="flex flex-col gap-[2px]">
                          {Array.from({ length: 7 }, (_, dayIdx) => {
                            const date = new Date(startDate);
                            date.setDate(startDate.getDate() + weekIdx * 7 + dayIdx);
                            if (date > now) {
                              return <span key={dayIdx} className="h-3.5 w-3.5" />;
                            }
                            const key = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, "0")}-${String(date.getDate()).padStart(2, "0")}`;
                            const words = wordsByDay.get(key) || 0;
                            const intensity =
                              words === 0
                                ? 0
                                : Math.min(1, Math.max(0.25, words / (dailyGoal * 2)));
                            return (
                              <span
                                key={dayIdx}
                                title={`${key}: ${words} ${t("metricWord", "words")}`}
                                className="h-3.5 w-3.5 rounded-[3px]"
                                style={{
                                  backgroundColor:
                                    words > 0
                                      ? `color-mix(in srgb, var(--signal-coral) ${Math.round(intensity * 100)}%, transparent)`
                                      : "var(--surface-elevated)",
                                }}
                              />
                            );
                          })}
                        </div>
                      ))}
                    </div>
                  </div>
                </div>
                <div className="flex items-center justify-end gap-1">
                  <span className="folio-mono text-[10px] text-ink-muted">
                    {t("webLessLabel", "Less")}
                  </span>
                  {[0, 1, 2, 3, 4].map((i) => (
                    <span
                      key={i}
                      className="h-3 w-3 rounded-[2.5px]"
                      style={{
                        backgroundColor:
                          i === 0
                            ? "var(--surface-elevated)"
                            : `color-mix(in srgb, var(--signal-coral) ${Math.round((0.25 + i * 0.18) * 100)}%, transparent)`,
                      }}
                    />
                  ))}
                  <span className="folio-mono text-[10px] text-ink-muted">
                    {t("webMoreLabel", "More")}
                  </span>
                </div>
              </div>

              {/* Daily Quests & 2x XP Booster Card */}
              <div className="rounded-[20px] border border-coral/35 bg-[#0E1017] text-[#FAF7F2] p-5 space-y-3">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <span className="folio-mono text-xs font-bold uppercase text-coral">
                    {t("ecoV2DailyQuestsTitle", "Daily Quests")}
                  </span>
                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      onClick={claimDailyQuestChest}
                      className="rounded-[10px] bg-coral px-3 py-1.5 text-xs font-bold text-white cursor-pointer hover:opacity-90"
                    >
                      {t("ecoV2DailyQuestChestBtn", "Claim Daily Chest (+2 Bonus Coins)")}
                    </button>
                    <button
                      type="button"
                      onClick={buyDoubleXpBoost}
                      className="rounded-[10px] border border-white/15 bg-white/8 px-3 py-1.5 text-xs font-bold text-[#FAF7F2] cursor-pointer hover:border-coral"
                    >
                      {t("ecoV2DoubleXpBoostBtn", "48h 2x XP Boost (15 Coins)")}
                    </button>
                  </div>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-2 text-xs text-[#B2B7C4]">
                  <div className="rounded-[10px] bg-white/5 px-3 py-2">📖 {t("ecoV2DailyQuestRead10", "Read for 10 minutes today")}</div>
                  <div className="rounded-[10px] bg-white/5 px-3 py-2">✨ {t("ecoV2DailyQuestChapter1", "Finish 1 chapter today")}</div>
                  <div className="rounded-[10px] bg-white/5 px-3 py-2">✍️ {t("ecoV2DailyQuestWriteOrComment", "Write 150 words or post 1 comment")}</div>
                </div>
              </div>

              {/* Real Reading Activity Heatmap + Collectible Profile Frames */}
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div className="folio-bento p-5 space-y-3">
                  <div className="flex items-center justify-between">
                    <h3 className="folio-display text-sm font-bold">
                      {t("ecoV2ReadingStreakTab", "Reading Activity")}
                    </h3>
                    <span className="folio-badge folio-mono text-[10px]">
                      {readingDays.length} d
                    </span>
                  </div>
                  <div className="flex flex-wrap gap-1.5">
                    {Array.from({ length: 56 }).map((_, idx) => {
                      const d = new Date();
                      d.setDate(d.getDate() - (55 - idx));
                      const k = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
                      const entry = readingDays.find((r) => r.date === k);
                      const mins = entry?.minutes || 0;
                      return (
                        <div
                          key={k}
                          title={`${k}: ${mins} min`}
                          className={`h-3.5 w-3.5 rounded-[3px] border border-border-subtle/50 ${
                            mins <= 0
                              ? "bg-elevated"
                              : mins < 10
                                ? "bg-[#F97316]/35"
                                : mins < 25
                                  ? "bg-[#F97316]/70"
                                  : "bg-[#F97316]"
                          }`}
                        />
                      );
                    })}
                  </div>
                </div>

                <div className="folio-bento p-5 space-y-3">
                  <h3 className="folio-display text-sm font-bold">
                    ✨ Codex Frames
                  </h3>
                  <div className="grid grid-cols-2 gap-2">
                    {[
                      { id: "amber_ember", label: "Amber Ember", hex: "#F97316", price: 20 },
                      { id: "gold_laurel", label: "Gold Laurel", hex: "#D4AF37", price: 20 },
                      { id: "petrol_ink", label: "Petrol Ink", hex: "#3FA7B8", price: 20 },
                      { id: "ivory_quill", label: "Ivory Quill", hex: "#FAF7F2", price: 20 },
                    ].map((frame) => {
                      const pRec = (profile || {}) as unknown as Record<string, unknown>;
                      const owned = Array.isArray(pRec.ownedFrames)
                        ? (pRec.ownedFrames as string[]).includes(frame.id)
                        : false;
                      const equipped = pRec.activeProfileFrame === frame.id;
                      return (
                        <button
                          key={frame.id}
                          type="button"
                          disabled={busyFrame === frame.id || !user}
                          onClick={async () => {
                            if (!user) return;
                            setBusyFrame(frame.id);
                            try {
                              if (owned) {
                                await setDoc(
                                  doc(db, "users", user.uid),
                                  { activeProfileFrame: frame.id },
                                  { merge: true }
                                );
                                setStatusMsg(`✓ ${frame.label}`);
                              } else {
                                const fn = httpsCallable(functions, "purchaseGrowthItem");
                                const res = (await fn({
                                  itemType: "profile_frame",
                                  frameId: frame.id,
                                })) as { data?: { success?: boolean } };
                                if (res.data?.success) {
                                  await setDoc(
                                    doc(db, "users", user.uid),
                                    { activeProfileFrame: frame.id },
                                    { merge: true }
                                  );
                                  setStatusMsg(`✓ ${frame.label}`);
                                } else {
                                  setStatusMsg(t("insufficientCoins", "Insufficient Coins"));
                                }
                              }
                            } catch {
                              setStatusMsg(t("webRequestSendFailed", "Action failed"));
                            } finally {
                              setBusyFrame(null);
                            }
                          }}
                          className={`rounded-[12px] border p-2.5 text-left flex items-center gap-2.5 cursor-pointer transition-colors ${
                            equipped
                              ? "border-coral bg-[var(--signal-coral)]/12"
                              : "border-border-subtle bg-elevated/60 hover:border-coral/50"
                          }`}
                        >
                          <span
                            className="h-6 w-6 rounded-full shrink-0 border-2"
                            style={{ borderColor: frame.hex }}
                          />
                          <div className="min-w-0">
                            <div className="text-xs font-bold truncate">{frame.label}</div>
                            <div className="folio-mono text-[10px] text-ink-muted">
                              {equipped ? "✓" : owned ? t("apply", "Apply") : `${frame.price} C`}
                            </div>
                          </div>
                        </button>
                      );
                    })}
                  </div>
                </div>
              </div>

              {/* Rescue Card (ONLY shown when user actually has an active streak > 0!) */}
              {!isActiveToday && currentStreak > 0 && (
                <div className="folio-bento !border-coral/35 !bg-coral/10 p-5 flex flex-wrap items-center gap-4">
                  <span className="text-[28px]">⚡</span>
                  <div className="flex-1 min-w-[200px]">
                    <div className="folio-display text-[15px] font-bold text-coral">
                      {t("webStreakFreezing", "Streak is freezing!")}
                    </div>
                    <div className="mt-0.5 text-xs text-ink-secondary">
                      {t(
                        "webStreakRescuePrompt",
                        "You haven't written today. Rescue your streak for 10 Coins!"
                      )}
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={rescueStreak}
                    className="folio-btn folio-btn-coral !py-2 !text-xs cursor-pointer"
                  >
                    <ShieldCheck className="h-4 w-4" />
                    <span>{t("webRescueCoinsBtn", "Rescue (10 Coins)")}</span>
                  </button>
                </div>
              )}
            </div>
          );
        })()
      ) : (
        <div className="space-y-5">
          <div className="folio-bento !bg-contrast-block !border-contrast-block !rounded-b-none border-b-[3px] !border-b-coral p-6 text-center space-y-2">
            <span className="folio-badge !bg-coral !text-white !border-coral uppercase">
              {t("marathonTitle", "MARATHON WRITING")}
            </span>
            <p className="text-sm text-contrast-ink/75">
              {t("webMarathonStyleSubtitle", "NaNoWriMo Style · Sprint & Race")}
            </p>
          </div>
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
            <div className="lg:col-span-7 space-y-4">
              <h2 className="folio-display text-lg font-bold">
                {t("webActiveEvents", "Active Events")}
              </h2>
              {events.length === 0 ? (
                <div className="folio-bento p-10 text-center space-y-2">
                  <Award className="h-9 w-9 text-coral mx-auto" />
                  <p className="folio-display text-base font-bold">
                    {t("webNoActiveEvents", "No active events right now")}
                  </p>
                  <p className="text-xs text-coral">
                    {t("marathonComingSoon", "Big marathon starts in November!")}
                  </p>
                </div>
              ) : (
                events.map((ev) => {
                  const joined = !!(user && ev.participants.includes(user.uid));
                  return (
                    <div key={ev.id} className="folio-bento p-6 space-y-3">
                      <div className="flex items-center justify-between">
                        <span className="folio-badge folio-badge-coral uppercase">
                          {t("webActiveMarathonUpper", "ACTIVE MARATHON")}
                        </span>
                        <span className="folio-mono text-xs text-ink-muted">
                          {ev.participants.length} {t("webParticipants", "participants")}
                        </span>
                      </div>
                      <h2 className="folio-display text-xl font-bold">{ev.title}</h2>
                      <p className="text-sm text-ink-secondary">{ev.description}</p>
                      {ev.target > 0 && (
                        <div className="folio-mono text-xs text-petrol">
                          {t("webTargetWordsLabel", "Target: {target} words", {
                            target: ev.target,
                          })}
                        </div>
                      )}
                      {user ? (
                        <button
                          type="button"
                          disabled={joined}
                          onClick={() => joinMarathon(ev.id)}
                          className={`folio-btn ${joined ? "folio-btn-outline" : "folio-btn-coral"}`}
                        >
                          {joined
                            ? t("marathonJoined", "Joined Marathon")
                            : t("webJoinMarathon", "Join Marathon")}
                        </button>
                      ) : (
                        <Link prefetch={false} href="/login?next=%2Fchallenges" className="folio-btn folio-btn-coral">
                          {t("login", "Log in to Join")}
                        </Link>
                      )}
                    </div>
                  );
                })
              )}
            </div>

            <div className="lg:col-span-5 folio-bento p-6 space-y-4 h-fit">
              <h2 className="folio-display text-lg font-bold">
                🏆 {t("leaderboard", "Scoreboard")}
              </h2>
              {leaders.length === 0 ? (
                <p className="text-xs text-ink-muted">
                  {t("webLeaderboardEmpty", "No ranked data found for this metric.")}
                </p>
              ) : (
                <div className="space-y-1.5">
                  {leaders.map((l, i) => {
                    const isMe = user?.uid === l.uid;
                    return (
                      <Link
                        prefetch={false}
                        key={l.uid}
                        href={`/user/${l.uid}`}
                        className={`flex items-center gap-3 rounded-[12px] border px-3 py-2.5 transition-colors ${
                          isMe
                            ? "border-coral bg-coral/10"
                            : "border-border-subtle bg-card hover:border-coral/50"
                        }`}
                      >
                        <span
                          className={`folio-mono flex h-[30px] w-[34px] shrink-0 items-center justify-center rounded-[8px] text-[11px] font-bold ${
                            i < 3 ? "bg-contrast-block text-contrast-ink" : "bg-elevated text-ink-primary"
                          }`}
                        >
                          {String(i + 1).padStart(2, "0")}
                        </span>
                        <span
                          className={`flex-1 truncate text-sm ${isMe ? "font-bold" : "font-semibold"}`}
                        >
                          {l.name}
                          {isMe && (
                            <span className="folio-mono ml-1.5 text-[9px] text-coral uppercase">
                              {t("webYouBadge", "YOU")}
                            </span>
                          )}
                        </span>
                        <span className="folio-mono text-[13px] font-bold text-coral shrink-0">
                          {formatLocaleNumber(l.words, locale)}
                          <span className="ml-1 text-[10px] font-normal text-ink-muted">
                            {t("metricWord", "words")}
                          </span>
                        </span>
                      </Link>
                    );
                  })}
                </div>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
