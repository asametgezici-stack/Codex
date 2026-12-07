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
  Banknote,
  CheckCircle2,
  Clock,
  Coins,
  Gift,
  Lock,
  MailCheck,
  ShieldCheck,
  Sparkles,
  Users,
  Wallet as WalletIcon,
  XCircle,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { CoinStorePanel } from "@/components/CoinStorePanel";
import { parseTimestampMs } from "@/lib/auth-helpers";
import {
  DEFAULT_ECONOMY_CONFIG,
  EconomyConfig,
  fetchEconomyConfig,
  getEffectiveUsdRate,
} from "@/lib/economy-config";
import { db, functions } from "@/lib/firebase-client";
import {
  formatLocaleDate,
  formatLocaleDateTime,
  formatLocaleNumber,
  getAuthorNameDisplay,
  TranslateFn,
} from "@/lib/i18n/helpers";

const SUB_TAX = 0.30; // Legacy abonelik geliri gösterimi

interface TxRow {
  id: string;
  type: string;
  readerId: string;
  readerName: string;
  storyTitle: string;
  amount: number;
  netAmount?: number;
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
  const currencyMode: "TL" | "USD" = locale === "tr" ? "TL" : "USD";
  const [economy, setEconomy] = useState<EconomyConfig>(DEFAULT_ECONOMY_CONFIG);
  const [transactions, setTransactions] = useState<TxRow[]>([]);
  const [withdrawals, setWithdrawals] = useState<WithdrawalRow[]>([]);
  const [activeSubs, setActiveSubs] = useState<SubRow[]>([]);
  const [mySubscribers, setMySubscribers] = useState<SubRow[]>([]);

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

  useEffect(() => {
    void fetchEconomyConfig().then((cfg) => setEconomy(cfg));
  }, []);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    // Load transactions + backfill missing reader names for historical patronage/subscription rows
    getDocs(
      query(
        collection(db, "transactions"),
        where("authorId", "==", user.uid),
        orderBy("timestamp", "desc"),
        limit(25)
      )
    )
      .then(async (snap) => {
        if (cancelled) return;
        const rawRows: TxRow[] = snap.docs.map((d) => {
          const data = d.data();
          const rawName = String(data.readerName || "").trim();
          const readerId = String(data.readerId || data.userId || "").trim();
          return {
            id: d.id,
            type: String(data.type || "gelir"),
            readerId,
            readerName: rawName,
            storyTitle: String(data.storyTitle || ""),
            amount: Number(data.amount || 0),
            netAmount:
              typeof data.netAmount === "number" ? data.netAmount : undefined,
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
              data.timestamp?.toDate?.()?.getTime?.() ||
              data.createdAt?.toDate?.()?.getTime?.() ||
              0,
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
                const uSnap = await getDoc(doc(db, "users", rid));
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
              r.readerName.toLowerCase() !== "null"
                ? r.readerName
                : resolvedMap.get(r.readerId) || "",
          }))
        );
      })
      .catch(() => {});

    // Load withdrawal requests history & pending balance lock
    getDocs(
      query(
        collection(db, "withdrawal_requests"),
        where("userId", "==", user.uid),
        limit(25)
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
              } catch {
                // Ignore public stats lookup failure
              }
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
              } catch {
                // Ignore public stats lookup failure
              }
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

  const coins = (profile?.codexCoins || 0) + (profile?.bonusCoins || 0);
  const earnedCoins = Number(profile?.stats?.earnedCoins || 0);
  const subNetTL = profile?.stats?.subscriptionRevenue || 0;
  const withdrawnTL = Math.max(0, Number(profile?.stats?.withdrawnTL || 0));
  const storedPendingTL = Math.max(
    0,
    Number(profile?.stats?.pendingWithdrawalTL || 0)
  );

  // Exact Server-Authoritative Seçenek A Writer Wallet revenue, escrow & payout math
  const financials = useMemo(() => {
    const coinGrossTL = earnedCoins * economy.coinPayoutTL;
    const coinNetTL = coinGrossTL * (1 - economy.withdrawalTaxRate);
    const totalNetTL = coinNetTL + subNetTL;

    const coinGrossDisplay = isLocalUser
      ? coinGrossTL
      : earnedCoins * economy.coinPayoutUSD;
    const coinTaxAmount = coinGrossDisplay * economy.withdrawalTaxRate;
    const coinNetDisplay = coinGrossDisplay - coinTaxAmount;

    const subNetDisplay = isLocalUser ? subNetTL : subNetTL / effectiveUsdRate;
    const subGrossDisplay = subNetDisplay / (1 - SUB_TAX);
    const subTaxAmount = subGrossDisplay - subNetDisplay;

    const totalNetDisplay = isLocalUser ? totalNetTL : totalNetTL / effectiveUsdRate;

    const unescrowedPendingTL = withdrawals
      .filter((w) => w.status === "pending" && w.escrowLocked !== true)
      .reduce((sum, w) => {
        const isTL =
          w.currency.toUpperCase() === "TL" ||
          w.currency.toUpperCase() === "TRY" ||
          w.currency === "₺";
        return sum + (isTL ? w.amount : w.amount * effectiveUsdRate);
      }, 0);
    const pendingTotalTL = storedPendingTL + unescrowedPendingTL;

    const pendingDisplay = isLocalUser ? pendingTotalTL : pendingTotalTL / effectiveUsdRate;
    const withdrawnDisplay = isLocalUser ? withdrawnTL : withdrawnTL / effectiveUsdRate;
    const availableTL = Math.max(0, totalNetTL - withdrawnTL - pendingTotalTL);
    const availableDisplay = isLocalUser ? availableTL : availableTL / effectiveUsdRate;
    const canWithdraw = availableDisplay >= minLimit;

    return {
      coinGrossDisplay,
      coinTaxAmount,
      coinNetDisplay,
      subGrossDisplay,
      subTaxAmount,
      subNetDisplay,
      totalNetDisplay,
      pendingDisplay,
      withdrawnDisplay,
      availableDisplay,
      canWithdraw,
    };
  }, [
    earnedCoins,
    subNetTL,
    withdrawnTL,
    storedPendingTL,
    isLocalUser,
    withdrawals,
    minLimit,
    economy,
    effectiveUsdRate,
  ]);

  const isPasswordAccount = Boolean(
    user?.providerData.some((p) => p.providerId === "password")
  );
  const needsEmailVerify = Boolean(user && isPasswordAccount && !user.emailVerified);

  const cleanIban = iban.replace(/\s+/g, "").toUpperCase();
  const ibanCheckValid = isLocalUser
    ? isValidTurkishIban(cleanIban)
    : cleanIban.length >= 6;
  const nameCheckValid =
    fullName.trim().length >= 4 &&
    fullName.trim().split(/\s+/).filter(Boolean).length >= 2;
  const parsedAmount = Number(amount || 0);
  const amountCheckValid =
    Number.isFinite(parsedAmount) &&
    parsedAmount >= minLimit &&
    parsedAmount <= financials.availableDisplay + 0.01;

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
        { success: boolean; requestId?: string; error?: string; available?: number }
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

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <WalletIcon className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("webWalletCoinsTitle", "Writer Wallet & Coins")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webWalletLoginPrompt",
              "Sign in to view your coin balance, earnings, and subscriptions."
            )}
          </p>
          <div className="flex flex-wrap justify-center gap-3">
            <Link href="/login?next=%2Fwallet" className="folio-btn folio-btn-coral">
              {t("login", "Sign In")}
            </Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">
            {t("webEconomyRevenueBadge", "ECONOMY & REVENUE")}
          </span>
          <h1 className="folio-display text-3xl font-bold">
            {t("webWalletSubsTitle", "Writer Wallet & Subscriptions")}
          </h1>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => switchTab("store")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "store" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Coins className="h-3.5 w-3.5" />
            <span>{t("coinStore", "Coin Store")}</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("wallet")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "wallet" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <WalletIcon className="h-3.5 w-3.5" />
            <span>{t("webWalletTab", "Wallet")}</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("subs")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "subs" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Users className="h-3.5 w-3.5" />
            <span>{t("webSubscriptionsTab", "Subscriptions")}</span>
          </button>
        </div>
      </div>

      {tab === "store" && <CoinStorePanel focusPremium={focusPremium} />}

      {tab === "wallet" && (
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
          {/* LEFT COLUMN: CODEX YAZAR KARTI + EARNINGS BREAKDOWN + TRANSACTIONS */}
          <div className="lg:col-span-7 space-y-6">
            {/* Contrast Codex Yazar Kartı (Mobildeki _buildCreatorCard ile birebir) */}
            <div className="relative overflow-hidden rounded-[22px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-6 sm:p-7 space-y-5 border border-white/10">
              <div className="pointer-events-none absolute -right-10 -top-10 h-36 w-36 rounded-full border-[16px] border-[var(--signal-coral)]/25" />

              <div className="flex flex-wrap items-center justify-between gap-3">
                <span className="inline-flex items-center gap-1.5 rounded-[8px] border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/20 px-2.5 py-1 folio-mono text-[11px] font-bold text-[var(--signal-coral)]">
                  {t("webCodexWriterCardBadge", "CODEX WRITER CARD")}
                </span>
                <span className="inline-flex items-center rounded-[10px] border border-white/15 bg-white/10 px-2.5 py-1 folio-mono text-[11px] font-bold">
                  {isLocalUser ? "TRY (₺)" : "USD ($)"}
                </span>
              </div>

              <div className="space-y-1">
                <div className="folio-mono text-[11px] uppercase tracking-wider opacity-65">
                  {t("webWithdrawableNetBalanceLabel", "WITHDRAWABLE NET BALANCE")}
                </div>
                <div className="folio-display text-4xl font-black tracking-tight">
                  {financials.availableDisplay.toFixed(2)} {currencySym}
                </div>
                {(financials.pendingDisplay > 0 || financials.withdrawnDisplay > 0) && (
                  <div className="flex flex-wrap gap-3 folio-mono text-xs">
                    {financials.pendingDisplay > 0 && (
                      <span className="text-amber-300">
                        {t("webPendingWithdrawalLine", "Pending Withdrawal: -{pending} {sym} (Total Net: {total} {sym})", {
                          pending: financials.pendingDisplay.toFixed(2),
                          total: financials.totalNetDisplay.toFixed(2),
                          sym: currencySym,
                        })}
                      </span>
                    )}
                    {financials.withdrawnDisplay > 0 && (
                      <span className="text-emerald-300">
                        {t("webStatusPaid", "Paid")}: {financials.withdrawnDisplay.toFixed(2)} {currencySym}
                      </span>
                    )}
                  </div>
                )}
              </div>

              <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
                <div className="text-sm font-semibold opacity-85">
                  {getAuthorNameDisplay(profile?.name || user?.displayName, t)} ·{" "}
                  <span className="folio-mono text-xs text-[var(--signal-coral)]">
                    {t("webCurrentWalletCoins", "Current Wallet: {count} Coins", {
                      count: formatLocaleNumber(coins, locale),
                    })}
                  </span>
                </div>
                <span
                  className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1 folio-mono text-[11px] font-bold ${
                    financials.canWithdraw
                      ? "border-emerald-400/50 bg-emerald-500/20 text-emerald-300"
                      : "border-rose-400/50 bg-rose-500/20 text-rose-300"
                  }`}
                >
                  {financials.canWithdraw ? (
                    <>
                      <CheckCircle2 className="h-3.5 w-3.5" />
                      <span>{t("webWithdrawableBadge", "Withdrawable")}</span>
                    </>
                  ) : (
                    <>
                      <Lock className="h-3.5 w-3.5" />
                      <span>
                        {t("webMinWithdrawLimitShort", "Min. Limit: {limit} {sym}", {
                          limit: minLimit,
                          sym: currencySym,
                        })}
                      </span>
                    </>
                  )}
                </span>
              </div>
            </div>

            {/* Earnings Breakdown Cards (Brüt - Kesinti - Net) */}
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div className="folio-bento p-5 space-y-3">
                <div className="flex items-center gap-2.5">
                  <div className="h-9 w-9 rounded-[10px] bg-[var(--signal-coral)]/12 flex items-center justify-center">
                    <Gift className="h-4 w-4 text-coral" />
                  </div>
                  <div>
                    <div className="font-bold text-sm">
                      {t("webGiftAngelSalesTitle", "Gift, Angel & Sales")}
                    </div>
                    <div className="folio-mono text-[11px] text-ink-muted">
                      {t("webEarnedCoinsCount", "{count} Earned Coins", {
                        count: formatLocaleNumber(earnedCoins, locale),
                      })}{" "}
                      · 1 ={" "}
                      {isLocalUser
                        ? `${economy.coinPayoutTL.toFixed(2)} ₺`
                        : `$${economy.coinPayoutUSD.toFixed(3)}`}
                    </div>
                  </div>
                </div>
                <div className="space-y-1.5 text-xs">
                  <div className="flex justify-between">
                    <span className="text-ink-secondary">
                      {t("grossEarnings", "Gross Earnings")}
                    </span>
                    <span className="folio-mono font-semibold">
                      {financials.coinGrossDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="flex justify-between text-[var(--status-danger)]">
                    <span>
                      {t("webSystemFeePct", "System Fee ({pct}%)", {
                        pct: Math.round(economy.withdrawalTaxRate * 100),
                      })}
                    </span>
                    <span className="folio-mono font-semibold">
                      -{financials.coinTaxAmount.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="border-t border-border-subtle pt-1.5 flex justify-between font-bold text-[var(--status-success)]">
                    <span>{t("netEarnings", "Net Earnings")}</span>
                    <span className="folio-mono">
                      {financials.coinNetDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                </div>
              </div>

              <div className="folio-bento p-5 space-y-3">
                <div className="flex items-center gap-2.5">
                  <div className="h-9 w-9 rounded-[10px] bg-[var(--petrol-teal)]/12 flex items-center justify-center">
                    <Sparkles className="h-4 w-4 text-petrol" />
                  </div>
                  <div>
                    <div className="font-bold text-sm">
                      {t("subscriptionIncome", "Subscription Revenue")}
                    </div>
                    <div className="folio-mono text-[11px] text-ink-muted">
                      {t("webActiveSubscribersCount", "{count} Active Subscribers", {
                        count: mySubscribers.length,
                      })}
                    </div>
                  </div>
                </div>
                <div className="space-y-1.5 text-xs">
                  <div className="flex justify-between">
                    <span className="text-ink-secondary">
                      {t("grossEarnings", "Gross Earnings")}
                    </span>
                    <span className="folio-mono font-semibold">
                      {financials.subGrossDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="flex justify-between text-[var(--status-danger)]">
                    <span>
                      {t("webSystemFeePct", "System Fee ({pct}%)", { pct: 30 })}
                    </span>
                    <span className="folio-mono font-semibold">
                      -{financials.subTaxAmount.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="border-t border-border-subtle pt-1.5 flex justify-between font-bold text-[var(--status-success)]">
                    <span>{t("netEarnings", "Net Earnings")}</span>
                    <span className="folio-mono">
                      {financials.subNetDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                </div>
              </div>
            </div>

            {/* Transaction History with Resolved Supporter Name + Tax Calculation */}
            <div className="folio-bento p-6 space-y-4">
              <h2 className="folio-display text-lg font-bold">
                {t("webRecentRevenueTransactions", "Recent Revenue Transactions")}
              </h2>
              {transactions.length === 0 ? (
                <p className="text-sm text-ink-muted">
                  {t("webNoTransactionsYet", "No transactions recorded yet.")}
                </p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {transactions.map((tx) => {
                    const isWithdrawal = tx.type === "withdrawal_paid";
                    const isSub = tx.type.includes("subscription");
                    const taxRate = isSub ? SUB_TAX : economy.withdrawalTaxRate;
                    const rate = isLocalUser
                      ? (tx.payoutRateTL ?? economy.coinPayoutTL)
                      : (tx.payoutRateUSD ?? economy.coinPayoutUSD);
                    const earnedUnit = tx.netAmount ?? tx.amount;
                    const gross = isWithdrawal
                      ? tx.amount
                      : isSub && tx.netAmount === undefined
                        ? isLocalUser
                          ? earnedUnit
                          : earnedUnit / effectiveUsdRate
                        : earnedUnit * rate;
                    const deduction = isWithdrawal ? 0 : gross * taxRate;
                    const net = isWithdrawal ? gross : gross - deduction;
                    const txDateLabel = tx.timestampMs
                      ? formatLocaleDateTime(tx.timestampMs, locale, {
                          day: "numeric",
                          month: "short",
                          hour: "2-digit",
                          minute: "2-digit",
                        })
                      : "";

                    return (
                      <div key={tx.id} className="py-3 flex items-center justify-between gap-3 text-sm">
                        <div className="min-w-0">
                          <div className="font-bold truncate">
                            {isWithdrawal
                              ? tx.storyTitle || t("webStatusPaid", "Payout Sent")
                              : tx.readerName || t("webAReader", "A Reader")}
                            {!isWithdrawal && isSub && tx.durationMonths
                              ? ` · ${tx.durationMonths} ${t("webMonthsUnit", "mo")}`
                              : ""}
                          </div>
                          <div className="folio-mono text-xs text-ink-muted truncate">
                            {getTxTypeLabel(tx.type, t)}
                            {!isWithdrawal && tx.storyTitle ? ` (${tx.storyTitle})` : ""}
                            {txDateLabel ? ` · ${txDateLabel}` : ""}
                          </div>
                        </div>
                        <div className="text-right shrink-0">
                          <div
                            className={`folio-mono font-bold ${
                              isWithdrawal
                                ? "text-sky-500"
                                : isSub
                                  ? "text-petrol"
                                  : "text-[var(--status-success)]"
                            }`}
                          >
                            {isWithdrawal
                              ? `-${net.toFixed(2)} ${tx.currency || currencySym}`
                              : `+${net.toFixed(2)} ${currencySym}`}
                          </div>
                          {!isWithdrawal && (
                            <div className="folio-mono text-[11px] text-[var(--status-danger)]">
                              -{deduction.toFixed(2)} {currencySym} ({earnedUnit} {t("coin", "Coin")})
                            </div>
                          )}
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          </div>

          {/* RIGHT COLUMN: WITHDRAWAL & VERIFICATION SYSTEM */}
          <div className="lg:col-span-5 space-y-6">
            <div className="folio-bento p-6 space-y-4">
              <div className="flex items-center justify-between gap-2">
                <div className="flex items-center gap-2">
                  <Banknote className="h-5 w-5 text-coral" />
                  <h2 className="folio-display text-lg font-bold">
                    {t("webPaymentCheckWithdrawTitle", "Payout Check & Withdrawal Request")}
                  </h2>
                </div>
                <span className="folio-badge folio-badge-petrol">
                  {t("webVerifiedBadge", "VERIFIED")}
                </span>
              </div>

              {needsEmailVerify && user && (
                <div className="rounded-[12px] border border-[var(--status-danger)]/50 bg-[var(--status-danger)]/10 p-3.5 space-y-2 text-xs">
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
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                  >
                    {sendingVerifyEmail
                      ? t("sending", "Sending...")
                      : t("webSendVerificationEmail", "Send Verification Email")}
                  </button>
                </div>
              )}

              {/* Live Security Verification Checklist */}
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

              {/* Quick Preset Chips (Mobildeki _presets ile aynı) */}
              <div className="flex flex-wrap gap-2">
                {(isLocalUser ? [250, 500, 1000] : [25, 50, 100]).map((val) => (
                  <button
                    key={val}
                    type="button"
                    onClick={() => setAmount(String(val))}
                    className={`folio-btn !py-1.5 !px-3 !text-xs ${
                      Number(amount) === val ? "folio-btn-coral" : "folio-btn-outline"
                    }`}
                  >
                    {val} {currencySym}
                  </button>
                ))}
                <button
                  type="button"
                  onClick={() =>
                    setAmount(financials.availableDisplay.toFixed(2))
                  }
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs text-coral"
                >
                  {financials.availableDisplay.toFixed(0)} {currencySym} (MAX)
                </button>
              </div>

              <form onSubmit={handleWithdraw} className="space-y-3">
                <div>
                  <input
                    type="text"
                    required
                    value={fullName}
                    onChange={(e) => setFullName(e.target.value)}
                    placeholder={t("webAccountHolderPlaceholder", "Account Holder Full Name")}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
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
                        : t("webIntlPayoutPlaceholder", "SWIFT / PayPal email / Bank Info")
                    }
                    className={`h-10 w-full rounded-[12px] border bg-canvas px-3 text-sm font-mono ${
                      iban.trim().length > 4
                        ? ibanCheckValid
                          ? "border-[var(--status-success)]"
                          : "border-[var(--status-danger)]"
                        : "border-border-subtle"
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
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono"
                  />
                </div>

                <label className="flex items-start gap-2 text-xs text-ink-secondary cursor-pointer">
                  <input
                    type="checkbox"
                    checked={confirmedCheck}
                    onChange={(e) => setConfirmedCheck(e.target.checked)}
                    className="mt-0.5 accent-[var(--signal-coral)]"
                  />
                  <span>
                    {t(
                      "webWithdrawConfirmCheckboxText",
                      "I confirm that the entered bank details belong to me and I am requesting payout from my net earnings."
                    )}
                  </span>
                </label>

                {msg && (
                  <p
                    className={`text-xs font-semibold ${
                      msg.type === "ok"
                        ? "text-[var(--status-success)]"
                        : "text-[var(--status-danger)]"
                    }`}
                  >
                    {msg.text}
                  </p>
                )}

                <button
                  type="submit"
                  disabled={submitting || !financials.canWithdraw}
                  className="folio-btn folio-btn-coral w-full disabled:opacity-50"
                >
                  {!financials.canWithdraw
                    ? t("webMinLimitInsufficient", "Minimum Limit Not Met ({min} {sym})", {
                        min: minLimit,
                        sym: currencySym,
                      })
                    : submitting
                      ? t("webVerifyingAndSubmitting", "Verifying & Submitting...")
                      : t("webCreateVerifiedWithdrawal", "Create Verified Withdrawal Request")}
                </button>
              </form>
            </div>

            {/* Withdrawal Requests Tracking Card */}
            <div className="folio-bento p-6 space-y-3">
              <div className="flex items-center justify-between">
                <h3 className="folio-display text-base font-bold">
                  {t("webMyWithdrawalsTitle", "My Withdrawal Requests")}
                </h3>
                <span className="folio-mono text-xs text-ink-muted">
                  {t("webRecordsCount", "{count} records", { count: withdrawals.length })}
                </span>
              </div>
              {withdrawals.length === 0 ? (
                <p className="text-xs text-ink-muted">
                  {t("webNoWithdrawalsYet", "You have no withdrawal requests yet.")}
                </p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {withdrawals.map((w) => {
                    const isPaid = w.status === "paid" || w.status === "approved";
                    const isRejected = w.status === "rejected";
                    const isCancelled = w.status === "cancelled";
                    const isPending = w.status === "pending";
                    return (
                      <div key={w.id} className="py-2.5 flex items-center justify-between gap-2 text-xs">
                        <div className="min-w-0 space-y-0.5">
                          <div className="font-bold truncate">
                            {w.amount.toFixed(2)} {w.currency}
                          </div>
                          <div className="folio-mono text-[11px] text-ink-muted truncate">
                            {w.paymentInfo} ·{" "}
                            {w.requestedAtMs
                              ? formatLocaleDate(w.requestedAtMs, locale)
                              : t("azOnce", "Just now")}
                          </div>
                          {w.transferRef && (
                            <div className="folio-mono text-[11px] text-[var(--status-success)] truncate">
                              Ref: {w.transferRef}
                            </div>
                          )}
                          {isRejected && w.rejectionReason && (
                            <div className="text-[11px] text-[var(--status-danger)] truncate">
                              {w.rejectionReason}
                            </div>
                          )}
                        </div>
                        <div className="flex items-center gap-1.5 shrink-0">
                          {isPending && (
                            <button
                              type="button"
                              disabled={cancellingId === w.id}
                              onClick={async () => {
                                setCancellingId(w.id);
                                setMsg(null);
                                try {
                                  const fn = httpsCallable<
                                    { requestId: string },
                                    { success: boolean }
                                  >(functions, "cancelWithdrawalRequest");
                                  await fn({ requestId: w.id });
                                  setWithdrawals((prev) =>
                                    prev.map((row) =>
                                      row.id === w.id ? { ...row, status: "cancelled" } : row
                                    )
                                  );
                                  setMsg({
                                    type: "ok",
                                    text: t("success", "Withdrawal request cancelled and balance unlocked."),
                                  });
                                } catch (err) {
                                  setMsg({
                                    type: "err",
                                    text: err instanceof Error ? err.message : String(err),
                                  });
                                } finally {
                                  setCancellingId(null);
                                }
                              }}
                              className="folio-btn folio-btn-outline !py-1 !px-2 !text-[10px] !text-[var(--status-danger)]"
                            >
                              {t("cancel", "Cancel")}
                            </button>
                          )}
                          <span
                            className={`folio-badge inline-flex items-center gap-1 ${
                              isPaid
                                ? "text-[var(--status-success)]"
                                : isRejected || isCancelled
                                  ? "text-[var(--status-danger)]"
                                  : "text-amber-500"
                            }`}
                          >
                            <Clock className="h-3 w-3" />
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
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          </div>
        </div>
      )}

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
