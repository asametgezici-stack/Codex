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
  BadgeCheck,
  Ban,
  BookOpen,
  Check,
  Crown,
  ExternalLink,
  Eye,
  Feather,
  Gift,
  Globe,
  Heart,
  MapPin,
  RefreshCw,
  Share2,
  Star,
  UserCheck,
  UserIcon,
  UserPlus,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { SafeImg } from "./SafeImg";
import { formatCompactNumber, sanitizeCoverUrl } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";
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
  const targetUid = initialProfile.uid;
  const isOwnProfile = Boolean(user && user.uid === targetUid);

  const [isFollowing, setIsFollowing] = useState(false);
  const [followersCount, setFollowersCount] = useState(
    initialProfile.followersCount
  );
  const [liveDoc, setLiveDoc] = useState<Record<string, unknown> | null>(null);
  const [copied, setCopied] = useState(false);
  const [isBlocked, setIsBlocked] = useState(false);
  const [followModal, setFollowModal] = useState<"followers" | "following" | null>(null);
  const [followUsers, setFollowUsers] = useState<
    Array<{ uid: string; name: string; username: string; profilePic: string }>
  >([]);
  const [followLoading, setFollowLoading] = useState(false);
  const [subLoading, setSubLoading] = useState(false);
  const [isSubscribed, setIsSubscribed] = useState(false);
  const [tipOpen, setTipOpen] = useState(false);
  const [tipAmount, setTipAmount] = useState(25);
  const [actionMsg, setActionMsg] = useState("");
  const [syncingStats, setSyncingStats] = useState(false);
  const [syncedStats, setSyncedStats] = useState<{
    works: number;
    views: number;
    likes: number;
  } | null>(null);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    Promise.all([
      getDoc(doc(db, "users", targetUid)),
      !isOwnProfile
        ? getDoc(doc(db, "users", user.uid, "following", targetUid))
        : Promise.resolve(null),
      !isOwnProfile
        ? getDoc(doc(db, "users", user.uid, "blocked_users", targetUid))
        : Promise.resolve(null),
      !isOwnProfile
        ? getDoc(doc(db, "users", user.uid, "activeSubscriptions", targetUid))
        : Promise.resolve(null),
    ])
      .then(([userSnap, followSnap, blockSnap, subSnap]) => {
        if (cancelled) return;
        if (userSnap.exists()) {
          const d = userSnap.data() as Record<string, unknown>;
          setLiveDoc(d);
          const statsMap = d.stats as Record<string, unknown> | undefined;
          const fc = Number(d.followerCount ?? statsMap?.followers ?? 0);
          if (fc > 0) setFollowersCount(fc);
        }
        if (followSnap && followSnap.exists()) {
          setIsFollowing(true);
        }
        if (blockSnap && blockSnap.exists()) {
          setIsBlocked(true);
        }
        if (subSnap && subSnap.exists()) {
          setIsSubscribed(true);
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
  const isPioneer =
    Boolean(activeSource ? activeSource.isFounder === true : initialProfile.isFounder) ||
    (typeof joinIndex === "number" && Number.isFinite(joinIndex) && joinIndex > 0 && joinIndex <= 1000);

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
  const socialInstagram =
    (activeSource && typeof activeSource.instagram === "string" && activeSource.instagram.trim()) ||
    initialProfile.instagram ||
    "";
  const socialTwitter =
    (activeSource && typeof activeSource.twitter === "string" && activeSource.twitter.trim()) ||
    initialProfile.twitter ||
    "";
  const socialTiktok =
    (activeSource && typeof activeSource.tiktok === "string" && activeSource.tiktok.trim()) ||
    initialProfile.tiktok ||
    "";
  const socialCustomUrl =
    (activeSource && typeof activeSource.customUrl === "string" && activeSource.customUrl.trim()) ||
    initialProfile.customUrl ||
    "";
  const socialCustomTitle =
    (activeSource &&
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

  const isPremium =
    activeSource ? activeSource.isPremium === true : Boolean(initialProfile.isPremium);

  const badges: BadgeHoverItem[] = [];
  if (verified) {
    badges.push({
      id: "verified",
      title: "Doğrulanmış Hesap",
      description: "Bu hesabın özgün ve onaylı bir Codex üyesine ait olduğu doğrulanmıştır.",
      badgeClass:
        "bg-[#E84A27]/12 text-[#E84A27] border-[#E84A27]/35 hover:bg-[#E84A27]/20",
      icon: <BadgeCheck className="h-4 w-4 fill-[#E84A27] text-white shrink-0" />,
    });
  }
  if (isPioneer) {
    badges.push({
      id: "pioneer",
      title: joinIndex ? `Öncü Üye (#${joinIndex})` : "Öncü Üye",
      description: "Codex topluluğunun ilk 1.000 erken dönem kurucu üyesinden biridir.",
      badgeClass:
        "bg-amber-500/15 text-amber-600 dark:text-amber-400 border-amber-500/40 hover:bg-amber-500/25",
      icon: <Star className="h-3.5 w-3.5 fill-amber-500 text-amber-500 shrink-0" />,
    });
  }
  if (isPremium) {
    badges.push({
      id: "premium",
      title: "Codex Premium",
      description: "Aktif Codex Premium aboneliğine sahip ayrıcalıklı üye.",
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
          authProfile?.name || user.displayName || "Bir Okur";
        const senderImg = authProfile?.profilePic || user.photoURL || "";
        await addDoc(collection(db, "users", targetUid, "notifications"), {
          senderId: user.uid,
          title: `${senderName} seni takip etmeye başladı`,
          body: `${senderName} seni takip etmeye başladı.`,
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
      setActionMsg("Kullanıcının engeli kaldırıldı.");
    } else {
      await setDoc(blockRef, {
        name: displayName,
        username: displayHandle,
        profilePic: avatarUrl,
        blockedAt: serverTimestamp(),
      }).catch(() => {});
      setIsBlocked(true);
      setActionMsg("Kullanıcı engellendi.");
    }
  };

  const openFollowList = async (kind: "followers" | "following") => {
    setFollowModal(kind);
    setFollowLoading(true);
    setFollowUsers([]);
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
            name: String(uData.name || uData.username || "Kullanıcı"),
            username: String(uData.username || ""),
            profilePic: sanitizeCoverUrl(uData.profilePic),
          };
        })
      );
      setFollowUsers(profiles);
    } finally {
      setFollowLoading(false);
    }
  };

  const handleSubscribeWriter = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    const subPrice = Number(liveDoc?.subscriptionPrice || 50);
    if (!confirm(`${displayName} yazarına aylık ${subPrice} Codex Coin ile abone olmak istiyor musun?`)) {
      return;
    }
    setSubLoading(true);
    setActionMsg("");
    try {
      const fn = httpsCallable<
        { writerId: string; coinPrice: number },
        { success: boolean; error?: string }
      >(functions, "subscribeToWriter");
      const res = await fn({ writerId: targetUid, coinPrice: subPrice });
      if (!res.data.success) {
        setActionMsg(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? "Yetersiz Codex Coin bakiyesi."
            : "Abonelik başlatılamadı."
        );
        return;
      }
      setIsSubscribed(true);
      setActionMsg("Yazara aylık aboneliğin aktif edildi!");
    } catch {
      setActionMsg("Abonelik sırasında hata oluştu.");
    } finally {
      setSubLoading(false);
    }
  };

  const handleSendProfileTip = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/user/${targetUid}`)}`);
      return;
    }
    setActionMsg("");
    try {
      const fn = httpsCallable<
        { authorId: string; amount: number; storyTitle: string; chapterTitle: string },
        { success: boolean; error?: string }
      >(functions, "sendTip");
      const res = await fn({
        authorId: targetUid,
        amount: tipAmount,
        storyTitle: "Profil Desteği",
        chapterTitle: "Bahşiş",
      });
      if (!res.data.success) {
        setActionMsg("Yetersiz Codex Coin bakiyesi.");
        return;
      }
      setTipOpen(false);
      setActionMsg(`${displayName} için ${tipAmount} Coin bahşiş gönderildi!`);
    } catch {
      setActionMsg("Bahşiş gönderilemedi.");
    }
  };

  const handleShare = async () => {
    const shareUrl = `https://codexstories.com/user/${targetUid}`;
    try {
      if (navigator.share) {
        await navigator.share({ title: displayName, url: shareUrl });
        return;
      }
    } catch {}
    try {
      await navigator.clipboard.writeText(shareUrl);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {}
  };

  const handleSyncStats = async () => {
    if (!user || !isOwnProfile || syncingStats) return;
    setSyncingStats(true);
    setActionMsg("");
    try {
      const snap = await getDocs(
        query(
          collection(db, "stories"),
          where("authorId", "==", targetUid),
          where("isPublished", "==", true),
          limit(200)
        )
      );
      let views = 0;
      let likes = 0;
      snap.docs.forEach((d) => {
        const s = (d.data().stats || {}) as Record<string, unknown>;
        views += Number(s.views || 0);
        likes += Number(s.likes || 0);
      });
      const works = snap.size;
      await Promise.all([
        updateDoc(doc(db, "users", targetUid), {
          "stats.works": works,
          totalViews: views,
          totalLikes: likes,
        }).catch(() => {}),
        setDoc(
          doc(db, "user_stats", targetUid),
          {
            "stats.works": works,
            totalViews: views,
            totalLikes: likes,
          },
          { merge: true }
        ).catch(() => {}),
      ]);
      setSyncedStats({ works, views, likes });
      setActionMsg("İstatistiklerin güncel eserlerinle senkronize edildi.");
    } catch {
      setActionMsg("İstatistikler yenilenemedi.");
    } finally {
      setSyncingStats(false);
    }
  };

  const normalizeSocialHref = (raw: string, base: string): string => {
    const clean = raw.trim();
    if (/^https?:\/\//i.test(clean)) return clean;
    return `${base}${clean.replace(/^@+/, "")}`;
  };

  return (
    <section className="folio-bento overflow-hidden">
      {/* Cover Banner (Mobildeki coverPic tam karşılığı) */}
      {coverPicUrl ? (
        <div className="relative h-40 sm:h-52 w-full bg-elevated overflow-hidden border-b border-border-subtle">
          <SafeImg
            src={coverPicUrl}
            alt={`${displayName} kapak görseli`}
            loading="eager"
            className="h-full w-full object-cover"
          />
          <div className="absolute inset-0 bg-gradient-to-t from-black/55 via-black/15 to-transparent" />
        </div>
      ) : (
        <div className="h-20 sm:h-24 w-full bg-gradient-to-r from-[var(--signal-coral)]/18 via-[var(--petrol-teal)]/14 to-elevated border-b border-border-subtle" />
      )}

      <div className="p-6 sm:p-8 flex flex-col md:flex-row gap-8 items-start justify-between">
        <div className="flex flex-col sm:flex-row gap-6 items-start flex-1 min-w-0">
          <div className="h-24 w-24 sm:h-28 sm:w-28 -mt-12 sm:-mt-14 relative z-10 rounded-[22px] border-4 border-[var(--surface-card)] ring-2 ring-coral bg-elevated overflow-hidden shrink-0 flex items-center justify-center shadow-lg">
            <SafeImg
              src={avatarUrl}
              alt={displayName}
              loading="eager"
              className="h-full w-full object-cover"
              fallback={<UserIcon className="h-10 w-10 text-ink-secondary" />}
            />
          </div>

          <div className="space-y-3 min-w-0 flex-1">
            <div className="flex flex-wrap items-center gap-2">
              <span className="folio-badge folio-badge-petrol">
                {displayTitle || "YAZAR & OKUR"}
              </span>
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
            </div>

            <div>
              <h1 className="folio-display text-3xl sm:text-4xl font-bold text-ink-primary">
                {displayName}
              </h1>
              {displayHandle && (
                <p className="folio-mono text-sm text-ink-muted mt-0.5">{displayHandle}</p>
              )}
            </div>

            {displayBio && (
              <p className="text-sm sm:text-base text-ink-secondary max-w-2xl leading-relaxed">
                {displayBio}
              </p>
            )}

            {/* Meta Info: Konum, Yazım Tarzı, Türler & Sosyal Linkler */}
            {(displayLocation ||
              displayWritingStyle ||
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
                  {displayWritingStyle && (
                    <span className="inline-flex items-center gap-1">
                      <Feather className="h-3.5 w-3.5 text-petrol" />
                      {displayWritingStyle}
                    </span>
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
                        {g}
                      </span>
                    ))}
                  </div>
                )}
              </div>
            )}

            <div className="flex flex-wrap items-center gap-3 pt-1">
              {!isOwnProfile ? (
                <button
                  type="button"
                  onClick={handleToggleFollow}
                  className={`folio-btn ${
                    isFollowing ? "folio-btn-contrast" : "folio-btn-coral"
                  }`}
                >
                  {isFollowing ? (
                    <>
                      <UserCheck className="h-4 w-4" />
                      <span>Takip Ediliyor</span>
                    </>
                  ) : (
                    <>
                      <UserPlus className="h-4 w-4" />
                      <span>Takip Et</span>
                    </>
                  )}
                  <span className="folio-mono">({followersCount})</span>
                </button>
              ) : (
                <>
                  <Link href="/settings" className="folio-btn folio-btn-coral">
                    <span>Profili Düzenle</span>
                  </Link>
                  <button
                    type="button"
                    onClick={handleSyncStats}
                    disabled={syncingStats}
                    className="folio-btn folio-btn-outline !text-xs"
                    title="İstatistikleri Eserlerinle Senkronize Et"
                  >
                    <RefreshCw
                      className={`h-3.5 w-3.5 ${syncingStats ? "animate-spin" : ""}`}
                    />
                    <span>İstatistikleri Yenile</span>
                  </button>
                </>
              )}

              {!isOwnProfile && (
                <>
                  <button
                    type="button"
                    onClick={handleSubscribeWriter}
                    disabled={subLoading || isSubscribed}
                    className="folio-btn folio-btn-outline !text-xs"
                  >
                    <Star className={`h-4 w-4 text-coral ${isSubscribed ? "fill-current" : ""}`} />
                    <span>{isSubscribed ? "Abonesin" : "Abone Ol"}</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTipOpen(true)}
                    className="folio-btn folio-btn-outline !text-xs"
                  >
                    <Gift className="h-4 w-4 text-coral" />
                    <span>Bahşiş</span>
                  </button>
                  <button
                    type="button"
                    onClick={handleToggleBlock}
                    className="folio-btn folio-btn-outline !text-xs"
                    title={isBlocked ? "Engeli Kaldır" : "Engelle"}
                  >
                    <Ban className={`h-4 w-4 ${isBlocked ? "text-[var(--status-danger)]" : ""}`} />
                    <span>{isBlocked ? "Engeli Kaldır" : "Engelle"}</span>
                  </button>
                </>
              )}

              <button
                type="button"
                onClick={handleShare}
                className="folio-btn folio-btn-outline"
              >
                {copied ? (
                  <>
                    <Check className="h-4 w-4 text-[var(--status-success)]" />
                    <span>Profil Linki Kopyalandı</span>
                  </>
                ) : (
                  <>
                    <Share2 className="h-4 w-4" />
                    <span>Profili Paylaş</span>
                  </>
                )}
              </button>
            </div>
            {actionMsg && (
              <p className="text-xs font-semibold text-coral pt-1">{actionMsg}</p>
            )}
          </div>
        </div>

        {/* Profile Stats Grid */}
        <div className="grid grid-cols-2 sm:grid-cols-4 md:grid-cols-2 gap-3 w-full md:w-72 shrink-0">
          <div className="folio-bento-elevated p-3.5 text-center">
            <div className="folio-mono text-[10px] text-ink-muted inline-flex items-center gap-1">
              <BookOpen className="h-3 w-3 text-coral" /> ESER
            </div>
            <div className="folio-display text-xl font-bold mt-0.5">
              {shownWorksCount}
            </div>
          </div>
          <button
            type="button"
            onClick={() => openFollowList("followers")}
            className="folio-bento-elevated p-3.5 text-center hover:border-coral transition-colors cursor-pointer"
          >
            <div className="folio-mono text-[10px] text-ink-muted inline-flex items-center gap-1">
              <Users className="h-3 w-3 text-petrol" /> TAKİPÇİ
            </div>
            <div className="folio-display text-xl font-bold mt-0.5">
              {formatCompactNumber(followersCount)}
            </div>
          </button>
          <button
            type="button"
            onClick={() => openFollowList("following")}
            className="folio-bento-elevated p-3.5 text-center hover:border-coral transition-colors cursor-pointer col-span-2 sm:col-span-4 md:col-span-2"
          >
            <div className="folio-mono text-[10px] text-ink-muted inline-flex items-center gap-1">
              <Users className="h-3 w-3 text-coral" /> TAKİP EDİLENLER ({formatCompactNumber(followingCount)}) →
            </div>
          </button>
          <div className="folio-bento-elevated p-3.5 text-center">
            <div className="folio-mono text-[10px] text-ink-muted inline-flex items-center gap-1">
              <Eye className="h-3 w-3" /> OKUNMA
            </div>
            <div className="folio-display text-xl font-bold mt-0.5">
              {formatCompactNumber(shownTotalViews)}
            </div>
          </div>
          <div className="folio-bento-elevated p-3.5 text-center">
            <div className="folio-mono text-[10px] text-ink-muted inline-flex items-center gap-1">
              <Heart className="h-3 w-3 text-coral" /> BEĞENİ
            </div>
            <div className="folio-display text-xl font-bold mt-0.5">
              {formatCompactNumber(shownTotalLikes)}
            </div>
          </div>
        </div>
      </div>

      {/* Followers / Following List Modal */}
      {followModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-5 space-y-4 max-h-[75vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {followModal === "followers" ? "Takipçiler" : "Takip Edilenler"}
              </h3>
              <button type="button" onClick={() => setFollowModal(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {followLoading ? (
                <p className="py-6 text-center text-xs text-ink-muted">Yükleniyor...</p>
              ) : followUsers.length === 0 ? (
                <p className="py-6 text-center text-xs text-ink-muted">Henüz kimse yok.</p>
              ) : (
                followUsers.map((fu) => (
                  <Link
                    key={fu.uid}
                    href={`/user/${fu.uid}`}
                    onClick={() => setFollowModal(null)}
                    className="flex items-center gap-3 py-2.5 hover:text-coral"
                  >
                    <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                      <SafeImg src={fu.profilePic} alt={fu.name} className="h-full w-full object-cover" />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-bold truncate">{fu.name}</div>
                      {fu.username && <div className="text-[11px] text-ink-muted truncate">{fu.username}</div>}
                    </div>
                  </Link>
                ))
              )}
            </div>
          </div>
        </div>
      )}

      {/* Profile Tip Modal */}
      {tipOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleSendProfileTip} className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">{displayName} · Bahşiş</h3>
              <button type="button" onClick={() => setTipOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex flex-wrap gap-2">
              {[10, 25, 50, 100].map((amt) => (
                <button
                  key={amt}
                  type="button"
                  onClick={() => setTipAmount(amt)}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    tipAmount === amt ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  {amt} Coin
                </button>
              ))}
            </div>
            <button type="submit" className="folio-btn folio-btn-coral w-full">
              {tipAmount} Coin Bahşiş Gönder
            </button>
          </form>
        </div>
      )}
    </section>
  );
}
