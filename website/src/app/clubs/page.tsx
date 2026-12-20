"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  collection,
  doc,
  DocumentSnapshot,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  runTransaction,
  serverTimestamp,
  startAfter,
  where,
  writeBatch,
} from "firebase/firestore";
import {
  BookOpen,
  Crown,
  Loader2,
  MessageSquare,
  Plus,
  RefreshCw,
  Search,
  ShieldAlert,
  Sparkles,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { isMinorFromDocs } from "@/components/WebPrivacySafetyCard";
import { isActivePremiumUser } from "@/lib/auth-helpers";
import { db } from "@/lib/firebase-client";
import { sanitizeCoverUrl } from "@/lib/content-parser";

interface ClubChannel {
  id: string;
  name: string;
  description: string;
  imageUrl: string;
  ownerId: string;
  category: string;
  membersCount: number;
  isPublic: boolean;
  isVip: boolean;
  minCoinCost: number;
  isMature: boolean;
  featuredStoryId: string;
  featuredStoryTitle: string;
  featuredStoryCover: string;
  lastMessageSender: string;
  lastMessageText: string;
}

const PAGE_SIZE = 20;
const BASE_MAX_CLUBS = 3;
const CACHE_TTL_MS = 90_000;

const CATEGORY_IDS = [
  "all",
  "general",
  "fantasy",
  "romance",
  "scifi",
  "mystery",
  "writers",
] as const;

const RANDOM_COVERS = [
  "https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=500&q=80",
  "https://images.unsplash.com/photo-1521737604893-d14cc237f11d?auto=format&fit=crop&w=500&q=80",
  "https://images.unsplash.com/photo-1493246507139-91e8fad9978e?auto=format&fit=crop&w=500&q=80",
  "https://images.unsplash.com/photo-1510511459019-5dda7724fd82?auto=format&fit=crop&w=500&q=80",
  "https://images.unsplash.com/photo-1524178232363-1fb2b075b655?auto=format&fit=crop&w=500&q=80",
];

let cachedClubsPage: {
  uid: string;
  items: ClubChannel[];
  lastDoc: DocumentSnapshot | null;
  hasMore: boolean;
  fetchedAt: number;
} | null = null;

function parseChannelDoc(
  id: string,
  data: Record<string, unknown>,
  defaultName: string
): ClubChannel {
  const rawLast =
    data.lastMessage && typeof data.lastMessage === "object"
      ? (data.lastMessage as Record<string, unknown>)
      : null;
  const rawLastText = String(rawLast?.content || rawLast?.text || "").trim();
  const maskedLastText = rawLastText.replace(/\|\|[^|]+\|\|/g, "[Spoiler]");
  const ageRating = String(data.ageRating || "").toLowerCase();
  const cat = String(data.category || "general").toLowerCase();
  const minCoinCost = Math.max(0, Number(data.minCoinCost || 0));

  return {
    id,
    name: String(data.name || defaultName),
    description: String(data.description || ""),
    imageUrl: sanitizeCoverUrl(data.imageUrl || data.avatarUrl || data.coverUrl),
    ownerId: String(data.ownerId || data.createdBy || ""),
    category: cat || "general",
    membersCount: Math.max(0, Number(data.membersCount || 0)),
    isPublic: data.isPublic !== false,
    isVip:
      data.isVip === true ||
      data.vipOnly === true ||
      data.requiresSubscription === true ||
      minCoinCost > 0,
    minCoinCost,
    isMature:
      data.isMature === true ||
      data.isAdult === true ||
      ageRating === "18+" ||
      ageRating === "+18" ||
      ageRating === "mature" ||
      cat === "mature" ||
      cat === "18+" ||
      cat === "+18",
    featuredStoryId: String(data.featuredStoryId || data.storyId || ""),
    featuredStoryTitle: String(data.featuredStoryTitle || data.storyTitle || ""),
    featuredStoryCover: sanitizeCoverUrl(
      data.featuredStoryCover || data.storyCoverUrl
    ),
    lastMessageSender: String(rawLast?.senderName || "").trim(),
    lastMessageText: maskedLastText,
  };
}

export default function BookClubsPage() {
  const router = useRouter();
  const { user, profile, isAdmin, myActiveSubscriberIds } = useAuth();
  const { t, locale } = useI18n();
  const isTr = locale === "tr";

  const [tab, setTab] = useState<"all" | "mine">("all");
  const [selectedCategory, setSelectedCategory] = useState<string>("all");
  const [searchQuery, setSearchQuery] = useState("");
  const [clubs, setClubs] = useState<ClubChannel[]>(
    cachedClubsPage?.items ?? []
  );
  const [lastDoc, setLastDoc] = useState<DocumentSnapshot | null>(
    cachedClubsPage?.lastDoc ?? null
  );
  const [hasMore, setHasMore] = useState<boolean>(
    cachedClubsPage?.hasMore ?? false
  );
  const [loading, setLoading] = useState(!cachedClubsPage);
  const [loadingMore, setLoadingMore] = useState(false);
  const [myClubIds, setMyClubIds] = useState<Set<string>>(new Set());
  const [togglingIds, setTogglingIds] = useState<Set<string>>(new Set());
  const [notice, setNotice] = useState<string | null>(null);
  const [isMinorAccount, setIsMinorAccount] = useState(false);

  // Create Club Modal
  const [createOpen, setCreateOpen] = useState(false);
  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [createCategory, setCreateCategory] = useState("general");
  const [createIsVip, setCreateIsVip] = useState(false);
  const [createIsMature, setCreateIsMature] = useState(false);
  const [stories, setStories] = useState<
    Array<{ id: string; title: string; coverUrl: string }>
  >([]);
  const [selectedStoryId, setSelectedStoryId] = useState("");
  const [creating, setCreating] = useState(false);
  const [createError, setCreateError] = useState<string | null>(null);
  const [ownedCount, setOwnedCount] = useState(0);

  const isPro = isActivePremiumUser(profile);
  const extraClubSlots = Math.max(
    0,
    Math.min(
      20,
      Number(
        (profile as unknown as Record<string, unknown> | null)
          ?.extraClubSlots || 0
      )
    )
  );
  const maxAllowedClubs = BASE_MAX_CLUBS + extraClubSlots;
  const hasUnlimitedClubs = isAdmin || isPro;

  const categoryLabel = (cat: string) => {
    switch (cat) {
      case "fantasy":
        return t("clubV2CatFantasy", isTr ? "Fantastik" : "Fantasy");
      case "romance":
        return t("clubV2CatRomance", isTr ? "Romantik" : "Romance");
      case "scifi":
        return t("clubV2CatSciFi", isTr ? "Bilim Kurgu" : "Sci-Fi");
      case "mystery":
        return t("clubV2CatMystery", isTr ? "Gizem" : "Mystery");
      case "writers":
        return t("clubV2CatWriters", isTr ? "Yazarlar" : "Writers");
      case "general":
        return t("clubV2CatGeneral", isTr ? "Genel" : "General");
      default:
        return t("clubV2CatAll", isTr ? "Tümü" : "All");
    }
  };

  const loadClubs = async (forceRefresh = false) => {
    const uidKey = user?.uid ?? "__guest__";
    if (
      !forceRefresh &&
      cachedClubsPage &&
      cachedClubsPage.uid === uidKey &&
      Date.now() - cachedClubsPage.fetchedAt < CACHE_TTL_MS
    ) {
      setClubs(cachedClubsPage.items);
      setLastDoc(cachedClubsPage.lastDoc);
      setHasMore(cachedClubsPage.hasMore);
      setLoading(false);
      return;
    }

    setLoading(true);
    try {
      // Guest preview uses isPublic == true (no composite index needed, SEO-ready).
      // Signed-in users query ordered by createdAt desc.
      const baseQuery = user
        ? query(
            collection(db, "channels"),
            orderBy("createdAt", "desc"),
            limit(PAGE_SIZE)
          )
        : query(
            collection(db, "channels"),
            where("isPublic", "==", true),
            limit(PAGE_SIZE)
          );

      const snap = await getDocs(baseQuery);
      const parsed = snap.docs.map((d) =>
        parseChannelDoc(
          d.id,
          d.data() as Record<string, unknown>,
          t("kitapKulubu", "Book Club")
        )
      );
      const nextLast = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null;
      const nextHasMore = snap.docs.length >= PAGE_SIZE;

      cachedClubsPage = {
        uid: uidKey,
        items: parsed,
        lastDoc: nextLast,
        hasMore: nextHasMore,
        fetchedAt: Date.now(),
      };
      setClubs(parsed);
      setLastDoc(nextLast);
      setHasMore(nextHasMore);
    } catch {
      // keep existing state cleanly
    } finally {
      setLoading(false);
    }
  };

  const loadMoreClubs = async () => {
    if (loadingMore || !hasMore || !lastDoc) return;
    setLoadingMore(true);
    try {
      const nextQuery = user
        ? query(
            collection(db, "channels"),
            orderBy("createdAt", "desc"),
            startAfter(lastDoc),
            limit(PAGE_SIZE)
          )
        : query(
            collection(db, "channels"),
            where("isPublic", "==", true),
            startAfter(lastDoc),
            limit(PAGE_SIZE)
          );
      const snap = await getDocs(nextQuery);
      const nextItems = snap.docs.map((d) =>
        parseChannelDoc(
          d.id,
          d.data() as Record<string, unknown>,
          t("kitapKulubu", "Book Club")
        )
      );
      const nextLast = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : lastDoc;
      const nextHasMore = snap.docs.length >= PAGE_SIZE;

      setClubs((prev) => {
        const seen = new Set(prev.map((c) => c.id));
        const merged = [...prev, ...nextItems.filter((c) => !seen.has(c.id))];
        cachedClubsPage = {
          uid: user?.uid ?? "__guest__",
          items: merged,
          lastDoc: nextLast,
          hasMore: nextHasMore,
          fetchedAt: Date.now(),
        };
        return merged;
      });
      setLastDoc(nextLast);
      setHasMore(nextHasMore);
    } finally {
      setLoadingMore(false);
    }
  };

  // Load discovery clubs (works for BOTH guests and signed-in users!)
  useEffect(() => {
    void loadClubs();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [user?.uid]);

  // Load signed-in user's joined clubs, owned count, and 13-17 minor status
  useEffect(() => {
    if (!user) {
      setMyClubIds(new Set());
      setOwnedCount(0);
      setIsMinorAccount(false);
      return;
    }
    let active = true;
    Promise.all([
      getDocs(query(collection(db, "users", user.uid, "myChannels"), limit(50))).catch(
        () => null
      ),
      getDocs(
        query(collection(db, "channels"), where("ownerId", "==", user.uid), limit(10))
      ).catch(() => null),
      getDoc(doc(db, "users", user.uid, "private", "account")).catch(() => null),
    ]).then(([mySnap, ownedSnap, privSnap]) => {
      if (!active) return;
      if (mySnap) {
        setMyClubIds(new Set(mySnap.docs.map((d) => d.id)));
      }
      if (ownedSnap) {
        setOwnedCount(ownedSnap.docs.length);
      }
      const privData = (privSnap?.data() || null) as Record<string, unknown> | null;
      const uData = (profile || null) as Record<string, unknown> | null;
      setIsMinorAccount(isMinorFromDocs(uData, privData));
    });
    return () => {
      active = false;
    };
  }, [user, profile]);

  // BILLING-SAFE: Lazy-load stories ONLY when the Create Club modal opens
  useEffect(() => {
    if (!createOpen || stories.length > 0) return;
    getDocs(
      query(
        collection(db, "stories"),
        where("isPublished", "==", true),
        orderBy("stats.views", "desc"),
        limit(20)
      )
    )
      .then((snap) =>
        setStories(
          snap.docs.map((d) => ({
            id: d.id,
            title: String(d.data().title || ""),
            coverUrl: sanitizeCoverUrl(d.data().coverUrl || d.data().img),
          }))
        )
      )
      .catch(() => {});
  }, [createOpen, stories.length]);

  const checkVipAccess = (club: ClubChannel): boolean => {
    if (!club.isVip) return true;
    if (!user) return false;
    if (club.ownerId === user.uid || isAdmin || isPro) return true;
    if (myActiveSubscriberIds.has(club.ownerId)) return true;
    if (club.minCoinCost > 0) {
      const totalCoins =
        Number(profile?.codexCoins || 0) + Number(profile?.bonusCoins || 0);
      if (totalCoins >= club.minCoinCost) return true;
    }
    return false;
  };

  const toggleJoin = async (club: ClubChannel) => {
    setNotice(null);
    if (!user) {
      router.push(`/login?next=${encodeURIComponent("/clubs")}`);
      return;
    }
    if (club.ownerId === user.uid || togglingIds.has(club.id)) return;

    const alreadyJoined = myClubIds.has(club.id);

    if (!alreadyJoined && club.isMature && isMinorAccount) {
      setNotice(
        isTr
          ? "13–17 yaş koruması nedeniyle +18 kitap kulüplerine katılamazsınız."
          : "Child safety protection (13–17) prevents joining +18 mature clubs."
      );
      return;
    }

    if (!alreadyJoined && !checkVipAccess(club)) {
      setNotice(
        club.minCoinCost > 0
          ? isTr
            ? `Bu VIP kulüp için Codex Pro, kurucu aboneliği veya en az ${club.minCoinCost} Coin gerekir.`
            : `This VIP club requires Codex Pro, a host subscription, or at least ${club.minCoinCost} Coins.`
          : isTr
            ? "Bu VIP kulüp yalnızca Codex Pro üyelerine ve kulüp kurucusunun abonelerine açıktır."
            : "This VIP club is exclusive to Codex Pro members and host subscribers."
      );
      return;
    }

    setTogglingIds((prev) => new Set(prev).add(club.id));
    try {
      const channelRef = doc(db, "channels", club.id);
      const memberRef = doc(db, "channels", club.id, "members", user.uid);
      const myRef = doc(db, "users", user.uid, "myChannels", club.id);

      await runTransaction(db, async (tx) => {
        const [mSnap, cSnap] = await Promise.all([
          tx.get(memberRef),
          tx.get(channelRef),
        ]);
        const curCount = Math.max(0, Number(cSnap.data()?.membersCount || 0));
        if (alreadyJoined) {
          if (!mSnap.exists()) return;
          tx.delete(memberRef);
          tx.update(channelRef, { membersCount: Math.max(0, curCount - 1) });
          tx.delete(myRef);
        } else {
          if (mSnap.exists()) return;
          tx.set(memberRef, {
            userId: user.uid,
            role: "member",
            joinedAt: serverTimestamp(),
          });
          tx.update(channelRef, { membersCount: curCount + 1 });
          tx.set(myRef, { joinedAt: serverTimestamp() });
        }
      });

      setMyClubIds((prev) => {
        const next = new Set(prev);
        if (alreadyJoined) next.delete(club.id);
        else next.add(club.id);
        return next;
      });
      setClubs((prev) =>
        prev.map((c) =>
          c.id === club.id
            ? {
                ...c,
                membersCount: Math.max(
                  0,
                  c.membersCount + (alreadyJoined ? -1 : 1)
                ),
              }
            : c
        )
      );
      cachedClubsPage = null;
    } catch {
      setNotice(
        isTr
          ? "Üyelik güncellenirken bir hata oluştu."
          : "Could not update club membership."
      );
    } finally {
      setTogglingIds((prev) => {
        const next = new Set(prev);
        next.delete(club.id);
        return next;
      });
    }
  };

  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !name.trim() || creating) return;
    setCreateError(null);
    setCreating(true);
    try {
      // Anti-spam club creation quota: max 3 clubs (+ extraClubSlots) unless Premium/Admin
      if (!hasUnlimitedClubs) {
        const existingSnap = await getDocs(
          query(
            collection(db, "channels"),
            where("ownerId", "==", user.uid),
            limit(maxAllowedClubs + 1)
          )
        );
        if (existingSnap.docs.length >= maxAllowedClubs) {
          setCreateError(
            isTr
              ? `En fazla ${maxAllowedClubs} kitap kulübü oluşturabilirsiniz. Sınırsız kulüp için Codex Pro'ya geçin.`
              : `You can create up to ${maxAllowedClubs} book clubs. Upgrade to Codex Pro for unlimited clubs.`
          );
          setCreating(false);
          return;
        }
      }

      const chosen = stories.find((s) => s.id === selectedStoryId);
      const newRef = doc(collection(db, "channels"));
      const randomCover =
        RANDOM_COVERS[Math.floor(Math.random() * RANDOM_COVERS.length)];

      const batch = writeBatch(db);
      batch.set(newRef, {
        id: newRef.id,
        name: name.trim().slice(0, 80),
        description: description.trim().slice(0, 500),
        imageUrl: chosen?.coverUrl || randomCover,
        ownerId: user.uid,
        category: createCategory,
        type: "general",
        isPublic: true,
        ...(createIsVip ? { isVip: true } : {}),
        ...(createIsMature ? { isMature: true } : {}),
        ...(chosen
          ? {
              featuredStoryId: chosen.id,
              featuredStoryTitle: chosen.title,
              featuredStoryCover: chosen.coverUrl,
            }
          : {}),
        membersCount: 1,
        lastMessage: null,
        createdAt: serverTimestamp(),
      });
      batch.set(doc(db, "channels", newRef.id, "members", user.uid), {
        userId: user.uid,
        role: "admin",
        joinedAt: serverTimestamp(),
      });
      batch.set(doc(db, "users", user.uid, "myChannels", newRef.id), {
        joinedAt: serverTimestamp(),
      });

      await batch.commit();

      setMyClubIds((prev) => new Set(prev).add(newRef.id));
      setOwnedCount((prev) => prev + 1);
      setName("");
      setDescription("");
      setSelectedStoryId("");
      setCreateIsVip(false);
      setCreateIsMature(false);
      setCreateOpen(false);
      cachedClubsPage = null;
      await loadClubs(true);
    } catch {
      setCreateError(
        isTr ? "Kulüp oluşturulamadı. Lütfen tekrar deneyin." : "Could not create book club."
      );
    } finally {
      setCreating(false);
    }
  };

  const q = searchQuery.trim().toLowerCase();
  const visible = clubs.filter((club) => {
    if (
      tab === "mine" &&
      user &&
      !myClubIds.has(club.id) &&
      club.ownerId !== user.uid
    ) {
      return false;
    }
    if (selectedCategory !== "all" && club.category !== selectedCategory) {
      return false;
    }
    if (!q) return true;
    return (
      club.name.toLowerCase().includes(q) ||
      club.description.toLowerCase().includes(q) ||
      club.featuredStoryTitle.toLowerCase().includes(q) ||
      club.lastMessageText.toLowerCase().includes(q) ||
      club.category.toLowerCase().includes(q)
    );
  });

  return (
    <div className="mx-auto max-w-[1280px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Literary Hero Banner */}
      <div className="rounded-[22px] border border-border-subtle bg-[#0E1017] text-[#FAF7F2] p-6 sm:p-8 relative overflow-hidden">
        <div
          className="pointer-events-none absolute -right-12 -top-12 h-56 w-56 rounded-full opacity-20 blur-3xl"
          style={{ background: "#F97316" }}
        />
        <div className="relative flex flex-wrap items-center justify-between gap-4">
          <div className="space-y-1.5 max-w-2xl">
            <div className="flex flex-wrap items-center gap-2">
              <span className="inline-flex items-center gap-1 rounded-[6px] border border-[#F97316]/40 bg-[#F97316]/15 px-2.5 py-0.5 folio-mono text-[10.5px] font-bold uppercase text-[#F97316]">
                <Sparkles className="h-3 w-3" />
                {t("webCommunityUpper", "COMMUNITY")}
              </span>
              {!user && (
                <span className="inline-flex items-center rounded-[6px] border border-white/15 bg-white/5 px-2.5 py-0.5 folio-mono text-[10px] uppercase text-white/75">
                  {isTr ? "Herkese Açık Önizleme" : "Public Preview"}
                </span>
              )}
            </div>
            <h1 className="folio-display text-3xl sm:text-4xl font-bold tracking-tight text-[#FAF7F2]">
              {t("webBookClubs", "Book Clubs")}
            </h1>
            <p className="text-sm text-[#B2B7C4]">
              {t(
                "webClubsSubtitle",
                "Pick the book of the week, join clubs, vote in polls, and read together in live sprints."
              )}
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => setTab("all")}
              className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
                tab === "all"
                  ? "folio-btn-coral"
                  : "!bg-white/10 !text-white !border-white/15 hover:!bg-white/15"
              }`}
            >
              {t("webDiscoverClubs", "Discover Clubs")}
            </button>
            {user && (
              <button
                type="button"
                onClick={() => setTab("mine")}
                className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
                  tab === "mine"
                    ? "folio-btn-coral"
                    : "!bg-white/10 !text-white !border-white/15 hover:!bg-white/15"
                }`}
              >
                {t("webJoinedClubs", "Joined Clubs")} ({myClubIds.size})
              </button>
            )}
            <button
              type="button"
              onClick={() => void loadClubs(true)}
              aria-label="Refresh clubs"
              className="folio-btn !py-2 !px-2.5 !text-xs !bg-white/10 !text-white !border-white/15 hover:!bg-white/15 cursor-pointer"
            >
              <RefreshCw className="h-3.5 w-3.5" />
            </button>
            <button
              type="button"
              onClick={() => {
                if (!user) {
                  router.push("/login?next=%2Fclubs");
                  return;
                }
                setCreateError(null);
                setCreateOpen(true);
              }}
              className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
            >
              <Plus className="h-3.5 w-3.5" />
              <span>{t("webCreateClub", "Create Club")}</span>
            </button>
          </div>
        </div>
      </div>

      {/* Search Bar & Category Chips */}
      <div className="folio-bento p-4 space-y-3">
        <div className="flex flex-col sm:flex-row gap-3 items-stretch sm:items-center">
          <div className="relative flex-1">
            <Search className="h-4 w-4 text-coral absolute left-3.5 top-1/2 -translate-y-1/2 pointer-events-none" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={
                isTr
                  ? "Kulüp adı, kitap veya açıklama ara..."
                  : "Search book clubs, featured books, or descriptions..."
              }
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-9 text-sm focus:border-coral focus:outline-none"
            />
            {searchQuery && (
              <button
                type="button"
                onClick={() => setSearchQuery("")}
                className="absolute right-2.5 top-1/2 -translate-y-1/2 text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>
          {!user && (
            <Link
              prefetch={false}
              href="/login?next=%2Fclubs"
              className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs whitespace-nowrap text-center"
            >
              {isTr ? "Katılmak için Giriş Yap" : "Sign in to Join Clubs"}
            </Link>
          )}
        </div>

        <div className="flex flex-wrap gap-1.5">
          {CATEGORY_IDS.map((cat) => {
            const active = selectedCategory === cat;
            return (
              <button
                key={cat}
                type="button"
                onClick={() => setSelectedCategory(cat)}
                className={`rounded-full border px-3 py-1 folio-mono text-[11px] font-bold transition-colors cursor-pointer ${
                  active
                    ? "border-coral bg-coral/15 text-coral"
                    : "border-border-subtle bg-elevated text-ink-secondary hover:border-coral/40"
                }`}
              >
                {categoryLabel(cat)}
              </button>
            );
          })}
        </div>
      </div>

      {notice && (
        <div className="rounded-[14px] border border-amber-500/40 bg-amber-500/10 px-4 py-3 text-xs text-ink-primary flex items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <ShieldAlert className="h-4 w-4 text-amber-500 shrink-0" />
            <span>{notice}</span>
          </div>
          <button
            type="button"
            onClick={() => setNotice(null)}
            className="text-ink-muted hover:text-ink-primary cursor-pointer"
          >
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      {/* Clubs Grid */}
      {loading ? (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {[1, 2, 3, 4, 5, 6].map((n) => (
            <div key={n} className="folio-bento h-56 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : visible.length === 0 ? (
        <div className="folio-bento p-12 text-center space-y-2">
          <BookOpen className="h-8 w-8 text-coral mx-auto opacity-80" />
          <p className="text-sm text-ink-muted">
            {searchQuery
              ? isTr
                ? `"${searchQuery}" için eşleşen kulüp bulunamadı.`
                : `No book clubs matched "${searchQuery}".`
              : t(
                  "webNoClubsYet",
                  "No clubs found yet. Be the first to create a book club!"
                )}
          </p>
        </div>
      ) : (
        <>
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
            {visible.map((club) => {
              const isOwner = Boolean(user && club.ownerId === user.uid);
              const joined = Boolean(
                user && (isOwner || myClubIds.has(club.id))
              );
              const busy = togglingIds.has(club.id);

              return (
                <div
                  key={club.id}
                  className="folio-bento p-5 flex flex-col justify-between gap-4 hover:border-coral/50 transition-colors"
                >
                  <div className="space-y-3">
                    <div className="flex items-start gap-3">
                      <Link
                        prefetch={false}
                        href={`/clubs/${encodeURIComponent(club.id)}`}
                        className="h-14 w-14 rounded-[14px] overflow-hidden border border-border-subtle bg-elevated shrink-0 flex items-center justify-center"
                      >
                        <SafeImg
                          src={club.imageUrl}
                          alt={club.name}
                          className="h-full w-full object-cover"
                          fallback={<BookOpen className="h-6 w-6 text-coral" />}
                        />
                      </Link>
                      <div className="min-w-0 flex-1 space-y-1">
                        <div className="flex flex-wrap items-center gap-1.5">
                          <span className="folio-badge folio-badge-petrol uppercase !text-[9.5px]">
                            {categoryLabel(club.category)}
                          </span>
                          {club.isVip && (
                            <span className="inline-flex items-center gap-0.5 rounded-[6px] border border-amber-500/40 bg-amber-500/15 px-1.5 py-0.5 folio-mono text-[9.5px] font-bold text-amber-500">
                              <Crown className="h-2.5 w-2.5" />
                              VIP
                            </span>
                          )}
                          {club.isMature && (
                            <span className="rounded-[6px] bg-red-500/15 px-1.5 py-0.5 folio-mono text-[9.5px] font-bold text-red-500">
                              +18
                            </span>
                          )}
                          <span className="ml-auto folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1">
                            <Users className="h-3 w-3" />
                            {club.membersCount}
                          </span>
                        </div>
                        <Link
                          prefetch={false}
                          href={`/clubs/${encodeURIComponent(club.id)}`}
                          className="folio-display text-lg font-bold hover:text-coral transition-colors block truncate"
                        >
                          {club.name}
                        </Link>
                      </div>
                    </div>

                    {club.description && (
                      <p className="text-xs text-ink-secondary line-clamp-2 leading-relaxed">
                        {club.description}
                      </p>
                    )}

                    {club.lastMessageText && (
                      <div className="rounded-[10px] border border-border-subtle bg-elevated/60 px-3 py-2 text-xs text-ink-secondary flex items-center gap-2">
                        <MessageSquare className="h-3.5 w-3.5 text-coral shrink-0" />
                        <span className="truncate">
                          {club.lastMessageSender ? (
                            <strong className="text-ink-primary mr-1">
                              {club.lastMessageSender}:
                            </strong>
                          ) : null}
                          {club.lastMessageText}
                        </span>
                      </div>
                    )}

                    {club.featuredStoryId && club.featuredStoryTitle && (
                      <Link
                        prefetch={false}
                        href={`/story/${encodeURIComponent(club.featuredStoryId)}`}
                        className="flex items-center gap-2.5 rounded-[10px] border border-coral/25 bg-coral/5 p-2 text-xs font-bold hover:border-coral transition-colors"
                      >
                        <BookOpen className="h-3.5 w-3.5 text-coral shrink-0" />
                        <span className="truncate text-ink-primary">
                          {club.featuredStoryTitle}
                        </span>
                      </Link>
                    )}
                  </div>

                  <div className="grid grid-cols-2 gap-2 pt-1">
                    <Link
                      prefetch={false}
                      href={`/clubs/${encodeURIComponent(club.id)}`}
                      className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs text-center"
                    >
                      {t("webOpenClubRoom", "Club Room")}
                    </Link>
                    {!user ? (
                      <Link
                        prefetch={false}
                        href={`/login?next=${encodeURIComponent(`/clubs/${club.id}`)}`}
                        className="folio-btn folio-btn-coral !py-2 !px-3 !text-xs text-center"
                      >
                        {isTr ? "Giriş & Katıl" : "Login to Join"}
                      </Link>
                    ) : isOwner ? (
                      <Link
                        prefetch={false}
                        href={`/clubs/${encodeURIComponent(club.id)}`}
                        className="folio-btn folio-btn-contrast !py-2 !px-3 !text-xs text-center"
                      >
                        {isTr ? "Yönet" : "Manage"}
                      </Link>
                    ) : (
                      <button
                        type="button"
                        disabled={busy}
                        onClick={() => void toggleJoin(club)}
                        className={`folio-btn !py-2 !px-3 !text-xs cursor-pointer disabled:opacity-50 ${
                          joined ? "folio-btn-outline" : "folio-btn-coral"
                        }`}
                      >
                        {busy ? (
                          <Loader2 className="h-3.5 w-3.5 animate-spin" />
                        ) : joined ? (
                          t("webLeaveClub", "Leave")
                        ) : (
                          t("webJoinClub", "Join")
                        )}
                      </button>
                    )}
                  </div>
                </div>
              );
            })}
          </div>

          {hasMore && (
            <div className="flex justify-center pt-2">
              <button
                type="button"
                disabled={loadingMore}
                onClick={() => void loadMoreClubs()}
                className="folio-btn folio-btn-outline !py-2.5 !px-6 !text-xs cursor-pointer disabled:opacity-50"
              >
                {loadingMore ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("clubV2LoadMore", isTr ? "Daha Fazla Yükle" : "Load More")
                )}
              </button>
            </div>
          )}
        </>
      )}

      {/* Create Club Modal */}
      {createOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleCreate}
            className="folio-bento w-full max-w-md p-6 space-y-4 max-h-[90vh] overflow-y-auto"
          >
            <div className="flex items-center justify-between">
              <div>
                <h3 className="folio-display text-lg font-bold">
                  {t("webCreateNewClubTitle", "Create New Book Club")}
                </h3>
                <p className="folio-mono text-[10.5px] text-ink-muted">
                  {hasUnlimitedClubs
                    ? isTr
                      ? `Kulüp Hakkı: ${ownedCount} / Sınırsız (Pro)`
                      : `Club Slots: ${ownedCount} / Unlimited (Pro)`
                    : isTr
                      ? `Kulüp Hakkı: ${ownedCount} / ${maxAllowedClubs}`
                      : `Club Slots: ${ownedCount} / ${maxAllowedClubs}`}
                </p>
              </div>
              <button
                type="button"
                onClick={() => setCreateOpen(false)}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            {createError && (
              <div className="rounded-[10px] border border-red-500/40 bg-red-500/10 p-3 text-xs text-red-500">
                {createError}
              </div>
            )}

            <input
              type="text"
              required
              maxLength={80}
              value={name}
              onChange={(e) => setName(e.target.value)}
              placeholder={t("webClubNameHint", "Club name")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              maxLength={500}
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder={t("webClubGoalHint", "Club purpose & reading plan...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />

            <div className="space-y-1.5">
              <label className="folio-mono text-[10.5px] uppercase text-ink-muted font-bold">
                {isTr ? "Kategori" : "Category"}
              </label>
              <div className="flex flex-wrap gap-1.5">
                {CATEGORY_IDS.filter((c) => c !== "all").map((cat) => {
                  const active = createCategory === cat;
                  return (
                    <button
                      key={cat}
                      type="button"
                      onClick={() => setCreateCategory(cat)}
                      className={`rounded-full border px-2.5 py-1 text-xs font-semibold cursor-pointer ${
                        active
                          ? "border-coral bg-coral text-white"
                          : "border-border-subtle bg-elevated text-ink-secondary"
                      }`}
                    >
                      {categoryLabel(cat)}
                    </button>
                  );
                })}
              </div>
            </div>

            <select
              value={selectedStoryId}
              onChange={(e) => setSelectedStoryId(e.target.value)}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              <option value="">
                {t(
                  "webSelectBookOfWeekOptional",
                  "Select Book of the Week (Optional)"
                )}
              </option>
              {stories.map((s) => (
                <option key={s.id} value={s.id}>
                  {s.title}
                </option>
              ))}
            </select>

            <div className="space-y-2 pt-1">
              <label className="flex items-center justify-between text-xs cursor-pointer">
                <span className="font-semibold text-ink-primary">
                  {isTr
                    ? "VIP Kulüp (Codex Pro / Aboneler)"
                    : "VIP Club (Codex Pro / Subscribers)"}
                </span>
                <input
                  type="checkbox"
                  checked={createIsVip}
                  onChange={(e) => setCreateIsVip(e.target.checked)}
                  className="h-4 w-4 accent-[var(--signal-coral)]"
                />
              </label>
              <label className="flex items-center justify-between text-xs cursor-pointer">
                <span className="font-semibold text-ink-primary">
                  {isTr ? "+18 Yetişkin Kulübü" : "+18 Mature Club"}
                </span>
                <input
                  type="checkbox"
                  checked={createIsMature}
                  onChange={(e) => setCreateIsMature(e.target.checked)}
                  className="h-4 w-4 accent-red-500"
                />
              </label>
            </div>

            <div className="flex justify-end gap-2 pt-2">
              <button
                type="button"
                disabled={creating}
                onClick={() => setCreateOpen(false)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={creating}
                className="folio-btn folio-btn-coral cursor-pointer disabled:opacity-50"
              >
                {creating ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  t("create", "Create")
                )}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
