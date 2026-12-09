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
  getCountFromServer,
  getDoc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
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
  Flag,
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
import { AdminStoreTab } from "@/components/AdminStoreTab";
import { useI18n } from "@/components/LocaleProvider";
import { UserBadges } from "@/components/UserBadges";
import { isActivePremiumUser } from "@/lib/auth-helpers";
import {
  computeWorstCaseMarginPctTR,
  DEFAULT_ECONOMY_CONFIG,
  EconomyConfig,
  normalizeEconomyConfig,
} from "@/lib/economy-config";
import { db, functions } from "@/lib/firebase-client";
import { formatLocaleNumber, getTranslatedCategory } from "@/lib/i18n/helpers";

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
  | "reports"
  | "store"
  | "config";

type UserFilterMode = "all" | "pioneers" | "pinned" | "verified" | "premium" | "admins";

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
  "genre_chips",
  "reading_streak",
  "writers_of_the_day",
  "continue_reading",
  "cody_button",
  "interactive_duet",
  "daily_quote",
  "featured_playlists",
  "numbered_ranking",
  "staggered_duo",
  "banner_ad_1",
  "stories_of_the_day",
  "completed_stories",
  "codex_picks",
  "fresh_authors",
  "banner_ad_2",
  "banner_ad_3",
  "banner_ad_4",
];

type DocRow = Record<string, unknown> & { id: string };

export default function AdminConsolePage() {
  const { user, isAdmin, loading } = useAuth();
  const { locale, t } = useI18n();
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
  const [reportsList, setReportsList] = useState<DocRow[]>([]);
  const [reportFilter, setReportFilter] = useState<"pending" | "all">("pending");
  const [discussionsCount, setDiscussionsCount] = useState(0);
  const [codysCount, setCodysCount] = useState(0);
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
  const [directNotifTitle, setDirectNotifTitle] = useState(() =>
    t("webAdminMessageDefaultTitle", "Codex Admin Message")
  );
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
  const [notifTitle, setNotifTitle] = useState(() =>
    t("webAnnouncementDefaultTitle", "Codex Announcement")
  );
  const [notifMsg, setNotifMsg] = useState("");
  const [adBannerTitleDraft, setAdBannerTitleDraft] = useState("");
  const [adBannerDescDraft, setAdBannerDescDraft] = useState("");
  const [adBannerImgDraft, setAdBannerImgDraft] = useState("");
  const [adBannerTargetDraft, setAdBannerTargetDraft] = useState("");
  const [notifLang, setNotifLang] = useState("all");
  const [replyDrafts, setReplyDrafts] = useState<Record<string, string>>({});
  const [smartNotifCfg, setSmartNotifCfg] = useState<Record<string, unknown>>({
    enabled: true,
    intervalHours: 36,
  });
  const [pushDiagMsg, setPushDiagMsg] = useState("");
  const [economyDraft, setEconomyDraft] = useState<EconomyConfig>(DEFAULT_ECONOMY_CONFIG);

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
        repSnap,
        discCountSnap,
        codyCountSnap,
        genSnap,
        secSnap,
        smartSnap,
        econSnap,
      ] = await Promise.all([
        getDocs(query(collection(db, "users"), limit(300))),
        getDocs(query(collection(db, "stories"), orderBy("stats.views", "desc"), limit(100))),
        getDocs(query(collection(db, "purchases"), orderBy("createdAt", "desc"), limit(120))),
        getDocs(query(collection(db, "withdrawal_requests"), orderBy("requestedAt", "desc"), limit(80))),
        getDocs(query(collection(db, "users"), where("verificationRequested", "==", true))),
        getDocs(query(collection(db, "users"), where("subscriptionRequested", "==", true))),
        getDoc(doc(db, "app_config", "featured")),
        getDocs(query(collection(db, "featured_playlists"), orderBy("priority", "desc"), limit(40))),
        getDocs(query(collection(db, "daily_quotes"), limit(40))),
        getDocs(query(collection(db, "app_popups"), orderBy("createdAt", "desc"), limit(30))),
        getDocs(query(collection(db, "user_feedback"), orderBy("createdAt", "desc"), limit(60))),
        getDocs(query(collection(db, "reports"), orderBy("createdAt", "desc"), limit(120))).catch(() =>
          getDocs(query(collection(db, "reports"), limit(120))).catch(() => null)
        ),
        getCountFromServer(collection(db, "discussions")).catch(() => null),
        getCountFromServer(collection(db, "story_teasers")).catch(() => null),
        getDoc(doc(db, "app_config", "general")),
        getDoc(doc(db, "app_config", "home_sections")),
        getDoc(doc(db, "app_config", "smart_notifications")),
        getDoc(doc(db, "app_config", "economy")),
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
      setReportsList(repSnap ? repSnap.docs.map((d) => ({ id: d.id, ...d.data() })) : []);
      setDiscussionsCount(discCountSnap ? Number(discCountSnap.data().count || 0) : 0);
      setCodysCount(codyCountSnap ? Number(codyCountSnap.data().count || 0) : 0);
      const genData = genSnap.data() || {};
      setGeneralCfg(genData);
      setMaintenanceMsgDraft(String(genData.maintenanceMessage || ""));
      setAdBannerTitleDraft(String(genData.adBannerTitle || ""));
      setAdBannerDescDraft(String(genData.adBannerDescription || ""));
      setAdBannerImgDraft(String(genData.adBannerImageUrl || ""));
      setAdBannerTargetDraft(String(genData.adBannerTargetUrl || ""));
      setHomeSections((secSnap.data() as Record<string, boolean>) || {});
      setSmartNotifCfg(
        smartSnap.exists()
          ? (smartSnap.data() as Record<string, unknown>)
          : { enabled: true, intervalHours: 36 }
      );
      setEconomyDraft(
        normalizeEconomyConfig(
          econSnap.exists() ? (econSnap.data() as Record<string, unknown>) : null
        )
      );
    } catch {
      setStatusMsg(t("webAdminLoadError", "An error occurred while reading some admin collections."));
    }
  }, [t]);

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
          <h1 className="folio-display text-2xl font-bold">
            {t("webAdminAccessRequiredTitle", "Admin Access Required")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webAdminAccessRequiredDesc",
              "Only accounts with admin permissions can access this page."
            )}
          </p>
          <Link href="/" className="folio-btn folio-btn-coral">
            {t("webBackToHome", "Back to Home")}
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
        t(
          "webFeedsRebuiltStatus",
          "Discover feed and writer username indexes refreshed ({count} stories).",
          { count: res.data?.totalPublished || 0 }
        )
      );
    } catch {
      setStatusMsg(t("webRebuildFeedsFailed", "Could not run rebuildDiscoveryFeedsNow."));
    } finally {
      setBusy(false);
    }
  };

  const triggerMigratePaidChapters = async () => {
    setBusy(true);
    setStatusMsg(t("webMigratingPaidChapters", "Moving paid chapters to the private vault..."));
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
        t(
          "webMigrationCompletedStatus",
          "Completed: {stories} Original stories scanned, {chapters} paid chapters moved to private vault.",
          { stories: totalStories, chapters: totalMoved }
        )
      );
    } catch {
      setStatusMsg(t("webMigratePaidFailed", "Could not run migratePaidChapterContent."));
    } finally {
      setBusy(false);
    }
  };

  const repairMissingAuthorUsernames = async () => {
    setBusy(true);
    setStatusMsg(t("webRepairingLinksStatus", "Repairing usernames and story URL links..."));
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
      setStatusMsg(
        t("webRepairedLinksCountStatus", "Repaired URL username field on {count} stories.", {
          count: fixedCount,
        })
      );
    } catch {
      setStatusMsg(t("webRepairFailedStatus", "Repair could not be completed."));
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
        senderName: t("webAdminSenderName", "Codex Management"),
        title: directNotifTitle.trim() || t("webSystemInfoTitle", "Codex Notification"),
        body: directNotifBody.trim(),
        type: "system",
        timestamp: serverTimestamp(),
        isRead: false,
        needsUnreadIncrement: true,
      });
      setStatusMsg(
        t("webDirectNotifSentToUser", "Notification sent to user {name}.", {
          name: directNotifUser.name,
        })
      );
      setDirectNotifUser(null);
      setDirectNotifBody("");
    } catch {
      setStatusMsg(t("webNotificationSendFailed", "Notification could not be sent."));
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
      setStatusMsg(t("webPioneerRankUpdated", "Pioneer rank updated."));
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
      setStatusMsg(
        t("webCoinsGrantedToUser", "Applied {amount} Coins to {name}'s account.", {
          amount: coinGiftAmount,
          name: String(coinModalUser.name || coinModalUser.id),
        })
      );
      setCoinModalUser(null);
      await loadAll();
    } finally {
      setBusy(false);
    }
  };

  const approveWithdrawal = async (w: DocRow) => {
    const transferRef = window.prompt(
      "Dekont / Transfer Referans No (opsiyonel):",
      ""
    );
    if (transferRef === null) return;
    setBusy(true);
    try {
      const fn = httpsCallable<
        { requestId: string; action: "approve"; transferRef?: string },
        { success: boolean }
      >(functions, "processWithdrawalRequest");
      await fn({
        requestId: w.id,
        action: "approve",
        ...(transferRef.trim() ? { transferRef: transferRef.trim() } : {}),
      });
      setStatusMsg(
        t("webWithdrawalApprovedPaid", "Withdrawal request approved and marked as paid.")
      );
      await loadAll();
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const rejectWithdrawal = async (id: string) => {
    const reason = window.prompt("Ret sebebi (opsiyonel):", "");
    if (reason === null) return;
    setBusy(true);
    try {
      const fn = httpsCallable<
        { requestId: string; action: "reject"; adminNote?: string },
        { success: boolean }
      >(functions, "processWithdrawalRequest");
      await fn({
        requestId: id,
        action: "reject",
        ...(reason.trim() ? { adminNote: reason.trim() } : {}),
      });
      setStatusMsg(t("webWithdrawalRejectedStatus", "Withdrawal request rejected."));
      await loadAll();
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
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
    const lang = String(qItem.language || "tr").toLowerCase();
    const todayStr = new Date().toISOString().slice(0, 10);
    const entry: Record<string, unknown> = {
      quote: String(qItem.quote || "").trim(),
      author: String(qItem.author || "Codex").trim(),
      ...(qItem.storyTitle ? { storyTitle: String(qItem.storyTitle).trim() } : {}),
      ...(qItem.storyId ? { storyId: String(qItem.storyId) } : {}),
      ...(qItem.coverUrl ? { coverUrl: String(qItem.coverUrl) } : {}),
      isActive: true,
      isPermanentPin: true,
      overrideDate: todayStr,
      updatedAt: serverTimestamp(),
    };
    await setDoc(
      doc(db, "app_config", "daily_quote"),
      {
        languages: {
          [lang]: entry,
        },
        ...(lang === "tr" ? entry : {}),
        updatedAt: serverTimestamp(),
      },
      { merge: true }
    );
    setStatusMsg(t("webDailyQuotePinnedStatus", "Quote pinned as Quote of the Day."));
  };

  const sendBulkNotification = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!notifMsg.trim()) return;
    setBusy(true);
    try {
      const fn = httpsCallable(functions, "sendBulkSystemNotification");
      const res = await fn({
        language: notifLang.trim().toLowerCase() === "all" ? "" : notifLang.trim().toLowerCase(),
        title: notifTitle.trim(),
        message: notifMsg.trim(),
      });
      const data = (res.data || {}) as Record<string, unknown>;
      const sentCount = Number(data.sent || 0);
      const pushCount = Number(data.withPushToken || 0);
      setNotifMsg("");
      setStatusMsg(
        `${t("webBulkNotificationSent", "Bulk system notification sent.")} (${t(
          "adminBulkNotifCounts",
          "{users} users • {tokens} push tokens",
          { users: sentCount, tokens: pushCount }
        )})`
      );
    } catch {
      setStatusMsg(t("webBulkNotificationFailed", "Notification function failed."));
    } finally {
      setBusy(false);
    }
  };

  const updateSmartNotifSettings = async (patch: Record<string, unknown>) => {
    setBusy(true);
    try {
      await setDoc(
        doc(db, "app_config", "smart_notifications"),
        { ...patch, updatedAt: serverTimestamp() },
        { merge: true }
      );
      setSmartNotifCfg((prev) => ({ ...prev, ...patch }));
      setStatusMsg(t("adminSmartSettingsSaved", "Smart notification settings saved."));
    } catch {
      setStatusMsg(
        t("adminSmartSettingsFailed", "Failed to update smart notification settings.")
      );
    } finally {
      setBusy(false);
    }
  };

  const runSelfPushDiagnostic = async () => {
    setBusy(true);
    setPushDiagMsg("");
    try {
      const fn = httpsCallable(functions, "sendTestPushNotification");
      const res = await fn({});
      const d = (res.data || {}) as Record<string, unknown>;
      const sent = Number(d.sent || 0);
      const tokenCount = Number(d.tokenCount || 0);
      const errs = Array.isArray(d.errors) ? d.errors : [];
      if (d.success === true && sent > 0) {
        const platformSuffix = d.devicePlatform ? ` (${String(d.devicePlatform)})` : "";
        setPushDiagMsg(
          `✅ ${t(
            "adminSmartTestPushSent",
            "Test push sent! ({sent}/{tokens} devices)",
            { sent, tokens: tokenCount }
          )}${platformSuffix}`
        );
      } else {
        const firstErr = errs[0] as Record<string, unknown> | undefined;
        const errDetail = firstErr
          ? `${String(firstErr.code || "")}: ${String(firstErr.message || "")}`
          : "";
        setPushDiagMsg(
          `⚠️ ${t(
            "adminSmartTestPushFailed",
            "Push delivery failed (tokens: {tokens}). {error}",
            { tokens: tokenCount, error: errDetail }
          )}`
        );
      }
    } catch (err) {
      setPushDiagMsg(
        `❌ ${t("adminSmartTestPushError", "Test push error: {error}", {
          error: String(err),
        })}`
      );
    } finally {
      setBusy(false);
    }
  };

  const triggerSmartWave = async (targetSelfOnly: boolean) => {
    setBusy(true);
    setPushDiagMsg("");
    try {
      const fn = httpsCallable(functions, "triggerSmartCuriosityCampaign");
      const res = await fn({ targetSelfOnly, force: targetSelfOnly });
      const d = (res.data || {}) as Record<string, unknown>;
      const sent = Number(d.sent || 0);
      const noToken = Number(d.skippedNoToken || 0);
      const quiet = Number(d.skippedQuietHours || 0);
      const cooldown = Number(d.skippedCooldown || 0);
      setPushDiagMsg(
        targetSelfOnly
          ? sent > 0
            ? `✅ ${t("adminSmartSelfStorySent", "Smart story notification sent to your device!")}`
            : `⚠️ ${t("adminSmartNoFcmToken", "Could not deliver (no FCM token: {noToken}).", { noToken })}`
          : `✅ ${t(
              "adminSmartWaveCompletedFull",
              "Smart wave completed: sent to {sent} users (quiet hours: {quiet}, cooldown: {cooldown}, no token: {noToken}).",
              { sent, quiet, cooldown, noToken }
            )}`
      );
      await loadAll();
    } catch (err) {
      setPushDiagMsg(
        `❌ ${t("adminSmartError", "Smart notification error: {error}", {
          error: String(err),
        })}`
      );
    } finally {
      setBusy(false);
    }
  };

  const totalRevenueTL = salesList.reduce((sum, s) => {
    const explicitTL = Number(s.priceTL || 0);
    if (explicitTL > 0) return sum + explicitTL;
    if (s.type === "coins") {
      return sum + Number(s.coinAmount || s.amount || 0) * economyDraft.baseCoinPriceTL;
    }
    return sum;
  }, 0);
  const pendingWithdrawals = withdrawals.filter((w) => w.status === "pending");
  const pendingReports = reportsList.filter((r) => {
    const st = String(r.status || "pending").toLowerCase();
    return st === "pending" || !st;
  });

  const tabs: Array<{
    id: AdminTab;
    label: string;
    icon: React.ComponentType<{ className?: string }>;
  }> = [
    { id: "dashboard", label: t("overview", "Overview"), icon: LayoutDashboard },
    { id: "stats", label: t("webAdminTabStats", "Analytics & Breakdown"), icon: BarChart3 },
    { id: "users", label: `${t("webAdminTabUsers", "Users")} (${usersList.length})`, icon: Users },
    { id: "sales", label: `${t("webAdminTabSales", "Sales")} (${salesList.length})`, icon: DollarSign },
    {
      id: "withdrawals",
      label: `${t("webAdminTabWithdrawals", "Withdrawals")} (${pendingWithdrawals.length})`,
      icon: Coins,
    },
    {
      id: "verifications",
      label: `${t("webAdminTabVerifications", "Verification")} (${verifUsers.length})`,
      icon: BadgeCheck,
    },
    {
      id: "subscriptions",
      label: `${t("webSubscriptionsTab", "Subscriptions")} (${subUsers.length})`,
      icon: Sparkles,
    },
    { id: "featured", label: t("webAdminTabFeatured", "Featured"), icon: Star },
    { id: "playlists", label: t("webAdminTabEditorPicks", "Editor Picks"), icon: Award },
    { id: "quotes", label: t("webAdminTabDailyQuote", "Quote of the Day"), icon: Quote },
    { id: "popups", label: t("webAdminTabAnnouncements", "Announcements & Popups"), icon: Megaphone },
    {
      id: "feedback",
      label: `${t("webAdminTabFeedbackSupport", "Notifications & Support")} (${feedbacks.length})`,
      icon: MessageSquareWarning,
    },
    {
      id: "reports",
      label: `${t("report", "Report")} (${pendingReports.length})`,
      icon: Flag,
    },
    { id: "store", label: t("coinStore", "Store"), icon: Coins },
    { id: "config", label: t("webAdminTabSystemConfig", "System & Sections"), icon: Settings2 },
  ];

  const filteredUsers = usersList.filter((u) => {
    if (userFilterMode === "pioneers") {
      const ji = Number(u.joinIndex || 0);
      if (!(ji > 0 && ji <= 1000) && u.isFounder !== true) return false;
    } else if (userFilterMode === "pinned") {
      if (u.joinIndexPinned !== true) return false;
    } else if (userFilterMode === "verified") {
      if (u.isVerified !== true) return false;
    } else if (userFilterMode === "premium") {
      if (!isActivePremiumUser(u)) return false;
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
    return [s.userName, s.userEmail, s.userId, s.productId, s.storyTitle, s.platform, s.type]
      .some((v) => String(v || "").toLowerCase().includes(q));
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
          <span className="folio-badge folio-badge-coral">
            {t("webAdminConsoleBadge", "ADMIN CONSOLE")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("adminPanel", "Codex Admin Panel")}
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
            <span>{t("webAdminRefreshDiscoveryBtn", "Refresh Discover Feed")}</span>
          </button>
          <button
            type="button"
            disabled={busy}
            onClick={repairMissingAuthorUsernames}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            <Wrench className="h-3.5 w-3.5 text-coral" />
            <span>{t("webAdminRepairLinksDataBtn", "Repair Links & Data")}</span>
          </button>
          <button
            type="button"
            disabled={busy}
            onClick={triggerMigratePaidChapters}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            <span>{t("webAdminMovePaidToVaultBtn", "Move Paid Chapters to Vault")}</span>
          </button>
          <button
            type="button"
            onClick={loadAll}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            {t("webAdminRefreshDataBtn", "Refresh Data")}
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
                  <div className="folio-mono text-xs text-ink-muted">
                    {t("webAdminTotalSalesUpper", "TOTAL SALES")}
                  </div>
                  <div className="folio-display text-2xl font-bold text-coral mt-1">
                    ₺{formatLocaleNumber(totalRevenueTL, locale)}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("withdrawals")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">
                    {t("webAdminPendingWithdrawalsUpper", "PENDING WITHDRAWALS")}
                  </div>
                  <div className="folio-display text-2xl font-bold mt-1">
                    {pendingWithdrawals.length}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("verifications")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">
                    {t("webAdminBadgeRequestsUpper", "BADGE REQUESTS")}
                  </div>
                  <div className="folio-display text-2xl font-bold mt-1">
                    {verifUsers.length + subUsers.length}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("feedback")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted">
                    {t("webAdminSupportMessagesUpper", "SUPPORT MESSAGES")}
                  </div>
                  <div className="folio-display text-2xl font-bold mt-1">
                    {feedbacks.length}
                  </div>
                </button>
                <button
                  type="button"
                  onClick={() => setTab("reports")}
                  className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                >
                  <div className="folio-mono text-xs text-ink-muted uppercase">
                    {t("report", "Report")}
                  </div>
                  <div className="folio-display text-2xl font-bold text-coral mt-1">
                    {pendingReports.length}
                  </div>
                </button>
              </div>

              {/* Quick Management Actions */}
              <div className="folio-bento p-6 space-y-4">
                <h2 className="folio-display text-lg font-bold">
                  {t("webAdminQuickActionsTitle", "Quick Admin Actions")}
                </h2>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <button
                    type="button"
                    onClick={() => setTab("feedback")}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <BellRing className="h-5 w-5 text-coral shrink-0" />
                    <div>
                      <div className="text-sm font-bold">
                        {t("webAdminSendBulkNotifCardTitle", "Send Bulk / Localized Notification")}
                      </div>
                      <div className="text-xs text-ink-muted">
                        {t(
                          "webAdminSendBulkNotifCardDesc",
                          "Deliver instant system announcements to readers and writers"
                        )}
                      </div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTab("featured")}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <Star className="h-5 w-5 text-petrol shrink-0" />
                    <div>
                      <div className="text-sm font-bold">
                        {t("webAdminFeaturedShowcaseTitle", "Featured Showcase")}
                      </div>
                      <div className="text-xs text-ink-muted">
                        {t("webAdminFeaturedShowcaseDesc", "Curate showcase stories by language")}
                      </div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={triggerRebuildFeeds}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <RefreshCw className="h-5 w-5 text-coral shrink-0" />
                    <div>
                      <div className="text-sm font-bold">
                        {t("webAdminSyncFeedsTitle", "Sync Discover Feed & Usernames")}
                      </div>
                      <div className="text-xs text-ink-muted">
                        {t("webAdminSyncFeedsDesc", "Re-index all stories and refresh cache")}
                      </div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTab("config")}
                    className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <Settings2 className="h-5 w-5 text-petrol shrink-0" />
                    <div>
                      <div className="text-sm font-bold">
                        {t("webAdminMaintenanceConfigTitle", "Maintenance Mode & Platform Settings")}
                      </div>
                      <div className="text-xs text-ink-muted">
                        {t("webAdminMaintenanceConfigDesc", "Home sections and system switches")}
                      </div>
                    </div>
                  </button>
                </div>
              </div>
            </div>
          )}

          {/* 2. ANALYTICS & STATS */}
          {tab === "stats" && (
            <div className="space-y-5">
              <div className="folio-bento p-3 flex flex-wrap gap-2">
                {[
                  { id: "overview", label: t("webAdminStatsOverview", "General Overview") },
                  { id: "stories", label: t("webAdminStatsPopularStories", "Popular Stories") },
                  { id: "users", label: t("webAdminStatsTopWriters", "Leading Writers") },
                  { id: "demographics", label: t("webAdminStatsGenreLangDist", "Genre & Language Distribution") },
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
                    {
                      label: t("webAdminRegisteredUsersSampleUpper", "REGISTERED USERS (FIRST 300)"),
                      val: usersList.length,
                    },
                    {
                      label: t("webAdminPublishedStoriesUpper", "PUBLISHED STORIES"),
                      val: storiesList.length,
                    },
                    {
                      label: t("webAdminTotalReadsUpper", "TOTAL READS"),
                      val: formatLocaleNumber(statsAnalytics.totalViews, locale),
                    },
                    {
                      label: t("webAdminTotalLikesUpper", "TOTAL LIKES"),
                      val: formatLocaleNumber(statsAnalytics.totalLikes, locale),
                    },
                    {
                      label: t("webAdminTotalCommentsUpper", "TOTAL COMMENTS"),
                      val: formatLocaleNumber(statsAnalytics.totalComments, locale),
                    },
                    {
                      label: t("webAdminActivePopupsQuotesUpper", "ACTIVE POPUPS / QUOTES"),
                      val: `${popups.length} / ${quotes.length}`,
                    },
                    {
                      label: t("discussions", "Discussions").toUpperCase(),
                      val: formatLocaleNumber(discussionsCount, locale),
                    },
                    {
                      label: t("codyTitle", "Cody's").toUpperCase(),
                      val: formatLocaleNumber(codysCount, locale),
                    },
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
                    <h2 className="folio-display text-lg font-bold">
                      {t("webSortMostRead", "Most Read")}
                    </h2>
                    <div className="divide-y divide-border-subtle">
                      {storiesList.slice(0, 15).map((s, i) => (
                        <div key={s.id} className="py-2 flex justify-between text-sm gap-2">
                          <Link href={`/story/${s.id}`} className="truncate hover:text-coral">
                            {i + 1}. {String(s.title || "")}
                          </Link>
                          <span className="folio-mono text-xs text-coral shrink-0">
                            {formatLocaleNumber(
                              Number((s.stats as Record<string, unknown>)?.views || 0),
                              locale
                            )}
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">
                      {t("webSortMostLiked", "Most Liked")}
                    </h2>
                    <div className="divide-y divide-border-subtle">
                      {statsAnalytics.topLikedStories.map((s, i) => (
                        <div key={s.id} className="py-2 flex justify-between text-sm gap-2">
                          <Link href={`/story/${s.id}`} className="truncate hover:text-coral">
                            {i + 1}. {String(s.title || "")}
                          </Link>
                          <span className="folio-mono text-xs text-petrol shrink-0">
                            {formatLocaleNumber(
                              Number((s.stats as Record<string, unknown>)?.likes || 0),
                              locale
                            )}{" "}
                            {t("likes", "likes").toLowerCase()}
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                </div>
              )}

              {statsView === "users" && (
                <div className="folio-bento p-6 space-y-3">
                  <h2 className="folio-display text-lg font-bold">
                    {t("webAdminMostFollowedWriters", "Most Followed Writers")}
                  </h2>
                  <div className="divide-y divide-border-subtle">
                    {statsAnalytics.topFollowedUsers.map((u, i) => (
                      <div key={u.id} className="py-2.5 flex justify-between items-center text-sm">
                        <Link href={`/user/${u.id}`} className="font-semibold hover:text-coral">
                          {i + 1}. {String(u.name || t("webUserDefault", "User"))}{" "}
                          {String(u.username || "")}
                        </Link>
                        <span className="folio-mono text-xs text-coral">
                          {formatLocaleNumber(Number(u.followerCount || 0), locale)}{" "}
                          {t("followers", "followers").toLowerCase()}
                        </span>
                      </div>
                    ))}
                  </div>
                </div>
              )}

              {statsView === "demographics" && (
                <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">
                      {t("webAdminPopularGenresTitle", "Most Popular Genres")}
                    </h2>
                    <div className="space-y-2">
                      {statsAnalytics.topCategories.map(([cat, count]) => (
                        <div key={cat} className="flex items-center justify-between text-sm">
                          <span>{getTranslatedCategory(cat, t)}</span>
                          <span className="folio-mono text-xs font-bold text-coral">
                            {t("webWorksCountShort", "{count} works", { count })}
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                  <div className="folio-bento p-6 space-y-3">
                    <h2 className="folio-display text-lg font-bold">
                      {t("webAdminContentLanguageDistTitle", "Content Language Distribution")}
                    </h2>
                    <div className="space-y-2">
                      {statsAnalytics.topLanguages.map(([lang, count]) => (
                        <div key={lang} className="flex items-center justify-between text-sm">
                          <span className="uppercase font-mono">{lang}</span>
                          <span className="folio-mono text-xs font-bold text-petrol">
                            {t("webWorksCountShort", "{count} works", { count })}
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                </div>
              )}
            </div>
          )}

          {/* 3. USERS MANAGEMENT */}
          {tab === "users" && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap gap-2">
                {[
                  { id: "all", label: t("all", "All") },
                  { id: "pioneers", label: t("webAdminFilterPioneers", "Pioneers (#1-1000)") },
                  { id: "pinned", label: t("webAdminFilterPinned", "Pinned") },
                  { id: "verified", label: t("webAdminFilterVerified", "Verified") },
                  { id: "premium", label: t("codexPremium1", "Codex Premium") },
                  { id: "admins", label: t("webAdminFilterAdmins", "Admins") },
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
                  placeholder={t(
                    "webAdminFilterUsersPlaceholder",
                    "Filter by name, username, email, or UID..."
                  )}
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
                />
              </div>

              <div className="divide-y divide-border-subtle max-h-[620px] overflow-y-auto">
                {filteredUsers.slice(0, 100).map((u) => (
                  <div key={u.id} className="py-3.5 flex flex-wrap items-center justify-between gap-3 text-sm">
                    <div className="min-w-0 space-y-0.5">
                      <div className="flex items-center gap-1.5 flex-wrap">
                        <Link href={`/user/${u.id}`} className="font-bold hover:text-coral">
                          {String(u.name || t("webUserDefault", "User"))}
                        </Link>
                        <UserBadges
                          isVerified={u.isVerified === true}
                          isFounder={u.isFounder === true}
                          joinIndex={typeof u.joinIndex === "number" ? u.joinIndex : undefined}
                          isPremium={u.isPremium === true}
                          premiumExpiryDate={u.premiumExpiryDate}
                          size="xs"
                          t={t}
                        />
                        {u.isBanned === true && (
                          <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-[var(--status-danger)] text-white">
                            {t("webAdminBannedUpper", "BANNED")}
                          </span>
                        )}
                      </div>
                      <div className="folio-mono text-xs text-ink-muted">
                        {String(u.username || "")} · {t("coin", "Coin")}: {Number(u.codexCoins || 0)}
                        {u.joinIndex ? ` · #${Number(u.joinIndex)}` : ""}
                        {u.joinIndexPinned ? ` (${t("webPinnedLabel", "Pinned")})` : ""} ·{" "}
                        {String(u.role || "user")}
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
                        title={t("webAdminPioneerRankTitle", "Pioneer Rank (joinIndex)")}
                      >
                        <Hash className="h-3 w-3" /> {t("webAdminRankBtn", "Rank")}
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          setCoinModalUser(u);
                          setCoinGiftAmount(50);
                        }}
                        className="folio-badge hover:border-coral cursor-pointer inline-flex items-center gap-1"
                        title={t("webAdminAddRemoveCoinsTitle", "Add / Remove Coins")}
                      >
                        <Coins className="h-3 w-3 text-coral" /> {t("coin", "Coin")}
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
                        title={t("webAdminSendNotificationBtn", "Send Notification")}
                      >
                        <Send className="h-3 w-3" /> {t("webAdminNotifyShortBtn", "Notify")}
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
                        {u.isVerified
                          ? t("webAdminRemoveVerifyBtn", "Unverify")
                          : t("webAdminVerifyBadgeBtn", "Verify")}
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          const currentlyActive = isActivePremiumUser(u);
                          const nextPremium = !currentlyActive;
                          const expiryDate = nextPremium
                            ? new Date(Date.now() + 30 * 24 * 60 * 60 * 1000)
                            : null;
                          await updateDoc(doc(db, "users", u.id), {
                            isPremium: nextPremium,
                            premiumExpiryDate: expiryDate,
                          });
                          await setDoc(
                            doc(db, "user_stats", u.id),
                            { isPremium: nextPremium, premiumExpiryDate: expiryDate },
                            { merge: true }
                          ).catch(() => {});
                          await loadAll();
                        }}
                        className={`folio-badge cursor-pointer inline-flex items-center gap-1 ${
                          isActivePremiumUser(u)
                            ? "border-violet-500/50 bg-violet-500/15 text-violet-600 dark:text-violet-300"
                            : "hover:border-violet-500"
                        }`}
                        title={
                          isActivePremiumUser(u)
                            ? t("webAdminDeactivateBtn", "Deactivate")
                            : `${t("codexPremium1", "Codex Premium")} (+30d)`
                        }
                      >
                        <Crown className="h-3 w-3" />
                        <span>
                          {isActivePremiumUser(u)
                            ? `${t("codexPremium1", "Codex Premium")} ✓`
                            : t("codexPremium1", "Codex Premium")}
                        </span>
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          const isCurrentlyAdmin = u.role === "admin" || u.isAdmin === true;
                          const nextRole = isCurrentlyAdmin ? "user" : "admin";
                          await updateDoc(doc(db, "users", u.id), {
                            role: nextRole,
                            isAdmin: nextRole === "admin",
                          });
                          await loadAll();
                        }}
                        className="folio-badge hover:border-coral cursor-pointer"
                      >
                        {u.role === "admin" || u.isAdmin === true
                          ? t("webAdminRemoveAdminBtn", "Remove Admin")
                          : t("webAdminMakeAdminBtn", "Make Admin")}
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          const nextBan = u.isBanned !== true;
                          await updateDoc(doc(db, "users", u.id), { isBanned: nextBan });
                          await loadAll();
                        }}
                        className="text-amber-500 hover:opacity-80 cursor-pointer p-1"
                        title={
                          u.isBanned
                            ? t("webAdminUnbanUserTitle", "Lift Ban")
                            : t("webAdminSuspendAccountTitle", "Suspend Account")
                        }
                      >
                        <Ban className="h-4 w-4" />
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          if (
                            !confirm(
                              t("webAdminDeleteUserConfirm", "Permanently delete user data?")
                            )
                          )
                            return;
                          await deleteDoc(doc(db, "users", u.id));
                          await loadAll();
                        }}
                        className="text-[var(--status-danger)] cursor-pointer p-1"
                        title={t("webAdminDeleteUserTitle", "Delete User")}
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
                  {t("webAdminSalesRecordsTitle", "Sales Records")} ({filteredSales.length})
                </h2>
                <span className="folio-mono text-sm font-bold text-coral">
                  {t("webTotalLabel", "Total")}: ₺{formatLocaleNumber(totalRevenueTL, locale)}
                </span>
              </div>
              <input
                type="search"
                value={salesFilter}
                onChange={(e) => setSalesFilter(e.target.value)}
                placeholder={t("webAdminSearchBuyerPlaceholder", "Search buyer name or email...")}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
              <div className="divide-y divide-border-subtle">
                {filteredSales.length === 0 ? (
                  <p className="text-sm text-ink-muted py-4">
                    {t("webNoRecordsFound", "No records found.")}
                  </p>
                ) : (
                  filteredSales.map((s) => {
                    const coins = Number(s.coinAmount || s.amount || s.price || 0);
                    const priceTL = Number(s.priceTL || 0);
                    const platform = String(s.platform || "").toUpperCase();
                    const typeLabel =
                      s.type === "full_purchase"
                        ? t("story", "Story")
                        : platform || t("coin", "Coin");
                    return (
                      <div key={s.id} className="py-3 flex justify-between text-sm gap-2">
                        <div>
                          <div className="font-semibold">
                            {String(s.storyTitle || s.userName || s.productId || s.userId || s.id)}
                          </div>
                          <div className="folio-mono text-xs text-ink-muted">
                            {typeLabel} · {String(s.userEmail || s.userId || "")}
                          </div>
                        </div>
                        <div className="text-right">
                          {priceTL > 0 && (
                            <div className="folio-mono text-coral font-bold">
                              +{priceTL} {String(s.currencyCode || "TL")}
                            </div>
                          )}
                          <strong className="folio-mono text-xs text-ink-secondary">
                            {coins} {t("coin", "coin").toLowerCase()}
                          </strong>
                        </div>
                      </div>
                    );
                  })
                )}
              </div>
            </div>
          )}

          {/* 5. WITHDRAWALS */}
          {tab === "withdrawals" && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminWithdrawalRequestsTitle", "Withdrawal Requests")}
                </h2>
                <div className="flex gap-1.5">
                  {[
                    { id: "all", label: t("all", "All") },
                    { id: "pending", label: t("webStatusPending", "Pending") },
                    { id: "paid", label: t("webStatusPaid", "Paid") },
                    { id: "rejected", label: t("webStatusRejected", "Rejected") },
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
                <p className="text-sm text-ink-muted">
                  {t("webAdminNoWithdrawalsForFilter", "No withdrawal requests for this filter.")}
                </p>
              ) : (
                filteredWithdrawals.map((w) => {
                  const wStatus = String(w.status || "pending");
                  const wStatusText =
                    wStatus === "paid"
                      ? t("webStatusPaid", "Paid")
                      : wStatus === "approved"
                        ? t("webStatusApproved", "Approved")
                        : wStatus === "rejected"
                          ? t("webStatusRejected", "Rejected")
                          : wStatus === "cancelled"
                            ? t("cancel", "Cancelled")
                            : t("webStatusPending", "Pending");
                  return (
                    <div key={w.id} className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3">
                      <div className="text-sm space-y-0.5">
                        <div className="flex items-center gap-2">
                          <strong>{String(w.fullName || "")}</strong>
                          {w.verifiedIban === true && (
                            <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-emerald-500/15 text-emerald-600">
                              {t("webAdminMod97VerifiedUpper", "MOD-97 VERIFIED")}
                            </span>
                          )}
                        </div>
                        <div className="folio-mono text-xs">{String(w.iban || w.paymentInfo || "")}</div>
                        <div className="folio-mono text-xs text-ink-muted">
                          {Number(w.amount || 0)} {String(w.currency || "TL")} ·{" "}
                          {t("webStatusLabel", "Status")}: {wStatusText}
                        </div>
                        {Boolean(w.transferRef) && (
                          <div className="folio-mono text-[11px] text-[var(--status-success)]">
                            Ref: {String(w.transferRef)}
                          </div>
                        )}
                        {Boolean(w.rejectionReason) && (
                          <div className="text-[11px] text-[var(--status-danger)]">
                            {String(w.rejectionReason)}
                          </div>
                        )}
                      </div>
                      {w.status === "pending" && (
                        <div className="flex gap-2">
                          <button
                            type="button"
                            onClick={() => approveWithdrawal(w)}
                            className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                          >
                            <Check className="h-3.5 w-3.5" /> {t("approve", "Approve")}
                          </button>
                          <button
                            type="button"
                            onClick={() => rejectWithdrawal(w.id)}
                            className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                          >
                            <X className="h-3.5 w-3.5" /> {t("reject", "Reject")}
                          </button>
                        </div>
                      )}
                    </div>
                  );
                })
              )}
            </div>
          )}

          {/* 6. VERIFICATIONS */}
          {tab === "verifications" && (
            <div className="folio-bento p-6 space-y-3">
              <h2 className="folio-display text-xl font-bold">
                {t("webAdminVerifiedAppsTitle", "Verified Writer Applications")}
              </h2>
              {verifUsers.length === 0 ? (
                <p className="text-sm text-ink-muted">
                  {t("webAdminNoPendingApps", "No pending applications.")}
                </p>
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
                        <Send className="h-3.5 w-3.5" /> {t("webAdminMessageBtn", "Message")}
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
                        {t("webAdminApproveVerifyBtn", "Approve Verification")}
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
                        {t("reject", "Reject")}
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
              <h2 className="folio-display text-xl font-bold">
                {t("webAdminSubAppsTitle", "Writer Subscription Applications")}
              </h2>
              {subUsers.length === 0 ? (
                <p className="text-sm text-ink-muted">
                  {t("webAdminNoPendingApps", "No pending applications.")}
                </p>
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
                          await setDoc(
                            doc(db, "user_stats", u.id),
                            { isSubscribedAuthor: true, subscriptionRequested: false },
                            { merge: true }
                          ).catch(() => {});
                          await loadAll();
                        }}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                      >
                        {t("approve", "Approve")}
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
                        {t("reject", "Reject")}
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
                  {t("webAdminFeaturedShowcaseHeading", "Featured Showcase ({lang} · {count} works)", {
                    lang: featuredLang.toUpperCase(),
                    count: currentFeaturedIds.length,
                  })}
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
                  placeholder={t(
                    "webAdminSearchTitleOrAuthorPlaceholder",
                    "Search story title or author..."
                  )}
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
                        {active
                          ? t("webAdminInShowcaseRemoveBtn", "Featured (Remove)")
                          : t("webAdminAddToShowcaseBtn", "Add to Showcase")}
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
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminEditorPicksTitle", "Editor's Pick Collections")}
                </h2>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
                  <input
                    type="text"
                    value={plTitle}
                    onChange={(e) => setPlTitle(e.target.value)}
                    placeholder={t("webAdminPlaylistTitlePlaceholder", "Collection Title")}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <input
                    type="text"
                    value={plDesc}
                    onChange={(e) => setPlDesc(e.target.value)}
                    placeholder={t("description", "Description")}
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
                    <Plus className="h-3.5 w-3.5" /> {t("webAdminAddPickBtn", "Add Pick")}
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
                            {t("webListStoriesVisibilityCount", "{count} stories · {visibility}", {
                              count: storyCount,
                              visibility: active
                                ? t("webPublishedLabel", "Published")
                                : t("webInactiveLabel", "Inactive"),
                            })}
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
                            <BookOpen className="h-3.5 w-3.5 text-coral" />{" "}
                            {t("webAdminManageStoriesBtn", "Manage Stories")}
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
                            {active
                              ? t("webAdminMakeInactiveBtn", "Set Inactive")
                              : t("webAdminMakeActiveBtn", "Set Active")}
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
                      {t("webAdminAddRemovePickStories", "Add / Remove Stories")}:{" "}
                      {String(activeEditingPlaylist.title || "")}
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
                    placeholder={t("webAdminSearchStoryTitlePlaceholder", "Search story title...")}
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
                              {inPl ? t("webRemoveBtn", "Remove") : t("add", "Add")}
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
              <h2 className="folio-display text-xl font-bold">
                {t("webAdminDailyQuotesTitle", "Quotes of the Day")}
              </h2>
              <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
                <input
                  type="text"
                  value={quoteText}
                  onChange={(e) => setQuoteText(e.target.value)}
                  placeholder={t("webAdminQuoteTextPlaceholder", "Quote text...")}
                  className="sm:col-span-2 h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <input
                  type="text"
                  value={quoteAuthor}
                  onChange={(e) => setQuoteAuthor(e.target.value)}
                  placeholder={t("webAdminQuoteAuthorPlaceholder", "Author / Source...")}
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
                    {t("add", "Add")}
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
                        title={t("webAdminPinQuoteTooltip", "Pin as homepage Quote of the Day")}
                      >
                        <Pin className="h-3.5 w-3.5 text-coral" /> {t("webAdminPinBtn", "Pin")}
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
              <h2 className="folio-display text-xl font-bold">
                {t("webAdminPopupsHeading", "Platform Announcements & Popups")}
              </h2>
              <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
                <input
                  type="text"
                  value={popupTitle}
                  onChange={(e) => setPopupTitle(e.target.value)}
                  placeholder={t("webFieldTitle", "Title")}
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <input
                  type="text"
                  value={popupMsg}
                  onChange={(e) => setPopupMsg(e.target.value)}
                  placeholder={t("webAdminPopupMessagePlaceholder", "Announcement message")}
                  className="sm:col-span-2 h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <div className="flex gap-2">
                  <select
                    value={popupType}
                    onChange={(e) => setPopupType(e.target.value as typeof popupType)}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
                  >
                    <option value="info">{t("webTypeInfo", "Info")}</option>
                    <option value="warning">{t("webTypeWarning", "Warning")}</option>
                    <option value="promo">{t("webTypeAnnouncement", "Announcement")}</option>
                  </select>
                  <select
                    value={popupLang}
                    onChange={(e) => setPopupLang(e.target.value)}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
                  >
                    <option value="all">{t("all", "All")}</option>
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
                {t("webAdminPublishAnnouncementBtn", "Publish Announcement")}
              </button>

              <div className="divide-y divide-border-subtle">
                {popups.map((p) => {
                  const active = p.isActive !== false;
                  const pType = String(p.announcementType || "info");
                  const pTypeLabel =
                    pType === "warning"
                      ? t("webTypeWarning", "Warning")
                      : pType === "promo"
                        ? t("webTypeAnnouncement", "Announcement")
                        : t("webTypeInfo", "Info");
                  return (
                    <div key={p.id} className="py-3 flex flex-wrap justify-between items-center gap-3 text-sm">
                      <div>
                        <strong>{String(p.title || "")}</strong> —{" "}
                        <span className="text-ink-secondary">{String(p.message || "")}</span>
                        <div className="folio-mono text-[11px] text-ink-muted">
                          {pTypeLabel} · {t("webAdminTargetLabel", "Target")}:{" "}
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
                          {active
                            ? t("webAdminDeactivateBtn", "Deactivate")
                            : t("webAdminActivateBtn", "Activate")}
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
              <div className="folio-bento p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <div className="flex items-center gap-2">
                    <Sparkles className="h-5 w-5 text-coral" />
                    <div>
                      <h2 className="folio-display text-lg font-bold">
                        {t(
                          "adminSmartPushTitleAuto",
                          "Smart Curiosity Notification System (Multilingual • Auto)"
                        )}
                      </h2>
                      <p className="text-xs text-ink-muted">
                        {t(
                          "adminSmartPushWebDesc",
                          "Every 3 hours, sends new and rising stories in each user's own language with cover images between local 11:00–22:59."
                        )}
                      </p>
                    </div>
                  </div>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() =>
                      updateSmartNotifSettings({
                        enabled: smartNotifCfg.enabled === false,
                      })
                    }
                    className={`folio-badge cursor-pointer ${
                      smartNotifCfg.enabled !== false ? "folio-badge-coral" : ""
                    }`}
                  >
                    {smartNotifCfg.enabled !== false
                      ? t("adminActiveUpper", "ACTIVE")
                      : t("adminInactiveUpper", "INACTIVE")}
                  </button>
                </div>

                <div className="flex flex-wrap items-center gap-2 text-xs">
                  <span className="text-ink-muted font-semibold">
                    {t("adminSmartIntervalLabel", "Delivery Interval:")}
                  </span>
                  {[24, 36, 48, 72].map((hrs) => (
                    <button
                      key={hrs}
                      type="button"
                      disabled={busy}
                      onClick={() => updateSmartNotifSettings({ intervalHours: hrs })}
                      className={`folio-badge cursor-pointer ${
                        Number(smartNotifCfg.intervalHours ?? 36) === hrs
                          ? "folio-badge-coral"
                          : ""
                      }`}
                    >
                      {t("adminSmartHoursUnit", "{hours} Hours", { hours: hrs })}
                    </button>
                  ))}
                  <span className="ml-auto folio-mono text-[11px] text-ink-muted">
                    {t(
                      "adminSmartStatsLine",
                      "Last Wave: {last} • Total: {total} • No Token: {noToken}",
                      {
                        last: Number(smartNotifCfg.lastSentCount || 0),
                        total: Number(smartNotifCfg.totalSentAllTime || 0),
                        noToken: Number(smartNotifCfg.lastSkippedNoToken || 0),
                      }
                    )}
                  </span>
                </div>

                <div className="flex flex-wrap gap-2">
                  <button
                    type="button"
                    disabled={busy}
                    onClick={runSelfPushDiagnostic}
                    className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs cursor-pointer"
                  >
                    {t("adminSmartTestPushDiagBtn", "Send Test Push to Me (Diagnostic)")}
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => triggerSmartWave(true)}
                    className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs cursor-pointer"
                  >
                    {t("adminSmartStoryTestSelfBtn", "Send Smart Story Test to Me")}
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => triggerSmartWave(false)}
                    className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs cursor-pointer"
                  >
                    {t("adminSmartLaunchWaveAllBtn", "Launch Smart Wave to All Users")}
                  </button>
                </div>

                {pushDiagMsg && (
                  <div className="rounded-[12px] border border-border-subtle bg-canvas px-3.5 py-2.5 text-xs font-medium text-ink-primary">
                    {pushDiagMsg}
                  </div>
                )}
              </div>

              <form onSubmit={sendBulkNotification} className="folio-bento p-6 space-y-3">
                <div className="flex items-center gap-2">
                  <BellRing className="h-5 w-5 text-coral" />
                  <h2 className="folio-display text-lg font-bold">
                    {t("webAdminBulkSystemNotifHeading", "Send Bulk System Notification")}
                  </h2>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
                  <input
                    type="text"
                    value={notifTitle}
                    onChange={(e) => setNotifTitle(e.target.value)}
                    placeholder={t("webFieldTitle", "Title")}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <input
                    type="text"
                    value={notifLang}
                    onChange={(e) => setNotifLang(e.target.value)}
                    placeholder={t("webAdminLangCodePlaceholder", "Language (tr, en, all...)")}
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <button type="submit" disabled={busy} className="folio-btn folio-btn-coral h-10 !text-xs">
                    {t("webAdminSendBulkBtn", "Send Bulk Notification")}
                  </button>
                </div>
                <div className="flex flex-wrap items-center gap-1.5">
                  {["all", "tr", "en", "de", "fr", "es", "ar", "ru"].map((code) => (
                    <button
                      key={code}
                      type="button"
                      onClick={() => setNotifLang(code)}
                      className={`folio-badge cursor-pointer ${
                        notifLang.toLowerCase() === code ? "folio-badge-coral" : ""
                      }`}
                    >
                      {code.toUpperCase()}
                    </button>
                  ))}
                </div>
                <textarea
                  rows={2}
                  value={notifMsg}
                  onChange={(e) => setNotifMsg(e.target.value)}
                  placeholder={t(
                    "webAdminBulkMsgPlaceholder",
                    "Notification message to deliver to all target users..."
                  )}
                  className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-xs"
                />
              </form>

              <div className="folio-bento p-6 space-y-3">
                <h2 className="folio-display text-lg font-bold">
                  {t("webAdminUserFeedbackTitle", "User Feedback")}
                </h2>
                {feedbacks.length === 0 ? (
                  <p className="text-sm text-ink-muted">
                    {t("webAdminNoFeedbackMessages", "No feedback messages.")}
                  </p>
                ) : (
                  feedbacks.map((f) => (
                    <div key={f.id} className="folio-bento-elevated p-4 space-y-2 text-sm">
                      <div className="flex justify-between">
                        <strong>
                          {String(f.userName || f.userId || t("webUserDefault", "User"))}
                        </strong>
                        <button
                          type="button"
                          onClick={async () => {
                            await deleteDoc(doc(db, "user_feedback", f.id));
                            await loadAll();
                          }}
                          className="text-[var(--status-danger)] text-xs cursor-pointer"
                        >
                          {t("delete", "Delete")}
                        </button>
                      </div>
                      <p className="text-ink-secondary">{String(f.message || "")}</p>
                      {typeof f.reply === "string" && f.reply.trim() && (
                        <p className="text-xs text-coral">
                          {t("webAdminReplyGivenPrefix", "Reply sent")}: {f.reply}
                        </p>
                      )}
                      <div className="flex gap-2">
                        <input
                          type="text"
                          value={replyDrafts[f.id] || ""}
                          onChange={(e) =>
                            setReplyDrafts((prev) => ({ ...prev, [f.id]: e.target.value }))
                          }
                          placeholder={t("webWriteReplyPlaceholder", "Write a reply...")}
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
                                  senderName: t("webCodexSupportSender", "Codex Support"),
                                  title: t(
                                    "webSupportRequestRepliedTitle",
                                    "Your support request has been answered"
                                  ),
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
                          {t("webReplyAndNotifyBtn", "Reply & Notify")}
                        </button>
                      </div>
                    </div>
                  ))
                )}
              </div>
            </div>
          )}

          {/* 12b. REPORTS MODERATION */}
          {tab === "reports" && (
            <div className="folio-bento p-6 space-y-5">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">
                  {t("report", "Report")} ({pendingReports.length} / {reportsList.length})
                </h2>
                <div className="flex items-center gap-2">
                  <button
                    type="button"
                    onClick={() => setReportFilter("pending")}
                    className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer ${
                      reportFilter === "pending" ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {t("webStatusPending", "Pending")} ({pendingReports.length})
                  </button>
                  <button
                    type="button"
                    onClick={() => setReportFilter("all")}
                    className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer ${
                      reportFilter === "all" ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {t("all", "All")} ({reportsList.length})
                  </button>
                </div>
              </div>

              {(reportFilter === "pending" ? pendingReports : reportsList).length === 0 ? (
                <p className="text-sm text-ink-muted py-6 text-center">
                  {t("noRecordFound", "No records found.")}
                </p>
              ) : (
                <div className="space-y-3">
                  {(reportFilter === "pending" ? pendingReports : reportsList).map((rep) => {
                    const st = String(rep.status || "pending");
                    const isPending = st.toLowerCase() === "pending" || !st;
                    const targetType = String(rep.targetType || rep.type || "content");
                    const targetId = String(
                      rep.targetId || rep.postId || rep.reportedUserId || rep.storyId || ""
                    );
                    const reporterId = String(rep.reporterId || rep.userId || "");
                    const reason = String(rep.reason || rep.details || "");
                    return (
                      <div
                        key={rep.id}
                        className="rounded-[14px] border border-border-subtle bg-canvas p-4 space-y-2.5"
                      >
                        <div className="flex flex-wrap items-center justify-between gap-2">
                          <span
                            className={`folio-badge !text-[10px] uppercase ${
                              isPending ? "folio-badge-coral" : "folio-badge-petrol"
                            }`}
                          >
                            {targetType} · {isPending ? t("webStatusPending", "Pending") : st}
                          </span>
                          <span className="folio-mono text-[11px] text-ink-muted">
                            {t("webAdminTargetLabel", "Target")}: {targetId || "-"}
                          </span>
                        </div>
                        {reason && <p className="text-sm font-semibold">{reason}</p>}
                        <div className="folio-mono text-[11px] text-ink-muted">
                          {t("user", "User")}: {reporterId || "-"}
                        </div>
                        <div className="flex flex-wrap items-center gap-2 pt-1">
                          {isPending && (
                            <>
                              <button
                                type="button"
                                onClick={async () => {
                                  await updateDoc(doc(db, "reports", rep.id), {
                                    status: "resolved",
                                    reviewedAt: serverTimestamp(),
                                  });
                                  await loadAll();
                                }}
                                className="folio-btn folio-btn-coral !py-1 !px-3 !text-xs cursor-pointer"
                              >
                                {t("webStatusApproved", "Approved")}
                              </button>
                              <button
                                type="button"
                                onClick={async () => {
                                  await updateDoc(doc(db, "reports", rep.id), {
                                    status: "dismissed",
                                    reviewedAt: serverTimestamp(),
                                  });
                                  await loadAll();
                                }}
                                className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs cursor-pointer"
                              >
                                {t("dismiss", "Dismiss")}
                              </button>
                            </>
                          )}
                          <button
                            type="button"
                            onClick={async () => {
                              await deleteDoc(doc(db, "reports", rep.id));
                              await loadAll();
                            }}
                            className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs !text-[var(--status-danger)] cursor-pointer"
                          >
                            {t("delete", "Delete")}
                          </button>
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          )}

          {/* 13. COIN STORE PACKAGES */}
          {tab === "store" && <AdminStoreTab onStatus={setStatusMsg} />}

          {/* 14. CONFIG & HOME SECTIONS */}
          {tab === "config" && (
            <div className="space-y-6">
              <div className="folio-bento p-6 space-y-5">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminPlatformGeneralSettings", "Platform General Settings")}
                </h2>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-sm font-semibold">
                  {[
                    {
                      key: "maintenanceMode",
                      label: t("webAdminConfigMaintenanceMode", "Maintenance Mode (Restrict Access)"),
                    },
                    {
                      key: "adsEnabled",
                      label: t("webAdminConfigAdsEnabled", "Ad Slots Active"),
                    },
                    {
                      key: "isAppleAuthEnabled",
                      label: t("appleSignInAdminTitle", "Apple Sign-In Active"),
                    },
                  ].map((item) => {
                    const defaultOn = item.key === "adsEnabled";
                    const val =
                      generalCfg[item.key] === undefined
                        ? defaultOn
                        : generalCfg[item.key] === true;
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
                    placeholder={t("webAdminMaintenanceMsgPlaceholder", "Maintenance mode message...")}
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
                      setStatusMsg(t("webAdminMaintenanceMsgSaved", "Maintenance message saved."));
                    }}
                    className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                  >
                    {t("webAdminSaveMaintenanceMsgBtn", "Save Maintenance Message")}
                  </button>
                </div>

                <div className="border-t border-border-subtle pt-4 space-y-3">
                  <h3 className="text-sm font-bold">
                    {t("ozelSponsorBannerAyarlari", "Custom Sponsor Banner (Web)")}
                  </h3>
                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                    <input
                      type="text"
                      value={adBannerTitleDraft}
                      onChange={(e) => setAdBannerTitleDraft(e.target.value)}
                      placeholder={t("bannerBaslik", "Banner Title")}
                      className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    />
                    <input
                      type="text"
                      value={adBannerDescDraft}
                      onChange={(e) => setAdBannerDescDraft(e.target.value)}
                      placeholder={t("bannerAciklama", "Banner Description")}
                      className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    />
                    <input
                      type="url"
                      value={adBannerImgDraft}
                      onChange={(e) => setAdBannerImgDraft(e.target.value)}
                      placeholder={t("bannerGorselUrl", "Banner Image URL (https://...)")}
                      className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    />
                    <input
                      type="url"
                      value={adBannerTargetDraft}
                      onChange={(e) => setAdBannerTargetDraft(e.target.value)}
                      placeholder={t("bannerHedefBaglanti", "Banner Target URL (https://...)")}
                      className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    />
                  </div>
                  <button
                    type="button"
                    onClick={async () => {
                      await setDoc(
                        doc(db, "app_config", "general"),
                        {
                          adBannerTitle: adBannerTitleDraft.trim(),
                          adBannerDescription: adBannerDescDraft.trim(),
                          adBannerImageUrl: adBannerImgDraft.trim(),
                          adBannerTargetUrl: adBannerTargetDraft.trim(),
                        },
                        { merge: true }
                      );
                      setStatusMsg(t("ayarlarBasariylaKaydedildi", "Banner settings saved."));
                    }}
                    className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                  >
                    {t("reklamAyarlariniKaydet", "Save Sponsor Banner")}
                  </button>
                </div>
              </div>

              <div className="folio-bento p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <div>
                    <h2 className="folio-display text-xl font-bold">
                      {t("adminEconTitle", "Codex Coin Economy & Profit Protection")}
                    </h2>
                    <p className="text-xs text-ink-muted">
                      {t(
                        "adminEconDescLine",
                        "1 Coin = {coinTL} ₺ / ${coinUSD} • Author 1 Earned Coin = {payTL} ₺ / ${payUSD} • Worst-case net profit margin (20% VAT + 30% Store fee + cheapest pack):",
                        {
                          coinTL: economyDraft.baseCoinPriceTL.toFixed(2),
                          coinUSD: economyDraft.baseCoinPriceUSD.toFixed(3),
                          payTL: economyDraft.coinPayoutTL.toFixed(2),
                          payUSD: economyDraft.coinPayoutUSD.toFixed(3),
                        }
                      )}
                    </p>
                  </div>
                  {(() => {
                    const margin = computeWorstCaseMarginPctTR(economyDraft);
                    const safe = margin > 5;
                    return (
                      <span
                        className={`folio-badge ${
                          safe
                            ? "border-emerald-500/40 bg-emerald-500/15 text-emerald-600 dark:text-emerald-300"
                            : "border-red-500/40 bg-red-500/15 text-red-600 dark:text-red-300"
                        }`}
                      >
                        {safe
                          ? t("adminEconSafeMargin", "LOSS IMPOSSIBLE (+{margin}%)", { margin })
                          : t("adminEconRiskMargin", "LOSS RISK ({margin}%)", { margin })}
                      </span>
                    );
                  })()}
                </div>

                <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 text-xs">
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconOneEarnedCoinTL", "1 Earned Coin (₺)")}
                    </span>
                    <input
                      type="number"
                      step="0.05"
                      value={economyDraft.coinPayoutTL}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          coinPayoutTL: Number(e.target.value) || 0,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconOneEarnedCoinUSD", "1 Earned Coin ($)")}
                    </span>
                    <input
                      type="number"
                      step="0.005"
                      value={economyDraft.coinPayoutUSD}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          coinPayoutUSD: Number(e.target.value) || 0,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconAuthorSharePct", "Author Share (%)")}
                    </span>
                    <input
                      type="number"
                      step="5"
                      value={Math.round(economyDraft.authorShare * 100)}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          authorShare: (Number(e.target.value) || 70) / 100,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconBonusSharePct", "Bonus Coin Share (%)")}
                    </span>
                    <input
                      type="number"
                      step="5"
                      value={Math.round(economyDraft.bonusAuthorShare * 100)}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          bonusAuthorShare: (Number(e.target.value) || 0) / 100,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMinWithdrawTL", "Min. Withdrawal (₺)")}
                    </span>
                    <input
                      type="number"
                      step="50"
                      value={economyDraft.minWithdrawTL}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          minWithdrawTL: Number(e.target.value) || 200,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMinWithdrawUSD", "Min. Withdrawal ($)")}
                    </span>
                    <input
                      type="number"
                      step="5"
                      value={economyDraft.minWithdrawUSD}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          minWithdrawUSD: Number(e.target.value) || 25,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMinChapterCoins", "Min. Chapter (Coins)")}
                    </span>
                    <input
                      type="number"
                      value={economyDraft.minChapterPrice}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          minChapterPrice: Number(e.target.value) || 1,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMaxChapterCoins", "Max. Chapter (Coins)")}
                    </span>
                    <input
                      type="number"
                      value={economyDraft.maxChapterPrice}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          maxChapterPrice: Number(e.target.value) || 100,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMinWriterSubCoins", "Min. Writer Sub (Coins)")}
                    </span>
                    <input
                      type="number"
                      value={economyDraft.minWriterSubCoins}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          minWriterSubCoins: Number(e.target.value) || 5,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMaxWriterSubTL", "Max. Writer Sub (₺ Cap)")}
                    </span>
                    <input
                      type="number"
                      value={economyDraft.maxWriterSubTL}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          maxWriterSubTL: Number(e.target.value) || 150,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                  <label className="space-y-1">
                    <span className="text-ink-muted font-semibold">
                      {t("adminEconMaxWriterSubCoins", "Max. Writer Sub (Coins)")}
                    </span>
                    <input
                      type="number"
                      value={economyDraft.maxWriterSubCoins}
                      onChange={(e) =>
                        setEconomyDraft((p) => ({
                          ...p,
                          maxWriterSubCoins: Number(e.target.value) || 75,
                        }))
                      }
                      className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5"
                    />
                  </label>
                </div>

                <div className="flex flex-wrap gap-2">
                  <button
                    type="button"
                    disabled={busy}
                    onClick={async () => {
                      setBusy(true);
                      try {
                        const normalized = normalizeEconomyConfig(
                          economyDraft as unknown as Record<string, unknown>
                        );
                        await setDoc(
                          doc(db, "app_config", "economy"),
                          { ...normalized, updatedAt: serverTimestamp() },
                          { merge: true }
                        );
                        setEconomyDraft(normalized);
                        setStatusMsg(
                          t(
                            "adminEconSavedMsg",
                            "Economy settings saved (synced across Mobile + Web + Functions)."
                          )
                        );
                      } finally {
                        setBusy(false);
                      }
                    }}
                    className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
                  >
                    {t("adminEconSaveBtn", "Save Economy Settings")}
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={async () => {
                      setBusy(true);
                      try {
                        const fn = httpsCallable(functions, "setupCoinPackages");
                        await fn({});
                        setEconomyDraft(DEFAULT_ECONOMY_CONFIG);
                        setStatusMsg(
                          t(
                            "adminEconSyncPackagesSuccess",
                            "Store packages and economy settings synced to Firestore."
                          )
                        );
                      } catch {
                        setStatusMsg(
                          t("adminEconSyncPackagesFailed", "Package synchronization failed.")
                        );
                      } finally {
                        setBusy(false);
                      }
                    }}
                    className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
                  >
                    {t("adminEconSyncPackagesBtn", "Sync Store Packages")}
                  </button>
                </div>
              </div>

              <div className="folio-bento p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h2 className="folio-display text-xl font-bold">
                    {t("webAdminHomeSectionsTitle", "Homepage Showcase Sections")}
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
                        setStatusMsg(
                          t("webAdminAllHomeSectionsShown", "All homepage sections enabled.")
                        );
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                    >
                      {t("webAdminEnableAllBtn", "Enable All")}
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
                        setStatusMsg(
                          t("webAdminAllHomeSectionsHidden", "All homepage sections hidden.")
                        );
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                    >
                      {t("webAdminHideAllBtn", "Hide All")}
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
                {t("webAdminPioneerRankLabel", "Pioneer Rank")}:{" "}
                {String(rankModalUser.name || rankModalUser.id)}
              </h3>
              <button type="button" onClick={() => setRankModalUser(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div>
              <label className="text-xs font-semibold text-ink-secondary">
                {t(
                  "webAdminJoinIndexHelpLabel",
                  "Registration Rank (joinIndex — first 1000 receive the Pioneer badge)"
                )}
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
              <span>
                {t("webAdminPinRankCheckbox", "Pin Rank (unchanged during bulk updates)")}
              </span>
            </label>
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setRankModalUser(null)} className="folio-btn folio-btn-outline">
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral">
                {t("save", "Save")}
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
                {t("webAdminCoinActionLabel", "Coin Adjustment")}:{" "}
                {String(coinModalUser.name || coinModalUser.id)}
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
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral">
                {t("apply", "Apply")}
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
                {t("webAdminSendNotificationBtn", "Send Notification")}: {directNotifUser.name}
              </h3>
              <button type="button" onClick={() => setDirectNotifUser(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              value={directNotifTitle}
              onChange={(e) => setDirectNotifTitle(e.target.value)}
              placeholder={t("webAdminNotifTitlePlaceholder", "Notification Title")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              required
              value={directNotifBody}
              onChange={(e) => setDirectNotifBody(e.target.value)}
              placeholder={t("webAdminUserMessagePlaceholder", "Message to user...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setDirectNotifUser(null)} className="folio-btn folio-btn-outline">
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral">
                {t("send", "Send")}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
