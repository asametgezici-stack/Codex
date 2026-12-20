"use client";

import React, { Suspense, useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteField,
  doc,
  DocumentSnapshot,
  getDoc,
  getDocs,
  increment,
  limit,
  onSnapshot,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  startAfter,
  updateDoc,
  where,
  writeBatch,
} from "firebase/firestore";
import { getDownloadURL, getStorage, ref as storageRef, uploadBytes } from "firebase/storage";
import {
  AlertCircle,
  Archive,
  ArrowDown,
  ArrowLeft,
  Bell,
  BellOff,
  BookOpen,
  Check,
  CheckCheck,
  ChevronDown,
  ChevronUp,
  Copy,
  Download,
  Edit3,
  EyeOff,
  Flag,
  Hash,
  Image as ImageIcon,
  Info,
  Lock,
  MessageCircle,
  Mic,
  Pin,
  PinOff,
  Plus,
  Quote,
  RefreshCw,
  Reply,
  RotateCcw,
  Search,
  Send,
  ShieldAlert,
  Sparkles,
  Square,
  Trash2,
  User as UserIcon,
  Users,
  X,
  ZoomIn,
  ZoomOut,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { SafeImg } from "@/components/SafeImg";
import { useI18n } from "@/components/LocaleProvider";
import { WebVoiceNotePlayer } from "@/components/WebVoiceNotePlayer";
import {
  WebBookClubInfoDrawer,
  WebBookClubRoom,
  WebBookClubSummary,
} from "@/components/WebBookClubInfoDrawer";
import { db, firebaseApp } from "@/lib/firebase-client";
import { parseTimestampMs } from "@/lib/auth-helpers";
import { resolveIntlLocale } from "@/lib/i18n/helpers";
import { uploadCompressedWebImage } from "@/lib/image-compression";

const QUICK_EMOJIS = ["❤️", "😂", "😮", "😢", "🔥", "👍"];
const PAGE_SIZE = 30;
const MINOR_UNSAFE_CONTACT_RE =
  /(?:https?:\/\/)?(?:wa\.me|chat\.whatsapp\.com|t\.me|telegram\.me|discord\.gg|discord\.com\/invite|snapchat\.com\/add)|(?:\+?\d[\d\s\-().]{8,}\d)/i;

interface ChatSummaryItem {
  chatId: string;
  otherId: string;
  otherName: string;
  otherPic: string;
  otherVerified: boolean;
  otherOnline: boolean;
  otherLastSeenMs: number | null;
  lastMessage: string;
  lastMessageType: string;
  lastSenderId: string;
  lastTimestampMs: number;
  deletedAtMs: number | null;
  unreadCount: number;
  requestStatus: "accepted" | "pending";
  initiatedBy: string;
  isPinned: boolean;
  isMuted: boolean;
  isArchived: boolean;
  otherIsTyping: boolean;
}

type ChannelItem = WebBookClubSummary;

const CLUB_DISCOVERY_TTL_MS = 90_000;
const CLUB_PAGE_SIZE = 20;
let webClubsCache: {
  items: ChannelItem[];
  lastDoc: DocumentSnapshot | null;
  hasMore: boolean;
  fetchedAt: number;
} | null = null;
let lastClubMsgSentAtMs = 0;

interface ReplyPreview {
  id: string;
  senderId: string;
  senderName: string;
  content: string;
  type: string;
  storyTitle?: string;
  quoteText?: string;
}

interface MessagePayload {
  content: string;
  type: string;
  caption?: string;
  audioUrl?: string;
  audioDurationMs?: number;
  waveform?: number[];
  storyId?: string;
  storyTitle?: string;
  storyCover?: string;
  storyAuthor?: string;
  teaserId?: string;
  quoteText?: string;
}

interface MessageItem {
  id: string;
  senderId: string;
  senderName: string;
  content: string;
  type: string;
  timestampMs: number;
  isRead: boolean;
  isDeleted: boolean;
  isEdited: boolean;
  reactionsMap: Record<string, string>;
  replyTo?: ReplyPreview | null;
  caption?: string;
  audioUrl?: string;
  audioDurationMs?: number;
  waveform?: number[];
  storyId?: string;
  storyTitle?: string;
  storyCover?: string;
  storyAuthor?: string;
  teaserId?: string;
  quoteText?: string;
  deliveredTo?: string[];
  deletedFor: string[];
  localStatus?: "sending" | "delivered" | "sent" | "failed";
  retryPayload?: MessagePayload;
}

interface CachedTeaserDoc {
  id: string;
  teaserText: string;
  authorName: string;
  storyId: string;
  storyTitle: string;
  backgroundImageUrl: string;
  gradientColors: string[];
}

const teaserMemoryCache = new Map<string, CachedTeaserDoc | null>();

function WebTeaserBubbleCard({
  teaserId,
  fallbackText,
  codyLabel,
  anonymousLabel,
}: {
  teaserId?: string;
  fallbackText: string;
  codyLabel: string;
  anonymousLabel: string;
}) {
  const [teaser, setTeaser] = useState<CachedTeaserDoc | null | undefined>(() =>
    teaserId && teaserMemoryCache.has(teaserId)
      ? teaserMemoryCache.get(teaserId)
      : undefined
  );

  useEffect(() => {
    if (!teaserId) {
      setTeaser(null);
      return;
    }
    if (teaserMemoryCache.has(teaserId)) {
      setTeaser(teaserMemoryCache.get(teaserId));
      return;
    }
    let cancelled = false;
    getDoc(doc(db, "story_teasers", teaserId))
      .then((snap) => {
        if (cancelled) return;
        if (!snap.exists()) {
          teaserMemoryCache.set(teaserId, null);
          setTeaser(null);
          return;
        }
        const d = snap.data() as Record<string, unknown>;
        const parsed: CachedTeaserDoc = {
          id: snap.id,
          teaserText: String(d.teaserText || ""),
          authorName: String(d.authorName || d.storyAuthorName || ""),
          storyId: String(d.storyId || ""),
          storyTitle: String(d.storyTitle || ""),
          backgroundImageUrl: String(d.backgroundImageUrl || ""),
          gradientColors: Array.isArray(d.gradientColors)
            ? d.gradientColors.map(String)
            : ["#0E1017", "#1F2433"],
        };
        teaserMemoryCache.set(teaserId, parsed);
        setTeaser(parsed);
      })
      .catch(() => {
        if (!cancelled) setTeaser(null);
      });
    return () => {
      cancelled = true;
    };
  }, [teaserId]);

  const colors =
    teaser && teaser.gradientColors.length >= 2
      ? teaser.gradientColors
      : teaser && teaser.gradientColors.length === 1
        ? [teaser.gradientColors[0], "#0E1017"]
        : ["#0E1017", "#23192D"];

  const href = teaser?.storyId ? `/story/${teaser.storyId}` : "/codys";
  const quoteBody = teaser?.teaserText || fallbackText;
  const authorLabel = teaser?.authorName || anonymousLabel;

  return (
    <Link
      prefetch={false}
      href={href}
      className="group/teaser relative block w-[242px] h-[288px] rounded-[14px] overflow-hidden border border-white/15 shadow-md text-left"
      style={{
        background: `linear-gradient(145deg, ${colors[0]}, ${colors[1]})`,
      }}
    >
      {teaser?.backgroundImageUrl && (
        <SafeImg
          src={teaser.backgroundImageUrl}
          alt={teaser.storyTitle || codyLabel}
          className="absolute inset-0 h-full w-full object-cover transition-transform duration-500 group-hover/teaser:scale-105"
          fallback={<span />}
        />
      )}
      <div className="absolute inset-0 bg-gradient-to-b from-black/20 via-black/45 to-black/85" />
      <div className="relative h-full p-4 flex flex-col justify-between">
        <div className="flex items-center justify-between gap-2">
          <span className="inline-flex items-center gap-1 rounded-full bg-black/55 border border-white/20 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-white uppercase tracking-wider">
            <Sparkles className="h-3 w-3 text-[var(--signal-coral)]" />
            {codyLabel}
          </span>
          {teaser === undefined && (
            <span className="h-3.5 w-3.5 rounded-full border-2 border-white/30 border-t-white animate-spin" />
          )}
        </div>
        <div className="my-auto py-3">
          <p className="folio-display italic text-[15px] leading-relaxed text-white text-center line-clamp-5 drop-shadow">
            {quoteBody}
          </p>
        </div>
        <div className="space-y-1">
          {teaser?.storyTitle && (
            <div className="text-[11px] font-bold text-white/90 truncate text-center">
              {teaser.storyTitle}
            </div>
          )}
          <div className="flex items-center justify-between gap-2 pt-1 border-t border-white/15">
            <span className="folio-mono text-[10.5px] font-semibold text-white/75 truncate">
              @{authorLabel}
            </span>
            <span className="folio-mono text-[10px] font-bold text-[var(--signal-coral)] shrink-0">
              →
            </span>
          </div>
        </div>
      </div>
    </Link>
  );
}

interface StoryPickerItem {
  id: string;
  title: string;
  authorName: string;
  cover: string;
}

function isMinorProfile(data: Record<string, unknown> | undefined): boolean {
  if (!data) return false;
  if (data.isMinor === true) return true;
  const rawDob = data.birthDate ?? data.dob ?? data.dateOfBirth;
  const ms = parseTimestampMs(rawDob);
  if (!ms) return false;
  const birth = new Date(ms);
  const now = new Date();
  let age = now.getFullYear() - birth.getFullYear();
  const mDiff = now.getMonth() - birth.getMonth();
  if (mDiff < 0 || (mDiff === 0 && now.getDate() < birth.getDate())) {
    age -= 1;
  }
  return age >= 13 && age < 18;
}

function parseReactionsMap(data: Record<string, unknown>): Record<string, string> {
  const out: Record<string, string> = {};
  if (data.reactionsMap && typeof data.reactionsMap === "object" && !Array.isArray(data.reactionsMap)) {
    for (const [k, v] of Object.entries(data.reactionsMap as Record<string, unknown>)) {
      if (k && typeof v === "string" && v) out[k] = v;
    }
  }
  if (Object.keys(out).length === 0) {
    if (Array.isArray(data.reactions)) {
      for (const uid of data.reactions) {
        if (typeof uid === "string" && uid) out[uid] = "❤️";
      }
    } else if (data.reactions && typeof data.reactions === "object") {
      // Legacy channel format: { emoji: [uids] }
      for (const [emoji, list] of Object.entries(data.reactions as Record<string, unknown>)) {
        if (Array.isArray(list)) {
          for (const uid of list) {
            if (typeof uid === "string" && uid) out[uid] = emoji;
          }
        }
      }
    }
  }
  return out;
}

function sameDay(aMs: number, bMs: number): boolean {
  const a = new Date(aMs);
  const b = new Date(bMs);
  return (
    a.getFullYear() === b.getFullYear() &&
    a.getMonth() === b.getMonth() &&
    a.getDate() === b.getDate()
  );
}

function MessagesPageContent() {
  const { user, profile, loading } = useAuth();
  const { locale, t } = useI18n();
  const searchParams = useSearchParams();
  const targetUserParam = searchParams.get("user")?.trim() || "";
  const intlLocale = useMemo(() => resolveIntlLocale(locale), [locale]);

  const [tab, setTab] = useState<"primary" | "requests" | "channels">("primary");
  const [inboxFilter, setInboxFilter] = useState<"all" | "unread" | "archived">("all");
  const [inboxSearch, setInboxSearch] = useState("");
  const [chats, setChats] = useState<ChatSummaryItem[]>([]);
  const [activeChatId, setActiveChatId] = useState<string | null>(null);
  const [channels, setChannels] = useState<ChannelItem[]>([]);
  const [activeChannel, setActiveChannel] = useState<ChannelItem | null>(null);
  const [joinedChannelIds, setJoinedChannelIds] = useState<Set<string>>(new Set());

  // Messages + true cursor pagination
  const [liveMessages, setLiveMessages] = useState<MessageItem[]>([]);
  const [olderMessages, setOlderMessages] = useState<MessageItem[]>([]);
  const [optimisticMsgs, setOptimisticMsgs] = useState<MessageItem[]>([]);
  const [oldestLiveDoc, setOldestLiveDoc] = useState<DocumentSnapshot | null>(null);
  const [olderCursorDoc, setOlderCursorDoc] = useState<DocumentSnapshot | null>(null);
  const [hasMoreHistory, setHasMoreHistory] = useState(false);
  const [loadingOlder, setLoadingOlder] = useState(false);

  // Composer & interactions
  const [draft, setDraft] = useState("");
  const [sending, setSending] = useState(false);
  const [uploading, setUploading] = useState(false);
  const [replyTo, setReplyTo] = useState<ReplyPreview | null>(null);
  const [editingMsgId, setEditingMsgId] = useState<string | null>(null);
  const [highlightedId, setHighlightedId] = useState<string | null>(null);
  const [inChatSearchOpen, setInChatSearchOpen] = useState(false);
  const [inChatSearch, setInChatSearch] = useState("");
  const [searchMatchIdx, setSearchMatchIdx] = useState(0);
  const [showInfoDrawer, setShowInfoDrawer] = useState(false);
  const [showScrollBottom, setShowScrollBottom] = useState(false);
  const [unseenWhileScrolledUp, setUnseenWhileScrolledUp] = useState(0);
  const [toastMsg, setToastMsg] = useState<string | null>(null);

  // Safety, confirmation modals, "Who Reacted" modal, Report modal
  const [dmRestriction, setDmRestriction] = useState<string | null>(null);
  const [isBlockedByMe, setIsBlockedByMe] = useState(false);
  const [deleteChatTarget, setDeleteChatTarget] = useState<ChatSummaryItem | null>(null);
  const [reactionsModalMsg, setReactionsModalMsg] = useState<MessageItem | null>(null);
  const [reportModalOpen, setReportModalOpen] = useState(false);
  const [reportReason, setReportReason] = useState("");

  // Modals: New DM search, Create Channel, Photo Caption, Story Picker, Quote, Lightbox
  const [userSearchResults, setUserSearchResults] = useState<
    Array<{ uid: string; name: string; profilePic: string }>
  >([]);
  const [createChOpen, setCreateChOpen] = useState(false);
  const [chName, setChName] = useState("");
  const [chDesc, setChDesc] = useState("");
  const [chCategory, setChCategory] = useState("general");
  const [chImgFile, setChImgFile] = useState<File | null>(null);

  // Book Club discovery filters, cursor pagination, rooms, role & info drawer
  const [clubOnlyJoined, setClubOnlyJoined] = useState(false);
  const [clubCategoryFilter, setClubCategoryFilter] = useState("all");
  const [clubsLastDoc, setClubsLastDoc] = useState<DocumentSnapshot | null>(null);
  const [clubsHasMore, setClubsHasMore] = useState(false);
  const [loadingMoreClubs, setLoadingMoreClubs] = useState(false);
  const [clubRooms, setClubRooms] = useState<WebBookClubRoom[]>([]);
  const [activeClubRoom, setActiveClubRoom] = useState<WebBookClubRoom | null>(null);
  const [activeClubRole, setActiveClubRole] = useState("member");
  const [attachMenuOpen, setAttachMenuOpen] = useState(false);
  const [photoPending, setPhotoPending] = useState<{ file: File; previewUrl: string } | null>(null);
  const [photoCaption, setPhotoCaption] = useState("");
  const [storyModalOpen, setStoryModalOpen] = useState(false);
  const [storyPickerTab, setStoryPickerTab] = useState<"discover" | "library">("discover");
  const [storyPickerQuery, setStoryPickerQuery] = useState("");
  const [storiesPool, setStoriesPool] = useState<StoryPickerItem[]>([]);
  const [libraryStoriesPool, setLibraryStoriesPool] = useState<StoryPickerItem[]>([]);
  const [loadingLibraryStories, setLoadingLibraryStories] = useState(false);
  const [libraryStoriesLoaded, setLibraryStoriesLoaded] = useState(false);
  const [quoteModalOpen, setQuoteModalOpen] = useState(false);
  const [quoteDraft, setQuoteDraft] = useState("");
  const [quoteSource, setQuoteSource] = useState("");
  const [lightboxUrl, setLightboxUrl] = useState<string | null>(null);
  const [lightboxZoom, setLightboxZoom] = useState(1);

  // Voice recording (Web MediaRecorder + live AudioContext AnalyserNode waveform)
  const [isRecording, setIsRecording] = useState(false);
  const [recSeconds, setRecSeconds] = useState(0);
  const [liveAmplitudes, setLiveAmplitudes] = useState<number[]>([]);
  const mediaRecorderRef = useRef<MediaRecorder | null>(null);
  const audioChunksRef = useRef<Blob[]>([]);
  const recTimerRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const ampTimerRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const audioCtxRef = useRef<AudioContext | null>(null);
  const recordedWaveformRef = useRef<number[]>([]);
  const recCancelledRef = useRef(false);

  // Refs for caching user meta, DM access TTL, throttled typing, query param handling, and scrolling
  const userMetaCacheRef = useRef<
    Map<string, { name: string; pic: string; isVerified: boolean; lastSeenMs: number | null; fetchedAt: number }>
  >(new Map());
  const hydratedMissingRef = useRef<Set<string>>(new Set());
  const dmAccessCacheRef = useRef<
    Map<string, { reason: string | null; involvesMinor: boolean; isBlockedByMe: boolean; cachedAt: number }>
  >(new Map());
  const handledUserParamRef = useRef<string | null>(null);
  const lastSeenNewestMsgIdRef = useRef<string | null>(null);
  const showScrollBottomRef = useRef(false);
  const typingActiveRef = useRef(false);
  const typingTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);
  const scrollContainerRef = useRef<HTMLDivElement>(null);
  const bottomRef = useRef<HTMLDivElement>(null);
  const fileInputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    showScrollBottomRef.current = showScrollBottom;
  }, [showScrollBottom]);

  const showToast = useCallback((msg: string) => {
    setToastMsg(msg);
    setTimeout(() => setToastMsg((prev) => (prev === msg ? null : prev)), 3200);
  }, []);

  const activeChat = useMemo(
    () => chats.find((c) => c.chatId === activeChatId) || null,
    [chats, activeChatId]
  );

  const isDmMode = tab !== "channels";

  // Helper to resolve neutral emoji preview tokens into localized text
  const resolveLastMessagePreview = useCallback(
    (raw: string, type: string): string => {
      const trimmed = raw.trim();
      if (!trimmed) {
        if (type === "image") return `📷 ${t("photoMessage", "Photo")}`;
        if (type === "audio") return `🎤 ${t("audioMessage", "Audio Message")}`;
        if (type === "story") return `📖 ${t("chatBubbleStory", "Story")}`;
        if (type === "teaser") return `✨ ${t("codyTitle", "Cody's")}`;
        return t("webStartConversationHint", "Start chatting...");
      }
      if (trimmed === "📷") return `📷 ${t("photoMessage", "Photo")}`;
      if (trimmed === "🎤") return `🎤 ${t("audioMessage", "Audio Message")}`;
      if (trimmed === "🎬") return `🎬 ${t("shareVideo", "Video")}`;
      if (trimmed === "📖") return `📖 ${t("chatBubbleStory", "Story")}`;
      if (trimmed === "✨") return `✨ ${t("codyTitle", "Cody's")}`;
      if (trimmed === "❝") return `❝ ${t("chatV2ShareQuote", "Quote")}`;
      return trimmed;
    },
    [t]
  );

  // 1. Single-listener Inbox (ZERO N+1 getDoc storm!) & Channels subscription
  useEffect(() => {
    if (!user) return;

    const unsubChats = onSnapshot(
      query(
        collection(db, "chats"),
        where("participants", "array-contains", user.uid),
        orderBy("lastMessageTimestamp", "desc"),
        limit(50)
      ),
      (snap) => {
        const now = Date.now();
        const missingPeerIds: string[] = [];

        const mapped: ChatSummaryItem[] = [];
        for (const d of snap.docs) {
          const data = d.data() as Record<string, unknown>;
          const parts = Array.isArray(data.participants)
            ? data.participants.map(String)
            : [];
          const otherId = parts.find((p) => p !== user.uid) || user.uid;

          const deletedAtMap =
            data.deletedAtMap && typeof data.deletedAtMap === "object"
              ? (data.deletedAtMap as Record<string, unknown>)
              : undefined;
          const deletedAtMs = deletedAtMap?.[user.uid]
            ? parseTimestampMs(deletedAtMap[user.uid])
            : null;
          const lastTimestampMs =
            parseTimestampMs(data.lastMessageTimestamp) ??
            parseTimestampMs(data.createdAt) ??
            0;

          // Respect per-user soft-delete watermark & clean request rejection
          const rejectedBy = Array.isArray(data.rejectedBy)
            ? data.rejectedBy.map(String)
            : [];
          const reqStatus =
            data.requestStatus === "pending" ? "pending" : "accepted";
          const isRejected =
            rejectedBy.includes(user.uid) ||
            (data.status === "rejected" &&
              reqStatus === "pending" &&
              String(data.initiatedBy || "") !== user.uid);
          if (isRejected) continue;
          if (deletedAtMs !== null && lastTimestampMs <= deletedAtMs) continue;

          // Read denormalized participantInfo FIRST, then participantsMeta, then cache
          const pInfoObj =
            data.participantInfo && typeof data.participantInfo === "object"
              ? (data.participantInfo as Record<string, Record<string, unknown>>)[otherId]
              : undefined;
          const metaObj =
            data.participantsMeta && typeof data.participantsMeta === "object"
              ? (data.participantsMeta as Record<string, Record<string, unknown>>)[otherId]
              : undefined;
          const cached = userMetaCacheRef.current.get(otherId);

          const resolvedName = String(
            pInfoObj?.name || metaObj?.name || cached?.name || ""
          ).trim();
          const resolvedPic = String(
            pInfoObj?.profilePic || pInfoObj?.pic || metaObj?.pic || cached?.pic || ""
          ).trim();
          const resolvedVerified = Boolean(
            pInfoObj?.isVerified === true || cached?.isVerified === true
          );
          const resolvedLastSeenMs = cached?.lastSeenMs ?? null;

          if (
            !resolvedName &&
            otherId !== user.uid &&
            !hydratedMissingRef.current.has(otherId) &&
            missingPeerIds.length < 12 &&
            !missingPeerIds.includes(otherId)
          ) {
            missingPeerIds.push(otherId);
          }

          const unreadMap =
            data.unreadCounts && typeof data.unreadCounts === "object"
              ? (data.unreadCounts as Record<string, unknown>)
              : {};
          const unreadRaw = Number(unreadMap[user.uid] || 0);
          const typingList = Array.isArray(data.typingUsers)
            ? data.typingUsers.map(String)
            : [];
          const pinnedBy = Array.isArray(data.pinnedBy) ? data.pinnedBy.map(String) : [];
          const mutedBy = Array.isArray(data.mutedBy) ? data.mutedBy.map(String) : [];
          const archivedBy = Array.isArray(data.archivedBy) ? data.archivedBy.map(String) : [];

          const isOnline =
            resolvedLastSeenMs !== null && now - resolvedLastSeenMs < 10 * 60 * 1000;

          mapped.push({
            chatId: d.id,
            otherId,
            otherName: resolvedName,
            otherPic: resolvedPic,
            otherVerified: resolvedVerified,
            otherOnline: isOnline,
            otherLastSeenMs: resolvedLastSeenMs,
            lastMessage: String(data.lastMessage || ""),
            lastMessageType: String(data.lastMessageType || "text"),
            lastSenderId: String(data.lastSenderId || ""),
            lastTimestampMs,
            deletedAtMs,
            unreadCount: unreadRaw > 0 ? unreadRaw : 0,
            requestStatus: reqStatus,
            initiatedBy: String(data.initiatedBy || ""),
            isPinned: pinnedBy.includes(user.uid),
            isMuted: mutedBy.includes(user.uid),
            isArchived: archivedBy.includes(user.uid),
            otherIsTyping: typingList.includes(otherId),
          });
        }

        setChats(mapped);

        // Batch-hydrate ONLY legacy docs missing denormalized participantInfo/participantsMeta (capped & cached)
        if (missingPeerIds.length > 0) {
          missingPeerIds.forEach((uid) => hydratedMissingRef.current.add(uid));
          Promise.all(
            missingPeerIds.map(async (uid) => {
              try {
                const uSnap = await getDoc(doc(db, "users", uid));
                if (uSnap.exists()) {
                  const u = uSnap.data();
                  const entry = {
                    name: String(u.name || u.username || "").trim(),
                    pic: String(u.profilePic || "").trim(),
                    isVerified: u.isVerified === true,
                    lastSeenMs: parseTimestampMs(u.lastSeen),
                    fetchedAt: Date.now(),
                  };
                  userMetaCacheRef.current.set(uid, entry);
                  return { uid, entry };
                }
              } catch {}
              return null;
            })
          ).then((results) => {
            const updates = new Map(
              results
                .filter((r): r is NonNullable<typeof r> => Boolean(r))
                .map((r) => [r.uid, r.entry])
            );
            if (updates.size === 0) return;
            const tNow = Date.now();
            setChats((prev) =>
              prev.map((c) => {
                const upd = updates.get(c.otherId);
                if (!upd) return c;
                return {
                  ...c,
                  otherName: c.otherName || upd.name,
                  otherPic: c.otherPic || upd.pic,
                  otherVerified: c.otherVerified || upd.isVerified,
                  otherLastSeenMs: upd.lastSeenMs,
                  otherOnline:
                    upd.lastSeenMs !== null && tNow - upd.lastSeenMs < 10 * 60 * 1000,
                };
              })
            );
          });
        }
      }
    );

    // BILLING-SAFE: One-shot 90s-cached Book Clubs discovery (NO live onSnapshot!)
    const loadInitialClubs = async (force = false) => {
      if (
        !force &&
        webClubsCache &&
        Date.now() - webClubsCache.fetchedAt < CLUB_DISCOVERY_TTL_MS
      ) {
        setChannels(webClubsCache.items);
        setClubsLastDoc(webClubsCache.lastDoc);
        setClubsHasMore(webClubsCache.hasMore);
        return;
      }
      try {
        const snap = await getDocs(
          query(
            collection(db, "channels"),
            orderBy("createdAt", "desc"),
            limit(CLUB_PAGE_SIZE)
          )
        );
        const parsed: ChannelItem[] = snap.docs.map((d) => {
          const data = d.data();
          return {
            id: d.id,
            name: String(data.name || ""),
            description: String(data.description || ""),
            imageUrl: String(data.imageUrl || ""),
            membersCount: Math.max(0, Number(data.membersCount || 0)),
            ownerId: String(data.ownerId || ""),
            category: String(data.category || "general"),
            featuredStoryId: data.featuredStoryId ? String(data.featuredStoryId) : "",
            featuredStoryTitle: data.featuredStoryTitle
              ? String(data.featuredStoryTitle)
              : "",
            featuredStoryCover: data.featuredStoryCover
              ? String(data.featuredStoryCover)
              : "",
            slowModeSeconds: Number(data.settings?.slowMode || 0),
          };
        });
        const lastD = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null;
        const hasMore = snap.docs.length >= CLUB_PAGE_SIZE;
        webClubsCache = {
          items: parsed,
          lastDoc: lastD,
          hasMore,
          fetchedAt: Date.now(),
        };
        setChannels(parsed);
        setClubsLastDoc(lastD);
        setClubsHasMore(hasMore);
      } catch {
        // ignore
      }
    };
    void loadInitialClubs();

    getDocs(query(collection(db, "users", user.uid, "myChannels"), limit(50)))
      .then((snap) => setJoinedChannelIds(new Set(snap.docs.map((d) => d.id))))
      .catch(() => {});

    return () => {
      unsubChats();
    };
  }, [user]);

  const refreshBookClubs = async () => {
    webClubsCache = null;
    try {
      const snap = await getDocs(
        query(
          collection(db, "channels"),
          orderBy("createdAt", "desc"),
          limit(CLUB_PAGE_SIZE)
        )
      );
      const parsed: ChannelItem[] = snap.docs.map((d) => {
        const data = d.data();
        return {
          id: d.id,
          name: String(data.name || ""),
          description: String(data.description || ""),
          imageUrl: String(data.imageUrl || ""),
          membersCount: Math.max(0, Number(data.membersCount || 0)),
          ownerId: String(data.ownerId || ""),
          category: String(data.category || "general"),
          featuredStoryId: data.featuredStoryId ? String(data.featuredStoryId) : "",
          featuredStoryTitle: data.featuredStoryTitle
            ? String(data.featuredStoryTitle)
            : "",
          featuredStoryCover: data.featuredStoryCover
            ? String(data.featuredStoryCover)
            : "",
          slowModeSeconds: Number(data.settings?.slowMode || 0),
        };
      });
      const lastD = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null;
      const hasMore = snap.docs.length >= CLUB_PAGE_SIZE;
      webClubsCache = {
        items: parsed,
        lastDoc: lastD,
        hasMore,
        fetchedAt: Date.now(),
      };
      setChannels(parsed);
      setClubsLastDoc(lastD);
      setClubsHasMore(hasMore);
    } catch {
      // ignore
    }
  };

  const loadMoreBookClubs = async () => {
    if (!clubsLastDoc || loadingMoreClubs || !clubsHasMore) return;
    setLoadingMoreClubs(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "channels"),
          orderBy("createdAt", "desc"),
          startAfter(clubsLastDoc),
          limit(CLUB_PAGE_SIZE)
        )
      );
      const more: ChannelItem[] = snap.docs.map((d) => {
        const data = d.data();
        return {
          id: d.id,
          name: String(data.name || ""),
          description: String(data.description || ""),
          imageUrl: String(data.imageUrl || ""),
          membersCount: Math.max(0, Number(data.membersCount || 0)),
          ownerId: String(data.ownerId || ""),
          category: String(data.category || "general"),
          featuredStoryId: data.featuredStoryId ? String(data.featuredStoryId) : "",
          featuredStoryTitle: data.featuredStoryTitle
            ? String(data.featuredStoryTitle)
            : "",
          featuredStoryCover: data.featuredStoryCover
            ? String(data.featuredStoryCover)
            : "",
          slowModeSeconds: Number(data.settings?.slowMode || 0),
        };
      });
      const existingIds = new Set(channels.map((c) => c.id));
      const merged = [...channels, ...more.filter((m) => !existingIds.has(m.id))];
      const lastD =
        snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : clubsLastDoc;
      const hasMore = snap.docs.length >= CLUB_PAGE_SIZE;
      webClubsCache = {
        items: merged,
        lastDoc: lastD,
        hasMore,
        fetchedAt: Date.now(),
      };
      setChannels(merged);
      setClubsLastDoc(lastD);
      setClubsHasMore(hasMore);
    } finally {
      setLoadingMoreClubs(false);
    }
  };

  const loadActiveClubMeta = useCallback(async (club: ChannelItem) => {
    if (!user) return;
    try {
      const [roomsSnap, memberSnap] = await Promise.all([
        getDocs(
          query(
            collection(db, "channels", club.id, "rooms"),
            orderBy("createdAt", "asc"),
            limit(20)
          )
        ).catch(() => null),
        getDoc(doc(db, "channels", club.id, "members", user.uid)).catch(() => null),
      ]);
      if (roomsSnap) {
        setClubRooms(
          roomsSnap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || ""),
            type: String(d.data().type || "text"),
          }))
        );
      } else {
        setClubRooms([]);
      }
      if (memberSnap && memberSnap.exists()) {
        setActiveClubRole(String(memberSnap.data()?.role || "member"));
      } else {
        setActiveClubRole(club.ownerId === user.uid ? "admin" : "member");
      }
    } catch {
      setClubRooms([]);
    }
  }, [user]);

  useEffect(() => {
    setActiveClubRoom(null);
    if (!isDmMode && activeChannel) {
      void loadActiveClubMeta(activeChannel);
    } else {
      setClubRooms([]);
    }
  }, [isDmMode, activeChannel, loadActiveClubMeta]);

  const isPendingRequest = useCallback(
    (c: ChatSummaryItem): boolean => {
      if (!user || c.requestStatus !== "pending") return false;
      if (c.initiatedBy === user.uid) return false;
      if (!c.initiatedBy && c.lastSenderId === user.uid) return false;
      return true;
    },
    [user]
  );

  // Safety & block verification helper (short-TTL cached, mirrors Mobile ChatService & Firestore rules)
  const checkDmAccess = useCallback(
    async (
      targetId: string,
      forceRefresh = false
    ): Promise<{ reason: string | null; involvesMinor: boolean }> => {
      if (!user || !targetId || targetId === user.uid) {
        return { reason: "invalid", involvesMinor: false };
      }
      const cacheKey = `${user.uid}::${targetId}`;
      if (!forceRefresh) {
        const cached = dmAccessCacheRef.current.get(cacheKey);
        if (cached && Date.now() - cached.cachedAt < 60_000) {
          setIsBlockedByMe(cached.isBlockedByMe);
          return { reason: cached.reason, involvesMinor: cached.involvesMinor };
        }
      }
      try {
        const [senderSnap, targetSnap, myBlock, theirBlock] = await Promise.all([
          getDoc(doc(db, "users", user.uid)),
          getDoc(doc(db, "users", targetId)),
          getDoc(doc(db, "users", user.uid, "blocked_users", targetId)),
          getDoc(doc(db, "users", targetId, "blocked_users", user.uid)),
        ]);
        const senderData = senderSnap.data() as Record<string, unknown> | undefined;
        const targetData = targetSnap.data() as Record<string, unknown> | undefined;
        if (targetData) {
          const lastSeenMs = parseTimestampMs(targetData.lastSeen);
          const now = Date.now();
          userMetaCacheRef.current.set(targetId, {
            name: String(targetData.name || targetData.username || "").trim(),
            pic: String(targetData.profilePic || "").trim(),
            isVerified: targetData.isVerified === true,
            lastSeenMs,
            fetchedAt: now,
          });
          setChats((prev) =>
            prev.map((c) =>
              c.otherId === targetId
                ? {
                    ...c,
                    otherName:
                      c.otherName ||
                      String(targetData.name || targetData.username || "").trim(),
                    otherPic:
                      c.otherPic || String(targetData.profilePic || "").trim(),
                    otherVerified:
                      c.otherVerified || targetData.isVerified === true,
                    otherLastSeenMs: lastSeenMs,
                    otherOnline:
                      lastSeenMs !== null && now - lastSeenMs < 10 * 60 * 1000,
                  }
                : c
            )
          );
        }
        const senderMinor = isMinorProfile(senderData);
        const targetMinor = isMinorProfile(targetData);
        const involvesMinor = senderMinor || targetMinor;
        const blockedByMe = myBlock.exists();
        setIsBlockedByMe(blockedByMe);

        let reason: string | null = null;
        if (blockedByMe || theirBlock.exists()) {
          reason = "blocked";
        } else if (senderMinor !== targetMinor) {
          reason = "minor_restricted";
        } else {
          const dmPolicy = String(targetData?.dmPolicy || "everyone").toLowerCase();
          if (dmPolicy === "none") {
            reason = "dm_policy_none";
          } else if (dmPolicy === "following") {
            const targetFollowsMe = await getDoc(
              doc(db, "users", targetId, "following", user.uid)
            );
            if (!targetFollowsMe.exists()) {
              reason = "dm_policy_following";
            }
          }
        }

        dmAccessCacheRef.current.set(cacheKey, {
          reason,
          involvesMinor: involvesMinor || reason === "minor_restricted",
          isBlockedByMe: blockedByMe,
          cachedAt: Date.now(),
        });
        return {
          reason,
          involvesMinor: involvesMinor || reason === "minor_restricted",
        };
      } catch {
        return { reason: null, involvesMinor: false };
      }
    },
    [user]
  );

  // Mark DM messages as read (unless pending request)
  const markChatRead = useCallback(
    async (chatId: string) => {
      if (!user) return;
      try {
        const unreadSnap = await getDocs(
          query(
            collection(db, "chats", chatId, "messages"),
            where("receiverId", "==", user.uid),
            where("isRead", "==", false),
            limit(40)
          )
        );
        const batch = writeBatch(db);
        batch.set(
          doc(db, "chats", chatId),
          {
            unreadCounts: { [user.uid]: 0 },
            lastReadAt: { [user.uid]: serverTimestamp() },
          },
          { merge: true }
        );
        unreadSnap.docs.forEach((d) => batch.update(d.ref, { isRead: true }));
        await batch.commit();
      } catch {}
    },
    [user]
  );

  // Stop typing helper (zero-read)
  const stopTypingNow = useCallback(
    (chatId?: string | null) => {
      if (typingTimerRef.current) {
        clearTimeout(typingTimerRef.current);
        typingTimerRef.current = null;
      }
      const targetChatId = chatId ?? activeChatId;
      if (typingActiveRef.current && targetChatId && user) {
        typingActiveRef.current = false;
        updateDoc(doc(db, "chats", targetChatId), {
          typingUsers: arrayRemove(user.uid),
        }).catch(() => {});
      }
    },
    [activeChatId, user]
  );

  // 2. Listen ONLY to newest PAGE_SIZE messages in DESC order (fixed bug!)
  useEffect(() => {
    setLiveMessages([]);
    setOlderMessages([]);
    setOptimisticMsgs([]);
    setOldestLiveDoc(null);
    setOlderCursorDoc(null);
    setHasMoreHistory(false);
    setReplyTo(null);
    setEditingMsgId(null);
    setDmRestriction(null);
    setInChatSearchOpen(false);
    setInChatSearch("");
    setSearchMatchIdx(0);
    setUnseenWhileScrolledUp(0);
    lastSeenNewestMsgIdRef.current = null;

    if (!user) return;

    if (isDmMode && activeChatId) {
      const currentChat = chats.find((c) => c.chatId === activeChatId);
      if (currentChat) {
        checkDmAccess(currentChat.otherId).then((res) => setDmRestriction(res.reason));
      }

      const unsub = onSnapshot(
        query(
          collection(db, "chats", activeChatId, "messages"),
          orderBy("timestamp", "desc"),
          limit(PAGE_SIZE)
        ),
        (snap) => {
          const parsed: MessageItem[] = snap.docs.map((d) => {
            const data = d.data() as Record<string, unknown>;
            const senderId = String(data.senderId || "");
            const deliveredTo = Array.isArray(data.deliveredTo)
              ? data.deliveredTo.map(String)
              : [];
            const isPending =
              d.metadata.hasPendingWrites &&
              !data.timestamp &&
              deliveredTo.length === 0;
            const deletedForList = [
              ...(Array.isArray(data.deletedFor) ? data.deletedFor.map(String) : []),
              ...(Array.isArray(data.hiddenFor) ? data.hiddenFor.map(String) : []),
            ];
            return {
              id: d.id,
              senderId,
              senderName:
                senderId === user.uid
                  ? profile?.name || ""
                  : currentChat?.otherName || "",
              content: String(data.content || ""),
              type: String(data.type || "text"),
              timestampMs: parseTimestampMs(data.timestamp) ?? Date.now(),
              isRead: data.isRead === true,
              isDeleted: data.isDeleted === true,
              isEdited: data.isEdited === true,
              reactionsMap: parseReactionsMap(data),
              replyTo:
                data.replyTo && typeof data.replyTo === "object"
                  ? (data.replyTo as ReplyPreview)
                  : null,
              caption: typeof data.caption === "string" ? data.caption : undefined,
              audioUrl: typeof data.audioUrl === "string" ? data.audioUrl : undefined,
              audioDurationMs:
                typeof data.audioDurationMs === "number"
                  ? data.audioDurationMs
                  : undefined,
              waveform: Array.isArray(data.waveform)
                ? data.waveform.map((n) => Number(n) || 0.3)
                : undefined,
              storyId: typeof data.storyId === "string" ? data.storyId : undefined,
              storyTitle:
                typeof data.storyTitle === "string" ? data.storyTitle : undefined,
              storyCover:
                typeof data.storyCover === "string" ? data.storyCover : undefined,
              storyAuthor:
                typeof data.storyAuthor === "string" ? data.storyAuthor : undefined,
              teaserId: typeof data.teaserId === "string" ? data.teaserId : undefined,
              quoteText:
                typeof data.quoteText === "string" ? data.quoteText : undefined,
              deliveredTo,
              deletedFor: deletedForList,
              localStatus: isPending ? "sending" : "delivered",
            };
          });

          if (parsed.length > 0) {
            const newest = parsed[0];
            if (
              lastSeenNewestMsgIdRef.current &&
              lastSeenNewestMsgIdRef.current !== newest.id &&
              showScrollBottomRef.current &&
              newest.senderId !== user.uid
            ) {
              setUnseenWhileScrolledUp((cnt) => cnt + 1);
            }
            lastSeenNewestMsgIdRef.current = newest.id;
          }

          const persistedIds = new Set(parsed.map((m) => m.id));
          setOptimisticMsgs((prev) => prev.filter((m) => !persistedIds.has(m.id)));
          setLiveMessages(parsed);
          setOldestLiveDoc(snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null);
          setHasMoreHistory(snap.docs.length >= PAGE_SIZE);

          const pendingReq = currentChat ? isPendingRequest(currentChat) : false;
          if (
            !pendingReq &&
            snap.docs.some((d) => {
              const r = d.data();
              return r.receiverId === user.uid && r.isRead !== true;
            })
          ) {
            markChatRead(activeChatId);
          }
        }
      );

      return () => {
        unsub();
        stopTypingNow(activeChatId);
      };
    }

    if (!isDmMode && activeChannel) {
      const msgCol = activeClubRoom
        ? collection(db, "channels", activeChannel.id, "rooms", activeClubRoom.id, "messages")
        : collection(db, "channels", activeChannel.id, "messages");
      const unsub = onSnapshot(
        query(msgCol, orderBy("timestamp", "desc"), limit(PAGE_SIZE)),
        (snap) => {
          const parsed: MessageItem[] = snap.docs.map((d) => {
            const data = d.data() as Record<string, unknown>;
            return {
              id: d.id,
              senderId: String(data.senderId || ""),
              senderName: String(data.senderName || ""),
              content: String(data.content || ""),
              type: String(data.type || "text"),
              timestampMs: parseTimestampMs(data.timestamp) ?? Date.now(),
              isRead: true,
              isDeleted: data.isDeleted === true,
              isEdited: data.isEdited === true,
              reactionsMap: parseReactionsMap(data),
              replyTo:
                data.replyTo && typeof data.replyTo === "object"
                  ? (data.replyTo as ReplyPreview)
                  : null,
              deletedFor: [],
              localStatus: "sent",
            };
          });
          setLiveMessages(parsed);
          setOldestLiveDoc(snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null);
          setHasMoreHistory(snap.docs.length >= PAGE_SIZE);
        }
      );
      return () => unsub();
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [user, isDmMode, activeChatId, activeChannel?.id, activeClubRoom?.id]);

  // Load older cursor page (one-time getDocs, zero live listener bloat)
  const loadOlderMessages = async () => {
    const cursor = olderCursorDoc ?? oldestLiveDoc;
    if (!user || !cursor || loadingOlder || !hasMoreHistory) return;
    setLoadingOlder(true);
    try {
      const colRef =
        isDmMode && activeChatId
          ? collection(db, "chats", activeChatId, "messages")
          : activeChannel
            ? activeClubRoom
              ? collection(db, "channels", activeChannel.id, "rooms", activeClubRoom.id, "messages")
              : collection(db, "channels", activeChannel.id, "messages")
            : null;
      if (!colRef) return;

      const snap = await getDocs(
        query(colRef, orderBy("timestamp", "desc"), startAfter(cursor), limit(PAGE_SIZE))
      );
      if (snap.empty) {
        setHasMoreHistory(false);
      } else {
        setOlderCursorDoc(snap.docs[snap.docs.length - 1]);
        if (snap.docs.length < PAGE_SIZE) setHasMoreHistory(false);
        const batch: MessageItem[] = snap.docs.map((d) => {
          const data = d.data() as Record<string, unknown>;
          const senderId = String(data.senderId || "");
          return {
            id: d.id,
            senderId,
            senderName:
              senderId === user.uid
                ? profile?.name || ""
                : isDmMode
                  ? activeChat?.otherName || ""
                  : String(data.senderName || ""),
            content: String(data.content || ""),
            type: String(data.type || "text"),
            timestampMs: parseTimestampMs(data.timestamp) ?? Date.now(),
            isRead: data.isRead === true,
            isDeleted: data.isDeleted === true,
            isEdited: data.isEdited === true,
            reactionsMap: parseReactionsMap(data),
            replyTo:
              data.replyTo && typeof data.replyTo === "object"
                ? (data.replyTo as ReplyPreview)
                : null,
            caption: typeof data.caption === "string" ? data.caption : undefined,
            audioUrl: typeof data.audioUrl === "string" ? data.audioUrl : undefined,
            audioDurationMs:
              typeof data.audioDurationMs === "number" ? data.audioDurationMs : undefined,
            waveform: Array.isArray(data.waveform)
              ? data.waveform.map((n) => Number(n) || 0.3)
              : undefined,
            storyId: typeof data.storyId === "string" ? data.storyId : undefined,
            storyTitle: typeof data.storyTitle === "string" ? data.storyTitle : undefined,
            storyCover: typeof data.storyCover === "string" ? data.storyCover : undefined,
            storyAuthor: typeof data.storyAuthor === "string" ? data.storyAuthor : undefined,
            teaserId: typeof data.teaserId === "string" ? data.teaserId : undefined,
            quoteText: typeof data.quoteText === "string" ? data.quoteText : undefined,
            deliveredTo: Array.isArray(data.deliveredTo)
              ? data.deliveredTo.map(String)
              : [],
            deletedFor: [
              ...(Array.isArray(data.deletedFor) ? data.deletedFor.map(String) : []),
              ...(Array.isArray(data.hiddenFor) ? data.hiddenFor.map(String) : []),
            ],
            localStatus: "delivered",
          };
        });
        setOlderMessages((prev) => [...prev, ...batch]);
      }
    } finally {
      setLoadingOlder(false);
    }
  };

  // Merge chronological oldest -> newest (respecting deletedFor/hiddenFor + deletedAtMs watermark)
  const chronologicalMessages = useMemo(() => {
    const seen = new Set<string>();
    const combinedDesc: MessageItem[] = [];
    const watermarkMs = isDmMode ? activeChat?.deletedAtMs ?? null : null;
    for (const list of [optimisticMsgs, liveMessages, olderMessages]) {
      for (const m of list) {
        if (user && m.deletedFor.includes(user.uid)) continue;
        if (watermarkMs !== null && m.timestampMs <= watermarkMs) continue;
        if (!seen.has(m.id)) {
          seen.add(m.id);
          combinedDesc.push(m);
        }
      }
    }
    return combinedDesc.reverse();
  }, [optimisticMsgs, liveMessages, olderMessages, user, isDmMode, activeChat?.deletedAtMs]);

  // In-chat search matches (chronological order, preserving full conversation context!)
  const searchMatchIds = useMemo(() => {
    const needle = inChatSearch.trim().toLowerCase();
    if (!needle) return [];
    return chronologicalMessages
      .filter(
        (m) =>
          !m.isDeleted &&
          (m.content.toLowerCase().includes(needle) ||
            (m.caption?.toLowerCase().includes(needle) ?? false) ||
            (m.storyTitle?.toLowerCase().includes(needle) ?? false) ||
            (m.quoteText?.toLowerCase().includes(needle) ?? false))
      )
      .map((m) => m.id);
  }, [chronologicalMessages, inChatSearch]);

  const searchMatchSet = useMemo(() => new Set(searchMatchIds), [searchMatchIds]);

  // Auto-scroll when near bottom
  useEffect(() => {
    if (!showScrollBottom) {
      bottomRef.current?.scrollIntoView({ behavior: "smooth" });
    }
  }, [chronologicalMessages.length, activeChat?.otherIsTyping, showScrollBottom]);

  // Throttled typing handler
  const handleDraftChange = (val: string) => {
    setDraft(val);
    if (!isDmMode || !activeChatId || !user || dmRestriction) return;
    if (!val.trim()) {
      stopTypingNow(activeChatId);
      return;
    }
    if (!typingActiveRef.current) {
      typingActiveRef.current = true;
      updateDoc(doc(db, "chats", activeChatId), {
        typingUsers: arrayUnion(user.uid),
      }).catch(() => {});
    }
    if (typingTimerRef.current) clearTimeout(typingTimerRef.current);
    typingTimerRef.current = setTimeout(() => stopTypingNow(activeChatId), 3500);
  };

  // User search for starting new DM
  useEffect(() => {
    if (!user || !isDmMode) return;
    const qStr = inboxSearch.trim().toLowerCase();
    if (qStr.length < 2) {
      setUserSearchResults([]);
      return;
    }
    const timer = setTimeout(async () => {
      const snap = await getDocs(
        query(
          collection(db, "users"),
          orderBy("name_lowercase"),
          where("name_lowercase", ">=", qStr),
          where("name_lowercase", "<=", `${qStr}\uf8ff`),
          limit(8)
        )
      ).catch(() => null);
      if (!snap) return;
      setUserSearchResults(
        snap.docs
          .filter((d) => d.id !== user.uid)
          .map((d) => ({
            uid: d.id,
            name: String(d.data().name || d.data().username || ""),
            profilePic: String(d.data().profilePic || ""),
          }))
      );
    }, 320);
    return () => clearTimeout(timer);
  }, [inboxSearch, user, isDmMode]);

  const startDirectChat = useCallback(
    async (target: {
      uid: string;
      name: string;
      profilePic: string;
      isVerified?: boolean;
    }) => {
      if (!user) return;
      const access = await checkDmAccess(target.uid);
      if (access.reason) {
        showToast(
          access.reason === "blocked"
            ? t("cantMessage", "You cannot message this user.")
            : t(
                "chatV2MinorWallNotice",
                "Direct messaging is unavailable due to account safety or privacy settings."
              )
        );
        return;
      }

      const ids = [user.uid, target.uid].sort();
      const chatId = `${ids[0]}_${ids[1]}`;
      const existing = chats.find((c) => c.chatId === chatId);
      if (existing) {
        setTab(isPendingRequest(existing) ? "requests" : "primary");
        setActiveChatId(chatId);
        setInboxSearch("");
        setUserSearchResults([]);
        return;
      }

      // Check mutual follow for requestStatus
      const [f1, f2] = await Promise.all([
        getDoc(doc(db, "users", user.uid, "following", target.uid)),
        getDoc(doc(db, "users", user.uid, "followers", target.uid)),
      ]).catch(() => [null, null]);
      const isMutual = Boolean(f1?.exists() && f2?.exists());
      const myName = profile?.name || user.displayName || "";
      const myPic = profile?.profilePic || user.photoURL || "";
      const myVerified = Boolean(
        (profile as unknown as Record<string, unknown> | null)?.isVerified === true
      );

      await setDoc(
        doc(db, "chats", chatId),
        {
          participants: ids,
          participantsMeta: {
            [user.uid]: { name: myName, pic: myPic },
            [target.uid]: { name: target.name, pic: target.profilePic },
          },
          participantInfo: {
            [user.uid]: { name: myName, profilePic: myPic, isVerified: myVerified },
            [target.uid]: {
              name: target.name,
              profilePic: target.profilePic,
              isVerified: Boolean(target.isVerified),
            },
          },
          createdAt: serverTimestamp(),
          lastMessage: "",
          lastMessageType: "text",
          lastMessageTimestamp: serverTimestamp(),
          typingUsers: [],
          unreadCounts: { [user.uid]: 0, [target.uid]: 0 },
          requestStatus: isMutual ? "accepted" : "pending",
          initiatedBy: user.uid,
          pinnedBy: [],
          mutedBy: [],
          archivedBy: [],
        },
        { merge: true }
      );
      setTab("primary");
      setActiveChatId(chatId);
      setInboxSearch("");
      setUserSearchResults([]);
    },
    [user, chats, profile, checkDmAccess, isPendingRequest, showToast, t]
  );

  // Read `?user=<uid>` query param on mount so "Send Message" from Web User Profiles immediately opens/starts a DM!
  useEffect(() => {
    if (
      !user ||
      !targetUserParam ||
      targetUserParam === user.uid ||
      handledUserParamRef.current === targetUserParam
    ) {
      return;
    }
    handledUserParamRef.current = targetUserParam;

    const openFromQuery = async () => {
      const cached = userMetaCacheRef.current.get(targetUserParam);
      if (cached && cached.name) {
        await startDirectChat({
          uid: targetUserParam,
          name: cached.name,
          profilePic: cached.pic,
          isVerified: cached.isVerified,
        });
        return;
      }
      try {
        const uSnap = await getDoc(doc(db, "users", targetUserParam));
        const u = uSnap.exists() ? (uSnap.data() as Record<string, unknown>) : {};
        const name = String(u.name || u.username || "").trim();
        const pic = String(u.profilePic || "").trim();
        const isVerified = u.isVerified === true;
        userMetaCacheRef.current.set(targetUserParam, {
          name,
          pic,
          isVerified,
          lastSeenMs: parseTimestampMs(u.lastSeen),
          fetchedAt: Date.now(),
        });
        await startDirectChat({
          uid: targetUserParam,
          name,
          profilePic: pic,
          isVerified,
        });
      } catch {
        await startDirectChat({
          uid: targetUserParam,
          name: "",
          profilePic: "",
        });
      }
    };
    void openFromQuery();
  }, [user, targetUserParam, startDirectChat]);

  // Send rich DM or Channel message with Optimistic UI + failed/retry handling
  const dispatchMessage = async (
    payload: MessagePayload,
    explicitReply?: ReplyPreview | null
  ) => {
    if (!user || sending) return;
    const text = payload.content.trim();
    if (!text) return;

    stopTypingNow(activeChatId);

    // Edit existing text message
    if (editingMsgId && isDmMode && activeChatId) {
      const targetId = editingMsgId;
      setEditingMsgId(null);
      setDraft("");
      await updateDoc(doc(db, "chats", activeChatId, "messages", targetId), {
        content: text,
        isEdited: true,
        editedAt: serverTimestamp(),
      });
      return;
    }

    setSending(true);
    let createdOptimisticId: string | null = null;
    try {
      if (isDmMode && activeChat) {
        const access = await checkDmAccess(activeChat.otherId);
        if (access.reason) {
          setDmRestriction(access.reason);
          showToast(
            t(
              "chatV2MinorWallNotice",
              "Direct messaging is unavailable due to account safety or privacy settings."
            )
          );
          return;
        }
        if (
          access.involvesMinor &&
          (MINOR_UNSAFE_CONTACT_RE.test(text) ||
            (payload.caption && MINOR_UNSAFE_CONTACT_RE.test(payload.caption)))
        ) {
          showToast(
            t(
              "chatV2MinorUnsafeContactNotice",
              "For your safety, sharing phone numbers or external chat links is not allowed."
            )
          );
          return;
        }

        const msgRef = doc(collection(db, "chats", activeChat.chatId, "messages"));
        createdOptimisticId = msgRef.id;
        const replySnap = explicitReply !== undefined ? explicitReply : replyTo;
        if (explicitReply === undefined) setReplyTo(null);
        if (payload.type === "text") setDraft("");

        const optimistic: MessageItem = {
          id: msgRef.id,
          senderId: user.uid,
          senderName: profile?.name || user.displayName || "",
          content: text,
          type: payload.type,
          timestampMs: Date.now(),
          isRead: false,
          isDeleted: false,
          isEdited: false,
          reactionsMap: {},
          replyTo: replySnap,
          caption: payload.caption,
          audioUrl: payload.audioUrl,
          audioDurationMs: payload.audioDurationMs,
          waveform: payload.waveform,
          storyId: payload.storyId,
          storyTitle: payload.storyTitle,
          storyCover: payload.storyCover,
          storyAuthor: payload.storyAuthor,
          teaserId: payload.teaserId,
          quoteText: payload.quoteText,
          deletedFor: [],
          localStatus: "sending",
          retryPayload: payload,
        };
        setOptimisticMsgs((prev) => [optimistic, ...prev]);

        const preview =
          payload.type === "image"
            ? payload.caption
              ? `📷 ${payload.caption}`
              : "📷"
            : payload.type === "audio"
              ? "🎤"
              : payload.type === "video"
                ? "🎬"
                : payload.type === "story"
                  ? `📖 ${payload.storyTitle || text}`
                  : payload.type === "teaser"
                    ? "✨"
                    : payload.type === "quote"
                      ? `❝ ${payload.quoteText || text}`
                      : text;

        const myName = profile?.name || user.displayName || "";
        const myPic = profile?.profilePic || user.photoURL || "";
        const myVerified = Boolean(
          (profile as unknown as Record<string, unknown> | null)?.isVerified === true
        );

        const batch = writeBatch(db);
        batch.set(msgRef, {
          senderId: user.uid,
          receiverId: activeChat.otherId,
          content: text,
          type: payload.type,
          timestamp: serverTimestamp(),
          isRead: false,
          isDeleted: false,
          isEdited: false,
          reactions: [],
          reactionsMap: {},
          ...(replySnap ? { replyTo: replySnap } : {}),
          ...(payload.caption ? { caption: payload.caption } : {}),
          ...(payload.audioUrl ? { audioUrl: payload.audioUrl } : {}),
          ...(payload.audioDurationMs ? { audioDurationMs: payload.audioDurationMs } : {}),
          ...(payload.waveform?.length ? { waveform: payload.waveform } : {}),
          ...(payload.storyId ? { storyId: payload.storyId } : {}),
          ...(payload.storyTitle ? { storyTitle: payload.storyTitle } : {}),
          ...(payload.storyCover ? { storyCover: payload.storyCover } : {}),
          ...(payload.storyAuthor ? { storyAuthor: payload.storyAuthor } : {}),
          ...(payload.teaserId ? { teaserId: payload.teaserId } : {}),
          ...(payload.quoteText ? { quoteText: payload.quoteText } : {}),
        });
        batch.set(
          doc(db, "chats", activeChat.chatId),
          {
            lastMessage: preview,
            lastMessageType: payload.type,
            lastMessageTimestamp: serverTimestamp(),
            lastSenderId: user.uid,
            participants: [user.uid, activeChat.otherId],
            unreadCounts: {
              [activeChat.otherId]: increment(1),
              [user.uid]: 0,
            },
            participantsMeta: {
              [user.uid]: { name: myName, pic: myPic },
              [activeChat.otherId]: {
                name: activeChat.otherName,
                pic: activeChat.otherPic,
              },
            },
            participantInfo: {
              [user.uid]: { name: myName, profilePic: myPic, isVerified: myVerified },
              [activeChat.otherId]: {
                name: activeChat.otherName,
                profilePic: activeChat.otherPic,
                isVerified: activeChat.otherVerified,
              },
            },
            archivedBy: arrayRemove(user.uid, activeChat.otherId),
            ...(isPendingRequest(activeChat)
              ? {
                  requestStatus: "accepted",
                  status: "accepted",
                  rejectedBy: arrayRemove(user.uid),
                }
              : {}),
          },
          { merge: true }
        );
        await batch.commit();
      } else if (!isDmMode && activeChannel) {
        // Broadcast room check
        const isClubAdmin =
          activeChannel.ownerId === user.uid || activeClubRole === "admin";
        if (activeClubRoom?.type === "broadcast" && !isClubAdmin) {
          showToast(t("broadcastChannel", "Only admins can post in this room."));
          return;
        }
        // Slow mode + 2s default flood cooldown
        const effectiveCooldownMs =
          Math.max(2, activeChannel.slowModeSeconds || 0) * 1000;
        const elapsedMs = Date.now() - lastClubMsgSentAtMs;
        if (elapsedMs < effectiveCooldownMs) {
          showToast(
            t("clubV2FloodCooldown", "Please wait 2 seconds between messages.")
          );
          return;
        }
        // 13-17 Child Safety shield in Book Clubs
        const rawProfile = profile as unknown as Record<string, unknown> | null;
        const isMinorAccount =
          rawProfile?.ageGroup === "minor" ||
          rawProfile?.isMinor === true ||
          (typeof rawProfile?.age === "number" &&
            rawProfile.age >= 13 &&
            rawProfile.age < 18);
        if (isMinorAccount && MINOR_UNSAFE_CONTACT_RE.test(text)) {
          showToast(
            t(
              "clubV2MinorLinkBlocked",
              "For your safety, external links and phone numbers are blocked in club chat."
            )
          );
          return;
        }

        if (!joinedChannelIds.has(activeChannel.id)) {
          await joinChannel(activeChannel);
        }
        const replySnap = replyTo;
        setReplyTo(null);
        if (payload.type === "text") setDraft("");
        const targetCol = activeClubRoom
          ? collection(db, "channels", activeChannel.id, "rooms", activeClubRoom.id, "messages")
          : collection(db, "channels", activeChannel.id, "messages");
        const safeText = text.slice(0, 1500);
        await addDoc(targetCol, {
          senderId: user.uid,
          senderName: profile?.name || user.displayName || t("webMemberDefault", "Member"),
          senderImage: profile?.profilePic || user.photoURL || "",
          content: safeText,
          type: payload.type,
          timestamp: serverTimestamp(),
          reactionsMap: {},
          isPinned: false,
          ...(replySnap ? { replyTo: replySnap } : {}),
        });
        lastClubMsgSentAtMs = Date.now();
      }
    } catch {
      if (createdOptimisticId) {
        setOptimisticMsgs((prev) =>
          prev.map((m) =>
            m.id === createdOptimisticId ? { ...m, localStatus: "failed" } : m
          )
        );
      }
      showToast(t("webOperationErrorRetry", "An error occurred. Please try again."));
    } finally {
      setSending(false);
    }
  };

  const retryFailedMessage = async (failedMsg: MessageItem) => {
    setOptimisticMsgs((prev) => prev.filter((m) => m.id !== failedMsg.id));
    const retryPayload: MessagePayload = failedMsg.retryPayload ?? {
      content: failedMsg.content,
      type: failedMsg.type,
      caption: failedMsg.caption,
      audioUrl: failedMsg.audioUrl,
      audioDurationMs: failedMsg.audioDurationMs,
      waveform: failedMsg.waveform,
      storyId: failedMsg.storyId,
      storyTitle: failedMsg.storyTitle,
      storyCover: failedMsg.storyCover,
      storyAuthor: failedMsg.storyAuthor,
      teaserId: failedMsg.teaserId,
      quoteText: failedMsg.quoteText,
    };
    await dispatchMessage(retryPayload, failedMsg.replyTo ?? null);
  };

  // Multi-emoji reaction toggle (works on BOTH DMs & Channels!)
  const toggleEmojiReaction = async (m: MessageItem, emoji: string) => {
    if (!user || m.isDeleted) return;
    const isMineEmoji = m.reactionsMap[user.uid] === emoji;
    const colRef =
      isDmMode && activeChatId
        ? doc(db, "chats", activeChatId, "messages", m.id)
        : activeChannel
          ? activeClubRoom
            ? doc(db, "channels", activeChannel.id, "rooms", activeClubRoom.id, "messages", m.id)
            : doc(db, "channels", activeChannel.id, "messages", m.id)
          : null;
    if (!colRef) return;

    try {
      if (isMineEmoji) {
        await updateDoc(colRef, {
          [`reactionsMap.${user.uid}`]: deleteField(),
          ...(isDmMode ? { reactions: arrayRemove(user.uid) } : {}),
        });
      } else {
        await updateDoc(colRef, {
          [`reactionsMap.${user.uid}`]: emoji,
          ...(isDmMode
            ? {
                reactions:
                  emoji === "❤️" ? arrayUnion(user.uid) : arrayRemove(user.uid),
              }
            : {}),
        });
      }
    } catch {}
  };

  const deleteForMe = async (m: MessageItem) => {
    if (!user || !isDmMode || !activeChatId) return;
    await updateDoc(doc(db, "chats", activeChatId, "messages", m.id), {
      deletedFor: arrayUnion(user.uid),
    }).catch(() => {});
  };

  const deleteForEveryone = async (m: MessageItem) => {
    if (!user || m.senderId !== user.uid) return;
    if (isDmMode && activeChatId) {
      await updateDoc(doc(db, "chats", activeChatId, "messages", m.id), {
        isDeleted: true,
        content: t("messageDeleted", "This message was deleted"),
        type: "text",
        caption: null,
        audioUrl: null,
      }).catch(() => {});
    }
  };

  // Photo with Caption flow
  const handleSelectPhoto = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file) return;
    setPhotoPending({ file, previewUrl: URL.createObjectURL(file) });
    setPhotoCaption("");
    setAttachMenuOpen(false);
  };

  const confirmSendPhoto = async () => {
    if (!photoPending || !user) return;
    setUploading(true);
    try {
      const folder =
        isDmMode && activeChatId
          ? activeChatId
          : activeChannel
            ? `channel_${activeChannel.id}`
            : user.uid;
      const url = await uploadCompressedWebImage({
        file: photoPending.file,
        storagePath: `chat_images/${folder}/${user.uid}_${Date.now()}.jpg`,
        preset: "post",
      });
      URL.revokeObjectURL(photoPending.previewUrl);
      const cap = photoCaption.trim();
      setPhotoPending(null);
      setPhotoCaption("");
      await dispatchMessage({
        content: url,
        type: "image",
        caption: cap || undefined,
      });
    } finally {
      setUploading(false);
    }
  };

  // Cleanup audio analyzer resources safely
  const cleanupVoiceMeter = () => {
    if (ampTimerRef.current) {
      clearInterval(ampTimerRef.current);
      ampTimerRef.current = null;
    }
    if (audioCtxRef.current) {
      audioCtxRef.current.close().catch(() => {});
      audioCtxRef.current = null;
    }
  };

  const downsampleWaveform = (samples: number[], targetCount = 26): number[] => {
    if (samples.length === 0) {
      return Array.from({ length: targetCount }, () => 0.15);
    }
    if (samples.length <= targetCount) {
      return samples.map((v) => Number(Math.min(1, Math.max(0.1, v)).toFixed(2)));
    }
    const step = samples.length / targetCount;
    return Array.from({ length: targetCount }, (_, i) => {
      const start = Math.floor(i * step);
      const end = Math.min(samples.length, Math.max(start + 1, Math.floor((i + 1) * step)));
      let peak = 0.1;
      for (let j = start; j < end; j++) {
        if (samples[j] > peak) peak = samples[j];
      }
      return Number(Math.min(1, Math.max(0.1, peak)).toFixed(2));
    });
  };

  // Web Voice Recording (MediaRecorder + REAL live AudioContext AnalyserNode waveform -> Firebase Storage `chat_audio/`)
  const startVoiceRecording = async () => {
    if (!user || !isDmMode || !activeChatId || dmRestriction || isRecording) return;
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      const mimeType = MediaRecorder.isTypeSupported("audio/webm;codecs=opus")
        ? "audio/webm;codecs=opus"
        : MediaRecorder.isTypeSupported("audio/mp4")
          ? "audio/mp4"
          : "";
      const recorder = new MediaRecorder(
        stream,
        mimeType ? { mimeType } : undefined
      );
      audioChunksRef.current = [];
      recordedWaveformRef.current = [];
      setLiveAmplitudes([]);
      recCancelledRef.current = false;
      const startedAt = Date.now();

      // Attach real AudioContext + AnalyserNode for live microphone amplitude metering
      try {
        const AudioCtxCtor =
          window.AudioContext ||
          (window as unknown as { webkitAudioContext?: typeof AudioContext })
            .webkitAudioContext;
        if (AudioCtxCtor) {
          const ctx = new AudioCtxCtor();
          const source = ctx.createMediaStreamSource(stream);
          const analyser = ctx.createAnalyser();
          analyser.fftSize = 256;
          analyser.smoothingTimeConstant = 0.55;
          source.connect(analyser);
          audioCtxRef.current = ctx;

          const timeDomainBuf = new Uint8Array(analyser.fftSize);
          ampTimerRef.current = setInterval(() => {
            analyser.getByteTimeDomainData(timeDomainBuf);
            let sumSq = 0;
            for (let i = 0; i < timeDomainBuf.length; i++) {
              const centered = (timeDomainBuf[i] - 128) / 128;
              sumSq += centered * centered;
            }
            const rms = Math.sqrt(sumSq / timeDomainBuf.length);
            const norm = Number(Math.min(1, Math.max(0.1, rms * 3.8 + 0.1)).toFixed(2));
            recordedWaveformRef.current.push(norm);
            if (recordedWaveformRef.current.length > 512) {
              recordedWaveformRef.current.shift();
            }
            setLiveAmplitudes((prev) => {
              const next = [...prev, norm];
              return next.length > 24 ? next.slice(next.length - 24) : next;
            });
          }, 120);
        }
      } catch {
        // Continue recording cleanly even if Web Audio API is restricted
      }

      recorder.ondataavailable = (ev) => {
        if (ev.data.size > 0) audioChunksRef.current.push(ev.data);
      };
      recorder.onstop = async () => {
        cleanupVoiceMeter();
        stream.getTracks().forEach((tr) => tr.stop());
        const capturedWave = downsampleWaveform(recordedWaveformRef.current, 26);
        recordedWaveformRef.current = [];
        setLiveAmplitudes([]);
        if (recCancelledRef.current || audioChunksRef.current.length === 0) return;
        const durationMs = Math.max(1000, Date.now() - startedAt);
        const type = mimeType || "audio/webm";
        const ext = type.includes("mp4") ? "m4a" : "webm";
        const blob = new Blob(audioChunksRef.current, { type });
        setUploading(true);
        try {
          const storage = getStorage(firebaseApp);
          const sRef = storageRef(
            storage,
            `chat_audio/${activeChatId}/${user.uid}_${Date.now()}.${ext}`
          );
          await uploadBytes(sRef, blob, { contentType: type });
          const audioUrl = await getDownloadURL(sRef);
          await dispatchMessage({
            content: audioUrl,
            type: "audio",
            audioUrl,
            audioDurationMs: durationMs,
            waveform: capturedWave,
          });
        } finally {
          setUploading(false);
        }
      };

      mediaRecorderRef.current = recorder;
      recorder.start();
      setIsRecording(true);
      setRecSeconds(0);
      recTimerRef.current = setInterval(() => {
        setRecSeconds((s) => {
          if (s >= 179) {
            stopAndSendVoice();
            return s;
          }
          return s + 1;
        });
      }, 1000);
    } catch {
      cleanupVoiceMeter();
      showToast(
        t(
          "chatV2VoicePermissionDenied",
          "Microphone permission is required for voice messages."
        )
      );
    }
  };

  const cancelVoiceRecording = () => {
    recCancelledRef.current = true;
    if (recTimerRef.current) clearInterval(recTimerRef.current);
    cleanupVoiceMeter();
    mediaRecorderRef.current?.stop();
    setIsRecording(false);
    setRecSeconds(0);
    setLiveAmplitudes([]);
  };

  const stopAndSendVoice = () => {
    recCancelledRef.current = false;
    if (recTimerRef.current) clearInterval(recTimerRef.current);
    cleanupVoiceMeter();
    mediaRecorderRef.current?.stop();
    setIsRecording(false);
    setRecSeconds(0);
  };

  // Story Picker loader (Discover + My Library tabs + search)
  const loadLibraryStories = async () => {
    if (!user || libraryStoriesLoaded || loadingLibraryStories) return;
    setLoadingLibraryStories(true);
    try {
      const snap = await getDocs(
        query(collection(db, "users", user.uid, "library"), limit(40))
      );
      let hydrations = 0;
      const resolved = await Promise.all(
        snap.docs.map(async (libDoc) => {
          const d = libDoc.data() as Record<string, unknown>;
          const storyId = String(d.storyId || libDoc.id);
          let title = String(d.title || "").trim();
          let authorName = String(d.authorName || "").trim();
          let cover = String(d.coverUrl || d.coverImage || d.imageUrl || "").trim();

          if (!title && hydrations < 15) {
            hydrations++;
            try {
              const sSnap = await getDoc(doc(db, "stories", storyId));
              if (sSnap.exists()) {
                const sd = sSnap.data() as Record<string, unknown>;
                if (sd.isPublished === false) return null;
                title = String(sd.title || "").trim();
                authorName = String(sd.authorName || "").trim();
                cover = String(sd.coverImage || sd.imageUrl || sd.coverUrl || "").trim();
              }
            } catch {}
          }
          if (!title) return null;
          return { id: storyId, title, authorName, cover } as StoryPickerItem;
        })
      );
      setLibraryStoriesPool(
        resolved.filter((x): x is StoryPickerItem => Boolean(x))
      );
      setLibraryStoriesLoaded(true);
    } catch {
      // ignore
    } finally {
      setLoadingLibraryStories(false);
    }
  };

  const openStoryPicker = async () => {
    setAttachMenuOpen(false);
    setStoryPickerQuery("");
    setStoryPickerTab("discover");
    setStoryModalOpen(true);
    if (storiesPool.length > 0) return;
    try {
      const snap = await getDocs(
        query(
          collection(db, "stories"),
          where("isPublished", "==", true),
          orderBy("reads", "desc"),
          limit(30)
        )
      );
      setStoriesPool(
        snap.docs.map((d) => ({
          id: d.id,
          title: String(d.data().title || ""),
          authorName: String(d.data().authorName || ""),
          cover: String(d.data().coverImage || d.data().imageUrl || ""),
        }))
      );
    } catch {}
  };

  // Chat management helpers
  const toggleChatFlag = async (
    chatId: string,
    field: "pinnedBy" | "mutedBy" | "archivedBy",
    currentlySet: boolean
  ) => {
    if (!user) return;
    await updateDoc(doc(db, "chats", chatId), {
      [field]: currentlySet ? arrayRemove(user.uid) : arrayUnion(user.uid),
    }).catch(() => {});
  };

  const confirmDeleteChatForMe = async () => {
    if (!user || !deleteChatTarget) return;
    const target = deleteChatTarget;
    setDeleteChatTarget(null);
    await updateDoc(doc(db, "chats", target.chatId), {
      [`deletedAtMap.${user.uid}`]: serverTimestamp(),
      [`unreadCounts.${user.uid}`]: 0,
      pinnedBy: arrayRemove(user.uid),
      archivedBy: arrayRemove(user.uid),
    }).catch(() => {});
    if (activeChatId === target.chatId) {
      setActiveChatId(null);
      setShowInfoDrawer(false);
    }
  };

  const acceptRequest = async (chatId: string) => {
    if (!user) return;
    await updateDoc(doc(db, "chats", chatId), {
      requestStatus: "accepted",
      status: "accepted",
      rejectedBy: arrayRemove(user.uid),
    }).catch(() => {});
    await markChatRead(chatId);
    setTab("primary");
  };

  const rejectRequest = async (chatId: string) => {
    if (!user) return;
    await updateDoc(doc(db, "chats", chatId), {
      status: "rejected",
      rejectedBy: arrayUnion(user.uid),
      [`deletedAtMap.${user.uid}`]: serverTimestamp(),
      [`unreadCounts.${user.uid}`]: 0,
      archivedBy: arrayRemove(user.uid),
      pinnedBy: arrayRemove(user.uid),
    }).catch(() => {});
    if (activeChatId === chatId) {
      setActiveChatId(null);
      setShowInfoDrawer(false);
    }
  };

  const toggleBlockActiveUser = async () => {
    if (!user || !activeChat) return;
    const ref = doc(db, "users", user.uid, "blocked_users", activeChat.otherId);
    dmAccessCacheRef.current.delete(`${user.uid}::${activeChat.otherId}`);
    if (isBlockedByMe) {
      const batch = writeBatch(db);
      batch.delete(ref);
      await batch.commit().catch(() => {});
      setIsBlockedByMe(false);
      setDmRestriction(null);
      showToast(t("userUnblocked", "User unblocked"));
    } else {
      await setDoc(ref, {
        userId: activeChat.otherId,
        name: activeChat.otherName,
        profilePic: activeChat.otherPic,
        blockedAt: serverTimestamp(),
      }).catch(() => {});
      setIsBlockedByMe(true);
      setDmRestriction("blocked");
      showToast(t("userBlocked", "User blocked"));
    }
  };

  const submitReportActiveUser = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !activeChat || !reportReason.trim()) return;
    const reasonText = reportReason.trim();
    setReportModalOpen(false);
    setReportReason("");
    await addDoc(collection(db, "reports"), {
      reporterId: user.uid,
      reportedUserId: activeChat.otherId,
      targetType: "user",
      reason: reasonText,
      status: "pending",
      createdAt: serverTimestamp(),
    }).catch(() => {});
    showToast(t("reportSent", "Report submitted"));
  };

  const joinChannel = async (ch: ChannelItem) => {
    if (!user) return;
    const batch = writeBatch(db);
    batch.set(doc(db, "channels", ch.id, "members", user.uid), {
      userId: user.uid,
      role: "member",
      joinedAt: serverTimestamp(),
    });
    batch.set(doc(db, "users", user.uid, "myChannels", ch.id), {
      channelId: ch.id,
      joinedAt: serverTimestamp(),
    });
    batch.update(doc(db, "channels", ch.id), { membersCount: increment(1) });
    await batch.commit().catch(() => {});
    setJoinedChannelIds((prev) => new Set(prev).add(ch.id));
  };

  const handleCreateChannel = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !chName.trim()) return;
    const newRef = doc(collection(db, "channels"));
    let imgUrl = "";
    if (chImgFile) {
      imgUrl = await uploadCompressedWebImage({
        file: chImgFile,
        storagePath: `channel_images/${user.uid}_${Date.now()}.jpg`,
        preset: "avatar",
      });
    }
    const batch = writeBatch(db);
    batch.set(newRef, {
      id: newRef.id,
      name: chName.trim().slice(0, 80),
      description: chDesc.trim().slice(0, 500),
      imageUrl: imgUrl,
      ownerId: user.uid,
      createdAt: serverTimestamp(),
      membersCount: 1,
      type: "general",
      category: chCategory || "general",
    });
    batch.set(doc(db, "channels", newRef.id, "members", user.uid), {
      userId: user.uid,
      role: "admin",
      joinedAt: serverTimestamp(),
    });
    batch.set(doc(db, "users", user.uid, "myChannels", newRef.id), {
      channelId: newRef.id,
      joinedAt: serverTimestamp(),
    });
    await batch.commit();
    setChName("");
    setChDesc("");
    setChCategory("general");
    setChImgFile(null);
    setCreateChOpen(false);
    setJoinedChannelIds((prev) => new Set(prev).add(newRef.id));
    await refreshBookClubs();
  };

  const jumpToMessage = useCallback((id: string) => {
    const el = document.getElementById(`msg-${id}`);
    if (el) {
      el.scrollIntoView({ behavior: "smooth", block: "center" });
      setHighlightedId(id);
      setTimeout(() => setHighlightedId((prev) => (prev === id ? null : prev)), 1600);
    }
  }, []);

  // Auto-jump to newest matching message when in-chat search query changes
  useEffect(() => {
    if (!inChatSearch.trim() || searchMatchIds.length === 0) {
      setSearchMatchIdx(0);
      return;
    }
    const lastIdx = searchMatchIds.length - 1;
    setSearchMatchIdx(lastIdx);
    jumpToMessage(searchMatchIds[lastIdx]);
  }, [inChatSearch, searchMatchIds, jumpToMessage]);

  const stepSearchMatch = (delta: number) => {
    if (searchMatchIds.length === 0) return;
    const nextIdx =
      (searchMatchIdx + delta + searchMatchIds.length) % searchMatchIds.length;
    setSearchMatchIdx(nextIdx);
    jumpToMessage(searchMatchIds[nextIdx]);
  };

  // Cleanup voice audio analyzer on unmount
  useEffect(() => {
    return () => {
      if (recTimerRef.current) clearInterval(recTimerRef.current);
      if (ampTimerRef.current) clearInterval(ampTimerRef.current);
      if (audioCtxRef.current) {
        audioCtxRef.current.close().catch(() => {});
      }
    };
  }, []);

  const downloadLightboxImage = async (url: string) => {
    try {
      const res = await fetch(url);
      const blob = await res.blob();
      const objUrl = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = objUrl;
      a.download = `codex-chat-${Date.now()}.jpg`;
      document.body.appendChild(a);
      a.click();
      a.remove();
      setTimeout(() => URL.revokeObjectURL(objUrl), 2500);
    } catch {
      window.open(url, "_blank", "noopener,noreferrer");
    }
  };

  // Filtered inbox lists + badge counts
  const primaryUnreadTotal = useMemo(
    () =>
      chats
        .filter((c) => !c.isArchived && !isPendingRequest(c))
        .reduce((acc, c) => acc + c.unreadCount, 0),
    [chats, isPendingRequest]
  );
  const requestsCount = useMemo(
    () => chats.filter((c) => !c.isArchived && isPendingRequest(c)).length,
    [chats, isPendingRequest]
  );
  const archivedCount = useMemo(
    () => chats.filter((c) => c.isArchived).length,
    [chats]
  );

  const visibleChats = useMemo(() => {
    const needle = inboxSearch.trim().toLowerCase();
    const list = chats.filter((c) => {
      const req = isPendingRequest(c);
      if (tab === "requests") return req && !c.isArchived;
      if (req) return false;
      if (inboxFilter === "archived") return c.isArchived;
      if (c.isArchived) return false;
      if (inboxFilter === "unread" && c.unreadCount <= 0) return false;
      if (needle) {
        return (
          c.otherName.toLowerCase().includes(needle) ||
          c.lastMessage.toLowerCase().includes(needle)
        );
      }
      return true;
    });
    return [...list].sort((a, b) => {
      if (a.isPinned !== b.isPinned) return a.isPinned ? -1 : 1;
      return b.lastTimestampMs - a.lastTimestampMs;
    });
  }, [chats, tab, inboxFilter, inboxSearch, isPendingRequest]);

  const sharedMediaItems = useMemo(
    () =>
      chronologicalMessages.filter(
        (m) =>
          !m.isDeleted &&
          (m.type === "image" ||
            m.type === "story" ||
            m.type === "quote" ||
            m.type === "teaser")
      ),
    [chronologicalMessages]
  );

  const filteredPickerStories = useMemo(() => {
    const pool = storyPickerTab === "library" ? libraryStoriesPool : storiesPool;
    const q = storyPickerQuery.trim().toLowerCase();
    if (!q) return pool;
    return pool.filter(
      (st) =>
        st.title.toLowerCase().includes(q) ||
        st.authorName.toLowerCase().includes(q)
    );
  }, [storyPickerTab, libraryStoriesPool, storiesPool, storyPickerQuery]);

  const formatTimeShort = (ms: number) => {
    if (!ms) return "";
    return new Date(ms).toLocaleTimeString(intlLocale, {
      hour: "2-digit",
      minute: "2-digit",
    });
  };

  const formatDateHeader = (ms: number) => {
    const now = Date.now();
    if (sameDay(ms, now)) return t("today", "Today");
    if (sameDay(ms, now - 86400000)) return t("yesterday", "Yesterday");
    return new Date(ms).toLocaleDateString(intlLocale, {
      day: "numeric",
      month: "long",
      year: "numeric",
    });
  };

  const hasActiveThread = Boolean(
    (isDmMode && activeChat) || (!isDmMode && activeChannel)
  );

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <MessageCircle className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("messages", "Messages")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webMessagesLoginPrompt",
              "Sign in to chat with readers and writers and join channels."
            )}
          </p>
          <Link
            prefetch={false}
            href="/login?next=%2Fmessages"
            className="folio-btn folio-btn-coral"
          >
            {t("login", "Login")}
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1440px] px-2 sm:px-5 py-3 sm:py-5">
      {toastMsg && (
        <div className="fixed bottom-6 left-1/2 -translate-x-1/2 z-50 rounded-full bg-ink-primary text-canvas px-4 py-2 text-xs font-semibold shadow-lg">
          {toastMsg}
        </div>
      )}

      <div className="folio-bento overflow-hidden flex h-[calc(100vh-118px)] min-h-[620px]">
        {/* LEFT PANE: Modern Instagram/WhatsApp Inbox */}
        <aside
          className={`${
            hasActiveThread ? "hidden md:flex" : "flex"
          } w-full md:w-[320px] lg:w-[340px] shrink-0 border-r border-border-subtle flex-col bg-card`}
        >
          {/* Tabs: Primary · Requests · Channels */}
          <div className="p-3.5 border-b border-border-subtle space-y-2.5">
            <div className="grid grid-cols-3 gap-1 p-1 rounded-[12px] bg-canvas border border-border-subtle">
              {(
                [
                  {
                    id: "primary" as const,
                    label: t("chatV2PrimaryTab", "Primary"),
                    badge: primaryUnreadTotal,
                  },
                  {
                    id: "requests" as const,
                    label: t("chatV2RequestsTab", "Requests"),
                    badge: requestsCount,
                  },
                  {
                    id: "channels" as const,
                    label: t("channels", "Channels"),
                    badge: 0,
                  },
                ]
              ).map((item) => (
                <button
                  key={item.id}
                  type="button"
                  onClick={() => setTab(item.id)}
                  className={`py-1.5 px-1.5 rounded-[9px] text-[11px] font-bold flex items-center justify-center gap-1 transition-colors cursor-pointer ${
                    tab === item.id
                      ? "bg-[var(--signal-coral)] text-white"
                      : "text-ink-secondary hover:text-ink-primary"
                  }`}
                >
                  <span className="truncate">{item.label}</span>
                  {item.badge > 0 && (
                    <span
                      className={`folio-mono text-[9.5px] px-1.5 py-0.2 rounded-full ${
                        tab === item.id
                          ? "bg-white/25 text-white"
                          : "bg-[var(--signal-coral)] text-white"
                      }`}
                    >
                      {item.badge > 99 ? "99+" : item.badge}
                    </span>
                  )}
                </button>
              ))}
            </div>

            {isDmMode ? (
              <>
                <div className="relative">
                  <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
                  <input
                    type="search"
                    value={inboxSearch}
                    onChange={(e) => setInboxSearch(e.target.value)}
                    placeholder={t("chatV2SearchChatsHint", "Search chats or people...")}
                    className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-xs focus:border-coral focus:outline-none"
                  />
                </div>
                {tab === "primary" && (
                  <div className="flex items-center gap-1.5">
                    {(
                      [
                        { id: "all" as const, label: t("all", "All") },
                        {
                          id: "unread" as const,
                          label: t("chatV2UnreadFilter", "Unread"),
                        },
                        ...(archivedCount > 0 || inboxFilter === "archived"
                          ? [
                              {
                                id: "archived" as const,
                                label: `${t("chatV2ArchivedFilter", "Archived")} (${archivedCount})`,
                              },
                            ]
                          : []),
                      ]
                    ).map((f) => (
                      <button
                        key={f.id}
                        type="button"
                        onClick={() => setInboxFilter(f.id)}
                        className={`px-2.5 py-1 rounded-[8px] text-[11px] font-semibold transition-colors cursor-pointer ${
                          inboxFilter === f.id
                            ? "bg-ink-primary text-canvas"
                            : "bg-canvas text-ink-secondary border border-border-subtle hover:border-coral"
                        }`}
                      >
                        {f.label}
                      </button>
                    ))}
                  </div>
                )}
              </>
            ) : (
              <button
                type="button"
                onClick={() => setCreateChOpen(true)}
                className="folio-btn folio-btn-coral w-full !py-2 !text-xs"
              >
                <Plus className="h-3.5 w-3.5" />
                <span>{t("createChannel", "Create New Channel")}</span>
              </button>
            )}
          </div>

          {/* Chat / Channel Rows */}
          <div className="flex-1 overflow-y-auto divide-y divide-border-subtle/60">
            {isDmMode ? (
              <>
                {userSearchResults.length > 0 && (
                  <div className="p-2 bg-[var(--signal-coral)]/5 space-y-1">
                    {userSearchResults.map((u) => (
                      <button
                        key={u.uid}
                        type="button"
                        onClick={() => startDirectChat(u)}
                        className="w-full p-2 rounded-[10px] flex items-center gap-2.5 text-left hover:bg-elevated cursor-pointer"
                      >
                        <div className="h-8 w-8 rounded-full overflow-hidden bg-elevated shrink-0 flex items-center justify-center">
                          <SafeImg
                            src={u.profilePic}
                            alt={u.name}
                            className="h-full w-full object-cover"
                            fallback={<UserIcon className="h-4 w-4 text-coral" />}
                          />
                        </div>
                        <div className="min-w-0 flex-1">
                          <div className="text-xs font-bold truncate">
                            {u.name || t("webUserDefault", "User")}
                          </div>
                          <div className="text-[10.5px] text-coral font-semibold">
                            {t("webStartChatAction", "Start Chat")}
                          </div>
                        </div>
                      </button>
                    ))}
                  </div>
                )}

                {visibleChats.length === 0 ? (
                  <div className="p-8 text-center text-xs text-ink-muted space-y-2">
                    <MessageCircle className="h-8 w-8 text-coral/50 mx-auto" />
                    <p>
                      {tab === "requests"
                        ? t("noRequests", "No message requests.")
                        : t("noMessagesYet", "No messages yet.")}
                    </p>
                  </div>
                ) : (
                  visibleChats.map((c) => {
                    const selected = activeChatId === c.chatId;
                    return (
                      <div
                        key={c.chatId}
                        className={`group relative flex items-center gap-3 p-3.5 transition-colors cursor-pointer ${
                          selected
                            ? "bg-[var(--signal-coral)]/10"
                            : "hover:bg-elevated/60"
                        }`}
                        onClick={() => setActiveChatId(c.chatId)}
                      >
                        <div className="relative shrink-0">
                          <div
                            className={`h-11 w-11 rounded-full overflow-hidden border-2 bg-elevated flex items-center justify-center ${
                              c.otherOnline
                                ? "border-emerald-500"
                                : c.unreadCount > 0
                                  ? "border-[var(--signal-coral)]"
                                  : "border-border-subtle"
                            }`}
                          >
                            <SafeImg
                              src={c.otherPic}
                              alt={c.otherName}
                              className="h-full w-full object-cover"
                              fallback={
                                <UserIcon className="h-5 w-5 text-ink-secondary" />
                              }
                            />
                          </div>
                          {c.otherOnline && (
                            <span className="absolute right-0 bottom-0 h-3 w-3 rounded-full bg-emerald-500 ring-2 ring-card" />
                          )}
                        </div>

                        <div className="min-w-0 flex-1">
                          <div className="flex items-center justify-between gap-1.5">
                            <span
                              className={`text-sm truncate ${
                                c.unreadCount > 0 ? "font-extrabold" : "font-bold"
                              }`}
                            >
                              {c.otherName || t("webUserDefault", "User")}
                            </span>
                            <div className="flex items-center gap-1 shrink-0">
                              {c.isPinned && (
                                <Pin className="h-3 w-3 text-coral" />
                              )}
                              {c.isMuted && (
                                <BellOff className="h-3 w-3 text-ink-muted" />
                              )}
                              <span
                                className={`folio-mono text-[10.5px] ${
                                  c.unreadCount > 0
                                    ? "text-coral font-bold"
                                    : "text-ink-muted"
                                }`}
                              >
                                {formatTimeShort(c.lastTimestampMs)}
                              </span>
                            </div>
                          </div>

                          <div className="mt-0.5 flex items-center justify-between gap-2">
                            <p
                              className={`text-xs truncate ${
                                c.otherIsTyping
                                  ? "text-coral font-bold"
                                  : c.unreadCount > 0
                                    ? "text-ink-primary font-semibold"
                                    : "text-ink-muted"
                              }`}
                            >
                              {c.otherIsTyping
                                ? t("typing", "typing...")
                                : `${c.lastSenderId === user?.uid ? `${t("you", "You")}: ` : ""}${resolveLastMessagePreview(
                                    c.lastMessage,
                                    c.lastMessageType
                                  )}`}
                            </p>
                            {c.unreadCount > 0 && (
                              <span
                                className={`folio-mono text-[10px] font-extrabold px-1.5 py-0.5 rounded-full text-white shrink-0 ${
                                  c.isMuted ? "bg-ink-muted" : "bg-[var(--signal-coral)]"
                                }`}
                              >
                                {c.unreadCount > 99 ? "99+" : c.unreadCount}
                              </span>
                            )}
                          </div>
                        </div>

                        {/* Quick Hover Pin / Mute / Archive / Delete buttons */}
                        <div
                          className="hidden group-hover:flex items-center gap-0.5 absolute right-2 top-2 bg-card/95 px-1 py-0.5 rounded-md border border-border-subtle shadow-sm"
                          onClick={(e) => e.stopPropagation()}
                        >
                          <button
                            type="button"
                            title={
                              c.isPinned
                                ? t("chatV2UnpinChat", "Unpin chat")
                                : t("chatV2PinChat", "Pin chat")
                            }
                            onClick={() =>
                              toggleChatFlag(c.chatId, "pinnedBy", c.isPinned)
                            }
                            className="p-1 rounded hover:bg-elevated text-ink-secondary hover:text-coral cursor-pointer"
                          >
                            {c.isPinned ? (
                              <PinOff className="h-3.5 w-3.5" />
                            ) : (
                              <Pin className="h-3.5 w-3.5" />
                            )}
                          </button>
                          <button
                            type="button"
                            title={
                              c.isMuted
                                ? t("chatV2UnmuteChat", "Unmute")
                                : t("chatV2MuteChat", "Mute")
                            }
                            onClick={() =>
                              toggleChatFlag(c.chatId, "mutedBy", c.isMuted)
                            }
                            className="p-1 rounded hover:bg-elevated text-ink-secondary hover:text-coral cursor-pointer"
                          >
                            {c.isMuted ? (
                              <Bell className="h-3.5 w-3.5" />
                            ) : (
                              <BellOff className="h-3.5 w-3.5" />
                            )}
                          </button>
                          <button
                            type="button"
                            title={
                              c.isArchived
                                ? t("chatV2UnarchiveChat", "Unarchive")
                                : t("chatV2ArchiveChat", "Archive")
                            }
                            onClick={() =>
                              toggleChatFlag(c.chatId, "archivedBy", c.isArchived)
                            }
                            className="p-1 rounded hover:bg-elevated text-ink-secondary hover:text-coral cursor-pointer"
                          >
                            <Archive className="h-3.5 w-3.5" />
                          </button>
                          <button
                            type="button"
                            title={t("deleteChatTitle", "Delete Chat")}
                            onClick={() => setDeleteChatTarget(c)}
                            className="p-1 rounded hover:bg-red-500/10 text-ink-secondary hover:text-red-500 cursor-pointer"
                          >
                            <Trash2 className="h-3.5 w-3.5" />
                          </button>
                        </div>
                      </div>
                    );
                  })
                )}
              </>
            ) : (
              <div className="divide-y divide-border-subtle/70">
                {/* Book Club Discover / Joined + Category Filters + Refresh */}
                <div className="p-2.5 space-y-2 bg-elevated/30">
                  <div className="flex items-center gap-1.5">
                    <button
                      type="button"
                      onClick={() => setClubOnlyJoined(false)}
                      className={`flex-1 rounded-full py-1 text-[11px] font-semibold cursor-pointer transition ${
                        !clubOnlyJoined
                          ? "bg-[var(--signal-coral)] text-white"
                          : "border border-border-subtle text-ink-secondary"
                      }`}
                    >
                      {t("clubV2Discover", "Discover")}
                    </button>
                    <button
                      type="button"
                      onClick={() => setClubOnlyJoined(true)}
                      className={`flex-1 rounded-full py-1 text-[11px] font-semibold cursor-pointer transition ${
                        clubOnlyJoined
                          ? "bg-[var(--signal-coral)] text-white"
                          : "border border-border-subtle text-ink-secondary"
                      }`}
                    >
                      {t("clubV2MyClubs", "Joined")} ({joinedChannelIds.size})
                    </button>
                    <button
                      type="button"
                      onClick={refreshBookClubs}
                      title={t("refresh", "Refresh")}
                      className="p-1.5 rounded-full border border-border-subtle text-ink-muted hover:text-coral cursor-pointer"
                    >
                      <RefreshCw className="h-3.5 w-3.5" />
                    </button>
                  </div>
                  <div className="flex gap-1 overflow-x-auto pb-0.5">
                    {[
                      ["all", t("clubV2CatAll", "All")],
                      ["general", t("clubV2CatGeneral", "General")],
                      ["fantasy", t("clubV2CatFantasy", "Fantasy")],
                      ["romance", t("clubV2CatRomance", "Romance")],
                      ["scifi", t("clubV2CatSciFi", "Sci-Fi")],
                      ["mystery", t("clubV2CatMystery", "Mystery")],
                      ["writers", t("clubV2CatWriters", "Writers")],
                    ].map(([cid, label]) => (
                      <button
                        key={cid}
                        type="button"
                        onClick={() => setClubCategoryFilter(cid)}
                        className={`shrink-0 rounded-full border px-2.5 py-0.5 text-[10.5px] cursor-pointer ${
                          clubCategoryFilter === cid
                            ? "border-coral bg-[var(--signal-coral)]/12 text-coral font-bold"
                            : "border-border-subtle text-ink-muted hover:text-ink-primary"
                        }`}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                </div>

                {(() => {
                  const filteredClubs = channels.filter((ch) => {
                    if (
                      clubOnlyJoined &&
                      !joinedChannelIds.has(ch.id) &&
                      ch.ownerId !== user?.uid
                    ) {
                      return false;
                    }
                    if (
                      clubCategoryFilter !== "all" &&
                      (ch.category || "general").toLowerCase() !== clubCategoryFilter
                    ) {
                      return false;
                    }
                    const q = inboxSearch.trim().toLowerCase();
                    if (!q) return true;
                    return (
                      ch.name.toLowerCase().includes(q) ||
                      ch.description.toLowerCase().includes(q) ||
                      (ch.featuredStoryTitle || "").toLowerCase().includes(q)
                    );
                  });

                  if (filteredClubs.length === 0) {
                    return (
                      <p className="p-6 text-center text-xs text-ink-muted">
                        {t("noChannels", "No book clubs yet.")}
                      </p>
                    );
                  }

                  return (
                    <>
                      {filteredClubs.map((ch) => (
                        <button
                          key={ch.id}
                          type="button"
                          onClick={() => setActiveChannel(ch)}
                          className={`w-full p-3 flex items-start gap-3 text-left transition-colors cursor-pointer ${
                            activeChannel?.id === ch.id
                              ? "bg-[var(--signal-coral)]/10"
                              : "hover:bg-elevated/60"
                          }`}
                        >
                          <div className="h-10 w-10 rounded-[10px] border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                            <SafeImg
                              src={ch.imageUrl}
                              alt={ch.name || t("channelTitle", "Book Club")}
                              className="h-full w-full object-cover"
                              fallback={<BookOpen className="h-4 w-4 text-coral" />}
                            />
                          </div>
                          <div className="min-w-0 flex-1 space-y-0.5">
                            <div className="flex items-center justify-between gap-1.5">
                              <span className="text-sm font-bold truncate">
                                {ch.name || t("channelTitle", "Book Club")}
                              </span>
                              <span className="folio-mono text-[10px] text-ink-muted shrink-0 flex items-center gap-0.5">
                                <Users className="h-2.5 w-2.5" /> {ch.membersCount}
                              </span>
                            </div>
                            {ch.featuredStoryTitle && (
                              <div className="text-[10.5px] text-coral truncate flex items-center gap-1">
                                <BookOpen className="h-2.5 w-2.5 shrink-0" />
                                <span className="truncate">{ch.featuredStoryTitle}</span>
                              </div>
                            )}
                            {ch.description && (
                              <div className="text-[11px] text-ink-muted truncate">
                                {ch.description}
                              </div>
                            )}
                          </div>
                        </button>
                      ))}
                      {clubsHasMore && (
                        <div className="p-3 text-center">
                          <button
                            type="button"
                            disabled={loadingMoreClubs}
                            onClick={loadMoreBookClubs}
                            className="text-xs font-semibold text-coral hover:underline disabled:opacity-50 cursor-pointer"
                          >
                            {loadingMoreClubs
                              ? t("loading", "Loading...")
                              : t("clubV2LoadMore", "Load more clubs")}
                          </button>
                        </div>
                      )}
                    </>
                  );
                })()}
              </div>
            )}
          </div>
        </aside>

        {/* CENTER PANE: Active Conversation */}
        <section
          className={`${
            hasActiveThread ? "flex" : "hidden md:flex"
          } flex-1 min-w-0 flex-col bg-canvas relative`}
        >
          {hasActiveThread ? (
            <>
              {/* Header */}
              <header className="px-4 py-3 border-b border-border-subtle bg-card flex items-center justify-between gap-3">
                <div className="flex items-center gap-3 min-w-0">
                  <button
                    type="button"
                    onClick={() => {
                      setActiveChatId(null);
                      setActiveChannel(null);
                      setShowInfoDrawer(false);
                    }}
                    className="md:hidden p-1.5 rounded-lg border border-border-subtle hover:bg-elevated cursor-pointer"
                    aria-label="Back"
                  >
                    <ArrowLeft className="h-4 w-4" />
                  </button>

                  {isDmMode && activeChat ? (
                    <Link
                      prefetch={false}
                      href={`/user/${activeChat.otherId}`}
                      className="flex items-center gap-2.5 min-w-0 group"
                    >
                      <div className="relative shrink-0">
                        <div className="h-10 w-10 rounded-full overflow-hidden border border-border-subtle bg-elevated flex items-center justify-center">
                          <SafeImg
                            src={activeChat.otherPic}
                            alt={activeChat.otherName}
                            className="h-full w-full object-cover"
                            fallback={<UserIcon className="h-4 w-4 text-ink-muted" />}
                          />
                        </div>
                        {activeChat.otherOnline && (
                          <span className="absolute right-0 bottom-0 h-2.5 w-2.5 rounded-full bg-emerald-500 ring-2 ring-card" />
                        )}
                      </div>
                      <div className="min-w-0">
                        <h2 className="folio-display text-base font-bold truncate group-hover:text-coral transition-colors">
                          {activeChat.otherName || t("webUserDefault", "User")}
                        </h2>
                        <div className="folio-mono text-[10.5px] font-semibold">
                          {activeChat.otherIsTyping ? (
                            <span className="text-coral">
                              {t("typing", "typing...")}
                            </span>
                          ) : activeChat.otherOnline ? (
                            <span className="text-emerald-500">
                              {t("chatV2Online", "Active now")}
                            </span>
                          ) : null}
                        </div>
                      </div>
                    </Link>
                  ) : (
                    <div className="min-w-0">
                      <h2 className="folio-display text-base font-bold truncate">
                        # {activeChannel?.name || t("webChannelDefault", "Channel")}
                      </h2>
                      {activeChannel?.description && (
                        <p className="text-xs text-ink-secondary truncate">
                          {activeChannel.description}
                        </p>
                      )}
                    </div>
                  )}
                </div>

                <div className="flex items-center gap-1.5 shrink-0">
                  {!isDmMode &&
                    activeChannel &&
                    !joinedChannelIds.has(activeChannel.id) && (
                      <button
                        type="button"
                        onClick={() => joinChannel(activeChannel)}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                      >
                        {t("joinChannel", "Join Channel")}
                      </button>
                    )}
                  <button
                    type="button"
                    onClick={() => {
                      setInChatSearchOpen((v) => !v);
                      if (inChatSearchOpen) setInChatSearch("");
                    }}
                    className={`p-2 rounded-[10px] border transition-colors cursor-pointer ${
                      inChatSearchOpen
                        ? "border-coral text-coral bg-[var(--signal-coral)]/10"
                        : "border-border-subtle text-ink-secondary hover:text-ink-primary"
                    }`}
                    title={t("chatV2SearchInChatHint", "Search in conversation...")}
                  >
                    <Search className="h-4 w-4" />
                  </button>
                  <button
                    type="button"
                    onClick={() => setShowInfoDrawer((v) => !v)}
                    className={`p-2 rounded-[10px] border transition-colors cursor-pointer ${
                      showInfoDrawer
                        ? "border-coral text-coral bg-[var(--signal-coral)]/10"
                        : "border-border-subtle text-ink-secondary hover:text-ink-primary"
                    }`}
                    title={
                      isDmMode
                        ? t("chatV2ChatInfo", "Chat Info")
                        : t("clubV2RoomsTitle", "Rooms & Club Info")
                    }
                  >
                    <Info className="h-4 w-4" />
                  </button>
                </div>
              </header>

              {/* Book Club Rooms Strip + Featured Book Banner */}
              {!isDmMode && activeChannel && (
                <div className="border-b border-border-subtle bg-card/70 px-4 py-2 space-y-2">
                  <div className="flex items-center gap-1.5 overflow-x-auto">
                    <button
                      type="button"
                      onClick={() => setActiveClubRoom(null)}
                      className={`shrink-0 inline-flex items-center gap-1 rounded-full px-2.5 py-0.5 text-[11px] font-semibold cursor-pointer ${
                        activeClubRoom === null
                          ? "bg-[var(--signal-coral)]/14 text-coral border border-coral/40"
                          : "border border-border-subtle text-ink-secondary hover:text-ink-primary"
                      }`}
                    >
                      <Hash className="h-3 w-3" />
                      <span>{t("clubV2RoomGeneral", "general")}</span>
                    </button>
                    {clubRooms.map((rm) => (
                      <button
                        key={rm.id}
                        type="button"
                        onClick={() => setActiveClubRoom(rm)}
                        className={`shrink-0 inline-flex items-center gap-1 rounded-full px-2.5 py-0.5 text-[11px] font-semibold cursor-pointer ${
                          activeClubRoom?.id === rm.id
                            ? "bg-[var(--signal-coral)]/14 text-coral border border-coral/40"
                            : "border border-border-subtle text-ink-secondary hover:text-ink-primary"
                        }`}
                      >
                        <Hash className="h-3 w-3" />
                        <span>{rm.name}</span>
                      </button>
                    ))}
                  </div>

                  {activeChannel.featuredStoryId && activeChannel.featuredStoryTitle && (
                    <Link
                      prefetch={false}
                      href={`/story/${activeChannel.featuredStoryId}`}
                      className="flex items-center gap-2.5 rounded-xl border border-coral/30 bg-[var(--signal-coral)]/[0.06] px-3 py-1.5 hover:bg-[var(--signal-coral)]/[0.1] transition"
                    >
                      <BookOpen className="h-3.5 w-3.5 text-coral shrink-0" />
                      <span className="folio-mono text-[10px] font-bold uppercase text-coral shrink-0">
                        {t("clubV2CurrentBook", "Currently Reading")}:
                      </span>
                      <span className="text-xs font-bold truncate text-ink-primary">
                        {activeChannel.featuredStoryTitle}
                      </span>
                    </Link>
                  )}
                </div>
              )}

              {/* In-chat Search Bar with Match Counter (1/4) & Next/Prev Jump */}
              {inChatSearchOpen && (
                <div className="px-4 py-2 border-b border-border-subtle bg-card/80 flex items-center gap-2">
                  <Search className="h-4 w-4 text-ink-muted shrink-0" />
                  <input
                    type="search"
                    autoFocus
                    value={inChatSearch}
                    onChange={(e) => setInChatSearch(e.target.value)}
                    onKeyDown={(e) => {
                      if (e.key === "Enter") {
                        e.preventDefault();
                        stepSearchMatch(e.shiftKey ? -1 : 1);
                      }
                    }}
                    placeholder={t("chatV2SearchInChatHint", "Search in conversation...")}
                    className="flex-1 bg-transparent text-xs focus:outline-none"
                  />
                  {inChatSearch.trim() && (
                    <div className="flex items-center gap-1 shrink-0">
                      <span
                        className={`folio-mono text-[11px] font-bold px-1.5 ${
                          searchMatchIds.length > 0 ? "text-coral" : "text-ink-muted"
                        }`}
                      >
                        {searchMatchIds.length > 0
                          ? `${Math.min(searchMatchIdx, searchMatchIds.length - 1) + 1}/${searchMatchIds.length}`
                          : "0/0"}
                      </span>
                      <button
                        type="button"
                        disabled={searchMatchIds.length === 0}
                        onClick={() => stepSearchMatch(-1)}
                        className="p-1 rounded border border-border-subtle text-ink-secondary hover:text-coral disabled:opacity-40 cursor-pointer"
                        aria-label="Previous match"
                      >
                        <ChevronUp className="h-3.5 w-3.5" />
                      </button>
                      <button
                        type="button"
                        disabled={searchMatchIds.length === 0}
                        onClick={() => stepSearchMatch(1)}
                        className="p-1 rounded border border-border-subtle text-ink-secondary hover:text-coral disabled:opacity-40 cursor-pointer"
                        aria-label="Next match"
                      >
                        <ChevronDown className="h-3.5 w-3.5" />
                      </button>
                    </div>
                  )}
                  <button
                    type="button"
                    onClick={() => {
                      setInChatSearch("");
                      setSearchMatchIdx(0);
                      setInChatSearchOpen(false);
                    }}
                    className="p-1 text-ink-muted hover:text-ink-primary cursor-pointer"
                    aria-label="Close search"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              )}

              {/* Message Request Banner */}
              {isDmMode && activeChat && isPendingRequest(activeChat) && (
                <div className="px-4 py-3 bg-[var(--signal-coral)]/10 border-b border-coral/30 flex flex-wrap items-center justify-between gap-3">
                  <div className="min-w-0">
                    <div className="text-xs font-extrabold text-ink-primary">
                      {t("chatV2RequestBannerTitle", "Message Request")}
                    </div>
                    <p className="text-[11.5px] text-ink-secondary">
                      {t(
                        "chatV2RequestBannerDesc",
                        "Accept to move this chat to Primary and share read receipts."
                      )}
                    </p>
                  </div>
                  <div className="flex items-center gap-2 shrink-0">
                    <button
                      type="button"
                      onClick={() => acceptRequest(activeChat.chatId)}
                      className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs"
                    >
                      {t("chatV2AcceptRequest", "Accept")}
                    </button>
                    <button
                      type="button"
                      onClick={() => rejectRequest(activeChat.chatId)}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                    >
                      {t("chatV2DeclineRequest", "Decline")}
                    </button>
                    <button
                      type="button"
                      onClick={toggleBlockActiveUser}
                      className="p-1.5 rounded-lg border border-red-500/40 text-red-500 hover:bg-red-500/10 cursor-pointer"
                      title={t("blockUser", "Block User")}
                    >
                      <ShieldAlert className="h-4 w-4" />
                    </button>
                  </div>
                </div>
              )}

              {/* Message Stream */}
              <div
                ref={scrollContainerRef}
                onScroll={(e) => {
                  const el = e.currentTarget;
                  const distFromBottom =
                    el.scrollHeight - el.scrollTop - el.clientHeight;
                  const scrolledUp = distFromBottom > 220;
                  setShowScrollBottom(scrolledUp);
                  if (!scrolledUp) setUnseenWhileScrolledUp(0);
                }}
                className="flex-1 overflow-y-auto px-3 sm:px-5 py-4 space-y-1"
              >
                {hasMoreHistory && (
                  <div className="flex justify-center pb-3">
                    <button
                      type="button"
                      disabled={loadingOlder}
                      onClick={loadOlderMessages}
                      className="folio-mono text-[11px] font-bold px-3.5 py-1.5 rounded-full border border-border-subtle bg-card hover:border-coral text-ink-secondary hover:text-coral transition-colors cursor-pointer disabled:opacity-50"
                    >
                      {loadingOlder
                        ? "..."
                        : t("chatV2LoadOlder", "Load older messages")}
                    </button>
                  </div>
                )}

                {chronologicalMessages.map((m, idx) => {
                  const mine = m.senderId === user?.uid;
                  const prev = idx > 0 ? chronologicalMessages[idx - 1] : null;
                  const next =
                    idx < chronologicalMessages.length - 1
                      ? chronologicalMessages[idx + 1]
                      : null;

                  const showDatePill =
                    !prev || !sameDay(prev.timestampMs, m.timestampMs);
                  const isFirstInGroup =
                    showDatePill ||
                    !prev ||
                    prev.senderId !== m.senderId ||
                    Math.abs(m.timestampMs - prev.timestampMs) > 120000;
                  const isLastInGroup =
                    !next ||
                    !sameDay(m.timestampMs, next.timestampMs) ||
                    next.senderId !== m.senderId ||
                    Math.abs(next.timestampMs - m.timestampMs) > 120000;

                  const emojiCounts: Record<string, number> = {};
                  for (const em of Object.values(m.reactionsMap)) {
                    emojiCounts[em] = (emojiCounts[em] || 0) + 1;
                  }
                  const hasReactions =
                    !m.isDeleted && Object.keys(emojiCounts).length > 0;
                  const myReaction = user ? m.reactionsMap[user.uid] : undefined;

                  const radiusCls = mine
                    ? `rounded-l-[20px] ${isFirstInGroup ? "rounded-tr-[20px]" : "rounded-tr-[6px]"} ${isLastInGroup ? "rounded-br-[4px]" : "rounded-br-[6px]"}`
                    : `rounded-r-[20px] ${isFirstInGroup ? "rounded-tl-[20px]" : "rounded-tl-[6px]"} ${isLastInGroup ? "rounded-bl-[4px]" : "rounded-bl-[6px]"}`;

                  return (
                    <React.Fragment key={m.id}>
                      {showDatePill && (
                        <div className="flex justify-center py-3">
                          <span className="folio-mono text-[10.5px] font-semibold px-3 py-1 rounded-full bg-card border border-border-subtle text-ink-secondary">
                            {formatDateHeader(m.timestampMs)}
                          </span>
                        </div>
                      )}

                      <div
                        id={`msg-${m.id}`}
                        className={`group flex flex-col ${
                          mine ? "items-end" : "items-start"
                        } ${isFirstInGroup ? "mt-2" : "mt-0.5"} ${
                          hasReactions ? "mb-3.5" : ""
                        } ${
                          highlightedId === m.id ||
                          (searchMatchIds.length > 0 &&
                            searchMatchIds[
                              Math.min(searchMatchIdx, searchMatchIds.length - 1)
                            ] === m.id)
                            ? "bg-[var(--signal-coral)]/20 ring-1 ring-coral/40 rounded-xl px-1.5 py-0.5 transition-colors"
                            : searchMatchSet.has(m.id)
                              ? "bg-[var(--signal-coral)]/10 rounded-xl px-1 transition-colors"
                              : ""
                        }`}
                      >
                        {!isDmMode && !mine && isFirstInGroup && (
                          <span className="text-[11px] font-bold text-coral px-2 mb-0.5">
                            {m.senderName || t("webMemberDefault", "Member")}
                          </span>
                        )}

                        <div
                          className={`relative flex items-center gap-1.5 max-w-[84%] sm:max-w-[72%] ${
                            mine ? "flex-row-reverse" : "flex-row"
                          }`}
                        >
                          {/* Bubble */}
                          <div
                            onDoubleClick={() => toggleEmojiReaction(m, "❤️")}
                            className={`relative ${radiusCls} ${
                              m.type === "image" ||
                              m.type === "story" ||
                              m.type === "teaser"
                                ? "p-1.5"
                                : "px-3.5 py-2"
                            } ${
                              mine
                                ? "bg-[var(--signal-coral)] text-white"
                                : "bg-card text-ink-primary border border-border-subtle"
                            }`}
                          >
                            {/* Reply quote preview */}
                            {m.replyTo && !m.isDeleted && (
                              <button
                                type="button"
                                onClick={() =>
                                  m.replyTo?.id && jumpToMessage(m.replyTo.id)
                                }
                                className={`w-full text-left mb-1.5 px-2.5 py-1.5 rounded-[10px] border-l-[3px] border-[var(--signal-coral)] cursor-pointer ${
                                  mine
                                    ? "bg-black/20 border-white/80"
                                    : "bg-elevated"
                                }`}
                              >
                                <div
                                  className={`text-[10.5px] font-bold ${
                                    mine ? "text-white" : "text-coral"
                                  }`}
                                >
                                  {m.replyTo.senderId === user?.uid
                                    ? t("you", "You")
                                    : m.replyTo.senderName ||
                                      activeChat?.otherName ||
                                      ""}
                                </div>
                                <div
                                  className={`text-[11px] truncate ${
                                    mine ? "text-white/80" : "text-ink-secondary"
                                  }`}
                                >
                                  {m.replyTo.type === "image"
                                    ? `📷 ${t("photoMessage", "Photo")}`
                                    : m.replyTo.type === "audio"
                                      ? `🎤 ${t("audioMessage", "Audio Message")}`
                                      : m.replyTo.type === "teaser"
                                        ? `✨ ${t("codyTitle", "Cody's")}`
                                        : m.replyTo.storyTitle ||
                                          m.replyTo.quoteText ||
                                          m.replyTo.content}
                                </div>
                              </button>
                            )}

                            {/* Body by type */}
                            {m.isDeleted ? (
                              <p
                                className={`text-xs italic flex items-center gap-1.5 ${
                                  mine ? "text-white/75" : "text-ink-muted"
                                }`}
                              >
                                <EyeOff className="h-3.5 w-3.5" />
                                {t("messageDeleted", "This message was deleted")}
                              </p>
                            ) : m.type === "image" ? (
                              <div>
                                <button
                                  type="button"
                                  onClick={() => {
                                    setLightboxZoom(1);
                                    setLightboxUrl(m.content);
                                  }}
                                  className="block overflow-hidden rounded-[14px] cursor-pointer"
                                >
                                  <SafeImg
                                    src={m.content}
                                    alt={t("webImageAlt", "Image")}
                                    className="max-h-72 max-w-[260px] object-cover"
                                    fallback={
                                      <span className="p-4 block text-xs opacity-70">
                                        {t("webImageLoadError", "Image failed to load")}
                                      </span>
                                    }
                                  />
                                </button>
                                {m.caption && (
                                  <p className="px-2 pt-1.5 text-sm whitespace-pre-wrap">
                                    {m.caption}
                                  </p>
                                )}
                              </div>
                            ) : m.type === "audio" ? (
                              <WebVoiceNotePlayer
                                audioUrl={m.audioUrl || m.content}
                                durationMs={m.audioDurationMs}
                                waveform={m.waveform}
                                isMine={mine}
                              />
                            ) : m.type === "teaser" ? (
                              <WebTeaserBubbleCard
                                teaserId={m.teaserId}
                                fallbackText={m.content}
                                codyLabel={t("codyTitle", "Cody's")}
                                anonymousLabel={t("chatBubbleAnonymous", "Anonymous")}
                              />
                            ) : m.type === "story" && m.storyId ? (
                              <Link
                                prefetch={false}
                                href={`/story/${m.storyId}`}
                                className="block w-[235px] overflow-hidden rounded-[13px] bg-card text-ink-primary border border-border-subtle hover:border-coral transition-colors"
                              >
                                <div className="h-36 w-full bg-elevated overflow-hidden">
                                  <SafeImg
                                    src={m.storyCover || ""}
                                    alt={m.storyTitle || ""}
                                    className="h-full w-full object-cover"
                                    fallback={
                                      <div className="h-full w-full flex items-center justify-center">
                                        <BookOpen className="h-8 w-8 text-ink-muted" />
                                      </div>
                                    }
                                  />
                                </div>
                                <div className="p-2.5 space-y-1">
                                  <div className="folio-display text-sm font-bold line-clamp-2">
                                    {m.storyTitle || m.content}
                                  </div>
                                  <div className="flex items-center justify-between gap-2">
                                    <span className="folio-mono text-[10.5px] text-ink-muted truncate">
                                      {m.storyAuthor || ""}
                                    </span>
                                    <span className="folio-mono text-[10px] font-bold px-2 py-0.5 rounded bg-[var(--signal-coral)] text-white shrink-0">
                                      {t("chatBubbleRead", "Read")}
                                    </span>
                                  </div>
                                </div>
                              </Link>
                            ) : m.type === "quote" ? (
                              <div
                                className={`w-[250px] p-3 rounded-[12px] border-l-[3px] ${
                                  mine
                                    ? "bg-black/20 border-white"
                                    : "bg-elevated border-[var(--signal-coral)]"
                                }`}
                              >
                                <Quote
                                  className={`h-4 w-4 mb-1 ${
                                    mine ? "text-white/80" : "text-coral"
                                  }`}
                                />
                                <p className="folio-display italic text-sm leading-relaxed">
                                  {m.quoteText || m.content}
                                </p>
                                {(m.storyTitle || m.storyAuthor) && (
                                  <div
                                    className={`mt-2 folio-mono text-[10.5px] ${
                                      mine ? "text-white/75" : "text-ink-muted"
                                    }`}
                                  >
                                    {[m.storyTitle, m.storyAuthor]
                                      .filter(Boolean)
                                      .join(" · ")}
                                  </div>
                                )}
                              </div>
                            ) : (
                              <p className="text-sm whitespace-pre-wrap break-words leading-relaxed">
                                {m.content}
                              </p>
                            )}

                            {/* Footer: Edited + Time + 4-state Read/Delivered/Sending/Failed Ticks */}
                            <div
                              className={`mt-1 flex items-center justify-end gap-1 ${
                                m.type === "image" ||
                                m.type === "story" ||
                                m.type === "teaser"
                                  ? "px-1.5"
                                  : ""
                              }`}
                            >
                              {m.isEdited && !m.isDeleted && (
                                <span
                                  className={`folio-mono text-[9.5px] ${
                                    mine ? "text-white/70" : "text-ink-muted"
                                  }`}
                                >
                                  {t("messageEdited", "edited")}
                                </span>
                              )}
                              <span
                                className={`folio-mono text-[10px] ${
                                  mine ? "text-white/75" : "text-ink-muted"
                                }`}
                              >
                                {formatTimeShort(m.timestampMs)}
                              </span>
                              {mine && !m.isDeleted && isDmMode && (
                                <span className="inline-flex items-center">
                                  {m.localStatus === "failed" ? (
                                    <AlertCircle className="h-3.5 w-3.5 text-amber-200" />
                                  ) : m.localStatus === "sending" ? (
                                    <Check className="h-3.5 w-3.5 text-white/60" />
                                  ) : m.isRead ? (
                                    <CheckCheck className="h-3.5 w-3.5 text-teal-200" />
                                  ) : m.localStatus === "delivered" ||
                                    m.localStatus === "sent" ||
                                    (m.deliveredTo && m.deliveredTo.length > 0) ||
                                    m.timestampMs > 0 ? (
                                    <CheckCheck className="h-3.5 w-3.5 text-white/55" />
                                  ) : (
                                    <Check className="h-3.5 w-3.5 text-white/60" />
                                  )}
                                </span>
                              )}
                            </div>

                            {/* Failed send Retry pill */}
                            {mine && !m.isDeleted && m.localStatus === "failed" && (
                              <div className="mt-1.5 flex justify-end">
                                <button
                                  type="button"
                                  onClick={() => retryFailedMessage(m)}
                                  className="inline-flex items-center gap-1 rounded-full bg-black/30 hover:bg-black/45 px-2.5 py-0.5 text-[10.5px] font-bold text-amber-200 border border-amber-200/40 cursor-pointer"
                                >
                                  <RotateCcw className="h-3 w-3" />
                                  <span>{t("webTryAgainBtn", "Try Again")}</span>
                                </button>
                              </div>
                            )}

                            {/* Multi-emoji reaction pills -> opens "Who Reacted" popover */}
                            {hasReactions && (
                              <div
                                className={`absolute -bottom-3.5 flex items-center gap-1 ${
                                  mine ? "right-2" : "left-2"
                                }`}
                              >
                                {Object.entries(emojiCounts).map(([em, cnt]) => {
                                  const active = myReaction === em;
                                  return (
                                    <button
                                      key={em}
                                      type="button"
                                      onClick={() => setReactionsModalMsg(m)}
                                      className={`px-1.5 py-0.5 rounded-full text-[11px] flex items-center gap-0.5 shadow-sm border cursor-pointer ${
                                        active
                                          ? "bg-card border-[var(--signal-coral)] text-coral font-bold"
                                          : "bg-card border-border-subtle text-ink-primary"
                                      }`}
                                    >
                                      <span>{em}</span>
                                      {cnt > 1 && (
                                        <span className="folio-mono text-[9.5px]">
                                          {cnt}
                                        </span>
                                      )}
                                    </button>
                                  );
                                })}
                              </div>
                            )}
                          </div>

                          {/* Floating Hover Actions: ALL 6 Quick Emojis + Reply/Copy/Edit/Delete for Me/Unsend */}
                          {!m.isDeleted && (
                            <div className="opacity-0 group-hover:opacity-100 transition-opacity flex items-center gap-0.5 bg-card border border-border-subtle rounded-full px-1.5 py-0.5 shadow-sm shrink-0">
                              {QUICK_EMOJIS.map((em) => (
                                <button
                                  key={em}
                                  type="button"
                                  onClick={() => toggleEmojiReaction(m, em)}
                                  className={`text-xs hover:scale-125 transition-transform px-0.5 cursor-pointer ${
                                    myReaction === em ? "scale-110" : ""
                                  }`}
                                >
                                  {em}
                                </button>
                              ))}
                              <span className="h-3.5 w-[1px] bg-border-subtle mx-0.5" />
                              <button
                                type="button"
                                title={t("reply", "Reply")}
                                onClick={() =>
                                  setReplyTo({
                                    id: m.id,
                                    senderId: m.senderId,
                                    senderName: m.senderName,
                                    content: m.content,
                                    type: m.type,
                                    storyTitle: m.storyTitle,
                                    quoteText: m.quoteText,
                                  })
                                }
                                className="p-1 text-ink-secondary hover:text-coral cursor-pointer"
                              >
                                <Reply className="h-3.5 w-3.5" />
                              </button>
                              {(m.type === "text" || m.type === "quote") && (
                                <button
                                  type="button"
                                  title={t("copy", "Copy")}
                                  onClick={() => {
                                    navigator.clipboard?.writeText(m.content);
                                    showToast(t("chatV2Copied", "Copied to clipboard"));
                                  }}
                                  className="p-1 text-ink-secondary hover:text-coral cursor-pointer"
                                >
                                  <Copy className="h-3.5 w-3.5" />
                                </button>
                              )}
                              {mine && isDmMode && m.type === "text" && (
                                <button
                                  type="button"
                                  title={t("edit", "Edit")}
                                  onClick={() => {
                                    setEditingMsgId(m.id);
                                    setDraft(m.content);
                                    setReplyTo(null);
                                  }}
                                  className="p-1 text-ink-secondary hover:text-coral cursor-pointer"
                                >
                                  <Edit3 className="h-3.5 w-3.5" />
                                </button>
                              )}
                              {isDmMode && (
                                <button
                                  type="button"
                                  title={t("chatV2DeleteForMe", "Delete for me")}
                                  onClick={() => deleteForMe(m)}
                                  className="p-1 text-ink-secondary hover:text-amber-500 cursor-pointer"
                                >
                                  <EyeOff className="h-3.5 w-3.5" />
                                </button>
                              )}
                              {isDmMode && mine && (
                                <button
                                  type="button"
                                  title={t("chatV2DeleteForEveryone", "Delete for everyone")}
                                  onClick={() => deleteForEveryone(m)}
                                  className="p-1 text-ink-secondary hover:text-red-500 cursor-pointer"
                                >
                                  <Trash2 className="h-3.5 w-3.5" />
                                </button>
                              )}
                            </div>
                          )}
                        </div>
                      </div>
                    </React.Fragment>
                  );
                })}

                {/* Animated Typing Bubble */}
                {isDmMode && activeChat?.otherIsTyping && (
                  <div className="flex items-start pt-2">
                    <div className="px-4 py-2.5 rounded-[18px] rounded-bl-[4px] bg-card border border-border-subtle flex items-center gap-1.5">
                      <span className="h-2 w-2 rounded-full bg-[var(--signal-coral)] animate-bounce [animation-delay:0ms]" />
                      <span className="h-2 w-2 rounded-full bg-[var(--signal-coral)] animate-bounce [animation-delay:150ms]" />
                      <span className="h-2 w-2 rounded-full bg-[var(--signal-coral)] animate-bounce [animation-delay:300ms]" />
                    </div>
                  </div>
                )}

                <div ref={bottomRef} />
              </div>

              {/* Scroll-to-bottom floating button with unread badge count */}
              {showScrollBottom && (
                <button
                  type="button"
                  onClick={() => {
                    bottomRef.current?.scrollIntoView({ behavior: "smooth" });
                    setUnseenWhileScrolledUp(0);
                  }}
                  className={`absolute right-5 bottom-20 h-9 rounded-full bg-card border shadow-md flex items-center justify-center gap-1.5 transition-colors cursor-pointer ${
                    unseenWhileScrolledUp > 0
                      ? "px-3 border-coral text-coral"
                      : "w-9 border-border-subtle text-ink-primary hover:border-coral hover:text-coral"
                  }`}
                  aria-label="Scroll to latest"
                >
                  {unseenWhileScrolledUp > 0 && (
                    <span className="folio-mono text-[10.5px] font-extrabold">
                      {unseenWhileScrolledUp > 99 ? "99+" : unseenWhileScrolledUp}
                    </span>
                  )}
                  <ArrowDown className="h-4 w-4" />
                </button>
              )}

              {/* Composer / Restriction Wall */}
              {isDmMode && dmRestriction ? (
                <div className="px-4 py-3.5 border-t border-red-500/30 bg-red-500/10 flex items-center justify-center gap-2 text-xs font-semibold text-red-500">
                  <Lock className="h-4 w-4 shrink-0" />
                  <span>
                    {dmRestriction === "blocked"
                      ? t("cantMessage", "You cannot message this user.")
                      : t(
                          "chatV2MinorWallNotice",
                          "Direct messaging is unavailable due to account safety or privacy settings."
                        )}
                  </span>
                </div>
              ) : (
                <div className="border-t border-border-subtle bg-card">
                  {/* Reply or Edit Preview Bar */}
                  {(replyTo || editingMsgId) && (
                    <div className="px-4 pt-2.5 flex items-center justify-between gap-3">
                      <div className="flex-1 min-w-0 pl-3 border-l-[3px] border-[var(--signal-coral)]">
                        <div className="text-xs font-bold text-coral">
                          {editingMsgId
                            ? t("editMessage", "Edit Message")
                            : `${t("replyMessage", "Replying to")}: ${
                                replyTo?.senderId === user?.uid
                                  ? t("you", "You")
                                  : replyTo?.senderName || activeChat?.otherName || ""
                              }`}
                        </div>
                        {!editingMsgId && replyTo && (
                          <div className="text-xs text-ink-secondary truncate">
                            {replyTo.storyTitle || replyTo.quoteText || replyTo.content}
                          </div>
                        )}
                      </div>
                      <button
                        type="button"
                        onClick={() => {
                          setReplyTo(null);
                          setEditingMsgId(null);
                          setDraft("");
                        }}
                        className="p-1 text-ink-muted hover:text-ink-primary cursor-pointer"
                      >
                        <X className="h-4 w-4" />
                      </button>
                    </div>
                  )}

                  {uploading && (
                    <div className="h-0.5 w-full bg-[var(--signal-coral)] animate-pulse" />
                  )}

                  {/* Voice Recording Bar with Live Microphone Amplitude Waveform OR Standard Composer */}
                  {isRecording ? (
                    <div className="p-3 flex items-center gap-3">
                      <button
                        type="button"
                        onClick={cancelVoiceRecording}
                        className="h-10 w-10 rounded-full bg-red-500/15 text-red-500 flex items-center justify-center hover:bg-red-500/25 cursor-pointer shrink-0"
                        title={t("cancel", "Cancel")}
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                      <div className="flex-1 h-10 rounded-full bg-canvas border border-coral/50 px-4 flex items-center gap-3 overflow-hidden">
                        <span className="h-2.5 w-2.5 rounded-full bg-red-500 animate-pulse shrink-0" />
                        <span className="folio-mono text-xs font-bold shrink-0">
                          {Math.floor(recSeconds / 60)}:
                          {String(recSeconds % 60).padStart(2, "0")}
                        </span>
                        <div className="flex-1 flex items-center justify-end gap-[3px] h-6 overflow-hidden">
                          {Array.from({ length: 24 }, (_, idx) => {
                            const sampleIdx = liveAmplitudes.length - 24 + idx;
                            const amp =
                              sampleIdx >= 0 ? liveAmplitudes[sampleIdx] : 0.12;
                            const pct = Math.round(Math.min(1, Math.max(0.12, amp)) * 100);
                            return (
                              <span
                                key={idx}
                                className="w-[3px] rounded-full bg-[var(--signal-coral)] transition-[height] duration-100"
                                style={{ height: `${Math.max(18, pct)}%` }}
                              />
                            );
                          })}
                        </div>
                      </div>
                      <button
                        type="button"
                        onClick={stopAndSendVoice}
                        className="h-10 w-10 rounded-full bg-[var(--signal-coral)] text-white flex items-center justify-center hover:opacity-90 cursor-pointer shrink-0"
                        title={t("send", "Send")}
                      >
                        <Square className="h-4 w-4 fill-current" />
                      </button>
                    </div>
                  ) : (
                    <form
                      onSubmit={(e) => {
                        e.preventDefault();
                        dispatchMessage({ content: draft, type: "text" });
                      }}
                      className="p-3 flex items-center gap-2 relative"
                    >
                      <input
                        ref={fileInputRef}
                        type="file"
                        accept="image/*"
                        onChange={handleSelectPhoto}
                        className="sr-only"
                      />

                      {/* + Attachment Popover */}
                      <div className="relative">
                        <button
                          type="button"
                          onClick={() => setAttachMenuOpen((v) => !v)}
                          className="h-10 w-10 rounded-full border border-border-subtle bg-canvas flex items-center justify-center text-coral hover:border-coral cursor-pointer"
                          title={t("photoMessage", "Attach")}
                        >
                          <Plus className="h-4 w-4" />
                        </button>
                        {attachMenuOpen && (
                          <div className="absolute bottom-12 left-0 w-48 rounded-[14px] bg-card border border-border-subtle shadow-xl p-1.5 z-30 space-y-0.5">
                            <button
                              type="button"
                              onClick={() => fileInputRef.current?.click()}
                              className="w-full px-3 py-2 rounded-[10px] text-xs font-semibold flex items-center gap-2.5 hover:bg-elevated cursor-pointer"
                            >
                              <ImageIcon className="h-4 w-4 text-coral" />
                              <span>{t("photoMessage", "Photo")}</span>
                            </button>
                            {isDmMode && (
                              <>
                                <button
                                  type="button"
                                  onClick={openStoryPicker}
                                  className="w-full px-3 py-2 rounded-[10px] text-xs font-semibold flex items-center gap-2.5 hover:bg-elevated cursor-pointer"
                                >
                                  <BookOpen className="h-4 w-4 text-teal-500" />
                                  <span>{t("chatV2ShareStory", "Share Story")}</span>
                                </button>
                                <button
                                  type="button"
                                  onClick={() => {
                                    setAttachMenuOpen(false);
                                    setQuoteModalOpen(true);
                                  }}
                                  className="w-full px-3 py-2 rounded-[10px] text-xs font-semibold flex items-center gap-2.5 hover:bg-elevated cursor-pointer"
                                >
                                  <Quote className="h-4 w-4 text-amber-500" />
                                  <span>{t("chatV2ShareQuote", "Share Quote")}</span>
                                </button>
                              </>
                            )}
                          </div>
                        )}
                      </div>

                      <input
                        type="text"
                        value={draft}
                        onChange={(e) => handleDraftChange(e.target.value)}
                        placeholder={t("writeMessage", "Write message...")}
                        className="h-10 flex-1 rounded-full border border-border-subtle bg-canvas px-4 text-sm focus:border-coral focus:outline-none"
                      />

                      {draft.trim() || editingMsgId ? (
                        <button
                          type="submit"
                          disabled={sending}
                          className="h-10 w-10 rounded-full bg-[var(--signal-coral)] text-white flex items-center justify-center hover:opacity-90 disabled:opacity-50 cursor-pointer shrink-0"
                          aria-label={t("send", "Send")}
                        >
                          {editingMsgId ? (
                            <Check className="h-4 w-4" />
                          ) : (
                            <Send className="h-4 w-4" />
                          )}
                        </button>
                      ) : isDmMode ? (
                        <button
                          type="button"
                          onClick={startVoiceRecording}
                          className="h-10 w-10 rounded-full bg-ink-primary text-canvas flex items-center justify-center hover:opacity-90 cursor-pointer shrink-0"
                          title={t("audioMessage", "Audio Message")}
                        >
                          <Mic className="h-4 w-4" />
                        </button>
                      ) : (
                        <button
                          type="submit"
                          disabled
                          className="h-10 w-10 rounded-full bg-elevated text-ink-muted flex items-center justify-center shrink-0"
                        >
                          <Send className="h-4 w-4" />
                        </button>
                      )}
                    </form>
                  )}
                </div>
              )}
            </>
          ) : (
            <div className="flex-1 flex flex-col items-center justify-center p-10 text-center space-y-3">
              <div className="h-16 w-16 rounded-2xl bg-[var(--signal-coral)]/12 border border-coral/25 flex items-center justify-center">
                <MessageCircle className="h-8 w-8 text-coral" />
              </div>
              <h2 className="folio-display text-xl font-bold">
                {t("messages", "Messages")}
              </h2>
              <p className="text-xs text-ink-secondary max-w-xs">
                {t(
                  "webSelectChatOrChannel",
                  "Select a chat or channel from the left list."
                )}
              </p>
            </div>
          )}
        </section>

        {/* RIGHT BOOK CLUB INFO, ROOMS, PINNED & MODERATION DRAWER */}
        {!isDmMode && activeChannel && showInfoDrawer && user && (
          <WebBookClubInfoDrawer
            open={showInfoDrawer}
            club={activeChannel}
            currentUid={user.uid}
            isJoined={joinedChannelIds.has(activeChannel.id)}
            currentUserRole={activeClubRole}
            rooms={clubRooms}
            activeRoomId={activeClubRoom?.id ?? null}
            onSelectRoom={(rm) => setActiveClubRoom(rm)}
            onRoomsChanged={() => void loadActiveClubMeta(activeChannel)}
            onClubUpdated={(patch) => {
              setActiveChannel((prev) => (prev ? { ...prev, ...patch } : prev));
              setChannels((prev) =>
                prev.map((c) =>
                  c.id === activeChannel.id ? { ...c, ...patch } : c
                )
              );
              webClubsCache = null;
            }}
            onClubLeft={() => {
              setJoinedChannelIds((prev) => {
                const next = new Set(prev);
                next.delete(activeChannel.id);
                return next;
              });
              setShowInfoDrawer(false);
              webClubsCache = null;
            }}
            onClubDeleted={() => {
              setChannels((prev) => prev.filter((c) => c.id !== activeChannel.id));
              setActiveChannel(null);
              setShowInfoDrawer(false);
              webClubsCache = null;
            }}
            onClose={() => setShowInfoDrawer(false)}
          />
        )}

        {/* RIGHT INFO DRAWER (Inline on lg+, Slide-over Sheet below 1024px) */}
        {isDmMode && activeChat && showInfoDrawer && (
          <>
            <div
              className="fixed inset-0 z-40 bg-black/50 backdrop-blur-[1px] lg:hidden"
              onClick={() => setShowInfoDrawer(false)}
            />
            <aside className="fixed inset-y-0 right-0 z-50 w-[300px] max-w-[88vw] shadow-2xl lg:static lg:z-auto lg:w-[290px] lg:shadow-none shrink-0 border-l border-border-subtle bg-card flex flex-col overflow-y-auto">
            <div className="p-4 border-b border-border-subtle flex items-center justify-between">
              <h3 className="folio-display text-sm font-bold">
                {t("chatV2ChatInfo", "Chat Info")}
              </h3>
              <button
                type="button"
                onClick={() => setShowInfoDrawer(false)}
                className="p-1 text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            <div className="p-5 text-center border-b border-border-subtle space-y-3">
              <div className="h-16 w-16 mx-auto rounded-full overflow-hidden border-2 border-coral bg-elevated flex items-center justify-center">
                <SafeImg
                  src={activeChat.otherPic}
                  alt={activeChat.otherName}
                  className="h-full w-full object-cover"
                  fallback={<UserIcon className="h-7 w-7 text-ink-muted" />}
                />
              </div>
              <div>
                <Link
                  prefetch={false}
                  href={`/user/${activeChat.otherId}`}
                  className="folio-display text-base font-bold hover:text-coral"
                >
                  {activeChat.otherName || t("webUserDefault", "User")}
                </Link>
              </div>
              <div className="grid grid-cols-2 gap-2 pt-1">
                <button
                  type="button"
                  onClick={() =>
                    toggleChatFlag(activeChat.chatId, "pinnedBy", activeChat.isPinned)
                  }
                  className={`py-2 px-2 rounded-[10px] border text-xs font-semibold flex items-center justify-center gap-1.5 cursor-pointer ${
                    activeChat.isPinned
                      ? "border-coral text-coral bg-[var(--signal-coral)]/10"
                      : "border-border-subtle text-ink-secondary hover:border-coral"
                  }`}
                >
                  <Pin className="h-3.5 w-3.5" />
                  <span>
                    {activeChat.isPinned
                      ? t("chatV2UnpinChat", "Unpin")
                      : t("chatV2PinChat", "Pin")}
                  </span>
                </button>
                <button
                  type="button"
                  onClick={() =>
                    toggleChatFlag(activeChat.chatId, "mutedBy", activeChat.isMuted)
                  }
                  className={`py-2 px-2 rounded-[10px] border text-xs font-semibold flex items-center justify-center gap-1.5 cursor-pointer ${
                    activeChat.isMuted
                      ? "border-coral text-coral bg-[var(--signal-coral)]/10"
                      : "border-border-subtle text-ink-secondary hover:border-coral"
                  }`}
                >
                  {activeChat.isMuted ? (
                    <BellOff className="h-3.5 w-3.5" />
                  ) : (
                    <Bell className="h-3.5 w-3.5" />
                  )}
                  <span>
                    {activeChat.isMuted
                      ? t("chatV2UnmuteChat", "Unmute")
                      : t("chatV2MuteChat", "Mute")}
                  </span>
                </button>
              </div>
            </div>

            <div className="p-4 flex-1 space-y-3">
              <div className="folio-mono text-[11px] font-bold text-ink-secondary uppercase">
                {t("chatV2SharedMedia", "Shared Media & Stories")}
              </div>
              {sharedMediaItems.length === 0 ? (
                <p className="text-xs text-ink-muted">
                  {t("chatV2NoSharedMedia", "No shared media yet.")}
                </p>
              ) : (
                <div className="grid grid-cols-3 gap-1.5">
                  {sharedMediaItems.slice(0, 12).map((m) =>
                    m.type === "image" ? (
                      <button
                        key={m.id}
                        type="button"
                        onClick={() => {
                          setLightboxZoom(1);
                          setLightboxUrl(m.content);
                        }}
                        className="aspect-square rounded-lg overflow-hidden bg-elevated cursor-pointer"
                      >
                        <SafeImg
                          src={m.content}
                          alt=""
                          className="h-full w-full object-cover"
                        />
                      </button>
                    ) : m.type === "story" && m.storyId ? (
                      <Link
                        key={m.id}
                        prefetch={false}
                        href={`/story/${m.storyId}`}
                        className="aspect-square rounded-lg overflow-hidden bg-elevated relative block"
                      >
                        <SafeImg
                          src={m.storyCover || ""}
                          alt={m.storyTitle || ""}
                          className="h-full w-full object-cover"
                        />
                      </Link>
                    ) : m.type === "teaser" ? (
                      <Link
                        key={m.id}
                        prefetch={false}
                        href="/codys"
                        className="aspect-square rounded-lg p-1.5 bg-[#0E1017] text-white border border-border-subtle text-[9.5px] leading-tight overflow-hidden flex flex-col justify-between"
                      >
                        <Sparkles className="h-3 w-3 text-coral shrink-0" />
                        <span className="line-clamp-3 italic">{m.content}</span>
                      </Link>
                    ) : (
                      <div
                        key={m.id}
                        className="aspect-square rounded-lg p-1.5 bg-elevated border border-border-subtle text-[9.5px] leading-tight overflow-hidden"
                      >
                        ❝ {m.quoteText || m.content}
                      </div>
                    )
                  )}
                </div>
              )}
            </div>

            <div className="p-3 border-t border-border-subtle space-y-1.5">
              <button
                type="button"
                onClick={toggleBlockActiveUser}
                className="w-full py-2 px-3 rounded-[10px] text-xs font-bold text-red-500 hover:bg-red-500/10 flex items-center gap-2 cursor-pointer"
              >
                <ShieldAlert className="h-4 w-4" />
                <span>
                  {isBlockedByMe
                    ? t("unblockUser", "Unblock User")
                    : t("blockUser", "Block User")}
                </span>
              </button>
              <button
                type="button"
                onClick={() => {
                  setReportReason("");
                  setReportModalOpen(true);
                }}
                className="w-full py-2 px-3 rounded-[10px] text-xs font-semibold text-ink-secondary hover:bg-elevated flex items-center gap-2 cursor-pointer"
              >
                <Flag className="h-4 w-4" />
                <span>{t("reportUser", "Report User")}</span>
              </button>
              <button
                type="button"
                onClick={() => setDeleteChatTarget(activeChat)}
                className="w-full py-2 px-3 rounded-[10px] text-xs font-bold text-red-500 hover:bg-red-500/10 flex items-center gap-2 cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
                <span>{t("deleteChatTitle", "Delete Chat")}</span>
              </button>
            </div>
            </aside>
          </>
        )}
      </div>

      {/* Photo Caption Preview Modal */}
      {photoPending && (
        <div className="fixed inset-0 z-50 bg-black/70 backdrop-blur-sm flex items-center justify-center p-4">
          <div className="folio-bento w-full max-w-md p-5 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold">
                {t("photoMessage", "Photo")}
              </h3>
              <button
                type="button"
                onClick={() => {
                  URL.revokeObjectURL(photoPending.previewUrl);
                  setPhotoPending(null);
                }}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img
              src={photoPending.previewUrl}
              alt=""
              className="w-full max-h-72 object-cover rounded-[14px]"
            />
            <input
              type="text"
              value={photoCaption}
              onChange={(e) => setPhotoCaption(e.target.value)}
              placeholder={t("chatV2CaptionHint", "Add a caption...")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => {
                  URL.revokeObjectURL(photoPending.previewUrl);
                  setPhotoPending(null);
                }}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={uploading}
                onClick={confirmSendPhoto}
                className="folio-btn folio-btn-coral"
              >
                {t("send", "Send")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Share Story Picker Modal with Search + My Library Tab */}
      {storyModalOpen && (
        <div className="fixed inset-0 z-50 bg-black/70 backdrop-blur-sm flex items-center justify-center p-4">
          <div className="folio-bento w-full max-w-md max-h-[78vh] flex flex-col overflow-hidden">
            <div className="p-4 border-b border-border-subtle space-y-3">
              <div className="flex items-center justify-between">
                <h3 className="folio-display text-base font-bold">
                  {t("chatV2PickStoryTitle", "Choose a story to share")}
                </h3>
                <button
                  type="button"
                  onClick={() => setStoryModalOpen(false)}
                  className="cursor-pointer"
                >
                  <X className="h-5 w-5" />
                </button>
              </div>
              <div className="grid grid-cols-2 gap-1.5 p-1 rounded-[10px] bg-canvas border border-border-subtle">
                <button
                  type="button"
                  onClick={() => setStoryPickerTab("discover")}
                  className={`py-1.5 rounded-[8px] text-xs font-bold transition-colors cursor-pointer ${
                    storyPickerTab === "discover"
                      ? "bg-[var(--signal-coral)] text-white"
                      : "text-ink-secondary hover:text-ink-primary"
                  }`}
                >
                  {t("discover", "Discover")}
                </button>
                <button
                  type="button"
                  onClick={() => {
                    setStoryPickerTab("library");
                    void loadLibraryStories();
                  }}
                  className={`py-1.5 rounded-[8px] text-xs font-bold transition-colors cursor-pointer ${
                    storyPickerTab === "library"
                      ? "bg-[var(--signal-coral)] text-white"
                      : "text-ink-secondary hover:text-ink-primary"
                  }`}
                >
                  {t("library", "Library")}
                </button>
              </div>
              <div className="relative">
                <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
                <input
                  type="search"
                  value={storyPickerQuery}
                  onChange={(e) => setStoryPickerQuery(e.target.value)}
                  placeholder={t("searchBook", "Search book...")}
                  className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-xs focus:border-coral focus:outline-none"
                />
              </div>
            </div>
            <div className="flex-1 overflow-y-auto p-3 space-y-2">
              {storyPickerTab === "library" && loadingLibraryStories ? (
                <div className="py-10 text-center text-xs text-ink-muted">
                  {t("loading", "Loading...")}
                </div>
              ) : filteredPickerStories.length === 0 ? (
                <div className="py-10 text-center text-xs text-ink-muted">
                  {storyPickerTab === "library" && !storyPickerQuery.trim()
                    ? t("libraryEmpty", "Library is empty.")
                    : t("noResultsFound", "No results found")}
                </div>
              ) : (
                filteredPickerStories.map((st) => (
                  <button
                    key={st.id}
                    type="button"
                    onClick={() => {
                      setStoryModalOpen(false);
                      dispatchMessage({
                        type: "story",
                        content: st.title,
                        storyId: st.id,
                        storyTitle: st.title,
                        storyCover: st.cover,
                        storyAuthor: st.authorName,
                      });
                    }}
                    className="w-full p-2.5 rounded-[12px] border border-border-subtle hover:border-coral flex items-center gap-3 text-left cursor-pointer"
                  >
                    <div className="h-14 w-10 rounded-md overflow-hidden bg-elevated shrink-0">
                      <SafeImg
                        src={st.cover}
                        alt={st.title}
                        className="h-full w-full object-cover"
                      />
                    </div>
                    <div className="min-w-0 flex-1">
                      <div className="text-sm font-bold truncate">{st.title}</div>
                      <div className="folio-mono text-[11px] text-ink-muted truncate">
                        {st.authorName}
                      </div>
                    </div>
                    <Send className="h-4 w-4 text-coral shrink-0" />
                  </button>
                ))
              )}
            </div>
          </div>
        </div>
      )}

      {/* Share Quote Modal */}
      {quoteModalOpen && (
        <div className="fixed inset-0 z-50 bg-black/70 backdrop-blur-sm flex items-center justify-center p-4">
          <div className="folio-bento w-full max-w-md p-5 space-y-3.5">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold">
                {t("chatV2ShareQuote", "Share Quote")}
              </h3>
              <button
                type="button"
                onClick={() => setQuoteModalOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <textarea
              rows={4}
              value={quoteDraft}
              onChange={(e) => setQuoteDraft(e.target.value)}
              placeholder={t("chatV2QuoteHint", "Write a favorite line or quote...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <input
              type="text"
              value={quoteSource}
              onChange={(e) => setQuoteSource(e.target.value)}
              placeholder={t("chatBubbleStory", "Story")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setQuoteModalOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={!quoteDraft.trim()}
                onClick={() => {
                  const q = quoteDraft.trim();
                  const s = quoteSource.trim();
                  setQuoteModalOpen(false);
                  setQuoteDraft("");
                  setQuoteSource("");
                  if (q) {
                    dispatchMessage({
                      type: "quote",
                      content: q,
                      quoteText: q,
                      storyTitle: s || undefined,
                    });
                  }
                }}
                className="folio-btn folio-btn-coral"
              >
                {t("send", "Send")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Fullscreen Image Lightbox with Zoom + Download */}
      {lightboxUrl && (
        <div
          className="fixed inset-0 z-50 bg-black/90 flex items-center justify-center p-4 overflow-auto"
          onClick={() => {
            setLightboxUrl(null);
            setLightboxZoom(1);
          }}
        >
          <div
            className="fixed top-4 right-4 z-50 flex items-center gap-2"
            onClick={(e) => e.stopPropagation()}
          >
            <button
              type="button"
              onClick={() => setLightboxZoom((z) => Math.max(1, Number((z - 0.5).toFixed(2))))}
              disabled={lightboxZoom <= 1}
              title={t("worldZoomOut", "Zoom out")}
              className="p-2 rounded-full bg-white/10 text-white hover:bg-white/20 disabled:opacity-40 cursor-pointer"
            >
              <ZoomOut className="h-5 w-5" />
            </button>
            <span className="folio-mono text-xs font-bold text-white/90 min-w-[42px] text-center">
              {Math.round(lightboxZoom * 100)}%
            </span>
            <button
              type="button"
              onClick={() => setLightboxZoom((z) => Math.min(3, Number((z + 0.5).toFixed(2))))}
              disabled={lightboxZoom >= 3}
              title={t("worldZoomIn", "Zoom in")}
              className="p-2 rounded-full bg-white/10 text-white hover:bg-white/20 disabled:opacity-40 cursor-pointer"
            >
              <ZoomIn className="h-5 w-5" />
            </button>
            <button
              type="button"
              onClick={() => downloadLightboxImage(lightboxUrl)}
              title={t("downloadForOffline", "Download")}
              className="p-2 rounded-full bg-white/10 text-white hover:bg-white/20 cursor-pointer"
            >
              <Download className="h-5 w-5" />
            </button>
            <button
              type="button"
              onClick={() => {
                setLightboxUrl(null);
                setLightboxZoom(1);
              }}
              className="p-2 rounded-full bg-white/10 text-white hover:bg-white/20 cursor-pointer"
              aria-label="Close lightbox"
            >
              <X className="h-5 w-5" />
            </button>
          </div>
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src={lightboxUrl}
            alt=""
            style={{ transform: `scale(${lightboxZoom})` }}
            className="max-h-[86vh] max-w-[90vw] rounded-xl object-contain transition-transform duration-200 cursor-zoom-in"
            onClick={(e) => {
              e.stopPropagation();
              setLightboxZoom((z) => (z >= 2 ? 1 : 2));
            }}
          />
        </div>
      )}

      {/* Inline "Who Reacted" Popover / Modal */}
      {reactionsModalMsg && (
        <div
          className="fixed inset-0 z-50 bg-black/60 backdrop-blur-sm flex items-center justify-center p-4"
          onClick={() => setReactionsModalMsg(null)}
        >
          <div
            className="folio-bento w-full max-w-sm p-5 space-y-3.5"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <h3 className="folio-display text-base font-bold">
                  {t("reactionsLabel", "Reactions")}
                </h3>
                <span className="folio-mono text-[11px] font-bold px-2 py-0.5 rounded-full bg-[var(--signal-coral)]/15 text-coral">
                  {Object.keys(reactionsModalMsg.reactionsMap).length}
                </span>
              </div>
              <button
                type="button"
                onClick={() => setReactionsModalMsg(null)}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <div className="flex items-center justify-around rounded-full bg-canvas border border-border-subtle py-1.5 px-2">
              {QUICK_EMOJIS.map((em) => {
                const isMine = user && reactionsModalMsg.reactionsMap[user.uid] === em;
                return (
                  <button
                    key={em}
                    type="button"
                    onClick={async () => {
                      const target = reactionsModalMsg;
                      setReactionsModalMsg(null);
                      await toggleEmojiReaction(target, em);
                    }}
                    className={`h-8 w-8 rounded-full flex items-center justify-center text-lg transition-transform hover:scale-125 cursor-pointer ${
                      isMine ? "bg-[var(--signal-coral)]/20" : ""
                    }`}
                  >
                    {em}
                  </button>
                );
              })}
            </div>
            <div className="max-h-60 overflow-y-auto divide-y divide-border-subtle/60">
              {Object.entries(reactionsModalMsg.reactionsMap).map(([uid, em]) => {
                const isMine = user?.uid === uid;
                const displayName = isMine
                  ? t("you", "You")
                  : activeChat?.otherId === uid
                    ? activeChat.otherName || t("webUserDefault", "User")
                    : userMetaCacheRef.current.get(uid)?.name ||
                      (reactionsModalMsg.senderId === uid
                        ? reactionsModalMsg.senderName
                        : "") ||
                      t("webUserDefault", "User");
                return (
                  <div
                    key={uid}
                    className="py-2 flex items-center justify-between gap-2"
                  >
                    <div className="min-w-0">
                      <div className="text-sm font-semibold truncate">{displayName}</div>
                      {isMine && (
                        <button
                          type="button"
                          onClick={async () => {
                            const target = reactionsModalMsg;
                            setReactionsModalMsg(null);
                            await toggleEmojiReaction(target, em);
                          }}
                          className="folio-mono text-[10px] text-coral hover:underline cursor-pointer"
                        >
                          {t("remove", "Remove")}
                        </button>
                      )}
                    </div>
                    <span className="text-xl shrink-0">{em}</span>
                  </div>
                );
              })}
            </div>
          </div>
        </div>
      )}

      {/* Inline Delete Chat Confirmation Modal (NEVER window.confirm) */}
      {deleteChatTarget && (
        <div
          className="fixed inset-0 z-50 bg-black/65 backdrop-blur-sm flex items-center justify-center p-4"
          onClick={() => setDeleteChatTarget(null)}
        >
          <div
            className="folio-bento w-full max-w-sm p-5 space-y-4"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold text-red-500">
                {t("deleteChatTitle", "Delete Chat")}
              </h3>
              <button
                type="button"
                onClick={() => setDeleteChatTarget(null)}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary leading-relaxed">
              {t(
                "deleteChatConfirm",
                "This chat will be permanently deleted. Are you sure?"
              )}
            </p>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setDeleteChatTarget(null)}
                className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                onClick={confirmDeleteChatForMe}
                className="px-4 py-1.5 rounded-[10px] bg-red-600 hover:bg-red-700 text-white text-xs font-bold cursor-pointer"
              >
                {t("delete", "Delete")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Inline Report User Modal (replaces window.prompt) */}
      {reportModalOpen && (
        <div
          className="fixed inset-0 z-50 bg-black/65 backdrop-blur-sm flex items-center justify-center p-4"
          onClick={() => setReportModalOpen(false)}
        >
          <form
            onSubmit={submitReportActiveUser}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-sm p-5 space-y-3.5"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold">
                {t("reportUser", "Report User")}
              </h3>
              <button
                type="button"
                onClick={() => setReportModalOpen(false)}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <textarea
              rows={3}
              required
              value={reportReason}
              onChange={(e) => setReportReason(e.target.value)}
              placeholder={t("reason", "Reason for report")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm focus:border-coral focus:outline-none"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setReportModalOpen(false)}
                className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={!reportReason.trim()}
                className="folio-btn folio-btn-coral !py-1.5 !px-4 !text-xs disabled:opacity-50"
              >
                {t("send", "Send")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Create Channel Modal */}
      {createChOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleCreateChannel}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("createChannelTitle", "New Community Channel")}
              </h3>
              <button
                type="button"
                onClick={() => setCreateChOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              required
              value={chName}
              onChange={(e) => setChName(e.target.value)}
              placeholder={t("channelName", "Channel name")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              value={chDesc}
              onChange={(e) => setChDesc(e.target.value)}
              maxLength={500}
              placeholder={t("channelDesc", "Description...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="space-y-1">
              <label className="folio-mono text-[10.5px] uppercase text-ink-muted">
                {t("clubV2CategoryLabel", "Club Category")}
              </label>
              <select
                value={chCategory}
                onChange={(e) => setChCategory(e.target.value)}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              >
                <option value="general">{t("clubV2CatGeneral", "General")}</option>
                <option value="fantasy">{t("clubV2CatFantasy", "Fantasy")}</option>
                <option value="romance">{t("clubV2CatRomance", "Romance")}</option>
                <option value="scifi">{t("clubV2CatSciFi", "Sci-Fi")}</option>
                <option value="mystery">{t("clubV2CatMystery", "Mystery")}</option>
                <option value="writers">{t("clubV2CatWriters", "Writers")}</option>
              </select>
            </div>
            <label className="folio-btn folio-btn-outline w-full cursor-pointer">
              <ImageIcon className="h-4 w-4" />
              <span>
                {chImgFile
                  ? t("webChannelImageSelected", "Channel Image Selected")
                  : t("webUploadChannelImage", "Upload Channel Image")}
              </span>
              <input
                type="file"
                accept="image/*"
                onChange={(e) => setChImgFile(e.target.files?.[0] || null)}
                className="sr-only"
              />
            </label>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCreateChOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral">
                {t("create", "Create")}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}

export default function MessagesPage() {
  return (
    <Suspense
      fallback={
        <div className="mx-auto max-w-[1440px] px-4 py-10 text-center text-sm text-ink-muted">
          ...
        </div>
      }
    >
      <MessagesPageContent />
    </Suspense>
  );
}
