"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  collection,
  deleteDoc,
  doc,
  increment,
  onSnapshot,
  query,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  ArrowRight,
  BookOpen,
  Edit3,
  Eye,
  Feather,
  Flame,
  GitBranch,
  Headphones,
  Heart,
  Plus,
  Quote,
  Search,
  Timer,
  Trash2,
  TrendingUp,
  Users,
  X,
  Zap,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { SafeImg } from "@/components/SafeImg";
import { useI18n } from "@/components/LocaleProvider";
import { CreateStoryModal } from "@/components/studio/CreateStoryModal";
import { QuoteStudioPanel } from "@/components/studio/QuoteStudioPanel";
import { formatCompactNumber, sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";

interface AuthorStoryItem {
  id: string;
  title: string;
  summary: string;
  coverUrl: string;
  categories: string[];
  isPublished: boolean;
  isCompleted: boolean;
  isOriginal: boolean;
  isAudio: boolean;
  storyFormat: string;
  views: number;
  likes: number;
  chapters: number;
  updatedAt: number;
}

type StudioTab = "all" | "ongoing" | "completed" | "drafts" | "interactive" | "quotes";
type SortKey = "updatedAt" | "views" | "likes" | "title";

const SORT_OPTIONS: Array<{ key: SortKey; label: string }> = [
  { key: "updatedAt", label: "Son Güncelleme" },
  { key: "views", label: "En Çok Okunan" },
  { key: "likes", label: "En Çok Beğenilen" },
  { key: "title", label: "Başlık (A-Z)" },
];

function tsToMillis(v: unknown): number {
  if (v && typeof v === "object" && typeof (v as { toMillis?: () => number }).toMillis === "function") {
    return (v as { toMillis: () => number }).toMillis();
  }
  if (typeof v === "number") return v;
  if (typeof v === "string") {
    const parsed = Date.parse(v);
    return Number.isNaN(parsed) ? 0 : parsed;
  }
  return 0;
}

export default function WriterStudioPortalPage() {
  const router = useRouter();
  const { user, profile, loading } = useAuth();
  const { t } = useI18n();

  const [tab, setTab] = useState<StudioTab>("all");
  const [stories, setStories] = useState<AuthorStoryItem[]>([]);
  const [storiesLoaded, setStoriesLoaded] = useState(false);
  const [searchQuery, setSearchQuery] = useState("");
  const [sortBy, setSortBy] = useState<SortKey>("updatedAt");

  const [createOpen, setCreateOpen] = useState(false);
  const [createFormat, setCreateFormat] = useState<"text" | "audio" | "interactive">("text");

  const [toast, setToast] = useState<{ msg: string; ok: boolean } | null>(null);
  const toastTimer = useRef<ReturnType<typeof setTimeout> | null>(null);

  const showToast = (msg: string, ok: boolean) => {
    if (toastTimer.current) clearTimeout(toastTimer.current);
    setToast({ msg, ok });
    toastTimer.current = setTimeout(() => setToast(null), 3200);
  };
  useEffect(() => {
    return () => {
      if (toastTimer.current) clearTimeout(toastTimer.current);
    };
  }, []);

  useEffect(() => {
    if (!user) return;
    return onSnapshot(
      query(collection(db, "stories"), where("authorId", "==", user.uid)),
      (snap) => {
        setStories(
          snap.docs.map((d) => {
            const data = d.data();
            return {
              id: d.id,
              title: String(data.title || "İsimsiz Eser"),
              summary: String(data.summary || data.blurb || ""),
              coverUrl: sanitizeCoverUrl(data.coverUrl || data.img),
              categories: Array.isArray(data.categories) ? data.categories.map(String) : [],
              isPublished: data.isPublished === true,
              isCompleted: data.isCompleted === true,
              isOriginal: data.isOriginal === true,
              isAudio:
                data.hasAudio === true ||
                data.isAudioStory === true ||
                data.storyFormat === "audio" ||
                data.podcast?.isEnabled === true,
              storyFormat: String(data.storyFormat || "text"),
              views: Number(data.stats?.views || 0),
              likes: Number(data.stats?.likes || 0),
              chapters: Number(data.stats?.chapters || 0),
              updatedAt:
                tsToMillis(data.updatedAt) ||
                tsToMillis(data.publishedDate) ||
                tsToMillis(data.createdAt),
            };
          })
        );
        setStoriesLoaded(true);
      }
    );
  }, [user]);

  const openCreate = (format: "text" | "audio" | "interactive" = "text") => {
    setCreateFormat(format);
    setCreateOpen(true);
  };

  const handleCreated = (storyId: string) => {
    setCreateOpen(false);
    showToast("Taslak oluşturuldu. Stüdyoda açılıyor...", true);
    router.push(`/studio/${storyId}`);
  };

  const handleDeleteStory = async (story: AuthorStoryItem) => {
    if (!user) return;
    if (!confirm(`"${story.title}" kalıcı olarak silinsin mi? Bu işlem geri alınamaz.`)) return;
    try {
      await deleteDoc(doc(db, "stories", story.id));
      if (story.isPublished) {
        await updateDoc(doc(db, "users", user.uid), {
          "stats.works": increment(-1),
        }).catch(() => {});
      }
      showToast("Hikaye silindi.", true);
    } catch {
      showToast("Hikaye silinirken bir hata oluştu.", false);
    }
  };

  const counts = useMemo(() => {
    return {
      all: stories.length,
      ongoing: stories.filter((s) => s.isPublished && !s.isCompleted).length,
      completed: stories.filter((s) => s.isPublished && s.isCompleted).length,
      drafts: stories.filter((s) => !s.isPublished).length,
      interactive: stories.filter((s) => s.storyFormat === "interactive").length,
    };
  }, [stories]);

  const totalReads = useMemo(
    () => stories.reduce((acc, s) => acc + s.views, 0),
    [stories]
  );

  const lastDraft = useMemo(() => {
    const drafts = stories.filter((s) => !s.isPublished);
    drafts.sort((a, b) => b.updatedAt - a.updatedAt);
    return drafts[0] || null;
  }, [stories]);

  const filtered = useMemo(() => {
    let list = stories;
    if (tab === "ongoing") list = list.filter((s) => s.isPublished && !s.isCompleted);
    else if (tab === "completed") list = list.filter((s) => s.isPublished && s.isCompleted);
    else if (tab === "drafts") list = list.filter((s) => !s.isPublished);
    else if (tab === "interactive") list = list.filter((s) => s.storyFormat === "interactive");

    const q = searchQuery.toLowerCase().trim();
    if (q) list = list.filter((s) => s.title.toLowerCase().includes(q));

    const sorted = [...list];
    sorted.sort((a, b) => {
      if (sortBy === "views") return b.views - a.views;
      if (sortBy === "likes") return b.likes - a.likes;
      if (sortBy === "title") return a.title.localeCompare(b.title, "tr");
      return b.updatedAt - a.updatedAt;
    });
    return sorted;
  }, [stories, tab, searchQuery, sortBy]);

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <Feather className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("writerPortal", "Yazarlık Stüdyosu")}
          </h1>
          <p className="text-sm text-ink-secondary">
            Hikaye yazmak, bölümlerini yönetmek, evren kurmak ve okur analizlerini görmek için
            giriş yap.
          </p>
          <Link href="/login?next=%2Fstudio" className="folio-btn folio-btn-coral">
            {t("login", "Giriş Yap")}
          </Link>
        </div>
      </div>
    );
  }

  const authorName = profile?.name || user?.displayName || "Codex Yazarı";
  const streakCount = Number(profile?.stats?.streak || 0);
  const followersCount = Number(profile?.followerCount || profile?.stats?.followers || 0);

  const studioTools = [
    {
      title: "Seri Yazma",
      subtitle: "GÜNLÜK SERİ",
      icon: <Flame className="h-4.5 w-4.5" />,
      href: "/challenges?tab=streak",
      accent: "coral" as const,
    },
    {
      title: "Maraton",
      subtitle: "SPRİNT & YARIŞ",
      icon: <Timer className="h-4.5 w-4.5" />,
      href: "/challenges?tab=marathon",
      accent: "petrol" as const,
    },
    {
      title: "Alıntı Kartı",
      subtitle: "ALINTI STÜDYOSU",
      icon: <Quote className="h-4.5 w-4.5" />,
      action: () => setTab("quotes"),
      accent: "contrast" as const,
    },
    {
      title: "İnteraktif",
      subtitle: "DALLANAN KURGU",
      icon: <GitBranch className="h-4.5 w-4.5" />,
      action: () => openCreate("interactive"),
      accent: "petrol" as const,
    },
  ];

  const tabs: Array<{ key: StudioTab; label: string; count?: number }> = [
    { key: "all", label: "Tümü", count: counts.all },
    { key: "ongoing", label: "Devam Edenler", count: counts.ongoing },
    { key: "completed", label: "Tamamlananlar", count: counts.completed },
    { key: "drafts", label: "Taslaklar", count: counts.drafts },
    { key: "interactive", label: "İnteraktif", count: counts.interactive },
    { key: "quotes", label: "Alıntı Stüdyosu" },
  ];

  return (
    <div className="mx-auto max-w-[1360px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Hero Header */}
      <div className="folio-bento p-5 sm:p-6 flex flex-wrap items-center gap-4">
        <div className="rounded-[18px] border-[1.5px] border-coral p-[2.5px]">
          <div className="h-12 w-12 overflow-hidden rounded-[15px] bg-elevated flex items-center justify-center">
            <SafeImg
              src={profile?.profilePic}
              alt={authorName}
              className="h-full w-full object-cover"
              fallback={<Feather className="h-5 w-5 text-coral" />}
            />
          </div>
        </div>
        <div className="flex-1 min-w-[200px]">
          <div className="flex flex-wrap items-center gap-2">
            <h1 className="folio-display text-xl sm:text-2xl font-bold truncate">
              {authorName}
            </h1>
            <span className="folio-badge folio-badge-coral !text-[9.5px]">YAZAR</span>
          </div>
          <p className="mt-0.5 text-[13px] text-ink-secondary">
            Yazarlık yolculuğunda bugün neler yapabilirsin?
          </p>
        </div>
        <button
          type="button"
          onClick={() => openCreate("text")}
          className="folio-btn folio-btn-coral"
        >
          <Plus className="h-4 w-4" />
          <span>{t("writeNewStory", "Yeni Eser")}</span>
        </button>
      </div>

      {/* Writer Stats */}
      <div className="folio-bento px-2 py-4 grid grid-cols-2 sm:grid-cols-4">
        <button
          type="button"
          onClick={() => setTab("all")}
          className="flex flex-col items-center gap-1.5 py-1 cursor-pointer group"
        >
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-coral/12 text-coral">
            <BookOpen className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold group-hover:text-coral">
            {counts.all}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">Hikayeler</span>
        </button>
        <div className="flex flex-col items-center gap-1.5 py-1 border-l border-border-subtle">
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-petrol/12 text-petrol">
            <TrendingUp className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold">
            {formatCompactNumber(totalReads)}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">Okunma</span>
        </div>
        <Link
          href="/challenges?tab=streak"
          className="flex flex-col items-center gap-1.5 py-1 border-l border-border-subtle group"
        >
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-[var(--status-warning)]/12 text-[var(--status-warning)]">
            <Flame className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold group-hover:text-coral">
            {streakCount}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">Seri Yazma</span>
        </Link>
        <Link
          href={user ? `/user/${user.uid}` : "/login"}
          className="flex flex-col items-center gap-1.5 py-1 border-l border-border-subtle group"
        >
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-elevated text-ink-primary">
            <Users className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold group-hover:text-coral">
            {formatCompactNumber(followersCount)}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">Takipçi</span>
        </Link>
      </div>

      {/* Writer Studio Quick Rail */}
      <div className="folio-scroll flex gap-2.5 overflow-x-auto pb-1">
        {studioTools.map((tool) => {
          const inner = (
            <>
              <span
                className={`flex h-9 w-9 shrink-0 items-center justify-center rounded-[11px] ${
                  tool.accent === "contrast"
                    ? "bg-contrast-block text-contrast-ink"
                    : tool.accent === "coral"
                      ? "bg-coral/12 text-coral border border-coral/25"
                      : "bg-petrol/12 text-petrol border border-petrol/25"
                }`}
              >
                {tool.icon}
              </span>
              <span className="min-w-0 text-left">
                <span className="block folio-display text-[13px] font-bold truncate">
                  {tool.title}
                </span>
                <span className="block folio-mono text-[9px] text-ink-muted truncate">
                  {tool.subtitle}
                </span>
              </span>
            </>
          );
          const cls =
            "folio-bento folio-bento-interactive flex w-[168px] shrink-0 items-center gap-2.5 px-3 py-2.5 cursor-pointer";
          return tool.href ? (
            <Link key={tool.title} href={tool.href} className={cls}>
              {inner}
            </Link>
          ) : (
            <button key={tool.title} type="button" onClick={tool.action} className={cls}>
              {inner}
            </button>
          );
        })}
      </div>

      {/* Quick Resume Last Draft */}
      {lastDraft && (tab === "all" || tab === "drafts") && !searchQuery && (
        <Link
          href={`/studio/${lastDraft.id}`}
          className="folio-bento folio-bento-interactive flex items-center gap-3.5 !bg-contrast-block !border-contrast-block p-3.5"
        >
          <div className="h-[62px] w-[46px] shrink-0 overflow-hidden rounded-[12px] bg-coral/20 flex items-center justify-center">
            <SafeImg
              src={lastDraft.coverUrl}
              alt={lastDraft.title}
              className="h-full w-full object-cover"
              fallback={<Edit3 className="h-5 w-5 text-coral" />}
            />
          </div>
          <div className="flex-1 min-w-0">
            <span className="folio-badge folio-badge-coral !text-[9.5px]">
              <Zap className="h-3 w-3" /> YAZMAYA DEVAM ET
            </span>
            <div className="mt-1.5 folio-display text-[15px] font-bold text-contrast-ink truncate">
              {lastDraft.title}
            </div>
          </div>
          <span className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs shrink-0">
            <Edit3 className="h-3.5 w-3.5" />
            <span>Yaz</span>
          </span>
        </Link>
      )}

      {/* Search + Filter Tabs + Sort */}
      {tab !== "quotes" && (
        <div className="space-y-3">
          <div className="folio-bento flex items-center gap-2.5 px-3.5">
            <Search className="h-4.5 w-4.5 shrink-0 text-coral" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Hikayelerinde ara..."
              className="h-11 flex-1 bg-transparent text-sm outline-none placeholder:text-ink-muted"
            />
            {searchQuery && (
              <button
                type="button"
                onClick={() => setSearchQuery("")}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
                aria-label="Aramayı temizle"
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <div className="folio-scroll flex flex-1 gap-2 overflow-x-auto pb-1">
              {tabs.map((item) => {
                const selected = tab === item.key;
                return (
                  <button
                    key={item.key}
                    type="button"
                    onClick={() => setTab(item.key)}
                    className={`flex shrink-0 items-center gap-1.5 rounded-[12px] border px-3 py-1.5 text-[12.5px] font-semibold transition-colors cursor-pointer ${
                      selected
                        ? "border-contrast-block bg-contrast-block text-contrast-ink"
                        : "border-border-subtle bg-card text-ink-secondary hover:border-coral"
                    }`}
                  >
                    <span>{item.label}</span>
                    {typeof item.count === "number" && (
                      <span
                        className={`folio-mono rounded-[6px] px-1.5 py-0.5 text-[10px] ${
                          selected ? "bg-coral text-white" : "bg-elevated text-ink-secondary"
                        }`}
                      >
                        {item.count}
                      </span>
                    )}
                  </button>
                );
              })}
            </div>
            <select
              value={sortBy}
              onChange={(e) => setSortBy(e.target.value as SortKey)}
              className="h-9 shrink-0 rounded-[12px] border border-border-subtle bg-card px-2.5 text-xs font-semibold text-ink-secondary outline-none focus:border-coral cursor-pointer"
              aria-label="Sıralama"
            >
              {SORT_OPTIONS.map((o) => (
                <option key={o.key} value={o.key}>
                  {o.label}
                </option>
              ))}
            </select>
          </div>
        </div>
      )}

      {tab === "quotes" ? (
        <>
          <div className="flex flex-wrap gap-2">
            {tabs.map((item) => (
              <button
                key={item.key}
                type="button"
                onClick={() => setTab(item.key)}
                className={`folio-btn !py-2 !px-4 !text-xs ${
                  tab === item.key ? "folio-btn-coral" : "folio-btn-outline"
                }`}
              >
                {item.label}
              </button>
            ))}
          </div>
          <QuoteStudioPanel
            stories={stories.map((s) => ({ id: s.id, title: s.title }))}
            authorName={authorName}
            onToast={showToast}
          />
        </>
      ) : !storiesLoaded ? (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {[0, 1, 2].map((i) => (
            <div key={i} className="folio-bento p-4 flex gap-4 animate-pulse">
              <div className="h-40 w-28 shrink-0 rounded-[12px] bg-elevated" />
              <div className="flex-1 space-y-3 py-2">
                <div className="h-4 w-16 rounded bg-elevated" />
                <div className="h-5 w-3/4 rounded bg-elevated" />
                <div className="h-3 w-1/2 rounded bg-elevated" />
              </div>
            </div>
          ))}
        </div>
      ) : stories.length === 0 ? (
        <div className="folio-bento p-12 text-center space-y-4">
          <span className="mx-auto flex h-16 w-16 items-center justify-center rounded-[16px] border border-coral/30 bg-coral/12">
            <BookOpen className="h-8 w-8 text-coral" />
          </span>
          <div className="space-y-1.5">
            <span className="folio-badge">YAZAR STÜDYOSU</span>
            <h2 className="folio-display text-xl font-bold">İlk Hikayeni Başlat</h2>
            <p className="mx-auto max-w-sm text-sm text-ink-secondary">
              Dünyanı yarat, karakterlerine hayat ver ve binlerce okura ulaş.
            </p>
          </div>
          <button
            type="button"
            onClick={() => openCreate("text")}
            className="folio-btn folio-btn-coral"
          >
            <Feather className="h-4 w-4" />
            <span>Yeni Bir Eser Yarat</span>
          </button>
        </div>
      ) : filtered.length === 0 ? (
        <div className="folio-bento p-12 text-center space-y-3">
          <Search className="h-10 w-10 text-ink-muted mx-auto" />
          <p className="text-sm font-semibold text-ink-secondary">
            {searchQuery ? "Sonuç bulunamadı." : "Bu sekmede henüz hikaye yok."}
          </p>
          {!searchQuery && (
            <button
              type="button"
              onClick={() => openCreate(tab === "interactive" ? "interactive" : "text")}
              className="folio-btn folio-btn-coral"
            >
              Yeni Hikaye Oluştur
            </button>
          )}
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {filtered.map((s) => (
            <div key={s.id} className="folio-bento folio-bento-interactive p-4 flex gap-4">
              <Link
                href={`/studio/${s.id}`}
                className="folio-cover-wrap h-40 w-28 shrink-0 flex items-center justify-center"
              >
                <SafeImg
                  src={s.coverUrl}
                  alt={s.title}
                  className="h-full w-full object-cover"
                  fallback={<BookOpen className="h-7 w-7 text-coral" />}
                />
              </Link>

              <div className="flex-1 min-w-0 flex flex-col justify-between">
                <div className="space-y-1.5">
                  <div className="flex flex-wrap gap-1">
                    <span
                      className={`folio-badge !text-[10px] ${
                        s.isPublished ? "folio-badge-petrol" : ""
                      }`}
                    >
                      {s.isPublished ? (s.isCompleted ? "TAMAMLANDI" : "YAYINDA") : "TASLAK"}
                    </span>
                    {s.storyFormat === "interactive" && (
                      <span className="folio-badge folio-badge-coral !text-[10px]">
                        <GitBranch className="h-3 w-3" /> İNTERAKTİF
                      </span>
                    )}
                    {s.isAudio && (
                      <span className="folio-badge folio-badge-petrol !text-[10px]">
                        <Headphones className="h-3 w-3" /> SESLİ
                      </span>
                    )}
                  </div>
                  <Link
                    href={`/studio/${s.id}`}
                    className="folio-display text-base font-bold text-ink-primary hover:text-coral line-clamp-2 block"
                  >
                    {s.title}
                  </Link>
                  <div className="folio-mono text-[11px] text-ink-muted flex flex-wrap items-center gap-x-3 gap-y-1">
                    <span>{s.chapters} bölüm</span>
                    <span className="inline-flex items-center gap-1">
                      <Eye className="h-3 w-3" /> {formatCompactNumber(s.views)}
                    </span>
                    <span className="inline-flex items-center gap-1">
                      <Heart className="h-3 w-3" /> {formatCompactNumber(s.likes)}
                    </span>
                  </div>
                </div>

                <div className="flex items-center gap-2 pt-3">
                  <Link
                    href={`/studio/${s.id}`}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs flex-1"
                  >
                    <Edit3 className="h-3.5 w-3.5" />
                    <span>Yönet & Yaz</span>
                    <ArrowRight className="h-3 w-3" />
                  </Link>
                  <button
                    type="button"
                    onClick={() => handleDeleteStory(s)}
                    title="Sil"
                    className="rounded-[10px] border border-border-subtle p-2 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                  >
                    <Trash2 className="h-4 w-4" />
                  </button>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      {createOpen && (
        <CreateStoryModal
          initialFormat={createFormat}
          onClose={() => setCreateOpen(false)}
          onCreated={handleCreated}
        />
      )}

      {/* Toast */}
      {toast && (
        <div
          className="fixed bottom-6 left-1/2 z-[70] -translate-x-1/2 rounded-[14px] px-5 py-3 text-sm font-semibold text-white shadow-lg"
          style={{
            backgroundColor: toast.ok ? "var(--status-success)" : "var(--status-danger)",
          }}
          role="status"
        >
          {toast.msg}
        </div>
      )}
    </div>
  );
}