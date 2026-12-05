"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  doc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
  where,
} from "firebase/firestore";
import { BookOpen, Plus, Users, X } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { db } from "@/lib/firebase-client";

interface BookClub {
  id: string;
  name: string;
  description: string;
  storyId: string;
  storyTitle: string;
  storyCoverUrl: string;
  createdBy: string;
  members: string[];
  currentWeek: number;
}

export default function BookClubsPage() {
  const router = useRouter();
  const { user } = useAuth();
  const [tab, setTab] = useState<"all" | "mine">("all");
  const [clubs, setClubs] = useState<BookClub[]>([]);
  const [loading, setLoading] = useState(true);
  const [createOpen, setCreateOpen] = useState(false);

  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [stories, setStories] = useState<Array<{ id: string; title: string; coverUrl: string }>>([]);
  const [selectedStoryId, setSelectedStoryId] = useState("");

  const loadClubs = async () => {
    try {
      const snap = await getDocs(
        query(collection(db, "book_clubs"), orderBy("createdAt", "desc"), limit(30))
      );
      setClubs(
        snap.docs.map((d) => {
          const data = d.data();
          return {
            id: d.id,
            name: String(data.name || "Kitap Kulübü"),
            description: String(data.description || ""),
            storyId: String(data.storyId || ""),
            storyTitle: String(data.storyTitle || ""),
            storyCoverUrl: String(data.storyCoverUrl || ""),
            createdBy: String(data.createdBy || data.creatorId || ""),
            members: Array.isArray(data.members) ? data.members.map(String) : [],
            currentWeek: Number(data.currentWeek || 1),
          };
        })
      );
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    const id = setTimeout(() => {
      void loadClubs();
    }, 0);
    getDocs(
      query(
        collection(db, "stories"),
        where("isPublished", "==", true),
        orderBy("stats.views", "desc"),
        limit(25)
      )
    )
      .then((snap) =>
        setStories(
          snap.docs.map((d) => ({
            id: d.id,
            title: String(d.data().title || ""),
            coverUrl: String(d.data().coverUrl || d.data().img || ""),
          }))
        )
      )
      .catch(() => {});
    return () => clearTimeout(id);
  }, []);

  const toggleJoin = async (club: BookClub) => {
    if (!user) {
      router.push("/login?next=%2Fclubs");
      return;
    }
    const isMember = club.members.includes(user.uid);
    setClubs((prev) =>
      prev.map((c) =>
        c.id === club.id
          ? {
              ...c,
              members: isMember
                ? c.members.filter((m) => m !== user.uid)
                : [...c.members, user.uid],
            }
          : c
      )
    );
    await updateDoc(doc(db, "book_clubs", club.id), {
      members: isMember ? arrayRemove(user.uid) : arrayUnion(user.uid),
    }).catch(() => {});
  };

  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !name.trim()) return;
    const chosen = stories.find((s) => s.id === selectedStoryId);
    await addDoc(collection(db, "book_clubs"), {
      name: name.trim(),
      description: description.trim(),
      storyId: chosen?.id || "",
      storyTitle: chosen?.title || "",
      storyCoverUrl: chosen?.coverUrl || "",
      createdBy: user.uid,
      members: [user.uid],
      currentWeek: 1,
      createdAt: serverTimestamp(),
    });
    setName("");
    setDescription("");
    setCreateOpen(false);
    await loadClubs();
  };

  const visible =
    tab === "mine" && user ? clubs.filter((c) => c.members.includes(user.uid)) : clubs;

  return (
    <div className="mx-auto max-w-[1280px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-petrol">TOPLULUK</span>
          <h1 className="folio-display text-3xl font-bold">Kitap Kulüpleri</h1>
          <p className="text-sm text-ink-secondary">
            Okurlarla birlikte haftanın kitabını seç, kulüplere katıl ve birlikte oku.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => setTab("all")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "all" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            Kulüpleri Keşfet
          </button>
          <button
            type="button"
            onClick={() => setTab("mine")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "mine" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            Üye Olduklarım
          </button>
          <button
            type="button"
            onClick={() => {
              if (!user) {
                router.push("/login?next=%2Fclubs");
                return;
              }
              setCreateOpen(true);
            }}
            className="folio-btn folio-btn-contrast !py-2 !px-4 !text-xs"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>Kulüp Kur</span>
          </button>
        </div>
      </div>

      {loading ? (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-48 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : visible.length === 0 ? (
        <div className="folio-bento p-12 text-center text-sm text-ink-muted">
          Henüz kulüp bulunmuyor. İlk kitap kulübünü kurabilirsin!
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {visible.map((club) => {
            const joined = !!(user && club.members.includes(user.uid));
            return (
              <div key={club.id} className="folio-bento p-5 flex flex-col justify-between gap-4">
                <div className="space-y-3">
                  <div className="flex items-center justify-between">
                    <span className="folio-badge folio-badge-coral">
                      HAFTA {club.currentWeek}
                    </span>
                    <span className="folio-mono text-xs text-ink-muted inline-flex items-center gap-1">
                      <Users className="h-3.5 w-3.5" />
                      {club.members.length}
                    </span>
                  </div>
                  <h2 className="folio-display text-lg font-bold">{club.name}</h2>
                  {club.description && (
                    <p className="text-sm text-ink-secondary line-clamp-3">
                      {club.description}
                    </p>
                  )}
                  {club.storyId && club.storyTitle && (
                    <Link
                      href={`/story/${club.storyId}`}
                      className="flex items-center gap-2.5 rounded-[10px] border border-border-subtle bg-canvas p-2.5 text-xs font-bold hover:border-coral"
                    >
                      <BookOpen className="h-4 w-4 text-coral shrink-0" />
                      <span className="truncate">{club.storyTitle}</span>
                    </Link>
                  )}
                </div>

                <button
                  type="button"
                  onClick={() => toggleJoin(club)}
                  className={`folio-btn w-full !py-2 !text-xs ${
                    joined ? "folio-btn-outline" : "folio-btn-coral"
                  }`}
                >
                  {joined ? "Kulüpten Ayrıl" : "Kulübe Katıl"}
                </button>
              </div>
            );
          })}
        </div>
      )}

      {createOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleCreate} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">Yeni Kitap Kulübü Kur</h3>
              <button type="button" onClick={() => setCreateOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              required
              value={name}
              onChange={(e) => setName(e.target.value)}
              placeholder="Kulüp adı"
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder="Kulüp amacı ve okuma planı..."
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <select
              value={selectedStoryId}
              onChange={(e) => setSelectedStoryId(e.target.value)}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              <option value="">Haftanın Kitabını Seç (Opsiyonel)</option>
              {stories.map((s) => (
                <option key={s.id} value={s.id}>
                  {s.title}
                </option>
              ))}
            </select>
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setCreateOpen(false)} className="folio-btn folio-btn-outline">
                İptal
              </button>
              <button type="submit" className="folio-btn folio-btn-coral">
                Oluştur
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
