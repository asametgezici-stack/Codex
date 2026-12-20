"use client";

import React, { Suspense, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { sendEmailVerification } from "firebase/auth";
import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  AlertCircle,
  ArrowDownLeft,
  ArrowUpRight,
  Award,
  Banknote,
  CheckCircle2,
  Clock,
  Coins,
  Feather,
  Globe,
  Info,
  Loader2,
  Lock,
  MailCheck,
  Percent,
  ShieldCheck,
  Sparkles,
  TrendingUp,
  Users,
  Wallet as WalletIcon,
  X,
  XCircle,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { CoinStorePanel } from "@/components/CoinStorePanel";
import { isFoundingAuthorUser, parseTimestampMs } from "@/lib/auth-helpers";
import {
  computeAuthorLegacyNetTL,
  computeAuthorTotalNetTL,
  DEFAULT_ECONOMY_CONFIG,
  EconomyConfig,
  fetchEconomyConfig,
  getAuthorNetPerPaidCoin,
  getEffectiveUsdRate,
  round2,
} from "@/lib/economy-config";
import { db, functions } from "@/lib/firebase-client";
import {
  formatLocaleDate,
  formatLocaleDateTime,
  formatLocaleNumber,
  getAuthorNameDisplay,
  TranslateFn,
} from "@/lib/i18n/helpers";

const LEGACY_SUB_TAX = 0.3;

interface TxRow {
  id: string;
  type: string;
  readerId: string;
  readerName: string;
  storyTitle: string;
  amount: number;
  paidCoinsSpent?: number;
  bonusCoinsSpent?: number;
  netAmount?: number;
  earnedNetTL?: number;
  earnedNetUSD?: number;
  platformFeeTL?: number;
  platformFeePct?: number;
  isFoundingAuthor?: boolean;
  coinOrigin?: "tr" | "usd" | "bonus" | "mixed" | string;
  payoutRateTL?: number;
  payoutRateUSD?: number;
  currency?: string;
  durationMonths?: number;
  timestampMs: number;
}

interface WithdrawalRow {
  id: string;
  fullName: string;
  paymentInfo: string;
  amount: number;
  amountTL?: number;
  currency: string;
  status: string;
  transferRef?: string;
  rejectionReason?: string;
  escrowLocked?: boolean;
  requestedAtMs: number;
}

interface SubRow {
  id: string;
  name: string;
  pic: string;
  dateMs: number;
  expiryMs?: number;
}

function isValidTurkishIban(raw: string): boolean {
  const clean = raw.replace(/\s+/g, "").toUpperCase();
  if (!/^TR\d{24}$/.test(clean)) return false;
  const rearranged = clean.slice(4) + clean.slice(0, 4);
  let remainder = 0;
  for (let i = 0; i < rearranged.length; i++) {
    const code = rearranged.charCodeAt(i);
    const chunk = code >= 65 && code <= 90 ? String(code - 55) : rearranged[i];
    for (let j = 0; j < chunk.length; j++) {
      remainder = (remainder * 10 + Number(chunk[j])) % 97;
    }
  }
  return remainder === 1;
}

function formatIbanDisplay(raw: string): string {
  const clean = raw.replace(/\s+/g, "").toUpperCase();
  return clean.replace(/(.{4})/g, "$1 ").trim();
}

function formatMoney(amount: number, isTL: boolean, locale: string): string {
  const safe = Number.isFinite(amount) ? amount : 0;
  if (isTL) {
    return `${safe.toLocaleString(locale === "tr" ? "tr-TR" : "en-US", {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2,
    })} ₺`;
  }
  return `$${safe.toLocaleString("en-US", {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2,
  })}`;
}

function getTxTypeLabel(type: string, t: TranslateFn): string {
  switch (type) {
    case "patronage":
      return t("webTxPatronage", "Angel Investor Support");
    case "tip":
      return t("webTxTip", "Tip Support");
    case "writer_subscription":
      return t("webTxWriterSubscription", "Writer Subscription");
    case "purchase":
    case "full_purchase":
    case "bulk_purchase":
    case "lore_pass":
      return t("webTxPurchase", "Chapter / Work Sale");
    case "withdrawal_paid":
      return t("webStatusPaid", "Payout Sent");
    default:
      return t("webTxDefault", "Writer Revenue");
  }
}

function WalletInner() {
  const router = useRouter();
  const sp = useSearchParams();
  const rawTab = sp.get("tab");
  const tab: "wallet" | "subs" | "store" =
    rawTab === "store" ? "store" : rawTab === "subscriptions" ? "subs" : "wallet";
  const focusPremium = sp.get("focus") === "premium";

  const switchTab = (next: "wallet" | "subs" | "store") => {
    const q = next === "subs" ? "subscriptions" : next === "store" ? "store" : "";
    router.replace(q ? `/wallet?tab=${q}` : "/wallet");
  };

  const { user, profile, loading } = useAuth();
  const { locale, t } = useI18n();
  const [currencyOverride, setCurrencyOverride] = useState<"TL" | "USD" | null>(null);
  const currencyMode: "TL" | "USD" = currencyOverride ?? (locale === "tr" ? "TL" : "USD");
  const [txFilter, setTxFilter] = useState<"all" | "sales" | "subs" | "tips" | "payouts">("all");
  const [economy, setEconomy] = useState<EconomyConfig>(DEFAULT_ECONOMY_CONFIG);
  const [transactions, setTransactions] = useState<TxRow[]>([]);
  const [withdrawals, setWithdrawals] = useState<WithdrawalRow[]>([]);
  const [activeSubs, setActiveSubs] = useState<SubRow[]>([]);
  const [mySubscribers, setMySubscribers] = useState<SubRow[]>([]);

  // Payout Drawer / Modal state
  const [payoutOpen, setPayoutOpen] = useState(false);
  const [fullName, setFullName] = useState("");
  const [iban, setIban] = useState("");
  const [amount, setAmount] = useState("");
  const [confirmedCheck, setConfirmedCheck] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [cancellingId, setCancellingId] = useState<string | null>(null);
  const [msg, setMsg] = useState<{ type: "ok" | "err"; text: string } | null>(null);
  const [sendingVerifyEmail, setSendingVerifyEmail] = useState(false);

  const isLocalUser = currencyMode === "TL";
  const currencySym = isLocalUser ? "₺" : "$";
  const minLimit = isLocalUser ? economy.minWithdrawTL : economy.minWithdrawUSD;
  const effectiveUsdRate = getEffectiveUsdRate(economy);

  const isFoundingAuthor = isFoundingAuthorUser(profile);
  const foundingAuthorNumber =
    typeof profile?.foundingAuthorNumber === "number" && profile.foundingAuthorNumber > 0
      ? profile.foundingAuthorNumber
      : null;
  const authorRates = getAuthorNetPerPaidCoin(economy, isFoundingAuthor);

  useEffect(() => {
    void fetchEconomyConfig().then((cfg) => setEconomy(cfg));
  }, []);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    // Load recent ledger transactions + resolve missing supporter names
    getDocs(
      query(
        collection(db, "transactions"),
        where("authorId", "==", user.uid),
        orderBy("timestamp", "desc"),
        limit(40)
      )
    )
      .then(async (snap) => {
        if (cancelled) return;
        const rawRows: TxRow[] = snap.docs.map((d) => {
          const data = d.data() as Record<string, unknown>;
          const rawName = String(data.readerName || "").trim();
          const readerId = String(data.readerId || data.userId || "").trim();
          const tsObj = data.timestamp as { toDate?: () => Date } | undefined;
          const createdObj = data.createdAt as { toDate?: () => Date } | undefined;
          return {
            id: d.id,
            type: String(data.type || "gelir"),
            readerId,
            readerName: rawName,
            storyTitle: String(data.storyTitle || ""),
            amount: Number(data.amount || 0),
            paidCoinsSpent:
              typeof data.paidCoinsSpent === "number" ? data.paidCoinsSpent : undefined,
            bonusCoinsSpent:
              typeof data.bonusCoinsSpent === "number" ? data.bonusCoinsSpent : undefined,
            netAmount: typeof data.netAmount === "number" ? data.netAmount : undefined,
            earnedNetTL: typeof data.earnedNetTL === "number" ? data.earnedNetTL : undefined,
            earnedNetUSD:
              typeof data.earnedNetUSD === "number" ? data.earnedNetUSD : undefined,
            platformFeeTL:
              typeof data.platformFeeTL === "number" ? data.platformFeeTL : undefined,
            platformFeePct:
              typeof data.platformFeePct === "number" ? data.platformFeePct : undefined,
            isFoundingAuthor:
              typeof data.isFoundingAuthor === "boolean" ? data.isFoundingAuthor : undefined,
            coinOrigin: data.coinOrigin ? String(data.coinOrigin) : undefined,
            payoutRateTL:
              typeof data.payoutRateTL === "number" && data.payoutRateTL > 0
                ? data.payoutRateTL
                : undefined,
            payoutRateUSD:
              typeof data.payoutRateUSD === "number" && data.payoutRateUSD > 0
                ? data.payoutRateUSD
                : undefined,
            currency: data.currency ? String(data.currency) : undefined,
            durationMonths:
              typeof data.durationMonths === "number" ? data.durationMonths : undefined,
            timestampMs:
              tsObj?.toDate?.()?.getTime?.() || createdObj?.toDate?.()?.getTime?.() || 0,
          };
        });

        const missingIds = Array.from(
          new Set(
            rawRows
              .filter(
                (r) =>
                  (!r.readerName ||
                    r.readerName === "Okur" ||
                    r.readerName === "Okuyucu" ||
                    r.readerName === "Bir Okur" ||
                    r.readerName.toLowerCase() === "null") &&
                  r.readerId
              )
              .map((r) => r.readerId)
          )
        );

        const resolvedMap = new Map<string, string>();
        if (missingIds.length > 0) {
          await Promise.all(
            missingIds.map(async (rid) => {
              try {
                const uSnap = await getDoc(doc(db, "user_stats", rid));
                if (uSnap.exists()) {
                  const uData = uSnap.data() || {};
                  const realName = String(
                    uData.name || uData.username || uData.displayName || ""
                  ).trim();
                  if (realName) resolvedMap.set(rid, realName);
                }
              } catch {}
            })
          );
        }

        if (cancelled) return;
        setTransactions(
          rawRows.map((r) => ({
            ...r,
            readerName:
              r.readerName &&
              r.readerName !== "Okur" &&
              r.readerName !== "Okuyucu" &&
              r.readerName !== "Bir Okur" &&
              r.readerName.toLowerCase() !== "null"
                ? r.readerName
                : resolvedMap.get(r.readerId) || "",
          }))
        );
      })
      .catch(() => {});

    // Load withdrawal requests history
    getDocs(
      query(
        collection(db, "withdrawal_requests"),
        where("userId", "==", user.uid),
        orderBy("requestedAt", "desc"),
        limit(25)
      )
    )
      .catch(() =>
        getDocs(
          query(
            collection(db, "withdrawal_requests"),
            where("userId", "==", user.uid),
            limit(25)
          )
        )
      )
      .then((snap) => {
        if (cancelled) return;
        const list: WithdrawalRow[] = snap.docs
          .map((d) => {
            const data = d.data();
            const tsMs = data.requestedAt?.toDate?.()?.getTime?.() || 0;
            return {
              id: d.id,
              fullName: String(data.fullName || ""),
              paymentInfo: String(data.paymentInfo || data.iban || ""),
              amount: Number(data.amount || 0),
              amountTL: typeof data.amountTL === "number" ? data.amountTL : undefined,
              currency: String(data.currency || "TL"),
              status: String(data.status || "pending"),
              transferRef: data.transferRef ? String(data.transferRef) : undefined,
              rejectionReason: data.rejectionReason
                ? String(data.rejectionReason)
                : data.adminNote
                  ? String(data.adminNote)
                  : undefined,
              escrowLocked: data.escrowLocked === true,
              requestedAtMs: tsMs,
            };
          })
          .sort((a, b) => b.requestedAtMs - a.requestedAtMs);
        setWithdrawals(list);
      })
      .catch(() => {});

    // Active subscriptions (reader side)
    getDocs(
      query(
        collection(db, "users", user.uid, "activeSubscriptions"),
        orderBy("subscribedAt", "desc"),
        limit(50)
      )
    )
      .then(async (snap) => {
        if (cancelled) return;
        const nowMs = Date.now();
        const rows = await Promise.all(
          snap.docs.map(async (d) => {
            const data = d.data();
            const expiryMs = parseTimestampMs(data.expiryDate) ?? undefined;
            if (expiryMs && expiryMs <= nowMs) return null;
            let name = String(data.writerName || "").trim();
            let pic = String(data.writerPic || "").trim();
            if (!name) {
              try {
                const statsSnap = await getDoc(doc(db, "user_stats", d.id));
                if (statsSnap.exists()) {
                  name = String(statsSnap.data()?.name || statsSnap.data()?.username || "");
                  if (!pic) pic = String(statsSnap.data()?.profilePic || "");
                }
              } catch {}
            }
            return {
              id: d.id,
              name,
              pic,
              dateMs: parseTimestampMs(data.subscribedAt) || 0,
              expiryMs,
            } as SubRow;
          })
        );
        if (!cancelled) {
          setActiveSubs(rows.filter((r): r is SubRow => r !== null));
        }
      })
      .catch(() => {});

    // My subscribers (writer side)
    getDocs(
      query(
        collection(db, "users", user.uid, "subscribers"),
        orderBy("subscribedAt", "desc"),
        limit(50)
      )
    )
      .then(async (snap) => {
        if (cancelled) return;
        const nowMs = Date.now();
        const rows = await Promise.all(
          snap.docs.map(async (d) => {
            const data = d.data();
            const expiryMs = parseTimestampMs(data.expiryDate) ?? undefined;
            if (!expiryMs || expiryMs <= nowMs) return null;
            let name = String(data.readerName || "").trim();
            let pic = String(data.readerPic || "").trim();
            if (!name) {
              try {
                const statsSnap = await getDoc(doc(db, "user_stats", d.id));
                if (statsSnap.exists()) {
                  name = String(statsSnap.data()?.name || statsSnap.data()?.username || "");
                  if (!pic) pic = String(statsSnap.data()?.profilePic || "");
                }
              } catch {}
            }
            return {
              id: d.id,
              name,
              pic,
              dateMs: parseTimestampMs(data.firstSubscribedAt ?? data.subscribedAt) || 0,
              expiryMs,
            } as SubRow;
          })
        );
        if (!cancelled) {
          setMySubscribers(rows.filter((r): r is SubRow => r !== null));
        }
      })
      .catch(() => {});

    return () => {
      cancelled = true;
    };
  }, [user]);

  const paidCoins = Math.max(0, Number(profile?.codexCoins || 0));
  const bonusCoins = Math.max(0, Number(profile?.bonusCoins || 0));
  const totalReaderCoins = paidCoins + bonusCoins;
  const rawStats = profile?.stats;

  // Exact Server-Authoritative v3 Author Treasury & Zero-Double-Counting Ledger Math
  const financials = useMemo(() => {
    const stats = (rawStats || {}) as Record<string, unknown>;
    const legacyNetTL = computeAuthorLegacyNetTL(stats, economy);
    const totalNetTL = computeAuthorTotalNetTL(stats, economy);
    const withdrawnTL = Math.max(0, round2(stats.withdrawnTL || 0));
    const storedPendingTL = Math.max(0, round2(stats.pendingWithdrawalTL || 0));

    const unescrowedPendingTL = withdrawals
      .filter((w) => w.status === "pending" && w.escrowLocked !== true)
      .reduce((sum, w) => {
        if (typeof w.amountTL === "number" && w.amountTL > 0) return sum + w.amountTL;
        const cur = w.currency.toUpperCase();
        const isTL = cur === "TL" || cur === "TRY" || cur === "₺";
        return sum + (isTL ? w.amount : w.amount * effectiveUsdRate);
      }, 0);

    const pendingTotalTL = round2(storedPendingTL + unescrowedPendingTL);
    const availableTL = Math.max(0, round2(totalNetTL - withdrawnTL - pendingTotalTL));

    const toDisplay = (tl: number) =>
      isLocalUser ? round2(tl) : round2(tl / effectiveUsdRate);

    const availableDisplay = toDisplay(availableTL);
    const totalNetDisplay = toDisplay(totalNetTL);
    const pendingDisplay = toDisplay(pendingTotalTL);
    const withdrawnDisplay = toDisplay(withdrawnTL);

    // True v3 server breakdown counters (zero double-counting!)
    const v3SalesNetTL = Math.max(0, round2(stats.v3SalesNetTL || 0));
    const v3SubsNetTL = Math.max(0, round2(stats.v3SubsNetTL || 0));
    const v3TipsNetTL = Math.max(0, round2(stats.v3TipsNetTL || 0));
    const v3CoAuthorNetTL = Math.max(0, round2(stats.v3CoAuthorNetTL || 0));
    const v3TrNetTL = Math.max(0, round2(stats.v3TrNetTL || 0));
    const v3UsdNetTL = Math.max(0, round2(stats.v3UsdNetTL || 0));
    const v3PlatformFeeSavedTL = Math.max(0, round2(stats.v3PlatformFeeSavedTL || 0));

    const canWithdraw = availableDisplay >= minLimit;
    const progressPct = Math.min(
      100,
      Math.max(0, Math.round((availableDisplay / Math.max(1, minLimit)) * 100))
    );

    return {
      legacyNetTL,
      totalNetTL,
      pendingTotalTL,
      withdrawnTL,
      availableTL,
      availableDisplay,
      totalNetDisplay,
      pendingDisplay,
      withdrawnDisplay,
      v3SalesNetTL,
      v3SubsNetTL,
      v3TipsNetTL,
      v3CoAuthorNetTL,
      v3TrNetTL,
      v3UsdNetTL,
      v3PlatformFeeSavedTL,
      v3PlatformFeeSavedDisplay: toDisplay(v3PlatformFeeSavedTL),
      toDisplay,
      canWithdraw,
      progressPct,
    };
  }, [rawStats, economy, withdrawals, effectiveUsdRate, isLocalUser, minLimit]);

  const breakdownItems = useMemo(() => {
    const raw = [
      {
        id: "sales",
        label: t("walletV3CatSales", "Chapter & Story Sales"),
        tl: financials.v3SalesNetTL,
        color: "bg-[#F97316]",
        dot: "bg-[#F97316]",
      },
      {
        id: "subs",
        label: t("walletV3CatSubs", "Writer Subscriptions"),
        tl: financials.v3SubsNetTL,
        color: "bg-teal-500",
        dot: "bg-teal-500",
      },
      {
        id: "tips",
        label: t("walletV3CatTips", "Tips & Patronage"),
        tl: financials.v3TipsNetTL,
        color: "bg-amber-400",
        dot: "bg-amber-400",
      },
      {
        id: "coauthor",
        label: t("walletV3CatCoAuthor", "Co-Author Shares"),
        tl: financials.v3CoAuthorNetTL,
        color: "bg-violet-500",
        dot: "bg-violet-500",
      },
      {
        id: "legacy",
        label: t("walletV3CatLegacy", "Pre-v3 Locked Balance"),
        tl: financials.legacyNetTL,
        color: "bg-slate-400",
        dot: "bg-slate-400",
      },
    ];
    const totalSum = raw.reduce((acc, x) => acc + x.tl, 0);
    return raw.map((x) => ({
      ...x,
      display: financials.toDisplay(x.tl),
      pct: totalSum > 0 ? Math.round((x.tl / totalSum) * 100) : 0,
    }));
  }, [financials, t]);

  const filteredTransactions = useMemo(() => {
    if (txFilter === "all") return transactions;
    return transactions.filter((tx) => {
      if (txFilter === "payouts") return tx.type === "withdrawal_paid";
      if (txFilter === "subs") return tx.type.includes("subscription");
      if (txFilter === "tips") return tx.type === "tip" || tx.type === "patronage";
      return (
        tx.type !== "withdrawal_paid" &&
        !tx.type.includes("subscription") &&
        tx.type !== "tip" &&
        tx.type !== "patronage"
      );
    });
  }, [transactions, txFilter]);

  const isPasswordAccount = Boolean(
    user?.providerData.some((p) => p.providerId === "password")
  );
  const needsEmailVerify = Boolean(user && isPasswordAccount && !user.emailVerified);

  const cleanIban = iban.replace(/\s+/g, "").toUpperCase();
  const ibanCheckValid = isLocalUser
    ? isValidTurkishIban(cleanIban)
    : iban.trim().length >= 6;
  const nameCheckValid =
    fullName.trim().length >= 4 &&
    fullName.trim().split(/\s+/).filter(Boolean).length >= 2;
  const parsedAmount = Number(amount || 0);
  const amountCheckValid =
    Number.isFinite(parsedAmount) &&
    parsedAmount >= minLimit &&
    parsedAmount <= financials.availableDisplay + 0.01;

  const setQuickPercent = (pct: number) => {
    const val = round2((financials.availableDisplay * pct) / 100);
    setAmount(val > 0 ? val.toFixed(2) : "");
  };

  const handleWithdraw = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || submitting) return;

    if (needsEmailVerify) {
      setMsg({
        type: "err",
        text: t(
          "webWithdrawEmailVerifyRequired",
          "For security, you must verify your email address before requesting a withdrawal."
        ),
      });
      return;
    }
    if (!nameCheckValid) {
      setMsg({
        type: "err",
        text: t(
          "webWithdrawInvalidName",
          "Enter the valid First and Last Name of the account holder."
        ),
      });
      return;
    }
    if (!ibanCheckValid) {
      setMsg({
        type: "err",
        text: isLocalUser
          ? t(
              "webWithdrawInvalidTrIban",
              "Invalid TR IBAN number. Enter a valid 26-character IBAN starting with TR."
            )
          : t(
              "webWithdrawInvalidIntlPayment",
              "Enter valid SWIFT / PayPal / bank account information."
            ),
      });
      return;
    }
    if (!amountCheckValid) {
      setMsg({
        type: "err",
        text:
          parsedAmount < minLimit
            ? t("webWithdrawMinAmountError", "Minimum withdrawal amount is {min} {sym}.", {
                min: minLimit,
                sym: currencySym,
              })
            : t(
                "webWithdrawMaxAmountError",
                "You cannot exceed your withdrawable balance (Max: {max} {sym}).",
                {
                  max: financials.availableDisplay.toFixed(2),
                  sym: currencySym,
                }
              ),
      });
      return;
    }
    if (!confirmedCheck) {
      setMsg({
        type: "err",
        text: t(
          "webWithdrawConfirmCheckboxRequired",
          "Check the verification and deduction confirmation box to continue."
        ),
      });
      return;
    }

    setSubmitting(true);
    setMsg(null);
    try {
      const fn = httpsCallable<
        {
          fullName: string;
          paymentInfo: string;
          amount: number;
          currency: "TL" | "USD";
        },
        {
          success: boolean;
          requestId?: string;
          amountTL?: number;
          error?: string;
          available?: number;
        }
      >(functions, "requestWithdrawal");

      const res = await fn({
        fullName: fullName.trim(),
        paymentInfo: isLocalUser ? cleanIban : iban.trim(),
        amount: parsedAmount,
        currency: isLocalUser ? "TL" : "USD",
      });

      if (!res.data.success) {
        setMsg({
          type: "err",
          text:
            res.data.error === "INSUFFICIENT_BALANCE"
              ? t(
                  "webWithdrawInsufficientBalance",
                  "Withdrawable balance is insufficient (Available: {available} {sym}).",
                  {
                    available: (res.data.available ?? financials.availableDisplay).toFixed(2),
                    sym: currencySym,
                  }
                )
              : t("webWithdrawVerifyFailed", "Request could not be verified."),
        });
        return;
      }

      setWithdrawals((prev) => [
        {
          id: res.data.requestId || String(Date.now()),
          fullName: fullName.trim(),
          paymentInfo: isLocalUser ? cleanIban : iban.trim(),
          amount: parsedAmount,
          amountTL:
            res.data.amountTL ??
            (isLocalUser ? parsedAmount : round2(parsedAmount * effectiveUsdRate)),
          currency: isLocalUser ? "TL" : "USD",
          status: "pending",
          escrowLocked: true,
          requestedAtMs: Date.now(),
        },
        ...prev,
      ]);
      setAmount("");
      setConfirmedCheck(false);
      setMsg({
        type: "ok",
        text: t(
          "webWithdrawRequestSubmitted",
          "Your withdrawal request passed verification and was sent for admin approval."
        ),
      });
      setPayoutOpen(false);
    } catch (err: unknown) {
      const errMsg =
        err instanceof Error && err.message
          ? err.message
          : t("webWithdrawCreateError", "An error occurred while creating the request.");
      setMsg({ type: "err", text: errMsg });
    } finally {
      setSubmitting(false);
    }
  };

  const handleCancelWithdrawal = async (w: WithdrawalRow) => {
    setCancellingId(w.id);
    setMsg(null);
    try {
      const fn = httpsCallable<{ requestId: string }, { success: boolean }>(
        functions,
        "cancelWithdrawalRequest"
      );
      await fn({ requestId: w.id });
      setWithdrawals((prev) =>
        prev.map((row) => (row.id === w.id ? { ...row, status: "cancelled" } : row))
      );
      setMsg({
        type: "ok",
        text: t("success", "Success"),
      });
    } catch (err) {
      setMsg({
        type: "err",
        text: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setCancellingId(null);
    }
  };

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <WalletIcon className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("walletV3Title", "Author Wallet")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webWalletLoginPrompt",
              "Sign in to view your coin balance, earnings, and subscriptions."
            )}
          </p>
          <div className="flex flex-wrap justify-center gap-3">
            <Link prefetch={false} href="/login?next=%2Fwallet" className="folio-btn folio-btn-coral">
              {t("login", "Sign In")}
            </Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Top Workspace Header + Route Tab Switcher */}
      <div className="folio-bento p-5 sm:p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">
            {t("walletV3Eyebrow", "AUTHOR TREASURY & EARNINGS")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold text-ink-primary">
            {tab === "store"
              ? t("coinStore", "Coin Store")
              : tab === "subs"
                ? t("webSubscriptionsTab", "Subscriptions")
                : t("walletV3Title", "Author Wallet")}
          </h1>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => switchTab("store")}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "store" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Coins className="h-3.5 w-3.5" />
            <span>{t("coinStore", "Coin Store")}</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("wallet")}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "wallet" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <WalletIcon className="h-3.5 w-3.5" />
            <span>{t("webWalletTab", "Wallet")}</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("subs")}
            className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
              tab === "subs" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Users className="h-3.5 w-3.5" />
            <span>{t("webSubscriptionsTab", "Subscriptions")}</span>
          </button>
        </div>
      </div>

      {/* Global Toast Banner */}
      {msg && (
        <div
          className={`flex items-center justify-between gap-3 rounded-[16px] border px-4 py-3 text-xs sm:text-sm font-semibold ${
            msg.type === "ok"
              ? "border-[var(--status-success)]/40 bg-[var(--status-success)]/10 text-[var(--status-success)]"
              : "border-[var(--status-danger)]/40 bg-[var(--status-danger)]/10 text-[var(--status-danger)]"
          }`}
        >
          <div className="flex items-center gap-2">
            {msg.type === "ok" ? (
              <CheckCircle2 className="h-4 w-4 shrink-0" />
            ) : (
              <AlertCircle className="h-4 w-4 shrink-0" />
            )}
            <span>{msg.text}</span>
          </div>
          <button
            type="button"
            onClick={() => setMsg(null)}
            className="opacity-70 hover:opacity-100 cursor-pointer"
          >
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      {/* TAB 1: COIN STORE (v3 DUAL-REGION PRICING) */}
      {tab === "store" && <CoinStorePanel focusPremium={focusPremium} />}

      {/* TAB 2: AUTHOR WALLET v3 (NOCTURNAL EDITORIAL FINTECH) */}
      {tab === "wallet" && (
        <div className="space-y-6">
          {/* 1. MIDNIGHT CHARCOAL #0E1017 VAULT HERO CARD */}
          <section className="relative overflow-hidden rounded-[26px] border border-[#F97316]/25 bg-[#0E1017] text-[#FAF7F2] p-6 sm:p-8 shadow-[0_26px_64px_-24px_rgba(14,16,23,0.75)] space-y-6">
            <div
              aria-hidden="true"
              className="pointer-events-none absolute -top-24 -right-16 h-64 w-64 rounded-full bg-[#F97316]/18 blur-3xl"
            />
            {isFoundingAuthor && (
              <div
                aria-hidden="true"
                className="pointer-events-none absolute -bottom-24 -left-16 h-64 w-64 rounded-full bg-[#F59E0B]/16 blur-3xl"
              />
            )}

            {/* Top Bar: Author Rate Pill + TRY/USD Segmented Toggle */}
            <div className="relative z-10 flex flex-wrap items-center justify-between gap-3">
              <div className="flex flex-wrap items-center gap-2.5">
                {isFoundingAuthor ? (
                  <span className="inline-flex items-center gap-1.5 rounded-full border border-[#F59E0B]/60 bg-gradient-to-r from-[#231B0B] to-[#17130C] px-3 py-1 folio-mono text-[11px] font-extrabold tracking-wide text-[#FCD34D] shadow-[0_6px_20px_-8px_rgba(245,158,11,0.6)]">
                    <Award className="h-3.5 w-3.5 text-[#F59E0B]" />
                    <span>
                      {t("walletV3FoundingRatePill", "FOUNDING #{num} · 0% PLATFORM FEE", {
                        num: foundingAuthorNumber ?? "",
                      })}
                    </span>
                  </span>
                ) : (
                  <span className="inline-flex items-center gap-1.5 rounded-full border border-[#F97316]/45 bg-[#F97316]/15 px-3 py-1 folio-mono text-[11px] font-bold tracking-wide text-[#FB923C]">
                    <Percent className="h-3.5 w-3.5" />
                    <span>
                      {t("walletV3StandardRatePill", "STANDARD · 70% AUTHOR SHARE")}
                    </span>
                  </span>
                )}
                <span className="folio-mono text-[11px] text-[#FAF7F2]/60">
                  {getAuthorNameDisplay(profile?.name || user?.displayName, t)}
                </span>
              </div>

              {/* Currency Display Switcher */}
              <div className="inline-flex items-center rounded-[12px] border border-white/15 bg-white/[0.06] p-1 folio-mono text-[11px] font-bold">
                <button
                  type="button"
                  onClick={() => setCurrencyOverride("TL")}
                  className={`rounded-[9px] px-3 py-1 transition-colors cursor-pointer ${
                    isLocalUser
                      ? "bg-[#F97316] text-[#0E1017] font-extrabold"
                      : "text-[#FAF7F2]/70 hover:text-[#FAF7F2]"
                  }`}
                >
                  TRY (₺)
                </button>
                <button
                  type="button"
                  onClick={() => setCurrencyOverride("USD")}
                  className={`rounded-[9px] px-3 py-1 transition-colors cursor-pointer ${
                    !isLocalUser
                      ? "bg-[#F97316] text-[#0E1017] font-extrabold"
                      : "text-[#FAF7F2]/70 hover:text-[#FAF7F2]"
                  }`}
                >
                  USD ($)
                </button>
              </div>
            </div>

            {/* Balance & Primary Request Payout CTA */}
            <div className="relative z-10 flex flex-col md:flex-row md:items-end justify-between gap-6">
              <div className="space-y-2">
                <div className="folio-mono text-[11px] font-bold uppercase tracking-widest text-[#FAF7F2]/60">
                  {t("walletV3WithdrawableLabel", "WITHDRAWABLE NET BALANCE")}
                </div>
                <div className="folio-mono text-4xl sm:text-5xl font-black tracking-tight text-[#FAF7F2] leading-none">
                  {formatMoney(financials.availableDisplay, isLocalUser, locale)}
                </div>
              </div>

              <div className="flex flex-wrap items-center gap-3 shrink-0">
                <button
                  type="button"
                  onClick={() => {
                    setMsg(null);
                    setPayoutOpen(true);
                  }}
                  className="folio-btn folio-btn-coral !py-3 !px-6 !text-sm font-bold shadow-[0_12px_28px_-10px_rgba(249,115,22,0.65)] cursor-pointer"
                >
                  <Banknote className="h-4 w-4" />
                  <span>{t("walletV3WithdrawCta", "Request Payout")}</span>
                </button>
              </div>
            </div>

            {/* Min Payout Threshold Progress Bar */}
            <div className="relative z-10 rounded-[16px] border border-white/10 bg-white/[0.04] p-4 space-y-2">
              <div className="flex flex-wrap items-center justify-between gap-2 folio-mono text-[11px]">
                <span className="text-[#FAF7F2]/75">
                  {financials.canWithdraw ? (
                    <span className="inline-flex items-center gap-1.5 font-bold text-emerald-400">
                      <CheckCircle2 className="h-3.5 w-3.5" />
                      {t("walletV3ReadyToWithdraw", "Ready to withdraw")}
                    </span>
                  ) : (
                    <span className="inline-flex items-center gap-1.5">
                      <Lock className="h-3.5 w-3.5 text-[#F97316]" />
                      {t("walletV3MinThresholdProgress", "Minimum payout target: {target}", {
                        target: formatMoney(minLimit, isLocalUser, locale),
                      })}
                    </span>
                  )}
                </span>
                <span
                  className={`font-extrabold ${
                    financials.canWithdraw ? "text-emerald-400" : "text-[#F97316]"
                  }`}
                >
                  {financials.progressPct}%
                </span>
              </div>
              <div className="h-2 w-full overflow-hidden rounded-full bg-white/10">
                <div
                  className={`h-full rounded-full transition-all duration-500 ${
                    financials.canWithdraw
                      ? "bg-emerald-400"
                      : "bg-gradient-to-r from-[#F97316] via-[#F59E0B] to-[#FCD34D]"
                  }`}
                  style={{ width: `${financials.progressPct}%` }}
                />
              </div>
            </div>

            {/* Founding Author Cumulative Platform Fee Saved Banner */}
            {(isFoundingAuthor || financials.v3PlatformFeeSavedTL > 0) && (
              <div className="relative z-10 flex flex-wrap items-center justify-between gap-3 rounded-[16px] border border-[#F59E0B]/40 bg-gradient-to-r from-[#F59E0B]/15 via-[#F97316]/10 to-emerald-500/10 px-4 py-3 text-xs sm:text-sm">
                <div className="flex items-center gap-2.5 text-[#FCD34D] font-bold">
                  <Sparkles className="h-4 w-4 text-[#F59E0B] shrink-0" />
                  <span>
                    {t(
                      "walletV3FeeSavedBanner",
                      "Founding Author Advantage: You saved {amount} in Codex platform fees!",
                      {
                        amount: formatMoney(
                          financials.v3PlatformFeeSavedDisplay,
                          isLocalUser,
                          locale
                        ),
                      }
                    )}
                  </span>
                </div>
              </div>
            )}
          </section>

          {/* 2. FOUR BENTO SUMMARY CARDS */}
          <section className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
            <div className="folio-bento p-5 space-y-2">
              <div className="flex items-center justify-between">
                <span className="folio-mono text-[10.5px] font-bold uppercase tracking-wider text-ink-muted">
                  {t("walletV3StatLifetimeNet", "Lifetime Net Earnings")}
                </span>
                <TrendingUp className="h-4 w-4 text-[var(--status-success)]" />
              </div>
              <div className="folio-mono text-2xl font-extrabold text-ink-primary">
                {formatMoney(financials.totalNetDisplay, isLocalUser, locale)}
              </div>
            </div>

            <div className="folio-bento p-5 space-y-2">
              <div className="flex items-center justify-between">
                <span className="folio-mono text-[10.5px] font-bold uppercase tracking-wider text-ink-muted">
                  {t("walletV3StatPendingEscrow", "Pending Payout")}
                </span>
                <Clock className="h-4 w-4 text-amber-500" />
              </div>
              <div className="folio-mono text-2xl font-extrabold text-ink-primary">
                {formatMoney(financials.pendingDisplay, isLocalUser, locale)}
              </div>
            </div>

            <div className="folio-bento p-5 space-y-2">
              <div className="flex items-center justify-between">
                <span className="folio-mono text-[10.5px] font-bold uppercase tracking-wider text-ink-muted">
                  {t("walletV3StatPaidOut", "Total Paid Out")}
                </span>
                <CheckCircle2 className="h-4 w-4 text-petrol" />
              </div>
              <div className="folio-mono text-2xl font-extrabold text-ink-primary">
                {formatMoney(financials.withdrawnDisplay, isLocalUser, locale)}
              </div>
            </div>

            <div className="folio-bento p-5 space-y-2">
              <div className="flex items-center justify-between">
                <span className="folio-mono text-[10.5px] font-bold uppercase tracking-wider text-ink-muted">
                  {t("walletV3StatReaderCoins", "Reader Coin Wallet")}
                </span>
                <button
                  type="button"
                  onClick={() => switchTab("store")}
                  className="folio-mono text-[10.5px] font-bold text-coral hover:underline cursor-pointer"
                >
                  + {t("topUp", "Top Up")}
                </button>
              </div>
              <div className="folio-mono text-2xl font-extrabold text-ink-primary">
                {formatLocaleNumber(totalReaderCoins, locale)}{" "}
                <span className="text-xs font-bold text-coral">COIN</span>
              </div>
              <div className="folio-mono text-[11px] text-ink-muted">
                {t("walletV3PaidBonusSplit", "{paid} Paid · {bonus} Bonus", {
                  paid: formatLocaleNumber(paidCoins, locale),
                  bonus: formatLocaleNumber(bonusCoins, locale),
                })}
              </div>
            </div>
          </section>

          {/* 3. TRANSPARENT UNIT ECONOMICS STRIP */}
          <section className="folio-bento p-5 sm:p-6 space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2.5">
                <div className="flex h-9 w-9 items-center justify-center rounded-[12px] bg-[#F97316]/12 text-[#EA580C] dark:text-[#FB923C]">
                  <Info className="h-4.5 w-4.5" />
                </div>
                <h2 className="folio-display text-lg sm:text-xl font-bold text-ink-primary">
                  {t("walletV3UnitEconomicsTitle", "Transparent Unit Economics")}
                </h2>
              </div>
              <span
                className={`folio-badge ${
                  isFoundingAuthor
                    ? "!border-[#F59E0B]/50 !bg-[#0E1017] !text-[#FCD34D]"
                    : "folio-badge-coral"
                }`}
              >
                {isFoundingAuthor
                  ? `1 Coin → ${authorRates.tl.toFixed(2)} ₺ / $${authorRates.usd.toFixed(3)}`
                  : `1 Coin → ${authorRates.tl.toFixed(3)} ₺ / $${authorRates.usd.toFixed(4)}`}
              </span>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              <div className="folio-bento-elevated px-4 py-3 flex items-center gap-2.5 text-xs sm:text-sm font-semibold text-ink-primary">
                <span className="folio-mono rounded-md bg-card border border-border-subtle px-2 py-0.5 text-[10.5px] font-extrabold text-coral shrink-0">
                  TR
                </span>
                <span>
                  {t(
                    "walletV3UnitEconomicsTr",
                    "TR Store: 1 Coin = 3.00 ₺ → Post-store/tax net 1.75 ₺"
                  )}
                </span>
              </div>
              <div className="folio-bento-elevated px-4 py-3 flex items-center gap-2.5 text-xs sm:text-sm font-semibold text-ink-primary">
                <span className="folio-mono rounded-md bg-card border border-border-subtle px-2 py-0.5 text-[10.5px] font-extrabold text-petrol shrink-0">
                  USD
                </span>
                <span>
                  {t(
                    "walletV3UnitEconomicsUsd",
                    "Global Store: 1 Coin = $0.25 → Post-store/tax net $0.145"
                  )}
                </span>
              </div>
            </div>

            <div className="flex flex-wrap items-center justify-between gap-3 pt-0.5">
              <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed max-w-3xl">
                {isFoundingAuthor
                  ? t(
                      "walletV3UnitEconomicsFoundingNote",
                      "As a Verified Founding Author, Codex charges 0% platform fee. After mandatory Apple/Google store commission and statutory taxes, 100% of net proceeds go to you."
                    )
                  : t(
                      "walletV3UnitEconomicsStandardNote",
                      "After mandatory Apple/Google store commission and statutory taxes, 70% of net proceeds go to the author and 30% covers the Codex platform fee. 0% extra withdrawal fee."
                    )}
              </p>

              {!isFoundingAuthor && (
                <Link
                  prefetch={false}
                  href="/founding-author"
                  className="inline-flex items-center gap-1.5 rounded-full border border-[#F59E0B]/45 bg-amber-500/10 px-3.5 py-1.5 text-xs font-bold text-amber-700 dark:text-[#FCD34D] hover:bg-amber-500/20 transition-colors shrink-0"
                >
                  <Feather className="h-3.5 w-3.5 text-[#F59E0B]" />
                  <span>{t("foundingAuthorMenuTitle", "Founding Author Application")}</span>
                </Link>
              )}
            </div>
          </section>

          {/* 4. LIFETIME REVENUE BREAKDOWN + PAYOUT REQUESTS GRID */}
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
            {/* LEFT: LIFETIME REVENUE BREAKDOWN + TRANSACTION LEDGER */}
            <div className="lg:col-span-7 space-y-6">
              {/* Lifetime Revenue Breakdown (True Server Counters) */}
              <section className="folio-bento p-5 sm:p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <h2 className="folio-display text-lg font-bold text-ink-primary">
                    {t("walletV3RevenueBreakdownTitle", "Lifetime Revenue Breakdown")}
                  </h2>
                  <span className="folio-mono text-xs font-bold text-ink-primary">
                    {formatMoney(financials.totalNetDisplay, isLocalUser, locale)}
                  </span>
                </div>

                {/* Stacked Proportional Bar */}
                <div className="h-3 w-full overflow-hidden rounded-full bg-elevated flex">
                  {breakdownItems.map((cat) =>
                    cat.pct > 0 ? (
                      <div
                        key={cat.id}
                        title={`${cat.label}: ${formatMoney(cat.display, isLocalUser, locale)}`}
                        className={`h-full ${cat.color} transition-all duration-500`}
                        style={{ width: `${Math.max(2, cat.pct)}%` }}
                      />
                    ) : null
                  )}
                </div>

                {/* Breakdown Legend Rows */}
                <div className="divide-y divide-border-subtle">
                  {breakdownItems.map((cat) => (
                    <div
                      key={cat.id}
                      className="py-2.5 flex items-center justify-between gap-3 text-xs sm:text-sm"
                    >
                      <div className="flex items-center gap-2.5 min-w-0">
                        <span className={`h-2.5 w-2.5 rounded-full shrink-0 ${cat.dot}`} />
                        <span className="font-medium text-ink-secondary truncate">
                          {cat.label}
                        </span>
                      </div>
                      <div className="flex items-center gap-3 shrink-0 folio-mono">
                        <span className="text-[11px] text-ink-muted">{cat.pct}%</span>
                        <span className="font-bold text-ink-primary">
                          {formatMoney(cat.display, isLocalUser, locale)}
                        </span>
                      </div>
                    </div>
                  ))}
                </div>

                {/* TR vs Global USD Reader Origin Mix */}
                <div className="rounded-[12px] border border-border-subtle bg-elevated/70 px-3.5 py-2.5 flex items-center gap-2 text-xs text-ink-secondary">
                  <Globe className="h-3.5 w-3.5 text-petrol shrink-0" />
                  <span className="folio-mono font-semibold">
                    {t(
                      "walletV3OriginMix",
                      "Reader Origin Mix: TR {trAmt} · Global USD {usdAmt}",
                      {
                        trAmt: formatMoney(financials.v3TrNetTL, true, locale),
                        usdAmt: formatMoney(
                          round2(financials.v3UsdNetTL / effectiveUsdRate),
                          false,
                          locale
                        ),
                      }
                    )}
                  </span>
                </div>
              </section>

              {/* Filtered Transaction Ledger */}
              <section className="folio-bento p-5 sm:p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h2 className="folio-display text-lg font-bold text-ink-primary">
                    {t("walletV3LedgerTitle", "Transaction Ledger")}
                  </h2>
                  <div className="flex flex-wrap items-center gap-1.5">
                    {(
                      [
                        ["all", t("walletV3FilterAll", "All")],
                        ["sales", t("walletV3FilterSales", "Sales")],
                        ["subs", t("walletV3FilterSubs", "Subscriptions")],
                        ["tips", t("walletV3FilterTips", "Tips")],
                        ["payouts", t("walletV3FilterPayouts", "Payouts")],
                      ] as const
                    ).map(([key, label]) => (
                      <button
                        key={key}
                        type="button"
                        onClick={() => setTxFilter(key)}
                        className={`rounded-full border px-3 py-1 folio-mono text-[10.5px] font-bold transition-colors cursor-pointer ${
                          txFilter === key
                            ? "border-[#F97316] bg-[#F97316] text-white"
                            : "border-border-subtle bg-canvas text-ink-secondary hover:border-[#F97316]/60"
                        }`}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                </div>

                {filteredTransactions.length === 0 ? (
                  <p className="py-6 text-center text-sm text-ink-muted">
                    {t(
                      "walletV3EmptyLedger",
                      "No financial transactions match this filter yet."
                    )}
                  </p>
                ) : (
                  <div className="divide-y divide-border-subtle">
                    {filteredTransactions.map((tx) => {
                      const isWithdrawal = tx.type === "withdrawal_paid";
                      const isSub = tx.type.includes("subscription");
                      const hasV3Locked = typeof tx.earnedNetTL === "number";

                      // Exact locked net earning (v3 locked vs legacy)
                      let netDisplay = 0;
                      if (isWithdrawal) {
                        netDisplay = tx.amount;
                      } else if (hasV3Locked) {
                        netDisplay = isLocalUser
                          ? round2(tx.earnedNetTL ?? 0)
                          : round2(
                              tx.earnedNetUSD ??
                                (tx.earnedNetTL ?? 0) / effectiveUsdRate
                            );
                      } else {
                        const unit = tx.netAmount ?? tx.amount;
                        const legacyTL =
                          isSub && tx.netAmount === undefined
                            ? unit * (1 - LEGACY_SUB_TAX)
                            : unit * (tx.payoutRateTL ?? economy.legacyCoinNetTL);
                        netDisplay = isLocalUser
                          ? round2(legacyTL)
                          : round2(legacyTL / effectiveUsdRate);
                      }

                      const feeTL = typeof tx.platformFeeTL === "number" ? tx.platformFeeTL : 0;
                      const feeDisplay = isLocalUser
                        ? round2(feeTL)
                        : round2(feeTL / effectiveUsdRate);
                      const isZeroFee =
                        hasV3Locked &&
                        (tx.platformFeePct === 0 || tx.isFoundingAuthor === true);

                      const originChip = (() => {
                        if (isWithdrawal || !tx.coinOrigin) return null;
                        switch (tx.coinOrigin) {
                          case "tr":
                            return {
                              label: t("walletV3OriginTr", "TR Pool"),
                              cls: "border-[#F97316]/35 bg-[#F97316]/10 text-[#EA580C] dark:text-[#FB923C]",
                            };
                          case "usd":
                            return {
                              label: t("walletV3OriginUsd", "Global USD"),
                              cls: "border-petrol/35 bg-[var(--petrol-teal)]/10 text-petrol",
                            };
                          case "bonus":
                            return {
                              label: t("walletV3OriginBonus", "Bonus"),
                              cls: "border-amber-500/35 bg-amber-500/10 text-amber-700 dark:text-amber-300",
                            };
                          case "mixed":
                            return {
                              label: t("walletV3OriginMixed", "Mixed"),
                              cls: "border-violet-500/35 bg-violet-500/10 text-violet-700 dark:text-violet-300",
                            };
                          default:
                            return null;
                        }
                      })();

                      const txDateLabel = tx.timestampMs
                        ? formatLocaleDateTime(tx.timestampMs, locale, {
                            day: "numeric",
                            month: "short",
                            hour: "2-digit",
                            minute: "2-digit",
                          })
                        : "";

                      return (
                        <div
                          key={tx.id}
                          className="py-3.5 flex items-start justify-between gap-3 text-xs sm:text-sm"
                        >
                          <div className="flex items-start gap-3 min-w-0">
                            <div
                              className={`mt-0.5 flex h-8 w-8 items-center justify-center rounded-[10px] shrink-0 ${
                                isWithdrawal
                                  ? "bg-sky-500/12 text-sky-600 dark:text-sky-400"
                                  : "bg-[var(--status-success)]/12 text-[var(--status-success)]"
                              }`}
                            >
                              {isWithdrawal ? (
                                <ArrowUpRight className="h-4 w-4" />
                              ) : (
                                <ArrowDownLeft className="h-4 w-4" />
                              )}
                            </div>

                            <div className="min-w-0 space-y-1">
                              <div className="font-bold text-ink-primary truncate">
                                {isWithdrawal
                                  ? tx.storyTitle &&
                                    !tx.storyTitle.startsWith("Ödeme Dekontu:") &&
                                    !tx.storyTitle.startsWith("Yazar Ödemesi")
                                    ? `${t("webStatusPaid", "Payout Sent")} · ${tx.storyTitle}`
                                    : t("webStatusPaid", "Payout Sent")
                                  : tx.readerName || t("webAReader", "A Reader")}
                                {!isWithdrawal && isSub && tx.durationMonths
                                  ? ` · ${tx.durationMonths} ${t("webMonthsUnit", "mo")}`
                                  : ""}
                              </div>
                              <div className="flex flex-wrap items-center gap-1.5 folio-mono text-[11px] text-ink-muted">
                                <span>{getTxTypeLabel(tx.type, t)}</span>
                                {!isWithdrawal && tx.storyTitle && (
                                  <span className="truncate max-w-[200px]">
                                    ({tx.storyTitle})
                                  </span>
                                )}
                                {txDateLabel && <span>· {txDateLabel}</span>}
                              </div>
                              {!isWithdrawal && (
                                <div className="flex flex-wrap items-center gap-1.5 pt-0.5">
                                  <span className="folio-mono text-[10px] font-bold rounded border border-border-subtle bg-elevated px-1.5 py-0.5 text-ink-secondary">
                                    {tx.amount} {t("coin", "Coin")}
                                  </span>
                                  {originChip && (
                                    <span
                                      className={`folio-mono text-[10px] font-bold rounded border px-1.5 py-0.5 ${originChip.cls}`}
                                    >
                                      {originChip.label}
                                    </span>
                                  )}
                                  {isZeroFee && (
                                    <span className="folio-mono text-[10px] font-bold rounded border border-[#F59E0B]/45 bg-[#0E1017] text-[#FCD34D] px-1.5 py-0.5">
                                      {t("walletV3PlatformFeeZero", "0% Codex Fee")}
                                    </span>
                                  )}
                                </div>
                              )}
                            </div>
                          </div>

                          <div className="text-right shrink-0 space-y-0.5">
                            <div
                              className={`folio-mono font-extrabold ${
                                isWithdrawal
                                  ? "text-sky-600 dark:text-sky-400"
                                  : "text-[var(--status-success)]"
                              }`}
                            >
                              {isWithdrawal
                                ? `-${netDisplay.toFixed(2)} ${tx.currency || currencySym}`
                                : `+${formatMoney(netDisplay, isLocalUser, locale)}`}
                            </div>
                            {!isWithdrawal && !isZeroFee && feeTL > 0 && (
                              <div className="folio-mono text-[10.5px] text-ink-muted">
                                {t(
                                  "walletV3PlatformFeeLine",
                                  "Codex Fee ({pct}%): -{amount}",
                                  {
                                    pct: tx.platformFeePct ?? 30,
                                    amount: formatMoney(feeDisplay, isLocalUser, locale),
                                  }
                                )}
                              </div>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </section>
            </div>

            {/* RIGHT: PAYOUT REQUESTS PANEL */}
            <div className="lg:col-span-5 space-y-6">
              <section className="folio-bento p-5 sm:p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div className="flex items-center gap-2">
                    <Banknote className="h-5 w-5 text-coral" />
                    <h2 className="folio-display text-lg font-bold text-ink-primary">
                      {t("walletV3PayoutRequestsTitle", "Payout Requests")}
                    </h2>
                  </div>
                  <button
                    type="button"
                    onClick={() => {
                      setMsg(null);
                      setPayoutOpen(true);
                    }}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                  >
                    {t("walletV3WithdrawCta", "Request Payout")}
                  </button>
                </div>

                {withdrawals.length === 0 ? (
                  <div className="rounded-[14px] border border-dashed border-border-subtle bg-elevated/40 p-6 text-center space-y-2">
                    <ShieldCheck className="h-6 w-6 text-ink-muted mx-auto" />
                    <p className="text-xs text-ink-muted">
                      {t("webNoWithdrawalsYet", "You have no withdrawal requests yet.")}
                    </p>
                  </div>
                ) : (
                  <div className="divide-y divide-border-subtle">
                    {withdrawals.map((w) => {
                      const isPaid = w.status === "paid" || w.status === "approved";
                      const isRejected = w.status === "rejected";
                      const isCancelled = w.status === "cancelled";
                      const isPending = w.status === "pending";
                      return (
                        <div
                          key={w.id}
                          className="py-3.5 flex items-start justify-between gap-3 text-xs"
                        >
                          <div className="min-w-0 space-y-1">
                            <div className="folio-mono text-sm font-extrabold text-ink-primary">
                              {w.amount.toFixed(2)} {w.currency}
                            </div>
                            <div className="folio-mono text-[11px] text-ink-muted truncate">
                              {w.paymentInfo}
                            </div>
                            <div className="folio-mono text-[10.5px] text-ink-muted">
                              {w.requestedAtMs
                                ? formatLocaleDate(w.requestedAtMs, locale)
                                : t("azOnce", "Just now")}
                            </div>
                            {w.transferRef && (
                              <div className="folio-mono text-[11px] font-semibold text-[var(--status-success)] truncate">
                                {t("walletV3TransferRefLabel", "Transfer Ref: {ref}", {
                                  ref: w.transferRef,
                                })}
                              </div>
                            )}
                            {isRejected && w.rejectionReason && (
                              <div className="text-[11px] text-[var(--status-danger)]">
                                {w.rejectionReason}
                              </div>
                            )}
                          </div>

                          <div className="flex flex-col items-end gap-1.5 shrink-0">
                            <span
                              className={`folio-badge inline-flex items-center gap-1 ${
                                isPaid
                                  ? "!text-[var(--status-success)] !border-[var(--status-success)]/35"
                                  : isRejected || isCancelled
                                    ? "!text-[var(--status-danger)] !border-[var(--status-danger)]/35"
                                    : "!text-amber-600 dark:!text-amber-300 !border-amber-500/35"
                              }`}
                            >
                              {isPaid ? (
                                <CheckCircle2 className="h-3 w-3" />
                              ) : isRejected || isCancelled ? (
                                <XCircle className="h-3 w-3" />
                              ) : (
                                <Clock className="h-3 w-3" />
                              )}
                              <span>
                                {isPaid
                                  ? t("webStatusPaid", "Paid")
                                  : isRejected
                                    ? t("webStatusRejected", "Rejected")
                                    : isCancelled
                                      ? t("cancel", "Cancelled")
                                      : t("webStatusPending", "Pending")}
                              </span>
                            </span>

                            {isPending && (
                              <button
                                type="button"
                                disabled={cancellingId === w.id}
                                onClick={() => void handleCancelWithdrawal(w)}
                                className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[10.5px] !text-[var(--status-danger)] !border-[var(--status-danger)]/35 cursor-pointer"
                              >
                                {cancellingId === w.id ? (
                                  <Loader2 className="h-3 w-3 animate-spin" />
                                ) : (
                                  t("walletV3CancelRequest", "Cancel Request")
                                )}
                              </button>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </section>
            </div>
          </div>
        </div>
      )}

      {/* TAB 3: SUBSCRIPTIONS */}
      {tab === "subs" && (
        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div className="folio-bento p-6 space-y-4">
            <h2 className="folio-display text-lg font-bold">
              {t("webSubscribedWritersTitle", "Subscribed Writers")} ({activeSubs.length})
            </h2>
            {activeSubs.length === 0 ? (
              <p className="text-sm text-ink-muted">
                {t("webNoActiveWriterSubs", "You have no active writer subscriptions.")}
              </p>
            ) : (
              <div className="divide-y divide-border-subtle">
                {activeSubs.map((s) => (
                  <Link
                    prefetch={false}
                    key={s.id}
                    href={`/user/${s.id}`}
                    className="py-3 flex items-center justify-between hover:text-coral"
                  >
                    <span className="font-semibold text-sm">
                      {s.name || t("webWriterDefault", "Writer")}
                    </span>
                    <span className="folio-mono text-xs text-ink-muted">
                      {s.expiryMs
                        ? t("premiumExpiryDate", "Expires: {date}", {
                            date: formatLocaleDate(s.expiryMs, locale),
                          })
                        : s.dateMs
                          ? formatLocaleDate(s.dateMs, locale)
                          : ""}
                    </span>
                  </Link>
                ))}
              </div>
            )}
          </div>

          <div className="folio-bento p-6 space-y-4">
            <h2 className="folio-display text-lg font-bold">
              {t("mySubscribers", "My Subscribers")} ({mySubscribers.length})
            </h2>
            {mySubscribers.length === 0 ? (
              <p className="text-sm text-ink-muted">
                {t("webNoSubscribersYet", "You do not have any subscribers yet.")}
              </p>
            ) : (
              <div className="divide-y divide-border-subtle">
                {mySubscribers.map((s) => (
                  <Link
                    prefetch={false}
                    key={s.id}
                    href={`/user/${s.id}`}
                    className="py-3 flex items-center justify-between hover:text-coral"
                  >
                    <span className="font-semibold text-sm">
                      {s.name || t("webAReader", "A Reader")}
                    </span>
                    <span className="folio-mono text-xs text-ink-muted">
                      {s.dateMs ? formatLocaleDate(s.dateMs, locale) : ""}
                    </span>
                  </Link>
                ))}
              </div>
            )}
          </div>
        </div>
      )}

      {/* REQUEST PAYOUT SLIDE-OVER DRAWER / MODAL */}
      {payoutOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-end bg-black/65 backdrop-blur-sm">
          <div className="h-full w-full max-w-lg overflow-y-auto bg-card border-s border-border-subtle p-6 sm:p-7 space-y-5 shadow-2xl">
            <div className="flex items-center justify-between gap-3 border-b border-border-subtle pb-4">
              <div className="flex items-center gap-2.5">
                <div className="flex h-10 w-10 items-center justify-center rounded-[12px] bg-[#0E1017] text-[#F97316]">
                  <Banknote className="h-5 w-5" />
                </div>
                <div>
                  <h2 className="folio-display text-xl font-bold text-ink-primary">
                    {t("walletV3WithdrawCta", "Request Payout")}
                  </h2>
                  <p className="folio-mono text-xs text-ink-muted">
                    {t("walletV3WithdrawableLabel", "WITHDRAWABLE NET BALANCE")}:{" "}
                    <span className="font-bold text-ink-primary">
                      {formatMoney(financials.availableDisplay, isLocalUser, locale)}
                    </span>
                  </p>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setPayoutOpen(false)}
                className="flex h-8 w-8 items-center justify-center rounded-full border border-border-subtle text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            {/* Currency Switcher inside Drawer */}
            <div className="flex items-center justify-between gap-2 rounded-[14px] border border-border-subtle bg-elevated/60 p-2.5">
              <span className="folio-mono text-[11px] font-bold text-ink-secondary px-1">
                {t("walletV3MinThresholdProgress", "Minimum payout target: {target}", {
                  target: formatMoney(minLimit, isLocalUser, locale),
                })}
              </span>
              <div className="inline-flex rounded-[10px] border border-border-subtle bg-card p-0.5 folio-mono text-[11px] font-bold">
                <button
                  type="button"
                  onClick={() => setCurrencyOverride("TL")}
                  className={`rounded-[8px] px-2.5 py-1 cursor-pointer ${
                    isLocalUser ? "bg-[#F97316] text-white" : "text-ink-muted"
                  }`}
                >
                  TRY (₺)
                </button>
                <button
                  type="button"
                  onClick={() => setCurrencyOverride("USD")}
                  className={`rounded-[8px] px-2.5 py-1 cursor-pointer ${
                    !isLocalUser ? "bg-[#F97316] text-white" : "text-ink-muted"
                  }`}
                >
                  USD ($)
                </button>
              </div>
            </div>

            {needsEmailVerify && user && (
              <div className="rounded-[14px] border border-[var(--status-danger)]/50 bg-[var(--status-danger)]/10 p-3.5 space-y-2 text-xs">
                <div className="font-bold text-[var(--status-danger)] flex items-center gap-1.5">
                  <MailCheck className="h-4 w-4" />
                  <span>{t("webEmailVerificationRequired", "Email Verification Required")}</span>
                </div>
                <p className="text-ink-secondary">
                  {t(
                    "webEmailVerifyBeforePayout",
                    "For payout security, please verify your account email before requesting a withdrawal."
                  )}
                </p>
                <button
                  type="button"
                  disabled={sendingVerifyEmail}
                  onClick={() => {
                    setSendingVerifyEmail(true);
                    sendEmailVerification(user)
                      .then(() =>
                        setMsg({
                          type: "ok",
                          text: t("webVerificationEmailSent", "Verification email sent."),
                        })
                      )
                      .finally(() => setSendingVerifyEmail(false));
                  }}
                  className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                >
                  {sendingVerifyEmail
                    ? t("sending", "Sending...")
                    : t("webSendVerificationEmail", "Send Verification Email")}
                </button>
              </div>
            )}

            {/* Live Security Checklist */}
            <div className="folio-bento-elevated p-3.5 space-y-1.5 text-xs">
              <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted mb-1 flex items-center gap-1">
                <ShieldCheck className="h-3.5 w-3.5 text-coral" />{" "}
                {t("webVerificationChecklistTitle", "Security Verification Check")}
              </div>
              <div className="flex items-center gap-2">
                {!needsEmailVerify ? (
                  <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                ) : (
                  <XCircle className="h-3.5 w-3.5 text-[var(--status-danger)] shrink-0" />
                )}
                <span>{t("webCheckIdentityEmail", "Identity & Email Verification")}</span>
              </div>
              <div className="flex items-center gap-2">
                {nameCheckValid ? (
                  <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                ) : (
                  <AlertCircle className="h-3.5 w-3.5 text-ink-muted shrink-0" />
                )}
                <span>{t("webCheckAccountHolderName", "Account Holder Full Name Validity")}</span>
              </div>
              <div className="flex items-center gap-2">
                {ibanCheckValid ? (
                  <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                ) : (
                  <AlertCircle className="h-3.5 w-3.5 text-ink-muted shrink-0" />
                )}
                <span>
                  {isLocalUser
                    ? t("webCheckTrIbanIso", "TR IBAN ISO-13616 MOD-97 Validation")
                    : t("webCheckPayoutDetails", "Payout Account Details Validation")}
                </span>
              </div>
              <div className="flex items-center gap-2">
                {financials.canWithdraw && amountCheckValid ? (
                  <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                ) : (
                  <AlertCircle className="h-3.5 w-3.5 text-ink-muted shrink-0" />
                )}
                <span>
                  {t("webCheckMinAndNetBalance", "Minimum ({min} {sym}) & Net Balance Check", {
                    min: minLimit,
                    sym: currencySym,
                  })}
                </span>
              </div>
            </div>

            {/* %25 / %50 / %75 / Max Quick Chips */}
            <div className="grid grid-cols-4 gap-2">
              {([25, 50, 75, 100] as const).map((pct) => (
                <button
                  key={pct}
                  type="button"
                  disabled={financials.availableDisplay <= 0}
                  onClick={() => setQuickPercent(pct)}
                  className="folio-btn folio-btn-outline !py-2 !px-2 !text-xs folio-mono font-bold cursor-pointer disabled:opacity-45"
                >
                  {pct === 100 ? t("walletV3QuickPctAll", "Max") : `%${pct}`}
                </button>
              ))}
            </div>

            <form onSubmit={handleWithdraw} className="space-y-3.5">
              <div>
                <input
                  type="text"
                  required
                  value={fullName}
                  onChange={(e) => setFullName(e.target.value)}
                  placeholder={t("webAccountHolderPlaceholder", "Account Holder Full Name")}
                  className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3.5 text-sm text-ink-primary focus:border-[#F97316] focus:outline-none"
                />
              </div>

              <div>
                <input
                  type="text"
                  required
                  value={iban}
                  onChange={(e) =>
                    setIban(isLocalUser ? formatIbanDisplay(e.target.value) : e.target.value)
                  }
                  placeholder={
                    isLocalUser
                      ? "TR00 0000 0000 0000 0000 0000 00"
                      : t(
                          "walletV3GlobalMethodHint",
                          "Wise email, PayPal email, or SWIFT / IBAN details"
                        )
                  }
                  className={`h-11 w-full rounded-[12px] border bg-canvas px-3.5 text-sm font-mono text-ink-primary focus:outline-none ${
                    iban.trim().length > 4
                      ? ibanCheckValid
                        ? "border-[var(--status-success)]"
                        : "border-[var(--status-danger)]"
                      : "border-border-subtle focus:border-[#F97316]"
                  }`}
                />
                {isLocalUser && cleanIban.length > 0 && !ibanCheckValid && (
                  <p className="text-[11px] text-[var(--status-danger)] mt-1">
                    {t(
                      "webWithdrawInvalidTrIbanShort",
                      "Enter a valid 26-character IBAN starting with TR."
                    )}
                  </p>
                )}
              </div>

              <div>
                <input
                  type="number"
                  step="0.01"
                  required
                  min={minLimit}
                  value={amount}
                  onChange={(e) => setAmount(e.target.value)}
                  placeholder={t("webWithdrawAmountPlaceholder", "Withdrawal Amount ({sym})", {
                    sym: currencySym,
                  })}
                  className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3.5 text-sm font-mono text-ink-primary focus:border-[#F97316] focus:outline-none"
                />
              </div>

              <label className="flex items-start gap-2.5 text-xs text-ink-secondary cursor-pointer">
                <input
                  type="checkbox"
                  checked={confirmedCheck}
                  onChange={(e) => setConfirmedCheck(e.target.checked)}
                  className="mt-0.5 accent-[#F97316]"
                />
                <span>
                  {t(
                    "webWithdrawConfirmCheckboxText",
                    "I confirm that the entered bank details belong to me and I am requesting payout from my net earnings."
                  )}
                </span>
              </label>

              <button
                type="submit"
                disabled={submitting || !financials.canWithdraw}
                className="folio-btn folio-btn-coral w-full !py-3 !text-sm font-bold disabled:opacity-50 cursor-pointer"
              >
                {!financials.canWithdraw ? (
                  t("webMinLimitInsufficient", "Minimum Limit Not Met ({min} {sym})", {
                    min: minLimit,
                    sym: currencySym,
                  })
                ) : submitting ? (
                  <>
                    <Loader2 className="h-4 w-4 animate-spin" />
                    <span>{t("webVerifyingAndSubmitting", "Verifying & Submitting...")}</span>
                  </>
                ) : (
                  t("walletV3WithdrawCta", "Request Payout")
                )}
              </button>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}

function WalletLoadingFallback() {
  const { t } = useI18n();
  return (
    <div className="mx-auto max-w-[1220px] px-4 py-12 text-center text-sm text-ink-muted">
      {t("loading", "Loading...")}
    </div>
  );
}

export default function WalletPage() {
  return (
    <Suspense fallback={<WalletLoadingFallback />}>
      <WalletInner />
    </Suspense>
  );
}
