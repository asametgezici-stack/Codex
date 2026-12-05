"use client";

import React, { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import {
  arrayUnion,
  collection,
  doc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  runTransaction,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
} from "firebase/firestore";
import { Award, Flame, Flag, ShieldCheck } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { db } from "@/lib/firebase-client";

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

const CHALLENGE_TYPES = [
  { key: "yearly_books", label: "Yıllık Okunan Kitap", defaultTarget: 24 },
  { key: "chapters_read", label: "Okunan Bölüm Sayısı", defaultTarget: 120 },
  { key: "reading_hours", label: "Okuma Saati", defaultTarget: 50 },
  { key: "monthly_genres", label: "Keşfedilen Tür Sayısı", defaultTarget: 8 },
  { key: "new_authors", label: "Yeni Yazar Keşfi", defaultTarget: 15 },
];

export default function ChallengesPage() {
  const { user, profile } = useAuth();
  const [tab, setTab] = useState<"reading" | "streak" | "marathon">("reading");
  const [challenges, setChallenges] = useState<ChallengeDoc[]>([]);
  const [writingDays, setWritingDays] = useState<WritingDayDoc[]>([]);
  const [events, setEvents] = useState<MarathonEvent[]>([]);
  const [leaders, setLeaders] = useState<Array<{ uid: string; name: string; words: number }>>([]);
  const [statusMsg, setStatusMsg] = useState("");
  const currentYear = new Date().getFullYear();

  const reloadAll = useCallback(async (uid?: string) => {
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
            title: String(d.data().title || "Yazma Maratonu"),
            description: String(d.data().description || ""),
            target: Number(d.data().target || 0),
            participants: Array.isArray(d.data().participants)
              ? d.data().participants.map(String)
              : [],
          }))
        )
      )
      .catch(() => {});

    if (!uid) return;

    getDocs(
      query(collection(db, "users", uid, "challenges"), where("year", "==", currentYear))
    )
      .then((snap) =>
        setChallenges(
          snap.docs.map((d) => ({
            id: d.id,
            type: String(d.data().type || ""),
            target: Number(d.data().target || 10),
            current: Number(d.data().current || 0),
            year: Number(d.data().year || currentYear),
            isCompleted: d.data().isCompleted === true,
          }))
        )
      )
      .catch(() => {});

    const heatmapStart = new Date();
    heatmapStart.setDate(heatmapStart.getDate() - 365);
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

    getDocs(query(collection(db, "users"), orderBy("stats.written_words", "desc"), limit(20)))
      .then((snap) =>
        setLeaders(
          snap.docs.map((d) => ({
            uid: d.id,
            name: String(d.data().name || d.data().username || "Yazar"),
            words: Number(d.data().stats?.written_words || 0),
          }))
        )
      )
      .catch(() => {});
  }, [currentYear]);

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

  const setChallengeGoal = async (typeKey: string, target: number) => {
    if (!user) return;
    const id = `${typeKey}_${currentYear}`;
    const existing = challenges.find((c) => c.type === typeKey);
    const cur = existing?.current || 0;
    await setDoc(
      doc(db, "users", user.uid, "challenges", id),
      {
        type: typeKey,
        target,
        current: cur,
        year: currentYear,
        startDate: existing ? undefined : new Date().toISOString(),
        isCompleted: cur >= target,
        lastUpdated: serverTimestamp(),
      },
      { merge: true }
    );
    setStatusMsg("Hedef güncellendi.");
    await reloadAll(user.uid);
  };

  const rescueStreak = async () => {
    if (!user) return;
    const now = new Date();
    const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
    try {
      await runTransaction(db, async (tx) => {
        const uRef = doc(db, "users", user.uid);
        const uSnap = await tx.get(uRef);
        const coins = Number(uSnap.data()?.codexCoins || 0);
        if (coins < 10) throw new Error("Yetersiz coin");
        const currentStreak = Number(uSnap.data()?.stats?.streak || 0);
        tx.update(uRef, {
          codexCoins: coins - 10,
          "stats.streak": currentStreak,
          "stats.last_write_date": todayKey,
          "stats.streak_rescued": increment(1),
        });
        tx.set(
          doc(db, "users", user.uid, "writing_days", todayKey),
          { date: todayKey, words: 0, rescued: true, lastUpdate: serverTimestamp() },
          { merge: true }
        );
      });
      setStatusMsg("Yazma serin 10 Coin ile kurtarıldı!");
    } catch {
      setStatusMsg("Seri kurtarmak için en az 10 Coin gerekiyor.");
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
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">GELİŞİM & MOTİVASYON</span>
          <h1 className="folio-display text-3xl font-bold">
            Hedefler, Yazma Serisi ve Maratonlar
          </h1>
        </div>
        <div className="flex flex-wrap gap-2">
          <button
            type="button"
            onClick={() => setTab("reading")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "reading" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Flag className="h-3.5 w-3.5" />
            <span>Okuma Hedefleri</span>
          </button>
          <button
            type="button"
            onClick={() => setTab("streak")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "streak" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Flame className="h-3.5 w-3.5" />
            <span>Yazma Serisi</span>
          </button>
          <button
            type="button"
            onClick={() => setTab("marathon")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "marathon" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Award className="h-3.5 w-3.5" />
            <span>Yazma Maratonu</span>
          </button>
        </div>
      </div>

      {statusMsg && (
        <div className="folio-bento p-4 text-sm font-semibold text-coral">{statusMsg}</div>
      )}

      {!user && tab !== "marathon" ? (
        <div className="folio-bento p-8 text-center space-y-4">
          <p className="text-sm text-ink-secondary">
            Kişisel okuma hedeflerini ve yazma serini yönetmek için giriş yap.
          </p>
          <Link href="/login?next=%2Fchallenges" className="folio-btn folio-btn-coral">
            Giriş Yap
          </Link>
        </div>
      ) : tab === "reading" ? (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {CHALLENGE_TYPES.map((ct) => {
            const docItem = challenges.find((c) => c.type === ct.key);
            const target = docItem?.target || ct.defaultTarget;
            const current = docItem?.current || 0;
            const pct = Math.min(100, Math.round((current / Math.max(1, target)) * 100));
            return (
              <div key={ct.key} className="folio-bento p-5 space-y-4">
                <div className="flex items-center justify-between">
                  <span className="folio-badge folio-badge-petrol">{currentYear}</span>
                  <span className="folio-mono text-xs font-bold text-coral">%{pct}</span>
                </div>
                <h2 className="folio-display text-lg font-bold">{ct.label}</h2>
                <div className="h-2 w-full rounded-full bg-elevated overflow-hidden">
                  <div className="h-full bg-coral" style={{ width: `${pct}%` }} />
                </div>
                <div className="flex items-center justify-between text-xs text-ink-secondary folio-mono">
                  <span>{current} / {target}</span>
                  <div className="flex gap-1.5">
                    <button
                      type="button"
                      onClick={() => setChallengeGoal(ct.key, target + 5)}
                      className="folio-badge hover:border-coral cursor-pointer"
                    >
                      +5 HEDEF
                    </button>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      ) : tab === "streak" ? (
        (() => {
          const currentStreak = Number(stats.streak || 0);
          const maxStreak = Number(stats.max_streak || 0);
          const totalWords = Number(stats.written_words || 0);
          const dailyGoal = Number(stats.daily_goal || 200);
          const hasStreak = currentStreak > 0;
          const now = new Date();
          const todayKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
          const lastWriteDate = String(
            (profile?.stats as Record<string, unknown> | undefined)?.last_write_date || ""
          );
          const isActiveToday = lastWriteDate === todayKey;
          const wordsByDay = new Map(writingDays.map((d) => [d.date, d.words]));

          const weeks = 16;
          const startDate = new Date(now.getFullYear(), now.getMonth(), now.getDate());
          startDate.setDate(startDate.getDate() - (weeks * 7 - 1));
          const dayLabels = ["Pt", "", "Ça", "", "Cu", "", "Pz"];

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
                    className={`folio-badge ${
                      hasStreak ? "folio-badge-coral !bg-coral !text-white !border-coral" : ""
                    }`}
                  >
                    {hasStreak ? "SERİ" : "MOLA"}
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
                  art arda günler
                </div>
                {maxStreak > currentStreak && (
                  <div
                    className={`folio-mono text-xs ${
                      hasStreak ? "text-contrast-ink/60" : "text-ink-muted"
                    }`}
                  >
                    En uzun: {maxStreak} gün
                  </div>
                )}
              </div>

              {/* Stats Grid */}
              <div className="grid grid-cols-3 gap-3">
                {[
                  { emoji: "📝", value: totalWords, label: "Kelimeler" },
                  { emoji: "🎯", value: dailyGoal, label: "Günlük Hedef" },
                  { emoji: "🏆", value: maxStreak, label: "Rekor Serisi" },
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
                <h2 className="folio-display text-base font-bold">Yazma Takvimi</h2>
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
                                title={`${key}: ${words} kelime`}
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
                  <span className="folio-mono text-[10px] text-ink-muted">Az</span>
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
                  <span className="folio-mono text-[10px] text-ink-muted">Çok</span>
                </div>
              </div>

              {/* Rescue Card */}
              {!isActiveToday && (
                <div className="folio-bento !border-coral/35 !bg-coral/10 p-5 flex flex-wrap items-center gap-4">
                  <span className="text-[28px]">⚡</span>
                  <div className="flex-1 min-w-[200px]">
                    <div className="folio-display text-[15px] font-bold text-coral">
                      Streak donuyor!
                    </div>
                    <div className="mt-0.5 text-xs text-ink-secondary">
                      Bugün yazmadın. 10 jeton karşılığında serinizi kurtarın!
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={rescueStreak}
                    className="folio-btn folio-btn-coral !py-2 !text-xs"
                  >
                    <ShieldCheck className="h-4 w-4" />
                    <span>Kurtar (10 Coin)</span>
                  </button>
                </div>
              )}
            </div>
          );
        })()
      ) : (
        <div className="space-y-5">
          <div className="folio-bento !bg-contrast-block !border-contrast-block !rounded-b-none border-b-[3px] !border-b-coral p-6 text-center space-y-2">
            <span className="folio-badge !bg-coral !text-white !border-coral">MARATON YAZMA</span>
            <p className="text-sm text-contrast-ink/75">NaNoWriMo Stili · Sprint & Yarış</p>
          </div>
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          <div className="lg:col-span-7 space-y-4">
            <h2 className="folio-display text-lg font-bold">Aktif Etkinlikler</h2>
            {events.length === 0 ? (
              <div className="folio-bento p-10 text-center space-y-2">
                <Award className="h-9 w-9 text-coral mx-auto" />
                <p className="folio-display text-base font-bold">Şu anda aktif etkinlik yok</p>
                <p className="text-xs text-coral">Büyük maraton Kasım&apos;da başlıyor!</p>
              </div>
            ) : (
              events.map((ev) => {
                const joined = !!(user && ev.participants.includes(user.uid));
                return (
                  <div key={ev.id} className="folio-bento p-6 space-y-3">
                    <div className="flex items-center justify-between">
                      <span className="folio-badge folio-badge-coral">AKTİF MARATON</span>
                      <span className="folio-mono text-xs text-ink-muted">
                        {ev.participants.length} katılımcı
                      </span>
                    </div>
                    <h2 className="folio-display text-xl font-bold">{ev.title}</h2>
                    <p className="text-sm text-ink-secondary">{ev.description}</p>
                    {ev.target > 0 && (
                      <div className="folio-mono text-xs text-petrol">
                        Hedef: {ev.target} kelime
                      </div>
                    )}
                    {user ? (
                      <button
                        type="button"
                        disabled={joined}
                        onClick={() => joinMarathon(ev.id)}
                        className={`folio-btn ${joined ? "folio-btn-outline" : "folio-btn-coral"}`}
                      >
                        {joined ? "Maratona Katıldın" : "Maratona Katıl"}
                      </button>
                    ) : (
                      <Link href="/login?next=%2Fchallenges" className="folio-btn folio-btn-coral">
                        Katılmak için Giriş Yap
                      </Link>
                    )}
                  </div>
                );
              })
            )}
          </div>

          <div className="lg:col-span-5 folio-bento p-6 space-y-4 h-fit">
            <h2 className="folio-display text-lg font-bold">🏆 Skor Tablosu</h2>
            <div className="space-y-1.5">
              {leaders.map((l, i) => {
                const isMe = user?.uid === l.uid;
                return (
                  <Link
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
                      {isMe && <span className="folio-mono ml-1.5 text-[9px] text-coral">SEN</span>}
                    </span>
                    <span className="folio-mono text-[13px] font-bold text-coral">
                      {l.words}
                      <span className="ml-1 text-[10px] font-normal text-ink-muted">kelime</span>
                    </span>
                  </Link>
                );
              })}
            </div>
          </div>
          </div>
        </div>
      )}
    </div>
  );
}
