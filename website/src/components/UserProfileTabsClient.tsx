"use client";

import React, { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  where,
} from "firebase/firestore";
import {
  Award,
  BookMarked,
  BookOpen,
  Compass,
  Feather,
  Flame,
  Heart,
  ImagePlus,
  Layers,
  Lock,
  MessageSquare,
  Plus,
  Share2,
  Sparkles,
  Trash2,
  Trophy,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { SafeImg } from "./SafeImg";
import { StoryCard } from "./StoryCard";
import {
  formatCompactNumber,
  formatRelativeTr,
  sanitizeCoverUrl,
} from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { Discussion, Story } from "@/lib/types";

type ProfileTabKey =
  | "stories"
  | "boards"
  | "discussions"
  | "collections"
  | "achievements";

interface BoardPost {
  id: string;
  content: string;
  imageUrl?: string;
  createdAt: string;
}

interface CollectionItem {
  id: string;
  title: string;
  isPublic: boolean;
  count: number;
}

interface ReaderLevelDef {
  level: number;
  nameTr: string;
  requiredXp: number;
  color: string;
}

const READER_LEVELS: ReaderLevelDef[] = [
  { level: 1, nameTr: "Çaylak", requiredXp: 0, color: "#9E9E9E" },
  { level: 2, nameTr: "Okuyucu", requiredXp: 100, color: "#8D6E63" },
  { level: 3, nameTr: "Kitap Kurdu", requiredXp: 500, color: "#66BB6A" },
  { level: 4, nameTr: "Bilgin", requiredXp: 1500, color: "#42A5F5" },
  { level: 5, nameTr: "Gümüş", requiredXp: 3000, color: "#B0BEC5" },
  { level: 6, nameTr: "Altın", requiredXp: 6000, color: "#FFD54F" },
  { level: 7, nameTr: "Platin", requiredXp: 12000, color: "#80DEEA" },
  { level: 8, nameTr: "Elmas", requiredXp: 25000, color: "#B388FF" },
  { level: 9, nameTr: "Efsane", requiredXp: 50000, color: "#FF8A65" },
  { level: 10, nameTr: "Mitik", requiredXp: 100000, color: "#E040FB" },
];

interface BadgeComputed {
  id: string;
  name: string;
  description: string;
  level: number;
  current: number;
  target: number;
  progress: number;
  isMax: boolean;
}

function buildBadge(
  id: string,
  name: string,
  description: string,
  currentValue: number,
  thresholds: number[]
): BadgeComputed {
  let level = 0;
  let nextTarget = thresholds[0];
  for (let i = 0; i < thresholds.length; i++) {
    if (currentValue >= thresholds[i]) {
      level = i + 1;
      nextTarget = i + 1 < thresholds.length ? thresholds[i + 1] : thresholds[thresholds.length - 1];
    } else {
      nextTarget = thresholds[i];
      break;
    }
  }
  let progress = 0;
  if (level === thresholds.length || currentValue >= thresholds[thresholds.length - 1]) {
    progress = 1;
  } else {
    const prev = level > 0 ? thresholds[level - 1] : 0;
    const range = Math.max(1, nextTarget - prev);
    progress = Math.min(1, Math.max(0, (currentValue - prev) / range));
  }
  return {
    id,
    name,
    description,
    level,
    current: currentValue,
    target: nextTarget,
    progress,
    isMax: level === thresholds.length,
  };
}

const TIER_META: Record<number, { label: string; border: string; text: string }> = {
  0: { label: "KİLİTLİ", border: "border-border-subtle", text: "text-ink-muted" },
  1: { label: "BRONZ", border: "border-[#CD7F32]/60", text: "text-[#CD7F32]" },
  2: { label: "GÜMÜŞ", border: "border-[#9EA7B3]/70", text: "text-[#9EA7B3]" },
  3: { label: "ALTIN", border: "border-[#E6B800]/70", text: "text-[#E6B800]" },
  4: { label: "ELMAS", border: "border-[#00B8D4]/70", text: "text-[#00B8D4]" },
};

interface Props {
  targetUid: string;
  stories: Story[];
  discussions: Discussion[];
  initialStats?: Record<string, unknown>;
  isFounder?: boolean;
  followersCount?: number;
  totalLikes?: number;
}

export function UserProfileExtraTabs({
  targetUid,
  stories,
  discussions,
  initialStats = {},
  isFounder = false,
  followersCount = 0,
  totalLikes = 0,
}: Props) {
  const { user, profile: authProfile } = useAuth();
  const isOwn = Boolean(user && user.uid === targetUid);

  const [activeTab, setActiveTab] = useState<ProfileTabKey>("stories");
  const [boards, setBoards] = useState<BoardPost[]>([]);
  const [collections, setCollections] = useState<CollectionItem[]>([]);
  const [liveStats, setLiveStats] = useState<Record<string, unknown>>(initialStats);
  const [liveFounder, setLiveFounder] = useState<boolean>(isFounder);

  // Boards state
  const [boardDraft, setBoardDraft] = useState("");
  const [boardImageFile, setBoardImageFile] = useState<File | null>(null);
  const [boardImagePreview, setBoardImagePreview] = useState("");
  const [postingBoard, setPostingBoard] = useState(false);

  // Collections create modal state
  const [newListOpen, setNewListOpen] = useState(false);
  const [newListTitle, setNewListTitle] = useState("");
  const [newListPublic, setNewListPublic] = useState(true);
  const [savingList, setSavingList] = useState(false);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    Promise.all([
      getDocs(
        query(
          collection(db, "users", targetUid, "boards"),
          orderBy("createdAt", "desc"),
          limit(30)
        )
      ).catch(() => null),
      getDocs(
        isOwn
          ? query(collection(db, "users", targetUid, "collections"), limit(30))
          : query(
              collection(db, "users", targetUid, "collections"),
              where("isPublic", "==", true),
              limit(30)
            )
      ).catch(() => null),
      getDoc(doc(db, "users", targetUid)).catch(() => null),
    ]).then(([bSnap, cSnap, uSnap]) => {
      if (cancelled) return;
      if (bSnap) {
        setBoards(
          bSnap.docs.map((d) => ({
            id: d.id,
            content: String(d.data().content || d.data().message || ""),
            imageUrl: sanitizeCoverUrl(d.data().imageUrl || d.data().photoUrl),
            createdAt: d.data().createdAt?.toDate?.()
              ? d.data().createdAt.toDate().toISOString()
              : "",
          }))
        );
      }
      if (cSnap) {
        setCollections(
          cSnap.docs.map((d) => ({
            id: d.id,
            title: String(d.data().title || d.data().name || "Okuma Listesi"),
            isPublic: d.data().isPublic !== false,
            count: Array.isArray(d.data().storyIds) ? d.data().storyIds.length : 0,
          }))
        );
      }
      if (uSnap && uSnap.exists()) {
        const uData = uSnap.data() as Record<string, unknown>;
        if (uData.stats && typeof uData.stats === "object") {
          setLiveStats(uData.stats as Record<string, unknown>);
        }
        if (uData.isFounder === true) {
          setLiveFounder(true);
        }
      }
    });

    return () => {
      cancelled = true;
    };
  }, [user, targetUid, isOwn]);

  const effectiveStats = useMemo(() => {
    const authStats =
      isOwn && authProfile?.stats && typeof authProfile.stats === "object"
        ? (authProfile.stats as Record<string, unknown>)
        : {};
    return { ...initialStats, ...liveStats, ...authStats };
  }, [initialStats, liveStats, isOwn, authProfile]);

  const numStat = (key: string): number => Number(effectiveStats[key] || 0) || 0;

  const xp = numStat("xp");
  const currentLevel = useMemo(() => {
    let cur = READER_LEVELS[0];
    for (const lvl of READER_LEVELS) {
      if (xp >= lvl.requiredXp) cur = lvl;
      else break;
    }
    return cur;
  }, [xp]);
  const nextLevel = useMemo(() => {
    const idx = READER_LEVELS.findIndex((l) => l.level === currentLevel.level);
    return idx >= 0 && idx < READER_LEVELS.length - 1 ? READER_LEVELS[idx + 1] : null;
  }, [currentLevel]);

  const xpProgress = useMemo(() => {
    if (!nextLevel) return 1;
    const span = Math.max(1, nextLevel.requiredXp - currentLevel.requiredXp);
    return Math.min(1, Math.max(0, (xp - currentLevel.requiredXp) / span));
  }, [xp, currentLevel, nextLevel]);

  const genreAffinityList = useMemo(() => {
    const raw = effectiveStats.genre_affinity;
    if (!raw || typeof raw !== "object") return [];
    const entries = Object.entries(raw as Record<string, unknown>)
      .map(([genre, val]) => ({ genre, count: Number(val || 0) || 0 }))
      .filter((item) => item.count > 0)
      .sort((a, b) => b.count - a.count)
      .slice(0, 6);
    const total = entries.reduce((sum, x) => sum + x.count, 0) || 1;
    return entries.map((e) => ({
      ...e,
      pct: Math.round((e.count / total) * 100),
    }));
  }, [effectiveStats]);

  const computedBadges: BadgeComputed[] = useMemo(() => {
    const wordsRead = numStat("words");
    const chaptersRead = numStat("chapters");
    const worksPublished = Math.max(numStat("works"), stories.length);
    const writtenWords = numStat("written_words");
    const currentStreak = numStat("streak");
    const libraryCount = Math.max(numStat("library_count"), collections.length);
    const genreCount = numStat("genre_count") || genreAffinityList.length;
    const totalReadMins = numStat("total_read_minutes");
    const daysActive = numStat("days_active");
    const maxStreak = Math.max(numStat("max_streak"), currentStreak);
    const totalSales = numStat("total_sales");
    const giftsSent = numStat("gifts_sent");
    const sharesCount = numStat("shares_count");
    const founderFlag = liveFounder || (isOwn && authProfile?.isFounder === true);

    return [
      buildBadge("word_hunter", "Kelime Avcısı", "Okunan toplam kelime sayısına göre kazanılır", wordsRead, [5000, 25000, 50000, 100000]),
      buildBadge("chapter_beast", "Bölüm Canavarı", "Okunan toplam bölüm sayısına göre kazanılır", chaptersRead, [5, 20, 50, 100]),
      buildBadge("genre_traveler", "Tür Gezgini", "Farklı hikaye türlerini keşfederek kazanılır", genreCount, [3, 5, 10, 15]),
      buildBadge("marathon_runner", "Maraton Koşucusu", "Toplam okuma sürene göre (dakika) kazanılır", totalReadMins, [60, 300, 600, 1000]),
      buildBadge("speed_reader", "Hızlı Okur", "Yoğun okuma kelime hedefine ulaşınca açılır", wordsRead, [10000, 50000, 100000, 500000]),
      buildBadge("library_worm", "Kütüphane Kurdu", "Kütüphanene eklediğin kitap sayısına göre", libraryCount, [10, 50, 100, 200]),
      buildBadge("loyal_reader", "Sadık Okur", "Codex'te aktif geçirdiğin gün sayısına göre", daysActive, [30, 90, 180, 365]),
      buildBadge("consistency_king", "İstikrar Kralı", "Ulaştığın en uzun okuma/yazma serisi", maxStreak, [7, 14, 30, 60]),
      buildBadge("best_seller", "Çok Satan", "Ücretli bölüm veya abonelik satışların", totalSales, [1, 10, 50, 100]),
      buildBadge("lord_of_words", "Kelimelerin Efendisi", "Yazdığın toplam kelime sayısına göre", writtenWords, [10000, 50000, 100000, 200000]),
      buildBadge("first_step", "İlk Adım", "Yayınladığın eser sayısına göre kazanılır", worksPublished, [1, 2, 3, 4]),
      buildBadge("sharer", "Paylaşımcı", "Arkadaşlarınla hikaye paylaştıkça yükselir", sharesCount, [5, 10, 25, 50]),
      buildBadge("patron", "Hami", "Yazarlara gönderdiğin hediye/bahşiş sayısı", giftsSent, [1, 5, 10, 50]),
      {
        id: "founder",
        name: "Kurucu Üye",
        description: "Codex topluluğunun erken dönem öncü üyesi",
        level: founderFlag ? 4 : 0,
        current: founderFlag ? 1 : 0,
        target: 1,
        progress: founderFlag ? 1 : 0,
        isMax: founderFlag,
      },
    ];
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [effectiveStats, stories.length, collections.length, genreAffinityList.length, liveFounder, isOwn, authProfile?.isFounder]);

  const submitBoard = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !isOwn || postingBoard) return;
    if (!boardDraft.trim() && !boardImageFile) return;

    setPostingBoard(true);
    try {
      let imageUrl = "";
      if (boardImageFile) {
        const path = `board_images/${user.uid}_${Date.now()}.jpg`;
        imageUrl = await uploadCompressedWebImage({
          file: boardImageFile,
          storagePath: path,
          preset: "post",
        });
      }
      const ref = await addDoc(collection(db, "users", targetUid, "boards"), {
        content: boardDraft.trim(),
        ...(imageUrl ? { imageUrl } : {}),
        createdAt: serverTimestamp(),
      });
      setBoards((prev) => [
        {
          id: ref.id,
          content: boardDraft.trim(),
          ...(imageUrl ? { imageUrl } : {}),
          createdAt: new Date().toISOString(),
        },
        ...prev,
      ]);
      setBoardDraft("");
      setBoardImageFile(null);
      setBoardImagePreview("");
    } finally {
      setPostingBoard(false);
    }
  };

  const handleDeleteBoard = async (boardId: string) => {
    if (!user || !isOwn) return;
    await deleteDoc(doc(db, "users", targetUid, "boards", boardId)).catch(() => {});
    setBoards((prev) => prev.filter((b) => b.id !== boardId));
  };

  const handleCreateCollection = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !isOwn || !newListTitle.trim() || savingList) return;
    setSavingList(true);
    try {
      const ref = await addDoc(collection(db, "users", targetUid, "collections"), {
        title: newListTitle.trim(),
        isPublic: newListPublic,
        storyIds: [],
        createdAt: serverTimestamp(),
      });
      setCollections((prev) => [
        {
          id: ref.id,
          title: newListTitle.trim(),
          isPublic: newListPublic,
          count: 0,
        },
        ...prev,
      ]);
      setNewListTitle("");
      setNewListOpen(false);
    } finally {
      setSavingList(false);
    }
  };

  const handleDeleteCollection = async (colId: string) => {
    if (!user || !isOwn) return;
    await deleteDoc(doc(db, "users", targetUid, "collections", colId)).catch(() => {});
    setCollections((prev) => prev.filter((c) => c.id !== colId));
  };

  const tabs: Array<{ key: ProfileTabKey; label: string; count?: number }> = [
    { key: "stories", label: "Hikayeler", count: stories.length },
    { key: "boards", label: "Panolar", count: boards.length },
    { key: "discussions", label: "Tartışmalar", count: discussions.length },
    { key: "collections", label: "Okuma Listeleri", count: collections.length },
    { key: "achievements", label: "Başarımlar" },
  ];

  return (
    <div className="space-y-6">
      {/* 5-Tab Switcher matching Mobile Profile Screen */}
      <div className="folio-bento p-2 flex flex-wrap items-center gap-1.5">
        {tabs.map((tab) => {
          const active = activeTab === tab.key;
          return (
            <button
              key={tab.key}
              type="button"
              onClick={() => setActiveTab(tab.key)}
              className={`inline-flex items-center gap-1.5 rounded-[12px] px-4 py-2 text-xs sm:text-sm font-bold transition-colors cursor-pointer ${
                active
                  ? "bg-[var(--signal-coral)] text-white shadow-sm"
                  : "text-ink-secondary hover:bg-elevated hover:text-ink-primary"
              }`}
            >
              <span>{tab.label}</span>
              {typeof tab.count === "number" && (
                <span
                  className={`folio-mono text-[11px] rounded-full px-1.5 py-0.5 ${
                    active ? "bg-white/20 text-white" : "bg-elevated text-ink-muted"
                  }`}
                >
                  {tab.count}
                </span>
              )}
            </button>
          );
        })}

        <div className="ml-auto flex items-center gap-2">
          <Link
            href={isOwn ? "/wrapped" : "/messages"}
            className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
          >
            <Sparkles className="h-3.5 w-3.5 text-coral" />
            <span>{isOwn ? "Codex Özeti" : "Mesaj Gönder"}</span>
          </Link>
        </div>
      </div>

      {/* TAB 1: STORIES */}
      {activeTab === "stories" && (
        <section className="space-y-4">
          {stories.length > 0 ? (
            <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
              {stories.map((story) => (
                <StoryCard key={story.id} story={story} />
              ))}
            </div>
          ) : (
            <div className="folio-bento p-10 text-center space-y-3">
              <BookOpen className="h-8 w-8 mx-auto text-ink-muted" />
              <p className="text-sm text-ink-muted">
                Bu kullanıcının henüz yayınlanmış hikayesi yok.
              </p>
              {isOwn && (
                <Link href="/studio" className="folio-btn folio-btn-coral inline-flex">
                  İlk Hikayeni Yaz
                </Link>
              )}
            </div>
          )}
        </section>
      )}

      {/* TAB 2: BOARDS */}
      {activeTab === "boards" && (
        <section className="folio-bento p-6 space-y-5">
          <div className="flex items-center gap-2">
            <MessageSquare className="h-4 w-4 text-coral" />
            <h2 className="folio-display text-lg font-bold">
              Yazar Panosu ({boards.length})
            </h2>
          </div>

          {!user ? (
            <div className="folio-bento-elevated p-6 text-center space-y-3">
              <p className="text-sm text-ink-secondary">
                Pano duyurularını görmek için giriş yapmalısın.
              </p>
              <Link href="/login" className="folio-btn folio-btn-coral">
                Giriş Yap
              </Link>
            </div>
          ) : (
            <>
              {isOwn && (
                <form onSubmit={submitBoard} className="space-y-3">
                  <div className="flex flex-wrap gap-2">
                    <input
                      type="text"
                      value={boardDraft}
                      onChange={(e) => setBoardDraft(e.target.value)}
                      placeholder="Okurlarına pano duyurusu veya fotoğraf bırak..."
                      className="h-11 flex-1 min-w-[220px] rounded-[12px] border border-border-subtle bg-canvas px-3.5 text-sm"
                    />
                    <label className="folio-btn folio-btn-outline !px-3.5 cursor-pointer">
                      <ImagePlus className="h-4 w-4 text-coral" />
                      <span>Görsel</span>
                      <input
                        type="file"
                        accept="image/*"
                        className="sr-only"
                        onChange={(e) => {
                          const f = e.target.files?.[0];
                          if (!f) return;
                          setBoardImageFile(f);
                          setBoardImagePreview(URL.createObjectURL(f));
                        }}
                      />
                    </label>
                    <button
                      type="submit"
                      disabled={postingBoard}
                      className="folio-btn folio-btn-coral !px-5"
                    >
                      {postingBoard ? "Paylaşılıyor..." : "Paylaş"}
                    </button>
                  </div>
                  {boardImagePreview && (
                    <div className="relative inline-block">
                      <SafeImg
                        src={boardImagePreview}
                        alt="Seçilen görsel"
                        className="h-28 rounded-[12px] border border-border-subtle object-cover"
                      />
                      <button
                        type="button"
                        onClick={() => {
                          setBoardImageFile(null);
                          setBoardImagePreview("");
                        }}
                        className="absolute -top-2 -right-2 h-6 w-6 rounded-full bg-[var(--status-danger)] text-white flex items-center justify-center cursor-pointer"
                      >
                        <X className="h-3.5 w-3.5" />
                      </button>
                    </div>
                  )}
                </form>
              )}

              {boards.length === 0 ? (
                <p className="text-sm text-ink-muted py-4">
                  Henüz pano mesajı paylaşılmamış.
                </p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {boards.map((b) => (
                    <div key={b.id} className="py-4 space-y-2">
                      <div className="flex items-start justify-between gap-3">
                        <p className="text-sm text-ink-primary whitespace-pre-wrap flex-1">
                          {b.content}
                        </p>
                        {isOwn && (
                          <button
                            type="button"
                            onClick={() => handleDeleteBoard(b.id)}
                            className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                            title="Pano mesajını sil"
                          >
                            <Trash2 className="h-4 w-4" />
                          </button>
                        )}
                      </div>
                      {b.imageUrl && (
                        <div className="max-w-md overflow-hidden rounded-[14px] border border-border-subtle">
                          <SafeImg
                            src={b.imageUrl}
                            alt="Pano görseli"
                            className="max-h-72 w-full object-cover"
                          />
                        </div>
                      )}
                      <span className="block folio-mono text-[11px] text-ink-muted">
                        {formatRelativeTr(b.createdAt)}
                      </span>
                    </div>
                  ))}
                </div>
              )}
            </>
          )}
        </section>
      )}

      {/* TAB 3: DISCUSSIONS */}
      {activeTab === "discussions" && (
        <section className="space-y-4">
          {discussions.length > 0 ? (
            <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
              {discussions.map((post) => (
                <Link
                  key={post.id}
                  href={`/discussion/${post.id}`}
                  className="folio-bento folio-bento-interactive p-5 space-y-2.5"
                >
                  <div className="flex items-center justify-between text-xs">
                    <span className="folio-badge">{post.category || "Genel"}</span>
                    <span className="folio-mono text-ink-muted">
                      {formatRelativeTr(post.timestamp)}
                    </span>
                  </div>
                  {post.title && (
                    <h3 className="folio-display text-base font-bold">{post.title}</h3>
                  )}
                  <p className="text-sm text-ink-secondary line-clamp-3">
                    {post.content}
                  </p>
                  <div className="flex items-center gap-4 pt-1 folio-mono text-xs text-ink-muted">
                    <span className="inline-flex items-center gap-1">
                      <Heart className="h-3.5 w-3.5 text-coral" />
                      {post.likes.length}
                    </span>
                    <span className="inline-flex items-center gap-1">
                      <MessageSquare className="h-3.5 w-3.5" />
                      {post.commentCount}
                    </span>
                  </div>
                </Link>
              ))}
            </div>
          ) : (
            <div className="folio-bento p-10 text-center text-sm text-ink-muted">
              Bu kullanıcının henüz paylaştığı bir tartışma yok.
            </div>
          )}
        </section>
      )}

      {/* TAB 4: COLLECTIONS / READING LISTS */}
      {activeTab === "collections" && (
        <section className="folio-bento p-6 space-y-5">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div className="flex items-center gap-2">
              <BookMarked className="h-4 w-4 text-petrol" />
              <h2 className="folio-display text-lg font-bold">
                Koleksiyonlar & Okuma Listeleri ({collections.length})
              </h2>
            </div>
            {isOwn && (
              <button
                type="button"
                onClick={() => setNewListOpen(true)}
                className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
              >
                <Plus className="h-3.5 w-3.5" />
                <span>Yeni Okuma Listesi</span>
              </button>
            )}
          </div>

          {!user ? (
            <div className="folio-bento-elevated p-6 text-center space-y-3">
              <p className="text-sm text-ink-secondary">
                Okuma listelerini görüntülemek için giriş yapmalısın.
              </p>
              <Link href="/login" className="folio-btn folio-btn-coral">
                Giriş Yap
              </Link>
            </div>
          ) : collections.length === 0 ? (
            <p className="text-sm text-ink-muted py-4">
              {isOwn
                ? "Henüz okuma listesi oluşturmamışsın."
                : "Herkese açık okuma listesi yok."}
            </p>
          ) : (
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
              {collections.map((c) => (
                <div
                  key={c.id}
                  className="folio-bento-elevated p-4 flex items-center justify-between gap-3 hover:border-coral transition-colors"
                >
                  <Link href={`/playlist/${c.id}`} className="min-w-0 flex-1">
                    <div className="flex items-center gap-2 font-bold text-sm">
                      <Layers className="h-4 w-4 text-coral shrink-0" />
                      <span className="truncate">{c.title}</span>
                      {!c.isPublic && <Lock className="h-3.5 w-3.5 text-ink-muted shrink-0" />}
                    </div>
                    <div className="folio-mono text-[11px] text-ink-muted mt-1">
                      {c.count} hikaye · {c.isPublic ? "Herkese Açık" : "Özel"}
                    </div>
                  </Link>
                  {isOwn && (
                    <button
                      type="button"
                      onClick={() => handleDeleteCollection(c.id)}
                      className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                      title="Listeyi sil"
                    >
                      <Trash2 className="h-4 w-4" />
                    </button>
                  )}
                </div>
              ))}
            </div>
          )}
        </section>
      )}

      {/* TAB 5: ACHIEVEMENTS (Mobile AchievementsTab Full Parity) */}
      {activeTab === "achievements" && (
        <section className="space-y-6">
          {/* Reader Level & XP Card */}
          <div className="folio-bento p-6 flex flex-col sm:flex-row sm:items-center gap-5">
            <div
              className="h-16 w-16 rounded-[18px] flex items-center justify-center border shrink-0"
              style={{
                borderColor: currentLevel.color,
                backgroundColor: `${currentLevel.color}1F`,
              }}
            >
              <Trophy className="h-8 w-8" style={{ color: currentLevel.color }} />
            </div>
            <div className="flex-1 space-y-2">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div>
                  <span className="folio-mono text-[11px] text-ink-muted">
                    SEVİYE {currentLevel.level}
                  </span>
                  <h3 className="folio-display text-xl font-bold">{currentLevel.nameTr}</h3>
                </div>
                <div className="folio-mono text-xs font-bold text-coral">
                  {formatCompactNumber(xp)} XP
                  {nextLevel ? ` / ${formatCompactNumber(nextLevel.requiredXp)} XP` : " (MAKS)"}
                </div>
              </div>
              <div className="h-2.5 w-full rounded-full bg-elevated overflow-hidden">
                <div
                  className="h-full rounded-full transition-all"
                  style={{
                    width: `${Math.round(xpProgress * 100)}%`,
                    backgroundColor: currentLevel.color,
                  }}
                />
              </div>
              <p className="text-xs text-ink-muted">
                {nextLevel
                  ? `Sonraki seviye: ${nextLevel.nameTr} (${formatCompactNumber(Math.max(0, nextLevel.requiredXp - xp))} XP kaldı)`
                  : "En yüksek okur rütbesine ulaşıldı!"}
              </p>
            </div>
          </div>

          {/* Stats Overview Grid */}
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
            {[
              { label: "OKUNAN BÖLÜM", val: formatCompactNumber(numStat("chapters")), icon: Layers },
              { label: "OKUNAN KELİME", val: formatCompactNumber(numStat("words")), icon: BookOpen },
              { label: "OKUNAN DAKİKA", val: `${formatCompactNumber(numStat("total_read_minutes"))} dk`, icon: Compass },
              { label: "YAZILAN KELİME", val: formatCompactNumber(numStat("written_words")), icon: Feather },
              { label: "GÜNCEL SERİ", val: `${numStat("streak")} gün`, icon: Flame },
              { label: "AKTİF GÜN", val: `${numStat("days_active")} gün`, icon: Sparkles },
              { label: "PAYLAŞIM", val: formatCompactNumber(numStat("shares_count")), icon: Share2 },
              { label: "TAKİPÇİ / BEĞENİ", val: `${formatCompactNumber(followersCount)} / ${formatCompactNumber(totalLikes)}`, icon: Award },
            ].map((stat) => {
              const Icon = stat.icon;
              return (
                <div key={stat.label} className="folio-bento-elevated p-4 space-y-1">
                  <div className="folio-mono text-[10px] text-ink-muted flex items-center gap-1">
                    <Icon className="h-3 w-3 text-coral" />
                    <span>{stat.label}</span>
                  </div>
                  <div className="folio-display text-lg font-bold">{stat.val}</div>
                </div>
              );
            })}
          </div>

          {/* Story DNA (Genre Affinity) */}
          {genreAffinityList.length > 0 && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex items-center gap-2">
                <Compass className="h-4 w-4 text-petrol" />
                <h3 className="folio-display text-base font-bold uppercase tracking-wider">
                  Hikaye DNA&apos;sı (Tür Eğilimi)
                </h3>
              </div>
              <div className="space-y-3">
                {genreAffinityList.map((g) => (
                  <div key={g.genre} className="space-y-1">
                    <div className="flex items-center justify-between text-xs font-semibold">
                      <span>{g.genre}</span>
                      <span className="folio-mono text-ink-muted">%{g.pct}</span>
                    </div>
                    <div className="h-2 rounded-full bg-elevated overflow-hidden">
                      <div
                        className="h-full rounded-full bg-[var(--petrol-teal)]"
                        style={{ width: `${g.pct}%` }}
                      />
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Badge Collection (14 Mobile Badges) */}
          <div className="folio-bento p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold uppercase tracking-wider">
                Rozet Koleksiyonu
              </h3>
              <span className="folio-mono text-xs text-ink-muted">
                {computedBadges.filter((b) => b.level > 0).length} / {computedBadges.length} Açıldı
              </span>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
              {computedBadges.map((badge) => {
                const tier = TIER_META[badge.level] || TIER_META[0];
                return (
                  <div
                    key={badge.id}
                    className={`rounded-[16px] border bg-canvas p-4 space-y-2.5 ${tier.border}`}
                  >
                    <div className="flex items-start justify-between gap-2">
                      <div>
                        <div className="font-bold text-sm">{badge.name}</div>
                        <p className="text-[11px] text-ink-secondary mt-0.5 leading-snug">
                          {badge.description}
                        </p>
                      </div>
                      <span className={`folio-mono text-[10px] font-bold shrink-0 ${tier.text}`}>
                        {tier.label}
                      </span>
                    </div>
                    <div className="h-1.5 rounded-full bg-elevated overflow-hidden">
                      <div
                        className="h-full rounded-full bg-[var(--signal-coral)]"
                        style={{ width: `${Math.round(badge.progress * 100)}%` }}
                      />
                    </div>
                    <div className="folio-mono text-[10px] text-ink-muted flex justify-between">
                      <span>{formatCompactNumber(badge.current)}</span>
                      <span>
                        {badge.isMax ? "Maksimum Seviye" : `Hedef: ${formatCompactNumber(badge.target)}`}
                      </span>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        </section>
      )}

      {/* Create Reading List Modal */}
      {newListOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleCreateCollection} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">Yeni Okuma Listesi</h3>
              <button type="button" onClick={() => setNewListOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div>
              <label className="text-xs font-semibold text-ink-secondary">Liste Adı</label>
              <input
                type="text"
                required
                value={newListTitle}
                onChange={(e) => setNewListTitle(e.target.value)}
                placeholder="Örn: Favori Fantastik Serilerim"
                className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>
            <label className="flex items-center gap-2 text-sm cursor-pointer">
              <input
                type="checkbox"
                checked={newListPublic}
                onChange={(e) => setNewListPublic(e.target.checked)}
                className="rounded border-border-subtle accent-[var(--signal-coral)]"
              />
              <span>Profilimde herkese açık görünsün</span>
            </label>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setNewListOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                Vazgeç
              </button>
              <button
                type="submit"
                disabled={savingList}
                className="folio-btn folio-btn-coral"
              >
                {savingList ? "Oluşturuluyor..." : "Oluştur"}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
