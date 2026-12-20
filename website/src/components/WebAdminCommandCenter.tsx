"use client";

import React, { useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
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
  AlertTriangle,
  AtSign,
  Ban,
  Bell,
  BookOpen,
  Coins,
  Crown,
  ExternalLink,
  FileWarning,
  Flag,
  History,
  Receipt,
  RefreshCw,
  RotateCcw,
  Shield,
  ShieldAlert,
  Smartphone,
  Trash2,
  Trophy,
  Users,
  Wrench,
  X,
} from "lucide-react";
import { db, functions } from "@/lib/firebase-client";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { hasAdminRole } from "@/lib/admin-rbac";

type Row = Record<string, unknown> & { id: string };
type SectionKey =
  | "stories"
  | "community"
  | "marathons"
  | "registries"
  | "ledger"
  | "remote_config"
  | "audit";

type AuditSubKey =
  | "admin_logs"
  | "system_logs"
  | "retry_queue"
  | "governance"
  | "deleted_users";

type LedgerSubKey =
  | "reconciliation"
  | "transactions"
  | "gift_transactions"
  | "tips"
  | "subscriptions";

interface ReconciliationSummary {
  storeSalesCount: number;
  storeSalesTL: number;
  storeSalesUSD: number;
  purchasesCount: number;
  purchasesCoins: number;
  purchasesTL: number;
  withdrawalsPendingCount: number;
  withdrawalsPendingTL: number;
  withdrawalsPaidCount: number;
  withdrawalsPaidTL: number;
  withdrawalsRejectedCount: number;
  platformUsers: number;
  platformPendingWithdrawals: number;
  platformRetryQueue: number;
}

interface ConfirmModalState {
  title: string;
  body: string;
  confirmLabel: string;
  danger?: boolean;
  onConfirm: () => Promise<void>;
}

const DEFAULT_RECONCILIATION: ReconciliationSummary = {
  storeSalesCount: 0,
  storeSalesTL: 0,
  storeSalesUSD: 0,
  purchasesCount: 0,
  purchasesCoins: 0,
  purchasesTL: 0,
  withdrawalsPendingCount: 0,
  withdrawalsPendingTL: 0,
  withdrawalsPaidCount: 0,
  withdrawalsPaidTL: 0,
  withdrawalsRejectedCount: 0,
  platformUsers: 0,
  platformPendingWithdrawals: 0,
  platformRetryQueue: 0,
};

function todayIsoDate(offsetDays = 0): string {
  const d = new Date(Date.now() + offsetDays * 24 * 60 * 60 * 1000);
  return d.toISOString().slice(0, 10);
}

export function WebAdminCommandCenter() {
  const { user, isSuperAdmin, staffAccess } = useAuth();
  const { t } = useI18n();

  const canCommunity = hasAdminRole(staffAccess, "community_admin");
  const canModeration = hasAdminRole(staffAccess, "moderation_admin");
  const canFinance = hasAdminRole(staffAccess, "finance_admin");
  const canEditorial = hasAdminRole(staffAccess, "editorial_admin");

  const allowedSections = useMemo<SectionKey[]>(() => {
    const out: SectionKey[] = [];
    if (isSuperAdmin || canModeration || canEditorial || canCommunity) out.push("stories");
    if (isSuperAdmin || canCommunity || canModeration) out.push("community");
    if (isSuperAdmin || canEditorial || canCommunity) out.push("marathons");
    if (isSuperAdmin || canCommunity || canModeration) out.push("registries");
    if (isSuperAdmin || canFinance) out.push("ledger");
    if (isSuperAdmin) out.push("remote_config");
    if (isSuperAdmin || canModeration || canFinance || canCommunity) out.push("audit");
    return out;
  }, [isSuperAdmin, canModeration, canEditorial, canCommunity, canFinance]);

  const [section, setSection] = useState<SectionKey>(() => allowedSections[0] || "stories");
  const effectiveSection: SectionKey = allowedSections.includes(section)
    ? section
    : allowedSections[0] || "stories";

  const [communitySub, setCommunitySub] = useState<
    "discussions" | "story_teasers" | "book_clubs" | "channels"
  >("discussions");
  const [registrySub, setRegistrySub] = useState<"usernames" | "hashtags">("usernames");
  const [ledgerSub, setLedgerSub] = useState<LedgerSubKey>("reconciliation");
  const [auditSub, setAuditSub] = useState<AuditSubKey>(
    isSuperAdmin ? "admin_logs" : "governance"
  );

  const effectiveAuditSub: AuditSubKey =
    !isSuperAdmin &&
    (auditSub === "admin_logs" || auditSub === "system_logs" || auditSub === "retry_queue")
      ? "governance"
      : auditSub;

  const [rows, setRows] = useState<Row[]>([]);
  const [search, setSearch] = useState("");
  const [loading, setLoading] = useState(false);
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState("");
  const [confirmModal, setConfirmModal] = useState<ConfirmModalState | null>(null);

  // Filterable admin_logs filters (action + actor)
  const [auditActionFilter, setAuditActionFilter] = useState("");
  const [auditActorFilter, setAuditActorFilter] = useState("");

  // Financial Reconciliation State
  const [reconciliation, setReconciliation] =
    useState<ReconciliationSummary>(DEFAULT_RECONCILIATION);

  // Remote Config / App Version (`mustUpdate`) State
  const [verLatest, setVerLatest] = useState("");
  const [verMustUpdate, setVerMustUpdate] = useState(false);
  const [verAndroidUrl, setVerAndroidUrl] = useState("");
  const [verIosUrl, setVerIosUrl] = useState("");

  // Marathon Creator State (`createMarathonEvent`)
  const [marathonTitle, setMarathonTitle] = useState("");
  const [marathonDesc, setMarathonDesc] = useState("");
  const [marathonTargetWords, setMarathonTargetWords] = useState(10000);
  const [marathonRewardCoins, setMarathonRewardCoins] = useState(50);
  const [marathonStartDate, setMarathonStartDate] = useState(() => todayIsoDate(0));
  const [marathonEndDate, setMarathonEndDate] = useState(() => todayIsoDate(14));

  // Quick User Governance Form (Timed Ban, Coin +/-, Premium, 13-17 Age Safety, Badges)
  const [govUid, setGovUid] = useState("");
  const [banDays, setBanDays] = useState(0);
  const [banReason, setBanReason] = useState("");
  const [coinDelta, setCoinDelta] = useState(100);
  const [premDays, setPremDays] = useState(30);
  const [badgeId, setBadgeId] = useState("pioneer");

  const activeCol = useMemo(() => {
    if (effectiveSection === "stories") return "stories";
    if (effectiveSection === "community") return communitySub;
    if (effectiveSection === "marathons") return "events";
    if (effectiveSection === "registries") return registrySub;
    if (effectiveSection === "ledger") {
      return ledgerSub === "reconciliation" ? "store_sales" : ledgerSub;
    }
    if (effectiveSection === "remote_config") return "app_config";
    if (effectiveAuditSub === "deleted_users") return "users";
    if (effectiveAuditSub === "system_logs") return "system_logs";
    if (effectiveAuditSub === "retry_queue") return "notification_retry_queue";
    return "admin_logs";
  }, [effectiveSection, communitySub, registrySub, ledgerSub, effectiveAuditSub]);

  const loadRows = useCallback(async () => {
    if (effectiveSection === "audit" && effectiveAuditSub === "governance") {
      setLoading(false);
      return;
    }

    setLoading(true);
    try {
      // 1. Remote Config / App Version (`app_config/general` + `app_config/versions`)
      if (effectiveSection === "remote_config") {
        const [genSnap, verSnap] = await Promise.all([
          getDoc(doc(db, "app_config", "general")).catch(() => null),
          getDoc(doc(db, "app_config", "versions")).catch(() => null),
        ]);
        const g = (genSnap?.data() || {}) as Record<string, unknown>;
        const v = (verSnap?.data() || {}) as Record<string, unknown>;
        setVerLatest(String(g.latestVersion || v.latestVersion || ""));
        setVerMustUpdate(g.mustUpdate === true || v.mustUpdate === true);
        setVerAndroidUrl(
          String(g.androidUpdateUrl || g.androidStoreUrl || v.androidUpdateUrl || "")
        );
        setVerIosUrl(String(g.iosUpdateUrl || g.iosStoreUrl || v.iosUpdateUrl || ""));
        setRows([]);
        return;
      }

      // 2. Financial Reconciliation Summary (`store_sales` + `purchases` + `withdrawal_requests` + `app_config/admin_stats`)
      if (effectiveSection === "ledger" && ledgerSub === "reconciliation") {
        const [storeSnap, purchSnap, wdSnap, statsSnap] = await Promise.all([
          getDocs(query(collection(db, "store_sales"), orderBy("timestamp", "desc"), limit(150)))
            .catch(() => getDocs(query(collection(db, "store_sales"), limit(150))))
            .catch(() => null),
          getDocs(query(collection(db, "purchases"), orderBy("createdAt", "desc"), limit(150)))
            .catch(() => getDocs(query(collection(db, "purchases"), limit(150))))
            .catch(() => null),
          getDocs(
            query(
              collection(db, "withdrawal_requests"),
              orderBy("requestedAt", "desc"),
              limit(150)
            )
          )
            .catch(() => getDocs(query(collection(db, "withdrawal_requests"), limit(150))))
            .catch(() => null),
          getDoc(doc(db, "app_config", "admin_stats")).catch(() => null),
        ]);

        let storeSalesTL = 0;
        let storeSalesUSD = 0;
        const storeDocs = storeSnap?.docs || [];
        for (const d of storeDocs) {
          const x = d.data() || {};
          storeSalesTL += Number(x.priceTL || (x.currency === "TRY" ? x.amount : 0) || 0);
          storeSalesUSD += Number(x.priceUSD || (x.currency === "USD" ? x.amount : 0) || 0);
        }

        let purchasesCoins = 0;
        let purchasesTL = 0;
        const purchDocs = purchSnap?.docs || [];
        for (const d of purchDocs) {
          const x = d.data() || {};
          purchasesCoins += Number(x.coinAmount || x.amount || 0);
          purchasesTL += Number(x.priceTL || 0);
        }

        let wdPendingCount = 0;
        let wdPendingTL = 0;
        let wdPaidCount = 0;
        let wdPaidTL = 0;
        let wdRejectedCount = 0;
        const wdDocs = wdSnap?.docs || [];
        for (const d of wdDocs) {
          const x = d.data() || {};
          const st = String(x.status || "pending").toLowerCase();
          const amt = Number(x.amount || 0);
          if (st === "pending") {
            wdPendingCount++;
            wdPendingTL += amt;
          } else if (st === "paid" || st === "approved") {
            wdPaidCount++;
            wdPaidTL += amt;
          } else if (st === "rejected") {
            wdRejectedCount++;
          }
        }

        const counts = ((statsSnap?.data()?.counts || {}) as Record<string, number>);
        setReconciliation({
          storeSalesCount: storeDocs.length,
          storeSalesTL,
          storeSalesUSD,
          purchasesCount: purchDocs.length,
          purchasesCoins,
          purchasesTL,
          withdrawalsPendingCount: wdPendingCount,
          withdrawalsPendingTL: wdPendingTL,
          withdrawalsPaidCount: wdPaidCount,
          withdrawalsPaidTL: wdPaidTL,
          withdrawalsRejectedCount: wdRejectedCount,
          platformUsers: Number(counts.users || 0),
          platformPendingWithdrawals: Number(counts.pendingWithdrawals || 0),
          platformRetryQueue: Number(counts.retryQueue || 0),
        });
        setRows(storeDocs.map((d) => ({ id: d.id, ...d.data() })));
        return;
      }

      // 3. Collection viewers with strict read bounds
      let snap;
      if (effectiveSection === "audit" && effectiveAuditSub === "deleted_users") {
        snap = await getDocs(
          query(collection(db, "users"), where("isDeleted", "==", true), limit(40))
        );
      } else if (effectiveSection === "audit" && effectiveAuditSub === "admin_logs") {
        snap = await getDocs(
          query(collection(db, "admin_logs"), orderBy("createdAt", "desc"), limit(50))
        ).catch(() => getDocs(query(collection(db, "admin_logs"), limit(50))));
      } else if (effectiveSection === "audit" && effectiveAuditSub === "system_logs") {
        snap = await getDocs(
          query(collection(db, "system_logs"), orderBy("createdAt", "desc"), limit(40))
        ).catch(() =>
          getDocs(query(collection(db, "system_logs"), orderBy("timestamp", "desc"), limit(40)))
            .catch(() => getDocs(query(collection(db, "system_logs"), limit(40))))
        );
      } else if (effectiveSection === "audit" && effectiveAuditSub === "retry_queue") {
        snap = await getDocs(
          query(
            collection(db, "notification_retry_queue"),
            orderBy("createdAt", "desc"),
            limit(40)
          )
        ).catch(() => getDocs(query(collection(db, "notification_retry_queue"), limit(40))));
      } else if (effectiveSection === "marathons") {
        snap = await getDocs(
          query(collection(db, "events"), orderBy("createdAt", "desc"), limit(20))
        ).catch(() => getDocs(query(collection(db, "events"), limit(20))));
      } else {
        const orderField =
          activeCol === "hashtags"
            ? "count"
            : activeCol === "usernames"
              ? "updatedAt"
              : "createdAt";
        snap = await getDocs(
          query(collection(db, activeCol), orderBy(orderField, "desc"), limit(60))
        ).catch(() => getDocs(query(collection(db, activeCol), limit(60))));
      }

      setRows(snap.docs.map((d) => ({ id: d.id, ...d.data() })));
    } catch (err) {
      setRows([]);
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setLoading(false);
    }
  }, [effectiveSection, effectiveAuditSub, ledgerSub, activeCol]);

  useEffect(() => {
    void loadRows();
  }, [loadRows]);

  const distinctAuditActions = useMemo(() => {
    if (!(effectiveSection === "audit" && effectiveAuditSub === "admin_logs")) return [];
    const set = new Set<string>();
    for (const r of rows) {
      const a = String(r.action || "").trim();
      if (a) set.add(a);
    }
    return Array.from(set).sort();
  }, [rows, effectiveSection, effectiveAuditSub]);

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    const actFilter = auditActionFilter.trim().toLowerCase();
    const actorFilter = auditActorFilter.trim().toLowerCase();

    return rows.filter((r) => {
      if (effectiveSection === "audit" && effectiveAuditSub === "admin_logs") {
        if (actFilter && String(r.action || "").toLowerCase() !== actFilter) return false;
        if (
          actorFilter &&
          !String(r.adminUid || r.actorUid || "")
            .toLowerCase()
            .includes(actorFilter)
        ) {
          return false;
        }
      }
      if (!q) return true;
      return r.id.toLowerCase().includes(q) || JSON.stringify(r).toLowerCase().includes(q);
    });
  }, [rows, search, auditActionFilter, auditActorFilter, effectiveSection, effectiveAuditSub]);

  const toggleField = async (col: string, id: string, field: string, nextVal: unknown) => {
    setBusy(true);
    setMsg("");
    try {
      await updateDoc(doc(db, col, id), {
        [field]: nextVal,
        updatedAt: serverTimestamp(),
      });
      setRows((prev) => prev.map((x) => (x.id === id ? { ...x, [field]: nextVal } : x)));
      setMsg(t("success", "Updated."));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const requestRemoveDoc = (col: string, id: string, label: string) => {
    setConfirmModal({
      title: t("delete", "Confirm Delete"),
      body: `${col} / ${label}`,
      confirmLabel: t("delete", "Delete"),
      danger: true,
      onConfirm: async () => {
        setBusy(true);
        setMsg("");
        try {
          await deleteDoc(doc(db, col, id));
          setRows((prev) => prev.filter((x) => x.id !== id));
          setMsg(t("success", "Deleted."));
        } catch (err) {
          setMsg(err instanceof Error ? err.message : String(err));
        } finally {
          setBusy(false);
        }
      },
    });
  };

  const handleSaveRemoteVersion = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!isSuperAdmin) return;
    setBusy(true);
    setMsg("");
    try {
      const cleanVer = verLatest.trim();
      const buildNum = cleanVer.includes("+") ? cleanVer.split("+").pop()?.trim() || "" : "";
      const payload = {
        latestVersion: cleanVer,
        latestBuildNumber: buildNum,
        mustUpdate: verMustUpdate,
        androidUpdateUrl: verAndroidUrl.trim(),
        iosUpdateUrl: verIosUrl.trim(),
        updatedAt: serverTimestamp(),
      };
      await Promise.all([
        setDoc(doc(db, "app_config", "general"), payload, { merge: true }),
        setDoc(doc(db, "app_config", "versions"), payload, { merge: true }).catch(() => {}),
      ]);
      setMsg(t("webAdminVersionConfigSaved", "App version & mustUpdate configuration saved."));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleCreateMarathon = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!marathonTitle.trim()) return;
    setBusy(true);
    setMsg("");
    try {
      const startMs = Date.parse(marathonStartDate);
      const endMs = Date.parse(marathonEndDate);
      const computedDays =
        Number.isFinite(startMs) && Number.isFinite(endMs) && endMs > startMs
          ? Math.max(1, Math.min(60, Math.round((endMs - startMs) / (24 * 60 * 60 * 1000))))
          : 14;

      const fn = httpsCallable<
        {
          title: string;
          description: string;
          targetWords: number;
          rewardCoins: number;
          startDate: string;
          endDate: string;
          durationDays: number;
        },
        { success: boolean; eventId?: string }
      >(functions, "createMarathonEvent");

      const res = await fn({
        title: marathonTitle.trim(),
        description: marathonDesc.trim(),
        targetWords: Math.max(500, Number(marathonTargetWords) || 10000),
        rewardCoins: Math.max(0, Number(marathonRewardCoins) || 0),
        startDate: marathonStartDate,
        endDate: marathonEndDate,
        durationDays: computedDays,
      });

      const createdId = res.data?.eventId || `event_${Date.now()}`;
      setRows((prev) => [
        {
          id: createdId,
          title: marathonTitle.trim(),
          description: marathonDesc.trim(),
          targetWords: marathonTargetWords,
          rewardCoins: marathonRewardCoins,
          status: "active",
        },
        ...prev,
      ]);
      setMarathonTitle("");
      setMarathonDesc("");
      setMsg(
        t("webAdminMarathonCreatedMsg", "Writing marathon event created ({id}).", {
          id: createdId,
        })
      );
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const triggerBookClubMigration = () => {
    if (!isSuperAdmin) return;
    setConfirmModal({
      title: t("webAdminBookClubMigrationTitle", "Migrate Legacy Book Clubs to Channels"),
      body: t(
        "webAdminBookClubMigrationConfirm",
        "Run server-side migrateBookClubsToChannels? Existing channels with the same ID will be skipped safely."
      ),
      confirmLabel: t("webAdminRunMigrationBtn", "Run Migration"),
      onConfirm: async () => {
        setBusy(true);
        setMsg("");
        try {
          const fn = httpsCallable<Record<string, never>, { success?: boolean; migrated?: number }>(
            functions,
            "migrateBookClubsToChannels"
          );
          const res = await fn({});
          setMsg(
            t("webAdminBookClubMigrationDone", "Book clubs migrated to channels: {count}.", {
              count: Number(res.data?.migrated || 0),
            })
          );
        } catch (err) {
          setMsg(err instanceof Error ? err.message : String(err));
        } finally {
          setBusy(false);
        }
      },
    });
  };

  const triggerPrivatePiiMigration = () => {
    if (!isSuperAdmin) return;
    setConfirmModal({
      title: t("webAdminPiiMigrationTitle", "Migrate Private Profile PII"),
      body: t(
        "webAdminPiiMigrationConfirm",
        "Trigger server-side migratePrivateProfileData callable?"
      ),
      confirmLabel: t("webAdminRunMigrationBtn", "Run Migration"),
      onConfirm: async () => {
        setBusy(true);
        setMsg("");
        try {
          const fn = httpsCallable(functions, "migratePrivateProfileData");
          await fn({});
          setMsg(t("webAdminPiiMigrationDone", "Private PII migration completed server-side."));
        } catch (err) {
          setMsg(err instanceof Error ? err.message : String(err));
        } finally {
          setBusy(false);
        }
      },
    });
  };

  const handleRetryQueueItem = async (item: Row) => {
    setBusy(true);
    setMsg("");
    try {
      await updateDoc(doc(db, "notification_retry_queue", item.id), {
        status: "pending",
        attempts: 0,
        nextAttemptAt: serverTimestamp(),
        updatedAt: serverTimestamp(),
      });
      setRows((prev) =>
        prev.map((x) => (x.id === item.id ? { ...x, status: "pending", attempts: 0 } : x))
      );
      setMsg(t("webAdminRetryRequeuedMsg", "Queued item scheduled for retry."));
    } catch {
      // Firestore rules lock direct writes on server-managed `notification_retry_queue`;
      // fall back to dispatching a fresh system notification to trigger FCM delivery.
      const uid = String(item.userId || "").trim();
      if (uid) {
        try {
          await addDoc(collection(db, "users", uid, "notifications"), {
            senderId: user?.uid || "system",
            senderName: "Codex System Retry",
            title: String(item.title || "Codex"),
            body: String(item.body || ""),
            type: "system",
            timestamp: serverTimestamp(),
            isRead: false,
            needsUnreadIncrement: true,
          });
          setMsg(
            t(
              "webAdminRetryDispatchedFallback",
              "Direct queue write is server-locked; dispatched fresh push notification to user."
            )
          );
        } catch (innerErr) {
          setMsg(innerErr instanceof Error ? innerErr.message : String(innerErr));
        }
      } else {
        setMsg(
          t(
            "webAdminRetryQueueServerManaged",
            "Retry queue is server-managed (processed automatically every 30 minutes)."
          )
        );
      }
    } finally {
      setBusy(false);
    }
  };

  const handleDeleteRetryQueueItem = (item: Row) => {
    setConfirmModal({
      title: t("webAdminDeleteRetryTitle", "Delete Retry Queue Item"),
      body: `${String(item.title || item.id)} (${String(item.userId || "")})`,
      confirmLabel: t("delete", "Delete"),
      danger: true,
      onConfirm: async () => {
        setBusy(true);
        setMsg("");
        try {
          await deleteDoc(doc(db, "notification_retry_queue", item.id));
          setRows((prev) => prev.filter((x) => x.id !== item.id));
          setMsg(t("success", "Retry queue entry deleted."));
        } catch {
          setMsg(
            t(
              "webAdminRetryDeleteServerLocked",
              "Direct deletion on notification_retry_queue is locked by Firestore rules (server-managed queue)."
            )
          );
        } finally {
          setBusy(false);
        }
      },
    });
  };

  const runBanCallable = async (isBanned: boolean) => {
    const cleanUid = govUid.trim();
    if (!cleanUid) return;
    if (isBanned && user?.uid && cleanUid === user.uid) {
      setMsg(t("webAdminSelfActionBlocked", "You cannot ban your own account."));
      return;
    }
    setBusy(true);
    setMsg("");
    try {
      const fn = httpsCallable(functions, "adminSetUserBanStatus");
      await fn({
        targetUid: cleanUid,
        isBanned,
        suspendDays: isBanned ? banDays : 0,
        reason: banReason.trim(),
      });
      setMsg(t("success", isBanned ? "User suspended/banned & Auth revoked." : "Ban lifted."));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const runGovCallable = async (payload: Record<string, unknown>) => {
    if (!govUid.trim()) return;
    setBusy(true);
    setMsg("");
    try {
      const fn = httpsCallable(functions, "adminManageUserGovernance");
      await fn({ targetUid: govUid.trim(), ...payload });
      setMsg(t("success", "Governance action applied & logged."));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const formatTs = (raw: unknown) => {
    if (raw && typeof (raw as { toDate?: () => Date }).toDate === "function") {
      return (raw as { toDate: () => Date }).toDate().toLocaleString();
    }
    return "";
  };

  const sectionDefs: Array<{
    key: SectionKey;
    label: string;
    icon: React.ComponentType<{ className?: string }>;
  }> = [
    { key: "stories", label: t("adminCmdStories", "Stories"), icon: BookOpen },
    { key: "community", label: t("adminCmdCommunity", "Community"), icon: Users },
    { key: "marathons", label: t("webAdminMarathonsTab", "Marathons"), icon: Trophy },
    { key: "registries", label: t("adminCmdRegistries", "Usernames & Tags"), icon: AtSign },
    { key: "ledger", label: t("adminCmdLedger", "Finance & Ledger"), icon: Receipt },
    { key: "remote_config", label: t("webAdminAppVersionTab", "App Version & Ops"), icon: Smartphone },
    { key: "audit", label: t("adminCmdAuditLogs", "Logs & Governance"), icon: History },
  ];

  return (
    <div className="folio-bento p-6 space-y-5">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-2">
          <ShieldAlert className="h-5 w-5 text-coral" />
          <h2 className="folio-display text-xl font-bold">
            {t("adminCmdCenterTitle", "System Command Center")}
          </h2>
        </div>
        <button
          type="button"
          onClick={() => loadRows()}
          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs inline-flex items-center gap-1 cursor-pointer"
        >
          <RefreshCw className={`h-3.5 w-3.5 ${loading ? "animate-spin" : ""}`} />
          {t("refresh", "Refresh")}
        </button>
      </div>

      {/* Role-scoped Section Pills */}
      <div className="flex flex-wrap gap-2">
        {sectionDefs
          .filter((def) => allowedSections.includes(def.key))
          .map(({ key, label, icon: Icon }) => (
            <button
              key={key}
              type="button"
              onClick={() => setSection(key)}
              className={`folio-btn !py-1.5 !px-3.5 !text-xs inline-flex items-center gap-1.5 cursor-pointer ${
                effectiveSection === key ? "folio-btn-coral" : "folio-btn-outline"
              }`}
            >
              <Icon className="h-3.5 w-3.5" />
              {label}
            </button>
          ))}
      </div>

      {/* Sub-tabs */}
      {effectiveSection === "community" && (
        <div className="flex flex-wrap items-center gap-1.5">
          {(
            [
              ["discussions", "Discussions"],
              ["story_teasers", "Cody's Teasers"],
              ["book_clubs", "Book Clubs"],
              ["channels", "Writer Channels"],
            ] as const
          ).map(([k, label]) => (
            <button
              key={k}
              type="button"
              onClick={() => setCommunitySub(k)}
              className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer ${
                communitySub === k
                  ? "bg-ink-primary text-canvas border-ink-primary"
                  : "border-border-subtle bg-elevated text-ink-secondary"
              }`}
            >
              {label}
            </button>
          ))}
          {isSuperAdmin && (
            <button
              type="button"
              disabled={busy}
              onClick={triggerBookClubMigration}
              className="ms-auto rounded-lg border border-coral/40 bg-coral/10 px-2.5 py-1 text-xs font-semibold text-coral hover:bg-coral/20 cursor-pointer inline-flex items-center gap-1"
            >
              <Wrench className="h-3 w-3" />
              {t("webAdminMigrateClubsBtn", "Migrate Book Clubs → Channels")}
            </button>
          )}
        </div>
      )}

      {effectiveSection === "registries" && (
        <div className="flex flex-wrap gap-1.5">
          {(
            [
              ["usernames", "@Usernames Registry"],
              ["hashtags", "#Hashtags"],
            ] as const
          ).map(([k, label]) => (
            <button
              key={k}
              type="button"
              onClick={() => setRegistrySub(k)}
              className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer ${
                registrySub === k
                  ? "bg-ink-primary text-canvas border-ink-primary"
                  : "border-border-subtle bg-elevated text-ink-secondary"
              }`}
            >
              {label}
            </button>
          ))}
        </div>
      )}

      {effectiveSection === "ledger" && (
        <div className="flex flex-wrap gap-1.5">
          {(
            [
              ["reconciliation", t("webAdminReconciliationTab", "Financial Reconciliation")],
              ["transactions", "Transactions"],
              ["gift_transactions", "Gift Chapters"],
              ["tips", "Tips"],
              ["subscriptions", "Subscriptions"],
            ] as const
          ).map(([k, label]) => (
            <button
              key={k}
              type="button"
              onClick={() => setLedgerSub(k)}
              className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer ${
                ledgerSub === k
                  ? "bg-ink-primary text-canvas border-ink-primary"
                  : "border-border-subtle bg-elevated text-ink-secondary"
              }`}
            >
              {label}
            </button>
          ))}
        </div>
      )}

      {effectiveSection === "audit" && (
        <div className="flex flex-wrap items-center gap-2">
          {(
            [
              ...(isSuperAdmin
                ? ([
                    ["admin_logs", t("adminCmdAuditLogs", "Audit Logs (50)")],
                    ["system_logs", t("webAdminSystemLogsTab", "System Logs (40)")],
                    ["retry_queue", t("webAdminRetryQueueTab", "Push Retry Queue (40)")],
                  ] as const)
                : []),
              ["governance", t("adminUserGovernanceTitle", "User Sanctions & Age Safety")],
              ...(isSuperAdmin || canModeration
                ? ([["deleted_users", t("adminDeletedUsersTab", "Deleted Users")]] as const)
                : []),
            ] as ReadonlyArray<readonly [AuditSubKey, string]>
          ).map(([k, label]) => (
            <button
              key={k}
              type="button"
              onClick={() => setAuditSub(k)}
              className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer ${
                effectiveAuditSub === k
                  ? "bg-ink-primary text-canvas border-ink-primary"
                  : "border-border-subtle bg-elevated text-ink-secondary"
              }`}
            >
              {label}
            </button>
          ))}
          {isSuperAdmin && (
            <button
              type="button"
              disabled={busy}
              onClick={triggerPrivatePiiMigration}
              className="ms-auto rounded-lg border border-border-subtle px-2.5 py-1 text-xs hover:bg-elevated cursor-pointer inline-flex items-center gap-1"
            >
              <Wrench className="h-3 w-3" />
              Migrate Private PII
            </button>
          )}
        </div>
      )}

      {msg && (
        <div className="rounded-[12px] border border-petrol/40 bg-petrol/10 px-3.5 py-2 text-xs font-semibold text-petrol flex items-center justify-between gap-2">
          <span>{msg}</span>
          <button type="button" onClick={() => setMsg("")} className="cursor-pointer">
            <X className="h-3.5 w-3.5" />
          </button>
        </div>
      )}

      {/* REMOTE CONFIG / APP VERSION (`mustUpdate`) */}
      {effectiveSection === "remote_config" && isSuperAdmin && (
        <div className="space-y-5">
          <form
            onSubmit={handleSaveRemoteVersion}
            className="rounded-[16px] border border-border-subtle bg-elevated/40 p-5 space-y-4 text-xs"
          >
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="font-bold text-sm flex items-center gap-2">
                <Smartphone className="h-4 w-4 text-coral" />
                {t("webAdminRemoteVersionTitle", "App Version & Mandatory Update Switch")}
              </div>
              <label className="inline-flex items-center gap-2 rounded-full border border-border-subtle bg-canvas px-3 py-1.5 font-semibold cursor-pointer">
                <input
                  type="checkbox"
                  checked={verMustUpdate}
                  onChange={(e) => setVerMustUpdate(e.target.checked)}
                  className="accent-[var(--signal-coral)]"
                />
                <span className={verMustUpdate ? "text-red-500 font-bold" : "text-ink-secondary"}>
                  mustUpdate ({verMustUpdate ? "ON — Forced" : "OFF — Optional"})
                </span>
              </label>
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">latestVersion</span>
                <input
                  type="text"
                  value={verLatest}
                  onChange={(e) => setVerLatest(e.target.value)}
                  placeholder="3.2.11+79"
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">Android Store URL</span>
                <input
                  type="text"
                  value={verAndroidUrl}
                  onChange={(e) => setVerAndroidUrl(e.target.value)}
                  placeholder="https://play.google.com/store/apps/..."
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">iOS App Store URL</span>
                <input
                  type="text"
                  value={verIosUrl}
                  onChange={(e) => setVerIosUrl(e.target.value)}
                  placeholder="https://apps.apple.com/app/..."
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
            </div>
            <div className="flex justify-end">
              <button
                type="submit"
                disabled={busy}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
              >
                {busy ? "..." : t("save", "Save Version Config")}
              </button>
            </div>
          </form>

          <div className="rounded-[16px] border border-border-subtle bg-elevated/40 p-5 space-y-3 text-xs">
            <div className="font-bold text-sm flex items-center gap-2">
              <Wrench className="h-4 w-4 text-coral" />
              {t("webAdminServerCallablesTitle", "Server-Backed Migration Callables (Super Admin)")}
            </div>
            <div className="flex flex-wrap gap-2">
              <button
                type="button"
                disabled={busy}
                onClick={triggerBookClubMigration}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
              >
                {t("webAdminMigrateClubsBtn", "Migrate Book Clubs → Channels")}
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={triggerPrivatePiiMigration}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                Migrate Private PII
              </button>
            </div>
          </div>
        </div>
      )}

      {/* MARATHON CREATOR (`createMarathonEvent`) + RECENT EVENTS */}
      {effectiveSection === "marathons" && (
        <div className="space-y-5">
          <form
            onSubmit={handleCreateMarathon}
            className="rounded-[16px] border border-border-subtle bg-elevated/40 p-5 space-y-3 text-xs"
          >
            <div className="font-bold text-sm flex items-center gap-2">
              <Trophy className="h-4 w-4 text-coral" />
              {t("webAdminCreateMarathonTitle", "Create Writing Marathon Event")}
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">
                  {t("webFieldTitle", "Title")} *
                </span>
                <input
                  type="text"
                  required
                  value={marathonTitle}
                  onChange={(e) => setMarathonTitle(e.target.value)}
                  placeholder="December 10K Novel Sprint"
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">
                  {t("description", "Description")}
                </span>
                <input
                  type="text"
                  value={marathonDesc}
                  onChange={(e) => setMarathonDesc(e.target.value)}
                  placeholder="Reach the word goal to earn bonus coins & badge"
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
            </div>
            <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">Target Words</span>
                <input
                  type="number"
                  min={500}
                  max={200000}
                  value={marathonTargetWords}
                  onChange={(e) => setMarathonTargetWords(Number(e.target.value))}
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">Reward Coins</span>
                <input
                  type="number"
                  min={0}
                  max={5000}
                  value={marathonRewardCoins}
                  onChange={(e) => setMarathonRewardCoins(Number(e.target.value))}
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">Start Date</span>
                <input
                  type="date"
                  value={marathonStartDate}
                  onChange={(e) => setMarathonStartDate(e.target.value)}
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
              <label className="space-y-1">
                <span className="folio-mono text-[10px] text-ink-muted">End Date</span>
                <input
                  type="date"
                  value={marathonEndDate}
                  onChange={(e) => setMarathonEndDate(e.target.value)}
                  className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
                />
              </label>
            </div>
            <div className="flex justify-end">
              <button
                type="submit"
                disabled={busy || !marathonTitle.trim()}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer disabled:opacity-50"
              >
                {busy ? "..." : t("webAdminLaunchMarathonBtn", "Create Marathon Event")}
              </button>
            </div>
          </form>

          <div className="divide-y divide-border-subtle">
            {rows.length === 0 ? (
              <p className="py-4 text-center text-xs text-ink-muted">
                {t("noRecordFound", "No marathon events found.")}
              </p>
            ) : (
              rows.map((ev) => (
                <div
                  key={ev.id}
                  className="py-3 flex flex-wrap items-center justify-between gap-2 text-xs"
                >
                  <div>
                    <div className="font-bold text-ink-primary">
                      {String(ev.title || ev.id)}
                    </div>
                    <div className="folio-mono text-[10px] text-ink-muted">
                      Target: {Number(ev.targetWords || ev.target || 0)} words · Status:{" "}
                      {String(ev.status || "active")} · {formatTs(ev.startDate)} →{" "}
                      {formatTs(ev.endDate)}
                    </div>
                  </div>
                  {isSuperAdmin && (
                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => requestRemoveDoc("events", ev.id, String(ev.title || ev.id))}
                      className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 cursor-pointer"
                    >
                      <Trash2 className="h-3 w-3" />
                    </button>
                  )}
                </div>
              ))
            )}
          </div>
        </div>
      )}

      {/* FINANCIAL RECONCILIATION SUMMARY CARD */}
      {effectiveSection === "ledger" && ledgerSub === "reconciliation" && (
        <div className="space-y-4">
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 text-xs">
            <div className="rounded-[14px] border border-border-subtle bg-elevated/50 p-4 space-y-1">
              <div className="folio-mono text-[10px] uppercase text-ink-muted">
                Store Sales ({reconciliation.storeSalesCount})
              </div>
              <div className="folio-display text-lg font-bold text-coral">
                ₺{reconciliation.storeSalesTL.toFixed(2)}
              </div>
              <div className="folio-mono text-[10px] text-ink-secondary">
                ${reconciliation.storeSalesUSD.toFixed(2)} USD
              </div>
            </div>
            <div className="rounded-[14px] border border-border-subtle bg-elevated/50 p-4 space-y-1">
              <div className="folio-mono text-[10px] uppercase text-ink-muted">
                Purchases ({reconciliation.purchasesCount})
              </div>
              <div className="folio-display text-lg font-bold">
                {reconciliation.purchasesCoins} Coins
              </div>
              <div className="folio-mono text-[10px] text-ink-secondary">
                ₺{reconciliation.purchasesTL.toFixed(2)} recorded TL
              </div>
            </div>
            <div className="rounded-[14px] border border-border-subtle bg-elevated/50 p-4 space-y-1">
              <div className="folio-mono text-[10px] uppercase text-ink-muted">
                Withdrawals Paid ({reconciliation.withdrawalsPaidCount})
              </div>
              <div className="folio-display text-lg font-bold text-emerald-600 dark:text-emerald-400">
                ₺{reconciliation.withdrawalsPaidTL.toFixed(2)}
              </div>
              <div className="folio-mono text-[10px] text-ink-secondary">
                Rejected: {reconciliation.withdrawalsRejectedCount}
              </div>
            </div>
            <div className="rounded-[14px] border border-border-subtle bg-elevated/50 p-4 space-y-1">
              <div className="folio-mono text-[10px] uppercase text-ink-muted">
                Pending Payout Liability ({reconciliation.withdrawalsPendingCount})
              </div>
              <div className="folio-display text-lg font-bold text-amber-600 dark:text-amber-400">
                ₺{reconciliation.withdrawalsPendingTL.toFixed(2)}
              </div>
              <div className="folio-mono text-[10px] text-ink-secondary">
                Stats pending: {reconciliation.platformPendingWithdrawals} · Users:{" "}
                {reconciliation.platformUsers}
              </div>
            </div>
          </div>

          <div className="rounded-[14px] border border-border-subtle bg-canvas p-4 flex flex-wrap items-center justify-between gap-2 text-xs">
            <span className="font-semibold text-ink-secondary">
              {t(
                "webAdminReconciliationNetLabel",
                "Gross Recorded Revenue (Store Sales + Purchases) minus Paid & Pending Payouts:"
              )}
            </span>
            <span className="folio-mono text-sm font-bold text-petrol">
              ₺
              {(
                reconciliation.storeSalesTL +
                reconciliation.purchasesTL -
                reconciliation.withdrawalsPaidTL -
                reconciliation.withdrawalsPendingTL
              ).toFixed(2)}
            </span>
          </div>
        </div>
      )}

      {/* User Governance Tool (Timed Ban, Coin +/-, Premium, 13-17 Age Safety, Badges) */}
      {effectiveSection === "audit" && effectiveAuditSub === "governance" ? (
        <div className="space-y-4 rounded-[16px] border border-border-subtle bg-elevated/40 p-5 text-xs">
          <input
            type="text"
            value={govUid}
            onChange={(e) => setGovUid(e.target.value)}
            placeholder="Target User UID"
            className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
          />

          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {/* Ban / Timed Suspend */}
            {(isSuperAdmin || canModeration) && (
              <div className="rounded-[14px] border border-red-500/30 bg-canvas p-4 space-y-2.5">
                <div className="font-bold text-red-500 flex items-center gap-1.5">
                  <Ban className="h-4 w-4" /> Real Ban / Timed Suspension (Auth + Rules)
                </div>
                <div className="flex gap-2">
                  <select
                    value={banDays}
                    onChange={(e) => setBanDays(Number(e.target.value))}
                    className="h-9 rounded-lg border border-border-subtle bg-elevated px-2"
                  >
                    <option value={0}>Permanent Ban (Auth Disabled)</option>
                    <option value={3}>Suspend 3 Days</option>
                    <option value={7}>Suspend 7 Days</option>
                    <option value={30}>Suspend 30 Days</option>
                  </select>
                  <input
                    type="text"
                    value={banReason}
                    onChange={(e) => setBanReason(e.target.value)}
                    placeholder="Reason"
                    className="h-9 flex-1 rounded-lg border border-border-subtle bg-elevated px-2.5"
                  />
                </div>
                <div className="flex gap-2">
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runBanCallable(true)}
                    className="folio-btn !bg-red-600 !text-white !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Apply Ban / Suspend
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runBanCallable(false)}
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Lift Ban
                  </button>
                </div>
              </div>
            )}

            {/* 13-17 Age Safety Override */}
            {(isSuperAdmin || canModeration) && (
              <div className="rounded-[14px] border border-petrol/30 bg-canvas p-4 space-y-2.5">
                <div className="font-bold text-petrol flex items-center gap-1.5">
                  <Shield className="h-4 w-4" /> Child Safety Age Override (13–17 vs 18+)
                </div>
                <p className="text-ink-secondary">
                  Syncs both <code>hideFollowLists</code> and <code>private/account</code> age
                  level.
                </p>
                <div className="flex gap-2">
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runGovCallable({ action: "set_age_safety", isMinor: true })}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Lock as Minor (13–17)
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runGovCallable({ action: "set_age_safety", isMinor: false })}
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Set Adult (18+)
                  </button>
                </div>
              </div>
            )}

            {/* Coins & Premium */}
            {(isSuperAdmin || canFinance) && (
              <div className="rounded-[14px] border border-border-subtle bg-canvas p-4 space-y-2.5">
                <div className="font-bold flex items-center gap-1.5">
                  <Coins className="h-4 w-4 text-amber-500" /> Coin Adjustment (+/-) & Premium
                </div>
                <div className="flex gap-2">
                  <input
                    type="number"
                    value={coinDelta}
                    onChange={(e) => setCoinDelta(Number(e.target.value))}
                    className="h-9 w-28 rounded-lg border border-border-subtle bg-elevated px-2.5"
                  />
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runGovCallable({ action: "adjust_coins", delta: coinDelta })}
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Apply Coins
                  </button>
                </div>
                <div className="flex gap-2 items-center">
                  <input
                    type="number"
                    value={premDays}
                    onChange={(e) => setPremDays(Number(e.target.value))}
                    className="h-9 w-24 rounded-lg border border-border-subtle bg-elevated px-2.5"
                  />
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() =>
                      runGovCallable({ action: "set_premium", isPremium: true, days: premDays })
                    }
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs inline-flex items-center gap-1 cursor-pointer"
                  >
                    <Crown className="h-3 w-3" /> Grant Premium
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runGovCallable({ action: "set_premium", isPremium: false })}
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Revoke
                  </button>
                </div>
              </div>
            )}

            {/* Badges */}
            {(isSuperAdmin || canCommunity || canEditorial) && (
              <div className="rounded-[14px] border border-border-subtle bg-canvas p-4 space-y-2.5">
                <div className="font-bold">Manual Badge Control</div>
                <div className="flex gap-2">
                  <input
                    type="text"
                    value={badgeId}
                    onChange={(e) => setBadgeId(e.target.value)}
                    placeholder="Badge ID (e.g. pioneer, staff, contest_winner)"
                    className="h-9 flex-1 rounded-lg border border-border-subtle bg-elevated px-2.5"
                  />
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => runGovCallable({ action: "toggle_badge", badgeId, grant: true })}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Grant
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() =>
                      runGovCallable({ action: "toggle_badge", badgeId, grant: false })
                    }
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                  >
                    Revoke
                  </button>
                </div>
              </div>
            )}
          </div>
        </div>
      ) : effectiveSection !== "remote_config" &&
        effectiveSection !== "marathons" &&
        !(effectiveSection === "ledger" && ledgerSub === "reconciliation") ? (
        <>
          {/* Filterable Controls (Action & Actor filters for admin_logs + general search) */}
          <div className="flex flex-wrap gap-2">
            <input
              type="text"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder={`${t("search", "Search")} (${activeCol})...`}
              className="h-10 flex-1 min-w-[200px] rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
            />
            {effectiveSection === "audit" && effectiveAuditSub === "admin_logs" && (
              <>
                <select
                  value={auditActionFilter}
                  onChange={(e) => setAuditActionFilter(e.target.value)}
                  aria-label="Filter by audit action"
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs folio-mono"
                >
                  <option value="">All Actions</option>
                  {distinctAuditActions.map((act) => (
                    <option key={act} value={act}>
                      {act}
                    </option>
                  ))}
                </select>
                <input
                  type="text"
                  value={auditActorFilter}
                  onChange={(e) => setAuditActorFilter(e.target.value)}
                  placeholder="Filter by Admin UID..."
                  className="h-10 w-48 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs folio-mono"
                />
              </>
            )}
          </div>

          {loading ? (
            <p className="py-8 text-center text-xs text-ink-muted">{t("loading", "Loading...")}</p>
          ) : filtered.length === 0 ? (
            <p className="py-8 text-center text-xs text-ink-muted">
              {t("noRecordFound", "No records found.")}
            </p>
          ) : (
            <div className="divide-y divide-border-subtle">
              {filtered.map((item) => {
                if (effectiveSection === "stories") {
                  const isPub = item.isPublished === true;
                  const isMature = item.isMature === true;
                  const isHidden = item.moderationHidden === true;
                  return (
                    <div
                      key={item.id}
                      className="py-3 flex flex-wrap items-center justify-between gap-2 text-xs"
                    >
                      <div className="min-w-0 flex-1">
                        <div className="font-bold text-ink-primary truncate">
                          {String(item.title || item.id)}
                        </div>
                        <div className="text-ink-muted folio-mono text-[10px]">
                          {String(item.authorName || item.authorId || "")} · {item.id}
                        </div>
                      </div>
                      <div className="flex flex-wrap items-center gap-1.5">
                        <Link
                          prefetch={false}
                          href={`/story/${item.id}`}
                          target="_blank"
                          className="rounded-lg border border-border-subtle px-2 py-1 hover:bg-elevated inline-flex items-center gap-1"
                        >
                          <ExternalLink className="h-3 w-3" />
                        </Link>
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => toggleField("stories", item.id, "isPublished", !isPub)}
                          className="rounded-lg border border-border-subtle px-2 py-1 hover:bg-elevated cursor-pointer"
                        >
                          {isPub ? "Unpublish" : "Publish"}
                        </button>
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => toggleField("stories", item.id, "isMature", !isMature)}
                          className={`rounded-lg border px-2 py-1 cursor-pointer ${
                            isMature ? "border-red-500/40 text-red-500" : "border-border-subtle"
                          }`}
                        >
                          {isMature ? "+18 ON" : "+18 OFF"}
                        </button>
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() =>
                            toggleField("stories", item.id, "moderationHidden", !isHidden)
                          }
                          className="rounded-lg border border-border-subtle px-2 py-1 hover:bg-elevated cursor-pointer"
                        >
                          {isHidden ? "Unhide" : "Hide"}
                        </button>
                        {isSuperAdmin && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() =>
                              requestRemoveDoc("stories", item.id, String(item.title || item.id))
                            }
                            className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 cursor-pointer"
                          >
                            <Trash2 className="h-3 w-3" />
                          </button>
                        )}
                      </div>
                    </div>
                  );
                }

                if (effectiveSection === "community") {
                  const title = String(
                    item.title || item.name || item.content || item.quote || item.id
                  );
                  const isHidden = item.moderationHidden === true;
                  return (
                    <div
                      key={item.id}
                      className="py-3 flex flex-wrap items-center justify-between gap-2 text-xs"
                    >
                      <div className="min-w-0 flex-1">
                        <div className="font-bold truncate">{title}</div>
                        <div className="folio-mono text-[10px] text-ink-muted">
                          {communitySub} · {item.id} · {formatTs(item.createdAt)}
                        </div>
                      </div>
                      <div className="flex items-center gap-1.5">
                        {(communitySub === "discussions" || communitySub === "story_teasers") && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() =>
                              toggleField(communitySub, item.id, "moderationHidden", !isHidden)
                            }
                            className="rounded-lg border border-border-subtle px-2 py-1 cursor-pointer"
                          >
                            {isHidden ? "Unhide" : "Hide"}
                          </button>
                        )}
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => requestRemoveDoc(communitySub, item.id, title)}
                          className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 cursor-pointer"
                        >
                          <Trash2 className="h-3 w-3" />
                        </button>
                      </div>
                    </div>
                  );
                }

                if (effectiveSection === "registries") {
                  const label =
                    registrySub === "usernames"
                      ? `@${item.id} → ${String(item.uid || "")}`
                      : `#${String(item.tag || item.id)} (${Number(item.count || 0)})`;
                  return (
                    <div
                      key={item.id}
                      className="py-2.5 flex items-center justify-between gap-2 text-xs"
                    >
                      <span className="font-bold folio-mono">{label}</span>
                      <button
                        type="button"
                        disabled={busy}
                        onClick={() => requestRemoveDoc(registrySub, item.id, label)}
                        className="rounded-lg border border-red-500/30 px-2.5 py-1 text-red-500 cursor-pointer inline-flex items-center gap-1"
                      >
                        <Trash2 className="h-3 w-3" /> Release / Delete
                      </button>
                    </div>
                  );
                }

                if (effectiveSection === "ledger") {
                  const amount = Number(item.amount ?? item.coins ?? item.price ?? 0);
                  return (
                    <div
                      key={item.id}
                      className="py-2.5 flex flex-wrap items-center justify-between gap-2 text-xs"
                    >
                      <div>
                        <span className="font-bold text-coral">{amount} coins</span>{" "}
                        <span className="folio-mono text-[10px] text-ink-muted">
                          ({String(item.type || ledgerSub)})
                        </span>
                        <div className="folio-mono text-[10px] text-ink-secondary">
                          From: {String(item.senderId || item.buyerId || item.userId || "-")} → To:{" "}
                          {String(item.receiverId || item.authorId || item.writerId || "-")}
                        </div>
                      </div>
                      <span className="folio-mono text-[10px] text-ink-muted">
                        {formatTs(item.createdAt || item.timestamp)}
                      </span>
                    </div>
                  );
                }

                if (effectiveAuditSub === "deleted_users") {
                  return (
                    <div
                      key={item.id}
                      className="py-2.5 flex items-center justify-between gap-2 text-xs"
                    >
                      <div>
                        <div className="font-bold">
                          {String(item.name || item.username || item.id)}
                        </div>
                        <div className="folio-mono text-[10px] text-ink-muted">{item.id}</div>
                      </div>
                      <button
                        type="button"
                        disabled={busy}
                        onClick={async () => {
                          setBusy(true);
                          try {
                            const fn = httpsCallable(functions, "adminManageUserGovernance");
                            await fn({ targetUid: item.id, action: "restore_deleted" });
                            setRows((prev) => prev.filter((x) => x.id !== item.id));
                            setMsg("Account restored.");
                          } catch (err) {
                            setMsg(err instanceof Error ? err.message : String(err));
                          } finally {
                            setBusy(false);
                          }
                        }}
                        className="rounded-lg border border-emerald-500/40 px-2.5 py-1 text-emerald-500 cursor-pointer inline-flex items-center gap-1"
                      >
                        <RotateCcw className="h-3 w-3" /> Restore
                      </button>
                    </div>
                  );
                }

                if (effectiveAuditSub === "system_logs") {
                  const sev = String(item.level || item.severity || "info").toUpperCase();
                  return (
                    <div
                      key={item.id}
                      className="py-2.5 flex flex-wrap items-start justify-between gap-2 text-xs"
                    >
                      <div className="min-w-0 flex-1 space-y-0.5">
                        <div className="flex items-center gap-2 flex-wrap">
                          <span
                            className={`rounded px-2 py-0.5 folio-mono text-[10px] font-bold ${
                              sev.includes("ERR") || sev.includes("CRIT")
                                ? "bg-red-500/15 text-red-500"
                                : sev.includes("WARN")
                                  ? "bg-amber-500/15 text-amber-600"
                                  : "bg-petrol/15 text-petrol"
                            }`}
                          >
                            <FileWarning className="h-2.5 w-2.5 inline mr-1" />
                            {sev}
                          </span>
                          <span className="font-semibold">
                            {String(item.source || item.functionName || item.service || "system")}
                          </span>
                        </div>
                        <div className="text-ink-secondary break-words">
                          {String(item.message || item.error || JSON.stringify(item))}
                        </div>
                      </div>
                      <span className="folio-mono text-[10px] text-ink-muted shrink-0">
                        {formatTs(item.createdAt || item.timestamp)}
                      </span>
                    </div>
                  );
                }

                if (effectiveAuditSub === "retry_queue") {
                  const st = String(item.status || "pending");
                  const tokens = Array.isArray(item.tokens) ? item.tokens.length : 0;
                  return (
                    <div
                      key={item.id}
                      className="py-3 flex flex-wrap items-center justify-between gap-2 text-xs"
                    >
                      <div className="min-w-0 flex-1 space-y-0.5">
                        <div className="flex items-center gap-2 flex-wrap">
                          <span
                            className={`rounded px-2 py-0.5 folio-mono text-[10px] font-bold uppercase ${
                              st === "failed"
                                ? "bg-red-500/15 text-red-500"
                                : st === "delivered"
                                  ? "bg-emerald-500/15 text-emerald-600"
                                  : "bg-amber-500/15 text-amber-600"
                            }`}
                          >
                            <Bell className="h-2.5 w-2.5 inline mr-1" />
                            {st}
                          </span>
                          <span className="font-bold truncate">
                            {String(item.title || item.id)}
                          </span>
                          <span className="folio-mono text-[10px] text-ink-muted">
                            attempts: {Number(item.attempts || 0)} · tokens: {tokens}
                          </span>
                        </div>
                        <div className="text-ink-secondary truncate">{String(item.body || "")}</div>
                        <div className="folio-mono text-[10px] text-ink-muted">
                          User: {String(item.userId || "-")} · Next:{" "}
                          {formatTs(item.nextAttemptAt || item.updatedAt)}
                        </div>
                      </div>
                      <div className="flex items-center gap-1.5 shrink-0">
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => handleRetryQueueItem(item)}
                          className="rounded-lg border border-petrol/40 bg-petrol/10 px-2.5 py-1 text-petrol font-semibold hover:bg-petrol/20 cursor-pointer inline-flex items-center gap-1"
                        >
                          <RotateCcw className="h-3 w-3" />
                          Retry
                        </button>
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => handleDeleteRetryQueueItem(item)}
                          className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 hover:bg-red-500/10 cursor-pointer"
                        >
                          <Trash2 className="h-3 w-3" />
                        </button>
                      </div>
                    </div>
                  );
                }

                // Default: `admin_logs`
                return (
                  <div
                    key={item.id}
                    className="py-2.5 flex flex-wrap items-center justify-between gap-2 text-xs"
                  >
                    <div className="min-w-0 flex-1">
                      <span className="rounded bg-coral/15 px-2 py-0.5 folio-mono text-[10px] font-bold text-coral">
                        <Flag className="h-2.5 w-2.5 inline mr-1" />
                        {String(item.action || "action")}
                      </span>{" "}
                      <span className="font-semibold">
                        {String(item.targetType || "")}/{String(item.targetId || "")}
                      </span>
                      <div className="folio-mono text-[10px] text-ink-muted break-all">
                        Actor: {String(item.adminUid || item.actorUid || "-")} ·{" "}
                        {JSON.stringify(item.details || {})}
                      </div>
                    </div>
                    <span className="folio-mono text-[10px] text-ink-muted shrink-0">
                      {formatTs(item.createdAt)}
                    </span>
                  </div>
                );
              })}
            </div>
          )}
        </>
      ) : null}

      {/* Inline Folio Confirmation Modal (replaces all window.confirm calls) */}
      {confirmModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between gap-2">
              <div
                className={`flex items-center gap-2 ${
                  confirmModal.danger ? "text-red-500" : "text-coral"
                }`}
              >
                <AlertTriangle className="h-5 w-5" />
                <h3 className="folio-display text-lg font-bold">{confirmModal.title}</h3>
              </div>
              <button
                type="button"
                onClick={() => setConfirmModal(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary break-words">{confirmModal.body}</p>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={busy}
                onClick={() => setConfirmModal(null)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={async () => {
                  const fn = confirmModal.onConfirm;
                  setConfirmModal(null);
                  await fn();
                }}
                className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
                  confirmModal.danger
                    ? "!bg-red-600 !text-white hover:!bg-red-700"
                    : "folio-btn-coral"
                }`}
              >
                {busy ? "..." : confirmModal.confirmLabel}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
