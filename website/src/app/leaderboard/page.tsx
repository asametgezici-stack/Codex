"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import {
  Award,
  BookOpen,
  Eye,
  Flame,
  Heart,
  MessageSquare,
  Star,
  Trophy,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { UserBadges } from "@/components/UserBadges";
import { isActivePremiumUser, isPioneerMember } from "@/lib/auth-helpers";
import { formatCompactNumber, sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { getTranslatedCategory } from "@/lib/i18n/helpers";

interface LeaderUserRow {
  uid: string;
  name: string;
  username: string;
  profilePic: string;
  score: number;
  isVerified: boolean;
  isFounder: boolean;
  isPremium: boolean;
  joinIndex?: number;
}

interface LeaderStoryRow {
  storyId: string;
  title: string;
  coverUrl: string;
  authorId: string;
  authorName: string;
  category: string;
  views: number;
  likes: number;
  comments: number;
  chapters: number;
  rating: number;
  engagementScore: number;
}

type LeaderboardMetricKey =
  | "top_stories"
  | "author_reads"
  | "reader_words"
  | "author_works"
  | "author_words"
  | "reader_chapters"
  | "top_followers"
  | "top_community";

const METRICS: Array<{
  key: LeaderboardMetricKey;
  labelKey: string;
  labelFallback: string;
  unitKey: string;
  unitFallback: string;
}> = [
  { key: "top_stories", labelKey: "leaderboardTopStories", labelFallback: "Top Stories", unitKey: "leaderboardUnitReads", unitFallback: "reads" },
  { key: "author_reads", labelKey: "leaderboardTopAuthors", labelFallback: "Top Read Authors", unitKey: "leaderboardUnitReads", unitFallback: "reads" },
  { key: "reader_words", labelKey: "leaderboardTopReaders", labelFallback: "Top Readers", unitKey: "leaderboardUnitWords", unitFallback: "words" },
  { key: "author_works", labelKey: "works", labelFallback: "Published Works", unitKey: "leaderboardUnitWorks", unitFallback: "works" },
  { key: "author_words", labelKey: "leaderboardWordsWritten", labelFallback: "Words Written", unitKey: "leaderboardUnitWords", unitFallback: "words" },
  { key: "reader_chapters", labelKey: "leaderboardChaptersRead", labelFallback: "Chapters Read", unitKey: "leaderboardUnitChapters", unitFallback: "chapters" },
  { key: "top_followers", labelKey: "metricFollower", labelFallback: "Most Followed", unitKey: "leaderboardUnitFollowers", unitFallback: "followers" },
  { key: "top_community", labelKey: "leaderboardCommunity", labelFallback: "Community", unitKey: "leaderboardUnitActions", unitFallback: "actions" },
];

function isExcludedUser(uid: string, data: Record<string, unknown>): boolean {
  if (!uid || uid === "codex_library_official") return true;
  if (
    data.isDeleted === true ||
    data.deleted === true ||
    data.status === "deleted" ||
    data.isBanned === true ||
    data.isTest === true
  ) {
    return true;
  }
  const handle = String(data.username || "").trim().toLowerCase().replace(/^@/, "");
  return handle === "codex" || handle === "deleted";
}

function resolveRealName(data: Record<string, unknown>): string {
  const rawName = String(data.name || data.displayName || "").trim();
  const rawUser = String(data.username || "").trim().replace(/^@/, "");
  const lower = rawName.toLowerCase();
  const invalid =
    !rawName ||
    lower === "user" ||
    lower === "okur" ||
    lower === "anonim" ||
    lower === "anonymous" ||
    lower === "silinmiş kullanıcı" ||
    lower.startsWith("user_");
  if (!invalid) return rawName;
  if (rawUser && !rawUser.toLowerCase().startsWith("user_") && rawUser.toLowerCase() !== "deleted") {
    return rawUser;
  }
  return "";
}

function parseUserRows(raw: unknown): LeaderUserRow[] {
  if (!Array.isArray(raw)) return [];
  return raw
    .map((item) => {
      const r = (item || {}) as Record<string, unknown>;
      const uid = String(r.uid || "").trim();
      const score = Math.floor(Number(r.score || 0) || 0);
      const name = String(r.name || "").trim();
      if (!uid || uid === "codex_library_official" || score <= 0 || !name) return null;
      const rawJoin = Number(r.joinIndex);
      const joinIndex = Number.isFinite(rawJoin) && rawJoin > 0 ? rawJoin : undefined;
      return {
        uid,
        name,
        username: String(r.username || ""),
        profilePic: sanitizeCoverUrl(r.profilePic),
        score,
        isVerified: r.isVerified === true,
        isFounder: r.isFounder === true,
        isPremium: r.isPremium === true,
        joinIndex,
      } as LeaderUserRow;
    })
    .filter((x): x is LeaderUserRow => x !== null)
    .slice(0, 25);
}

function parseStoryRows(raw: unknown): LeaderStoryRow[] {
  if (!Array.isArray(raw)) return [];
  return raw
    .map((item) => {
      const r = (item || {}) as Record<string, unknown>;
      const storyId = String(r.storyId || "").trim();
      const title = String(r.title || "").trim();
      const authorId = String(r.authorId || "").trim();
      if (!storyId || !title || authorId === "codex_library_official") return null;
      return {
        storyId,
        title,
        coverUrl: sanitizeCoverUrl(r.coverUrl),
        authorId,
        authorName: String(r.authorName || ""),
        category: String(r.category || ""),
        views: Math.max(0, Number(r.views || 0) || 0),
        likes: Math.max(0, Number(r.likes || 0) || 0),
        comments: Math.max(0, Number(r.comments || 0) || 0),
        chapters: Math.max(1, Number(r.chapters || 1) || 1),
        rating: Math.max(0, Math.min(5, Number(r.rating || 0) || 0)),
        engagementScore: Math.max(0, Number(r.engagementScore || 0) || 0),
      } as LeaderStoryRow;
    })
    .filter((x): x is LeaderStoryRow => x !== null && x.engagementScore > 0)
    .slice(0, 25);
}

export default function LeaderboardPage() {
  const { user, loading: authLoading } = useAuth();
  const { t } = useI18n();

  const [metric, setMetric] = useState<LeaderboardMetricKey>("top_stories");
  const [serverSnapshot, setServerSnapshot] = useState<Record<string, unknown> | null>(null);
  const [snapshotLoaded, setSnapshotLoaded] = useState(false);

  const [storyRows, setStoryRows] = useState<LeaderStoryRow[]>([]);
  const [userRows, setUserRows] = useState<LeaderUserRow[]>([]);
  const [loadedKey, setLoadedKey] = useState<string>("");
  const [needsAuth, setNeedsAuth] = useState(false);

  // 1. Load public server-verified snapshot `app_config/leaderboards` once
  useEffect(() => {
    let cancelled = false;
    getDoc(doc(db, "app_config", "leaderboards"))
      .then((snap) => {
        if (cancelled) return;
        setServerSnapshot(snap.exists() ? (snap.data() as Record<string, unknown>) : null);
        setSnapshotLoaded(true);
      })
      .catch(() => {
        if (!cancelled) setSnapshotLoaded(true);
      });
    return () => {
      cancelled = true;
    };
  }, []);

  const requestKey = `${metric}|${snapshotLoaded ? "ready" : "wait"}|${user?.uid || "anon"}`;
  const loading = !snapshotLoaded || loadedKey !== requestKey;

  // 2. Resolve active metric from verified snapshot OR live real Firestore fallback (zero fake/0-score rows)
  useEffect(() => {
    if (!snapshotLoaded) return;
    let cancelled = false;

    const loadMetric = async () => {
      // Fast path: server-verified public snapshot
      if (serverSnapshot) {
        if (metric === "top_stories") {
          const parsed = parseStoryRows(serverSnapshot.top_stories);
          if (parsed.length > 0) {
            if (!cancelled) {
              setStoryRows(parsed);
              setNeedsAuth(false);
              setLoadedKey(requestKey);
            }
            return;
          }
        } else {
          const parsed = parseUserRows(serverSnapshot[metric]);
          if (parsed.length > 0) {
            if (!cancelled) {
              setUserRows(parsed);
              setNeedsAuth(false);
              setLoadedKey(requestKey);
            }
            return;
          }
        }
      }

      // Live real-data fallback if server snapshot hasn't run yet
      if (metric === "top_stories" || metric === "author_reads" || metric === "author_works") {
        try {
          const snap = await getDocs(
            query(
              collection(db, "stories"),
              where("isPublished", "==", true),
              orderBy("stats.views", "desc"),
              limit(120)
            )
          );
          if (cancelled) return;

          if (metric === "top_stories") {
            const list: LeaderStoryRow[] = [];
            for (const d of snap.docs) {
              const s = d.data() as Record<string, unknown>;
              const authorId = String(s.authorId || "").trim();
              if (!authorId || authorId === "codex_library_official") continue;
              const st = (s.stats as Record<string, unknown>) || {};
              const views = Math.max(0, Number(st.views || 0) || 0);
              const likes = Math.max(0, Number(st.likes || 0) || 0);
              const comments = Math.max(0, Number(st.totalComments || st.comments || 0) || 0);
              const rating = Math.max(0, Math.min(5, Number(st.rating || 0) || 0));
              const ratingCount = Math.max(0, Number(st.ratingCount || 0) || 0);
              const engagementScore = Math.round(
                views + likes * 6 + comments * 8 + rating * Math.min(ratingCount, 50) * 5
              );
              if (engagementScore <= 0) continue;
              list.push({
                storyId: d.id,
                title: String(s.title || ""),
                coverUrl: sanitizeCoverUrl(s.coverUrl),
                authorId,
                authorName: String(s.authorName || ""),
                category: String(
                  s.category || (Array.isArray(s.categories) ? s.categories[0] : "") || ""
                ),
                views,
                likes,
                comments,
                chapters: Math.max(1, Number(st.chapters || s.chapterCount || 1) || 1),
                rating: Math.round(rating * 10) / 10,
                engagementScore,
              });
            }
            list.sort((a, b) => b.engagementScore - a.engagementScore || b.views - a.views);
            setStoryRows(list.slice(0, 25));
            setNeedsAuth(false);
            setLoadedKey(requestKey);
            return;
          }

          // Aggregate live author reads / published works from real published stories
          const byAuthor = new Map<
            string,
            { name: string; views: number; works: number; pic: string }
          >();
          for (const d of snap.docs) {
            const s = d.data() as Record<string, unknown>;
            const authorId = String(s.authorId || "").trim();
            if (!authorId || authorId === "codex_library_official") continue;
            const st = (s.stats as Record<string, unknown>) || {};
            const views = Math.max(0, Number(st.views || 0) || 0);
            const cur = byAuthor.get(authorId) || {
              name: String(s.authorName || "").trim(),
              views: 0,
              works: 0,
              pic: sanitizeCoverUrl(s.authorImage),
            };
            cur.views += views;
            cur.works += 1;
            if (!cur.name) cur.name = String(s.authorName || "").trim();
            if (!cur.pic) cur.pic = sanitizeCoverUrl(s.authorImage);
            byAuthor.set(authorId, cur);
          }

          const resolved: LeaderUserRow[] = [];
          await Promise.all(
            Array.from(byAuthor.entries()).map(async ([uid, agg]) => {
              const score = metric === "author_reads" ? agg.views : agg.works;
              if (score <= 0) return;
              let name = agg.name;
              let username = "";
              let profilePic = agg.pic;
              let isVerified = false;
              let isFounder = false;
              let isPremium = false;
              let joinIndex: number | undefined;
              try {
                const statSnap = await getDoc(doc(db, "user_stats", uid));
                if (statSnap.exists()) {
                  const u = statSnap.data() as Record<string, unknown>;
                  if (isExcludedUser(uid, u)) return;
                  name = resolveRealName(u) || name;
                  username = String(u.username || "");
                  profilePic = sanitizeCoverUrl(u.profilePic) || profilePic;
                  isVerified = u.isVerified === true;
                  const j = Number(u.joinIndex);
                  joinIndex = Number.isFinite(j) && j > 0 ? j : undefined;
                  isFounder = isPioneerMember({ isFounder: u.isFounder, joinIndex });
                  isPremium = isActivePremiumUser(u);
                }
              } catch {}
              if (!name) return;
              resolved.push({
                uid,
                name,
                username,
                profilePic,
                score,
                isVerified,
                isFounder,
                isPremium,
                joinIndex,
              });
            })
          );
          if (cancelled) return;
          resolved.sort((a, b) => b.score - a.score);
          setUserRows(resolved.slice(0, 25));
          setNeedsAuth(false);
          setLoadedKey(requestKey);
          return;
        } catch {
          if (!cancelled) {
            setUserRows([]);
            setStoryRows([]);
            setLoadedKey(requestKey);
          }
          return;
        }
      }

      // User-stat based live fallback (strictly excludes system/deleted/0-score rows)
      const firestoreFieldMap: Record<string, string> = {
        reader_words: "stats.words",
        author_words: "stats.written_words",
        reader_chapters: "stats.chapters",
        top_followers: "followerCount",
        top_community: "stats.comments",
      };
      const orderField = firestoreFieldMap[metric] || "stats.words";
      try {
        const snap = await getDocs(
          query(collection(db, "users"), orderBy(orderField, "desc"), limit(40))
        );
        if (cancelled) return;
        const parsed: LeaderUserRow[] = [];
        for (const d of snap.docs) {
          const data = d.data() as Record<string, unknown>;
          if (isExcludedUser(d.id, data)) continue;
          const name = resolveRealName(data);
          if (!name) continue;
          const stats = (data.stats as Record<string, unknown>) || {};
          let score = 0;
          if (metric === "top_followers") {
            score = Math.max(
              Number(data.followerCount || 0) || 0,
              Number(stats.followers || 0) || 0
            );
          } else if (metric === "top_community") {
            score =
              (Number(stats.comments || 0) || 0) + (Number(stats.ratings || 0) || 0);
          } else {
            const subKey = orderField.split(".")[1];
            score = Number(stats[subKey] || 0) || 0;
          }
          score = Math.floor(score);
          if (score <= 0) continue;

          const rawJoin = Number(data.joinIndex);
          const joinIndex = Number.isFinite(rawJoin) && rawJoin > 0 ? rawJoin : undefined;
          parsed.push({
            uid: d.id,
            name,
            username: String(data.username || ""),
            profilePic: sanitizeCoverUrl(data.profilePic || data.photoURL),
            score,
            isVerified: data.isVerified === true,
            isFounder: isPioneerMember({ isFounder: data.isFounder, joinIndex }),
            isPremium: isActivePremiumUser(data),
            joinIndex,
          });
          if (parsed.length >= 25) break;
        }
        parsed.sort((a, b) => b.score - a.score);
        setUserRows(parsed);
        setNeedsAuth(false);
        setLoadedKey(requestKey);
      } catch {
        if (!cancelled) {
          setNeedsAuth(!user);
          setLoadedKey(requestKey);
        }
      }
    };

    void loadMetric();
    return () => {
      cancelled = true;
    };
  }, [metric, snapshotLoaded, serverSnapshot, user, requestKey]);

  const activeMeta = METRICS.find((m) => m.key === metric) || METRICS[0];
  const unitLabel = t(activeMeta.unitKey, activeMeta.unitFallback);
  const top3Users = userRows.slice(0, 3);
  const restUsers = userRows.slice(3);

  return (
    <div className="mx-auto max-w-[1200px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1.5">
          <span className="folio-badge folio-badge-coral">
            {t("globalRanking", "LIVE RANKINGS")}
          </span>
          <h1 className="folio-display text-3xl font-bold flex items-center gap-2.5">
            <Trophy className="h-7 w-7 text-coral" />
            <span>{t("leaderboard", "Leaderboard")}</span>
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "leaderboardLiveSubtitle",
              "Live rankings powered strictly by verified reads, stories, words, and community engagement."
            )}
          </p>
        </div>
      </div>

      {/* Metric Tabs */}
      <div className="flex flex-wrap gap-2">
        {METRICS.map((m) => (
          <button
            key={m.key}
            type="button"
            onClick={() => setMetric(m.key)}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              metric === m.key ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {m.key === "top_stories" && <Flame className="h-3.5 w-3.5" />}
            {t(m.labelKey, m.labelFallback)}
          </button>
        ))}
      </div>

      {!authLoading && needsAuth ? (
        <div className="folio-bento p-8 text-center space-y-4">
          <Award className="h-9 w-9 text-coral mx-auto" />
          <h2 className="folio-display text-xl font-bold">
            {t("webLeaderboardLoginTitle", "Sign In to View User Rankings")}
          </h2>
          <p className="text-sm text-ink-secondary">
            {t(
              "webLeaderboardLoginDesc",
              "Due to security rules, user profiles are listed for signed-in members."
            )}
          </p>
          <Link href="/login?next=%2Fleaderboard" className="folio-btn folio-btn-coral">
            {t("login", "Log In")}
          </Link>
        </div>
      ) : loading ? (
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-40 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : metric === "top_stories" ? (
        storyRows.length === 0 ? (
          <div className="folio-bento p-10 text-center text-sm text-ink-muted">
            {t("webLeaderboardEmpty", "No ranked data found for this metric.")}
          </div>
        ) : (
          <div className="space-y-3">
            {storyRows.map((story, idx) => {
              const rank = idx + 1;
              const rankStyle =
                rank === 1
                  ? "bg-amber-500 text-white"
                  : rank === 2
                    ? "bg-slate-400 text-white"
                    : rank === 3
                      ? "bg-amber-700 text-white"
                      : "bg-elevated text-ink-primary border border-border-subtle";
              return (
                <Link
                  key={story.storyId}
                  href={`/story/${story.storyId}`}
                  className={`folio-bento folio-bento-interactive p-4 flex items-center gap-4 ${
                    rank === 1 ? "!border-coral" : ""
                  }`}
                >
                  <span
                    className={`folio-mono flex h-9 w-9 shrink-0 items-center justify-center rounded-[10px] text-xs font-black ${rankStyle}`}
                  >
                    #{rank}
                  </span>
                  <div className="h-16 w-12 rounded-[9px] bg-elevated overflow-hidden border border-border-subtle shrink-0">
                    <SafeImg
                      src={story.coverUrl}
                      alt={story.title}
                      className="h-full w-full object-cover"
                      fallback={
                        <div className="h-full w-full flex items-center justify-center">
                          <BookOpen className="h-4 w-4 text-ink-muted" />
                        </div>
                      }
                    />
                  </div>
                  <div className="min-w-0 flex-1 space-y-1">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="folio-display text-base font-bold text-ink-primary truncate">
                        {story.title}
                      </span>
                      {story.category && (
                        <span className="rounded-full border border-border-subtle bg-elevated px-2 py-0.5 text-[10px] font-semibold text-ink-secondary">
                          {getTranslatedCategory(story.category, t)}
                        </span>
                      )}
                    </div>
                    <div className="text-xs text-ink-secondary truncate">
                      {story.authorName || t("author", "Author")} · {story.chapters}{" "}
                      {t("leaderboardChapterShort", "ch")}
                    </div>
                    <div className="flex flex-wrap items-center gap-3.5 folio-mono text-[11px] text-ink-muted">
                      <span className="inline-flex items-center gap-1 text-coral font-bold">
                        <Eye className="h-3 w-3" /> {formatCompactNumber(story.views)}
                      </span>
                      <span className="inline-flex items-center gap-1">
                        <Heart className="h-3 w-3 text-coral" /> {formatCompactNumber(story.likes)}
                      </span>
                      <span className="inline-flex items-center gap-1">
                        <MessageSquare className="h-3 w-3" /> {formatCompactNumber(story.comments)}
                      </span>
                      {story.rating > 0 && (
                        <span className="inline-flex items-center gap-1 text-amber-500 font-bold">
                          <Star className="h-3 w-3 fill-current" /> {story.rating.toFixed(1)}
                        </span>
                      )}
                    </div>
                  </div>
                </Link>
              );
            })}
          </div>
        )
      ) : userRows.length === 0 ? (
        <div className="folio-bento p-10 text-center text-sm text-ink-muted">
          {t("webLeaderboardEmpty", "No ranked data found for this metric.")}
        </div>
      ) : (
        <>
          {/* Top 3 Podium Cards */}
          <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
            {top3Users.map((row, idx) => {
              const initial = row.name.slice(0, 1).toLocaleUpperCase("tr-TR") || "C";
              return (
                <Link
                  key={row.uid}
                  href={`/user/${row.uid}`}
                  className={`folio-bento folio-bento-interactive p-6 flex items-center gap-4 ${
                    idx === 0 ? "!border-coral" : ""
                  }`}
                >
                  <div className="relative">
                    <div className="h-16 w-16 rounded-full border-2 border-coral bg-[var(--contrast-block)] overflow-hidden flex items-center justify-center">
                      <SafeImg
                        src={row.profilePic}
                        alt={row.name}
                        className="h-full w-full object-cover"
                        fallback={
                          <span className="folio-display text-xl font-bold text-[var(--contrast-ink)]">
                            {initial}
                          </span>
                        }
                      />
                    </div>
                    <span className="folio-badge !bg-coral !text-white !border-transparent absolute -bottom-1 -right-1">
                      #{idx + 1}
                    </span>
                  </div>
                  <div className="min-w-0 flex-1">
                    <div className="flex items-center gap-1.5 flex-wrap">
                      <span className="folio-display text-lg font-bold truncate">
                        {row.name}
                      </span>
                      <UserBadges
                        isVerified={row.isVerified}
                        isFounder={row.isFounder}
                        joinIndex={row.joinIndex}
                        isPremium={row.isPremium}
                        size="xs"
                        t={t}
                      />
                    </div>
                    {row.username && (
                      <div className="folio-mono text-xs text-ink-muted truncate">
                        {row.username.startsWith("@") ? row.username : `@${row.username}`}
                      </div>
                    )}
                    <div className="folio-mono text-base font-bold text-coral mt-1">
                      {formatCompactNumber(row.score)}{" "}
                      <span className="text-[11px] font-medium text-ink-muted">{unitLabel}</span>
                    </div>
                  </div>
                </Link>
              );
            })}
          </div>

          {/* Ranks 4+ */}
          {restUsers.length > 0 && (
            <div className="folio-bento divide-y divide-border-subtle px-5">
              {restUsers.map((row, idx) => {
                const initial = row.name.slice(0, 1).toLocaleUpperCase("tr-TR") || "C";
                return (
                  <Link
                    key={row.uid}
                    href={`/user/${row.uid}`}
                    className="flex items-center justify-between gap-4 py-3.5 hover:text-coral transition-colors"
                  >
                    <div className="flex items-center gap-3.5 min-w-0">
                      <span className="folio-badge !w-9 justify-center">
                        {String(idx + 4).padStart(2, "0")}
                      </span>
                      <div className="h-10 w-10 rounded-full border border-border-subtle bg-[var(--contrast-block)] overflow-hidden flex items-center justify-center shrink-0">
                        <SafeImg
                          src={row.profilePic}
                          alt={row.name}
                          className="h-full w-full object-cover"
                          fallback={
                            <span className="folio-display text-sm font-bold text-[var(--contrast-ink)]">
                              {initial}
                            </span>
                          }
                        />
                      </div>
                      <div className="min-w-0">
                        <div className="flex items-center gap-1.5 flex-wrap">
                          <span className="text-sm font-bold truncate">{row.name}</span>
                          <UserBadges
                            isVerified={row.isVerified}
                            isFounder={row.isFounder}
                            joinIndex={row.joinIndex}
                            isPremium={row.isPremium}
                            size="xs"
                            t={t}
                          />
                        </div>
                        {row.username && (
                          <div className="folio-mono text-xs text-ink-muted truncate">
                            {row.username.startsWith("@") ? row.username : `@${row.username}`}
                          </div>
                        )}
                      </div>
                    </div>
                    <span className="folio-mono text-sm font-bold text-ink-primary shrink-0">
                      {formatCompactNumber(row.score)}{" "}
                      <span className="text-[11px] font-normal text-ink-muted">{unitLabel}</span>
                    </span>
                  </Link>
                );
              })}
            </div>
          )}
        </>
      )}
    </div>
  );
}
