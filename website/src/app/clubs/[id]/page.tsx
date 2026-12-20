"use client";

import React, { use, useEffect, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  deleteField,
  doc,
  DocumentSnapshot,
  getDoc,
  getDocs,
  limit,
  onSnapshot,
  orderBy,
  query,
  runTransaction,
  serverTimestamp,
  setDoc,
  startAfter,
  Timestamp,
  updateDoc,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  ArrowLeft,
  ArrowRight,
  BarChart3,
  BookOpen,
  Clock,
  Crown,
  Eye,
  EyeOff,
  Flame,
  Gift,
  Hash,
  Loader2,
  Lock,
  LockOpen,
  Megaphone,
  MessageSquare,
  Pin,
  Plus,
  Search,
  Send,
  Shield,
  ShieldAlert,
  Timer,
  Trash2,
  User as UserIcon,
  UserMinus,
  Users,
  UserX,
  Volume2,
  VolumeX,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { isMinorFromDocs } from "@/components/WebPrivacySafetyCard";
import { isActivePremiumUser } from "@/lib/auth-helpers";
import { formatRelativeTr, sanitizeCoverUrl } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";
import { getAuthorNameDisplay } from "@/lib/i18n/helpers";

interface ChannelDoc {
  id: string;
  name: string;
  description: string;
  imageUrl: string;
  ownerId: string;
  category: string;
  type: string;
  membersCount: number;
  slowModeSeconds: number;
  isPublic: boolean;
  isVip: boolean;
  minCoinCost: number;
  isMature: boolean;
  featuredStoryId: string;
  featuredStoryTitle: string;
  featuredStoryCover: string;
}

interface ClubRoom {
  id: string;
  name: string;
  type: string;
  isLocked: boolean;
  membersCount: number;
}

interface ClubMessage {
  id: string;
  senderId: string;
  senderName: string;
  senderImage: string;
  content: string;
  type: string;
  timestampIso: string;
  isPinned: boolean;
  reactions: Record<string, string[]>;
  reactionsMap: Record<string, string>;
  replyTo?: {
    messageId?: string;
    senderName?: string;
    content?: string;
  } | null;
}

interface ClubMemberRow {
  uid: string;
  role: string;
  name: string;
  profilePic: string;
  mutedUntilMs: number | null;
}

interface ClubPollOption {
  id: string;
  label: string;
  votes: number;
}

interface ClubPoll {
  id: string;
  question: string;
  options: ClubPollOption[];
  voters: Record<string, number>;
  totalVotes: number;
  status: string;
  isBookOfMonth: boolean;
}

interface ClubSprint {
  startedBy: string;
  durationMinutes: number;
  goalLabel: string;
  endsAtMs: number;
  participants: string[];
  status: string;
}

interface LegacyBookClubDoc {
  id: string;
  name: string;
  description: string;
  storyId: string;
  storyTitle: string;
  storyCoverUrl: string;
  members: string[];
  currentWeek: number;
  createdBy: string;
}

const REACTION_EMOJIS = ["👍", "❤️", "😂", "🔥", "😮", "📚"] as const;
const MUTE_OPTIONS = [
  { key: "15m", ms: 15 * 60 * 1000, tr: "15 dk", en: "15m" },
  { key: "1h", ms: 60 * 60 * 1000, tr: "1 saat", en: "1h" },
  { key: "24h", ms: 24 * 60 * 60 * 1000, tr: "24 saat", en: "24h" },
  { key: "perm", ms: 36500 * 24 * 60 * 60 * 1000, tr: "Kalıcı", en: "Permanent" },
] as const;

const memberProfileCache = new Map<
  string,
  { name: string; profilePic: string; fetchedAt: number }
>();

function containsBlockedMinorContactInfo(text: string): boolean {
  const lower = text.toLowerCase();
  const linkRegex =
    /(https?:\/\/|www\.|t\.me\/|wa\.me\/|discord\.gg\/|discord\.com\/invite|instagram\.com\/|snapchat\.com\/|tiktok\.com\/|telegram\.me\/)/i;
  if (linkRegex.test(lower)) return true;
  const digits = text.replace(/[^0-9]/g, "");
  return digits.length >= 10;
}

function SpoilerChip({ text }: { text: string }) {
  const [revealed, setRevealed] = useState(false);
  return (
    <button
      type="button"
      onClick={(e) => {
        e.stopPropagation();
        setRevealed((v) => !v);
      }}
      title={revealed ? "Click to hide spoiler" : "Spoiler — click to reveal"}
      className={`inline-block mx-0.5 px-1.5 py-0.5 rounded-[6px] border text-left transition-all cursor-pointer align-baseline ${
        revealed
          ? "border-coral/35 bg-coral/10 text-ink-primary"
          : "border-border-subtle bg-elevated text-ink-primary"
      }`}
    >
      <span
        style={{
          filter: revealed ? "none" : "blur(5.5px)",
          userSelect: revealed ? "text" : "none",
          transition: "filter 160ms ease",
        }}
      >
        {text}
      </span>
    </button>
  );
}

function SpoilerText({ text }: { text: string }) {
  const parts = text.split(/(\|\|[^|]+\|\|)/g);
  return (
    <span className="whitespace-pre-wrap break-words">
      {parts.map((part, idx) => {
        if (part.startsWith("||") && part.endsWith("||") && part.length > 4) {
          return <SpoilerChip key={idx} text={part.slice(2, -2)} />;
        }
        return <React.Fragment key={idx}>{part}</React.Fragment>;
      })}
    </span>
  );
}

function parseTimestampToIso(raw: unknown): string {
  if (!raw) return "";
  if (typeof raw === "object" && raw !== null && "toDate" in raw) {
    const fn = (raw as { toDate?: () => Date }).toDate;
    if (typeof fn === "function") return fn().toISOString();
  }
  if (typeof raw === "string") return raw;
  return "";
}

function parseMessageDoc(
  id: string,
  raw: Record<string, unknown>
): ClubMessage {
  const reactions: Record<string, string[]> = {};
  if (raw.reactions && typeof raw.reactions === "object") {
    for (const [k, v] of Object.entries(
      raw.reactions as Record<string, unknown>
    )) {
      if (Array.isArray(v)) reactions[k] = v.map(String);
    }
  }
  const reactionsMap: Record<string, string> = {};
  if (raw.reactionsMap && typeof raw.reactionsMap === "object") {
    for (const [k, v] of Object.entries(
      raw.reactionsMap as Record<string, unknown>
    )) {
      if (typeof v === "string" && v) reactionsMap[k] = v;
    }
  }
  const replyRaw =
    raw.replyTo && typeof raw.replyTo === "object"
      ? (raw.replyTo as Record<string, unknown>)
      : null;

  return {
    id,
    senderId: String(raw.senderId || ""),
    senderName: String(raw.senderName || ""),
    senderImage: sanitizeCoverUrl(raw.senderImage),
    content: String(raw.content || raw.text || ""),
    type: String(raw.type || "text"),
    timestampIso: parseTimestampToIso(raw.timestamp || raw.createdAt),
    isPinned: raw.isPinned === true,
    reactions,
    reactionsMap,
    replyTo: replyRaw
      ? {
          messageId: String(replyRaw.messageId || replyRaw.id || ""),
          senderName: String(replyRaw.senderName || ""),
          content: String(replyRaw.content || replyRaw.text || ""),
        }
      : null,
  };
}

export default function ClubDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = use(params);
  const router = useRouter();
  const { user, profile, isAdmin, myActiveSubscriberIds } = useAuth();
  const { t, locale } = useI18n();
  const isTr = locale === "tr";

  const [loading, setLoading] = useState(true);
  const [channel, setChannel] = useState<ChannelDoc | null>(null);
  const [legacyClub, setLegacyClub] = useState<LegacyBookClubDoc | null>(null);

  // Minor +18 guard
  const [minorChecked, setMinorChecked] = useState(false);
  const [isMinorAccount, setIsMinorAccount] = useState(false);

  // Membership & Role
  const [isMember, setIsMember] = useState(false);
  const [myRole, setMyRole] = useState<string>("member");
  const [mutedUntilMs, setMutedUntilMs] = useState<number | null>(null);
  const [joiningBusy, setJoiningBusy] = useState(false);

  // Rooms & Locked Room Verification
  const [rooms, setRooms] = useState<ClubRoom[]>([]);
  const [activeRoom, setActiveRoom] = useState<ClubRoom | null>(null);
  const [unlockedRoomIds, setUnlockedRoomIds] = useState<Set<string>>(
    () => new Set()
  );
  const [passwordModalRoom, setPasswordModalRoom] = useState<ClubRoom | null>(
    null
  );
  const [roomPasswordInput, setRoomPasswordInput] = useState("");
  const [showRoomPassword, setShowRoomPassword] = useState(false);
  const [roomPasswordError, setRoomPasswordError] = useState<string | null>(
    null
  );
  const [verifyingPassword, setVerifyingPassword] = useState(false);
  const [createRoomOpen, setCreateRoomOpen] = useState(false);
  const [newRoomName, setNewRoomName] = useState("");
  const [newRoomType, setNewRoomType] = useState<"text" | "broadcast" | "locked">(
    "text"
  );
  const [newRoomPassword, setNewRoomPassword] = useState("");
  const [creatingRoom, setCreatingRoom] = useState(false);

  // Messages, Older Pagination, Pinned, Search
  const [liveMessages, setLiveMessages] = useState<ClubMessage[]>([]);
  const [olderMessages, setOlderMessages] = useState<ClubMessage[]>([]);
  const [oldestLiveDoc, setOldestLiveDoc] = useState<DocumentSnapshot | null>(
    null
  );
  const [oldestFetchedDoc, setOldestFetchedDoc] =
    useState<DocumentSnapshot | null>(null);
  const [hasMoreOlder, setHasMoreOlder] = useState(false);
  const [loadingOlder, setLoadingOlder] = useState(false);
  const [pinnedMessages, setPinnedMessages] = useState<ClubMessage[]>([]);
  const [pinnedModalOpen, setPinnedModalOpen] = useState(false);
  const [roomSearch, setRoomSearch] = useState("");
  const [replyingTo, setReplyingTo] = useState<{
    messageId: string;
    senderName: string;
    content: string;
  } | null>(null);

  // Draft & Slow Mode live countdown
  const [draft, setDraft] = useState("");
  const [sending, setSending] = useState(false);
  const [slowRemaining, setSlowRemaining] = useState(0);
  const lastSentAtRef = useRef<number>(0);

  // Polls & Sprints
  const [polls, setPolls] = useState<ClubPoll[]>([]);
  const [pollsExpanded, setPollsExpanded] = useState(false);
  const [createPollOpen, setCreatePollOpen] = useState(false);
  const [pollQuestion, setPollQuestion] = useState("");
  const [pollOptions, setPollOptions] = useState(["", ""]);
  const [pollDurationHours, setPollDurationHours] = useState(72);
  const [pollBookOfMonth, setPollBookOfMonth] = useState(false);
  const [creatingPoll, setCreatingPoll] = useState(false);

  const [activeSprint, setActiveSprint] = useState<ClubSprint | null>(null);
  const [sprintNowMs, setSprintNowMs] = useState(() => Date.now());
  const [startSprintOpen, setStartSprintOpen] = useState(false);
  const [sprintTopic, setSprintTopic] = useState("");
  const [sprintMinutes, setSprintMinutes] = useState<15 | 25 | 45>(25);
  const [startingSprint, setStartingSprint] = useState(false);
  const [checkInOpen, setCheckInOpen] = useState(false);
  const [checkInPages, setCheckInPages] = useState(10);
  const [checkingIn, setCheckingIn] = useState(false);

  // Members Directory & Moderation
  const [members, setMembers] = useState<ClubMemberRow[]>([]);
  const [loadingMembers, setLoadingMembers] = useState(false);
  const [memberSearch, setMemberSearch] = useState("");
  const [muteDropdownUid, setMuteDropdownUid] = useState<string | null>(null);

  // Tip Host & Feedback
  const [tipOpen, setTipOpen] = useState(false);
  const [tipAmount, setTipAmount] = useState(15);
  const [customTip, setCustomTip] = useState("");
  const [sendingTip, setSendingTip] = useState(false);
  const [bannerMsg, setBannerMsg] = useState<{
    type: "error" | "success";
    text: string;
  } | null>(null);

  const isPro = isActivePremiumUser(profile);
  const isOwner = Boolean(user && channel && channel.ownerId === user.uid);
  const isClubAdmin = isOwner || myRole === "admin" || isAdmin;
  const isClubStaff = isClubAdmin || myRole === "moderator";

  // 1. Check 13-17 minor status from BOTH users/{uid} & private/account
  useEffect(() => {
    if (!user) {
      setIsMinorAccount(false);
      setMinorChecked(true);
      return;
    }
    let active = true;
    Promise.all([
      getDoc(doc(db, "users", user.uid)).catch(() => null),
      getDoc(doc(db, "users", user.uid, "private", "account")).catch(() => null),
    ]).then(([uSnap, pSnap]) => {
      if (!active) return;
      const uData = (uSnap?.data() || profile || null) as Record<
        string,
        unknown
      > | null;
      const pData = (pSnap?.data() || null) as Record<string, unknown> | null;
      setIsMinorAccount(isMinorFromDocs(uData, pData));
      setMinorChecked(true);
    });
    return () => {
      active = false;
    };
  }, [user, profile]);

  // 2. Load Channel doc (or fallback to legacy book_clubs/{id})
  useEffect(() => {
    let active = true;
    setLoading(true);
    const unsub = onSnapshot(
      doc(db, "channels", id),
      async (snap) => {
        if (!active) return;
        if (snap.exists()) {
          const d = snap.data() as Record<string, unknown>;
          const settings =
            d.settings && typeof d.settings === "object"
              ? (d.settings as Record<string, unknown>)
              : null;
          const slowFromSettings = Number(settings?.slowMode ?? NaN);
          const slowDirect = Number(d.slowModeSeconds ?? NaN);
          const slowModeSeconds = Number.isFinite(slowFromSettings)
            ? slowFromSettings
            : Number.isFinite(slowDirect)
              ? slowDirect
              : 0;
          const ageRating = String(d.ageRating || "").toLowerCase();
          const cat = String(d.category || "general").toLowerCase();
          const minCoinCost = Math.max(0, Number(d.minCoinCost || 0));

          setChannel({
            id: snap.id,
            name: String(d.name || t("bookClubs", "Book Club")),
            description: String(d.description || ""),
            imageUrl: sanitizeCoverUrl(d.imageUrl || d.avatarUrl || d.coverUrl),
            ownerId: String(d.ownerId || ""),
            category: cat || "general",
            type: String(d.type || "general"),
            membersCount: Math.max(0, Number(d.membersCount || 0)),
            slowModeSeconds: Math.max(0, slowModeSeconds),
            isPublic: d.isPublic !== false,
            isVip:
              d.isVip === true ||
              d.vipOnly === true ||
              d.requiresSubscription === true ||
              minCoinCost > 0,
            minCoinCost,
            isMature:
              d.isMature === true ||
              d.isAdult === true ||
              ageRating === "18+" ||
              ageRating === "+18" ||
              ageRating === "mature" ||
              cat === "mature" ||
              cat === "18+" ||
              cat === "+18",
            featuredStoryId: String(d.featuredStoryId || ""),
            featuredStoryTitle: String(d.featuredStoryTitle || ""),
            featuredStoryCover: sanitizeCoverUrl(d.featuredStoryCover),
          });
          setLegacyClub(null);
          setLoading(false);
        } else {
          // Graceful legacy book_clubs fallback
          setChannel(null);
          if (user) {
            try {
              const legacySnap = await getDoc(doc(db, "book_clubs", id));
              if (!active) return;
              if (legacySnap.exists()) {
                const ld = legacySnap.data() as Record<string, unknown>;
                setLegacyClub({
                  id: legacySnap.id,
                  name: String(ld.name || t("bookClubs", "Book Club")),
                  description: String(ld.description || ""),
                  storyId: String(ld.storyId || ""),
                  storyTitle: String(ld.storyTitle || ""),
                  storyCoverUrl: sanitizeCoverUrl(ld.storyCoverUrl),
                  members: Array.isArray(ld.members)
                    ? ld.members.map(String)
                    : [],
                  currentWeek: Number(ld.currentWeek || 1),
                  createdBy: String(ld.createdBy || ""),
                });
              } else {
                setLegacyClub(null);
              }
            } catch {
              setLegacyClub(null);
            }
          }
          setLoading(false);
        }
      },
      () => {
        if (active) setLoading(false);
      }
    );
    return () => {
      active = false;
      unsub();
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [id, user?.uid]);

  // 3. Subscribe to current user's membership, rooms, polls, and active sprint (signed-in only)
  useEffect(() => {
    if (!user || !channel) {
      setIsMember(false);
      setMyRole("member");
      setMutedUntilMs(null);
      setRooms([]);
      setPolls([]);
      setActiveSprint(null);
      return;
    }

    const unsubMember = onSnapshot(
      doc(db, "channels", channel.id, "members", user.uid),
      (snap) => {
        if (snap.exists()) {
          const md = snap.data() as Record<string, unknown>;
          setIsMember(true);
          setMyRole(
            String(
              md.role || (channel.ownerId === user.uid ? "admin" : "member")
            )
          );
          const muted = md.mutedUntil as { toMillis?: () => number } | undefined;
          setMutedUntilMs(muted?.toMillis ? muted.toMillis() : null);
        } else {
          setIsMember(channel.ownerId === user.uid);
          setMyRole(channel.ownerId === user.uid ? "admin" : "member");
          setMutedUntilMs(null);
        }
      },
      () => {}
    );

    const unsubRooms = onSnapshot(
      query(
        collection(db, "channels", channel.id, "rooms"),
        orderBy("createdAt", "asc"),
        limit(30)
      ),
      (snap) => {
        setRooms(
          snap.docs.map((d) => {
            const rd = d.data() as Record<string, unknown>;
            const rType = String(rd.type || "text");
            return {
              id: d.id,
              name: String(rd.name || "room"),
              type: rType,
              isLocked:
                rType === "locked" ||
                rd.isLocked === true ||
                rd.isPasswordProtected === true,
              membersCount: Math.max(0, Number(rd.membersCount || 0)),
            };
          })
        );
      },
      () => {}
    );

    const unsubPolls = onSnapshot(
      query(
        collection(db, "channels", channel.id, "polls"),
        orderBy("createdAt", "desc"),
        limit(5)
      ),
      (snap) => {
        setPolls(
          snap.docs.map((d) => {
            const pd = d.data() as Record<string, unknown>;
            const rawOpts = Array.isArray(pd.options) ? pd.options : [];
            const opts: ClubPollOption[] = rawOpts.map((o, idx) => {
              const rec =
                o && typeof o === "object"
                  ? (o as Record<string, unknown>)
                  : {};
              return {
                id: String(rec.id || `opt_${idx}`),
                label: String(rec.label || rec.text || ""),
                votes: Math.max(0, Number(rec.votes || 0)),
              };
            });
            const voters: Record<string, number> = {};
            if (pd.voters && typeof pd.voters === "object") {
              for (const [k, v] of Object.entries(
                pd.voters as Record<string, unknown>
              )) {
                voters[k] = Number(v);
              }
            }
            return {
              id: d.id,
              question: String(pd.question || ""),
              options: opts,
              voters,
              totalVotes: Math.max(0, Number(pd.totalVotes || 0)),
              status: String(pd.status || "active"),
              isBookOfMonth: pd.isBookOfMonth === true,
            };
          })
        );
      },
      () => {}
    );

    const unsubSprint = onSnapshot(
      doc(db, "channels", channel.id, "sprints", "active"),
      (snap) => {
        if (!snap.exists()) {
          setActiveSprint(null);
          return;
        }
        const sd = snap.data() as Record<string, unknown>;
        const endsRaw = sd.endsAt as { toMillis?: () => number } | undefined;
        const endsAtMs = endsRaw?.toMillis ? endsRaw.toMillis() : 0;
        setActiveSprint({
          startedBy: String(sd.startedBy || ""),
          durationMinutes: Number(sd.durationMinutes || 25),
          goalLabel: String(sd.goalLabel || ""),
          endsAtMs,
          participants: Array.isArray(sd.participants)
            ? sd.participants.map(String)
            : [],
          status: String(sd.status || "active"),
        });
      },
      () => {}
    );

    return () => {
      unsubMember();
      unsubRooms();
      unsubPolls();
      unsubSprint();
    };
  }, [user, channel]);

  // 4. Live 1s countdown ticker for Active Reading Sprint
  useEffect(() => {
    if (!activeSprint || activeSprint.endsAtMs <= Date.now()) return;
    const interval = setInterval(() => {
      setSprintNowMs(Date.now());
    }, 1000);
    return () => clearInterval(interval);
  }, [activeSprint]);

  // 5. Slow Mode live countdown ticker
  useEffect(() => {
    if (slowRemaining <= 0) return;
    const timer = setInterval(() => {
      const elapsed = Math.floor((Date.now() - lastSentAtRef.current) / 1000);
      const total = channel?.slowModeSeconds || 0;
      const left = Math.max(0, total - elapsed);
      setSlowRemaining(left);
      if (left <= 0) clearInterval(timer);
    }, 1000);
    return () => clearInterval(timer);
  }, [slowRemaining, channel?.slowModeSeconds]);

  // 6. Subscribe to active room messages (capped at 30) & load pinned messages
  const refreshPinned = async (channelId: string, roomId: string | null) => {
    if (!user) return;
    try {
      const colRef = roomId
        ? collection(db, "channels", channelId, "rooms", roomId, "messages")
        : collection(db, "channels", channelId, "messages");
      const snap = await getDocs(
        query(colRef, where("isPinned", "==", true), limit(15))
      );
      setPinnedMessages(
        snap.docs.map((d) =>
          parseMessageDoc(d.id, d.data() as Record<string, unknown>)
        )
      );
    } catch {
      setPinnedMessages([]);
    }
  };

  useEffect(() => {
    if (!user || !channel) {
      setLiveMessages([]);
      setOlderMessages([]);
      setPinnedMessages([]);
      return;
    }
    const roomId = activeRoom?.id ?? null;
    setOlderMessages([]);
    setOldestFetchedDoc(null);
    setHasMoreOlder(false);

    const colRef = roomId
      ? collection(db, "channels", channel.id, "rooms", roomId, "messages")
      : collection(db, "channels", channel.id, "messages");

    const unsub = onSnapshot(
      query(colRef, orderBy("timestamp", "desc"), limit(30)),
      (snap) => {
        const parsed = snap.docs
          .map((d) => parseMessageDoc(d.id, d.data() as Record<string, unknown>))
          .reverse();
        setLiveMessages(parsed);
        setOldestLiveDoc(
          snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null
        );
        setHasMoreOlder(snap.docs.length >= 30);
      },
      () => {}
    );

    void refreshPinned(channel.id, roomId);
    return () => unsub();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [user?.uid, channel?.id, activeRoom?.id]);

  // 7. Load Club Members (one-shot cached profiles, cap 40)
  const loadMembers = async (force = false) => {
    if (!user || !channel) return;
    setLoadingMembers(true);
    try {
      const snap = await getDocs(
        query(collection(db, "channels", channel.id, "members"), limit(40))
      );
      const rows: ClubMemberRow[] = await Promise.all(
        snap.docs.map(async (d) => {
          const md = d.data() as Record<string, unknown>;
          const uid = String(md.userId || d.id);
          let name = t("okur", "Reader");
          let profilePic = "";
          const cached = memberProfileCache.get(uid);
          if (!force && cached && Date.now() - cached.fetchedAt < 300_000) {
            name = cached.name;
            profilePic = cached.profilePic;
          } else {
            const uSnap = await getDoc(doc(db, "users", uid)).catch(() => null);
            if (uSnap && uSnap.exists()) {
              const ud = uSnap.data() as Record<string, unknown>;
              name = String(ud.name || ud.username || t("okur", "Reader"));
              profilePic = sanitizeCoverUrl(ud.profilePic || ud.photoURL);
              memberProfileCache.set(uid, {
                name,
                profilePic,
                fetchedAt: Date.now(),
              });
            }
          }
          const mutedRaw = md.mutedUntil as
            | { toMillis?: () => number }
            | undefined;
          return {
            uid,
            role: String(md.role || "member"),
            name,
            profilePic,
            mutedUntilMs: mutedRaw?.toMillis ? mutedRaw.toMillis() : null,
          };
        })
      );
      const roleRank = (m: ClubMemberRow) => {
        if (m.uid === channel.ownerId) return 0;
        if (m.role === "admin") return 1;
        if (m.role === "moderator") return 2;
        return 3;
      };
      rows.sort((a, b) => {
        const diff = roleRank(a) - roleRank(b);
        return diff !== 0 ? diff : a.name.localeCompare(b.name);
      });
      setMembers(rows);
    } finally {
      setLoadingMembers(false);
    }
  };

  useEffect(() => {
    if (user && channel) void loadMembers();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [user?.uid, channel?.id]);

  const checkVipAccess = (): boolean => {
    if (!channel || !channel.isVip) return true;
    if (!user) return false;
    if (channel.ownerId === user.uid || isAdmin || isPro) return true;
    if (myActiveSubscriberIds.has(channel.ownerId)) return true;
    if (channel.minCoinCost > 0) {
      const coins =
        Number(profile?.codexCoins || 0) + Number(profile?.bonusCoins || 0);
      if (coins >= channel.minCoinCost) return true;
    }
    return false;
  };

  // Atomic joinChannel / leaveChannel via runTransaction
  const handleToggleMembership = async () => {
    if (!channel) return;
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/clubs/${channel.id}`)}`);
      return;
    }
    if (isOwner || joiningBusy) return;
    setBannerMsg(null);

    if (!isMember && !checkVipAccess()) {
      setBannerMsg({
        type: "error",
        text:
          channel.minCoinCost > 0
            ? isTr
              ? `Bu VIP kulübe katılmak için Codex Pro, kurucu aboneliği veya en az ${channel.minCoinCost} Coin gerekir.`
              : `Joining this VIP club requires Codex Pro, a host subscription, or at least ${channel.minCoinCost} Coins.`
            : isTr
              ? "Bu VIP kulüp yalnızca Codex Pro üyeleri ve kurucu abonelerine açıktır."
              : "This VIP club is exclusive to Codex Pro members and host subscribers.",
      });
      return;
    }

    setJoiningBusy(true);
    try {
      const channelRef = doc(db, "channels", channel.id);
      const memberRef = doc(db, "channels", channel.id, "members", user.uid);
      const myChannelRef = doc(db, "users", user.uid, "myChannels", channel.id);

      await runTransaction(db, async (tx) => {
        const [mSnap, cSnap] = await Promise.all([
          tx.get(memberRef),
          tx.get(channelRef),
        ]);
        const cur = Math.max(0, Number(cSnap.data()?.membersCount || 0));
        if (isMember) {
          if (!mSnap.exists()) return;
          tx.delete(memberRef);
          tx.update(channelRef, { membersCount: Math.max(0, cur - 1) });
          tx.delete(myChannelRef);
        } else {
          if (mSnap.exists()) return;
          tx.set(memberRef, {
            userId: user.uid,
            role: "member",
            joinedAt: serverTimestamp(),
          });
          tx.update(channelRef, { membersCount: cur + 1 });
          tx.set(myChannelRef, { joinedAt: serverTimestamp() });
        }
      });
      void loadMembers(true);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr
          ? "Üyelik işlemi tamamlanamadı (yasaklı olabilirsiniz)."
          : "Could not update membership.",
      });
    } finally {
      setJoiningBusy(false);
    }
  };

  const unlockedKey = (roomId: string) =>
    `${user?.uid || ""}:${channel?.id || ""}:${roomId}`;

  // Room selection with verifyAndJoinLockedRoom (zero client-side plaintext check)
  const handleSelectRoom = async (room: ClubRoom | null) => {
    if (!channel || !user) return;
    if (!room) {
      setActiveRoom(null);
      return;
    }
    const uKey = unlockedKey(room.id);
    if (!room.isLocked || isOwner || unlockedRoomIds.has(uKey)) {
      setActiveRoom(room);
      return;
    }
    try {
      const memSnap = await getDoc(
        doc(db, "channels", channel.id, "rooms", room.id, "members", user.uid)
      );
      if (memSnap.exists()) {
        setUnlockedRoomIds((prev) => {
          const next = new Set(prev);
          next.add(uKey);
          return next;
        });
        setActiveRoom(room);
        return;
      }
    } catch {
      // fall through to password modal
    }
    setRoomPasswordInput("");
    setShowRoomPassword(false);
    setRoomPasswordError(null);
    setPasswordModalRoom(room);
  };

  const handleVerifyLockedRoom = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!channel || !passwordModalRoom || verifyingPassword) {
      return;
    }
    const cleanPassword = roomPasswordInput.trim();
    if (!cleanPassword) {
      setRoomPasswordError(t("passwordRequired", "Password is required."));
      return;
    }
    setVerifyingPassword(true);
    setRoomPasswordError(null);
    try {
      const verifyFn = httpsCallable<
        { channelId: string; roomId: string; password: string },
        { success: boolean; error?: string }
      >(functions, "verifyAndJoinLockedRoom");
      const res = await verifyFn({
        channelId: channel.id,
        roomId: passwordModalRoom.id,
        password: cleanPassword,
      });
      if (res.data?.success) {
        const unlocked = passwordModalRoom;
        const uKey = unlockedKey(unlocked.id);
        setUnlockedRoomIds((prev) => {
          const next = new Set(prev);
          next.add(uKey);
          return next;
        });
        setPasswordModalRoom(null);
        setRoomPasswordInput("");
        setShowRoomPassword(false);
        setActiveRoom(unlocked);
        setBannerMsg({
          type: "success",
          text: t("webRoomUnlocked", "Room unlocked!"),
        });
      } else {
        setRoomPasswordError(
          t("ecoV2ClubWrongPassword", "Incorrect room password")
        );
      }
    } catch (err: unknown) {
      const code = String(
        (err as { code?: string } | null)?.code || ""
      ).toLowerCase();
      if (code.includes("permission-denied")) {
        setRoomPasswordError(
          t("webRoomAccessDenied", "Access denied or you are banned from this club.")
        );
      } else if (code.includes("not-found")) {
        setRoomPasswordError(
          t("webRoomNotFound", "This room could not be found.")
        );
      } else {
        setRoomPasswordError(
          t("webRoomVerifyFailed", "Could not verify password. Please try again.")
        );
      }
    } finally {
      setVerifyingPassword(false);
    }
  };

  const handleCreateRoom = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!channel || !user || !isClubAdmin || !newRoomName.trim() || creatingRoom) {
      return;
    }
    const cleanName = newRoomName.trim().slice(0, 60);
    const hasPass =
      newRoomType === "locked" && newRoomPassword.trim().length >= 3;
    if (newRoomType === "locked" && !hasPass) {
      setBannerMsg({
        type: "error",
        text: isTr
          ? "Şifreli oda için en az 3 karakterli şifre girin."
          : "Locked rooms require a password of at least 3 characters.",
      });
      return;
    }
    setCreatingRoom(true);
    try {
      const ref = doc(collection(db, "channels", channel.id, "rooms"));
      await setDoc(ref, {
        name: cleanName,
        type: hasPass ? "locked" : newRoomType,
        isLocked: hasPass,
        isPasswordProtected: hasPass,
        membersCount: 1,
        maxCapacity: 0,
        createdAt: serverTimestamp(),
      });
      await setDoc(doc(db, "channels", channel.id, "rooms", ref.id, "members", user.uid), {
        userId: user.uid,
        role: "owner",
        joinedAt: serverTimestamp(),
      });
      if (hasPass) {
        const setPassFn = httpsCallable(functions, "setRoomPassword");
        await setPassFn({
          channelId: channel.id,
          roomId: ref.id,
          password: newRoomPassword.trim(),
        });
      }
      setNewRoomName("");
      setNewRoomPassword("");
      setNewRoomType("text");
      setCreateRoomOpen(false);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Oda oluşturulamadı." : "Could not create room.",
      });
    } finally {
      setCreatingRoom(false);
    }
  };

  // Load older messages via startAfter
  const handleLoadOlder = async () => {
    if (!channel || !user || loadingOlder || !hasMoreOlder) return;
    const cursor = oldestFetchedDoc ?? oldestLiveDoc;
    if (!cursor) return;
    setLoadingOlder(true);
    try {
      const roomId = activeRoom?.id ?? null;
      const colRef = roomId
        ? collection(db, "channels", channel.id, "rooms", roomId, "messages")
        : collection(db, "channels", channel.id, "messages");
      const snap = await getDocs(
        query(colRef, orderBy("timestamp", "desc"), startAfter(cursor), limit(25))
      );
      const nextOlder = snap.docs
        .map((d) => parseMessageDoc(d.id, d.data() as Record<string, unknown>))
        .reverse();
      setOlderMessages((prev) => {
        const seen = new Set(prev.map((m) => m.id));
        return [...nextOlder.filter((m) => !seen.has(m.id)), ...prev];
      });
      setOldestFetchedDoc(
        snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : cursor
      );
      setHasMoreOlder(snap.docs.length >= 25);
    } finally {
      setLoadingOlder(false);
    }
  };

  // Send club message
  const handleSendMessage = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !channel || !isMember || sending) return;
    const content = draft.trim().slice(0, 1500);
    if (!content) return;
    setBannerMsg(null);

    if (mutedUntilMs && mutedUntilMs > Date.now()) {
      setBannerMsg({
        type: "error",
        text: isTr
          ? `Susturuldunuz (${new Date(mutedUntilMs).toLocaleString()}).`
          : `You are muted until ${new Date(mutedUntilMs).toLocaleString()}.`,
      });
      return;
    }

    const effectiveCooldown = Math.max(2, channel.slowModeSeconds);
    const elapsed = Math.floor((Date.now() - lastSentAtRef.current) / 1000);
    if (lastSentAtRef.current > 0 && elapsed < effectiveCooldown) {
      const left = effectiveCooldown - elapsed;
      setSlowRemaining(left);
      return;
    }

    if (isMinorAccount && containsBlockedMinorContactInfo(content)) {
      setBannerMsg({
        type: "error",
        text: isTr
          ? "13–17 yaş güvenliği nedeniyle harici bağlantı ve telefon numarası paylaşımı engellenmiştir."
          : "External links and phone numbers are blocked under 13–17 child safety.",
      });
      return;
    }

    setSending(true);
    try {
      const senderName =
        profile?.name ||
        user.displayName ||
        user.email?.split("@")[0] ||
        t("okur", "Reader");
      const senderImage = profile?.profilePic || user.photoURL || "";
      const roomId = activeRoom?.id ?? null;
      const colRef = roomId
        ? collection(db, "channels", channel.id, "rooms", roomId, "messages")
        : collection(db, "channels", channel.id, "messages");

      const payload = {
        senderId: user.uid,
        senderName,
        senderImage,
        content,
        type: "text",
        timestamp: serverTimestamp(),
        replyTo: replyingTo,
        reactions: {},
        isPinned: false,
      };
      await addDoc(colRef, payload);

      if (!roomId) {
        await updateDoc(doc(db, "channels", channel.id), {
          lastMessage: {
            senderId: user.uid,
            senderName,
            senderImage,
            content,
            type: "text",
          },
        }).catch(() => {});
      }

      lastSentAtRef.current = Date.now();
      if (channel.slowModeSeconds > 0) {
        setSlowRemaining(channel.slowModeSeconds);
      }
      setDraft("");
      setReplyingTo(null);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Mesaj gönderilemedi." : "Could not send message.",
      });
    } finally {
      setSending(false);
    }
  };

  // Pin / Unpin message (owner / admin / moderator)
  const handleTogglePin = async (msg: ClubMessage) => {
    if (!channel || !isClubStaff) return;
    const roomId = activeRoom?.id ?? null;
    const ref = roomId
      ? doc(db, "channels", channel.id, "rooms", roomId, "messages", msg.id)
      : doc(db, "channels", channel.id, "messages", msg.id);
    try {
      await updateDoc(ref, { isPinned: !msg.isPinned });
      void refreshPinned(channel.id, roomId);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr
          ? "Mesaj sabitleme yetkiniz bulunmuyor."
          : "Permission denied for pinning messages.",
      });
    }
  };

  // Delete message (sender OR owner/admin/moderator)
  const handleDeleteMessage = async (msg: ClubMessage) => {
    if (!channel || !user) return;
    if (msg.senderId !== user.uid && !isClubStaff) return;
    const roomId = activeRoom?.id ?? null;
    const ref = roomId
      ? doc(db, "channels", channel.id, "rooms", roomId, "messages", msg.id)
      : doc(db, "channels", channel.id, "messages", msg.id);
    try {
      await deleteDoc(ref);
      setOlderMessages((prev) => prev.filter((m) => m.id !== msg.id));
      if (msg.isPinned) void refreshPinned(channel.id, roomId);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Mesaj silinemedi." : "Could not delete message.",
      });
    }
  };

  // Toggle reaction ON/OFF atomically (<= 1 affected key in reactions per Firestore rules)
  const handleToggleReaction = async (msg: ClubMessage, emoji: string) => {
    if (!channel || !user || !isMember) return;
    const roomId = activeRoom?.id ?? null;
    const ref = roomId
      ? doc(db, "channels", channel.id, "rooms", roomId, "messages", msg.id)
      : doc(db, "channels", channel.id, "messages", msg.id);
    try {
      await runTransaction(db, async (tx) => {
        const snap = await tx.get(ref);
        if (!snap.exists()) return;
        const data = snap.data() as Record<string, unknown>;
        const reactions: Record<string, string[]> = {};
        if (data.reactions && typeof data.reactions === "object") {
          for (const [k, v] of Object.entries(
            data.reactions as Record<string, unknown>
          )) {
            if (Array.isArray(v)) reactions[k] = v.map(String);
          }
        }
        const rMap =
          data.reactionsMap && typeof data.reactionsMap === "object"
            ? (data.reactionsMap as Record<string, string>)
            : {};
        const list = [...(reactions[emoji] || [])];
        const already = rMap[user.uid] === emoji || list.includes(user.uid);
        if (already) {
          const next = list.filter((u) => u !== user.uid);
          if (next.length === 0) delete reactions[emoji];
          else reactions[emoji] = next;
          tx.update(ref, {
            reactions,
            [`reactionsMap.${user.uid}`]: deleteField(),
          });
        } else {
          if (!list.includes(user.uid)) list.push(user.uid);
          reactions[emoji] = list;
          tx.update(ref, {
            reactions,
            [`reactionsMap.${user.uid}`]: emoji,
          });
        }
      });
    } catch {
      // ignore reaction conflict
    }
  };

  // Polls handlers
  const handleCreatePoll = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!channel || !pollQuestion.trim() || creatingPoll) return;
    const cleanOpts = pollOptions.map((o) => o.trim()).filter(Boolean);
    if (cleanOpts.length < 2) return;
    setCreatingPoll(true);
    try {
      const fn = httpsCallable(functions, "createClubPoll");
      await fn({
        channelId: channel.id,
        question: pollQuestion.trim(),
        options: cleanOpts.map((label) => ({ label })),
        durationHours: pollDurationHours,
        isBookOfMonth: pollBookOfMonth,
      });
      setPollQuestion("");
      setPollOptions(["", ""]);
      setPollBookOfMonth(false);
      setCreatePollOpen(false);
      setPollsExpanded(true);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr
          ? "Anket oluşturulamadı (kulüp yöneticisi yetkisi gerekir)."
          : "Could not create poll (club admin role required).",
      });
    } finally {
      setCreatingPoll(false);
    }
  };

  const handleVotePoll = async (
    pollId: string,
    optionIndex: number,
    closePoll = false
  ) => {
    if (!channel || !user || !isMember) return;
    try {
      const fn = httpsCallable(functions, "voteClubPoll");
      await fn({
        channelId: channel.id,
        pollId,
        optionIndex,
        closePoll,
      });
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Oy kaydedilemedi." : "Could not record vote.",
      });
    }
  };

  // Reading Sprint handlers
  const handleStartSprint = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!channel || !user || !isMember || startingSprint) return;
    setStartingSprint(true);
    try {
      const fn = httpsCallable(functions, "startReadingSprint");
      await fn({
        channelId: channel.id,
        durationMinutes: sprintMinutes,
        goalLabel: sprintTopic.trim(),
      });
      setSprintTopic("");
      setStartSprintOpen(false);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Sprint başlatılamadı." : "Could not start sprint.",
      });
    } finally {
      setStartingSprint(false);
    }
  };

  const handleCheckInSprint = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!channel || !user || !isMember || checkingIn) return;
    setCheckingIn(true);
    try {
      const now = new Date();
      const dateKey = `${now.getUTCFullYear()}-${String(
        now.getUTCMonth() + 1
      ).padStart(2, "0")}-${String(now.getUTCDate()).padStart(2, "0")}`;
      const fn = httpsCallable<
        { channelId: string; pagesRead: number; dateKey: string },
        { success: boolean; bonusCoinsAwarded?: number }
      >(functions, "checkInReadingSprint");
      const res = await fn({
        channelId: channel.id,
        pagesRead: checkInPages,
        dateKey,
      });
      setCheckInOpen(false);
      const bonus = Number(res.data?.bonusCoinsAwarded || 0);
      setBannerMsg({
        type: "success",
        text:
          bonus > 0
            ? isTr
              ? `Sprinte katıldın! +${bonus} Bonus Coin & +25 XP kazandın.`
              : `Checked into sprint! Earned +${bonus} Bonus Coin & +25 XP.`
            : isTr
              ? "Sprint ilerlemen kaydedildi!"
              : "Sprint progress saved!",
      });
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Check-in yapılamadı." : "Could not check in to sprint.",
      });
    } finally {
      setCheckingIn(false);
    }
  };

  // Member Moderation handlers (Role, Mute duration, Unmute, Kick, Ban)
  const handleSetMemberRole = async (
    target: ClubMemberRow,
    nextRole: "admin" | "moderator" | "member"
  ) => {
    if (!channel || !isClubAdmin || target.uid === channel.ownerId) return;
    try {
      await updateDoc(doc(db, "channels", channel.id, "members", target.uid), {
        role: nextRole,
      });
      setMembers((prev) =>
        prev.map((m) => (m.uid === target.uid ? { ...m, role: nextRole } : m))
      );
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Rol güncellenemedi." : "Could not update member role.",
      });
    }
  };

  const handleMuteMember = async (target: ClubMemberRow, durationMs: number) => {
    if (!channel || !isClubAdmin || target.uid === channel.ownerId) return;
    const untilDate = new Date(Date.now() + durationMs);
    try {
      await updateDoc(doc(db, "channels", channel.id, "members", target.uid), {
        mutedUntil: Timestamp.fromDate(untilDate),
      });
      setMembers((prev) =>
        prev.map((m) =>
          m.uid === target.uid ? { ...m, mutedUntilMs: untilDate.getTime() } : m
        )
      );
      setMuteDropdownUid(null);
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Kullanıcı susturulamadı." : "Could not mute member.",
      });
    }
  };

  const handleUnmuteMember = async (target: ClubMemberRow) => {
    if (!channel || !isClubAdmin || target.uid === channel.ownerId) return;
    try {
      await updateDoc(doc(db, "channels", channel.id, "members", target.uid), {
        mutedUntil: deleteField(),
      });
      setMembers((prev) =>
        prev.map((m) =>
          m.uid === target.uid ? { ...m, mutedUntilMs: null } : m
        )
      );
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Susturma kaldırılamadı." : "Could not unmute member.",
      });
    }
  };

  const handleKickMember = async (target: ClubMemberRow) => {
    if (!channel || !isClubAdmin || target.uid === channel.ownerId) return;
    try {
      const clubRef = doc(db, "channels", channel.id);
      const memRef = doc(db, "channels", channel.id, "members", target.uid);
      await runTransaction(db, async (tx) => {
        const [mSnap, cSnap] = await Promise.all([
          tx.get(memRef),
          tx.get(clubRef),
        ]);
        if (!mSnap.exists()) return;
        const cur = Math.max(0, Number(cSnap.data()?.membersCount || 1));
        tx.delete(memRef);
        tx.update(clubRef, { membersCount: Math.max(0, cur - 1) });
      });
      deleteDoc(doc(db, "users", target.uid, "myChannels", channel.id)).catch(
        () => {}
      );
      setMembers((prev) => prev.filter((m) => m.uid !== target.uid));
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Üye çıkarılamadı." : "Could not kick member.",
      });
    }
  };

  const handleBanMember = async (target: ClubMemberRow) => {
    if (!channel || !user || !isClubAdmin || target.uid === channel.ownerId) {
      return;
    }
    try {
      const clubRef = doc(db, "channels", channel.id);
      const memRef = doc(db, "channels", channel.id, "members", target.uid);
      const banRef = doc(db, "channels", channel.id, "bans", target.uid);
      await runTransaction(db, async (tx) => {
        const [mSnap, cSnap] = await Promise.all([
          tx.get(memRef),
          tx.get(clubRef),
        ]);
        const cur = Math.max(0, Number(cSnap.data()?.membersCount || 0));
        tx.set(banRef, {
          userId: target.uid,
          bannedBy: user.uid,
          bannedAt: serverTimestamp(),
        });
        if (mSnap.exists()) {
          tx.delete(memRef);
          tx.update(clubRef, { membersCount: Math.max(0, cur - 1) });
        }
      });
      deleteDoc(doc(db, "users", target.uid, "myChannels", channel.id)).catch(
        () => {}
      );
      setMembers((prev) => prev.filter((m) => m.uid !== target.uid));
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Üye yasaklanamadı." : "Could not ban member.",
      });
    }
  };

  const handleUpdateSlowMode = async (secs: number) => {
    if (!channel || !isClubAdmin) return;
    await updateDoc(doc(db, "channels", channel.id), {
      "settings.slowMode": secs,
      slowModeSeconds: secs,
    }).catch(() => {});
  };

  const handleSendTip = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!channel || !user || isOwner || sendingTip) return;
    const parsed = parseInt(customTip.trim(), 10);
    const amount = Number.isInteger(parsed) && parsed > 0 ? parsed : tipAmount;
    if (amount < 1 || amount > 10000) return;
    setSendingTip(true);
    try {
      const tipFn = httpsCallable<
        {
          authorId: string;
          amount: number;
          storyId?: string;
          storyTitle: string;
          chapterTitle: string;
        },
        { success: boolean; message?: string }
      >(functions, "sendTip");
      const res = await tipFn({
        authorId: channel.ownerId,
        amount,
        ...(channel.featuredStoryId ? { storyId: channel.featuredStoryId } : {}),
        storyTitle: channel.name,
        chapterTitle: "Book Club Host Tip",
      });
      setTipOpen(false);
      setCustomTip("");
      if (res.data?.success === false) {
        setBannerMsg({
          type: "error",
          text:
            res.data.message ||
            (isTr ? "Yetersiz Coin bakiyesi." : "Insufficient coin balance."),
        });
      } else {
        setBannerMsg({
          type: "success",
          text: isTr
            ? `Kurucuya ${amount} Coin bahşiş gönderildi!`
            : `Sent ${amount} Coin tip to the club host!`,
        });
      }
    } catch {
      setBannerMsg({
        type: "error",
        text: isTr ? "Bahşiş gönderilemedi." : "Could not send tip.",
      });
    } finally {
      setSendingTip(false);
    }
  };

  if (loading || !minorChecked) {
    return (
      <div className="mx-auto max-w-[1220px] px-4 py-12">
        <div className="folio-bento h-72 animate-pulse bg-elevated" />
      </div>
    );
  }

  // Legacy book_clubs fallback view
  if (!channel && legacyClub) {
    const joinedLegacy = Boolean(user && legacyClub.members.includes(user.uid));
    return (
      <div className="mx-auto max-w-[960px] px-4 py-8 space-y-6">
        <Link
          prefetch={false}
          href="/clubs"
          className="inline-flex items-center gap-1.5 text-xs font-bold text-ink-secondary hover:text-coral"
        >
          <ArrowLeft className="h-4 w-4" />
          <span>{t("webBookClubs", "Book Clubs")}</span>
        </Link>
        <section className="folio-bento p-6 sm:p-8 flex flex-col md:flex-row justify-between gap-6 items-start">
          <div className="space-y-3 flex-1">
            <span className="folio-badge folio-badge-coral uppercase">
              {t("webWeekNumberUpper", "WEEK {week}", {
                week: legacyClub.currentWeek,
              })}
            </span>
            <h1 className="folio-display text-2xl sm:text-3xl font-extrabold">
              {legacyClub.name}
            </h1>
            {legacyClub.description && (
              <p className="text-sm text-ink-secondary">
                {legacyClub.description}
              </p>
            )}
            <button
              type="button"
              onClick={async () => {
                if (!user) {
                  router.push(
                    `/login?next=${encodeURIComponent(`/clubs/${legacyClub.id}`)}`
                  );
                  return;
                }
                await updateDoc(doc(db, "book_clubs", legacyClub.id), {
                  members: joinedLegacy
                    ? arrayRemove(user.uid)
                    : arrayUnion(user.uid),
                });
                setLegacyClub((prev) =>
                  prev
                    ? {
                        ...prev,
                        members: joinedLegacy
                          ? prev.members.filter((m) => m !== user.uid)
                          : [...prev.members, user.uid],
                      }
                    : null
                );
              }}
              className={`folio-btn !py-2 !px-5 !text-xs cursor-pointer ${
                joinedLegacy ? "folio-btn-outline" : "folio-btn-coral"
              }`}
            >
              {joinedLegacy
                ? t("webLeaveClub", "Leave Club")
                : t("webJoinClub", "Join Club")}
            </button>
          </div>
          {legacyClub.storyId && legacyClub.storyTitle && (
            <Link
              prefetch={false}
              href={`/story/${legacyClub.storyId}`}
              className="folio-bento-elevated p-4 w-full md:w-[280px] flex items-center gap-3 hover:border-coral"
            >
              <SafeImg
                src={legacyClub.storyCoverUrl}
                alt={legacyClub.storyTitle}
                className="h-20 w-14 rounded-[8px] object-cover"
                fallback={<BookOpen className="h-6 w-6 text-coral" />}
              />
              <div className="min-w-0">
                <div className="folio-display text-sm font-bold line-clamp-2">
                  {legacyClub.storyTitle}
                </div>
                <span className="text-xs text-coral font-semibold inline-flex items-center gap-1 mt-1">
                  {t("readNow", "Read")} <ArrowRight className="h-3 w-3" />
                </span>
              </div>
            </Link>
          )}
        </section>
      </div>
    );
  }

  if (!channel) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16 text-center space-y-4">
        <h1 className="folio-display text-2xl font-bold">
          {t("webNoClubsYet", "Club not found")}
        </h1>
        <Link prefetch={false} href="/clubs" className="folio-btn folio-btn-coral">
          {t("webBookClubs", "Book Clubs")}
        </Link>
      </div>
    );
  }

  // 13-17 Minor +18 Mature Club Safety Gate
  if (channel.isMature && (isMinorAccount || !user)) {
    return (
      <div className="mx-auto max-w-[620px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-2xl bg-amber-500/15 text-amber-500">
            <ShieldAlert className="h-7 w-7" />
          </div>
          <h1 className="folio-display text-2xl font-bold text-ink-primary">
            {isTr ? "+18 Yetişkin Kulübü Koruması" : "+18 Mature Club Protection"}
          </h1>
          <p className="text-sm text-ink-secondary">
            {!user
              ? isTr
                ? "Bu +18 kitap kulübünü görüntülemek için 18+ doğrulanmış hesabınızla giriş yapın."
                : "Sign in with an 18+ account to access this mature book club."
              : isTr
                ? "13–17 yaş çocuk güvenliği kuralları kapsamında +18 kitap kulüplerine erişim kısıtlanmıştır."
                : "Access to +18 mature book clubs is restricted under 13–17 child safety protection."}
          </p>
          <div className="flex justify-center gap-2 pt-2">
            <Link prefetch={false} href="/clubs" className="folio-btn folio-btn-outline">
              {t("webBookClubs", "Book Clubs")}
            </Link>
            {!user && (
              <Link
                prefetch={false}
                href={`/login?next=${encodeURIComponent(`/clubs/${channel.id}`)}`}
                className="folio-btn folio-btn-coral"
              >
                {t("login", "Sign In")}
              </Link>
            )}
          </div>
        </div>
      </div>
    );
  }

  // Merge older + live messages deduplicated
  const liveIds = new Set(liveMessages.map((m) => m.id));
  const mergedMessages = [
    ...olderMessages.filter((m) => !liveIds.has(m.id)),
    ...liveMessages,
  ];
  const searchClean = roomSearch.trim().toLowerCase();
  const displayedMessages = searchClean
    ? mergedMessages.filter(
        (m) =>
          m.content.toLowerCase().includes(searchClean) ||
          m.senderName.toLowerCase().includes(searchClean)
      )
    : mergedMessages;

  const isBroadcastBlocked =
    (activeRoom?.type === "broadcast" || channel.type === "announcement") &&
    !isClubStaff;
  const activePolls = polls.filter((p) => p.status === "active");
  const sprintRemainingSec =
    activeSprint && activeSprint.endsAtMs > sprintNowMs
      ? Math.max(0, Math.floor((activeSprint.endsAtMs - sprintNowMs) / 1000))
      : 0;
  const sprintMins = String(Math.floor(sprintRemainingSec / 60)).padStart(2, "0");
  const sprintSecs = String(sprintRemainingSec % 60).padStart(2, "0");
  const joinedSprint = Boolean(
    user && activeSprint?.participants.includes(user.uid)
  );
  const filteredMembers = members.filter((m) =>
    !memberSearch.trim()
      ? true
      : m.name.toLowerCase().includes(memberSearch.trim().toLowerCase())
  );

  return (
    <div className="mx-auto max-w-[1280px] px-4 py-6 sm:px-6 lg:px-8 space-y-5">
      <div className="flex items-center justify-between gap-3">
        <Link
          prefetch={false}
          href="/clubs"
          className="inline-flex items-center gap-1.5 text-xs font-bold text-ink-secondary hover:text-coral"
        >
          <ArrowLeft className="h-4 w-4" />
          <span>{t("webBookClubs", "Book Clubs")}</span>
        </Link>
        {bannerMsg && (
          <div
            className={`rounded-full border px-3 py-1 text-xs font-semibold flex items-center gap-2 ${
              bannerMsg.type === "error"
                ? "border-red-500/40 bg-red-500/10 text-red-500"
                : "border-emerald-500/40 bg-emerald-500/10 text-emerald-500"
            }`}
          >
            <span>{bannerMsg.text}</span>
            <button
              type="button"
              onClick={() => setBannerMsg(null)}
              className="cursor-pointer"
            >
              <X className="h-3.5 w-3.5" />
            </button>
          </div>
        )}
      </div>

      {/* Club Header Hero */}
      <section className="rounded-[22px] border border-border-subtle bg-[#0E1017] text-[#FAF7F2] p-5 sm:p-7 flex flex-col lg:flex-row justify-between gap-5 items-start">
        <div className="flex items-start gap-4 flex-1 min-w-0">
          <div className="h-16 w-16 sm:h-20 sm:w-20 rounded-[18px] overflow-hidden border border-[#F97316]/45 bg-[#161923] shrink-0 flex items-center justify-center">
            <SafeImg
              src={channel.imageUrl}
              alt={channel.name}
              className="h-full w-full object-cover"
              fallback={<BookOpen className="h-7 w-7 text-[#F97316]" />}
            />
          </div>
          <div className="space-y-2 min-w-0 flex-1">
            <div className="flex flex-wrap items-center gap-1.5">
              <span className="rounded-[6px] border border-[#F97316]/40 bg-[#F97316]/15 px-2 py-0.5 folio-mono text-[10px] font-bold uppercase text-[#F97316]">
                {channel.category}
              </span>
              {channel.isVip && (
                <span className="inline-flex items-center gap-1 rounded-[6px] border border-amber-400/50 bg-amber-400/15 px-2 py-0.5 folio-mono text-[10px] font-bold text-amber-400">
                  <Crown className="h-3 w-3" />
                  {channel.minCoinCost > 0
                    ? `VIP · ${channel.minCoinCost}`
                    : "VIP"}
                </span>
              )}
              {channel.isMature && (
                <span className="rounded-[6px] bg-red-500/20 px-2 py-0.5 folio-mono text-[10px] font-bold text-red-400">
                  +18
                </span>
              )}
              <span className="inline-flex items-center gap-1 rounded-[6px] border border-white/15 bg-white/5 px-2 py-0.5 folio-mono text-[10px] text-white/80">
                <Users className="h-3 w-3" /> {channel.membersCount}
              </span>
              {channel.slowModeSeconds > 0 && (
                <span className="inline-flex items-center gap-1 rounded-[6px] border border-white/15 bg-white/5 px-2 py-0.5 folio-mono text-[10px] text-amber-300">
                  <Clock className="h-3 w-3" /> {channel.slowModeSeconds}s
                </span>
              )}
            </div>
            <h1 className="folio-display text-2xl sm:text-3xl font-extrabold text-[#FAF7F2] truncate">
              {channel.name}
            </h1>
            {channel.description && (
              <p className="text-xs sm:text-sm text-[#B2B7C4] max-w-2xl line-clamp-2">
                {channel.description}
              </p>
            )}
            <div className="flex flex-wrap items-center gap-2 pt-1">
              {!isOwner && (
                <button
                  type="button"
                  disabled={joiningBusy}
                  onClick={() => void handleToggleMembership()}
                  className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer disabled:opacity-50 ${
                    isMember
                      ? "!bg-white/10 !text-white !border-white/20"
                      : "folio-btn-coral"
                  }`}
                >
                  {joiningBusy ? (
                    <Loader2 className="h-3.5 w-3.5 animate-spin" />
                  ) : isMember ? (
                    t("webLeaveClub", "Leave Club")
                  ) : (
                    t("webJoinClub", "Join Club")
                  )}
                </button>
              )}
              {user && !isOwner && channel.ownerId && (
                <button
                  type="button"
                  onClick={() => setTipOpen(true)}
                  className="folio-btn !py-2 !px-3.5 !text-xs !bg-amber-500/20 !text-amber-300 !border-amber-400/40 hover:!bg-amber-500/30 cursor-pointer"
                >
                  <Gift className="h-3.5 w-3.5" />
                  <span>{isTr ? "Kurucuya Bahşiş" : "Tip Host"}</span>
                </button>
              )}
              {isMember && (
                <button
                  type="button"
                  onClick={() => setStartSprintOpen(true)}
                  className="folio-btn !py-2 !px-3.5 !text-xs !bg-white/10 !text-white !border-white/15 hover:!bg-white/15 cursor-pointer"
                >
                  <Timer className="h-3.5 w-3.5 text-[#F97316]" />
                  <span>{isTr ? "Okuma Sprinti" : "Reading Sprint"}</span>
                </button>
              )}
              {isClubStaff && (
                <button
                  type="button"
                  onClick={() => setCreatePollOpen(true)}
                  className="folio-btn !py-2 !px-3.5 !text-xs !bg-white/10 !text-white !border-white/15 hover:!bg-white/15 cursor-pointer"
                >
                  <BarChart3 className="h-3.5 w-3.5 text-teal-400" />
                  <span>{isTr ? "Anket Oluştur" : "Create Poll"}</span>
                </button>
              )}
            </div>
          </div>
        </div>

        {/* Book of the Week Spotlight */}
        {channel.featuredStoryId && channel.featuredStoryTitle && (
          <Link
            prefetch={false}
            href={`/story/${encodeURIComponent(channel.featuredStoryId)}`}
            className="rounded-[16px] border border-white/15 bg-white/5 p-3.5 w-full lg:w-[290px] shrink-0 flex items-center gap-3 hover:border-[#F97316] transition-colors group"
          >
            <div className="h-20 w-14 shrink-0 rounded-[8px] overflow-hidden bg-white/10">
              <SafeImg
                src={channel.featuredStoryCover}
                alt={channel.featuredStoryTitle}
                className="h-full w-full object-cover"
                fallback={<BookOpen className="h-5 w-5 text-[#F97316] m-auto" />}
              />
            </div>
            <div className="min-w-0 flex-1 space-y-1">
              <span className="folio-mono text-[9.5px] font-bold uppercase text-[#F97316]">
                {t("bookClubBookOfWeek", "CURRENTLY READING")}
              </span>
              <div className="folio-display text-sm font-bold text-[#FAF7F2] line-clamp-2 group-hover:text-[#F97316]">
                {channel.featuredStoryTitle}
              </div>
              <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-white/75">
                <span>{t("readNow", "Read")}</span>
                <ArrowRight className="h-3 w-3 text-[#F97316]" />
              </span>
            </div>
          </Link>
        )}
      </section>

      {/* Live Reading Sprint Banner */}
      {sprintRemainingSec > 0 && activeSprint && (
        <div className="rounded-[16px] border border-[#F97316]/50 bg-[#0E1017] text-[#FAF7F2] px-4 py-3 flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-3 min-w-0">
            <span className="rounded-[10px] bg-[#F97316]/20 border border-[#F97316]/50 px-3 py-1.5 folio-mono text-sm font-extrabold text-[#F97316]">
              {sprintMins}:{sprintSecs}
            </span>
            <div className="min-w-0">
              <div className="text-sm font-bold flex items-center gap-1.5 truncate">
                <Flame className="h-4 w-4 text-[#F97316] shrink-0" />
                <span className="truncate">
                  {activeSprint.goalLabel ||
                    (isTr ? "Canlı Okuma Sprinti" : "Live Reading Sprint")}
                </span>
              </div>
              <div className="folio-mono text-[11px] text-white/70">
                {activeSprint.participants.length}{" "}
                {isTr ? "okur sprintte" : "readers in sprint"}
              </div>
            </div>
          </div>
          {isMember && (
            <button
              type="button"
              onClick={() => setCheckInOpen(true)}
              className={`folio-btn !py-1.5 !px-4 !text-xs cursor-pointer ${
                joinedSprint
                  ? "!bg-emerald-600 !text-white !border-emerald-500"
                  : "folio-btn-coral"
              }`}
            >
              {joinedSprint
                ? isTr
                  ? "Check-In (+Ödül)"
                  : "Check In (+Reward)"
                : isTr
                  ? "Sprinte Katıl"
                  : "Join Sprint"}
            </button>
          )}
        </div>
      )}

      {/* Active Club Polls Bar */}
      {activePolls.length > 0 && (
        <div className="folio-bento p-4 space-y-3 border-petrol/40">
          <button
            type="button"
            onClick={() => setPollsExpanded((v) => !v)}
            className="w-full flex items-center justify-between gap-2 text-left cursor-pointer"
          >
            <div className="flex items-center gap-2 min-w-0">
              <BarChart3 className="h-4 w-4 text-petrol shrink-0" />
              <span className="text-sm font-bold text-ink-primary truncate">
                {activePolls[0].question}
              </span>
            </div>
            <span className="folio-mono text-[11px] text-ink-muted shrink-0">
              {activePolls[0].totalVotes} {isTr ? "oy" : "votes"} ·{" "}
              {pollsExpanded ? "▲" : "▼"}
            </span>
          </button>

          {pollsExpanded && (
            <div className="space-y-4 pt-1">
              {activePolls.slice(0, 2).map((poll) => {
                const myIdx = user ? poll.voters[user.uid] : undefined;
                return (
                  <div key={poll.id} className="space-y-2">
                    {activePolls.length > 1 && (
                      <div className="text-xs font-bold text-ink-primary">
                        {poll.question}
                      </div>
                    )}
                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                      {poll.options.map((opt, idx) => {
                        const pct =
                          poll.totalVotes > 0
                            ? Math.round((opt.votes / poll.totalVotes) * 100)
                            : 0;
                        const picked = myIdx === idx;
                        return (
                          <button
                            key={opt.id}
                            type="button"
                            disabled={!isMember}
                            onClick={() => void handleVotePoll(poll.id, idx)}
                            className={`rounded-[12px] border p-2.5 text-left transition-colors cursor-pointer disabled:cursor-default ${
                              picked
                                ? "border-coral bg-coral/10"
                                : "border-border-subtle bg-elevated/70 hover:border-coral/50"
                            }`}
                          >
                            <div className="flex items-center justify-between gap-2 text-xs">
                              <span className="font-semibold text-ink-primary truncate">
                                {opt.label}
                              </span>
                              <span className="folio-mono text-[10.5px] text-ink-muted shrink-0">
                                {pct}% ({opt.votes})
                              </span>
                            </div>
                            <div className="mt-1.5 h-1.5 w-full rounded-full bg-border-subtle overflow-hidden">
                              <div
                                className={`h-full rounded-full ${
                                  picked ? "bg-coral" : "bg-petrol"
                                }`}
                                style={{ width: `${pct}%` }}
                              />
                            </div>
                          </button>
                        );
                      })}
                    </div>
                    {isOwner && (
                      <div className="flex justify-end">
                        <button
                          type="button"
                          onClick={() => void handleVotePoll(poll.id, 0, true)}
                          className="folio-mono text-[10.5px] font-bold text-red-500 hover:underline cursor-pointer"
                        >
                          {isTr ? "Anketi Kapat" : "Close Poll"}
                        </button>
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* Main 3-Column Workspace: Rooms | Live Chat | Members & Moderation */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-start">
        {/* Rooms Sidebar */}
        <aside className="lg:col-span-3 folio-bento p-4 space-y-3">
          <div className="flex items-center justify-between">
            <h2 className="folio-mono text-[11px] font-bold uppercase text-ink-muted">
              {isTr ? "Kulüp Odaları" : "Club Rooms"}
            </h2>
            {isClubAdmin && (
              <button
                type="button"
                onClick={() => setCreateRoomOpen(true)}
                className="inline-flex items-center gap-1 text-[11px] font-bold text-coral hover:underline cursor-pointer"
              >
                <Plus className="h-3.5 w-3.5" />
                {isTr ? "Oda" : "Room"}
              </button>
            )}
          </div>

          <div className="space-y-1">
            <button
              type="button"
              onClick={() => void handleSelectRoom(null)}
              className={`w-full flex items-center gap-2 rounded-[10px] px-3 py-2 text-xs font-semibold transition-colors cursor-pointer ${
                !activeRoom
                  ? "bg-coral/15 text-coral border border-coral/40"
                  : "text-ink-secondary hover:bg-elevated"
              }`}
            >
              <Hash className="h-3.5 w-3.5 shrink-0" />
              <span className="truncate">{isTr ? "genel" : "general"}</span>
            </button>
            {rooms.map((room) => {
              const selected = activeRoom?.id === room.id;
              return (
                <button
                  key={room.id}
                  type="button"
                  onClick={() => void handleSelectRoom(room)}
                  className={`w-full flex items-center justify-between gap-2 rounded-[10px] px-3 py-2 text-xs font-semibold transition-colors cursor-pointer ${
                    selected
                      ? "bg-coral/15 text-coral border border-coral/40"
                      : "text-ink-secondary hover:bg-elevated"
                  }`}
                >
                  <span className="flex items-center gap-2 min-w-0">
                    {room.isLocked ? (
                      isOwner || unlockedRoomIds.has(unlockedKey(room.id)) ? (
                        <LockOpen className="h-3.5 w-3.5 text-emerald-500 shrink-0" />
                      ) : (
                        <Lock className="h-3.5 w-3.5 text-[#F97316] shrink-0" />
                      )
                    ) : room.type === "broadcast" ? (
                      <Megaphone className="h-3.5 w-3.5 text-petrol shrink-0" />
                    ) : (
                      <Hash className="h-3.5 w-3.5 shrink-0" />
                    )}
                    <span className="truncate">{room.name}</span>
                  </span>
                  {room.membersCount > 0 && (
                    <span className="folio-mono text-[10px] text-ink-muted">
                      {room.membersCount}
                    </span>
                  )}
                </button>
              );
            })}
          </div>

          {/* Slow Mode Control for Owner/Admin */}
          {isClubAdmin && (
            <div className="pt-3 border-t border-border-subtle space-y-1.5">
              <div className="flex items-center justify-between text-[11px] font-bold text-ink-muted">
                <span className="inline-flex items-center gap-1">
                  <Clock className="h-3 w-3 text-coral" />
                  {isTr ? "Yavaş Mod" : "Slow Mode"}
                </span>
                <span className="folio-mono text-coral">
                  {channel.slowModeSeconds}s
                </span>
              </div>
              <div className="grid grid-cols-5 gap-1">
                {[0, 5, 15, 30, 60].map((s) => (
                  <button
                    key={s}
                    type="button"
                    onClick={() => void handleUpdateSlowMode(s)}
                    className={`rounded-[7px] border py-1 folio-mono text-[10px] font-bold cursor-pointer ${
                      channel.slowModeSeconds === s
                        ? "border-coral bg-coral text-white"
                        : "border-border-subtle bg-elevated text-ink-secondary"
                    }`}
                  >
                    {s === 0 ? "Off" : `${s}s`}
                  </button>
                ))}
              </div>
            </div>
          )}
        </aside>

        {/* Live Chat Column */}
        <section className="lg:col-span-6 folio-bento flex flex-col overflow-hidden min-h-[580px] max-h-[780px]">
          {/* Room Top Bar + In-Room Search */}
          <div className="px-4 py-3 border-b border-border-subtle flex flex-wrap items-center justify-between gap-2 bg-card">
            <div className="flex items-center gap-2 min-w-0">
              {activeRoom?.isLocked ? (
                <Lock className="h-4 w-4 text-amber-500 shrink-0" />
              ) : (
                <Hash className="h-4 w-4 text-coral shrink-0" />
              )}
              <h2 className="folio-display text-base font-bold truncate">
                {activeRoom ? activeRoom.name : isTr ? "genel" : "general"}
              </h2>
            </div>
            <div className="relative flex-1 min-w-[160px] max-w-[240px]">
              <Search className="h-3.5 w-3.5 text-ink-muted absolute left-2.5 top-1/2 -translate-y-1/2 pointer-events-none" />
              <input
                type="text"
                value={roomSearch}
                onChange={(e) => setRoomSearch(e.target.value)}
                placeholder={isTr ? "Odada ara..." : "Search in room..."}
                className="h-8 w-full rounded-[10px] border border-border-subtle bg-canvas pl-8 pr-7 text-xs focus:border-coral focus:outline-none"
              />
              {roomSearch && (
                <button
                  type="button"
                  onClick={() => setRoomSearch("")}
                  className="absolute right-2 top-1/2 -translate-y-1/2 text-ink-muted cursor-pointer"
                >
                  <X className="h-3.5 w-3.5" />
                </button>
              )}
            </div>
          </div>

          {/* Sticky Pinned Message Banner */}
          {pinnedMessages.length > 0 && (
            <button
              type="button"
              onClick={() => setPinnedModalOpen(true)}
              className="w-full px-4 py-2 border-b border-border-subtle bg-coral/8 hover:bg-coral/12 text-left flex items-center gap-2 transition-colors cursor-pointer"
            >
              <Pin className="h-3.5 w-3.5 text-coral shrink-0" />
              <span className="text-xs font-semibold text-ink-primary truncate flex-1">
                {pinnedMessages[0].content.replace(/\|\|[^|]+\|\|/g, "[Spoiler]")}
              </span>
              <span className="folio-mono text-[10px] text-coral shrink-0">
                {pinnedMessages.length} {isTr ? "sabit" : "pinned"}
              </span>
            </button>
          )}

          {/* Message Feed */}
          {!user ? (
            <div className="flex-1 p-8 flex flex-col items-center justify-center text-center space-y-3">
              <MessageSquare className="h-9 w-9 text-coral opacity-80" />
              <p className="text-sm text-ink-secondary max-w-sm">
                {isTr
                  ? "Canlı kulüp sohbetini okumak, anketlere oy vermek ve sprintlere katılmak için giriş yapın."
                  : "Sign in to read live club discussions, vote in polls, and join reading sprints."}
              </p>
              <Link
                prefetch={false}
                href={`/login?next=${encodeURIComponent(`/clubs/${channel.id}`)}`}
                className="folio-btn folio-btn-coral !text-xs"
              >
                {t("login", "Sign In")}
              </Link>
            </div>
          ) : (
            <>
              <div className="flex-1 overflow-y-auto p-4 space-y-3 folio-scroll">
                {hasMoreOlder && !searchClean && (
                  <div className="flex justify-center pb-1">
                    <button
                      type="button"
                      disabled={loadingOlder}
                      onClick={() => void handleLoadOlder()}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-[11px] cursor-pointer disabled:opacity-50"
                    >
                      {loadingOlder ? (
                        <Loader2 className="h-3.5 w-3.5 animate-spin" />
                      ) : isTr ? (
                        "Eski Mesajları Yükle"
                      ) : (
                        "Load Older Messages"
                      )}
                    </button>
                  </div>
                )}

                {displayedMessages.length === 0 ? (
                  <div className="py-12 text-center text-xs text-ink-muted">
                    {searchClean
                      ? isTr
                        ? `"${roomSearch}" için mesaj bulunamadı.`
                        : `No messages matched "${roomSearch}".`
                      : isTr
                        ? "Henüz mesaj yok. İlk notu sen paylaş! (Spoiler için ||metin|| kullanabilirsin)"
                        : "No messages yet. Start the conversation! (Wrap spoilers in ||text||)"}
                  </div>
                ) : (
                  displayedMessages.map((msg) => {
                    const isMine = msg.senderId === user.uid;
                    const canDelete = isMine || isClubStaff;
                    const counts: Record<string, number> = {};
                    const myEmojis = new Set<string>();
                    for (const [em, arr] of Object.entries(msg.reactions)) {
                      if (arr.length > 0) {
                        counts[em] = arr.length;
                        if (arr.includes(user.uid)) myEmojis.add(em);
                      }
                    }
                    if (
                      Object.keys(counts).length === 0 &&
                      Object.keys(msg.reactionsMap).length > 0
                    ) {
                      for (const [u, em] of Object.entries(msg.reactionsMap)) {
                        counts[em] = (counts[em] || 0) + 1;
                        if (u === user.uid) myEmojis.add(em);
                      }
                    } else if (msg.reactionsMap[user.uid]) {
                      myEmojis.add(msg.reactionsMap[user.uid]);
                    }

                    return (
                      <div
                        key={msg.id}
                        className="group rounded-[14px] border border-border-subtle bg-canvas/80 p-3 space-y-1.5 hover:border-coral/35 transition-colors"
                      >
                        {msg.replyTo?.content && (
                          <div className="text-[11px] text-ink-muted border-l-2 border-coral pl-2 truncate">
                            <strong className="text-ink-secondary">
                              {msg.replyTo.senderName}:
                            </strong>{" "}
                            {msg.replyTo.content.replace(
                              /\|\|[^|]+\|\|/g,
                              "[Spoiler]"
                            )}
                          </div>
                        )}

                        <div className="flex items-center justify-between gap-2">
                          <div className="flex items-center gap-2 min-w-0">
                            <div className="h-6 w-6 rounded-full overflow-hidden bg-elevated shrink-0 flex items-center justify-center">
                              <SafeImg
                                src={msg.senderImage}
                                alt={msg.senderName}
                                className="h-full w-full object-cover"
                                fallback={
                                  <UserIcon className="h-3.5 w-3.5 text-ink-muted" />
                                }
                              />
                            </div>
                            <span
                              className={`text-xs font-bold truncate ${
                                msg.senderId === channel.ownerId
                                  ? "text-coral"
                                  : "text-ink-primary"
                              }`}
                            >
                              {getAuthorNameDisplay(msg.senderName, t)}
                            </span>
                            {msg.isPinned && (
                              <Pin className="h-3 w-3 text-coral shrink-0" />
                            )}
                            <span className="folio-mono text-[10px] text-ink-muted shrink-0">
                              {formatRelativeTr(msg.timestampIso, t, locale)}
                            </span>
                          </div>

                          <div className="flex items-center gap-1 opacity-80 group-hover:opacity-100">
                            {isMember && (
                              <button
                                type="button"
                                onClick={() =>
                                  setReplyingTo({
                                    messageId: msg.id,
                                    senderName: msg.senderName,
                                    content: msg.content,
                                  })
                                }
                                title={isTr ? "Yanıtla" : "Reply"}
                                className="p-1 rounded hover:bg-elevated text-ink-muted hover:text-coral cursor-pointer"
                              >
                                <MessageSquare className="h-3.5 w-3.5" />
                              </button>
                            )}
                            {isClubStaff && (
                              <button
                                type="button"
                                onClick={() => void handleTogglePin(msg)}
                                title={
                                  msg.isPinned
                                    ? isTr
                                      ? "Sabitlemeyi Kaldır"
                                      : "Unpin"
                                    : isTr
                                      ? "Sabitle"
                                      : "Pin"
                                }
                                className={`p-1 rounded hover:bg-elevated cursor-pointer ${
                                  msg.isPinned
                                    ? "text-coral"
                                    : "text-ink-muted hover:text-coral"
                                }`}
                              >
                                <Pin className="h-3.5 w-3.5" />
                              </button>
                            )}
                            {canDelete && (
                              <button
                                type="button"
                                onClick={() => void handleDeleteMessage(msg)}
                                title={isTr ? "Sil" : "Delete"}
                                className="p-1 rounded hover:bg-elevated text-ink-muted hover:text-red-500 cursor-pointer"
                              >
                                <Trash2 className="h-3.5 w-3.5" />
                              </button>
                            )}
                          </div>
                        </div>

                        <div className="text-sm text-ink-primary leading-relaxed pl-8">
                          {msg.type === "image" ? (
                            <SafeImg
                              src={msg.content}
                              alt="Club media"
                              className="max-h-64 rounded-[10px] object-cover border border-border-subtle"
                            />
                          ) : msg.type === "video" ? (
                            <a
                              href={msg.content}
                              target="_blank"
                              rel="noopener noreferrer"
                              className="inline-flex items-center gap-2 rounded-[10px] border border-coral/40 bg-[#0E1017] text-white px-3.5 py-2 text-xs font-bold hover:border-coral"
                            >
                              <span>▶ {isTr ? "Videoyu Aç" : "Open Video"}</span>
                            </a>
                          ) : (
                            <SpoilerText text={msg.content} />
                          )}
                        </div>

                        {/* Reactions row */}
                        <div className="flex flex-wrap items-center gap-1 pl-8 pt-0.5">
                          {Object.entries(counts).map(([em, count]) => {
                            const mine = myEmojis.has(em);
                            return (
                              <button
                                key={em}
                                type="button"
                                disabled={!isMember}
                                onClick={() =>
                                  void handleToggleReaction(msg, em)
                                }
                                className={`inline-flex items-center gap-1 rounded-full border px-2 py-0.5 text-[11px] cursor-pointer ${
                                  mine
                                    ? "border-coral bg-coral/15 text-coral font-bold"
                                    : "border-border-subtle bg-elevated text-ink-secondary"
                                }`}
                              >
                                <span>{em}</span>
                                <span className="folio-mono text-[10px]">
                                  {count}
                                </span>
                              </button>
                            );
                          })}
                          {isMember && (
                            <div className="hidden group-hover:inline-flex items-center gap-0.5 ml-1">
                              {REACTION_EMOJIS.slice(0, 4).map((em) => (
                                <button
                                  key={em}
                                  type="button"
                                  onClick={() =>
                                    void handleToggleReaction(msg, em)
                                  }
                                  className="px-1 py-0.5 rounded hover:bg-elevated text-xs cursor-pointer"
                                >
                                  {em}
                                </button>
                              ))}
                            </div>
                          )}
                        </div>
                      </div>
                    );
                  })
                )}
              </div>

              {/* Composer */}
              <div className="p-3 border-t border-border-subtle bg-card">
                {!isMember ? (
                  <button
                    type="button"
                    disabled={joiningBusy}
                    onClick={() => void handleToggleMembership()}
                    className="folio-btn folio-btn-coral w-full !py-2.5 !text-xs cursor-pointer"
                  >
                    {t("webJoinClub", "Join Club to Chat")}
                  </button>
                ) : isBroadcastBlocked ? (
                  <div className="text-center text-xs text-ink-muted py-2 italic">
                    {isTr
                      ? "Bu odada yalnızca kulüp yöneticileri ve moderatörler yazabilir."
                      : "Only club admins and moderators can post in this room."}
                  </div>
                ) : (
                  <form onSubmit={handleSendMessage} className="space-y-2">
                    {replyingTo && (
                      <div className="flex items-center justify-between gap-2 rounded-[10px] border border-border-subtle bg-elevated px-3 py-1.5 text-xs">
                        <span className="truncate text-ink-secondary">
                          {isTr ? "Yanıtlanıyor:" : "Replying to"}{" "}
                          <strong className="text-ink-primary">
                            {replyingTo.senderName}
                          </strong>
                        </span>
                        <button
                          type="button"
                          onClick={() => setReplyingTo(null)}
                          className="text-ink-muted cursor-pointer"
                        >
                          <X className="h-3.5 w-3.5" />
                        </button>
                      </div>
                    )}
                    <div className="flex items-center gap-2">
                      <input
                        type="text"
                        maxLength={1500}
                        value={draft}
                        onChange={(e) => setDraft(e.target.value)}
                        placeholder={
                          isTr
                            ? "Mesaj yaz... (Spoiler için ||metin||)"
                            : "Write a message... (Use ||text|| for spoilers)"
                        }
                        className="h-10 flex-1 rounded-[12px] border border-border-subtle bg-canvas px-3.5 text-sm focus:border-coral focus:outline-none"
                      />
                      <button
                        type="submit"
                        disabled={!draft.trim() || sending || slowRemaining > 0}
                        className="folio-btn folio-btn-coral h-10 !px-4 !text-xs cursor-pointer disabled:opacity-50 shrink-0"
                      >
                        {slowRemaining > 0 ? (
                          <span className="folio-mono font-bold">
                            {slowRemaining}s
                          </span>
                        ) : sending ? (
                          <Loader2 className="h-4 w-4 animate-spin" />
                        ) : (
                          <Send className="h-4 w-4" />
                        )}
                      </button>
                    </div>
                  </form>
                )}
              </div>
            </>
          )}
        </section>

        {/* Members & Moderation Sidebar */}
        <aside className="lg:col-span-3 folio-bento p-4 space-y-3">
          <div className="flex items-center justify-between">
            <h3 className="folio-display text-sm font-bold text-ink-primary">
              {t("members", "Members")} ({channel.membersCount})
            </h3>
            {user && (
              <button
                type="button"
                onClick={() => void loadMembers(true)}
                className="folio-mono text-[10px] text-coral hover:underline cursor-pointer"
              >
                {isTr ? "Yenile" : "Refresh"}
              </button>
            )}
          </div>

          <input
            type="text"
            value={memberSearch}
            onChange={(e) => setMemberSearch(e.target.value)}
            placeholder={isTr ? "Üye ara..." : "Filter members..."}
            className="h-8 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs focus:border-coral focus:outline-none"
          />

          <div className="space-y-2 max-h-[500px] overflow-y-auto folio-scroll">
            {loadingMembers ? (
              <div className="py-6 text-center text-xs text-ink-muted">
                <Loader2 className="h-4 w-4 animate-spin mx-auto" />
              </div>
            ) : filteredMembers.length === 0 ? (
              <div className="py-4 text-center text-xs text-ink-muted">
                {!user
                  ? isTr
                    ? "Üye listesi için giriş yapın."
                    : "Sign in to view members."
                  : isTr
                    ? "Üye bulunamadı."
                    : "No members found."}
              </div>
            ) : (
              filteredMembers.map((m) => {
                const isTargetOwner = m.uid === channel.ownerId;
                const isMuted = Boolean(
                  m.mutedUntilMs && m.mutedUntilMs > Date.now()
                );
                const canModerateTarget =
                  !isTargetOwner &&
                  (isOwner ||
                    (isClubAdmin && m.role !== "admin" && m.role !== "owner"));

                return (
                  <div
                    key={m.uid}
                    className="rounded-[12px] border border-border-subtle bg-canvas p-2.5 space-y-2"
                  >
                    <div className="flex items-center gap-2.5">
                      <Link
                        prefetch={false}
                        href={`/user/${encodeURIComponent(m.uid)}`}
                        className="h-8 w-8 rounded-full overflow-hidden bg-elevated shrink-0 flex items-center justify-center"
                      >
                        <SafeImg
                          src={m.profilePic}
                          alt={m.name}
                          className="h-full w-full object-cover"
                          fallback={
                            <UserIcon className="h-4 w-4 text-ink-muted" />
                          }
                        />
                      </Link>
                      <div className="min-w-0 flex-1">
                        <Link
                          prefetch={false}
                          href={`/user/${encodeURIComponent(m.uid)}`}
                          className="text-xs font-bold text-ink-primary hover:text-coral block truncate"
                        >
                          {getAuthorNameDisplay(m.name, t)}
                        </Link>
                        <div className="flex flex-wrap items-center gap-1">
                          {isTargetOwner ? (
                            <span className="folio-mono text-[9.5px] font-bold text-coral">
                              OWNER
                            </span>
                          ) : m.role === "admin" ? (
                            <span className="folio-mono text-[9.5px] font-bold text-petrol">
                              ADMIN
                            </span>
                          ) : m.role === "moderator" ? (
                            <span className="folio-mono text-[9.5px] font-bold text-amber-500">
                              MOD
                            </span>
                          ) : null}
                          {isMuted && (
                            <span className="rounded bg-red-500/15 px-1 folio-mono text-[9px] font-bold text-red-500">
                              {isTr ? "SUSTURULDU" : "MUTED"}
                            </span>
                          )}
                        </div>
                      </div>
                    </div>

                    {canModerateTarget && (
                      <div className="space-y-1.5 pt-1 border-t border-border-subtle/70">
                        {/* Role assignment (Owner: admin/moderator/member, Admin: moderator/member) */}
                        <div className="flex flex-wrap items-center gap-1">
                          {isOwner && (
                            <button
                              type="button"
                              onClick={() =>
                                void handleSetMemberRole(
                                  m,
                                  m.role === "admin" ? "member" : "admin"
                                )
                              }
                              className={`rounded-[6px] border px-1.5 py-0.5 folio-mono text-[9.5px] font-bold cursor-pointer ${
                                m.role === "admin"
                                  ? "border-petrol bg-petrol/15 text-petrol"
                                  : "border-border-subtle bg-elevated text-ink-secondary hover:border-petrol"
                              }`}
                            >
                              <Shield className="h-2.5 w-2.5 inline mr-0.5" />
                              {m.role === "admin" ? "-Admin" : "+Admin"}
                            </button>
                          )}
                          <button
                            type="button"
                            onClick={() =>
                              void handleSetMemberRole(
                                m,
                                m.role === "moderator" ? "member" : "moderator"
                              )
                            }
                            className={`rounded-[6px] border px-1.5 py-0.5 folio-mono text-[9.5px] font-bold cursor-pointer ${
                              m.role === "moderator"
                                ? "border-amber-500 bg-amber-500/15 text-amber-500"
                                : "border-border-subtle bg-elevated text-ink-secondary hover:border-amber-500"
                            }`}
                          >
                            {m.role === "moderator" ? "-Mod" : "+Mod"}
                          </button>

                          {isMuted ? (
                            <button
                              type="button"
                              onClick={() => void handleUnmuteMember(m)}
                              className="rounded-[6px] border border-emerald-500/40 bg-emerald-500/10 px-1.5 py-0.5 folio-mono text-[9.5px] font-bold text-emerald-500 cursor-pointer"
                            >
                              <Volume2 className="h-2.5 w-2.5 inline mr-0.5" />
                              {isTr ? "Aç" : "Unmute"}
                            </button>
                          ) : (
                            <button
                              type="button"
                              onClick={() =>
                                setMuteDropdownUid((cur) =>
                                  cur === m.uid ? null : m.uid
                                )
                              }
                              className="rounded-[6px] border border-border-subtle bg-elevated px-1.5 py-0.5 folio-mono text-[9.5px] font-bold text-amber-500 cursor-pointer"
                            >
                              <VolumeX className="h-2.5 w-2.5 inline mr-0.5" />
                              {isTr ? "Sustur" : "Mute"}
                            </button>
                          )}

                          <button
                            type="button"
                            onClick={() => void handleKickMember(m)}
                            title={isTr ? "Çıkar" : "Kick"}
                            className="p-1 rounded hover:bg-elevated text-coral cursor-pointer"
                          >
                            <UserMinus className="h-3 w-3" />
                          </button>
                          <button
                            type="button"
                            onClick={() => void handleBanMember(m)}
                            title={isTr ? "Yasakla" : "Ban"}
                            className="p-1 rounded hover:bg-elevated text-red-500 cursor-pointer"
                          >
                            <UserX className="h-3 w-3" />
                          </button>
                        </div>

                        {/* Mute Duration Selector (15m / 1h / 24h / Permanent) */}
                        {muteDropdownUid === m.uid && (
                          <div className="grid grid-cols-4 gap-1 pt-1">
                            {MUTE_OPTIONS.map((opt) => (
                              <button
                                key={opt.key}
                                type="button"
                                onClick={() =>
                                  void handleMuteMember(m, opt.ms)
                                }
                                className="rounded-[6px] border border-amber-500/35 bg-amber-500/10 py-1 folio-mono text-[9.5px] font-bold text-amber-500 hover:bg-amber-500/20 cursor-pointer"
                              >
                                {isTr ? opt.tr : opt.en}
                              </button>
                            ))}
                          </div>
                        )}
                      </div>
                    )}
                  </div>
                );
              })
            )}
          </div>
        </aside>
      </div>

      {/* Locked Room Password Modal (Kinetic Folio inline modal — zero window.prompt) */}
      {passwordModalRoom && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          role="dialog"
          aria-modal="true"
          onClick={() => {
            if (!verifyingPassword) setPasswordModalRoom(null);
          }}
          onKeyDown={(e) => {
            if (e.key === "Escape" && !verifyingPassword) {
              setPasswordModalRoom(null);
            }
          }}
        >
          <form
            onSubmit={handleVerifyLockedRoom}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-sm p-6 space-y-4 shadow-2xl"
          >
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2.5 min-w-0">
                <div className="h-9 w-9 rounded-[10px] border border-[#F97316]/35 bg-[#F97316]/15 flex items-center justify-center shrink-0">
                  <Lock className="h-4 w-4 text-[#F97316]" />
                </div>
                <div className="min-w-0">
                  <span className="folio-mono text-[9.5px] font-bold uppercase text-[#F97316] block">
                    {t("webLockedRoomBadge", "LOCKED ROOM")}
                  </span>
                  <h3 className="folio-display text-lg font-bold truncate">
                    {passwordModalRoom.name}
                  </h3>
                </div>
              </div>
              <button
                type="button"
                disabled={verifyingPassword}
                onClick={() => setPasswordModalRoom(null)}
                aria-label={t("cancel", "Cancel")}
                className="p-1.5 rounded-[10px] text-ink-muted hover:text-ink-primary hover:bg-elevated cursor-pointer disabled:opacity-50"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary leading-relaxed">
              {t("ecoV2ClubLockedRoomPrompt", "Enter room password to unlock")}
            </p>
            <div className="relative">
              <input
                type={showRoomPassword ? "text" : "password"}
                required
                autoFocus
                disabled={verifyingPassword}
                value={roomPasswordInput}
                onChange={(e) => {
                  setRoomPasswordInput(e.target.value);
                  if (roomPasswordError) setRoomPasswordError(null);
                }}
                placeholder={t("password", "Password")}
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-3.5 pr-10 text-sm focus:border-[#F97316] focus:outline-none disabled:opacity-60"
              />
              <button
                type="button"
                tabIndex={-1}
                onClick={() => setShowRoomPassword((v) => !v)}
                aria-label={
                  showRoomPassword
                    ? t("hidePassword", "Hide password")
                    : t("showPassword", "Show password")
                }
                className="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                {showRoomPassword ? (
                  <EyeOff className="h-4 w-4" />
                ) : (
                  <Eye className="h-4 w-4" />
                )}
              </button>
            </div>
            {roomPasswordError && (
              <div className="rounded-[10px] border border-red-500/35 bg-red-500/10 px-3 py-2 text-xs font-semibold text-red-500">
                {roomPasswordError}
              </div>
            )}
            <div className="flex justify-end gap-2 pt-1">
              <button
                type="button"
                disabled={verifyingPassword}
                onClick={() => setPasswordModalRoom(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer disabled:opacity-50"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={verifyingPassword || !roomPasswordInput.trim()}
                className="folio-btn folio-btn-coral !text-xs cursor-pointer disabled:opacity-50"
              >
                {verifyingPassword ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  <>
                    <LockOpen className="h-3.5 w-3.5" />
                    <span>{t("unlock", "Unlock")}</span>
                  </>
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Create Room Modal */}
      {createRoomOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleCreateRoom}
            className="folio-bento w-full max-w-sm p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {isTr ? "Yeni Oda Oluştur" : "Create Club Room"}
              </h3>
              <button
                type="button"
                onClick={() => setCreateRoomOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              required
              maxLength={60}
              value={newRoomName}
              onChange={(e) => setNewRoomName(e.target.value)}
              placeholder={isTr ? "Oda adı (örn. spoiler-odası)" : "Room name"}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <select
              value={newRoomType}
              onChange={(e) =>
                setNewRoomType(
                  e.target.value as "text" | "broadcast" | "locked"
                )
              }
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              <option value="text">{isTr ? "Metin Odası" : "Text Room"}</option>
              <option value="broadcast">
                {isTr ? "Duyuru Odası (Yalnızca Yetkili)" : "Broadcast Room"}
              </option>
              <option value="locked">
                {isTr ? "Şifreli Kilitli Oda" : "Password-Locked Room"}
              </option>
            </select>
            {newRoomType === "locked" && (
              <input
                type="password"
                required
                minLength={3}
                value={newRoomPassword}
                onChange={(e) => setNewRoomPassword(e.target.value)}
                placeholder={
                  isTr ? "Oda şifresi (en az 3 karakter)" : "Room password (3+ chars)"
                }
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            )}
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCreateRoomOpen(false)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={creatingRoom}
                className="folio-btn folio-btn-coral !text-xs cursor-pointer disabled:opacity-50"
              >
                {creatingRoom ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("create", "Create")
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Create Poll Modal */}
      {createPollOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleCreatePoll}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {isTr ? "Kulüp Anketi Oluştur" : "Create Club Poll"}
              </h3>
              <button
                type="button"
                onClick={() => setCreatePollOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              required
              maxLength={180}
              value={pollQuestion}
              onChange={(e) => setPollQuestion(e.target.value)}
              placeholder={isTr ? "Anket sorusu..." : "Poll question..."}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="space-y-2">
              {pollOptions.map((opt, idx) => (
                <input
                  key={idx}
                  type="text"
                  required={idx < 2}
                  maxLength={100}
                  value={opt}
                  onChange={(e) =>
                    setPollOptions((prev) =>
                      prev.map((v, i) => (i === idx ? e.target.value : v))
                    )
                  }
                  placeholder={`${isTr ? "Seçenek" : "Option"} ${idx + 1}`}
                  className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
              ))}
              {pollOptions.length < 4 && (
                <button
                  type="button"
                  onClick={() => setPollOptions((prev) => [...prev, ""])}
                  className="text-xs font-bold text-coral hover:underline cursor-pointer"
                >
                  + {isTr ? "Seçenek Ekle" : "Add Option"}
                </button>
              )}
            </div>
            <div className="flex items-center justify-between gap-2">
              <div className="flex gap-1.5">
                {[24, 72, 168].map((h) => (
                  <button
                    key={h}
                    type="button"
                    onClick={() => setPollDurationHours(h)}
                    className={`rounded-full border px-3 py-1 folio-mono text-[10.5px] font-bold cursor-pointer ${
                      pollDurationHours === h
                        ? "border-coral bg-coral text-white"
                        : "border-border-subtle bg-elevated text-ink-secondary"
                    }`}
                  >
                    {h === 24 ? "24h" : h === 72 ? "3d" : "7d"}
                  </button>
                ))}
              </div>
              <label className="inline-flex items-center gap-1.5 text-xs cursor-pointer">
                <input
                  type="checkbox"
                  checked={pollBookOfMonth}
                  onChange={(e) => setPollBookOfMonth(e.target.checked)}
                  className="accent-[var(--signal-coral)]"
                />
                <span>{isTr ? "Ayın Kitabı" : "Book of Month"}</span>
              </label>
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCreatePollOpen(false)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={creatingPoll}
                className="folio-btn folio-btn-coral !text-xs cursor-pointer disabled:opacity-50"
              >
                {creatingPoll ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("create", "Create")
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Start Reading Sprint Modal */}
      {startSprintOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleStartSprint}
            className="folio-bento w-full max-w-sm p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {isTr ? "Okuma Sprinti Başlat" : "Start Reading Sprint"}
              </h3>
              <button
                type="button"
                onClick={() => setStartSprintOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              maxLength={120}
              value={sprintTopic}
              onChange={(e) => setSprintTopic(e.target.value)}
              placeholder={
                isTr ? "Sprint hedefi (örn. 3. Bölüm)" : "Sprint topic / goal"
              }
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="grid grid-cols-3 gap-2">
              {([15, 25, 45] as const).map((m) => (
                <button
                  key={m}
                  type="button"
                  onClick={() => setSprintMinutes(m)}
                  className={`rounded-[10px] border py-2 folio-mono text-xs font-bold cursor-pointer ${
                    sprintMinutes === m
                      ? "border-coral bg-coral text-white"
                      : "border-border-subtle bg-elevated text-ink-secondary"
                  }`}
                >
                  {m} {isTr ? "dk" : "min"}
                </button>
              ))}
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setStartSprintOpen(false)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={startingSprint}
                className="folio-btn folio-btn-coral !text-xs cursor-pointer disabled:opacity-50"
              >
                {startingSprint ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : isTr ? (
                  "Başlat"
                ) : (
                  "Start"
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Check-In Reading Sprint Modal */}
      {checkInOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleCheckInSprint}
            className="folio-bento w-full max-w-sm p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {isTr ? "Sprinte Katıl & Check-In" : "Join Sprint & Check-In"}
              </h3>
              <button
                type="button"
                onClick={() => setCheckInOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {isTr
                ? "Günlük ilk sprint check-in ile +1 Bonus Coin & +25 XP kazan!"
                : "Earn +1 Bonus Coin & +25 XP on your first sprint check-in each day!"}
            </p>
            <div className="space-y-2">
              <div className="flex justify-between text-xs font-bold">
                <span>{isTr ? "Okunan Sayfa" : "Pages Read"}</span>
                <span className="folio-mono text-coral">{checkInPages}</span>
              </div>
              <input
                type="range"
                min={1}
                max={100}
                value={checkInPages}
                onChange={(e) => setCheckInPages(Number(e.target.value))}
                className="w-full accent-[var(--signal-coral)]"
              />
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCheckInOpen(false)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={checkingIn}
                className="folio-btn folio-btn-coral !text-xs cursor-pointer disabled:opacity-50"
              >
                {checkingIn ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : isTr ? (
                  "Kaydet"
                ) : (
                  "Check In"
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Tip Club Host Modal */}
      {tipOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleSendTip}
            className="folio-bento w-full max-w-sm p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold flex items-center gap-2">
                <Gift className="h-4 w-4 text-amber-500" />
                <span>{isTr ? "Kulüp Kurucusuna Bahşiş" : "Tip Club Host"}</span>
              </h3>
              <button
                type="button"
                onClick={() => setTipOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="grid grid-cols-4 gap-2">
              {[5, 15, 50, 100].map((amt) => {
                const active = tipAmount === amt && !customTip;
                return (
                  <button
                    key={amt}
                    type="button"
                    onClick={() => {
                      setTipAmount(amt);
                      setCustomTip("");
                    }}
                    className={`rounded-[10px] border py-2 folio-mono text-xs font-bold cursor-pointer ${
                      active
                        ? "border-coral bg-coral text-white"
                        : "border-border-subtle bg-elevated text-ink-primary"
                    }`}
                  >
                    {amt}
                  </button>
                );
              })}
            </div>
            <input
              type="number"
              min={1}
              max={10000}
              value={customTip}
              onChange={(e) => setCustomTip(e.target.value)}
              placeholder={isTr ? "Özel Coin tutarı" : "Custom Coin amount"}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setTipOpen(false)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={sendingTip}
                className="folio-btn folio-btn-coral !text-xs cursor-pointer disabled:opacity-50"
              >
                {sendingTip ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("sendTip", "Send Tip")
                )}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Pinned Messages Modal */}
      {pinnedModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4 max-h-[80vh] overflow-y-auto">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold flex items-center gap-2">
                <Pin className="h-4 w-4 text-coral" />
                <span>{isTr ? "Sabitlenmiş Mesajlar" : "Pinned Messages"}</span>
              </h3>
              <button
                type="button"
                onClick={() => setPinnedModalOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="space-y-2.5">
              {pinnedMessages.map((pm) => (
                <div
                  key={pm.id}
                  className="rounded-[12px] border border-border-subtle bg-canvas p-3 space-y-1"
                >
                  <div className="flex items-center justify-between text-xs">
                    <strong className="text-ink-primary">{pm.senderName}</strong>
                    {isClubStaff && (
                      <button
                        type="button"
                        onClick={() => void handleTogglePin(pm)}
                        className="text-[11px] font-bold text-red-500 hover:underline cursor-pointer"
                      >
                        {isTr ? "Kaldır" : "Unpin"}
                      </button>
                    )}
                  </div>
                  <div className="text-sm text-ink-secondary">
                    <SpoilerText text={pm.content} />
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
