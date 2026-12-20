"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  increment,
  limit,
  query,
  runTransaction,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  Award,
  BadgeCheck,
  Ban,
  BookOpen,
  Cake,
  Check,
  Crown,
  ExternalLink,
  Eye,
  Feather,
  Flag,
  Globe,
  Heart,
  Lock,
  MapPin,
  MessageSquare,
  Radio,
  RefreshCw,
  Share2,
  Shield,
  Sparkles,
  Star,
  UserCheck,
  UserPlus,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { WriterSubscriberBadge } from "./WriterSubscriberBadge";
import {
  isActivePremiumUser,
  isFoundingAuthorUser,
  isPioneerMember,
  parseTimestampMs,
} from "@/lib/auth-helpers";
import {
  clampWriterSubPrice,
  DEFAULT_ECONOMY_CONFIG,
  EconomyConfig,
  fetchEconomyConfig,
  parseSubscriptionBenefits,
} from "@/lib/economy-config";
import { formatCompactNumber, sanitizeCoverUrl } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { PublicProfileBundle } from "@/lib/types";

interface UserProfileHeaderProps {
  initialProfile: PublicProfileBundle;
}

interface BadgeHoverItem {
  id: string;
  title: string;
  description: string;
  badgeClass: string;
  icon: React.ReactNode;
}

export function UserProfileHeader({ initialProfile }: UserProfileHeaderProps) {
  const router = useRouter();
  const { user, profile: authProfile } = useAuth();
  const { locale, t } = useI18n();
  const targetUid = initialProfile.uid;
  const isOwnProfile = Boolean(user && user.uid === targetUid);

  const [isFollowing, setIsFollowing] = useState(false);
  const [followersCount, setFollowersCount] = useState(
    initialProfile.followersCount
  );
  const [liveDoc, setLiveDoc] = useState<Record<string, unknown> | null>(null);
  const [copied, setCopied] = useState(false);
  const [isBlocked, setIsBlocked] = useState(false);
  const [isBlockedByThem, setIsBlockedByThem] = useState(false);
  const [subModalOpen, setSubModalOpen] = useState(false);
  const [followModal, setFollowModal] = useState<"followers" | "following" | null>(null);
  const [followUsers, setFollowUsers] = useState<
    Array<{ uid: string; name: string; username: string; profilePic: string }>
  >([]);
  const [followLoading, setFollowLoading] = useState(false);
  const [followLocked, setFollowLocked] = useState(false);
  const [subLoading, setSubLoading] = useState(false);
  const [isSubscribed, setIsSubscribed] = useState(false);
  const [subExpiryMs, setSubExpiryMs] = useState<number | null>(null);
  const [economy, setEconomy] = useState<EconomyConfig>(DEFAULT_ECONOMY_CONFIG);
  const [actionMsg, setActionMsg] = useState("");
  const [syncingStats, setSyncingStats] = useState(false);
  const [syncedStats, setSyncedStats] = useState<{
    works: number;
    views: number;
    likes: number;
  } | null>(null);
  const [writerChannel, setWriterChannel] = useState<{
    id: string;
    name: string;
    membersCount: number;
  } | null>(null);
  const [previewMedia, setPreviewMedia] = useState<{
    url: string;
    label: string;
  } | null>(null);
  const [reportModalOpen, setReportModalOpen] = useState(false);
  const [reportReason, setReportReason] = useState("");
  const [submittingReport, setSubmittingReport] = useState(false);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    fetchEconomyConfig()
      .then((cfg) => {
        if (!cancelled) setEconomy(cfg);
      })
      .catch(() => {});

    Promise.all([
      getDoc(doc(db, "users", targetUid)),
      !isOwnProfile
        ? getDoc(doc(db, "users", user.uid, "following", targetUid))
        : Promise.resolve(null),
      !isOwnProfile
        ? getDoc(doc(db, "users", user.uid, "blocked_users", targetUid))
        : Promise.resolve(null),
      !isOwnProfile
        ? getDoc(doc(db, "users", targetUid, "blocked_users", user.uid)).catch(() => null)
        : Promise.resolve(null),
      !isOwnProfile
        ? getDoc(doc(db, "users", user.uid, "activeSubscriptions", targetUid))
        : Promise.resolve(null),
      getDocs(
        query(collection(db, "channels"), where("ownerId", "==", targetUid), limit(1))
      ).catch(() => null),
    ])
      .then(([userSnap, followSnap, blockSnap, blockedBySnap, subSnap, channelSnap]) => {
        if (cancelled) return;
        if (userSnap.exists()) {
          const d = userSnap.data() as Record<string, unknown>;
          setLiveDoc(d);
          const statsMap = d.stats as Record<string, unknown> | undefined;
          const fc = Number(d.followerCount ?? statsMap?.followers ?? 0);
          if (Number.isFinite(fc) && fc >= 0) setFollowersCount(fc);
        }
        if (followSnap && followSnap.exists()) {
          setIsFollowing(true);
        }
        if (blockSnap && blockSnap.exists()) {
          setIsBlocked(true);
        }
        if (blockedBySnap && blockedBySnap.exists()) {
          setIsBlockedByThem(true);
        }
        if (subSnap && subSnap.exists()) {
          const expMs = parseTimestampMs(subSnap.data()?.expiryDate);
          if (expMs !== null && expMs > Date.now()) {
            setIsSubscribed(true);
            setSubExpiryMs(expMs);
          } else {
            setIsSubscribed(false);
            setSubExpiryMs(null);
          }
        }
        if (channelSnap && !channelSnap.empty) {
          const chDoc = channelSnap.docs[0];
          const chData = chDoc.data() as Record<string, unknown>;
          const chName = String(chData.name || "").trim();
          if (chName) {
            setWriterChannel({
              id: chDoc.id,
              name: chName,
              membersCount: Number(chData.membersCount || 0) || 0,
            });
          }
        }
      })
      .catch(() => {});

    return () => {
      cancelled = true;
    };
  }, [user, targetUid, isOwnProfile]);

  const ownRaw = isOwnProfile && authProfile ? (authProfile as Record<string, unknown>) : null;
  const activeSource = ownRaw || liveDoc;

  const displayName =
    (activeSource && typeof activeSource.name === "string" && activeSource.name.trim()) ||
    initialProfile.name;

  const rawHandle =
    (activeSource && typeof activeSource.username === "string" && activeSource.username.trim()) ||
    initialProfile.username ||
    "";
  const displayHandle = rawHandle
    ? rawHandle.startsWith("@")
      ? rawHandle
      : `@${rawHandle}`
    : "";

  const displayBio =
    activeSource && typeof activeSource.bio === "string"
      ? activeSource.bio.trim()
      : initialProfile.bio;

  const livePhotoCandidate =
    activeSource
      ? sanitizeCoverUrl(activeSource.profilePic || activeSource.photoURL) ||
        (isOwnProfile ? sanitizeCoverUrl(user?.photoURL) : "")
      : "";
  const avatarUrl = livePhotoCandidate || initialProfile.profilePic || "";

  const verified =
    activeSource ? activeSource.isVerified === true : initialProfile.isVerified;

  const rawJoin = activeSource?.joinIndex ?? initialProfile.joinIndex;
  const joinIndex =
    typeof rawJoin === "number"
      ? rawJoin
      : typeof rawJoin === "string"
        ? Number.parseInt(rawJoin, 10)
        : undefined;
  const isPioneer = isPioneerMember({
    isFounder: activeSource ? activeSource.isFounder === true : initialProfile.isFounder,
    joinIndex,
  });

  const isFoundingAuthor = activeSource
    ? isFoundingAuthorUser(activeSource)
    : isFoundingAuthorUser(initialProfile);
  const rawFoundingNumber =
    activeSource?.foundingAuthorNumber ?? initialProfile.foundingAuthorNumber;
  const foundingAuthorNumber =
    typeof rawFoundingNumber === "number" &&
    Number.isFinite(rawFoundingNumber) &&
    rawFoundingNumber > 0
      ? rawFoundingNumber
      : typeof rawFoundingNumber === "string" && Number.parseInt(rawFoundingNumber, 10) > 0
        ? Number.parseInt(rawFoundingNumber, 10)
        : undefined;
  const foundingSealLabel = foundingAuthorNumber
    ? t("foundingAuthorBadgeNum", "Founding Author #{num}", {
        num: foundingAuthorNumber,
      })
    : t("foundingAuthorBadge", "Verified Founding Author");

  const liveCoverCandidate =
    activeSource ? sanitizeCoverUrl(activeSource.coverPic) : "";
  const coverPicUrl = liveCoverCandidate || initialProfile.coverPic || "";

  const displayTitle =
    (activeSource && typeof activeSource.title === "string" && activeSource.title.trim()) ||
    initialProfile.title ||
    "";
  const displayLocation =
    (activeSource && typeof activeSource.location === "string" && activeSource.location.trim()) ||
    initialProfile.location ||
    "";
  const displayWritingStyle =
    (activeSource &&
      typeof activeSource.writingStyle === "string" &&
      activeSource.writingStyle.trim()) ||
    initialProfile.writingStyle ||
    "";
  const displayGenres: string[] = Array.isArray(activeSource?.genres)
    ? activeSource.genres.filter((x): x is string => typeof x === "string" && x.trim().length > 0)
    : initialProfile.genres || [];
  const isViewerAdmin = Boolean(
    authProfile?.role === "admin" || authProfile?.isAdmin === true
  );

  const isTargetMinor = (() => {
    const src = (liveDoc || {}) as Record<string, unknown>;
    if (src.hideFollowLists === true || src.isMinor === true) return true;
    if (src.ageDeclarationLevel === "13_plus") return true;
    if (Number(src.ageDeclarationMinimum) === 13) return true;
    const rawBd = src.birthDate;
    if (rawBd) {
      const ms = parseTimestampMs(rawBd);
      if (ms !== null) {
        const dt = new Date(ms);
        if (!Number.isNaN(dt.getTime())) {
          const now = new Date();
          let age = now.getFullYear() - dt.getFullYear();
          const m = now.getMonth() - dt.getMonth();
          if (m < 0 || (m === 0 && now.getDate() < dt.getDate())) age--;
          if (age < 18) return true;
        }
      }
    }
    return false;
  })();

  const isFollowListRestricted = !isOwnProfile && !isViewerAdmin && isTargetMinor;

  const hideExternalLinksForMinor = !isOwnProfile && isTargetMinor;
  const socialInstagram = hideExternalLinksForMinor
    ? ""
    : (activeSource && typeof activeSource.instagram === "string" && activeSource.instagram.trim()) ||
      initialProfile.instagram ||
      "";
  const socialTwitter = hideExternalLinksForMinor
    ? ""
    : (activeSource && typeof activeSource.twitter === "string" && activeSource.twitter.trim()) ||
      initialProfile.twitter ||
      "";
  const socialTiktok = hideExternalLinksForMinor
    ? ""
    : (activeSource && typeof activeSource.tiktok === "string" && activeSource.tiktok.trim()) ||
      initialProfile.tiktok ||
      "";
  const socialCustomUrl = hideExternalLinksForMinor
    ? ""
    : (activeSource && typeof activeSource.customUrl === "string" && activeSource.customUrl.trim()) ||
      initialProfile.customUrl ||
      "";
  const socialCustomTitle = hideExternalLinksForMinor
    ? ""
    : (activeSource &&
        typeof activeSource.customUrlTitle === "string" &&
        activeSource.customUrlTitle.trim()) ||
      initialProfile.customUrlTitle ||
      "";

  const activeStatsMap =
    activeSource?.stats && typeof activeSource.stats === "object"
      ? (activeSource.stats as Record<string, unknown>)
      : initialProfile.stats || {};
  const followingCount =
    Number(activeStatsMap.following ?? initialProfile.followingCount ?? 0) || 0;
  const shownWorksCount = syncedStats?.works ?? initialProfile.storiesCount;
  const shownTotalViews = syncedStats?.views ?? initialProfile.totalViews;
  const shownTotalLikes = syncedStats?.likes ?? initialProfile.totalLikes;

  const isPremium = activeSource
    ? isActivePremiumUser(activeSource)
    : isActivePremiumUser(initialProfile);

  const isWriterSubscribable = Boolean(
    (activeSource
      ? activeSource.isSubscribedAuthor === true
      : initialProfile.isSubscribedAuthor === true) || isSubscribed
  );
  const subPriceValue = clampWriterSubPrice(
    activeSource?.subscriptionPriceCoins ??
      activeSource?.subscriptionPrice ??
      initialProfile.subscriptionPrice ??
      50,
    economy
  );
  const [nowMs] = useState<number>(() => Date.now());
  const subBenefits = parseSubscriptionBenefits(
    activeSource?.subscriptionBenefits ??
      activeSource?.subscriptionBenefitsText ??
      initialProfile.subscriptionBenefits
  );
  const canRenewSub = Boolean(
    isSubscribed &&
      subExpiryMs !== null &&
      subExpiryMs > nowMs &&
      subExpiryMs - nowMs <= 3 * 24 * 60 * 60 * 1000
  );
  const subDaysLeft =
    subExpiryMs !== null
      ? Math.max(1, Math.ceil((subExpiryMs - nowMs) / (24 * 60 * 60 * 1000)))
      : 0;

  const badges: BadgeHoverItem[] = [];
  if (verified) {
    badges.push({
      id: "verified",
      title: t("verifiedBadge", "Verified Account"),
      description: t(
        "verifiedBadgeDesc",
        "This account has been verified as belonging to an authentic Codex member."
      ),
      badgeClass:
        "bg-[#E84A27]/12 text-[#E84A27] border-[#E84A27]/35 hover:bg-[#E84A27]/20",
      icon: <BadgeCheck className="h-4 w-4 fill-[#E84A27] text-white shrink-0" />,
    });
  }
  if (isPioneer) {
    badges.push({
      id: "pioneer",
      title: joinIndex
        ? t("webPioneerBadgeNumbered", "Pioneer Member (#{index})", { index: joinIndex })
        : t("pioneerBadge", "Pioneer Member"),
      description: t(
        "pioneerBadgeDesc",
        "One of the first 1,000 early founding members of the Codex community."
      ),
      badgeClass:
        "bg-amber-500/15 text-amber-600 dark:text-amber-400 border-amber-500/40 hover:bg-amber-500/25",
      icon: <Star className="h-3.5 w-3.5 fill-amber-500 text-amber-500 shrink-0" />,
    });
  }
  if (isPremium) {
    badges.push({
      id: "premium",
      title: t("webCodexPremiumBadge", "Codex Premium"),
      description: t(
        "webCodexPremiumBadgeDesc",
        "Privileged member with an active Codex Premium subscription."
      ),
      badgeClass:
        "bg-violet-500/15 text-violet-600 dark:text-violet-300 border-violet-500/40 hover:bg-violet-500/25",
      icon: <Crown className="h-3.5 w-3.5 fill-violet-500 text-violet-500 shrink-0" />,
    });
  }

  const handleToggleFollow = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    if (isOwnProfile) return;

    const next = !isFollowing;
    setIsFollowing(next);
    setFollowersCount((p) => Math.max(0, p + (next ? 1 : -1)));

    const followerRef = doc(db, "users", targetUid, "followers", user.uid);
    const followingRef = doc(db, "users", user.uid, "following", targetUid);
    const currentUserRef = doc(db, "users", user.uid);
    const targetUserRef = doc(db, "users", targetUid);

    try {
      await runTransaction(db, async (tx) => {
        const followerSnap = await tx.get(followerRef);
        const alreadyFollowing = followerSnap.exists();
        if (next && !alreadyFollowing) {
          tx.set(followerRef, { timestamp: serverTimestamp(), followedAt: serverTimestamp() });
          tx.set(followingRef, { timestamp: serverTimestamp(), followedAt: serverTimestamp() });
          tx.set(
            currentUserRef,
            { stats: { following: increment(1) } },
            { merge: true }
          );
          tx.set(
            targetUserRef,
            {
              followerCount: increment(1),
              stats: { followers: increment(1) },
            },
            { merge: true }
          );
        } else if (!next && alreadyFollowing) {
          tx.delete(followerRef);
          tx.delete(followingRef);
          tx.set(
            currentUserRef,
            { stats: { following: increment(-1) } },
            { merge: true }
          );
          tx.set(
            targetUserRef,
            {
              followerCount: increment(-1),
              stats: { followers: increment(-1) },
            },
            { merge: true }
          );
        }
      });

      if (next) {
        const senderName =
          authProfile?.name || user.displayName || t("webAReader", "A Reader");
        const senderImg = authProfile?.profilePic || user.photoURL || "";
        await addDoc(collection(db, "users", targetUid, "notifications"), {
          senderId: user.uid,
          title: t("webUserStartedFollowingYou", "{name} started following you", {
            name: senderName,
          }),
          body: t("webUserStartedFollowingYou", "{name} started following you", {
            name: senderName,
          }),
          type: "follow",
          senderName,
          senderImg,
          relatedId: user.uid,
          timestamp: serverTimestamp(),
          isRead: false,
          needsUnreadIncrement: true,
        }).catch(() => {});
      }
    } catch {
      setIsFollowing(!next);
      setFollowersCount((p) => Math.max(0, p + (next ? -1 : 1)));
    }
  };

  const handleToggleBlock = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    if (isOwnProfile) return;
    const blockRef = doc(db, "users", user.uid, "blocked_users", targetUid);
    if (isBlocked) {
      await deleteDoc(blockRef).catch(() => {});
      setIsBlocked(false);
      setActionMsg(t("userUnblocked", "User unblocked."));
    } else {
      await setDoc(blockRef, {
        name: displayName,
        username: displayHandle,
        profilePic: avatarUrl,
        blockedAt: serverTimestamp(),
      }).catch(() => {});
      setIsBlocked(true);
      setActionMsg(t("userBlocked", "User blocked."));
    }
  };

  const openFollowList = async (kind: "followers" | "following") => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    setFollowModal(kind);
    setFollowUsers([]);
    if (isFollowListRestricted) {
      setFollowLocked(true);
      setFollowLoading(false);
      return;
    }
    setFollowLocked(false);
    setFollowLoading(true);
    try {
      const snap = await getDocs(
        query(collection(db, "users", targetUid, kind), limit(40))
      );
      const profiles = await Promise.all(
        snap.docs.map(async (d) => {
          const uSnap = await getDoc(doc(db, "users", d.id)).catch(() => null);
          const uData = uSnap?.data() || {};
          return {
            uid: d.id,
            name: String(uData.name || uData.username || ""),
            username: String(uData.username || ""),
            profilePic: sanitizeCoverUrl(uData.profilePic),
          };
        })
      );
      setFollowUsers(profiles);
    } catch {
      // Blocked by Firestore minor-safety security rules
      setFollowLocked(true);
    } finally {
      setFollowLoading(false);
    }
  };

  const handleSubscribeWriter = () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    setSubModalOpen(true);
  };

  const handleConfirmSubscribeWriter = async () => {
    if (!user || subLoading) return;
    const subPrice = subPriceValue;
    setSubLoading(true);
    setActionMsg("");
    try {
      const fn = httpsCallable<
        { writerId: string; expectedCoinPrice: number },
        { success: boolean; error?: string; currentPrice?: number; renewed?: boolean; expiryDate?: string }
      >(functions, "subscribeToWriter");
      const res = await fn({ writerId: targetUid, expectedCoinPrice: subPrice });
      if (!res.data.success) {
        setActionMsg(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? t("insufficientCoins", "Insufficient Codex Coin balance.")
            : res.data.error === "ALREADY_SUBSCRIBED"
              ? t("subAlreadyActiveError", "You already have an active subscription to this writer.")
              : res.data.error === "PRICE_CHANGED"
                ? t(
                    "subPriceChangedError",
                    "Subscription price changed to {price} Coins. Please try again.",
                    { price: res.data.currentPrice ?? subPrice }
                  )
                : t("webSubscribeStartError", "Could not start subscription.")
        );
        return;
      }
      setIsSubscribed(true);
      setSubModalOpen(false);
      if (res.data.expiryDate) {
        const parsed = Date.parse(res.data.expiryDate);
        if (Number.isFinite(parsed)) setSubExpiryMs(parsed);
      }
      setActionMsg(
        res.data.renewed
          ? t("subExtendedSuccess", "Your subscription has been extended by +30 days!")
          : t("webWriterSubActivated", "Your monthly subscription to the writer is now active!")
      );
    } catch {
      setActionMsg(t("webSubscribeGenericError", "An error occurred while subscribing."));
    } finally {
      setSubLoading(false);
    }
  };

  const handleShare = async () => {
    const shareUrl = `https://codexstories.com/user/${targetUid}`;
    const recordShare = () => {
      if (user) {
        updateDoc(doc(db, "users", user.uid), {
          "stats.shares_count": increment(1),
        }).catch(() => {});
      }
    };
    try {
      if (navigator.share) {
        await navigator.share({ title: displayName, url: shareUrl });
        recordShare();
        return;
      }
    } catch {}
    try {
      await navigator.clipboard.writeText(shareUrl);
      recordShare();
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {}
  };

  const handleSyncStats = async () => {
    if (!user || !isOwnProfile || syncingStats) return;
    setSyncingStats(true);
    setActionMsg("");
    try {
      const syncFn = httpsCallable<
        Record<string, never>,
        { success: boolean; works?: number; reads?: number; likes?: number }
      >(functions, "syncOwnProfileStats");
      const res = await syncFn({});
      const d = res.data || {};
      setSyncedStats({
        works: Number(d.works ?? 0),
        views: Number(d.reads ?? 0),
        likes: Number(d.likes ?? 0),
      });
      setActionMsg(t("webStatsSyncedSuccess", "Your stats have been synced with your works."));
    } catch {
      setActionMsg(t("webStatsSyncError", "Stats could not be refreshed."));
    } finally {
      setSyncingStats(false);
    }
  };

  const handleSubmitReport = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    const cleanReason = reportReason.trim();
    if (!cleanReason || submittingReport) return;
    setSubmittingReport(true);
    try {
      await addDoc(collection(db, "reports"), {
        reporterId: user.uid,
        userId: user.uid,
        targetUserId: targetUid,
        targetName: displayName,
        type: "user",
        reason: cleanReason,
        status: "pending",
        createdAt: serverTimestamp(),
      });
      setReportReason("");
      setReportModalOpen(false);
      setActionMsg(t("reportSent", "Your report has been submitted for review."));
    } catch {
      setActionMsg(
        t("profileReportFailed", "Could not submit report. Please try again.")
      );
    } finally {
      setSubmittingReport(false);
    }
  };

  const formattedBirthDate = (() => {
    if (isTargetMinor && !isOwnProfile) return "";
    const raw = activeSource?.birthDate;
    if (!raw) return "";
    const ms = parseTimestampMs(raw);
    if (ms === null) return "";
    const dt = new Date(ms);
    if (Number.isNaN(dt.getTime())) return "";
    return dt.toLocaleDateString(locale === "tr" ? "tr-TR" : locale, {
      day: "numeric",
      month: "long",
    });
  })();

  const normalizeSocialHref = (raw: string, base: string): string => {
    const clean = raw.trim();
    if (/^https?:\/\//i.test(clean)) return clean;
    return `${base}${clean.replace(/^@+/, "")}`;
  };

  // Match Mobile ReaderLevelBadge ring colors (10 levels based on max(xp, stats.xp))
  const userXp = Math.max(
    Number(activeSource?.xp ?? 0) || 0,
    Number(activeStatsMap.xp ?? 0) || 0
  );
  const readerLevelInfo = (() => {
    const levels = [
      { level: 1, xp: 0, ring: "#9E9E9E" },
      { level: 2, xp: 150, ring: "#8D6E63" },
      { level: 3, xp: 450, ring: "#66BB6A" },
      { level: 4, xp: 1000, ring: "#42A5F5" },
      { level: 5, xp: 2000, ring: "#B0BEC5" },
      { level: 6, xp: 3800, ring: "#FFD54F" },
      { level: 7, xp: 6500, ring: "#80DEEA" },
      { level: 8, xp: 10500, ring: "#B388FF" },
      { level: 9, xp: 16500, ring: "#FF8A65" },
      { level: 10, xp: 25000, ring: "#E040FB" },
    ];
    let cur = levels[0];
    for (const l of levels) {
      if (userXp >= l.xp) cur = l;
      else break;
    }
    return cur;
  })();

  const avatarInitial =
    displayName.trim().length > 0
      ? displayName.trim().slice(0, 1).toLocaleUpperCase()
      : "C";

  const isTargetDeleted = activeSource?.isDeleted === true;
  if ((isTargetDeleted || isBlockedByThem) && !isOwnProfile && !isViewerAdmin) {
    return (
      <section className="folio-bento p-8 sm:p-10 text-center space-y-4">
        <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-2xl border border-border-subtle bg-elevated text-ink-muted">
          <Shield className="h-7 w-7" />
        </div>
        <h1 className="folio-display text-xl font-bold text-ink-primary">
          {isTargetDeleted
            ? t("deletedAccount", "Deleted Account")
            : t("profileUnavailable", "Profile Unavailable")}
        </h1>
        <p className="mx-auto max-w-md text-sm text-ink-secondary">
          {isTargetDeleted
            ? t("webDeletedAccountDesc", "This Codex account is no longer active.")
            : t("webBlockedProfileDesc", "You cannot view this profile at this time.")}
        </p>
        <div className="pt-2">
          <Link prefetch={false} href="/explore" className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs">
            {t("discover", "Explore")}
          </Link>
        </div>
      </section>
    );
  }

  return (
    <section className="folio-bento overflow-hidden">
      {/* Cover Banner — Matches Mobile PublicProfileHeader / ProfileHeader */}
      {coverPicUrl ? (
        <button
          type="button"
          onClick={() => setPreviewMedia({ url: coverPicUrl, label: displayName })}
          className="group relative block h-40 sm:h-52 w-full bg-[var(--contrast-block)] overflow-hidden border-b border-border-subtle cursor-zoom-in text-left"
          aria-label={t("webProfileCoverAlt", "{name} cover image", { name: displayName })}
        >
          <SafeImg
            src={coverPicUrl}
            alt={t("webProfileCoverAlt", "{name} cover image", { name: displayName })}
            loading="eager"
            className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-[1.015]"
          />
          <div className="absolute inset-0 bg-gradient-to-t from-black/55 via-black/15 to-transparent" />
        </button>
      ) : (
        <div className="relative h-28 sm:h-36 w-full overflow-hidden bg-[var(--contrast-block)] border-b border-border-subtle">
          <div
            aria-hidden="true"
            className="pointer-events-none absolute -top-8 -right-4 h-36 w-36 rounded-[32px] bg-[var(--signal-coral)]/22"
          />
          <div
            aria-hidden="true"
            className="pointer-events-none absolute -bottom-10 left-8 h-28 w-28 rounded-[24px] border-2 border-[var(--petrol-teal)]/45"
          />
          <div
            aria-hidden="true"
            className="pointer-events-none absolute inset-0 bg-gradient-to-t from-black/25 to-transparent"
          />
        </div>
      )}

      <div className="p-6 sm:p-8 space-y-6">
        <div className="flex flex-col md:flex-row gap-6 items-start justify-between">
          <div className="flex flex-col sm:flex-row gap-5 items-start flex-1 min-w-0">
            {/* Circular Avatar + Mobile-matched Reader Level Ring + Lightbox Preview */}
            <div className="relative -mt-14 sm:-mt-16 z-10 shrink-0">
              <button
                type="button"
                disabled={!avatarUrl}
                onClick={() =>
                  avatarUrl && setPreviewMedia({ url: avatarUrl, label: displayName })
                }
                className={`block h-24 w-24 sm:h-28 sm:w-28 rounded-full p-[3px] shadow-lg bg-[var(--surface-card)] ${
                  avatarUrl ? "cursor-zoom-in hover:scale-[1.02] transition-transform" : "cursor-default"
                }`}
                style={{
                  boxShadow: `0 0 0 3px ${readerLevelInfo.ring}`,
                }}
              >
                <div className="h-full w-full rounded-full overflow-hidden bg-[var(--contrast-block)] flex items-center justify-center">
                  <SafeImg
                    src={avatarUrl}
                    alt={displayName}
                    loading="eager"
                    className="h-full w-full object-cover"
                    fallback={
                      <span className="folio-display text-3xl sm:text-4xl font-bold text-[var(--contrast-ink)] select-none">
                        {avatarInitial}
                      </span>
                    }
                  />
                </div>
              </button>
              <span
                title={`Level ${readerLevelInfo.level} · ${userXp} XP`}
                className="folio-mono absolute -bottom-1 right-0 rounded-full border-2 border-[var(--surface-card)] bg-[var(--contrast-block)] px-2 py-0.5 text-[10px] font-bold text-[var(--contrast-ink)] shadow-sm"
              >
                Lv.{readerLevelInfo.level}
              </span>
            </div>

            <div className="space-y-2.5 min-w-0 flex-1 pt-1">
              {(displayTitle || isFoundingAuthor) && (
                <div className="flex flex-wrap items-center gap-2">
                  {isFoundingAuthor && (
                    <span
                      title={t(
                        "foundingAuthorBenefitBadgeDesc",
                        "Stand out with a numbered gold Founding Author badge on your profile and stories."
                      )}
                      className="inline-flex items-center gap-1.5 rounded-full border border-[#F59E0B]/60 bg-gradient-to-r from-[#0E1017] via-[#1C170D] to-[#0E1017] px-3 py-1 text-[11px] font-bold text-[#FCD34D] shadow-[0_6px_20px_-8px_rgba(245,158,11,0.65)]"
                    >
                      <Award className="h-3.5 w-3.5 text-[#F59E0B] shrink-0" />
                      <span className="folio-mono tracking-wide">{foundingSealLabel}</span>
                    </span>
                  )}
                  {displayTitle && (
                    <span className="folio-badge folio-badge-petrol">
                      {displayTitle}
                    </span>
                  )}
                </div>
              )}

              <div>
                <div className="flex flex-wrap items-center gap-2">
                  <h1 className="folio-display text-2xl sm:text-3xl font-bold text-ink-primary">
                    {displayName}
                  </h1>
                  {badges.map((badge) => (
                    <div key={badge.id} className="group/badge relative inline-flex">
                      <button
                        type="button"
                        aria-label={badge.title}
                        title={badge.title}
                        className={`inline-flex h-7 w-7 items-center justify-center rounded-full border transition-colors cursor-help ${badge.badgeClass}`}
                      >
                        {badge.icon}
                      </button>
                      <div
                        role="tooltip"
                        className="pointer-events-none absolute bottom-full left-1/2 -translate-x-1/2 mb-2 w-56 rounded-[12px] border border-border-subtle bg-[var(--contrast-block)] p-2.5 text-left text-[var(--contrast-ink)] opacity-0 shadow-lg transition-all duration-150 group-hover/badge:opacity-100 group-focus-within/badge:opacity-100 z-30"
                      >
                        <div className="text-xs font-bold">{badge.title}</div>
                        <div className="mt-0.5 text-[11px] opacity-85 leading-snug">
                          {badge.description}
                        </div>
                      </div>
                    </div>
                  ))}
                  {!isOwnProfile && (
                    <WriterSubscriberBadge targetUserId={targetUid} size="sm" />
                  )}
                </div>
                {displayHandle && (
                  <p className="folio-mono text-sm text-ink-muted mt-0.5">{displayHandle}</p>
                )}
              </div>

            {displayBio && (
              <p className="text-sm sm:text-base text-ink-secondary max-w-2xl leading-relaxed">
                {displayBio}
              </p>
            )}

            {/* Meta Info: Konum, Doğum Günü, Yazım Tarzı, Yayın Kanalı, Türler & Sosyal Linkler */}
            {(displayLocation ||
              formattedBirthDate ||
              displayWritingStyle ||
              writerChannel ||
              displayGenres.length > 0 ||
              socialInstagram ||
              socialTwitter ||
              socialTiktok ||
              socialCustomUrl) && (
              <div className="space-y-2.5 pt-1">
                <div className="flex flex-wrap items-center gap-x-4 gap-y-1.5 text-xs text-ink-secondary">
                  {displayLocation && (
                    <span className="inline-flex items-center gap-1">
                      <MapPin className="h-3.5 w-3.5 text-coral" />
                      {displayLocation}
                    </span>
                  )}
                  {formattedBirthDate && (
                    <span className="inline-flex items-center gap-1">
                      <Cake className="h-3.5 w-3.5 text-coral" />
                      {formattedBirthDate}
                    </span>
                  )}
                  {displayWritingStyle && (
                    <span className="inline-flex items-center gap-1">
                      <Feather className="h-3.5 w-3.5 text-petrol" />
                      {displayWritingStyle}
                    </span>
                  )}
                  {writerChannel && (
                    <Link
                      prefetch={false}
                      href={`/clubs/${encodeURIComponent(writerChannel.id)}`}
                      className="inline-flex items-center gap-1.5 rounded-full border border-[#E84A27]/35 bg-[#E84A27]/10 px-2.5 py-0.5 text-[11px] font-bold text-[#E84A27] hover:bg-[#E84A27]/18 transition-colors"
                    >
                      <Radio className="h-3 w-3 shrink-0" />
                      <span>#{writerChannel.name}</span>
                      <span className="folio-mono text-[10px] opacity-80">
                        · {formatCompactNumber(writerChannel.membersCount)}{" "}
                        {t("channelMembers", "Members").toLowerCase()}
                      </span>
                    </Link>
                  )}
                  {socialInstagram && (
                    <a
                      href={normalizeSocialHref(socialInstagram, "https://instagram.com/")}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-1 font-semibold hover:text-coral transition-colors"
                    >
                      <span>Instagram</span>
                      <ExternalLink className="h-3 w-3" />
                    </a>
                  )}
                  {socialTwitter && (
                    <a
                      href={normalizeSocialHref(socialTwitter, "https://x.com/")}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-1 font-semibold hover:text-coral transition-colors"
                    >
                      <span>X / Twitter</span>
                      <ExternalLink className="h-3 w-3" />
                    </a>
                  )}
                  {socialTiktok && (
                    <a
                      href={normalizeSocialHref(socialTiktok, "https://www.tiktok.com/@")}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-1 font-semibold hover:text-coral transition-colors"
                    >
                      <span>TikTok</span>
                      <ExternalLink className="h-3 w-3" />
                    </a>
                  )}
                  {socialCustomUrl && (
                    <a
                      href={normalizeSocialHref(socialCustomUrl, "https://")}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-1 font-semibold text-coral hover:underline"
                    >
                      <Globe className="h-3.5 w-3.5" />
                      <span>{socialCustomTitle || socialCustomUrl}</span>
                      <ExternalLink className="h-3 w-3" />
                    </a>
                  )}
                </div>

                {displayGenres.length > 0 && (
                  <div className="flex flex-wrap gap-1.5">
                    {displayGenres.map((g) => (
                      <span
                        key={g}
                        className="rounded-full border border-border-subtle bg-elevated px-2.5 py-0.5 text-[11px] font-semibold text-ink-secondary"
                      >
                        {getTranslatedCategory(g, t)}
                      </span>
                    ))}
                  </div>
                )}
              </div>
            )}

            <div className="flex flex-wrap items-center gap-2.5 pt-2">
              {!isOwnProfile ? (
                <>
                  <button
                    type="button"
                    onClick={handleToggleFollow}
                    className={`folio-btn !text-xs ${
                      isFollowing ? "folio-btn-contrast" : "folio-btn-coral"
                    }`}
                  >
                    {isFollowing ? (
                      <>
                        <UserCheck className="h-4 w-4" />
                        <span>{t("following", "Following")}</span>
                      </>
                    ) : (
                      <>
                        <UserPlus className="h-4 w-4" />
                        <span>{t("follow", "Follow")}</span>
                      </>
                    )}
                  </button>
                  {!isFollowListRestricted && !isBlocked && (
                    <Link
                      prefetch={false}
                      href={`/messages?user=${encodeURIComponent(targetUid)}`}
                      className="folio-btn folio-btn-outline !text-xs"
                    >
                      <MessageSquare className="h-4 w-4 text-coral" />
                      <span>{t("webSendMessageAction", "Send Message")}</span>
                    </Link>
                  )}
                  {isWriterSubscribable && (
                    <button
                      type="button"
                      onClick={handleSubscribeWriter}
                      disabled={subLoading || (isSubscribed && !canRenewSub)}
                      title={
                        subBenefits.length > 0
                          ? subBenefits.join(" • ")
                          : t("subscribeBenefit", "Access exclusive content and support your author.")
                      }
                      className="folio-btn folio-btn-outline !text-xs"
                    >
                      <Star className={`h-4 w-4 text-coral ${isSubscribed ? "fill-current" : ""}`} />
                      <span>
                        {canRenewSub
                          ? `${t("subRenewBtn", "Renew")} (${t("subDaysLeftShort", "{days}d left", { days: subDaysLeft })}) · ${subPriceValue}`
                          : isSubscribed
                            ? t("subscribed", "Subscribed")
                            : `${t("subscribe", "Subscribe")} · ${subPriceValue}`}
                      </span>
                    </button>
                  )}
                  <button
                    type="button"
                    onClick={handleToggleBlock}
                    className="folio-btn folio-btn-outline !text-xs"
                    title={isBlocked ? t("unblock", "Unblock") : t("webBlockLabel", "Block")}
                  >
                    <Ban className={`h-4 w-4 ${isBlocked ? "text-[var(--status-danger)]" : ""}`} />
                    <span>
                      {isBlocked ? t("unblock", "Unblock") : t("webBlockLabel", "Block")}
                    </span>
                  </button>
                  <button
                    type="button"
                    onClick={() => {
                      if (!user) {
                        router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
                        return;
                      }
                      setReportModalOpen(true);
                    }}
                    className="folio-btn folio-btn-outline !text-xs"
                    title={t("reportUser", "Report User")}
                  >
                    <Flag className="h-3.5 w-3.5 text-ink-muted" />
                    <span>{t("report", "Report")}</span>
                  </button>
                </>
              ) : (
                <>
                  <Link prefetch={false} href="/settings" className="folio-btn folio-btn-coral !text-xs">
                    <span>{t("editProfile", "Edit Profile")}</span>
                  </Link>
                  <button
                    type="button"
                    onClick={handleSyncStats}
                    disabled={syncingStats}
                    className="folio-btn folio-btn-outline !text-xs"
                    title={t("webSyncStatsTooltip", "Sync stats with your works")}
                  >
                    <RefreshCw
                      className={`h-3.5 w-3.5 ${syncingStats ? "animate-spin" : ""}`}
                    />
                    <span>{t("syncStats", "Refresh Stats")}</span>
                  </button>
                  <Link prefetch={false} href="/wrapped" className="folio-btn folio-btn-outline !text-xs">
                    <Sparkles className="h-3.5 w-3.5 text-coral" />
                    <span>{t("webCodexSummaryLink", "Codex Summary")}</span>
                  </Link>
                </>
              )}

              <button
                type="button"
                onClick={handleShare}
                className="folio-btn folio-btn-outline !text-xs"
              >
                {copied ? (
                  <>
                    <Check className="h-4 w-4 text-[var(--status-success)]" />
                    <span>{t("webProfileLinkCopied", "Profile Link Copied")}</span>
                  </>
                ) : (
                  <>
                    <Share2 className="h-4 w-4" />
                    <span>{t("webShareProfile", "Share Profile")}</span>
                  </>
                )}
              </button>
            </div>
            {actionMsg && (
              <p className="text-xs font-semibold text-coral pt-1">{actionMsg}</p>
            )}
          </div>
        </div>
        </div>

        {/* Unified Mobile-Synced Horizontal Bento Stats Bar */}
        <div className="grid grid-cols-2 sm:grid-cols-5 divide-y sm:divide-y-0 sm:divide-x divide-border-subtle rounded-[16px] border border-border-subtle bg-elevated/60 overflow-hidden">
          <button
            type="button"
            onClick={() => openFollowList("followers")}
            className="px-4 py-3.5 text-center hover:bg-elevated transition-colors cursor-pointer"
          >
            <div className="folio-display text-xl font-bold text-ink-primary">
              {formatCompactNumber(followersCount)}
            </div>
            <div className="folio-mono text-[10px] font-bold text-ink-muted inline-flex items-center justify-center gap-1 mt-0.5 uppercase">
              <Users className="h-3 w-3 text-petrol" />
              {t("webFollowersStatUpper", "FOLLOWERS")}
              {isFollowListRestricted && <Lock className="h-2.5 w-2.5 text-ink-muted" />}
            </div>
          </button>

          <button
            type="button"
            onClick={() => openFollowList("following")}
            className="px-4 py-3.5 text-center hover:bg-elevated transition-colors cursor-pointer"
          >
            <div className="folio-display text-xl font-bold text-ink-primary">
              {formatCompactNumber(followingCount)}
            </div>
            <div className="folio-mono text-[10px] font-bold text-ink-muted inline-flex items-center justify-center gap-1 mt-0.5 uppercase">
              <UserCheck className="h-3 w-3 text-coral" />
              {t("webFollowingStatUpper", "FOLLOWING")}
              {isFollowListRestricted && <Lock className="h-2.5 w-2.5 text-ink-muted" />}
            </div>
          </button>

          <button
            type="button"
            onClick={() => {
              document
                .getElementById("profile-tabs-section")
                ?.scrollIntoView({ behavior: "smooth", block: "start" });
            }}
            className="px-4 py-3.5 text-center hover:bg-elevated transition-colors cursor-pointer"
          >
            <div className="folio-display text-xl font-bold text-ink-primary">
              {shownWorksCount}
            </div>
            <div className="folio-mono text-[10px] font-bold text-ink-muted inline-flex items-center justify-center gap-1 mt-0.5 uppercase">
              <BookOpen className="h-3 w-3 text-coral" />
              {t("webWorksStatUpper", "WORKS")}
            </div>
          </button>

          {isOwnProfile ? (
            <Link
              prefetch={false}
              href="/wrapped"
              className="px-4 py-3.5 text-center hover:bg-elevated transition-colors"
              title="Codex Wrapped"
            >
              <div className="folio-display text-xl font-bold text-ink-primary">
                {formatCompactNumber(shownTotalViews)}
              </div>
              <div className="folio-mono text-[10px] font-bold text-ink-muted inline-flex items-center justify-center gap-1 mt-0.5 uppercase">
                <Eye className="h-3 w-3" />
                {t("webReadsStatUpper", "READS")}
              </div>
            </Link>
          ) : (
            <div className="px-4 py-3.5 text-center">
              <div className="folio-display text-xl font-bold text-ink-primary">
                {formatCompactNumber(shownTotalViews)}
              </div>
              <div className="folio-mono text-[10px] font-bold text-ink-muted inline-flex items-center justify-center gap-1 mt-0.5 uppercase">
                <Eye className="h-3 w-3" />
                {t("webReadsStatUpper", "READS")}
              </div>
            </div>
          )}

          <div className="px-4 py-3.5 text-center col-span-2 sm:col-span-1">
            <div className="folio-display text-xl font-bold text-ink-primary">
              {formatCompactNumber(shownTotalLikes)}
            </div>
            <div className="folio-mono text-[10px] font-bold text-ink-muted inline-flex items-center justify-center gap-1 mt-0.5 uppercase">
              <Heart className="h-3 w-3 text-coral" />
              {t("webLikesStatUpper", "LIKES")}
            </div>
          </div>
        </div>
      </div>

      {/* Full-Screen Avatar / Cover Lightbox (Matches Mobile FullScreenImageViewer) */}
      {previewMedia && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/85 p-4 backdrop-blur-sm"
          onClick={() => setPreviewMedia(null)}
        >
          <div
            className="relative max-w-3xl max-h-[88vh] flex flex-col items-center gap-3"
            onClick={(e) => e.stopPropagation()}
          >
            <button
              type="button"
              onClick={() => setPreviewMedia(null)}
              aria-label={t("close", "Close")}
              className="absolute -top-11 right-0 h-9 w-9 rounded-full bg-white/15 text-white hover:bg-white/25 flex items-center justify-center cursor-pointer"
            >
              <X className="h-5 w-5" />
            </button>
            <SafeImg
              src={previewMedia.url}
              alt={previewMedia.label}
              className="max-h-[82vh] max-w-full rounded-[16px] object-contain shadow-2xl"
            />
          </div>
        </div>
      )}

      {/* Report User Modal (Matches Mobile PublicProfileScreen _showReportDialog) */}
      {reportModalOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm"
          onClick={() => setReportModalOpen(false)}
        >
          <form
            onSubmit={handleSubmitReport}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("reportUser", "Report User")}
              </h3>
              <button
                type="button"
                onClick={() => setReportModalOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {t("profileReportPrompt", "Why would you like to report {name}?", {
                name: displayName,
              })}
            </p>
            <div className="flex flex-wrap gap-1.5">
              {[
                t("reportReasonSpam", "Spam or advertising"),
                t("reportReasonHarassment", "Harassment or hate speech"),
                t("reportReasonInappropriateProfile", "Inappropriate profile content"),
                t("reportReasonImpersonation", "Impersonation"),
              ].map((preset) => (
                <button
                  key={preset}
                  type="button"
                  onClick={() => setReportReason(preset)}
                  className={`rounded-full border px-2.5 py-1 text-[11px] font-semibold transition-colors cursor-pointer ${
                    reportReason === preset
                      ? "border-coral bg-[#E84A27]/12 text-coral"
                      : "border-border-subtle bg-elevated text-ink-secondary hover:border-coral/50"
                  }`}
                >
                  {preset}
                </button>
              ))}
            </div>
            <textarea
              required
              rows={3}
              value={reportReason}
              onChange={(e) => setReportReason(e.target.value)}
              placeholder={t("reportReason", "Describe the issue...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setReportModalOpen(false)}
                className="folio-btn folio-btn-outline !text-xs"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={!reportReason.trim() || submittingReport}
                className="folio-btn folio-btn-coral !text-xs"
              >
                {submittingReport
                  ? t("sending", "Sending...")
                  : t("send", "Send")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Followers / Following List Modal */}
      {followModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-5 space-y-4 max-h-[75vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {followModal === "followers"
                  ? t("followers", "Followers")
                  : t("following", "Following")}
              </h3>
              <button type="button" onClick={() => setFollowModal(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {followLocked ? (
                <div className="py-8 px-4 text-center space-y-3">
                  <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-petrol/15 text-petrol">
                    <Shield className="h-6 w-6" />
                  </div>
                  <div className="folio-display text-sm font-bold text-ink-primary">
                    {t("minorFollowListPrivateTitle", "Follow List Protected")}
                  </div>
                  <p className="text-xs text-ink-secondary leading-relaxed">
                    {t(
                      "minorFollowListPrivateNotice",
                      "For the safety of users aged 13–17, follower and following lists are private and only visible to the account owner."
                    )}
                  </p>
                </div>
              ) : followLoading ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t("loading", "Loading...")}
                </p>
              ) : followUsers.length === 0 ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t("webNoOneHereYet", "Nobody here yet.")}
                </p>
              ) : (
                followUsers.map((fu) => (
                  <Link
                    prefetch={false}
                    key={fu.uid}
                    href={`/user/${fu.uid}`}
                    onClick={() => setFollowModal(null)}
                    className="flex items-center gap-3 py-2.5 hover:text-coral"
                  >
                    <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                      <SafeImg
                        src={fu.profilePic}
                        alt={fu.name || t("webUserDefault", "User")}
                        className="h-full w-full object-cover"
                      />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-bold truncate">
                        {fu.name || t("webUserDefault", "User")}
                      </div>
                      {fu.username && (
                        <div className="text-[11px] text-ink-muted truncate">{fu.username}</div>
                      )}
                    </div>
                  </Link>
                ))
              )}
            </div>
          </div>
        </div>
      )}
      {/* Nocturnal Folio Writer Subscription Benefits Modal (replaces window.confirm) */}
      {subModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md overflow-hidden">
            <div className="relative bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-6 space-y-3 border-b border-white/10">
              <button
                type="button"
                onClick={() => !subLoading && setSubModalOpen(false)}
                className="absolute right-4 top-4 text-white/70 hover:text-white cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
              <span className="inline-flex items-center gap-1.5 rounded-[8px] border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/20 px-2.5 py-1 folio-mono text-[10.5px] font-bold text-[var(--signal-coral)]">
                <Crown className="h-3.5 w-3.5" />
                {t("webSubscriptionsTab", "Writer Subscription")}
              </span>
              <div className="flex items-center gap-3 pt-1">
                <div className="h-12 w-12 rounded-full border border-white/20 bg-white/10 overflow-hidden shrink-0 flex items-center justify-center">
                  <SafeImg
                    src={avatarUrl}
                    alt={displayName}
                    className="h-full w-full object-cover"
                    fallback={<span className="folio-display font-bold">{avatarInitial}</span>}
                  />
                </div>
                <div className="min-w-0">
                  <h3 className="folio-display text-lg font-extrabold truncate">
                    {displayName}
                  </h3>
                  <div className="folio-mono text-xs text-[var(--signal-coral)] font-bold">
                    {subPriceValue} Codex Coin / 30d
                  </div>
                </div>
              </div>
            </div>

            <div className="p-6 space-y-4">
              <div className="space-y-2.5 text-sm text-ink-secondary">
                <div className="flex items-start gap-2.5">
                  <Sparkles className="h-4 w-4 text-coral shrink-0 mt-0.5" />
                  <span>{t("webSubBenefitEarlyAccess", "Instant access to subscriber-only & early-access chapters.")}</span>
                </div>
                <div className="flex items-start gap-2.5">
                  <Crown className="h-4 w-4 text-amber-500 shrink-0 mt-0.5" />
                  <span>{t("webSubBenefitBadge", "Exclusive subscriber supporter badge on comments & clubs.")}</span>
                </div>
                <div className="flex items-start gap-2.5">
                  <Heart className="h-4 w-4 text-petrol shrink-0 mt-0.5" />
                  <span>{t("webSubBenefitSupport", "Directly support the author's ongoing creative work.")}</span>
                </div>
              </div>

              {(() => {
                const viewerCoins =
                  Number(authProfile?.codexCoins || 0) +
                  Number(authProfile?.bonusCoins || 0);
                const enough = viewerCoins >= subPriceValue;
                return (
                  <div className="space-y-3 pt-1">
                    <div className="flex items-center justify-between rounded-[12px] border border-border-subtle bg-canvas px-3.5 py-2.5 text-xs">
                      <span className="text-ink-secondary">
                        {t("currentBalance", "Current Balance")}
                      </span>
                      <span
                        className={`folio-mono font-bold ${
                          enough ? "text-[var(--status-success)]" : "text-[var(--status-danger)]"
                        }`}
                      >
                        {viewerCoins.toLocaleString(locale)} Coin
                      </span>
                    </div>
                    <div className="flex items-center justify-end gap-2">
                      <button
                        type="button"
                        disabled={subLoading}
                        onClick={() => setSubModalOpen(false)}
                        className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                      >
                        {t("cancel", "Cancel")}
                      </button>
                      {enough ? (
                        <button
                          type="button"
                          disabled={subLoading}
                          onClick={handleConfirmSubscribeWriter}
                          className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs disabled:opacity-50"
                        >
                          {subLoading
                            ? t("loading", "Loading...")
                            : t("subscribe", "Subscribe")}
                        </button>
                      ) : (
                        <Link
                          prefetch={false}
                          href="/wallet?tab=store"
                          className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs"
                        >
                          {t("webCoinStoreTab", "Coin Store")}
                        </Link>
                      )}
                    </div>
                  </div>
                );
              })()}
            </div>
          </div>
        </div>
      )}
    </section>
  );
}
