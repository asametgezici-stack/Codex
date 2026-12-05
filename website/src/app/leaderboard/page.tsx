"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, getDocs, limit, orderBy, query } from "firebase/firestore";
import { Award, Trophy, User as UserIcon } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { formatCompactNumber } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";

interface LeaderRow {
  uid: string;
  name: string;
  username: string;
  profilePic: string;
  score: number;
  isVerified: boolean;
}

const METRICS = [
  { key: "stats.words", labelKey: "metricWord", fallback: "Okunan Kelime" },
  { key: "stats.works", labelKey: "books", fallback: "Eser" },
  { key: "stats.views", labelKey: "metricReads", fallback: "Okunma" },
  { key: "stats.chapters", labelKey: "chapter", fallback: "Bölüm" },
  { key: "stats.ratings", labelKey: "metricRating", fallback: "Puan" },
  { key: "stats.comments", labelKey: "comments", fallback: "Yorum" },
  { key: "stats.followers", labelKey: "metricFollower", fallback: "Takipçi" },
];

export default function LeaderboardPage() {
  const { user, loading: authLoading } = useAuth();
  const { t } = useI18n();
  const [metric, setMetric] = useState("stats.words");
  const [rows, setRows] = useState<LeaderRow[]>([]);
  const [loadedKey, setLoadedKey] = useState<string>("");
  const [needsAuth, setNeedsAuth] = useState(false);

  const requestKey = `${metric}|${user?.uid || "anon"}`;
  const loading = loadedKey !== requestKey;

  useEffect(() => {
    let cancelled = false;
    const field = metric.split(".")[1] || "words";
    getDocs(query(collection(db, "users"), orderBy(metric, "desc"), limit(25)))
      .then((snap) => {
        if (cancelled) return;
        const parsed: LeaderRow[] = [];
        for (const d of snap.docs) {
          const data = d.data();
          if (data.isDeleted === true || data.deleted === true) continue;
          const stats = (data.stats as Record<string, unknown>) || {};
          parsed.push({
            uid: d.id,
            name: String(data.name || data.displayName || data.username || "Okur"),
            username: String(data.username || ""),
            profilePic: String(data.profilePic || data.photoURL || ""),
            score: Number(stats[field] ?? 0) || 0,
            isVerified: data.isVerified === true,
          });
          if (parsed.length >= 20) break;
        }
        setRows(parsed);
        setNeedsAuth(false);
        setLoadedKey(requestKey);
      })
      .catch(() => {
        if (cancelled) return;
        setNeedsAuth(!user);
        setLoadedKey(requestKey);
      });

    return () => {
      cancelled = true;
    };
  }, [metric, user, requestKey]);

  const top3 = rows.slice(0, 3);
  const rest = rows.slice(3);

  return (
    <div className="mx-auto max-w-[1200px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">SIRALAMA</span>
          <h1 className="folio-display text-3xl font-bold flex items-center gap-2.5">
            <Trophy className="h-7 w-7 text-coral" />
            <span>{t("leaderboard", "Liderler Tablosu")}</span>
          </h1>
          <p className="text-sm text-ink-secondary">
            7 farklı kategoride Codex&apos;in en üretken yazarları ve en aktif okurları.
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
            className={`folio-btn !py-2 !px-4 !text-xs ${
              metric === m.key ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t(m.labelKey, m.fallback)}
          </button>
        ))}
      </div>

      {!authLoading && needsAuth ? (
        <div className="folio-bento p-8 text-center space-y-4">
          <Award className="h-9 w-9 text-coral mx-auto" />
          <h2 className="folio-display text-xl font-bold">
            Kullanıcı Sıralamasını Görüntülemek İçin Giriş Yap
          </h2>
          <p className="text-sm text-ink-secondary">
            Kullanıcı profilleri güvenlik kuralları gereği oturum açmış üyelere listelenir.
          </p>
          <Link href="/login?next=%2Fleaderboard" className="folio-btn folio-btn-coral">
            {t("login", "Giriş Yap")}
          </Link>
        </div>
      ) : loading ? (
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-40 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : rows.length === 0 ? (
        <div className="folio-bento p-10 text-center text-sm text-ink-muted">
          Bu metrikte sıralanmış veri bulunamadı.
        </div>
      ) : (
        <>
          {/* Top 3 Podium Cards */}
          <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
            {top3.map((row, idx) => (
              <Link
                key={row.uid}
                href={`/user/${row.uid}`}
                className={`folio-bento folio-bento-interactive p-6 flex items-center gap-4 ${
                  idx === 0 ? "!border-coral" : ""
                }`}
              >
                <div className="relative">
                  <div className="h-16 w-16 rounded-full border-2 border-coral bg-elevated overflow-hidden flex items-center justify-center">
                    <SafeImg
                      src={row.profilePic}
                      alt={row.name}
                      className="h-full w-full object-cover"
                      fallback={<UserIcon className="h-7 w-7 text-ink-secondary" />}
                    />
                  </div>
                  <span className="folio-badge !bg-coral !text-white !border-transparent absolute -bottom-1 -right-1">
                    #{idx + 1}
                  </span>
                </div>
                <div className="min-w-0 flex-1">
                  <div className="folio-display text-lg font-bold truncate">{row.name}</div>
                  {row.username && (
                    <div className="folio-mono text-xs text-ink-muted truncate">
                      {row.username}
                    </div>
                  )}
                  <div className="folio-mono text-base font-bold text-coral mt-1">
                    {formatCompactNumber(row.score)}
                  </div>
                </div>
              </Link>
            ))}
          </div>

          {/* Ranks 4+ */}
          {rest.length > 0 && (
            <div className="folio-bento divide-y divide-border-subtle px-5">
              {rest.map((row, idx) => (
                <Link
                  key={row.uid}
                  href={`/user/${row.uid}`}
                  className="flex items-center justify-between gap-4 py-3.5 hover:text-coral transition-colors"
                >
                  <div className="flex items-center gap-3.5 min-w-0">
                    <span className="folio-badge !w-9 justify-center">
                      {String(idx + 4).padStart(2, "0")}
                    </span>
                    <div className="h-10 w-10 rounded-full border border-border-subtle bg-elevated overflow-hidden flex items-center justify-center shrink-0">
                      <SafeImg
                        src={row.profilePic}
                        alt={row.name}
                        className="h-full w-full object-cover"
                        fallback={<UserIcon className="h-4 w-4 text-ink-secondary" />}
                      />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-bold truncate">{row.name}</div>
                      {row.username && (
                        <div className="folio-mono text-xs text-ink-muted truncate">
                          {row.username}
                        </div>
                      )}
                    </div>
                  </div>
                  <span className="folio-mono text-sm font-bold text-ink-primary">
                    {formatCompactNumber(row.score)}
                  </span>
                </Link>
              ))}
            </div>
          )}
        </>
      )}
    </div>
  );
}
