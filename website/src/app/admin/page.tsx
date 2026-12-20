"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  doc,
  DocumentData,
  getCountFromServer,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  QueryDocumentSnapshot,
  serverTimestamp,
  setDoc,
  startAfter,
  updateDoc,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  AlertTriangle,
  ArrowDown,
  ArrowUp,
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
  Download,
  Feather,
  Flag,
  Hash,
  Headphones,
  LayoutDashboard,
  Megaphone,
  MessageSquareWarning,
  Pencil,
  Pin,
  Plus,
  Quote,
  RefreshCw,
  Search,
  Send,
  Settings2,
  Shield,
  ShieldAlert,
  ShieldCheck,
  Sparkles,
  Star,
  Trash2,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { AdminStoreTab } from "@/components/AdminStoreTab";
import { useI18n } from "@/components/LocaleProvider";
import { WebAdminNewsSection } from "@/components/WebAdminNewsSection";
import { WebAdminPopupsManager } from "@/components/WebAdminPopupsManager";
import { WebAdminReportsModerationPanel } from "@/components/WebAdminReportsModerationPanel";
import { WebAdminCommandCenter } from "@/components/WebAdminCommandCenter";
import { WebAdminLiveSupportDesk } from "@/components/admin/WebAdminLiveSupportDesk";
import { WebAdminRbacRolesPanel } from "@/components/admin/WebAdminRbacRolesPanel";
import { FoundingAuthorsTab } from "@/components/admin/FoundingAuthorsTab";
import {
  getAdminRoleLabel,
  getSupportCategoryLabel,
  hasAdminRole,
  hasAnyAdminRole,
} from "@/lib/admin-rbac";
import {
  WebAdminConfigExtras,
  WebAdminDashboardExtras,
  WebAdminEditorPicksExtras,
  WebAdminFeaturedCleanup,
  WebAdminLanguageSelect,
  WebAdminUsersExtras,
} from "@/components/WebAdminParityTools";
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
  | "support"
  | "roles"
  | "stats"
  | "users"
  | "sales"
  | "withdrawals"
  | "verifications"
  | "founding_authors"
  | "subscriptions"
  | "featured"
  | "playlists"
  | "quotes"
  | "popups"
  | "feedback"
  | "reports"
  | "store"
  | "config"
  | "command";

type UserFilterMode = "all" | "pioneers" | "pinned" | "verified" | "premium" | "admins";

const FEATURED_QUICK_LANGUAGES = [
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

function isProtectedAdminUser(target: DocRow, currentUid?: string): boolean {
  if (currentUid && target.id === currentUid) return true;
  if (target.isAdmin === true || target.role === "admin") return true;
  if (Array.isArray(target.adminRoles) && target.adminRoles.length > 0) return true;
  return false;
}

export default function AdminConsolePage() {
  const { user, isStaff, isSuperAdmin, staffAccess, loading } = useAuth();
  const { locale, t } = useI18n();
  const [tab, setTab] = useState<AdminTab>("dashboard");
  const [initialTicketId, setInitialTicketId] = useState("");
  const [platformStats, setPlatformStats] = useState<Record<string, number>>({});
  const [cachedTopStories, setCachedTopStories] = useState<DocRow[]>([]);
  const [cachedTopWriters, setCachedTopWriters] = useState<DocRow[]>([]);
  const [statusMsg, setStatusMsg] = useState("");
  const [busy, setBusy] = useState(false);
  const [tabLoading, setTabLoading] = useState<Record<string, boolean>>({});
  const loadedTabsRef = useRef<Set<string>>(new Set());

  useEffect(() => {
    if (typeof window === "undefined") return;
    const params = new URLSearchParams(window.location.search);
    const reqTab = params.get("tab") as AdminTab | null;
    const reqTicket = params.get("ticket") || "";
    if (reqTicket) {
      setInitialTicketId(reqTicket);
      setTab("support");
    } else if (reqTab) {
      setTab(reqTab);
    }
  }, []);

  // RBAC capabilities
  const canLiveSupport =
    isSuperAdmin || staffAccess.effectiveSupportCategories.length > 0;
  const canModeration = hasAdminRole(staffAccess, "moderation_admin");
  const canFinance = hasAdminRole(staffAccess, "finance_admin");
  const canEditorial = hasAdminRole(staffAccess, "editorial_admin");
  const canCommunity = hasAdminRole(staffAccess, "community_admin");
  const canUsers = hasAnyAdminRole(staffAccess, [
    "super_admin",
    "moderation_admin",
    "finance_admin",
    "editorial_admin",
  ]);
  const canFeedback = hasAnyAdminRole(staffAccess, ["support_agent", "super_admin"]);
  const canBulkPush = isSuperAdmin || canEditorial;
  const canFeedbackTab = canFeedback || canBulkPush;
  const canConfig = isSuperAdmin || canFinance || canEditorial;
  const canCommand =
    isSuperAdmin || canCommunity || canFinance || canEditorial || canModeration;

  // Lazy per-tab collections
  const [usersList, setUsersList] = useState<DocRow[]>([]);
  const usersCursorRef = useRef<QueryDocumentSnapshot<DocumentData> | null>(null);
  const [usersHasMore, setUsersHasMore] = useState(false);
  const [isServerUserSearch, setIsServerUserSearch] = useState(false);
  const [storiesList, setStoriesList] = useState<DocRow[]>([]);
  const [salesList, setSalesList] = useState<DocRow[]>([]);
  const [withdrawals, setWithdrawals] = useState<DocRow[]>([]);
  const [verifUsers, setVerifUsers] = useState<DocRow[]>([]);
  const [subUsers, setSubUsers] = useState<DocRow[]>([]);
  const [featuredDoc, setFeaturedDoc] = useState<Record<string, string[]>>({});
  const [playlists, setPlaylists] = useState<DocRow[]>([]);
  const [quotes, setQuotes] = useState<DocRow[]>([]);
  const [feedbacks, setFeedbacks] = useState<DocRow[]>([]);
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
  const [coinGiftReason, setCoinGiftReason] = useState("");
  const [deleteUserModal, setDeleteUserModal] = useState<DocRow | null>(null);
  const [directNotifUser, setDirectNotifUser] = useState<{ uid: string; name: string } | null>(null);
  const [directNotifTitle, setDirectNotifTitle] = useState(() =>
    t("webAdminMessageDefaultTitle", "Codex Admin Message")
  );
  const [directNotifBody, setDirectNotifBody] = useState("");

  // Inline Folio Modals for Withdrawals & Creator Application Rejection
  const [withdrawalModal, setWithdrawalModal] = useState<{
    action: "approve" | "reject";
    item: DocRow;
  } | null>(null);
  const [withdrawalNote, setWithdrawalNote] = useState("");
  const [rejectAppModal, setRejectAppModal] = useState<{
    kind: "verification" | "subscription";
    userRow: DocRow;
  } | null>(null);
  const [rejectAppReason, setRejectAppReason] = useState("");

  // Stats sub-view
  const [statsView, setStatsView] = useState<"overview" | "stories" | "users" | "demographics">("overview");

  // Sales search
  const [salesFilter, setSalesFilter] = useState("");

  // Withdrawals filter
  const [wdFilter, setWdFilter] = useState<"all" | "pending" | "paid" | "rejected">("all");

  // Featured controls
  const [featuredLang, setFeaturedLang] = useState("tr");
  const [featuredSearch, setFeaturedSearch] = useState("");

  // Playlists controls (full create/edit/reorder)
  const [plTitle, setPlTitle] = useState("");
  const [plDesc, setPlDesc] = useState("");
  const [plPriority, setPlPriority] = useState("1");
  const [editingPlaylistMetaId, setEditingPlaylistMetaId] = useState<string | null>(null);
  const [editingPlaylistId, setEditingPlaylistId] = useState<string | null>(null);
  const [plStorySearch, setPlStorySearch] = useState("");

  // Daily Quotes controls (ALL 60 languages)
  const [quoteText, setQuoteText] = useState("");
  const [quoteAuthor, setQuoteAuthor] = useState("");
  const [quoteLang, setQuoteLang] = useState("tr");

  // Bulk Notification & Feedback
  const [notifTitle, setNotifTitle] = useState(() =>
    t("webAnnouncementDefaultTitle", "Codex Announcement")
  );
  const [notifMsg, setNotifMsg] = useState("");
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

  const setLoadingFlag = useCallback((key: string, val: boolean) => {
    setTabLoading((prev) => ({ ...prev, [key]: val }));
  }, []);

  // SINGLE-DOC KPI LOADER (1 read on mount — replaces 19-query loadAll!)
  const loadPlatformStats = useCallback(async () => {
    if (!isStaff) return;
    try {
      const snap = await getDoc(doc(db, "app_config", "admin_stats"));
      if (snap.exists()) {
        const d = snap.data() || {};
        const c = (d.counts || {}) as Record<string, number>;
        setPlatformStats(c);
        setDiscussionsCount(Number(c.discussions || 0));
        if (Array.isArray(d.topStories)) {
          setCachedTopStories(d.topStories as DocRow[]);
        }
        if (Array.isArray(d.topWriters)) {
          setCachedTopWriters(d.topWriters as DocRow[]);
        }
      }
    } catch {
      // non-fatal
    }
  }, [isStaff]);

  useEffect(() => {
    if (!isStaff) return;
    void loadPlatformStats();
  }, [isStaff, loadPlatformStats]);

  // --- LAZY PER-TAB LOADERS ---

  const loadStories = useCallback(
    async (force = false) => {
      if (!force && loadedTabsRef.current.has("_stories")) return;
      setLoadingFlag("_stories", true);
      try {
        const snap = await getDocs(
          query(collection(db, "stories"), orderBy("stats.views", "desc"), limit(60))
        ).catch(() => getDocs(query(collection(db, "stories"), limit(60))));
        setStoriesList(snap.docs.map((d) => ({ id: d.id, ...d.data() })));
        loadedTabsRef.current.add("_stories");
      } catch {
        setStatusMsg(t("webAdminLoadError", "Could not load stories."));
      } finally {
        setLoadingFlag("_stories", false);
      }
    },
    [setLoadingFlag, t]
  );

  const loadUsersPage = useCallback(
    async (opts?: { append?: boolean }) => {
      if (!canUsers) return;
      const append = opts?.append === true;
      setLoadingFlag("users", true);
      try {
        const cursor = append ? usersCursorRef.current : null;
        const baseQ = cursor
          ? query(collection(db, "users"), startAfter(cursor), limit(30))
          : query(collection(db, "users"), limit(30));
        const snap = await getDocs(baseQ);
        const mapped = snap.docs.map((d) => ({ id: d.id, ...d.data() }));
        setUsersList((prev) => {
          if (!append) return mapped;
          const seen = new Set(prev.map((x) => x.id));
          return [...prev, ...mapped.filter((x) => !seen.has(x.id))];
        });
        usersCursorRef.current = snap.docs.length > 0 ? snap.docs[snap.docs.length - 1] : null;
        setUsersHasMore(snap.docs.length === 30);
        setIsServerUserSearch(false);
        loadedTabsRef.current.add("users");
      } catch {
        setStatusMsg(t("webAdminLoadError", "Could not load users directory."));
      } finally {
        setLoadingFlag("users", false);
      }
    },
    [canUsers, setLoadingFlag, t]
  );

  const searchUsersServer = useCallback(
    async (rawTerm: string) => {
      if (!canUsers) return;
      const q = rawTerm.trim();
      if (!q) {
        await loadUsersPage({ append: false });
        return;
      }
      setLoadingFlag("users", true);
      try {
        const fn = httpsCallable<
          { target: "users"; query: string; limit: number },
          { items?: DocRow[] }
        >(functions, "adminSearchDirectory");
        const res = await fn({ target: "users", query: q, limit: 30 });
        setUsersList(Array.isArray(res.data?.items) ? res.data.items : []);
        setUsersHasMore(false);
        setIsServerUserSearch(true);
        loadedTabsRef.current.add("users");
      } catch (err) {
        setStatusMsg(err instanceof Error ? err.message : String(err));
      } finally {
        setLoadingFlag("users", false);
      }
    },
    [canUsers, loadUsersPage, setLoadingFlag]
  );

  const loadEconomyIfNeeded = useCallback(
    async (force = false) => {
      if (!(isSuperAdmin || canFinance)) return;
      if (!force && loadedTabsRef.current.has("_economy")) return;
      const econSnap = await getDoc(doc(db, "app_config", "economy")).catch(() => null);
      setEconomyDraft(
        normalizeEconomyConfig(
          econSnap?.exists() ? (econSnap.data() as Record<string, unknown>) : null
        )
      );
      loadedTabsRef.current.add("_economy");
    },
    [isSuperAdmin, canFinance]
  );

  const loadSales = useCallback(async () => {
    if (!canFinance) return;
    setLoadingFlag("sales", true);
    try {
      const [salesSnap] = await Promise.all([
        getDocs(query(collection(db, "purchases"), orderBy("createdAt", "desc"), limit(80))).catch(
          () => getDocs(query(collection(db, "purchases"), limit(80)))
        ),
        loadEconomyIfNeeded(false),
      ]);
      setSalesList(salesSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      loadedTabsRef.current.add("sales");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load sales records."));
    } finally {
      setLoadingFlag("sales", false);
    }
  }, [canFinance, loadEconomyIfNeeded, setLoadingFlag, t]);

  const loadWithdrawals = useCallback(async () => {
    if (!canFinance) return;
    setLoadingFlag("withdrawals", true);
    try {
      const wdSnap = await getDocs(
        query(collection(db, "withdrawal_requests"), orderBy("requestedAt", "desc"), limit(60))
      ).catch(() => getDocs(query(collection(db, "withdrawal_requests"), limit(60))));
      setWithdrawals(wdSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      loadedTabsRef.current.add("withdrawals");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load withdrawal requests."));
    } finally {
      setLoadingFlag("withdrawals", false);
    }
  }, [canFinance, setLoadingFlag, t]);

  const loadVerifications = useCallback(async () => {
    if (!canEditorial) return;
    setLoadingFlag("verifications", true);
    try {
      const verSnap = await getDocs(
        query(collection(db, "users"), where("verificationRequested", "==", true), limit(50))
      );
      setVerifUsers(verSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      loadedTabsRef.current.add("verifications");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load verification applications."));
    } finally {
      setLoadingFlag("verifications", false);
    }
  }, [canEditorial, setLoadingFlag, t]);

  const loadSubscriptions = useCallback(async () => {
    if (!canEditorial) return;
    setLoadingFlag("subscriptions", true);
    try {
      const subSnap = await getDocs(
        query(collection(db, "users"), where("subscriptionRequested", "==", true), limit(50))
      );
      setSubUsers(subSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      loadedTabsRef.current.add("subscriptions");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load subscription applications."));
    } finally {
      setLoadingFlag("subscriptions", false);
    }
  }, [canEditorial, setLoadingFlag, t]);

  const loadFeatured = useCallback(
    async (forceStories = false) => {
      if (!canEditorial) return;
      setLoadingFlag("featured", true);
      try {
        const [featSnap] = await Promise.all([
          getDoc(doc(db, "app_config", "featured")).catch(() => null),
          loadStories(forceStories),
        ]);
        const featRaw = (featSnap?.data() || {}) as Record<string, unknown>;
        const mappedFeat: Record<string, string[]> = {};
        for (const [k, v] of Object.entries(featRaw)) {
          if (Array.isArray(v)) mappedFeat[k] = v.map(String);
        }
        setFeaturedDoc(mappedFeat);
        loadedTabsRef.current.add("featured");
      } catch {
        setStatusMsg(t("webAdminLoadError", "Could not load featured showcase."));
      } finally {
        setLoadingFlag("featured", false);
      }
    },
    [canEditorial, loadStories, setLoadingFlag, t]
  );

  const loadPlaylists = useCallback(
    async (forceStories = false) => {
      if (!canEditorial) return;
      setLoadingFlag("playlists", true);
      try {
        const [plSnap] = await Promise.all([
          getDocs(
            query(collection(db, "featured_playlists"), orderBy("priority", "desc"), limit(40))
          ).catch(() => getDocs(query(collection(db, "featured_playlists"), limit(40)))),
          loadStories(forceStories),
        ]);
        setPlaylists(plSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
        loadedTabsRef.current.add("playlists");
      } catch {
        setStatusMsg(t("webAdminLoadError", "Could not load Editor's Pick playlists."));
      } finally {
        setLoadingFlag("playlists", false);
      }
    },
    [canEditorial, loadStories, setLoadingFlag, t]
  );

  const loadDailyQuotes = useCallback(async () => {
    if (!canEditorial) return;
    setLoadingFlag("quotes", true);
    try {
      const qSnap = await getDocs(query(collection(db, "daily_quotes"), limit(40)));
      setQuotes(qSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      loadedTabsRef.current.add("quotes");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load daily quotes."));
    } finally {
      setLoadingFlag("quotes", false);
    }
  }, [canEditorial, setLoadingFlag, t]);

  const loadFeedback = useCallback(async () => {
    if (!canFeedbackTab) return;
    setLoadingFlag("feedback", true);
    try {
      const [fbSnap, smartSnap] = await Promise.all([
        canFeedback
          ? getDocs(
              query(collection(db, "user_feedback"), orderBy("createdAt", "desc"), limit(60))
            ).catch(() => getDocs(query(collection(db, "user_feedback"), limit(60))))
          : Promise.resolve(null),
        isSuperAdmin
          ? getDoc(doc(db, "app_config", "smart_notifications")).catch(() => null)
          : Promise.resolve(null),
      ]);
      if (fbSnap) {
        setFeedbacks(fbSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      }
      if (smartSnap?.exists()) {
        setSmartNotifCfg(smartSnap.data() as Record<string, unknown>);
      }
      loadedTabsRef.current.add("feedback");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load feedback / notifications."));
    } finally {
      setLoadingFlag("feedback", false);
    }
  }, [canFeedbackTab, canFeedback, isSuperAdmin, setLoadingFlag, t]);

  const loadConfig = useCallback(async () => {
    if (!canConfig) return;
    setLoadingFlag("config", true);
    try {
      const [genSnap, secSnap] = await Promise.all([
        isSuperAdmin ? getDoc(doc(db, "app_config", "general")).catch(() => null) : Promise.resolve(null),
        isSuperAdmin || canEditorial
          ? getDoc(doc(db, "app_config", "home_sections")).catch(() => null)
          : Promise.resolve(null),
        loadEconomyIfNeeded(true),
      ]);
      if (genSnap) {
        const genData = genSnap.data() || {};
        setGeneralCfg(genData);
        setMaintenanceMsgDraft(String(genData.maintenanceMessage || ""));
      }
      if (secSnap) {
        setHomeSections((secSnap.data() as Record<string, boolean>) || {});
      }
      loadedTabsRef.current.add("config");
    } catch {
      setStatusMsg(t("webAdminLoadError", "Could not load configuration."));
    } finally {
      setLoadingFlag("config", false);
    }
  }, [canConfig, isSuperAdmin, canEditorial, loadEconomyIfNeeded, setLoadingFlag, t]);

  const loadStats = useCallback(async () => {
    if (!canUsers) return;
    setLoadingFlag("stats", true);
    try {
      await Promise.all([
        loadStories(false),
        !loadedTabsRef.current.has("users") ? loadUsersPage({ append: false }) : Promise.resolve(),
        isSuperAdmin
          ? getCountFromServer(collection(db, "story_teasers"))
              .then((c) => setCodysCount(Number(c.data().count || 0)))
              .catch(() => {})
          : Promise.resolve(),
      ]);
      loadedTabsRef.current.add("stats");
    } finally {
      setLoadingFlag("stats", false);
    }
  }, [canUsers, isSuperAdmin, loadStories, loadUsersPage, setLoadingFlag]);

  // Tab list (RBAC-scoped)
  const tabs: Array<{
    id: AdminTab;
    label: string;
    group: string;
    icon: React.ComponentType<{ className?: string }>;
  }> = [
    {
      id: "dashboard",
      group: "OPS",
      label: t("adminV2ModOverview", "Overview & Health"),
      icon: LayoutDashboard,
    },
    ...(canLiveSupport
      ? [
          {
            id: "support" as const,
            group: "SUPPORT",
            label: `${t("adminV2ModLiveSupport", "Live Support Desk")}${
              platformStats.waitingSupport ? ` (${platformStats.waitingSupport})` : ""
            }`,
            icon: Headphones,
          },
        ]
      : []),
    ...(canFeedbackTab
      ? [
          {
            id: "feedback" as const,
            group: "SUPPORT",
            label: canFeedback && canBulkPush
              ? `${t("webAdminTabFeedbackSupport", "Feedback & Push")} (${
                  loadedTabsRef.current.has("feedback")
                    ? feedbacks.length
                    : platformStats.unreadFeedback || 0
                })`
              : canFeedback
                ? `${t("webAdminUserFeedbackTitle", "User Feedback")} (${
                    loadedTabsRef.current.has("feedback")
                      ? feedbacks.length
                      : platformStats.unreadFeedback || 0
                  })`
                : t("webAdminBulkSystemNotifHeading", "Bulk Notifications"),
            icon: canFeedback ? MessageSquareWarning : BellRing,
          },
        ]
      : []),
    ...(canModeration
      ? [
          {
            id: "reports" as const,
            group: "TRUST",
            label: `${t("adminV2ModModeration", "Trust & Moderation")}${
              platformStats.pendingReports ? ` (${platformStats.pendingReports})` : ""
            }`,
            icon: Flag,
          },
        ]
      : []),
    ...(canFinance
      ? [
          {
            id: "withdrawals" as const,
            group: "FINANCE",
            label: `${t("webAdminTabWithdrawals", "Withdrawals")} (${
              loadedTabsRef.current.has("withdrawals")
                ? withdrawals.filter((w) => w.status === "pending").length
                : platformStats.pendingWithdrawals || 0
            })`,
            icon: Coins,
          },
          {
            id: "sales" as const,
            group: "FINANCE",
            label: loadedTabsRef.current.has("sales")
              ? `${t("webAdminTabSales", "Sales")} (${salesList.length})`
              : t("webAdminTabSales", "Sales"),
            icon: DollarSign,
          },
          { id: "store" as const, group: "FINANCE", label: t("coinStore", "Store"), icon: Coins },
        ]
      : []),
    ...(canEditorial
      ? [
          {
            id: "verifications" as const,
            group: "EDITORIAL",
            label: `${t("webAdminTabVerifications", "Verification")} (${
              loadedTabsRef.current.has("verifications")
                ? verifUsers.length
                : platformStats.pendingVerifications || 0
            })`,
            icon: BadgeCheck,
          },
          {
            id: "founding_authors" as const,
            group: "EDITORIAL",
            label: t("foundingAuthorAdminTabTitle", "Founding Authors"),
            icon: Feather,
          },
          {
            id: "subscriptions" as const,
            group: "EDITORIAL",
            label: `${t("webSubscriptionsTab", "Subscriptions")} (${
              loadedTabsRef.current.has("subscriptions")
                ? subUsers.length
                : platformStats.pendingSubscriptions || 0
            })`,
            icon: Sparkles,
          },
          {
            id: "featured" as const,
            group: "EDITORIAL",
            label: t("webAdminTabFeatured", "Featured"),
            icon: Star,
          },
          {
            id: "playlists" as const,
            group: "EDITORIAL",
            label: t("webAdminTabEditorPicks", "Editor Picks"),
            icon: Award,
          },
          {
            id: "quotes" as const,
            group: "EDITORIAL",
            label: t("webAdminTabDailyQuote", "Quote of the Day"),
            icon: Quote,
          },
          {
            id: "popups" as const,
            group: "EDITORIAL",
            label: t("webAdminTabAnnouncements", "Announcements & Popups"),
            icon: Megaphone,
          },
        ]
      : []),
    ...(canUsers
      ? [
          {
            id: "users" as const,
            group: "DIRECTORY",
            label: `${t("webAdminTabUsers", "Users")}${
              platformStats.users ? ` (${platformStats.users})` : ""
            }`,
            icon: Users,
          },
          {
            id: "stats" as const,
            group: "DIRECTORY",
            label: t("webAdminTabStats", "Analytics"),
            icon: BarChart3,
          },
        ]
      : []),
    ...(canCommand
      ? [
          {
            id: "command" as const,
            group: "SYSTEM",
            label: t("adminCmdCenterTitle", "Command Center"),
            icon: Shield,
          },
        ]
      : []),
    ...(canConfig
      ? [
          {
            id: "config" as const,
            group: "SYSTEM",
            label: isSuperAdmin
              ? t("webAdminTabSystemConfig", "System & Sections")
              : canFinance && !canEditorial
                ? t("adminEconTitle", "Economy Settings")
                : t("webAdminHomeSectionsTitle", "Home Sections"),
            icon: Settings2,
          },
        ]
      : []),
    ...(isSuperAdmin
      ? [
          {
            id: "roles" as const,
            group: "SYSTEM",
            label: t("adminV2AssignRolesTitle", "Staff Roles & RBAC"),
            icon: ShieldCheck,
          },
        ]
      : []),
  ];

  const allowedTabIds = new Set(tabs.map((x) => x.id));
  const effectiveTab: AdminTab = allowedTabIds.has(tab) ? tab : "dashboard";

  // Lazy trigger ONLY when switching to a tab that hasn't been loaded yet!
  useEffect(() => {
    if (!isStaff) return;
    if (loadedTabsRef.current.has(effectiveTab)) return;
    switch (effectiveTab) {
      case "users":
        void loadUsersPage({ append: false });
        break;
      case "sales":
        void loadSales();
        break;
      case "withdrawals":
        void loadWithdrawals();
        break;
      case "verifications":
        void loadVerifications();
        break;
      case "subscriptions":
        void loadSubscriptions();
        break;
      case "featured":
        void loadFeatured(false);
        break;
      case "playlists":
        void loadPlaylists(false);
        break;
      case "quotes":
        void loadDailyQuotes();
        break;
      case "feedback":
        void loadFeedback();
        break;
      case "config":
        void loadConfig();
        break;
      case "stats":
        void loadStats();
        break;
      default:
        break;
    }
  }, [
    isStaff,
    effectiveTab,
    loadUsersPage,
    loadSales,
    loadWithdrawals,
    loadVerifications,
    loadSubscriptions,
    loadFeatured,
    loadPlaylists,
    loadDailyQuotes,
    loadFeedback,
    loadConfig,
    loadStats,
  ]);

  // Debounced server-side user directory search via `adminSearchDirectory`
  const lastSearchedTermRef = useRef("");
  useEffect(() => {
    if (effectiveTab !== "users" || !canUsers) return;
    const trimmed = userFilter.trim();
    if (trimmed === lastSearchedTermRef.current) return;
    const timer = setTimeout(() => {
      lastSearchedTermRef.current = trimmed;
      void searchUsersServer(trimmed);
    }, 450);
    return () => clearTimeout(timer);
  }, [userFilter, effectiveTab, canUsers, searchUsersServer]);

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
    const topFollowedUsers =
      cachedTopWriters.length > 0
        ? cachedTopWriters
        : [...usersList]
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
  }, [storiesList, usersList, cachedTopWriters]);

  if (loading) {
    return (
      <div className="mx-auto max-w-[1440px] px-4 py-12 space-y-4">
        <div className="h-36 rounded-[24px] bg-elevated animate-pulse" />
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          <div className="lg:col-span-3 h-96 rounded-[20px] bg-elevated animate-pulse" />
          <div className="lg:col-span-9 h-96 rounded-[20px] bg-elevated animate-pulse" />
        </div>
      </div>
    );
  }

  if (!user || !isStaff) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <ShieldAlert className="h-10 w-10 text-[var(--status-danger)] mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("webAdminAccessRequiredTitle", "Admin Access Required")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "adminV2NoRoleAccess",
              "You do not have permission to access this module."
            )}
          </p>
          <Link prefetch={false} href="/" className="folio-btn folio-btn-coral">
            {t("webBackToHome", "Back to Home")}
          </Link>
        </div>
      </div>
    );
  }

  // --- SERVER CALLABLE ACTIONS & OPTIMISTIC MUTATIONS ---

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
    if (!rankModalUser || !isSuperAdmin) return;
    const parsedRank = Number.parseInt(rankInput, 10);
    if (!Number.isFinite(parsedRank) || parsedRank < 1) return;
    setBusy(true);
    try {
      const targetId = rankModalUser.id;
      const isFounder = parsedRank <= 1000;
      await updateDoc(doc(db, "users", targetId), {
        joinIndex: parsedRank,
        joinIndexPinned: rankPinned,
        isFounder,
      });
      await setDoc(
        doc(db, "user_stats", targetId),
        { joinIndex: parsedRank, isFounder },
        { merge: true }
      ).catch(() => {});
      setUsersList((prev) =>
        prev.map((x) =>
          x.id === targetId
            ? { ...x, joinIndex: parsedRank, joinIndexPinned: rankPinned, isFounder }
            : x
        )
      );
      setRankModalUser(null);
      setStatusMsg(t("webPioneerRankUpdated", "Pioneer rank updated."));
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  // Server-backed Coin Gift / adjustment (`adminManageUserGovernance` — works for finance_admin & super_admin!)
  const giftCoinsToUser = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!coinModalUser || !Number.isFinite(coinGiftAmount) || coinGiftAmount === 0) return;
    setBusy(true);
    try {
      const targetId = coinModalUser.id;
      const fn = httpsCallable<
        { targetUid: string; action: "adjust_coins"; delta: number; reason?: string },
        { success: boolean; nextBalance?: number }
      >(functions, "adminManageUserGovernance");
      const res = await fn({
        targetUid: targetId,
        action: "adjust_coins",
        delta: Math.round(coinGiftAmount),
        reason: coinGiftReason.trim() || "Admin coin adjustment",
      });
      const nextBal =
        typeof res.data?.nextBalance === "number"
          ? res.data.nextBalance
          : Math.max(0, Number(coinModalUser.codexCoins || 0) + Math.round(coinGiftAmount));

      setUsersList((prev) =>
        prev.map((x) => (x.id === targetId ? { ...x, codexCoins: nextBal } : x))
      );
      setStatusMsg(
        t("webCoinsGrantedToUser", "Applied {amount} Coins to {name}'s account.", {
          amount: Math.round(coinGiftAmount),
          name: String(coinModalUser.name || coinModalUser.id),
        })
      );
      setCoinModalUser(null);
      setCoinGiftReason("");
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  // Server-backed Creator Verification & Writer Subscription review (`adminReviewCreatorApplication` — works for editorial_admin & super_admin!)
  const reviewCreatorApp = async (
    targetRow: DocRow,
    kind: "verification" | "subscription",
    approve: boolean,
    reason?: string
  ) => {
    setBusy(true);
    try {
      const fn = httpsCallable<
        { targetUid: string; kind: "verification" | "subscription"; approve: boolean; reason?: string },
        { success: boolean }
      >(functions, "adminReviewCreatorApplication");
      await fn({
        targetUid: targetRow.id,
        kind,
        approve,
        ...(reason?.trim() ? { reason: reason.trim() } : {}),
      });

      if (kind === "verification") {
        setVerifUsers((prev) => prev.filter((x) => x.id !== targetRow.id));
        setUsersList((prev) =>
          prev.map((x) =>
            x.id === targetRow.id
              ? { ...x, isVerified: approve, verificationRequested: false }
              : x
          )
        );
        setPlatformStats((prev) => ({
          ...prev,
          pendingVerifications: Math.max(0, Number(prev.pendingVerifications || 0) - 1),
        }));
      } else {
        setSubUsers((prev) => prev.filter((x) => x.id !== targetRow.id));
        setUsersList((prev) =>
          prev.map((x) =>
            x.id === targetRow.id
              ? { ...x, isSubscribedAuthor: approve, subscriptionRequested: false }
              : x
          )
        );
        setPlatformStats((prev) => ({
          ...prev,
          pendingSubscriptions: Math.max(0, Number(prev.pendingSubscriptions || 0) - 1),
        }));
      }

      setStatusMsg(
        approve
          ? t("webAdminApplicationApproved", "Application approved, user notified & audited.")
          : t("webAdminApplicationRejected", "Application rejected, user notified & audited.")
      );
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const confirmWithdrawalAction = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!withdrawalModal) return;
    const { action, item } = withdrawalModal;
    setBusy(true);
    try {
      const fn = httpsCallable<
        { requestId: string; action: "approve" | "reject"; transferRef?: string; adminNote?: string },
        { success: boolean }
      >(functions, "processWithdrawalRequest");
      const trimmedNote = withdrawalNote.trim();
      await fn({
        requestId: item.id,
        action,
        ...(action === "approve" && trimmedNote ? { transferRef: trimmedNote } : {}),
        ...(action === "reject" && trimmedNote ? { adminNote: trimmedNote } : {}),
      });

      setWithdrawals((prev) =>
        prev.map((x) =>
          x.id === item.id
            ? {
                ...x,
                status: action === "approve" ? "paid" : "rejected",
                ...(action === "approve" && trimmedNote ? { transferRef: trimmedNote } : {}),
                ...(action === "reject" && trimmedNote ? { rejectionReason: trimmedNote } : {}),
              }
            : x
        )
      );
      setPlatformStats((prev) => ({
        ...prev,
        pendingWithdrawals: Math.max(0, Number(prev.pendingWithdrawals || 0) - 1),
      }));
      setStatusMsg(
        action === "approve"
          ? t("webWithdrawalApprovedPaid", "Withdrawal request approved and marked as paid.")
          : t("webWithdrawalRejectedStatus", "Withdrawal request rejected.")
      );
      setWithdrawalModal(null);
      setWithdrawalNote("");
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const confirmDeleteUser = async () => {
    if (!deleteUserModal || !isSuperAdmin) return;
    if (isProtectedAdminUser(deleteUserModal, user.uid)) {
      setStatusMsg(
        t(
          "webAdminCannotDeleteProtectedUser",
          "Blocked: Cannot delete your own account or any staff/admin account."
        )
      );
      setDeleteUserModal(null);
      return;
    }
    setBusy(true);
    try {
      await deleteDoc(doc(db, "users", deleteUserModal.id));
      setUsersList((prev) => prev.filter((x) => x.id !== deleteUserModal.id));
      setStatusMsg(t("success", "User document deleted."));
      setDeleteUserModal(null);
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
    if (!canBulkPush || !notifMsg.trim()) return;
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
    if (!isSuperAdmin) return;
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
            : `⚠️ ${t("adminSmartNoFcmToken", "Could not deliver (no FCM token: {noToken}).", {
                noToken,
              })}`
          : `✅ ${t(
              "adminSmartWaveCompletedFull",
              "Smart wave completed: sent to {sent} users (quiet hours: {quiet}, cooldown: {cooldown}, no token: {noToken}).",
              { sent, quiet, cooldown, noToken }
            )}`
      );
      if (!targetSelfOnly) {
        setSmartNotifCfg((prev) => ({
          ...prev,
          lastSentCount: sent,
          totalSentAllTime: Number(prev.totalSentAllTime || 0) + sent,
          lastSkippedNoToken: noToken,
        }));
      }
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

  const triggerRefreshAggregatedStats = async () => {
    setBusy(true);
    try {
      const fn = httpsCallable<undefined, { counts: Record<string, number> }>(
        functions,
        "adminRefreshPlatformStats"
      );
      const res = await fn();
      if (res.data?.counts) setPlatformStats(res.data.counts);
      setStatusMsg(t("success", "Aggregated stats refreshed!"));
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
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

  const filteredSales = salesList.filter((s) => {
    const q = salesFilter.trim().toLowerCase();
    if (!q) return true;
    return [s.userName, s.userEmail, s.userId, s.productId, s.storyTitle, s.platform, s.type].some(
      (v) => String(v || "").toLowerCase().includes(q)
    );
  });

  const exportSalesCsv = () => {
    const header = "id,userId,userName,type,amount,coinAmount,platform\n";
    const rows = filteredSales
      .map((s) =>
        [
          s.id,
          s.userId ?? "",
          String(s.userName ?? "").replace(/,/g, " "),
          s.type ?? "",
          s.amount ?? "",
          s.coinAmount ?? "",
          s.platform ?? "",
        ].join(",")
      )
      .join("\n");
    const blob = new Blob([header + rows], { type: "text/csv;charset=utf-8;" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `codex_sales_${new Date().toISOString().slice(0, 10)}.csv`;
    a.click();
    URL.revokeObjectURL(url);
  };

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
      if (
        u.role !== "admin" &&
        u.isAdmin !== true &&
        !(Array.isArray(u.adminRoles) && u.adminRoles.length > 0)
      ) {
        return false;
      }
    }
    return true;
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

  // Role-scoped localized KPI Cards (driven by single-doc `app_config/admin_stats`)
  const roleScopedKpis: Array<{
    key: string;
    label: string;
    value: string;
    accent?: boolean;
    targetTab: AdminTab;
  }> = [
    ...(canLiveSupport
      ? [
          {
            key: "waitingSupport",
            label: t("adminV2KpiWaitingSupport", "WAITING LIVE SUPPORT"),
            value: formatLocaleNumber(Number(platformStats.waitingSupport || 0), locale),
            accent: Number(platformStats.waitingSupport || 0) > 0,
            targetTab: "support" as AdminTab,
          },
        ]
      : []),
    ...(canFeedback
      ? [
          {
            key: "unreadFeedback",
            label: t("webAdminSupportMessagesUpper", "UNREAD FEEDBACK"),
            value: formatLocaleNumber(Number(platformStats.unreadFeedback || 0), locale),
            targetTab: "feedback" as AdminTab,
          },
        ]
      : []),
    ...(canModeration
      ? [
          {
            key: "pendingReports",
            label: t("adminV2KpiPendingReports", "PENDING REPORTS"),
            value: formatLocaleNumber(Number(platformStats.pendingReports || 0), locale),
            accent: Number(platformStats.pendingReports || 0) > 0,
            targetTab: "reports" as AdminTab,
          },
        ]
      : []),
    ...(canFinance
      ? [
          {
            key: "pendingWithdrawals",
            label: t("webAdminPendingWithdrawalsUpper", "PENDING WITHDRAWALS"),
            value: formatLocaleNumber(Number(platformStats.pendingWithdrawals || 0), locale),
            accent: Number(platformStats.pendingWithdrawals || 0) > 0,
            targetTab: "withdrawals" as AdminTab,
          },
        ]
      : []),
    ...(canEditorial
      ? [
          {
            key: "creatorApps",
            label: t("webAdminBadgeRequestsUpper", "CREATOR APPLICATIONS"),
            value: formatLocaleNumber(
              Number(platformStats.pendingVerifications || 0) +
                Number(platformStats.pendingSubscriptions || 0),
              locale
            ),
            targetTab: "verifications" as AdminTab,
          },
        ]
      : []),
    ...(canUsers
      ? [
          {
            key: "usersCount",
            label: t("adminV2KpiTotalUsers", "TOTAL USERS"),
            value: formatLocaleNumber(Number(platformStats.users || 0), locale),
            targetTab: "users" as AdminTab,
          },
          {
            key: "storiesCount",
            label: t("webAdminPublishedStoriesUpper", "PUBLISHED STORIES"),
            value: formatLocaleNumber(
              Number(platformStats.publishedStories ?? platformStats.stories ?? 0),
              locale
            ),
            targetTab: "stats" as AdminTab,
          },
        ]
      : []),
    ...(canCommunity || isSuperAdmin
      ? [
          {
            key: "communityCount",
            label: t("adminV2KpiCommunity", "BOOK CLUBS & DISCUSSIONS"),
            value: formatLocaleNumber(
              Number(platformStats.bookClubs || 0) + Number(platformStats.discussions || 0),
              locale
            ),
            targetTab: "command" as AdminTab,
          },
        ]
      : []),
  ];

  return (
    <div className="mx-auto max-w-[1440px] px-4 py-7 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Literary Command Studio Header */}
      <div className="rounded-[24px] border border-[#F97316]/35 bg-gradient-to-br from-[#0E1017] via-[#131722] to-[#1D1513] p-6 text-[#FAF7F2] shadow-lg space-y-4">
        <div className="flex flex-wrap items-start justify-between gap-4">
          <div className="space-y-1.5">
            <div className="flex flex-wrap items-center gap-2">
              <span className="inline-flex items-center gap-1 rounded-full border border-[#F97316]/45 bg-[#F97316]/15 px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-[#F97316]">
                <Shield className="h-3 w-3" />
                {t("adminV2ConsoleTitle", "Codex Command Studio")}
              </span>
              {staffAccess.adminRoles.map((r) => (
                <span
                  key={r}
                  className="inline-flex items-center rounded-full border border-white/15 bg-white/10 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-[#FAF7F2]"
                >
                  {getAdminRoleLabel(r, t)}
                </span>
              ))}
            </div>
            <h1 className="folio-display text-2xl sm:text-3xl font-bold">
              {t("adminV2ConsoleTitle", "Codex Command Studio")}
            </h1>
            {!isSuperAdmin && staffAccess.effectiveSupportCategories.length > 0 && (
              <div className="flex flex-wrap items-center gap-1.5 pt-1">
                {staffAccess.effectiveSupportCategories.map((c) => (
                  <span
                    key={c}
                    className="rounded-full bg-[#0E4D64]/50 border border-[#3FA7B8]/40 px-2.5 py-0.5 folio-mono text-[10px] text-[#FAF7F2]/90"
                  >
                    {getSupportCategoryLabel(c, t)}
                  </span>
                ))}
              </div>
            )}
          </div>

          <div className="flex flex-wrap gap-2">
            {canLiveSupport && (
              <button
                type="button"
                onClick={() => setTab("support")}
                className="inline-flex items-center gap-1.5 rounded-[12px] bg-[#F97316] hover:bg-[#EA580C] px-3.5 py-2 text-xs font-bold text-white cursor-pointer"
              >
                <Headphones className="h-3.5 w-3.5" />
                <span>
                  {t("adminV2ModLiveSupport", "Live Support Desk")}
                  {platformStats.waitingSupport ? ` (${platformStats.waitingSupport})` : ""}
                </span>
              </button>
            )}
            <button
              type="button"
              disabled={busy}
              onClick={triggerRefreshAggregatedStats}
              className="inline-flex items-center gap-1.5 rounded-[12px] border border-white/15 bg-white/10 hover:bg-white/15 px-3 py-2 text-xs font-bold text-[#FAF7F2] cursor-pointer"
            >
              <RefreshCw className={`h-3.5 w-3.5 ${busy ? "animate-spin" : ""}`} />
              <span>{t("adminV2RefreshStatsBtn", "Refresh Stats")}</span>
            </button>
            {(isSuperAdmin || canEditorial) && (
              <button
                type="button"
                disabled={busy}
                onClick={triggerRebuildFeeds}
                className="inline-flex items-center gap-1.5 rounded-[12px] border border-white/15 bg-white/10 hover:bg-white/15 px-3 py-2 text-xs font-bold text-[#FAF7F2] cursor-pointer"
              >
                <span>{t("webAdminRefreshDiscoveryBtn", "Refresh Discover")}</span>
              </button>
            )}
            {isSuperAdmin && (
              <button
                type="button"
                disabled={busy}
                onClick={triggerMigratePaidChapters}
                className="inline-flex items-center gap-1.5 rounded-[12px] border border-white/15 bg-white/10 hover:bg-white/15 px-3 py-2 text-xs font-bold text-[#FAF7F2] cursor-pointer"
              >
                <span>{t("webAdminMovePaidToVaultBtn", "Vault Paid")}</span>
              </button>
            )}
          </div>
        </div>
      </div>

      {statusMsg && (
        <div className="folio-bento p-4 text-sm font-semibold text-coral flex items-center justify-between gap-2">
          <span>{statusMsg}</span>
          <button type="button" onClick={() => setStatusMsg("")} className="cursor-pointer">
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        <aside className="lg:col-span-3 folio-bento p-3 space-y-1 lg:sticky lg:top-20">
          {tabs.map((tItem) => {
            const Icon = tItem.icon;
            const active = effectiveTab === tItem.id;
            return (
              <button
                key={tItem.id}
                type="button"
                onClick={() => setTab(tItem.id)}
                className={`w-full flex items-center gap-2.5 rounded-[12px] px-3 py-2 text-xs sm:text-sm font-semibold text-left cursor-pointer transition-colors ${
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
          {/* LIVE SUPPORT DESK */}
          {effectiveTab === "support" && canLiveSupport && (
            <WebAdminLiveSupportDesk
              staffAccess={staffAccess}
              initialTicketId={initialTicketId}
            />
          )}

          {/* RBAC STAFF ROLES MANAGER (SUPER ADMIN ONLY) */}
          {effectiveTab === "roles" && isSuperAdmin && <WebAdminRbacRolesPanel />}

          {/* 1. DASHBOARD (1 single-doc read on mount + Role-scoped KPI cards) */}
          {effectiveTab === "dashboard" && (
            <div className="space-y-6">
              {isSuperAdmin && (
                <WebAdminDashboardExtras
                  initialRetryCount={Number(platformStats.retryQueue || 0)}
                />
              )}
              <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
                {roleScopedKpis.map((kpi) => (
                  <button
                    key={kpi.key}
                    type="button"
                    onClick={() => setTab(kpi.targetTab)}
                    className="folio-bento p-5 text-left hover:border-coral transition-colors cursor-pointer"
                  >
                    <div className="folio-mono text-xs text-ink-muted uppercase">{kpi.label}</div>
                    <div
                      className={`folio-display text-2xl font-bold mt-1 ${
                        kpi.accent ? "text-coral" : ""
                      }`}
                    >
                      {kpi.value}
                    </div>
                  </button>
                ))}
              </div>

              {/* Role-Scoped Quick Management Actions */}
              <div className="folio-bento p-6 space-y-4">
                <h2 className="folio-display text-lg font-bold">
                  {t("webAdminQuickActionsTitle", "Quick Admin Actions")}
                </h2>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  {canBulkPush && (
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
                  )}
                  {canLiveSupport && (
                    <button
                      type="button"
                      onClick={() => setTab("support")}
                      className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                    >
                      <Headphones className="h-5 w-5 text-coral shrink-0" />
                      <div>
                        <div className="text-sm font-bold">
                          {t("adminV2ModLiveSupport", "Live Support Desk")}
                        </div>
                        <div className="text-xs text-ink-muted">
                          {t(
                            "webAdminQuickLiveSupportDesc",
                            "Claim and resolve incoming reader & writer support tickets"
                          )}
                        </div>
                      </div>
                    </button>
                  )}
                  {canEditorial && (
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
                  )}
                  {(isSuperAdmin || canEditorial) && (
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
                  )}
                  {canFinance && (
                    <button
                      type="button"
                      onClick={() => setTab("withdrawals")}
                      className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                    >
                      <Coins className="h-5 w-5 text-coral shrink-0" />
                      <div>
                        <div className="text-sm font-bold">
                          {t("webAdminWithdrawalRequestsTitle", "Withdrawal Requests")}
                        </div>
                        <div className="text-xs text-ink-muted">
                          {t("webAdminQuickFinanceDesc", "Approve payouts, inspect store sales & economy")}
                        </div>
                      </div>
                    </button>
                  )}
                  {canConfig && (
                    <button
                      type="button"
                      onClick={() => setTab("config")}
                      className="folio-bento-elevated p-4 flex items-center gap-3 text-left hover:border-coral transition-colors cursor-pointer"
                    >
                      <Settings2 className="h-5 w-5 text-petrol shrink-0" />
                      <div>
                        <div className="text-sm font-bold">
                          {isSuperAdmin
                            ? t("webAdminMaintenanceConfigTitle", "Maintenance Mode & Platform Settings")
                            : canFinance
                              ? t("adminEconTitle", "Codex Coin Economy Settings")
                              : t("webAdminHomeSectionsTitle", "Homepage Showcase Sections")}
                        </div>
                        <div className="text-xs text-ink-muted">
                          {t("webAdminMaintenanceConfigDesc", "Home sections, economy, and system switches")}
                        </div>
                      </div>
                    </button>
                  )}
                </div>
              </div>
            </div>
          )}

          {/* 2. ANALYTICS & STATS */}
          {effectiveTab === "stats" && canUsers && (
            <div className="space-y-5">
              <div className="folio-bento p-3 flex flex-wrap items-center justify-between gap-2">
                <div className="flex flex-wrap gap-2">
                  {[
                    { id: "overview", label: t("webAdminStatsOverview", "General Overview") },
                    { id: "stories", label: t("webAdminStatsPopularStories", "Popular Stories") },
                    { id: "users", label: t("webAdminStatsTopWriters", "Leading Writers") },
                    {
                      id: "demographics",
                      label: t("webAdminStatsGenreLangDist", "Genre & Language Distribution"),
                    },
                  ].map((sub) => (
                    <button
                      key={sub.id}
                      type="button"
                      onClick={() => setStatsView(sub.id as typeof statsView)}
                      className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer ${
                        statsView === sub.id ? "folio-btn-coral" : "folio-btn-outline"
                      }`}
                    >
                      {sub.label}
                    </button>
                  ))}
                </div>
                <button
                  type="button"
                  disabled={tabLoading.stats}
                  onClick={() => {
                    loadedTabsRef.current.delete("_stories");
                    void loadStats();
                  }}
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer inline-flex items-center gap-1"
                >
                  <RefreshCw className={`h-3.5 w-3.5 ${tabLoading.stats ? "animate-spin" : ""}`} />
                  {t("refresh", "Refresh")}
                </button>
              </div>

              {statsView === "overview" && (
                <div className="grid grid-cols-2 sm:grid-cols-3 gap-4">
                  {[
                    {
                      label: t("adminV2KpiTotalUsers", "TOTAL USERS"),
                      val: formatLocaleNumber(
                        Number(platformStats.users || usersList.length),
                        locale
                      ),
                    },
                    {
                      label: t("webAdminPublishedStoriesUpper", "PUBLISHED STORIES"),
                      val: formatLocaleNumber(
                        Number(platformStats.publishedStories ?? storiesList.length),
                        locale
                      ),
                    },
                    {
                      label: t("webAdminTotalReadsUpper", "TOP-60 READS"),
                      val: formatLocaleNumber(statsAnalytics.totalViews, locale),
                    },
                    {
                      label: t("webAdminTotalLikesUpper", "TOP-60 LIKES"),
                      val: formatLocaleNumber(statsAnalytics.totalLikes, locale),
                    },
                    {
                      label: t("webAdminTotalCommentsUpper", "TOP-60 COMMENTS"),
                      val: formatLocaleNumber(statsAnalytics.totalComments, locale),
                    },
                    {
                      label: t("discussions", "Discussions").toUpperCase(),
                      val: formatLocaleNumber(discussionsCount, locale),
                    },
                    ...(isSuperAdmin
                      ? [
                          {
                            label: t("codyTitle", "Cody's").toUpperCase(),
                            val: formatLocaleNumber(codysCount, locale),
                          },
                        ]
                      : []),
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
                      {(cachedTopStories.length > 0
                        ? cachedTopStories
                        : storiesList.slice(0, 15)
                      ).map((s, i) => (
                        <div key={s.id} className="py-2 flex justify-between text-sm gap-2">
                          <Link
                            prefetch={false}
                            href={`/story/${s.id}`}
                            className="truncate hover:text-coral"
                          >
                            {i + 1}. {String(s.title || "")}
                          </Link>
                          <span className="folio-mono text-xs text-coral shrink-0">
                            {formatLocaleNumber(
                              Number(
                                s.views ??
                                  (s.stats as Record<string, unknown>)?.views ??
                                  0
                              ),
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
                          <Link
                            prefetch={false}
                            href={`/story/${s.id}`}
                            className="truncate hover:text-coral"
                          >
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
                        <Link
                          prefetch={false}
                          href={`/user/${u.id}`}
                          className="font-semibold hover:text-coral"
                        >
                          {i + 1}. {String(u.name || t("webUserDefault", "User"))}{" "}
                          {String(u.username || "")}
                        </Link>
                        <span className="folio-mono text-xs text-coral">
                          {formatLocaleNumber(
                            Number(u.followers ?? u.followerCount ?? 0),
                            locale
                          )}{" "}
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

          {/* 3. USERS MANAGEMENT (Paginated limit(30) + `adminSearchDirectory` + RBAC Callables + Admin Delete Guard) */}
          {effectiveTab === "users" && canUsers && (
            <div className="folio-bento p-6 space-y-4">
              {isSuperAdmin && <WebAdminUsersExtras />}

              <div className="flex flex-wrap items-center justify-between gap-2">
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
                      className={`folio-btn !py-1.5 !px-3 !text-xs cursor-pointer ${
                        userFilterMode === f.id ? "folio-btn-coral" : "folio-btn-outline"
                      }`}
                    >
                      {f.label}
                    </button>
                  ))}
                </div>
                <button
                  type="button"
                  disabled={tabLoading.users}
                  onClick={() =>
                    userFilter.trim()
                      ? void searchUsersServer(userFilter)
                      : void loadUsersPage({ append: false })
                  }
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer inline-flex items-center gap-1"
                >
                  <RefreshCw className={`h-3.5 w-3.5 ${tabLoading.users ? "animate-spin" : ""}`} />
                  {t("refresh", "Refresh")}
                </button>
              </div>

              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  lastSearchedTermRef.current = userFilter.trim();
                  void searchUsersServer(userFilter);
                }}
                className="flex gap-2"
              >
                <div className="relative flex-1">
                  <Search className="pointer-events-none absolute left-3 top-3 h-4 w-4 text-ink-muted" />
                  <input
                    type="search"
                    value={userFilter}
                    onChange={(e) => setUserFilter(e.target.value)}
                    placeholder={t(
                      "webAdminFilterUsersPlaceholder",
                      "Search server directory by name, @username, or UID..."
                    )}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
                  />
                </div>
                <button
                  type="submit"
                  disabled={tabLoading.users}
                  className="folio-btn folio-btn-coral h-10 !px-4 !text-xs cursor-pointer"
                >
                  {t("search", "Search")}
                </button>
              </form>

              <div className="flex items-center justify-between text-[11px] folio-mono text-ink-muted">
                <span>
                  {isServerUserSearch
                    ? `Server search (${filteredUsers.length} results)`
                    : `Loaded ${filteredUsers.length} users (page size 30)`}
                </span>
                {isServerUserSearch && (
                  <button
                    type="button"
                    onClick={() => {
                      lastSearchedTermRef.current = "";
                      setUserFilter("");
                      void loadUsersPage({ append: false });
                    }}
                    className="text-coral hover:underline cursor-pointer"
                  >
                    {t("webResetSearchBtn", "Reset Search")}
                  </button>
                )}
              </div>

              <div className="divide-y divide-border-subtle max-h-[620px] overflow-y-auto">
                {filteredUsers.map((u) => {
                  const protectedAdmin = isProtectedAdminUser(u, user.uid);
                  return (
                    <div
                      key={u.id}
                      className="py-3.5 flex flex-wrap items-center justify-between gap-3 text-sm"
                    >
                      <div className="min-w-0 space-y-0.5">
                        <div className="flex items-center gap-1.5 flex-wrap">
                          <Link
                            prefetch={false}
                            href={`/user/${u.id}`}
                            className="font-bold hover:text-coral"
                          >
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
                          {protectedAdmin && (
                            <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-petrol/15 text-petrol font-bold">
                              STAFF
                            </span>
                          )}
                          {u.isBanned === true && (
                            <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-[var(--status-danger)] text-white">
                              {t("webAdminBannedUpper", "BANNED")}
                            </span>
                          )}
                        </div>
                        <div className="folio-mono text-xs text-ink-muted">
                          {String(u.username || "")} · {t("coin", "Coin")}:{" "}
                          {Number(u.codexCoins || 0)}
                          {u.joinIndex ? ` · #${Number(u.joinIndex)}` : ""}
                          {u.joinIndexPinned ? ` (${t("webPinnedLabel", "Pinned")})` : ""} ·{" "}
                          {String(u.role || "user")}
                        </div>
                      </div>

                      <div className="flex flex-wrap items-center gap-1.5">
                        {isSuperAdmin && (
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
                        )}
                        {(isSuperAdmin || canFinance) && (
                          <button
                            type="button"
                            onClick={() => {
                              setCoinModalUser(u);
                              setCoinGiftAmount(50);
                              setCoinGiftReason("");
                            }}
                            className="folio-badge hover:border-coral cursor-pointer inline-flex items-center gap-1"
                            title={t("webAdminAddRemoveCoinsTitle", "Add / Remove Coins")}
                          >
                            <Coins className="h-3 w-3 text-coral" /> {t("coin", "Coin")}
                          </button>
                        )}
                        {isSuperAdmin && (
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
                        )}
                        {(isSuperAdmin || canEditorial) && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() =>
                              void reviewCreatorApp(u, "verification", u.isVerified !== true)
                            }
                            className={`folio-badge cursor-pointer ${
                              u.isVerified ? "folio-badge-coral" : "hover:border-coral"
                            }`}
                          >
                            {u.isVerified
                              ? t("webAdminRemoveVerifyBtn", "Unverify")
                              : t("webAdminVerifyBadgeBtn", "Verify")}
                          </button>
                        )}
                        {(isSuperAdmin || canFinance) && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={async () => {
                              const currentlyActive = isActivePremiumUser(u);
                              const nextPremium = !currentlyActive;
                              setBusy(true);
                              try {
                                const fn = httpsCallable(functions, "adminManageUserGovernance");
                                await fn({
                                  targetUid: u.id,
                                  action: "set_premium",
                                  isPremium: nextPremium,
                                  days: 30,
                                });
                                const nextExp = nextPremium
                                  ? new Date(Date.now() + 30 * 24 * 60 * 60 * 1000)
                                  : null;
                                setUsersList((prev) =>
                                  prev.map((x) =>
                                    x.id === u.id
                                      ? { ...x, isPremium: nextPremium, premiumExpiryDate: nextExp }
                                      : x
                                  )
                                );
                                setStatusMsg(t("success", "Premium status updated."));
                              } catch (err) {
                                setStatusMsg(err instanceof Error ? err.message : String(err));
                              } finally {
                                setBusy(false);
                              }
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
                        )}
                        {isSuperAdmin && (
                          <button
                            type="button"
                            onClick={() => setTab("roles")}
                            className="folio-badge hover:border-coral cursor-pointer"
                          >
                            {t("adminV2AssignRolesTitle", "RBAC Roles")}
                          </button>
                        )}
                        {(isSuperAdmin || canModeration) && !protectedAdmin && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={async () => {
                              const nextBan = u.isBanned !== true;
                              setBusy(true);
                              try {
                                const call = httpsCallable(functions, "adminSetUserBanStatus");
                                await call({
                                  targetUid: u.id,
                                  isBanned: nextBan,
                                  suspendDays: 0,
                                  reason: nextBan ? "Admin action from Web Users panel" : "",
                                });
                                setUsersList((prev) =>
                                  prev.map((x) =>
                                    x.id === u.id ? { ...x, isBanned: nextBan } : x
                                  )
                                );
                                setStatusMsg(
                                  nextBan
                                    ? t(
                                        "webAdminUserSuspendedMsg",
                                        "Account suspended & Auth revoked."
                                      )
                                    : t(
                                        "webAdminUserUnbannedMsg",
                                        "Suspension lifted & Auth restored."
                                      )
                                );
                              } catch (err) {
                                setStatusMsg(err instanceof Error ? err.message : String(err));
                              } finally {
                                setBusy(false);
                              }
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
                        )}
                        {isSuperAdmin && !protectedAdmin && (
                          <button
                            type="button"
                            onClick={() => setDeleteUserModal(u)}
                            className="text-[var(--status-danger)] cursor-pointer p-1"
                            title={t("webAdminDeleteUserTitle", "Delete User")}
                          >
                            <Trash2 className="h-4 w-4" />
                          </button>
                        )}
                      </div>
                    </div>
                  );
                })}
              </div>

              {usersHasMore && !isServerUserSearch && (
                <div className="pt-2 flex justify-center">
                  <button
                    type="button"
                    disabled={tabLoading.users}
                    onClick={() => void loadUsersPage({ append: true })}
                    className="folio-btn folio-btn-outline !py-2 !px-5 !text-xs cursor-pointer"
                  >
                    {tabLoading.users ? "..." : t("loadMore", "Load More Users (+30)")}
                  </button>
                </div>
              )}
            </div>
          )}

          {/* 4. SALES */}
          {effectiveTab === "sales" && canFinance && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <div className="flex items-center gap-2">
                  <h2 className="folio-display text-xl font-bold">
                    {t("webAdminSalesRecordsTitle", "Sales Records")} ({filteredSales.length})
                  </h2>
                  <button
                    type="button"
                    onClick={exportSalesCsv}
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs inline-flex items-center gap-1 cursor-pointer"
                  >
                    <Download className="h-3.5 w-3.5" />
                    <span>{t("adminV2ExportCsvBtn", "Export CSV")}</span>
                  </button>
                  <button
                    type="button"
                    disabled={tabLoading.sales}
                    onClick={() => void loadSales()}
                    className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                  >
                    <RefreshCw
                      className={`h-3.5 w-3.5 ${tabLoading.sales ? "animate-spin" : ""}`}
                    />
                  </button>
                </div>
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
          {effectiveTab === "withdrawals" && canFinance && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminWithdrawalRequestsTitle", "Withdrawal Requests")}
                </h2>
                <div className="flex flex-wrap gap-1.5 items-center">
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
                      className={`folio-btn !py-1 !px-3 !text-xs cursor-pointer ${
                        wdFilter === f.id ? "folio-btn-coral" : "folio-btn-outline"
                      }`}
                    >
                      {f.label}
                    </button>
                  ))}
                  <button
                    type="button"
                    disabled={tabLoading.withdrawals}
                    onClick={() => void loadWithdrawals()}
                    className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-xs cursor-pointer"
                  >
                    <RefreshCw
                      className={`h-3.5 w-3.5 ${tabLoading.withdrawals ? "animate-spin" : ""}`}
                    />
                  </button>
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
                    <div
                      key={w.id}
                      className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3"
                    >
                      <div className="text-sm space-y-0.5">
                        <div className="flex items-center gap-2">
                          <strong>{String(w.fullName || "")}</strong>
                          {w.verifiedIban === true && (
                            <span className="folio-mono text-[10px] rounded px-1.5 py-0.5 bg-emerald-500/15 text-emerald-600">
                              {t("webAdminMod97VerifiedUpper", "MOD-97 VERIFIED")}
                            </span>
                          )}
                        </div>
                        <div className="folio-mono text-xs">
                          {String(w.iban || w.paymentInfo || "")}
                        </div>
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
                            disabled={busy}
                            onClick={() => {
                              setWithdrawalModal({ action: "approve", item: w });
                              setWithdrawalNote("");
                            }}
                            className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                          >
                            <Check className="h-3.5 w-3.5" /> {t("approve", "Approve")}
                          </button>
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() => {
                              setWithdrawalModal({ action: "reject", item: w });
                              setWithdrawalNote("");
                            }}
                            className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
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

          {/* 6b. FOUNDING AUTHORS (FIRST 100 VERIFIED AUTHORS PROGRAM) */}
          {effectiveTab === "founding_authors" && canEditorial && (
            <FoundingAuthorsTab onStatus={setStatusMsg} />
          )}

          {/* 6. VERIFICATIONS (`adminReviewCreatorApplication` callable) */}
          {effectiveTab === "verifications" && canEditorial && (
            <div className="folio-bento p-6 space-y-3">
              <div className="flex items-center justify-between gap-2">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminVerifiedAppsTitle", "Verified Writer Applications")}
                </h2>
                <button
                  type="button"
                  disabled={tabLoading.verifications}
                  onClick={() => void loadVerifications()}
                  className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                >
                  <RefreshCw
                    className={`h-3.5 w-3.5 ${tabLoading.verifications ? "animate-spin" : ""}`}
                  />
                </button>
              </div>
              {verifUsers.length === 0 ? (
                <p className="text-sm text-ink-muted">
                  {t("webAdminNoPendingApps", "No pending applications.")}
                </p>
              ) : (
                verifUsers.map((u) => (
                  <div
                    key={u.id}
                    className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3"
                  >
                    <div>
                      <Link
                        prefetch={false}
                        href={`/user/${u.id}`}
                        className="font-bold text-sm hover:text-coral"
                      >
                        {String(u.name || u.id)}
                      </Link>
                      <div className="folio-mono text-xs text-ink-muted">
                        {String(u.username || "")} · {String(u.email || "")}
                      </div>
                    </div>
                    <div className="flex gap-2">
                      {isSuperAdmin && (
                        <button
                          type="button"
                          onClick={() =>
                            setDirectNotifUser({
                              uid: u.id,
                              name: String(u.name || u.username || u.id),
                            })
                          }
                          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                        >
                          <Send className="h-3.5 w-3.5" /> {t("webAdminMessageBtn", "Message")}
                        </button>
                      )}
                      <button
                        type="button"
                        disabled={busy}
                        onClick={() => void reviewCreatorApp(u, "verification", true)}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                      >
                        {t("webAdminApproveVerifyBtn", "Approve Verification")}
                      </button>
                      <button
                        type="button"
                        disabled={busy}
                        onClick={() => {
                          setRejectAppModal({ kind: "verification", userRow: u });
                          setRejectAppReason("");
                        }}
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                      >
                        {t("reject", "Reject")}
                      </button>
                    </div>
                  </div>
                ))
              )}
            </div>
          )}

          {/* 7. AUTHOR SUBSCRIPTIONS (`adminReviewCreatorApplication` callable) */}
          {effectiveTab === "subscriptions" && canEditorial && (
            <div className="folio-bento p-6 space-y-3">
              <div className="flex items-center justify-between gap-2">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminSubAppsTitle", "Writer Subscription Applications")}
                </h2>
                <button
                  type="button"
                  disabled={tabLoading.subscriptions}
                  onClick={() => void loadSubscriptions()}
                  className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                >
                  <RefreshCw
                    className={`h-3.5 w-3.5 ${tabLoading.subscriptions ? "animate-spin" : ""}`}
                  />
                </button>
              </div>
              {subUsers.length === 0 ? (
                <p className="text-sm text-ink-muted">
                  {t("webAdminNoPendingApps", "No pending applications.")}
                </p>
              ) : (
                subUsers.map((u) => (
                  <div
                    key={u.id}
                    className="folio-bento-elevated p-4 flex flex-wrap justify-between items-center gap-3"
                  >
                    <div>
                      <Link
                        prefetch={false}
                        href={`/user/${u.id}`}
                        className="font-bold text-sm hover:text-coral"
                      >
                        {String(u.name || u.id)}
                      </Link>
                      <div className="folio-mono text-xs text-ink-muted">
                        {String(u.username || "")}
                      </div>
                    </div>
                    <div className="flex gap-2">
                      <button
                        type="button"
                        disabled={busy}
                        onClick={() => void reviewCreatorApp(u, "subscription", true)}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                      >
                        {t("approve", "Approve")}
                      </button>
                      <button
                        type="button"
                        disabled={busy}
                        onClick={() => {
                          setRejectAppModal({ kind: "subscription", userRow: u });
                          setRejectAppReason("");
                        }}
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                      >
                        {t("reject", "Reject")}
                      </button>
                    </div>
                  </div>
                ))
              )}
            </div>
          )}

          {/* 8. FEATURED STORIES BY LANGUAGE (60 languages supported) */}
          {effectiveTab === "featured" && canEditorial && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminFeaturedShowcaseHeading", "Featured Showcase ({lang} · {count} works)", {
                    lang: featuredLang.toUpperCase(),
                    count: currentFeaturedIds.length,
                  })}
                </h2>
                <div className="flex items-center gap-2">
                  <WebAdminFeaturedCleanup
                    activeLang={featuredLang}
                    onCleaned={(updated) => {
                      if (updated) setFeaturedDoc(updated);
                    }}
                  />
                  <button
                    type="button"
                    disabled={tabLoading.featured}
                    onClick={() => void loadFeatured(true)}
                    className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                  >
                    <RefreshCw
                      className={`h-3.5 w-3.5 ${tabLoading.featured ? "animate-spin" : ""}`}
                    />
                  </button>
                </div>
              </div>

              <div className="flex flex-wrap items-center gap-2">
                {FEATURED_QUICK_LANGUAGES.map((lang) => (
                  <button
                    key={lang.code}
                    type="button"
                    onClick={() => setFeaturedLang(lang.code)}
                    className={`folio-btn !py-1.5 !px-3 !text-xs cursor-pointer ${
                      featuredLang === lang.code ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {lang.label}
                  </button>
                ))}
                <WebAdminLanguageSelect
                  value={featuredLang}
                  onChange={setFeaturedLang}
                  ariaLabel="All 60 Featured Languages"
                  className="h-8 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
                />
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
                    <div
                      key={s.id}
                      className="py-2.5 flex justify-between items-center text-sm gap-3"
                    >
                      <div className="min-w-0">
                        <div className="font-semibold truncate">{String(s.title || "")}</div>
                        <div className="folio-mono text-xs text-ink-muted">
                          {String(s.authorName || "")} · {String(s.language || "tr").toUpperCase()}
                        </div>
                      </div>
                      <button
                        type="button"
                        onClick={() => toggleFeatured(s.id)}
                        className={`folio-btn !py-1.5 !px-3 !text-xs shrink-0 cursor-pointer ${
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

          {/* 9. EDITOR PICKS / FEATURED PLAYLISTS (Full CRUD + Reorder) */}
          {effectiveTab === "playlists" && canEditorial && (
            <div className="space-y-5">
              <WebAdminEditorPicksExtras
                onImported={(newPl) => {
                  if (newPl) setPlaylists((prev) => [newPl, ...prev]);
                }}
              />
              <div className="folio-bento p-6 space-y-4">
                <div className="flex items-center justify-between gap-2">
                  <h2 className="folio-display text-xl font-bold">
                    {t("webAdminEditorPicksTitle", "Editor's Pick Collections")}
                  </h2>
                  <button
                    type="button"
                    disabled={tabLoading.playlists}
                    onClick={() => void loadPlaylists(false)}
                    className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                  >
                    <RefreshCw
                      className={`h-3.5 w-3.5 ${tabLoading.playlists ? "animate-spin" : ""}`}
                    />
                  </button>
                </div>

                <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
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
                  <input
                    type="number"
                    value={plPriority}
                    onChange={(e) => setPlPriority(e.target.value)}
                    placeholder="Priority"
                    className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                  />
                  <div className="flex gap-1.5">
                    <button
                      type="button"
                      onClick={async () => {
                        if (!plTitle.trim()) return;
                        const prio = Number(plPriority) || 1;
                        if (editingPlaylistMetaId) {
                          await updateDoc(doc(db, "featured_playlists", editingPlaylistMetaId), {
                            title: plTitle.trim(),
                            description: plDesc.trim(),
                            priority: prio,
                            updatedAt: serverTimestamp(),
                          });
                          setPlaylists((prev) =>
                            prev
                              .map((x) =>
                                x.id === editingPlaylistMetaId
                                  ? {
                                      ...x,
                                      title: plTitle.trim(),
                                      description: plDesc.trim(),
                                      priority: prio,
                                    }
                                  : x
                              )
                              .sort((a, b) => Number(b.priority || 0) - Number(a.priority || 0))
                          );
                          setEditingPlaylistMetaId(null);
                        } else {
                          const newItem = {
                            title: plTitle.trim(),
                            description: plDesc.trim(),
                            storyIds: [] as string[],
                            priority: prio,
                            isActive: true,
                          };
                          const ref = await addDoc(collection(db, "featured_playlists"), {
                            ...newItem,
                            createdAt: serverTimestamp(),
                          });
                          setPlaylists((prev) =>
                            [{ id: ref.id, ...newItem }, ...prev].sort(
                              (a, b) => Number(b.priority || 0) - Number(a.priority || 0)
                            )
                          );
                        }
                        setPlTitle("");
                        setPlDesc("");
                        setPlPriority("1");
                      }}
                      className="folio-btn folio-btn-coral h-10 !text-xs flex-1 cursor-pointer"
                    >
                      {editingPlaylistMetaId ? (
                        <Check className="h-3.5 w-3.5" />
                      ) : (
                        <Plus className="h-3.5 w-3.5" />
                      )}{" "}
                      {editingPlaylistMetaId
                        ? t("save", "Save")
                        : t("webAdminAddPickBtn", "Add Pick")}
                    </button>
                    {editingPlaylistMetaId && (
                      <button
                        type="button"
                        onClick={() => {
                          setEditingPlaylistMetaId(null);
                          setPlTitle("");
                          setPlDesc("");
                          setPlPriority("1");
                        }}
                        className="folio-btn folio-btn-outline h-10 !px-2.5 cursor-pointer"
                      >
                        <X className="h-3.5 w-3.5" />
                      </button>
                    )}
                  </div>
                </div>

                <div className="divide-y divide-border-subtle">
                  {playlists.map((pl) => {
                    const storyCount = Array.isArray(pl.storyIds) ? pl.storyIds.length : 0;
                    const active = pl.isActive !== false;
                    return (
                      <div
                        key={pl.id}
                        className="py-3 flex flex-wrap justify-between items-center gap-3 text-sm"
                      >
                        <div>
                          <div className="font-bold">
                            {String(pl.title || "")}{" "}
                            <span className="folio-mono text-[10px] text-coral">
                              (P:{Number(pl.priority || 0)})
                            </span>
                          </div>
                          <div className="folio-mono text-xs text-ink-muted">
                            {t("webListStoriesVisibilityCount", "{count} stories · {visibility}", {
                              count: storyCount,
                              visibility: active
                                ? t("webPublishedLabel", "Published")
                                : t("webInactiveLabel", "Inactive"),
                            })}
                          </div>
                        </div>
                        <div className="flex flex-wrap gap-2 items-center">
                          <button
                            type="button"
                            onClick={() => {
                              setEditingPlaylistMetaId(pl.id);
                              setPlTitle(String(pl.title || ""));
                              setPlDesc(String(pl.description || ""));
                              setPlPriority(String(pl.priority ?? 1));
                            }}
                            className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-xs cursor-pointer"
                            title={t("edit", "Edit")}
                          >
                            <Pencil className="h-3.5 w-3.5" />
                          </button>
                          <button
                            type="button"
                            onClick={() =>
                              setEditingPlaylistId((cur) => (cur === pl.id ? null : pl.id))
                            }
                            className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs cursor-pointer"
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
                              setPlaylists((prev) =>
                                prev.map((x) => (x.id === pl.id ? { ...x, isActive: !active } : x))
                              );
                            }}
                            className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs cursor-pointer"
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
                              setPlaylists((prev) => prev.filter((x) => x.id !== pl.id));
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
                      {t("webAdminAddRemovePickStories", "Add / Remove / Reorder Stories")}:{" "}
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

                  {/* Current ordered story IDs with Up/Down reorder */}
                  {Array.isArray(activeEditingPlaylist.storyIds) &&
                    activeEditingPlaylist.storyIds.length > 0 && (
                      <div className="rounded-[12px] border border-border-subtle bg-elevated/40 divide-y divide-border-subtle">
                        {activeEditingPlaylist.storyIds.map(String).map((sid, idx, arr) => {
                          const found = storiesList.find((s) => s.id === sid);
                          const moveStory = async (delta: -1 | 1) => {
                            const target = idx + delta;
                            if (target < 0 || target >= arr.length) return;
                            const nextIds = [...arr];
                            const [moved] = nextIds.splice(idx, 1);
                            nextIds.splice(target, 0, moved);
                            await updateDoc(
                              doc(db, "featured_playlists", activeEditingPlaylist.id),
                              { storyIds: nextIds }
                            );
                            setPlaylists((prev) =>
                              prev.map((x) =>
                                x.id === activeEditingPlaylist.id
                                  ? { ...x, storyIds: nextIds }
                                  : x
                              )
                            );
                          };
                          return (
                            <div
                              key={sid}
                              className="px-3 py-2 flex items-center justify-between gap-2 text-xs"
                            >
                              <span className="truncate font-semibold">
                                #{idx + 1} · {found ? String(found.title || sid) : sid}
                              </span>
                              <div className="flex items-center gap-1 shrink-0">
                                <button
                                  type="button"
                                  disabled={idx === 0}
                                  onClick={() => void moveStory(-1)}
                                  className="rounded border border-border-subtle p-1 disabled:opacity-35 cursor-pointer"
                                >
                                  <ArrowUp className="h-3 w-3" />
                                </button>
                                <button
                                  type="button"
                                  disabled={idx === arr.length - 1}
                                  onClick={() => void moveStory(1)}
                                  className="rounded border border-border-subtle p-1 disabled:opacity-35 cursor-pointer"
                                >
                                  <ArrowDown className="h-3 w-3" />
                                </button>
                                <button
                                  type="button"
                                  onClick={async () => {
                                    await updateDoc(
                                      doc(db, "featured_playlists", activeEditingPlaylist.id),
                                      { storyIds: arrayRemove(sid) }
                                    );
                                    setPlaylists((prev) =>
                                      prev.map((x) =>
                                        x.id === activeEditingPlaylist.id
                                          ? {
                                              ...x,
                                              storyIds: arr.filter((id) => id !== sid),
                                            }
                                          : x
                                      )
                                    );
                                  }}
                                  className="rounded border border-red-500/30 p-1 text-red-500 cursor-pointer"
                                >
                                  <Trash2 className="h-3 w-3" />
                                </button>
                              </div>
                            </div>
                          );
                        })}
                      </div>
                    )}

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
                                setPlaylists((prev) =>
                                  prev.map((x) => {
                                    if (x.id !== activeEditingPlaylist.id) return x;
                                    const cur = Array.isArray(x.storyIds)
                                      ? x.storyIds.map(String)
                                      : [];
                                    return {
                                      ...x,
                                      storyIds: inPl
                                        ? cur.filter((id) => id !== s.id)
                                        : [...cur, s.id],
                                    };
                                  })
                                );
                              }}
                              className={`folio-btn !py-1 !px-3 !text-xs cursor-pointer ${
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

          {/* 10. DAILY QUOTES (ALL 60 SUPPORTED LANGUAGES) */}
          {effectiveTab === "quotes" && canEditorial && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex items-center justify-between gap-2">
                <h2 className="folio-display text-xl font-bold">
                  {t("webAdminDailyQuotesTitle", "Quotes of the Day")} (60 Lang)
                </h2>
                <button
                  type="button"
                  disabled={tabLoading.quotes}
                  onClick={() => void loadDailyQuotes()}
                  className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                >
                  <RefreshCw
                    className={`h-3.5 w-3.5 ${tabLoading.quotes ? "animate-spin" : ""}`}
                  />
                </button>
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-5 gap-2">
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
                <WebAdminLanguageSelect
                  value={quoteLang}
                  onChange={setQuoteLang}
                  ariaLabel="Daily Quote Language (60 Languages)"
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
                />
                <button
                  type="button"
                  onClick={async () => {
                    if (!quoteText.trim()) return;
                    const newQuote = {
                      quote: quoteText.trim(),
                      author: quoteAuthor.trim() || "Codex",
                      language: quoteLang,
                      isActive: true,
                    };
                    const ref = await addDoc(collection(db, "daily_quotes"), {
                      ...newQuote,
                      createdAt: serverTimestamp(),
                    });
                    setQuotes((prev) => [{ id: ref.id, ...newQuote }, ...prev]);
                    setQuoteText("");
                    setQuoteAuthor("");
                  }}
                  className="folio-btn folio-btn-coral h-10 !text-xs cursor-pointer"
                >
                  {t("add", "Add")}
                </button>
              </div>
              <div className="divide-y divide-border-subtle">
                {quotes.map((qItem) => (
                  <div
                    key={qItem.id}
                    className="py-3 flex justify-between items-center text-sm gap-4"
                  >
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
                        className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-xs cursor-pointer"
                        title={t("webAdminPinQuoteTooltip", "Pin as homepage Quote of the Day")}
                      >
                        <Pin className="h-3.5 w-3.5 text-coral" /> {t("webAdminPinBtn", "Pin")}
                      </button>
                      <button
                        type="button"
                        onClick={async () => {
                          await deleteDoc(doc(db, "daily_quotes", qItem.id));
                          setQuotes((prev) => prev.filter((x) => x.id !== qItem.id));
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
          {effectiveTab === "popups" && canEditorial && (
            <div className="space-y-6">
              <WebAdminNewsSection />
              <WebAdminPopupsManager />
            </div>
          )}

          {/* 12. FEEDBACK & NOTIFICATIONS (Bulk Push HIDDEN from support_agent!) */}
          {effectiveTab === "feedback" && canFeedbackTab && (
            <div className="space-y-6">
              {/* Smart Curiosity Notification System (Super Admin only) */}
              {isSuperAdmin && (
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
              )}

              {/* Bulk Push Notification Composer — ONLY super_admin and editorial_admin (hidden from support_agent!) */}
              {canBulkPush && (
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
                    <WebAdminLanguageSelect
                      value={notifLang}
                      onChange={setNotifLang}
                      includeAll
                      allLabel="ALL (All 60 Languages)"
                      ariaLabel="Bulk Notification Target Language"
                      className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                    />
                    <button
                      type="submit"
                      disabled={busy}
                      className="folio-btn folio-btn-coral h-10 !text-xs cursor-pointer"
                    >
                      {t("webAdminSendBulkBtn", "Send Bulk Notification")}
                    </button>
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
              )}

              {/* User Feedback Inbox (support_agent & super_admin) */}
              {canFeedback && (
                <div className="folio-bento p-6 space-y-3">
                  <div className="flex items-center justify-between gap-2">
                    <h2 className="folio-display text-lg font-bold">
                      {t("webAdminUserFeedbackTitle", "User Feedback")} ({feedbacks.length})
                    </h2>
                    <button
                      type="button"
                      disabled={tabLoading.feedback}
                      onClick={() => void loadFeedback()}
                      className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                    >
                      <RefreshCw
                        className={`h-3.5 w-3.5 ${tabLoading.feedback ? "animate-spin" : ""}`}
                      />
                    </button>
                  </div>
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
                              setFeedbacks((prev) => prev.filter((x) => x.id !== f.id));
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
                                userRead: false,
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
                                    type: "feedback_reply",
                                    relatedId: f.id,
                                    timestamp: serverTimestamp(),
                                    isRead: false,
                                    needsUnreadIncrement: true,
                                  }
                                ).catch(() => {});
                              }
                              setFeedbacks((prev) =>
                                prev.map((x) =>
                                  x.id === f.id ? { ...x, reply: r, isRead: true } : x
                                )
                              );
                              setReplyDrafts((prev) => ({ ...prev, [f.id]: "" }));
                            }}
                            className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs cursor-pointer"
                          >
                            {t("webReplyAndNotifyBtn", "Reply & Notify")}
                          </button>
                        </div>
                      </div>
                    ))
                  )}
                </div>
              )}
            </div>
          )}

          {/* 12b. REPORTS MODERATION */}
          {effectiveTab === "reports" && canModeration && (
            <WebAdminReportsModerationPanel onMutated={loadPlatformStats} />
          )}

          {/* 13. COIN STORE PACKAGES */}
          {effectiveTab === "store" && canFinance && <AdminStoreTab onStatus={setStatusMsg} />}

          {/* 14. CONFIG, ECONOMY & HOME SECTIONS (Unlocked per RBAC role!) */}
          {effectiveTab === "config" && canConfig && (
            <div className="space-y-6">
              {isSuperAdmin && <WebAdminConfigExtras />}

              {isSuperAdmin && (
                <div className="folio-bento p-6 space-y-5">
                  <div className="flex items-center justify-between gap-2">
                    <h2 className="folio-display text-xl font-bold">
                      {t("webAdminPlatformGeneralSettings", "Platform General Settings")}
                    </h2>
                    <button
                      type="button"
                      disabled={tabLoading.config}
                      onClick={() => void loadConfig()}
                      className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                    >
                      <RefreshCw
                        className={`h-3.5 w-3.5 ${tabLoading.config ? "animate-spin" : ""}`}
                      />
                    </button>
                  </div>
                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-sm font-semibold">
                    {[
                      {
                        key: "maintenanceMode",
                        label: t(
                          "webAdminConfigMaintenanceMode",
                          "Maintenance Mode (Restrict Access)"
                        ),
                      },
                      {
                        key: "adsEnabled",
                        label: t("webAdminConfigAdsEnabled", "Ad Slots Active"),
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
                      placeholder={t(
                        "webAdminMaintenanceMsgPlaceholder",
                        "Maintenance mode message..."
                      )}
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
                      className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
                    >
                      {t("webAdminSaveMaintenanceMsgBtn", "Save Maintenance Message")}
                    </button>
                  </div>
                </div>
              )}

              {/* ECONOMY CONFIG — Unlocked for `finance_admin` AND `super_admin`! */}
              {(isSuperAdmin || canFinance) && (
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
                            coinUSD: economyDraft.baseCoinPriceUSD.toFixed(2),
                            payTL: economyDraft.coinPayoutTL.toFixed(3),
                            payUSD: economyDraft.coinPayoutUSD.toFixed(4),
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
                        value={economyDraft.netCoinValueTL}
                        onChange={(e) => {
                          const netTL = Number(e.target.value) || 0;
                          setEconomyDraft((p) => ({
                            ...p,
                            netCoinValueTL: netTL,
                            coinPayoutTL: Math.round(netTL * p.authorShare * 10000) / 10000,
                            foundingPayoutTL:
                              Math.round(netTL * p.foundingAuthorShare * 10000) / 10000,
                          }));
                        }}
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
                        value={economyDraft.netCoinValueUSD}
                        onChange={(e) => {
                          const netUSD = Number(e.target.value) || 0;
                          setEconomyDraft((p) => ({
                            ...p,
                            netCoinValueUSD: netUSD,
                            coinPayoutUSD: Math.round(netUSD * p.authorShare * 10000) / 10000,
                            foundingPayoutUSD:
                              Math.round(netUSD * p.foundingAuthorShare * 10000) / 10000,
                          }));
                        }}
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
                        onChange={(e) => {
                          const share = (Number(e.target.value) || 70) / 100;
                          setEconomyDraft((p) => ({
                            ...p,
                            authorShare: share,
                            coinPayoutTL: Math.round(p.netCoinValueTL * share * 10000) / 10000,
                            coinPayoutUSD: Math.round(p.netCoinValueUSD * share * 10000) / 10000,
                          }));
                        }}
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
                            minWithdrawTL: Number(e.target.value) || 250,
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
                            maxWriterSubTL: Number(e.target.value) || 225,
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
                        } catch (err) {
                          setStatusMsg(err instanceof Error ? err.message : String(err));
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
              )}

              {/* HOME SECTIONS — Unlocked for `editorial_admin` AND `super_admin`! */}
              {(isSuperAdmin || canEditorial) && (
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
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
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
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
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
              )}
            </div>
          )}

          {effectiveTab === "command" && canCommand && <WebAdminCommandCenter />}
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
              <button
                type="button"
                onClick={() => setRankModalUser(null)}
                className="cursor-pointer"
              >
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
              <button
                type="button"
                onClick={() => setRankModalUser(null)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral cursor-pointer">
                {t("save", "Save")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Coin Gift / Adjustment Modal (`adminManageUserGovernance`) */}
      {coinModalUser && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={giftCoinsToUser} className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("webAdminCoinActionLabel", "Coin Adjustment")}:{" "}
                {String(coinModalUser.name || coinModalUser.id)}
              </h3>
              <button
                type="button"
                onClick={() => setCoinModalUser(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="space-y-2.5 text-xs">
              <label className="block space-y-1">
                <span className="font-semibold text-ink-secondary">
                  {t("webAdminCoinDeltaLabel", "Coin Delta (+/-)")}
                </span>
                <input
                  type="number"
                  required
                  value={coinGiftAmount}
                  onChange={(e) => setCoinGiftAmount(Number(e.target.value))}
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono"
                />
              </label>
              <label className="block space-y-1">
                <span className="font-semibold text-ink-secondary">
                  {t("reason", "Audit Reason")}
                </span>
                <input
                  type="text"
                  value={coinGiftReason}
                  onChange={(e) => setCoinGiftReason(e.target.value)}
                  placeholder="Reward / Support refund / Adjustment..."
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-xs"
                />
              </label>
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCoinModalUser(null)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral cursor-pointer">
                {t("apply", "Apply")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Direct User Notification Modal */}
      {directNotifUser && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={sendDirectNotification}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("webAdminSendNotificationBtn", "Send Notification")}: {directNotifUser.name}
              </h3>
              <button
                type="button"
                onClick={() => setDirectNotifUser(null)}
                className="cursor-pointer"
              >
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
              <button
                type="button"
                onClick={() => setDirectNotifUser(null)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={busy} className="folio-btn folio-btn-coral cursor-pointer">
                {t("send", "Send")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Withdrawal Approve / Reject Inline Folio Modal */}
      {withdrawalModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={confirmWithdrawalAction}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {withdrawalModal.action === "approve"
                  ? t("approve", "Approve Withdrawal")
                  : t("reject", "Reject Withdrawal")}
              </h3>
              <button
                type="button"
                onClick={() => setWithdrawalModal(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="rounded-[10px] border border-border-subtle bg-elevated/60 p-3 text-xs space-y-1">
              <div className="font-bold">{String(withdrawalModal.item.fullName || "")}</div>
              <div className="folio-mono text-ink-muted">
                {Number(withdrawalModal.item.amount || 0)}{" "}
                {String(withdrawalModal.item.currency || "TL")} ·{" "}
                {String(withdrawalModal.item.iban || withdrawalModal.item.paymentInfo || "")}
              </div>
            </div>
            <input
              type="text"
              value={withdrawalNote}
              onChange={(e) => setWithdrawalNote(e.target.value)}
              placeholder={
                withdrawalModal.action === "approve"
                  ? t(
                      "webAdminTransferRefPlaceholder",
                      "Transfer / Receipt reference number (optional)"
                    )
                  : t("webAdminRejectionReasonPlaceholder", "Rejection reason (optional)")
              }
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setWithdrawalModal(null)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={busy}
                className={`folio-btn cursor-pointer ${
                  withdrawalModal.action === "reject"
                    ? "!bg-red-600 !text-white"
                    : "folio-btn-coral"
                }`}
              >
                {busy
                  ? "..."
                  : withdrawalModal.action === "approve"
                    ? t("approve", "Approve & Pay")
                    : t("reject", "Reject")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Creator Application Reject Inline Folio Modal */}
      {rejectAppModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={async (e) => {
              e.preventDefault();
              const target = rejectAppModal;
              setRejectAppModal(null);
              await reviewCreatorApp(target.userRow, target.kind, false, rejectAppReason);
            }}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("reject", "Reject Application")}
              </h3>
              <button
                type="button"
                onClick={() => setRejectAppModal(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {String(rejectAppModal.userRow.name || rejectAppModal.userRow.id)} (
              {rejectAppModal.kind})
            </p>
            <input
              type="text"
              value={rejectAppReason}
              onChange={(e) => setRejectAppReason(e.target.value)}
              placeholder={t("webAdminRejectionReasonPlaceholder", "Reason (optional)")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setRejectAppModal(null)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={busy}
                className="folio-btn !bg-red-600 !text-white cursor-pointer"
              >
                {t("reject", "Reject")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Delete User Confirmation Inline Folio Modal (never window.confirm) */}
      {deleteUserModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2 text-[var(--status-danger)]">
                <AlertTriangle className="h-5 w-5" />
                <h3 className="folio-display text-lg font-bold">
                  {t("webAdminDeleteUserTitle", "Delete User")}
                </h3>
              </div>
              <button
                type="button"
                onClick={() => setDeleteUserModal(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {t("webAdminDeleteUserConfirm", "Permanently delete user data?")}
            </p>
            <div className="rounded-[10px] border border-border-subtle bg-elevated/60 p-3 text-xs space-y-0.5">
              <div className="font-bold">
                {String(deleteUserModal.name || deleteUserModal.username || deleteUserModal.id)}
              </div>
              <div className="folio-mono text-ink-muted">{deleteUserModal.id}</div>
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={busy}
                onClick={() => setDeleteUserModal(null)}
                className="folio-btn folio-btn-outline cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={confirmDeleteUser}
                className="folio-btn !bg-red-600 !text-white hover:!bg-red-700 cursor-pointer"
              >
                {busy ? "..." : t("delete", "Delete")}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
