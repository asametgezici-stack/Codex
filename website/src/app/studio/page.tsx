"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  collection,
  limit,
  onSnapshot,
  query,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  ArrowRight,
  BookOpen,
  CalendarClock,
  Check,
  Edit3,
  Eye,
  Feather,
  Flame,
  GitBranch,
  Headphones,
  Heart,
  Layers,
  Plus,
  Search,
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
import { formatCompactNumber, sanitizeCoverUrl } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";
import {
  getAuthorNameDisplay,
  getStoryTitleDisplay,
  resolveIntlLocale,
} from "@/lib/i18n/helpers";

interface AuthorStoryItem {
  id: string;
  title: string;
  summary: string;
  coverUrl: string;
  categories: string[];
  isPublished: boolean;
  isCompleted: boolean;
  isScheduled: boolean;
  scheduledPublishAt: number;
  isOriginal: boolean;
  isAudio: boolean;
  isCoAuthored: boolean;
  isPrimaryOwner: boolean;
  storyFormat: string;
  views: number;
  likes: number;
  chapters: number;
  updatedAt: number;
}

interface PendingCoAuthorInvite {
  id: string;
  storyId: string;
  storyTitle: string;
  storyCover: string;
  inviterName: string;
}

type FormatFilter = "all" | "text" | "interactive" | "audio";
type StatusFilter = "all" | "ongoing" | "drafts" | "scheduled" | "completed";
type SortKey = "updatedAt" | "views" | "likes" | "title";

const SORT_OPTIONS: Array<{
  key: SortKey;
  labelKey: string;
  defaultLabel: string;
}> = [
  { key: "updatedAt", labelKey: "webSortLastUpdated", defaultLabel: "Last Updated" },
  { key: "views", labelKey: "webSortMostRead", defaultLabel: "Most Read" },
  { key: "likes", labelKey: "webSortMostLiked", defaultLabel: "Most Liked" },
  { key: "title", labelKey: "webSortTitleAZ", defaultLabel: "Title (A-Z)" },
];

function tsToMillis(v: unknown): number {
  if (
    v &&
    typeof v === "object" &&
    typeof (v as { toMillis?: () => number }).toMillis === "function"
  ) {
    return (v as { toMillis: () => number }).toMillis();
  }
  if (typeof v === "number") return v;
  if (typeof v === "string") {
    const parsed = Date.parse(v);
    return Number.isNaN(parsed) ? 0 : parsed;
  }
  return 0;
}

function matchesFormat(story: AuthorStoryItem, fmt: FormatFilter): boolean {
  if (fmt === "all") return true;
  if (fmt === "interactive") return story.storyFormat === "interactive";
  if (fmt === "audio") return story.isAudio;
  return story.storyFormat !== "interactive" && !story.isAudio;
}

export default function WriterStudioPortalPage() {
  const router = useRouter();
  const { user, profile, loading } = useAuth();
  const { locale, t } = useI18n();

  const [formatFilter, setFormatFilter] = useState<FormatFilter>("all");
  const [statusFilter, setStatusFilter] = useState<StatusFilter>("all");
  const [stories, setStories] = useState<AuthorStoryItem[]>([]);
  const [storiesLoaded, setStoriesLoaded] = useState(false);
  const [pendingInvites, setPendingInvites] = useState<PendingCoAuthorInvite[]>([]);
  const [respondingInviteId, setRespondingInviteId] = useState<string | null>(null);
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
    let ownDocs: AuthorStoryItem[] = [];
    let coDocs: AuthorStoryItem[] = [];
    let gotOwn = false;
    let gotCo = false;

    const mapDoc = (
      id: string,
      data: Record<string, unknown>,
      uid: string
    ): AuthorStoryItem => {
      const coIds = Array.isArray(data.coAuthorIds)
        ? data.coAuthorIds.map(String).filter(Boolean)
        : [];
      const statsObj = (data.stats || {}) as Record<string, unknown>;
      const podcastObj = (data.podcast || {}) as Record<string, unknown>;
      const schedMs = tsToMillis(data.scheduledPublishAt);
      const isPub = data.isPublished === true;
      return {
        id,
        title: String(data.title || ""),
        summary: String(data.summary || data.blurb || ""),
        coverUrl: sanitizeCoverUrl(data.coverUrl || data.img),
        categories: Array.isArray(data.categories) ? data.categories.map(String) : [],
        isPublished: isPub,
        isCompleted: data.isCompleted === true,
        isScheduled: !isPub && (data.isScheduled === true || schedMs > 0),
        scheduledPublishAt: schedMs,
        isOriginal: data.isOriginal === true,
        isAudio:
          data.hasAudio === true ||
          data.isAudioStory === true ||
          data.storyFormat === "audio" ||
          podcastObj.isEnabled === true,
        isCoAuthored: coIds.length > 0 || data.isDuet === true,
        isPrimaryOwner: String(data.authorId || "") === uid,
        storyFormat: String(data.storyFormat || "text"),
        views: Number(statsObj.views || 0),
        likes: Number(statsObj.likes || 0),
        chapters: Number(statsObj.chapters || 0),
        updatedAt:
          tsToMillis(data.updatedAt) ||
          tsToMillis(data.publishedDate) ||
          tsToMillis(data.createdAt),
      };
    };

    const syncMerged = () => {
      const merged = new Map<string, AuthorStoryItem>();
      for (const item of ownDocs) merged.set(item.id, item);
      for (const item of coDocs) {
        if (!merged.has(item.id)) merged.set(item.id, item);
      }
      setStories(Array.from(merged.values()));
      if (gotOwn || gotCo) setStoriesLoaded(true);
    };

    const unsubOwn = onSnapshot(
      query(collection(db, "stories"), where("authorId", "==", user.uid), limit(100)),
      (snap) => {
        ownDocs = snap.docs.map((d) => mapDoc(d.id, d.data(), user.uid));
        gotOwn = true;
        syncMerged();
      }
    );

    const unsubCo = onSnapshot(
      query(
        collection(db, "stories"),
        where("coAuthorIds", "array-contains", user.uid),
        limit(50)
      ),
      (snap) => {
        coDocs = snap.docs.map((d) => mapDoc(d.id, d.data(), user.uid));
        gotCo = true;
        syncMerged();
      },
      () => {
        gotCo = true;
        syncMerged();
      }
    );

    const unsubInvites = onSnapshot(
      query(
        collection(db, "coauthor_invites"),
        where("inviteeId", "==", user.uid),
        limit(25)
      ),
      (snap) => {
        const list = snap.docs
          .map((d) => {
            const data = d.data() as Record<string, unknown>;
            if (data.status !== "pending") return null;
            return {
              id: d.id,
              storyId: String(data.storyId || ""),
              storyTitle: String(data.storyTitle || t("story", "Story")),
              storyCover: sanitizeCoverUrl(data.storyCover),
              inviterName: String(data.inviterName || t("author", "Author")),
            } as PendingCoAuthorInvite;
          })
          .filter((x): x is PendingCoAuthorInvite => x !== null);
        setPendingInvites(list);
      },
      () => {}
    );

    return () => {
      unsubOwn();
      unsubCo();
      unsubInvites();
    };
  }, [user, t]);

  const handleRespondInvite = async (
    invite: PendingCoAuthorInvite,
    accept: boolean
  ) => {
    if (respondingInviteId) return;
    setRespondingInviteId(invite.id);
    try {
      const fn = httpsCallable<
        { inviteId: string; accept: boolean },
        { success: boolean; storyId?: string }
      >(functions, "respondToCoAuthorInvite");
      await fn({ inviteId: invite.id, accept });
      showToast(
        accept
          ? t("coAuthorJoinedStory", 'Joined "{title}" as co-author!', {
              title: invite.storyTitle,
            })
          : t("coAuthorInviteDeclined", "Co-author invitation declined."),
        true
      );
      if (accept && invite.storyId) {
        router.push(`/studio/${invite.storyId}`);
      }
    } catch {
      showToast(
        t("coAuthorRespondFailed", "Could not respond to invite."),
        false
      );
    } finally {
      setRespondingInviteId(null);
    }
  };

  const openCreate = (format: "text" | "audio" | "interactive" = "text") => {
    setCreateFormat(format);
    setCreateOpen(true);
  };

  const handleCreated = (storyId: string) => {
    setCreateOpen(false);
    showToast(
      t("webDraftCreatedOpening", "Draft created. Opening in studio..."),
      true
    );
    router.push(`/studio/${storyId}`);
  };

  const handleDeleteStory = async (story: AuthorStoryItem) => {
    if (!user) return;
    if (
      !confirm(
        t(
          "webDeleteStoryConfirm",
          'Permanently delete "{title}"? This action cannot be undone.',
          { title: getStoryTitleDisplay(story.title, t) }
        )
      )
    ) {
      return;
    }
    try {
      const delFn = httpsCallable<{ storyId: string }, { success: boolean }>(
        functions,
        "deleteStoryCascade"
      );
      await delFn({ storyId: story.id });
      showToast(t("webStoryDeletedSuccess", "Story deleted."), true);
    } catch {
      showToast(
        t("webStoryDeleteFailed", "An error occurred while deleting the story."),
        false
      );
    }
  };

  const formatCounts = useMemo(
    () => ({
      all: stories.length,
      text: stories.filter((s) => matchesFormat(s, "text")).length,
      interactive: stories.filter((s) => matchesFormat(s, "interactive")).length,
      audio: stories.filter((s) => matchesFormat(s, "audio")).length,
    }),
    [stories]
  );

  const storiesInFormat = useMemo(
    () => stories.filter((s) => matchesFormat(s, formatFilter)),
    [stories, formatFilter]
  );

  const statusCounts = useMemo(
    () => ({
      all: storiesInFormat.length,
      ongoing: storiesInFormat.filter((s) => s.isPublished && !s.isCompleted).length,
      drafts: storiesInFormat.filter((s) => !s.isPublished && !s.isScheduled).length,
      scheduled: storiesInFormat.filter((s) => s.isScheduled && !s.isPublished).length,
      completed: storiesInFormat.filter((s) => s.isPublished && s.isCompleted).length,
    }),
    [storiesInFormat]
  );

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
    let list = storiesInFormat;
    if (statusFilter === "ongoing") {
      list = list.filter((s) => s.isPublished && !s.isCompleted);
    } else if (statusFilter === "completed") {
      list = list.filter((s) => s.isPublished && s.isCompleted);
    } else if (statusFilter === "drafts") {
      list = list.filter((s) => !s.isPublished && !s.isScheduled);
    } else if (statusFilter === "scheduled") {
      list = list.filter((s) => s.isScheduled && !s.isPublished);
    }

    const q = searchQuery.toLowerCase().trim();
    if (q) list = list.filter((s) => s.title.toLowerCase().includes(q));

    const sorted = [...list];
    sorted.sort((a, b) => {
      if (sortBy === "views") return b.views - a.views;
      if (sortBy === "likes") return b.likes - a.likes;
      if (sortBy === "title") {
        return a.title.localeCompare(b.title, resolveIntlLocale(locale));
      }
      return b.updatedAt - a.updatedAt;
    });
    return sorted;
  }, [storiesInFormat, statusFilter, searchQuery, sortBy, locale]);

  const formatScheduledDate = (ms: number) => {
    if (!ms) return "";
    try {
      return new Intl.DateTimeFormat(resolveIntlLocale(locale), {
        day: "2-digit",
        month: "short",
        year: "numeric",
        hour: "2-digit",
        minute: "2-digit",
      }).format(new Date(ms));
    } catch {
      return new Date(ms).toLocaleString();
    }
  };

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <Feather className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("writerPortal", "Writer Studio")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webStudioLoginPrompt",
              "Sign in to write stories, manage your chapters, build your universe, and view reader analytics."
            )}
          </p>
          <Link prefetch={false} href="/login?next=%2Fstudio" className="folio-btn folio-btn-coral">
            {t("login", "Sign In")}
          </Link>
        </div>
      </div>
    );
  }

  const authorName = getAuthorNameDisplay(profile?.name || user?.displayName, t);
  const streakCount = Number(profile?.stats?.streak || 0);
  const followersCount = Number(
    profile?.followerCount || profile?.stats?.followers || 0
  );

  const formatTabs: Array<{
    key: FormatFilter;
    label: string;
    count: number;
    icon: React.ReactNode;
  }> = [
    {
      key: "all",
      label: t("all", "All"),
      count: formatCounts.all,
      icon: <Layers className="h-3.5 w-3.5" />,
    },
    {
      key: "text",
      label: t("studioFormatTextStories", "Written Stories"),
      count: formatCounts.text,
      icon: <BookOpen className="h-3.5 w-3.5" />,
    },
    {
      key: "interactive",
      label: t("studioFormatInteractiveStories", "Interactive Stories"),
      count: formatCounts.interactive,
      icon: <GitBranch className="h-3.5 w-3.5" />,
    },
    {
      key: "audio",
      label: t("studioFormatAudioStories", "Audio Stories"),
      count: formatCounts.audio,
      icon: <Headphones className="h-3.5 w-3.5" />,
    },
  ];

  const statusTabs: Array<{ key: StatusFilter; label: string; count: number }> = [
    { key: "all", label: t("all", "All"), count: statusCounts.all },
    { key: "ongoing", label: t("webOngoingTab", "Ongoing"), count: statusCounts.ongoing },
    { key: "drafts", label: t("webDraftsTab", "Drafts"), count: statusCounts.drafts },
    {
      key: "scheduled",
      label: t("studioTabScheduled", "Scheduled"),
      count: statusCounts.scheduled,
    },
    {
      key: "completed",
      label: t("webCompletedTab", "Completed"),
      count: statusCounts.completed,
    },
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
            <span className="folio-badge folio-badge-coral !text-[9.5px]">
              {t("webWriterUpper", "WRITER")}
            </span>
          </div>
          <p className="mt-0.5 text-[13px] text-ink-secondary">
            {t(
              "webStudioHeroSubtitle",
              "What would you like to create today in your writing journey?"
            )}
          </p>
        </div>
        <button
          type="button"
          onClick={() =>
            openCreate(
              formatFilter === "audio"
                ? "audio"
                : formatFilter === "interactive"
                  ? "interactive"
                  : "text"
            )
          }
          className="folio-btn folio-btn-coral"
        >
          <Plus className="h-4 w-4" />
          <span>{t("writeNewStory", "New Story")}</span>
        </button>
      </div>

      {/* Writer Stats */}
      <div className="folio-bento px-2 py-4 grid grid-cols-2 sm:grid-cols-4">
        <button
          type="button"
          onClick={() => {
            setFormatFilter("all");
            setStatusFilter("all");
          }}
          className="flex flex-col items-center gap-1.5 py-1 cursor-pointer group"
        >
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-coral/12 text-coral">
            <BookOpen className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold group-hover:text-coral">
            {formatCounts.all}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">
            {t("stories", "Stories")}
          </span>
        </button>
        <div className="flex flex-col items-center gap-1.5 py-1 border-l border-border-subtle">
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-petrol/12 text-petrol">
            <TrendingUp className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold">
            {formatCompactNumber(totalReads)}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">
            {t("views", "Reads")}
          </span>
        </div>
        <Link
          prefetch={false}
          href="/challenges?tab=streak"
          className="flex flex-col items-center gap-1.5 py-1 border-l border-border-subtle group"
        >
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-[var(--status-warning)]/12 text-[var(--status-warning)]">
            <Flame className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold group-hover:text-coral">
            {streakCount}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">
            {t("writingStreak", "Writing Streak")}
          </span>
        </Link>
        <Link
          prefetch={false}
          href={user ? `/user/${user.uid}` : "/login"}
          className="flex flex-col items-center gap-1.5 py-1 border-l border-border-subtle group"
        >
          <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-elevated text-ink-primary">
            <Users className="h-4 w-4" />
          </span>
          <span className="folio-mono text-[17px] font-bold group-hover:text-coral">
            {formatCompactNumber(followersCount)}
          </span>
          <span className="folio-mono text-[9px] uppercase text-ink-muted">
            {t("followers", "Followers")}
          </span>
        </Link>
      </div>

      {/* Pending Co-Author Invites Banner */}
      {pendingInvites.length > 0 && (
        <section className="folio-bento border-[#2563EB]/40 bg-[#2563EB]/5 p-4 sm:p-5 space-y-3">
          <div className="flex items-center gap-2">
            <span className="folio-badge !bg-[#2563EB] !text-white !border-transparent">
              <Users className="h-3 w-3" />
              {t("coAuthorPendingInvitesCount", "CO-AUTHOR INVITES ({count})", {
                count: pendingInvites.length,
              })}
            </span>
          </div>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
            {pendingInvites.map((inv) => (
              <div
                key={inv.id}
                className="rounded-[14px] border border-border-subtle bg-card p-3.5 flex items-center gap-3"
              >
                <div className="h-14 w-10 rounded-[8px] overflow-hidden bg-elevated shrink-0 flex items-center justify-center">
                  <SafeImg
                    src={inv.storyCover}
                    alt={inv.storyTitle}
                    className="h-full w-full object-cover"
                    fallback={<BookOpen className="h-4 w-4 text-coral" />}
                  />
                </div>
                <div className="min-w-0 flex-1">
                  <div className="text-sm font-bold text-ink-primary truncate">
                    {inv.storyTitle}
                  </div>
                  <div className="text-xs text-ink-secondary truncate">
                    {t(
                      "coAuthorInvitedYouShort",
                      "{sender} invited you to co-author",
                      { sender: inv.inviterName }
                    )}
                  </div>
                </div>
                <div className="flex items-center gap-1.5 shrink-0">
                  <button
                    type="button"
                    disabled={respondingInviteId === inv.id}
                    onClick={() => handleRespondInvite(inv, true)}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    <Check className="h-3.5 w-3.5" />
                    <span>{t("coAuthorAcceptBtn", "Accept")}</span>
                  </button>
                  <button
                    type="button"
                    disabled={respondingInviteId === inv.id}
                    onClick={() => handleRespondInvite(inv, false)}
                    className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                    title={t("coAuthorDeclineBtn", "Decline")}
                  >
                    <X className="h-3.5 w-3.5" />
                  </button>
                </div>
              </div>
            ))}
          </div>
        </section>
      )}

      {/* Quick Resume Last Draft */}
      {lastDraft &&
        (statusFilter === "all" || statusFilter === "drafts") &&
        !searchQuery && (
          <Link
            prefetch={false}
            href={`/studio/${lastDraft.id}`}
            className="folio-bento folio-bento-interactive flex items-center gap-3.5 !bg-contrast-block !border-contrast-block p-3.5"
          >
            <div className="h-[62px] w-[46px] shrink-0 overflow-hidden rounded-[12px] bg-coral/20 flex items-center justify-center">
              <SafeImg
                src={lastDraft.coverUrl}
                alt={getStoryTitleDisplay(lastDraft.title, t)}
                className="h-full w-full object-cover"
                fallback={<Edit3 className="h-5 w-5 text-coral" />}
              />
            </div>
            <div className="flex-1 min-w-0">
              <span className="folio-badge folio-badge-coral !text-[9.5px]">
                <Zap className="h-3 w-3" />{" "}
                {t("webContinueWritingUpper", "CONTINUE WRITING")}
              </span>
              <div className="mt-1.5 folio-display text-[15px] font-bold text-contrast-ink truncate">
                {getStoryTitleDisplay(lastDraft.title, t)}
              </div>
            </div>
            <span className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs shrink-0">
              <Edit3 className="h-3.5 w-3.5" />
              <span>{t("write", "Write")}</span>
            </span>
          </Link>
        )}

      {/* Upgraded Aesthetic Dual-Row Filter Hub (Format + Status + Search + Sort) */}
      <div className="folio-bento p-4 sm:p-5 space-y-3.5">
        {/* Search + Sort */}
        <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5">
          <div className="flex flex-1 items-center gap-2.5 rounded-[13px] border border-border-subtle bg-canvas px-3.5">
            <Search className="h-4.5 w-4.5 shrink-0 text-coral" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={t(
                "webSearchMyStoriesPlaceholder",
                "Search in your stories..."
              )}
              className="h-10 flex-1 bg-transparent text-sm outline-none placeholder:text-ink-muted"
            />
            {searchQuery && (
              <button
                type="button"
                onClick={() => setSearchQuery("")}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
                aria-label={t("webClearSearchAria", "Clear search")}
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>
          <select
            value={sortBy}
            onChange={(e) => setSortBy(e.target.value as SortKey)}
            className="h-10 shrink-0 rounded-[13px] border border-border-subtle bg-canvas px-3 text-xs font-semibold text-ink-secondary outline-none focus:border-coral cursor-pointer"
            aria-label={t("webSortAria", "Sort")}
          >
            {SORT_OPTIONS.map((o) => (
              <option key={o.key} value={o.key}>
                {t(o.labelKey, o.defaultLabel)}
              </option>
            ))}
          </select>
        </div>

        {/* Row 1: Story Format Category Switcher (All / Written / Interactive / Audio) */}
        <div className="grid grid-cols-2 sm:grid-cols-4 gap-2">
          {formatTabs.map((item) => {
            const active = formatFilter === item.key;
            return (
              <button
                key={item.key}
                type="button"
                onClick={() => setFormatFilter(item.key)}
                className={`flex items-center justify-between gap-2 rounded-[13px] border px-3.5 py-2.5 text-xs font-bold transition-all cursor-pointer ${
                  active
                    ? "border-coral bg-[var(--signal-coral)] text-white shadow-sm"
                    : "border-border-subtle bg-canvas text-ink-primary hover:border-coral/70"
                }`}
              >
                <span className="flex items-center gap-2 min-w-0">
                  <span
                    className={
                      active ? "text-white" : "text-coral"
                    }
                  >
                    {item.icon}
                  </span>
                  <span className="truncate">{item.label}</span>
                </span>
                <span
                  className={`folio-mono rounded-[6px] px-1.5 py-0.5 text-[10px] shrink-0 ${
                    active
                      ? "bg-white/20 text-white"
                      : "bg-elevated text-ink-secondary"
                  }`}
                >
                  {item.count}
                </span>
              </button>
            );
          })}
        </div>

        {/* Row 2: Status Filter Pills (All / Ongoing / Drafts / Scheduled / Completed) */}
        <div className="folio-scroll flex items-center gap-2 overflow-x-auto pt-0.5">
          {statusTabs.map((item) => {
            const selected = statusFilter === item.key;
            return (
              <button
                key={item.key}
                type="button"
                onClick={() => setStatusFilter(item.key)}
                className={`flex shrink-0 items-center gap-1.5 rounded-[11px] border px-3 py-1.5 text-[12px] font-semibold transition-colors cursor-pointer ${
                  selected
                    ? "border-contrast-block bg-contrast-block text-contrast-ink"
                    : "border-border-subtle bg-card text-ink-secondary hover:border-coral hover:text-ink-primary"
                }`}
              >
                {item.key === "scheduled" && (
                  <CalendarClock className="h-3.5 w-3.5 text-amber-500" />
                )}
                <span>{item.label}</span>
                <span
                  className={`folio-mono rounded-[6px] px-1.5 py-0.5 text-[10px] ${
                    selected
                      ? "bg-coral text-white"
                      : "bg-elevated text-ink-secondary"
                  }`}
                >
                  {item.count}
                </span>
              </button>
            );
          })}
        </div>
      </div>

      {/* Stories Grid */}
      {!storiesLoaded ? (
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
            <span className="folio-badge">
              {t("webWriterStudioUpper", "WRITER STUDIO")}
            </span>
            <h2 className="folio-display text-xl font-bold">
              {t("webStartFirstStoryTitle", "Start Your First Story")}
            </h2>
            <p className="mx-auto max-w-sm text-sm text-ink-secondary">
              {t(
                "webStartFirstStoryDesc",
                "Create your world, bring your characters to life, and reach thousands of readers."
              )}
            </p>
          </div>
          <button
            type="button"
            onClick={() => openCreate("text")}
            className="folio-btn folio-btn-coral"
          >
            <Feather className="h-4 w-4" />
            <span>{t("webCreateNewWorkBtn", "Create a New Work")}</span>
          </button>
        </div>
      ) : filtered.length === 0 ? (
        <div className="folio-bento p-12 text-center space-y-3">
          <Search className="h-10 w-10 text-ink-muted mx-auto" />
          <p className="text-sm font-semibold text-ink-secondary">
            {searchQuery
              ? t("webNoSearchResults", "No results found.")
              : t("webNoStoriesInTab", "No stories in this tab yet.")}
          </p>
          {!searchQuery && (
            <button
              type="button"
              onClick={() =>
                openCreate(
                  formatFilter === "audio"
                    ? "audio"
                    : formatFilter === "interactive"
                      ? "interactive"
                      : "text"
                )
              }
              className="folio-btn folio-btn-coral"
            >
              {t("createNewStory", "Create New Story")}
            </button>
          )}
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {filtered.map((s) => (
            <div
              key={s.id}
              className="folio-bento folio-bento-interactive p-4 flex gap-4"
            >
              <Link
                prefetch={false}
                href={`/studio/${s.id}`}
                className="folio-cover-wrap h-40 w-28 shrink-0 flex items-center justify-center"
              >
                <SafeImg
                  src={s.coverUrl}
                  alt={getStoryTitleDisplay(s.title, t)}
                  className="h-full w-full object-cover"
                  fallback={<BookOpen className="h-7 w-7 text-coral" />}
                />
              </Link>

              <div className="flex-1 min-w-0 flex flex-col justify-between">
                <div className="space-y-1.5">
                  <div className="flex flex-wrap gap-1">
                    {s.isScheduled && !s.isPublished ? (
                      <span className="inline-flex items-center gap-1 rounded-[6px] bg-amber-500/15 border border-amber-500/40 px-2 py-0.5 folio-mono text-[10px] font-bold text-amber-600 dark:text-amber-400">
                        <CalendarClock className="h-3 w-3" />
                        {t("studioBadgeScheduledUpper", "SCHEDULED")}
                      </span>
                    ) : (
                      <span
                        className={`folio-badge !text-[10px] ${
                          s.isPublished ? "folio-badge-petrol" : ""
                        }`}
                      >
                        {s.isPublished
                          ? s.isCompleted
                            ? t("webBadgeCompletedUpper", "COMPLETED")
                            : t("webBadgePublishedUpper", "PUBLISHED")
                          : t("webBadgeDraftUpper", "DRAFT")}
                      </span>
                    )}
                    {s.storyFormat === "interactive" && (
                      <span className="folio-badge folio-badge-coral !text-[10px]">
                        <GitBranch className="h-3 w-3" />{" "}
                        {t("webInteractiveUpper", "INTERACTIVE")}
                      </span>
                    )}
                    {s.isAudio && (
                      <span className="folio-badge folio-badge-petrol !text-[10px]">
                        <Headphones className="h-3 w-3" />{" "}
                        {t("webAudioBadge", "AUDIO")}
                      </span>
                    )}
                    {s.isCoAuthored && (
                      <span className="folio-badge !bg-[#2563EB] !text-white !border-transparent !text-[10px]">
                        <Users className="h-3 w-3" />{" "}
                        {t("coAuthorBadgeUpper", "CO-AUTHORED")}
                      </span>
                    )}
                  </div>
                  <Link
                    prefetch={false}
                    href={`/studio/${s.id}`}
                    className="folio-display text-base font-bold text-ink-primary hover:text-coral line-clamp-2 block"
                  >
                    {getStoryTitleDisplay(s.title, t)}
                  </Link>
                  {s.isScheduled && !s.isPublished && s.scheduledPublishAt > 0 && (
                    <div className="inline-flex items-center gap-1 text-[11px] font-semibold text-amber-600 dark:text-amber-400">
                      <CalendarClock className="h-3 w-3 shrink-0" />
                      <span className="truncate">
                        {t("studioScheduledForLabel", "Scheduled for {date}", {
                          date: formatScheduledDate(s.scheduledPublishAt),
                        })}
                      </span>
                    </div>
                  )}
                  <div className="folio-mono text-[11px] text-ink-muted flex flex-wrap items-center gap-x-3 gap-y-1">
                    <span>
                      {s.chapters} {t("chapter", "chapters").toLowerCase()}
                    </span>
                    <span className="inline-flex items-center gap-1">
                      <Eye className="h-3 w-3" /> {formatCompactNumber(s.views)}
                    </span>
                    <span className="inline-flex items-center gap-1">
                      <Heart className="h-3 w-3" />{" "}
                      {formatCompactNumber(s.likes)}
                    </span>
                  </div>
                </div>

                <div className="flex items-center gap-2 pt-3">
                  <Link
                    prefetch={false}
                    href={`/studio/${s.id}`}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs flex-1"
                  >
                    <Edit3 className="h-3.5 w-3.5" />
                    <span>{t("webManageAndWrite", "Manage & Write")}</span>
                    <ArrowRight className="h-3 w-3" />
                  </Link>
                  {s.isPrimaryOwner && (
                    <button
                      type="button"
                      onClick={() => handleDeleteStory(s)}
                      title={t("delete", "Delete")}
                      className="rounded-[10px] border border-border-subtle p-2 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                    >
                      <Trash2 className="h-4 w-4" />
                    </button>
                  )}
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

      {toast && (
        <div
          className="fixed bottom-6 left-1/2 z-[70] -translate-x-1/2 rounded-[14px] px-5 py-3 text-sm font-semibold text-white shadow-lg"
          style={{
            backgroundColor: toast.ok
              ? "var(--status-success)"
              : "var(--status-danger)",
          }}
          role="status"
        >
          {toast.msg}
        </div>
      )}
    </div>
  );
}
