"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, deleteDoc, doc, getDoc, getDocs } from "firebase/firestore";
import { ArrowRight, BookMarked, BookOpen, Trash2 } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { SafeImg } from "@/components/SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";

interface LibraryEntry {
  storyId: string;
  title: string;
  authorName: string;
  coverUrl: string;
  lastChapterId?: string;
  lastChapterTitle?: string;
}

export default function LibraryPage() {
  const { user, loading } = useAuth();
  const [items, setItems] = useState<LibraryEntry[]>([]);
  const [loadedUid, setLoadedUid] = useState<string | null>(null);

  useEffect(() => {
    if (loading || !user) return;

    let cancelled = false;
    getDocs(collection(db, "users", user.uid, "library"))
      .then(async (snap) => {
        if (cancelled) return;
        const rows = await Promise.all(
          snap.docs.map(async (libDoc) => {
            const d = libDoc.data();
            const storyId = String(d.storyId || libDoc.id);
            try {
              const sSnap = await getDoc(doc(db, "stories", storyId));
              if (!sSnap.exists()) return null;
              const sd = sSnap.data();
              return {
                storyId,
                title: String(sd.title || "İsimsiz Hikaye"),
                authorName: String(sd.authorName || sd.author || "Codex Yazarı"),
                coverUrl: sanitizeCoverUrl(sd.coverUrl || sd.img),
                lastChapterId: d.lastChapterId ? String(d.lastChapterId) : undefined,
                lastChapterTitle: d.lastChapterTitle
                  ? String(d.lastChapterTitle)
                  : undefined,
              } as LibraryEntry;
            } catch {
              return null;
            }
          })
        );
        if (!cancelled) {
          setItems(rows.filter((x): x is LibraryEntry => x !== null));
          setLoadedUid(user.uid);
        }
      })
      .catch(() => {
        if (!cancelled) setLoadedUid(user.uid);
      });

    return () => {
      cancelled = true;
    };
  }, [user, loading]);

  const fetching = !!user && loadedUid !== user.uid;
  const visibleItems = user ? items : [];

  const handleRemove = async (storyId: string) => {
    if (!user) return;
    setItems((prev) => prev.filter((item) => item.storyId !== storyId));
    await deleteDoc(doc(db, "users", user.uid, "library", storyId)).catch(() => {});
  };

  if (loading) {
    return (
      <div className="mx-auto max-w-[1200px] px-4 py-12 text-center text-sm text-ink-muted">
        Kütüphane kontrol ediliyor...
      </div>
    );
  }

  if (!user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-[var(--signal-coral)]/12 text-coral">
            <BookMarked className="h-6 w-6" />
          </div>
          <h1 className="folio-display text-2xl font-bold">Kütüphanen Seni Bekliyor</h1>
          <p className="text-sm text-ink-secondary">
            Okuma listeni ve kaldığın bölümleri mobil uygulamanla eşzamanlı görmek için giriş yap.
          </p>
          <div className="flex justify-center gap-3 pt-2">
            <Link href="/login?next=%2Flibrary" className="folio-btn folio-btn-coral">
              Giriş Yap
            </Link>
            <Link href="/explore" className="folio-btn folio-btn-outline">
              Hikayeleri Keşfet
            </Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1300px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">OKUR ALANI</span>
          <h1 className="folio-display text-3xl font-bold">Kütüphanem</h1>
          <p className="text-sm text-ink-secondary">
            Kaydettiğin kitaplar ve kaldığın son bölümler doğrudan mobille senkronizedir.
          </p>
        </div>
        <Link href="/explore" className="folio-btn folio-btn-outline">
          <span>Yeni Kitap Keşfet</span>
          <ArrowRight className="h-4 w-4 text-coral" />
        </Link>
      </div>

      {fetching ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-40 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : visibleItems.length > 0 ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
          {visibleItems.map((item) => (
            <div key={item.storyId} className="folio-bento p-4 flex gap-4">
              <Link
                href={`/story/${item.storyId}`}
                className="folio-cover-wrap h-36 w-24 shrink-0 flex items-center justify-center"
              >
                <SafeImg
                  src={item.coverUrl}
                  alt={item.title}
                  className="h-full w-full object-cover"
                  fallback={<BookOpen className="h-7 w-7 text-coral" />}
                />
              </Link>

              <div className="flex-1 min-w-0 flex flex-col justify-between">
                <div className="space-y-1">
                  <Link
                    href={`/story/${item.storyId}`}
                    className="folio-display text-base font-bold text-ink-primary hover:text-coral line-clamp-2"
                  >
                    {item.title}
                  </Link>
                  <p className="text-xs text-ink-secondary truncate">
                    {item.authorName}
                  </p>
                  {item.lastChapterTitle && (
                    <p className="folio-mono text-[11px] text-coral truncate pt-1">
                      Kaldığın: {item.lastChapterTitle}
                    </p>
                  )}
                </div>

                <div className="flex items-center justify-between gap-2 pt-3">
                  <Link
                    href={
                      item.lastChapterId
                        ? `/read/${item.storyId}/${item.lastChapterId}`
                        : `/story/${item.storyId}`
                    }
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                  >
                    {item.lastChapterId ? "Devam Et" : "Aç"}
                  </Link>
                  <button
                    type="button"
                    onClick={() => handleRemove(item.storyId)}
                    title="Kütüphaneden Kaldır"
                    className="rounded-[10px] border border-border-subtle p-2 text-ink-muted hover:text-[var(--status-danger)] hover:border-[var(--status-danger)] transition-colors cursor-pointer"
                  >
                    <Trash2 className="h-4 w-4" />
                  </button>
                </div>
              </div>
            </div>
          ))}
        </div>
      ) : (
        <div className="folio-bento p-12 text-center space-y-3">
          <p className="folio-display text-lg font-bold">Kütüphanen henüz boş</p>
          <p className="text-sm text-ink-secondary">
            Hoşuna giden hikayeleri eklediğinde burada görünecek.
          </p>
          <Link href="/explore" className="folio-btn folio-btn-coral">
            Keşfetmeye Başla
          </Link>
        </div>
      )}
    </div>
  );
}
