"use client";

import React, { useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  increment,
  limit,
  orderBy,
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
  BarChart3,
  BellRing,
  BookOpen,
  Check,
  Coins,
  Crown,
  DollarSign,
  Hash,
  LayoutDashboard,
  Megaphone,
  MessageSquareWarning,
  Pin,
  Plus,
  Quote,
  RefreshCw,
  Search,
  Send,
  Settings2,
  ShieldAlert,
  Sparkles,
  Star,
  Trash2,
  Users,
  Wrench,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { db, functions } from "@/lib/firebase-client";

type AdminTab =
  | "dashboard"
  | "stats"
  | "users"
  | "sales"
  | "withdrawals"
  | "verifications"
  | "subscriptions"
  | "featured"
  | "playlists"
  | "quotes"
  | "popups"
  | "feedback"
  | "config";

type UserFilterMode = "all" | "pioneers" | "pinned" | "verified" | "admins";

const FEATURED_LANGUAGES = [
  { code: "tr", label: "Türkçe" },
  { code: "en", label: "English" },
  { code: "de", label: "Deutsch" },
  { code: "fr", label: "Français" },
  { code: "es", label: "Español" },
  { code: "ar", label: "العربية" },
  { code: "ru", label: "Русский" },
  { code: "ja", label: "日本語" },
  { code: "ko", label: "한국어" },
  { code: "pt", label: "Português" },
  { code: "it", label: "Italiano" },
];

const HOME_SECTION_KEYS = [
  "hero_slider",
  "community_ticker",
  "genre_chips",
  "reading_streak",
  "writers_of_the_day",
  "continue_reading",
  "spotlight_story",
  "interactive_duet",
  "daily_quote",
  "featured_playlists",
  "numbered_ranking",
  "staggered_duo",
  "banner_ad_1",
  "stories_of_the_day",
  "category_browser",
  "completed_stories",
  "codex_picks",
  "narrated_stories",
  "fresh_authors",
  "random_stories",
  "codex_originals",
  "banner_ad_2",
  "young_adult",
  "new_adult",
  "adult_stories",
];

type DocRow = Record<string, unknown> & { id: string };

export default function AdminConsolePage() {
  const { user, isAdmin, loading } = useAuth();
  const [tab, setTab] = useState<AdminTab>("dashboard");
  const [statusMsg, setStatusMsg] = useState("");
  const [busy, setBusy] = useState(false);

  // Data Collections
  const [usersList, setUsersList] = useState<DocRow[]>([]);
  const [storiesList, setStoriesList] = useState<DocRow[]>([]);
  const [salesList, setSalesList] = useState<DocRow[]>([]);
  const [withdrawals, setWithdrawals] = useState<DocRow[]>([]);
  const [verifUsers, setVerifUsers] = useState<DocRow[]>([]);
  const [subUsers, setSubUsers] = useState<DocRow[]>([]);
  const [featuredDoc, setFeaturedDoc] = useState<Record<string, string[]>>({});
  const [playlists, setPlaylists] = useState<DocRow[]>([]);
  const [quotes, setQuotes] = useState<DocRow[]>([]);
  const [popups, setPopups] = useState<DocRow[]>([]);
  const [feedbacks, setFeedbacks] = useState<DocRow[]>([]);
  const [generalCfg, setGeneralCfg] = useState<Record<string, unknown>>({});
  const [homeSections, setHomeSections] = useState<Record<string, boolean>>({});

  // Users Controls
  const [userFilter, setUserFilter] = useState("");
  const [userFilterMode, setUserFilterMode] = useState<UserFilterMode>("all");
  const [rankModalUser, setRankModalUser] = useState<DocRow | null>(null);
  const [rankInput, setRankInput] = useState("");
  const [rankPinned, setRankPinned] = useState(false);
  const [coinModalUser, setCoinModalUser] = useState<DocRow | null>(null);
  const [coinGiftAmount, setCoinGiftAmount] = useState(50);
  const [directNotifUser, setDirectNotifUser] = useState<{ uid: string; name: string } | null>(null);
  const [directNotifTitle, setDirectNotifTitle] = useState("Codex Yönetici Mesajı");
  const [directNotifBody, setDirectNotifBody] = useState("");

  // Stats sub-view
  const [statsView, setStatsView] = useState<"overview" | "stories" | "users" | "demographics">("overview");

  // Sales search
  const [salesFilter, setSalesFilter] = useState("");

  // Withdrawals filter
  const [wdFilter, setWdFilter] = useState<"all" | "pending" | "paid" | "rejected">("all");

  // Featured controls
  const [featuredLang, setFeaturedLang] = useState("tr");
  const [featuredSearch, setFeaturedSearch] = useState("");

  // Playlists controls
  const [plTitle, setPlTitle] = useState("");
  const [plDesc, setPlDesc] = useState("");
  const [editingPlaylistId, setEditingPlaylistId] = useState<string | null>(null);
  const [plStorySearch, setPlStorySearch] = useState("");

  // Daily Quotes controls
  const [quoteText, setQuoteText] = useState("");
  const [quoteAuthor, setQuoteAuthor] = useState("");
  const [quoteLang, setQuoteLang] = useState("tr");

  // Popups controls
  const [popupTitle, setPopupTitle] = useState("");
  const [popupMsg, setPopupMsg] = useState("");
  const [popupType, setPopupType] = useState<"info" | "warning" | "promo">("info");
  const [popupLang, setPopupLang] = useState("all");

  // Bulk Notification & Feedback
  const [notifTitle, setNotifTitle] = useState("Codex Duyuru");
  const [notifMsg, setNotifMsg] = useState("");
  const [notifLang, setNotifLang] = useState("tr");
  const [replyDrafts, setReplyDrafts] = useState<Record<string, string>>({});

  // Config
  const [maintenanceMsgDraft, setMaintenanceMsgDraft] = useState("");

  const loadAll = useCallback(async () => {
    try {
      const [
        uSnap,
        sSnap,
        salesSnap,
        wdSnap,
        verSnap,
        subSnap,
        featSnap,
        plSnap,
        qSnap,
        popSnap,
        fbSnap,
        genSnap,
        secSnap,
      ] = await Promise.all([
        getDocs(query(collection(db, "users"), limit(300))),
        getDocs(query(collection(db, "stories"), orderBy("stats.views", "desc"), limit(100))),
        getDocs(query(collection(db, "store_sales"), orderBy("timestamp", "desc"), limit(80))),
        getDocs(query(collection(db, "withdrawal_requests"), orderBy("requestedAt", "desc"), limit(80))),
        getDocs(query(collection(db, "users"), where("verificationRequested", "==", true))),
        getDocs(query(collection(db, "users"), where("subscriptionRequested", "==", true))),
        getDoc(doc(db, "app_config", "featured")),
        getDocs(query(collection(db, "featured_playlists"), orderBy("priority", "desc"), limit(40))),
        getDocs(query(collection(db, "daily_quotes"), limit(40))),
        getDocs(query(collection(db, "app_popups"), orderBy("createdAt", "desc"), limit(30))),
        getDocs(query(collection(db, "user_feedback"), orderBy("createdAt", "desc"), limit(60))),
        getDoc(doc(db, "app_config", "general")),
        getDoc(doc(db, "app_config", "home_sections")),
      ]);

      setUsersList(uSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setStoriesList(sSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setSalesList(salesSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setWithdrawals(wdSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setVerifUsers(verSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setSubUsers(subSnap.docs.map((d) => ({ id: d.id, ...d.data() })));

      const featRaw = (featSnap.data() || {}) as Record<string, unknown>;
      const mappedFeat: Record<string, string[]> = {};
      for (const [k, v] of Object.entries(featRaw)) {
        if (Array.isArray(v)) mappedFeat[k] = v.map(String);
      }
      setFeaturedDoc(mappedFeat);

      setPlaylists(plSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setQuotes(qSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setPopups(popSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setFeedbacks(fbSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      const genData = genSnap.data() || {};
      setGeneralCfg(genData);
      setMaintenanceMsgDraft(String(genData.maintenanceMessage || ""));
      setHomeSections((secSnap.data() as Record<string, boolean>) || {});
    } catch {
      setStatusMsg("Bazı yönetici koleksiyonları okunurken hata oluştu.");
    }
  }, []);

  useEffect(() => {
    if (!isAdmin) return;
    const id = setTimeout(() => {
      void loadAll();
    }, 0);
    return () => clearTimeout(id);
  }, [isAdmin, loadAll]);

  const statsAnalytics = useMemo(() => {
    let totalViews = 0;
    let totalLikes = 0;
    let totalComments = 0;
    const catMap: Record<string, number> = {};
    const langMap: Record<string, number> = {};
    for (const s of storiesList) {
      const st = (s.stats || {}) as Record<string, unknown>;
      totalViews += Number(st.views || 0);
      totalLikes += Number(st.likes || 0);
      totalComments += Number(st.comments || 0);
      const lang = String(s.language || "tr").toLowerCase();
      langMap[lang] = (langMap[lang] || 0) + 1;
      const cats = Array.isArray(s.categories) ? s.categories : [];
      for (const c of cats) {
        if (typeof c === "string" && c.trim()) {
          catMap[c] = (catMap[c] || 0) + 1;
        }
      }
    }
    const topCategories = Object.entries(catMap).sort((a, b) => b[1] - a[1]).slice(0, 10);
    const topLanguages = Object.entries(langMap).sort((a, b) => b[1] - a[1]).slice(0, 10);
    const topFollowedUsers = [...usersList]
      .sort((a, b) => Number(b.followerCount || 0) - Number(a.followerCount || 0))
      .slice(0, 15);
    const topLikedStories = [...storiesList]
      .sort(
        (a, b) =>
          Number((b.stats as Record<string, unknown>)?.likes || 0) -
          Number((a.stats as Record<string, unknown>)?.likes || 0)
      )
      .slice(0, 15);
    return {
      totalViews,
      totalLikes,
      totalComments,
      topCategories,
      topLanguages,
      topFollowedUsers,
      topLikedStories,
    };
  }, [storiesList, usersList]);

  if (!loading && (!user || !isAdmin)) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <ShieldAlert className="h-10 w-10 text-[var(--status-danger)] mx-auto" />
          <h1 className="folio-display text-2xl font-bold">Yönetici Erişimi Gerekli</h1>
          <p className="text-sm text-ink-secondary">
            Bu sayfaya yalnızca <code>admin</code> yetkisine sahip hesaplar erişebilir.
          </p>
          <Link href="/" className="folio-btn folio-btn-coral">
            Ana Sayfaya Dön
          </Link>
        </div>
      </div>
    );
  }

  const triggerRebuildFeeds = async () => {
    setBusy(true);
    setStatusMsg("");
    try {
      const fn = httpsCallable<Record<string, never>, { totalPublished?: number }>(
        functions,
        "rebuildDiscoveryFeedsNow"
      );
      const res = await fn({});
      setStatusMsg(
        `Keşfet akışı ve yazar kullanıcı adı indeksleri yenilendi (${res.data?.totalPublished || 0} hikaye).`
      );
    } catch {
      setStatusMsg("rebuildDiscoveryFeedsNow çalıştırılamadı.");
    } finally {
      setBusy(false);
    }
  };

  const triggerMigratePaidChapters = async () => {
    setBusy(true);
    setStatusMsg("Ücretli bölümler özel kasaya taşınıyor...");
    try {
      type MigrateResult = {
        processedStories?: number;
        movedChapters?: number;
        nextStartAfterId?: string | null;
      };
      const fn = httpsCallable<
        { limit?: number; startAfterId?: string | null },
        MigrateResult
      >(functions, "migratePaidChapterContent");

      let startAfterId: string | null = null;
      let totalMoved = 0;
      let totalStories = 0;

      for (let page = 0; page < 20; page++) {
        const res: { data: MigrateResult } = await fn({ limit: 50, startAfterId });
        totalMoved += Number(res.data?.movedChapters || 0);
        totalStories += Number(res.data?.processedStories || 0);
        startAfterId = res.data?.nextStartAfterId || null;
        if (!startAfterId) break;
      }

      setStatusMsg(
        `Tamamlandı: ${totalStories} Original hikaye tarandı, ${totalMoved} ücretli bölüm özel kasaya taşındı.`
      );
    } catch {
      setStatusMsg("migratePaidChapterContent çalıştırılamadı.");
    } finally {
      setBusy(false);
    }
  };

  const repairMissingAuthorUsernames = async () => {
    setBusy(true);
    setStatusMsg("Kullanıcı adları ve hikaye URL linkleri onarılıyor...");
    try {
      const userSlugByUid = new Map<string, string>();
      for (const u of usersList) {
        const clean = String(u.username || "")
          .trim()
          .replace(/^@+/, "")
          .replace(/[^a-zA-Z0-9._-]/g, "");
        if (clean) userSlugByUid.set(u.id, clean);
      }

      let fixedCount = 0;
      for (const st of storiesList) {
        const existing = String(st.authorUsername || "").trim();
        const aid = String(st.authorId || "").trim();
        const slug = userSlugByUid.get(aid);
        if (!existing && slug) {
          await updateDoc(doc(db, "stories", st.id), { authorUsername: slug }).catch(() => {});
          fixedCount++;
        }
      }
      await loadAll();
      setStatusMsg(`${fixedCount} hikayenin URL kullanıcı adı alanı onarıldı.`);
    } catch {
      setStatusMsg("Onarım tamamlanamadı.");
    } finally {
      setBusy(false);
    }
  };

  const sendDirectNotification = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!directNotifUser || !directNotifBody.trim() || !user) return;
    setBusy(true);
    try {
      await addDoc(collection(db, "users", directNotifUser.uid, "notifications"), {
        senderId: user.uid,
        senderName: "Codex Yönetim",
        title: directNotifTitle.trim() || "Codex Bilgilendirme",
        body: directNotifBody.trim(),
        type: "system",
        timestamp: serverTimestamp(),
        isRead: false,
        needsUnreadIncrement: true,
      });
      setStatusMsg(`${directNotifUser.name} kullanıcısına bildirim gönderildi.`);
      setDirectNotifUser(null);
      setDirectNotifBody("");
    } catch {
      setStatusMsg("Bildirim gönderilemedi.");
    } finally {
      setBusy(false);
    }
  };

  const saveUserRank = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!rankModalUser) return;
    const parsedRank = Number.parseInt(rankInput, 10);
    if (!Number.isFinite(parsedRank) || parsedRank < 1) return;
    setBusy(true);
    try {
      await updateDoc(doc(db, "users", rankModalUser.id), {
        joinIndex: parsedRank,
        joinIndexPinned: rankPinned,
        isFounder: parsedRank <= 1000,
      });
      await setDoc(
        doc(db, "user_stats", rankModalUser.id),
        { joinIndex: parsedRank, isFounder: parsedRank <= 1000 },
        { merge: true }
      ).catch(() => {});
      setRankModalUser(null);
      await loadAll();
      setStatusMsg("Öncü sırası güncellendi.");
    } finally {
      setBusy(false);
    }
  };

  const giftCoinsToUser = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!coinModalUser || !Number.isFinite(coinGiftAmount) || coinGiftAmount === 0) return;
    setBusy(true);
    try {
      await updateDoc(doc(db, "users", coinModalUser.id), {
        codexCoins: increment(coinGiftAmount),
      });
      setStatusMsg(`${String(coinModalUser.name || coinModalUser.id)} hesabına ${coinGiftAmount} Coin işlendi.`);
      setCoinModalUser(null);
      await loadAll();
    } finally {
      setBusy(false);
    }
  };

  const approveWithdrawal = async (w: DocRow) => {
    const uid = String(w.userId || "");
    const amountTL = Number(w.amount || 0);
    await runTransaction(db, async (tx) => {
      const wRef = doc(db, "withdrawal_requests", w.id);
      const uRef = doc(db, "users", uid);
      const uSnap = await tx.get(uRef);
      tx.update(wRef, { status: "paid", processedAt: serverTimestamp() });
      if (uSnap.exists()) {
        const currentCoins = Number(uSnap.data()?.codexCoins || 0);
        const deduct = Math.round(amountTL / 3.0);
        tx.update(uRef, { codexCoins: Math.max(0, currentCoins - deduct) });
      }
    });
    setStatusMsg("Çekim talebi onaylandı ve ödendi olarak işaretlendi.");
    await loadAll();
  };

  const rejectWithdrawal = async (id: string) => {
    await updateDoc(doc(db, "withdrawal_requests", id), { status: "rejected" });
    setStatusMsg("Çekim talebi reddedildi.");
    await loadAll();
  };

  const currentFeaturedIds = featuredDoc[featuredLang] || [];

  const toggleFeatured = async (sid: string) => {
    const isIn = currentFeaturedIds.includes(sid);
    await setDoc(
      doc(db, "app_config", "featured"),
      { [featuredLang]: isIn ? arrayRemove(sid) : arrayUnion(sid) },
      { merge: true }
    );
    setFeaturedDoc((prev) => ({
      ...prev,
      [featuredLang]: isIn
        ? (prev[featuredLang] || []).filter((x) => x !== sid)
        : [...(prev[featuredLang] || []), sid],
    }));
  };

  const pinDailyQuote = async (qItem: DocRow) => {
    await setDoc(
      doc(db, "app_config", "daily_quote"),
      {
        quote: String(qItem.quote || ""),
        author: String(qItem.author || "Codex"),
        language: String(qItem.language || "tr"),
        updatedAt: serverTimestamp(),
      },
      { merge: true }
    );
    setStatusMsg("Alıntı Günün Alıntısı olarak sabitlendi.");
  };

  const sendBulkNotification = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!notifMsg.trim()) return;
    setBusy(true);
    try {
      const fn = httpsCallable(functions, "sendBulkSystemNotification");
      await fn({
        language: notifLang,
        title: notifTitle.trim(),
        message: notifMsg.trim(),
      });
      setNotifMsg("");
      setStatusMsg("Toplu sistem bildirimi gönderildi.");
    } catch {
      setStatusMsg("Bildirim fonksiyonu başarısız oldu.");
    } finally {
      setBusy(false);
    }
  };

  const totalRevenueTL = salesList.reduce(
    (sum, s) => sum + Number(s.priceTL || 0),
    0
  );
  const pendingWithdrawals = withdrawals.filter((w) => w.status === "pending");

  const tabs: Array<{
    id: AdminTab;
    label: string;
    icon: React.ComponentType<{ className?: string }>;
  }> = [
    { id: "dashboard", label: "Genel Bakış", icon: LayoutDashboard },
    { id: "stats", label: "Analitik & Dağılım", icon: BarChart3 },
    { id: "users", label: `Kullanıcılar (${usersList.length})`, icon: Users },
    { id: "sales", label: `Satışlar (${salesList.length})`, icon: DollarSign },
    { id: "withdrawals", label: `Çekimler (${pendingWithdrawals.length})`, icon: Coins },
    { id: "verifications", label: `Mavi Tik (${verifUsers.length})`, icon: BadgeCheck },
    { id: "subscriptions", label: `Abonelikler (${subUsers.length})`, icon: Sparkles },
    { id: "featured", label: "Öne Çıkanlar", icon: Star },
    { id: "playlists", label: "Editör Seçkisi", icon: Award },
    { id: "quotes", label: "Günün Alıntısı", icon: Quote },
    { id: "popups", label: "Duyurular & Pop-up", icon: Megaphone },
    { id: "feedback", label: `Bildirim & Destek (${feedbacks.length})`, icon: MessageSquareWarning },
    { id: "config", label: "Sistem & Bölümler", icon: Settings2 },
  ];

  const filteredUsers = usersList.filter((u) => {
    if (userFilterMode === "pioneers") {
      const ji = Number(u.joinIndex || 0);
      if (!(ji > 0 && ji <= 1000) && u.isFounder !== true) return false;
    } else if (userFilterMode === "pinned") {
      if (u.joinIndexPinned !== true) return false;
    } else if (userFilterMode === "verified") {
      if (u.isVerified !== true) return false;
    } else if (userFilterMode === "admins") {
      if (u.role !== "admin") return false;
    }

    const q = userFilter.trim().toLowerCase();
    if (!q) return true;
    return (
      String(u.name || "").toLowerCase().includes(q) ||
      String(u.username || "").toLowerCase().includes(q) ||
      String(u.email || "").toLowerCase().includes(q) ||
      u.id.toLowerCase().includes(q)
    );
  });

  const filteredSales = salesList.filter((s) => {
    const q = salesFilter.trim().toLowerCase();
    if (!q) return true;
    return (
      String(s.userName || "").toLowerCase().includes(q) ||
      String(s.userEmail || "").toLowerCase().includes(q)
    );
  });

  const filteredWithdrawals = withdrawals.filter((w) =>
    wdFilter === "all" ? true : String(w.status || "pending") === wdFilter
  );

  const filteredFeaturedStories = storiesList.filter((s) => {
    const q = featuredSearch.trim().toLowerCase();
    if (!q) return true;
    return (
      String(s.title || "").toLowerCase().includes(q) ||
      String(s.authorName || "").toLowerCase().includes(q)
    );
  });

  const activeEditingPlaylist = playlists.find((p) => p.id === editingPlaylistId) || null;

  return (
    <div className="mx-auto max-w-[1440px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">YÖNETİCİ KONSOLU</span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            Codex Admin Paneli
          </h1>
        </div>
        <div className="flex flex-wrap gap-2">
          <button
            type="button"
            disabled={busy}
            onClick={triggerRebuildFeeds}
            className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
          >
            <RefreshCw className={`h-3.5 w-3.5 ${busy ? "animate-spin" : ""}`} />
            <span>Keşfet Akışını Yenile</span>
          </button>
          <button
            type="button"
            disabled={busy}
            onClick={repairMissingAuthorUsernames}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            <Wrench className="h-3.5 w-3.5 text-coral" />
            <span>Link & Veri Onar</span>
          </button>
          <button
            type="button"
            disabled={busy}
            onClick={triggerMigratePaidChapters}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            <span>Ücretli Bölümleri Kasa&apos;ya Taşı</span>
          </button>
          <button
            type="button"
            onClick={loadAll}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            Verileri Tazele
          </button>
        </div>
      </div>

      {statusMsg && (
        <div className="folio-bento p-4 text-sm font-semibold text-coral flex items-center justify-between">
          <span>{statusMsg}</span>
          <button type="button" onClick={() => setStatusMsg("")} className="cursor-pointer">
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        <aside className="lg:col-span-3 folio-bento p-3 space-y-1">
          {tabs.map((tItem) => {
            const Icon = tItem.icon;
            const active = tab === tItem.id;
            return (
              <button
                key={tItem.id}
                type="button"
                onClick={() => setTab(tItem.id)}
                className={`w-full flex items-center gap-2.5 rounded-[12px] px-3 py-2 text-xs sm:text-sm font-semibold text-left cursor-pointer ${
                  active
                    ? "bg-[var(--signal-coral)]/12 text-coral border border-[var(--signal-coral)]/30"
                    : "text-ink-secondary hover:bg-elevated hover:text-ink-primary border border-transparent"
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="truncate">{tItem.label}</span>
              </button>
            );
          })}
        </aside>

        <section className="lg:col-span-9 space-y-5">
          {/* 1. DASHBOARD */}
          {tab === "dashboard" && (
            <div className="space-y-6">
              <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
                <button
                  type="button"
                  onClick={() => setTab("sales")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">TOPLAM SATIŞ</div>
                  <div className="folio-display text-2xl font-bold text-coral mt-1">
                    ₺{totalRevenueTL.toLocaleString("tr-TR")}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("withdrawals")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">BEKLEYEN ÇEKİM</div>
                  <div className="folio-display text-2xl font-bold mt-1">
                    {pendingWithdrawals.length}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("verifications")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">ROZET TALEPLERİ</div>
                  <div className="folio-display text-2xl font-bold mt-1">
                    {verifUsers.length + subUsers.length}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("feedback")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">DESTEK MESAJLARI</div>
                  <div className="folio-display text-2xl font-bold mt-1">
                    {feedbacks.length}
                  </div>
                </button>
              </div>

              {/* Hızlı Yönetim Araçları (Mobildeki AdminDashboardTab ile birebir) */}
              <div className="folio-bento p-6 space-y-4">
                <h2 className="folio-display text-lg font-bold">Hızlı Yönetim İşlemleri</h2>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <button
                    type="button"
                    onClick={() => setTab("feedback")}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <BellRing className="h-5 w-5 text-coral shrink-0" />
                    <div>
                      <div className="text-sm font-bold">Toplu / Dilsel Bildirim Gönder</div>
                      <div className="text-xs text-ink-muted">Okur ve yazarlara anlık sistem duyurusu ilet</div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTab("featured")}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <Star className="h-5 w-5 text-petrol shrink-0" />
                    <div>
                      <div className="text-sm font-bold">Öne Çıkanlar Vitrini</div>
                      <div className="text-xs text-ink-muted">Dillere göre vitrin hikayelerini düzenle</div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={triggerRebuildFeeds}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <RefreshCw className="h-5 w-5 text-coral shrink-0" />
                    <div>
                      <div className="text-sm font-bold">Keşfet Akışı & Kullanıcı Adlarını Eşitle</div>
                      <div className="text-xs text-ink-muted">Tüm hikayeleri indeksle ve cache tazele</div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTab("config")}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <Settings2 className="h-5 w-5 text-petrol shrink-0" />
                    <div>
                      <div className="text-sm font-bold">Bakım Modu & Platform Ayarları</div>
                      <div className="text-xs text-ink-muted">Ana sayfa bölümleri ve sistem anahtarları</div>
                    </div>
                  </button>
                </div>
              </div>
            </div>
          )}

          {/* 2. ANALYTICS & STATS (Mobildeki AdminStatsTab eşleşmesi) */}
          {tab === "stats" && (
            <div className="space-y-5">
              <div className="folio-bento p-3 flex flex-wrap gap-2">
                {[
                  { id: "overview", label: "Genel Özet" },
                  { id: "stories", label: "Popüler Hikayeler" },
                  { id: "users", label: "Lider Yazarlar" },
                  { id: "demographics", label: "Tür & Dil Dağılımı" },
                ].map((sub) => (
                  <button
                    key={sub.id}
                    type="button"
                    onClick={() => setStatsView(sub.id as typeof statsView)}
                    className={`folio-btn !py-1.5 !px-3.5 !text-xs ${
                      statsView === sub.id ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {sub.label}
                  </button>
                ))}
              </div>

              {statsView === "overview" && (
                <div className="grid grid-cols-2 sm:grid-cols-3 gap-4">
                  {[
                    { label: "KAYITLI KULLANICI (İLK 300)", val: usersList.length },
                    { label: "YAYINLANAN HİKAYE", val: storiesList.length },
                    { label: "TOPLAM OKUNMA", val: statsAnalytics.totalViews.toLocaleString("tr-TR") },
                    { label: "TOPLAM BEĞENİ", val: statsAnalytics.totalLikes.toLocaleString("tr-TR") },
                    { label: "TOPLAM YORUM", val: statsAnalytics.totalComments.toLocaleString("tr-TR") },
                    { label: "AKTİF POP-UP / ALINTI", val: `${popups.length} / ${quotes.length}` },
                  ].map((item) => (
                    <div key={item.label} className="folio-bento p-5">
                      <div className="folio-mono text-[11px] text-ink-muted">{item.label}</div>
                      <div className="folio-display text-2xl font-bold mt-1">{item.val}</div>
                    </div>
                  ))}
                </div>
              )}

              {statsView === "stories" && (
                <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">En Çok Okunanlar</h2>
                    <div className="divide-y divide-border-subtle">
                      {storiesList.slice(0, 15).map((s, i) => (
                        <div key={s.id} className="py-2 flex justify-between text-sm gap-2">
                          <Link href={`/story/${s.id}`} className="truncate hover:text-coral">
                            {i + 1}. {String(s.title || "")}
                          </Link>
                          <span className="folio-mono text-xs text-coral shrink-0">
                            {Number((s.stats as Record<string, unknown>)?.views || 0).toLocaleString("tr-TR")}
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">En Çok Beğenilenler</h2>
                    <div className="divide-y divide-border-subtle">
                      {statsAnalytics.topLikedStories.map((s, i) => (
                        <div key={s.id} className="py-2 flex justify-between text-sm gap-2">
                          <Link href={`/story/${s.id}`} className="truncate hover:text-coral">
                            {i + 1}. {String(s.title || "")}
                          </Link>
                          <span className="folio-mono text-xs text-petrol shrink-0">
                            {Number((s.stats as Record<string, unknown>)?.likes || 0).toLocaleString("tr-TR")} beğeni
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                </div>
              )}

              {statsView === "users" && (
                <div className="folio-bento p-6 space-y-3">
                  <h2 className="folio-display text-lg font-bold">En Çok Takip Edilen Yazarlar</h2>
                  <div className="divide-y divide-border-subtle">
                    {statsAnalytics.topFollowedUsers.map((u, i) => (
                      <div key={u.id} className="py-2.5 flex justify-between items-center text-sm">
                        <Link href={`/user/${u.id}`} className="font-semibold hover:text-coral">
                          {i + 1}. {String(u.name || "Kullanıcı")} {String(u.username || "")}
                        </Link>
                        <span className="folio-mono text-xs text-coral">
                          {Number(u.followerCount || 0).toLocaleString("tr-TR")} takipçi
                        </span>
                      </div>
                    ))}
                  </div>
                </div>
              )}

              {statsView === "demographics" && (
                <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">En Popüler Türler</h2>
                    <div className="space-y-2">
                      {statsAnalytics.topCategories.map(([cat, count]) => (
                        <div key={cat} className="flex items-center justify-between text-sm">
                          <span>{cat}</span>
                          <span className="folio-mono text-xs font-bold text-coral">{count} eser</span>
                        </div>
                      ))}
                    </div>
                  </div>
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">İçerik Dili Dağılımı</h2>
                    <div className="space-y-2">
                      {statsAnalytics.topLanguages.map(([lang, count]) => (
                        <div key={lang} className="flex items-center justify-between text-sm">
                          <span className="uppercase font-mono">{lang}</span>
                          <span className="folio-mono text-xs font-bold text-petrol">{count} eser</span>
                        </div>
                      ))}
                    </div>
                  </div>
                </div>
              )}
            </div>
          )}

          {/* 3. USERS MANAGEMENT (Mobildeki AdminUsersTab tam eşleşmesi) */}
          {tab === "users" && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap gap-2">
                {[
                  { id: "all", label: "Tümü" },
                  { id: "pioneers", label: "Öncüler (#1-1000)" },
                  { id: "pinned", label: "Sabitlenenler" },
                  { id: "verified", label: "Doğrulanmış" },
                  { id: "admins", label: "Yöneticiler" },
                ].map((f) => (
                  <button
                    key={f.id}
                    type="button"
                    onClick={() => setUserFilterMode(f.id as UserFilterMode)}
                    className={`folio-btn !py-1.5 !px-3 !text-xs ${
                      userFilterMode === f.id ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {f.label}
                  </button>
                ))}
              </div>

              <div className="relative">
                <Search className="pointer-events-none absolute left-3 top-3 h-4 w-4 text-ink-muted" />
                <input
                  type="search"
                  value={userFilter}
                  onChange={(e) => setUserFilter(e.target.value)}
                  placeholder="İsim, kullanıcı adı, e-posta veya UID filtrele..."
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
                />
              </div>

              <div className="divide-y divide-border-subtle max-h-[620px] overflow-y-auto">
                {filteredUsers.slice(0, 100).map((u) => (
                  <div key={u.id} className="py-3.5 flex flex-wrap items-center justify-between gap-3 text-sm">
                    <div className="min-w-0 space-y-0.5">
                      <div className="flex items-center gap-1.5 flex-wrap">
                        <Link href={`/user/${u.id}`} className="font-bold hover:text-coral">
                          {String(u.name || "Kullanıcı")}
                        </Link>
                        {u.isVerified === true && <BadgeCheck className="h-4 w-4 text-coral" />}
                        {u.isFounder === true && <Star className="h-3.5 w-3.5 text-amber-500 fill-amber-500" />}
                        {u.isPremium === true && <Crown className="h-3.5 w-3.5 text-violet-500" />}
                        {u.isBanned === true && (
                          <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-[var(--status-danger)] text-white">
                            YASAKLI
                          </span>
                        )}
                      </div>
                      <div className="folio-mono text-xs text-ink-muted">
                        {String(u.username || "")} · Coin: {Number(u.codexCoins || 0)}
                        {u.joinIndex ? ` · #${Number(u.joinIndex)}` : ""}
                        {u.joinIndexPinned ? " (Sabit)" : ""} · {String(u.role || "user")}
                      </div>
                    </div>

                    <div className="flex flex-wrap items-center gap-1.5">
                      <button
                        type="button"
                        onClick={() => {
                          setRankModalUser(u);
                          setRankInput(u.joinIndex ? String(u.joinIndex) : "");
                          setRankPinned(u.joinIndexPinned === true);
                        }}
                        className="folio-badge hover:border-coral cursor-pointer inline-flex items-center gap-1"
                        title="Öncü Sırası (joinIndex)"
                      >
                        <Hash className="h-3 w-3" /> Sıra
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          setCoinModalUser(u);
                          setCoinGiftAmount(50);
                        }}
                        className="folio-badge hover:border-coral cursor-pointer inline-flex items-center gap-1"
                        title="Coin Ekle / Çıkar"
                      >
                        <Coins className="h-3 w-3 text-coral" /> Coin
                      </button>
                      <button
                        type="button"
                        onClick={() =>
                          setDirectNotifUser({
                            uid: u.id,
                            name: String(u.name || u.username || u.id),
                          })
                        }
                        className="folio-badge hover:border-coral cursor-pointer inline-flex items-center gap-1"
                        title="Bildirim Gönder"
                      >
                        <Send className="h-3 w-3" /> Bildirim
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          const nextVer = u.isVerified !== true;
                          await updateDoc(doc(db, "users", u.id), { isVerified: nextVer });
                          await setDoc(doc(db, "user_stats", u.id), { isVerified: nextVer }, { merge: true }).catch(() => {});
                          await loadAll();
                        }}
                        className={`folio-badge cursor-pointer ${
                          u.isVerified ? "folio-badge-coral" : "hover:border-coral"
                        }`}
                      >
                        {u.isVerified ? "Tik Kaldır" : "Mavi Tik"}
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          const nextRole = u.role === "admin" ? "user" : "admin";
                          await updateDoc(doc(db, "users", u.id), { role: nextRole });
                          await loadAll();
                        }}
                        className="folio-badge hover:border-coral cursor-pointer"
                      >
                        {u.role === "admin" ? "Admin Kaldır" : "Admin Yap"}
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          const nextBan = u.isBanned !== true;
                          await updateDoc(doc(db, "users", u.id), { isBanned: nextBan });
                          await loadAll();
                        }}
                        className="text-amber-500 hover:opacity-80 cursor-pointer p-1"
                        title={u.isBanned ? "Yasağı Kaldır" : "Hesabı Askıya Al"}
                      >
                        <Ban className="h-4 w-4" />
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          if (!confirm("Kullanıcı verisi kalıcı olarak silinsin mi?")) return;
                          await deleteDoc(doc(db, "users", u.id));
                          await loadAll();
                        }}
                        className="text-[var(--status-danger)] cursor-pointer p-1"
                        title="Kullanıcıyı Sil"
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* 4. SALES */}
          {tab === "sales" && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">
                  Satış Kayıtları ({filteredSales.length})
                </h2>
                <span className="folio-mono text-sm font-bold text-coral">
                  Toplam: ₺{totalRevenueTL.toLocaleString("tr-TR")}
                </span>
              </div>
              <input
                type="search"
                value={salesFilter}
                onChange={(e) => setSalesFilter(e.target.value)}
                placeholder="Alıcı adı veya e-posta ara..."
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
              <div className="divide-y divide-border-subtle">
                {filteredSales.length === 0 ? (
                  <p className="text-sm text-ink-muted py-4">Kayıt bulunamadı.</p>
                ) : (
                  filteredSales.map((s) => (
                    <div key={s.id} className="py-3 flex justify-between text-sm gap-2">
                      <div>
                        <div className="font-semibold">
                          {String(s.userName || s.userEmail || s.id)}
                        </div>
                        <div className="folio-mono text-xs text-ink-muted">
                          {String(s.userEmail || "")} · {Number(s.coinAmount || 0)} coin
                        </div>
                      </div>
                      <strong className="folio-mono text-coral">
                        +{Number(s.priceTL || 0)} {String(s.currencyCode || "TL")}
                      </strong>
                    </div>
                  ))
                )}
              </div>
            </div>
          )}

          {/* 5. WITHDRAWALS */}
          {tab === "withdrawals" && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">Para Çekme Talepleri</h2>
                <div className="flex gap-1.5">
                  {[
                    { id: "all", label: "Tümü" },
                    { id: "pending", label: "Bekleyen" },
                    { id: "paid", label: "Ödenen" },
                    { id: "rejected", label: "Reddedilen" },
                  ].map((f) => (
                    <button
                      key={f.id}
                      type="button"
                      onClick={() => setWdFilter(f.id as typeof wdFilter)}
                      className={`folio-btn !py-1 !px-3 !text-xs ${
                        wdFilter === f.id ? "folio-btn-coral" : "folio-btn-outline"
                      }`}
                    >
                      {f.label}
                    </button>
                  ))}
                </div>
              </div>
              {filteredWithdrawals.length === 0 ? (
                <p className="text-sm text-ink-muted">Bu filtrede çekim talebi yok.</p>
              ) : (
                filteredWithdrawals.map((w) => (
                  <div key={w.id} className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3">
                    <div className="text-sm space-y-0.5">
                      <div className="flex items-center gap-2">
                        <strong>{String(w.fullName || "")}</strong>
                        {w.verifiedIban === true && (
                          <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-emerald-500/15 text-emerald-600">
                            MOD-97 DOĞRULANDI
                          </span>
                        )}
                      </div>
                      <div className="folio-mono text-xs">{String(w.iban || w.paymentInfo || "")}</div>
                      <div className="folio-mono text-xs text-ink-muted">
                        {Number(w.amount || 0)} {String(w.currency || "TL")} · Durum: {String(w.status)}
                      </div>
                    </div>
                    {w.status === "pending" && (
                      <div className="flex gap-2">
                        <button
                          type="button"
                          onClick={() => approveWithdrawal(w)}
                          className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                        >
                          <Check className="h-3.5 w-3.5" /> Onayla
                        </button>
                        <button
                          type="button"
                          onClick={() => rejectWithdrawal(w.id)}
                          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                        >
                          <X className="h-3.5 w-3.5" /> Reddet
                        </button>
                      </div>
                    )}
                  </div>
                ))
              )}
            </div>
          )}

          {/* 6. VERIFICATIONS */}
          {tab === "verifications" && (
            <div className="folio-bento p-6 space-y-3">
              <h2 className="folio-display text-xl font-bold">Doğrulanmış Yazar Başvuruları</h2>
              {verifUsers.length === 0 ? (
                <p className="text-sm text-ink-muted">Bekleyen başvuru yok.</p>
              ) : (
                verifUsers.map((u) => (
                  <div key={u.id} className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3">
                    <div>
                      <Link href={`/user/${u.id}`} className="font-bold text-sm hover:text-coral">
                        {String(u.name || u.id)}
                      </Link>
                      <div className="folio-mono text-xs text-ink-muted">
                        {String(u.username || "")} · {String(u.email || "")}
                      </div>
                    </div>
                    <div className="flex gap-2">
                      <button
                        type="button"
                        onClick={() =>
                          setDirectNotifUser({
                            uid: u.id,
                            name: String(u.name || u.username || u.id),
                          })
                        }
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                      >
                        <Send className="h-3.5 w-3.5" /> Mesaj
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          await updateDoc(doc(db, "users", u.id), {
                            isVerified: true,
                            verificationRequested: false,
                          });
                          await setDoc(doc(db, "user_stats", u.id), { isVerified: true }, { merge: true }).catch(() => {});
                          await loadAll();
                        }}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                      >
                        Mavi Tik Onayla
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          await updateDoc(doc(db, "users", u.id), {
                            verificationRequested: false,
                          });
                          await loadAll();
                        }}
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                      >
                        Reddet
                      </button>
                    </div>
                  </div>
                ))
              )}
            </div>
          )}

          {/* 7. AUTHOR SUBSCRIPTIONS */}
          {tab === "subscriptions" && (
            <div className="folio-bento p-6 space-y-3">
              <h2 className="folio-display text-xl font-bold">Yazar Abonelik Başvuruları</h2>
              {subUsers.length === 0 ? (
                <p className="text-sm text-ink-muted">Bekleyen başvuru yok.</p>
              ) : (
                subUsers.map((u) => (
                  <div key={u.id} className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3">
                    <div>
                      <Link href={`/user/${u.id}`} className="font-bold text-sm hover:text-coral">
                        {String(u.name || u.id)}
                      </Link>
                      <div className="folio-mono text-xs text-ink-muted">
                        {String(u.username || "")}
                      </div>
                    </div>
                    <div className="flex gap-2">
                      <button
                        type="button"
                        onClick={async () => {
                          await updateDoc(doc(db, "users", u.id), {
                            isSubscribedAuthor: true,
                            subscriptionRequested: false,
                          });
                          await loadAll();
                        }}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                      >
                        Onayla
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          await updateDoc(doc(db, "users", u.id), {
                            subscriptionRequested: false,
                          });
                          await loadAll();
                        }}
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                      >
                        Reddet
                      </button>
                    </div>
                  </div>
                ))
              )}
            </div>
          )}

          {/* 8. FEATURED STORIES BY LANGUAGE */}
          {tab === "featured" && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">
                  Öne Çıkanlar Vitrin ({featuredLang.toUpperCase()} · {currentFeaturedIds.length} eser)
                </h2>
              </div>

              <div className="flex flex-wrap gap-1.5">
                {FEATURED_LANGUAGES.map((lang) => (
                  <button
                    key={lang.code}
                    type="button"
                    onClick={() => setFeaturedLang(lang.code)}
                    className={`folio-btn !py-1.5 !px-3 !text-xs ${
                      featuredLang === lang.code ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {lang.label}
                  </button>
                ))}
              </div>

              <div className="relative">
                <Search className="pointer-events-none absolute left-3 top-3 h-4 w-4 text-ink-muted" />
                <input
                  type="search"
                  value={featuredSearch}
                  onChange={(e) => setFeaturedSearch(e.target.value)}
                  placeholder="Hikaye başlığı veya yazar ara..."
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
                />
              </div>

              <div className="divide-y divide-border-subtle max-h-[520px] overflow-y-auto">
                {filteredFeaturedStories.map((s) => {
                  const active = currentFeaturedIds.includes(s.id);
                  return (
                    <div key={s.id} className="py-2.5 flex justify-between items-center text-sm gap-3">
                      <div className="min-w-0">
                        <div className="font-semibold truncate">{String(s.title || "")}</div>
                        <div className="folio-mono text-xs text-ink-muted">
                          {String(s.authorName || "")} · {String(s.language || "tr").toUpperCase()}
                        </div>
                      </div>
                      <button
                        type="button"
                        onClick={() => toggleFeatured(s.id)}
                        className={`folio-btn !py-1.5 !px-3 !text-xs shrink-0 ${
                          active ? "folio-btn-coral" : "folio-btn-outline"
                        }`}
                      >
                        {active ? "Vitrinde (Kaldır)" : "Vitrine Ekle"}
                      </button>
                    </div>
                  );
                })}
              </div>
            </div>
          )}

          {/* 9. EDITOR PICKS / FEATURED PLAYLISTS */}
          {tab === "playlists" && (
            <div className="space-y-5">
              <div className="folio-bento p-6 space-y-4">
                <h2 className="folio-display text-xl font-bold">Editör Seçkisi Koleksiyonları</h2>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
                  <input
                    type="text"
                    value={plTitle}
                    onChange={(e) => setPlTitle(e.target.value)}
                    placeholder="Seçki Başlığı"
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <input
                    type="text"
                    value={plDesc}
                    onChange={(e) => setPlDesc(e.target.value)}
                    placeholder="Açıklama"
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <button
                    type="button"
                    onClick={async () => {
                      if (!plTitle.trim()) return;
                      await addDoc(collection(db, "featured_playlists"), {
                        title: plTitle.trim(),
                        description: plDesc.trim(),
                        storyIds: [],
                        priority: 1,
                        isActive: true,
                        createdAt: serverTimestamp(),
                      });
                      setPlTitle("");
                      setPlDesc("");
                      await loadAll();
                    }}
                    className="folio-btn folio-btn-coral h-10 !text-xs"
                  >
                    <Plus className="h-3.5 w-3.5" /> Seçki Ekle
                  </button>
                </div>

                <div className="divide-y divide-border-subtle">
                  {playlists.map((pl) => {
                    const storyCount = Array.isArray(pl.storyIds) ? pl.storyIds.length : 0;
                    const active = pl.isActive !== false;
                    return (
                      <div key={pl.id} className="py-3 flex flex-wrap justify-between items-center gap-3 text-sm">
                        <div>
                          <div className="font-bold">{String(pl.title || "")}</div>
                          <div className="folio-mono text-xs text-ink-muted">
                            {storyCount} hikaye · {active ? "Yayında" : "Pasif"}
                          </div>
                        </div>
                        <div className="flex flex-wrap gap-2">
                          <button
                            type="button"
                            onClick={() =>
                              setEditingPlaylistId((cur) => (cur === pl.id ? null : pl.id))
                            }
                            className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                          >
                            <BookOpen className="h-3.5 w-3.5 text-coral" /> Hikayeleri Yönet
                          </button>
                          <button
                            type="button"
                            onClick={async () => {
                              await updateDoc(doc(db, "featured_playlists", pl.id), {
                                isActive: !active,
                              });
                              await loadAll();
                            }}
                            className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                          >
                            {active ? "Pasif Yap" : "Aktif Yap"}
                          </button>
                          <button
                            type="button"
                            onClick={async () => {
                              await deleteDoc(doc(db, "featured_playlists", pl.id));
                              if (editingPlaylistId === pl.id) setEditingPlaylistId(null);
                              await loadAll();
                            }}
                            className="text-[var(--status-danger)] cursor-pointer p-1"
                          >
                            <Trash2 className="h-4 w-4" />
                          </button>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>

              {activeEditingPlaylist && (
                <div className="folio-bento p-6 space-y-4">
                  <div className="flex items-center justify-between">
                    <h3 className="folio-display text-lg font-bold">
                      Seçkiye Hikaye Ekle / Çıkar: {String(activeEditingPlaylist.title || "")}
                    </h3>
                    <button
                      type="button"
                      onClick={() => setEditingPlaylistId(null)}
                      className="cursor-pointer"
                    >
                      <X className="h-4 w-4" />
                    </button>
                  </div>
                  <input
                    type="search"
                    value={plStorySearch}
                    onChange={(e) => setPlStorySearch(e.target.value)}
                    placeholder="Hikaye başlığı ara..."
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <div className="divide-y divide-border-subtle max-h-[360px] overflow-y-auto">
                    {storiesList
                      .filter((s) =>
                        !plStorySearch.trim()
                          ? true
                          : String(s.title || "")
                              .toLowerCase()
                              .includes(plStorySearch.trim().toLowerCase())
                      )
                      .slice(0, 30)
                      .map((s) => {
                        const existingIds = Array.isArray(activeEditingPlaylist.storyIds)
                          ? activeEditingPlaylist.storyIds.map(String)
                          : [];
                        const inPl = existingIds.includes(s.id);
                        return (
                          <div key={s.id} className="py-2 flex justify-between items-center text-sm">
                            <span className="truncate">{String(s.title || "")}</span>
                            <button
                              type="button"
                              onClick={async () => {
                                await updateDoc(
                                  doc(db, "featured_playlists", activeEditingPlaylist.id),
                                  {
                                    storyIds: inPl ? arrayRemove(s.id) : arrayUnion(s.id),
                                  }
                                );
                                await loadAll();
                              }}
                              className={`folio-btn !py-1 !px-3 !text-xs ${
                                inPl ? "folio-btn-coral" : "folio-btn-outline"
                              }`}
                            >
                              {inPl ? "Çıkar" : "Ekle"}
                            </button>
                          </div>
                        );
                      })}
                  </div>
                </div>
              )}
            </div>
          )}

          {/* 10. DAILY QUOTES */}
          {tab === "quotes" && (
            <div className="folio-bento p-6 space-y-4">
              <h2 className="folio-display text-xl font-bold">Günün Alıntıları</h2>
              <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
                <input
                  type="text"
                  value={quoteText}
                  onChange={(e) => setQuoteText(e.target.value)}
                  placeholder="Alıntı metni..."
                  className="sm:col-span-2 h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <input
                  type="text"
                  value={quoteAuthor}
                  onChange={(e) => setQuoteAuthor(e.target.value)}
                  placeholder="Yazar / Kaynak..."
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <div className="flex gap-2">
                  <select
                    value={quoteLang}
                    onChange={(e) => setQuoteLang(e.target.value)}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
                  >
                    <option value="tr">TR</option>
                    <option value="en">EN</option>
                    <option value="de">DE</option>
                    <option value="fr">FR</option>
                  </select>
                  <button
                    type="button"
                    onClick={async () => {
                      if (!quoteText.trim()) return;
                      await addDoc(collection(db, "daily_quotes"), {
                        quote: quoteText.trim(),
                        author: quoteAuthor.trim() || "Codex",
                        language: quoteLang,
                        isActive: true,
                        createdAt: serverTimestamp(),
                      });
                      setQuoteText("");
                      setQuoteAuthor("");
                      await loadAll();
                    }}
                    className="folio-btn folio-btn-coral h-10 !text-xs flex-1"
                  >
                    Ekle
                  </button>
                </div>
              </div>
              <div className="divide-y divide-border-subtle">
                {quotes.map((qItem) => (
                  <div key={qItem.id} className="py-3 flex justify-between items-center text-sm gap-4">
                    <span>
                      “{String(qItem.quote || "")}” —{" "}
                      <strong>{String(qItem.author || "")}</strong>{" "}
                      <span className="folio-mono text-[11px] text-ink-muted">
                        ({String(qItem.language || "tr").toUpperCase()})
                      </span>
                    </span>
                    <div className="flex items-center gap-2 shrink-0">
                      <button
                        type="button"
                        onClick={() => pinDailyQuote(qItem)}
                        className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-xs"
                        title="Ana sayfa Günün Alıntısı olarak sabitle"
                      >
                        <Pin className="h-3.5 w-3.5 text-coral" /> Sabitle
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          await deleteDoc(doc(db, "daily_quotes", qItem.id));
                          await loadAll();
                        }}
                        className="text-[var(--status-danger)] cursor-pointer p-1"
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* 11. POPUPS & ANNOUNCEMENTS */}
          {tab === "popups" && (
            <div className="folio-bento p-6 space-y-4">
              <h2 className="folio-display text-xl font-bold">Platform Duyuruları & Pop-up</h2>
              <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
                <input
                  type="text"
                  value={popupTitle}
                  onChange={(e) => setPopupTitle(e.target.value)}
                  placeholder="Başlık"
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <input
                  type="text"
                  value={popupMsg}
                  onChange={(e) => setPopupMsg(e.target.value)}
                  placeholder="Duyuru metni"
                  className="sm:col-span-2 h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <div className="flex gap-2">
                  <select
                    value={popupType}
                    onChange={(e) => setPopupType(e.target.value as typeof popupType)}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
                  >
                    <option value="info">Bilgi</option>
                    <option value="warning">Uyarı</option>
                    <option value="promo">Duyuru</option>
                  </select>
                  <select
                    value={popupLang}
                    onChange={(e) => setPopupLang(e.target.value)}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
                  >
                    <option value="all">Tümü</option>
                    <option value="tr">TR</option>
                    <option value="en">EN</option>
                  </select>
                </div>
              </div>
              <button
                type="button"
                onClick={async () => {
                  if (!popupTitle.trim()) return;
                  await addDoc(collection(db, "app_popups"), {
                    title: popupTitle.trim(),
                    message: popupMsg.trim(),
                    targetLanguage: popupLang,
                    isActive: true,
                    announcementType: popupType,
                    createdAt: serverTimestamp(),
                  });
                  setPopupTitle("");
                  setPopupMsg("");
                  await loadAll();
                }}
                className="folio-btn folio-btn-coral h-10 !text-xs"
              >
                Duyuru Yayınla
              </button>

              <div className="divide-y divide-border-subtle">
                {popups.map((p) => {
                  const active = p.isActive !== false;
                  return (
                    <div key={p.id} className="py-3 flex flex-wrap justify-between items-center gap-3 text-sm">
                      <div>
                        <strong>{String(p.title || "")}</strong> —{" "}
                        <span className="text-ink-secondary">{String(p.message || "")}</span>
                        <div className="folio-mono text-[11px] text-ink-muted">
                          {String(p.announcementType || "info")} · Hedef:{" "}
                          {String(p.targetLanguage || "all").toUpperCase()}
                        </div>
                      </div>
                      <div className="flex gap-2">
                        <button
                          type="button"
                          onClick={async () => {
                            await updateDoc(doc(db, "app_popups", p.id), { isActive: !active });
                            await loadAll();
                          }}
                          className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                        >
                          {active ? "Pasif Et" : "Aktif Et"}
                        </button>
                        <button
                          type="button"
                          onClick={async () => {
                            await deleteDoc(doc(db, "app_popups", p.id));
                            await loadAll();
                          }}
                          className="text-[var(--status-danger)] cursor-pointer p-1"
                        >
                          <Trash2 className="h-4 w-4" />
                        </button>
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          )}

          {/* 12. FEEDBACK & NOTIFICATIONS */}
          {tab === "feedback" && (
            <div className="space-y-6">
              <form onSubmit={sendBulkNotification} className="folio-bento p-6 space-y-3">
                <div className="flex items-center gap-2">
                  <BellRing className="h-5 w-5 text-coral" />
                  <h2 className="folio-display text-lg font-bold">
                    Toplu Sistem Bildirimi Gönder
                  </h2>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
                  <input
                    type="text"
                    value={notifTitle}
                    onChange={(e) => setNotifTitle(e.target.value)}
                    placeholder="Başlık"
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <input
                    type="text"
                    value={notifLang}
                    onChange={(e) => setNotifLang(e.target.value)}
                    placeholder="Dil (tr, en, all...)"
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <button type="submit" disabled={busy} className="folio-btn folio-btn-coral h-10 !text-xs">
                    Toplu Bildirim Gönder
                  </button>
                </div>
                <textarea
                  rows={2}
                  value={notifMsg}
                  onChange={(e) => setNotifMsg(e.target.value)}
                  placeholder="Tüm hedef kullanıcılara iletilecek bildirim mesajı..."
                  className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-xs"
                />
              </form>

              <div className="folio-bento p-6 space-y-3">
                <h2 className="folio-display text-lg font-bold">Kullanıcı Geri Bildirimleri</h2>
                {feedbacks.length === 0 ? (
                  <p className="text-sm text-ink-muted">Geri bildirim mesajı yok.</p>
                ) : (
                  feedbacks.map((f) => (
                    <div key={f.id} className="folio-bento-elevated p-4 space-y-2 text-sm">
                      <div className="flex justify-between">
                        <strong>{String(f.userName || f.userId || "Kullanıcı")}</strong>
                        <button
                          type="button"
                          onClick={async () => {
                            await deleteDoc(doc(db, "user_feedback", f.id));
                            await loadAll();
                          }}
                          className="text-[var(--status-danger)] text-xs cursor-pointer"
                        >
                          Sil
                        </button>
                      </div>
                      <p className="text-ink-secondary">{String(f.message || "")}</p>
                      {typeof f.reply === "string" && f.reply.trim() && (
                        <p className="text-xs text-coral">Verilen Yanıt: {f.reply}</p>
                      )}
                      <div className="flex gap-2">
                        <input
                          type="text"
                          value={replyDrafts[f.id] || ""}
                          onChange={(e) =>
                            setReplyDrafts((prev) => ({ ...prev, [f.id]: e.target.value }))
                          }
                          placeholder="Yanıt yaz..."
                          className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-card px-3 text-xs"
                        />
                        <button
                          type="button"
                          onClick={async () => {
                            const r = (replyDrafts[f.id] || "").trim();
                            if (!r) return;
                            await updateDoc(doc(db, "user_feedback", f.id), {
                              reply: r,
                              isRead: true,
                              repliedAt: serverTimestamp(),
                            });
                            if (typeof f.userId === "string" && f.userId && user) {
                              await addDoc(
                                collection(db, "users", f.userId, "notifications"),
                                {
                                  senderId: user.uid,
                                  senderName: "Codex Destek",
                                  title: "Destek Talebine Yanıt Verildi",
                                  body: r,
                                  type: "system",
                                  timestamp: serverTimestamp(),
                                  isRead: false,
                                  needsUnreadIncrement: true,
                                }
                              ).catch(() => {});
                            }
                            setReplyDrafts((prev) => ({ ...prev, [f.id]: "" }));
                            await loadAll();
                          }}
                          className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                        >
                          Yanıtla & Bildir
                        </button>
                      </div>
                    </div>
                  ))
                )}
              </div>
            </div>
          )}

          {/* 13. CONFIG & HOME SECTIONS (Web-clean without Mobile APK/AdMob clutter) */}
          {tab === "config" && (
            <div className="space-y-6">
              <div className="folio-bento p-6 space-y-5">
                <h2 className="folio-display text-xl font-bold">Platform Genel Ayarları</h2>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-sm font-semibold">
                  {[
                    { key: "maintenanceMode", label: "Bakım Modu (Erişimi Kısıtla)" },
                    { key: "isCodexAiEnabled", label: "Codex AI Özellikleri Aktif" },
                    { key: "adsEnabled", label: "Reklam Alanları Aktif" },
                    { key: "allowGuestAccess", label: "Misafir Okuma Erişimi Aktif" },
                  ].map((item) => {
                    const val = generalCfg[item.key] === true;
                    return (
                      <label
                        key={item.key}
                        className="folio-bento-elevated p-3.5 flex items-center justify-between gap-2 cursor-pointer"
                      >
                        <span>{item.label}</span>
                        <input
                          type="checkbox"
                          checked={val}
                          onChange={async (e) => {
                            const checked = e.target.checked;
                            setGeneralCfg((p) => ({ ...p, [item.key]: checked }));
                            await setDoc(
                              doc(db, "app_config", "general"),
                              { [item.key]: checked },
                              { merge: true }
                            );
                          }}
                        />
                      </label>
                    );
                  })}
                </div>

                <div className="flex flex-wrap gap-2">
                  <input
                    type="text"
                    value={maintenanceMsgDraft}
                    onChange={(e) => setMaintenanceMsgDraft(e.target.value)}
                    placeholder="Bakım modu mesajı..."
                    className="h-10 flex-1 min-w-[240px] rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <button
                    type="button"
                    onClick={async () => {
                      await setDoc(
                        doc(db, "app_config", "general"),
                        { maintenanceMessage: maintenanceMsgDraft.trim() },
                        { merge: true }
                      );
                      setStatusMsg("Bakım mesajı kaydedildi.");
                    }}
                    className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                  >
                    Bakım Mesajını Kaydet
                  </button>
                </div>
              </div>

              <div className="folio-bento p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h2 className="folio-display text-xl font-bold">
                    Ana Sayfa Vitrin Bölümleri
                  </h2>
                  <div className="flex gap-2">
                    <button
                      type="button"
                      onClick={async () => {
                        const allTrue: Record<string, boolean> = {};
                        for (const k of HOME_SECTION_KEYS) allTrue[k] = true;
                        setHomeSections(allTrue);
                        await setDoc(doc(db, "app_config", "home_sections"), allTrue, {
                          merge: true,
                        });
                        setStatusMsg("Tüm ana sayfa bölümleri açıldı.");
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                    >
                      Tümünü Aç
                    </button>
                    <button
                      type="button"
                      onClick={async () => {
                        const allFalse: Record<string, boolean> = {};
                        for (const k of HOME_SECTION_KEYS) allFalse[k] = false;
                        setHomeSections(allFalse);
                        await setDoc(doc(db, "app_config", "home_sections"), allFalse, {
                          merge: true,
                        });
                        setStatusMsg("Tüm ana sayfa bölümleri gizlendi.");
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                    >
                      Tümünü Kapat
                    </button>
                  </div>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-2.5">
                  {HOME_SECTION_KEYS.map((k) => {
                    const enabled = homeSections[k] !== false;
                    return (
                      <label
                        key={k}
                        className="folio-bento-elevated p-3 flex items-center justify-between text-xs font-mono cursor-pointer"
                      >
                        <span>{k}</span>
                        <input
                          type="checkbox"
                          checked={enabled}
                          onChange={async (e) => {
                            const v = e.target.checked;
                            setHomeSections((prev) => ({ ...prev, [k]: v }));
                            await setDoc(
                              doc(db, "app_config", "home_sections"),
                              { [k]: v },
                              { merge: true }
                            );
                          }}
                        />
                      </label>
                    );
                  })}
                </div>
              </div>
            </div>
          )}
        </section>
      </div>

      {/* Rank Edit Modal */}
      {rankModalUser && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={saveUserRank} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                Öncü Sırası: {String(rankModalUser.name || rankModalUser.id)}
              </h3>
              <button type="button" onClick={() => setRankModalUser(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div>
              <label className="text-xs font-semibold text-ink-secondary">
                Kayıt Sırası (joinIndex — ilk 1000 Öncü rozeti alır)
              </label>
              <input
                type="number"
                min={1}
                required
                value={rankInput}
                onChange={(e) => setRankInput(e.target.value)}
                className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono"
              />
            </div>
            <label className="flex items-center gap-2 text-xs cursor-pointer">
              <input
                type="checkbox"
                checked={rankPinned}
                onChange={(e) => setRankPinned(e.target.checked)}
              />
              <span>Sırayı Sabitle (toplu güncellemede değişmez)</span>
            </label>
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setRankModalUser(null)} className="folio-btn folio-btn-outline">
                İptal
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral">
                Kaydet
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Coin Gift Modal */}
      {coinModalUser && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={giftCoinsToUser} className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                Coin İşlemi: {String(coinModalUser.name || coinModalUser.id)}
              </h3>
              <button type="button" onClick={() => setCoinModalUser(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="number"
              required
              value={coinGiftAmount}
              onChange={(e) => setCoinGiftAmount(Number(e.target.value))}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono"
            />
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setCoinModalUser(null)} className="folio-btn folio-btn-outline">
                İptal
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral">
                Uygula
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Direct User Notification Modal */}
      {directNotifUser && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={sendDirectNotification} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                Bildirim Gönder: {directNotifUser.name}
              </h3>
              <button type="button" onClick={() => setDirectNotifUser(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              value={directNotifTitle}
              onChange={(e) => setDirectNotifTitle(e.target.value)}
              placeholder="Bildirim Başlığı"
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              required
              value={directNotifBody}
              onChange={(e) => setDirectNotifBody(e.target.value)}
              placeholder="Kullanıcıya gidecek mesaj..."
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setDirectNotifUser(null)} className="folio-btn folio-btn-outline">
                İptal
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral">
                Gönder
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
