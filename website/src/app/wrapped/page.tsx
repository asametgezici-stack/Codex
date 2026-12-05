"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, getDocs } from "firebase/firestore";
import { BookOpen, Clock, Flame, Sparkles, Trophy } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { db } from "@/lib/firebase-client";

export default function CodexWrappedPage() {
  const { user, profile, loading } = useAuth();
  const [libraryCount, setLibraryCount] = useState(0);

  useEffect(() => {
    if (!user) return;
    getDocs(collection(db, "users", user.uid, "library"))
      .then((snap) => setLibraryCount(snap.size))
      .catch(() => {});
  }, [user]);

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <Sparkles className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">Codex Özetin (Wrapped)</h1>
          <p className="text-sm text-ink-secondary">
            Okuma dakikalarını, kelime istatistiklerini ve favori türlerini görmek için giriş yap.
          </p>
          <Link href="/login?next=%2Fwrapped" className="folio-btn folio-btn-coral">
            Giriş Yap
          </Link>
        </div>
      </div>
    );
  }

  const stats = profile?.stats || {};
  const wordsRead = stats.words || 0;
  const wordsWritten = stats.written_words || 0;
  const readMins = stats.total_read_minutes || 0;
  const maxStreak = stats.max_streak || stats.streak || 0;

  return (
    <div className="mx-auto max-w-[1040px] px-4 py-10 sm:px-6 lg:px-8 space-y-8">
      <div className="rounded-[26px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-8 sm:p-10 space-y-4">
        <span className="folio-badge !bg-coral !text-white !border-transparent">
          CODEX WRAPPED {new Date().getFullYear()}
        </span>
        <h1 className="folio-display text-3xl sm:text-5xl font-bold">
          {profile?.name || user?.displayName || "Okur"} — Edebiyat Yolculuğun
        </h1>
        <p className="text-sm sm:text-base opacity-80 max-w-2xl">
          Bu yıl Codex üzerinde okuduğun, yazdığın ve keşfettiğin her şeyin canlı özeti.
        </p>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="folio-bento p-6 space-y-2">
          <Clock className="h-5 w-5 text-coral" />
          <div className="folio-mono text-xs text-ink-muted">TOPLAM OKUMA SÜRESİ</div>
          <div className="folio-display text-3xl font-bold">{readMins} dk</div>
        </div>
        <div className="folio-bento p-6 space-y-2">
          <BookOpen className="h-5 w-5 text-petrol" />
          <div className="folio-mono text-xs text-ink-muted">OKUNAN KELİME</div>
          <div className="folio-display text-3xl font-bold">{wordsRead.toLocaleString()}</div>
        </div>
        <div className="folio-bento p-6 space-y-2">
          <Trophy className="h-5 w-5 text-coral" />
          <div className="folio-mono text-xs text-ink-muted">YAZILAN KELİME</div>
          <div className="folio-display text-3xl font-bold">{wordsWritten.toLocaleString()}</div>
        </div>
        <div className="folio-bento p-6 space-y-2">
          <Flame className="h-5 w-5 text-petrol" />
          <div className="folio-mono text-xs text-ink-muted">EN UZUN SERİ</div>
          <div className="folio-display text-3xl font-bold">{maxStreak} gün</div>
        </div>
      </div>

      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div>
          <div className="folio-mono text-xs text-ink-muted">KÜTÜPHANE ESERLERİ</div>
          <div className="folio-display text-xl font-bold mt-0.5">
            {libraryCount} kitap kütüphanende kayıtlı
          </div>
        </div>
        <div className="flex gap-3">
          <Link href="/library" className="folio-btn folio-btn-coral">
            Kütüphaneme Git
          </Link>
          <Link href="/explore" className="folio-btn folio-btn-outline">
            Yeni Eser Keşfet
          </Link>
        </div>
      </div>
    </div>
  );
}
