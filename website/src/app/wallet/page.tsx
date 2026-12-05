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
import { db, functions } from "@/lib/firebase-client";

const COIN_TO_TL_RATE = 3.0;
const COIN_TO_USD_RATE = 0.20;
const USD_RATE = 34.0;
const GIFT_TAX = 0.20; // %20 Sistem Kesintisi
const SUB_TAX = 0.30; // %30 Sistem Kesintisi
const MIN_WITHDRAW_TL = 200.0;
const MIN_WITHDRAW_USD = 25.0;

interface TxRow {
  id: string;
  type: string;
  readerId: string;
  readerName: string;
  storyTitle: string;
  amount: number;
  durationMonths?: number;
  timestamp: string;
}

interface WithdrawalRow {
  id: string;
  fullName: string;
  paymentInfo: string;
  amount: number;
  currency: string;
  status: string;
  requestedAt: string;
}

interface SubRow {
  id: string;
  name: string;
  pic: string;
  date: string;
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

function getTxTypeLabel(type: string): string {
  switch (type) {
    case "patronage":
      return "Melek Yatırımcı Desteği";
    case "tip":
      return "Bahşiş Desteği";
    case "writer_subscription":
      return "Yazar Aboneliği";
    case "purchase":
    case "full_purchase":
      return "Bölüm / Eser Satışı";
    default:
      return "Yazar Geliri";
  }
}

function WalletInner() {
  const router = useRouter();
  const sp = useSearchParams();
  const tab: "wallet" | "subs" =
    sp.get("tab") === "subscriptions" ? "subs" : "wallet";

  const switchTab = (next: "wallet" | "subs") => {
    const q = next === "subs" ? "subscriptions" : "";
    router.replace(q ? `/wallet?tab=${q}` : "/wallet");
  };

  const { user, profile, loading } = useAuth();
  const [currencyMode, setCurrencyMode] = useState<"TL" | "USD">("TL");
  const [transactions, setTransactions] = useState<TxRow[]>([]);
  const [withdrawals, setWithdrawals] = useState<WithdrawalRow[]>([]);
  const [activeSubs, setActiveSubs] = useState<SubRow[]>([]);
  const [mySubscribers, setMySubscribers] = useState<SubRow[]>([]);

  const [fullName, setFullName] = useState("");
  const [iban, setIban] = useState("");
  const [amount, setAmount] = useState("");
  const [confirmedCheck, setConfirmedCheck] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [msg, setMsg] = useState<{ type: "ok" | "err"; text: string } | null>(null);
  const [sendingVerifyEmail, setSendingVerifyEmail] = useState(false);

  const isLocalUser = currencyMode === "TL";
  const currencySym = isLocalUser ? "₺" : "$";
  const minLimit = isLocalUser ? MIN_WITHDRAW_TL : MIN_WITHDRAW_USD;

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
            durationMonths:
              typeof data.durationMonths === "number" ? data.durationMonths : undefined,
            timestamp: data.timestamp?.toDate?.()
              ? data.timestamp.toDate().toLocaleString("tr-TR", {
                  day: "numeric",
                  month: "short",
                  hour: "2-digit",
                  minute: "2-digit",
                })
              : "",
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
                : resolvedMap.get(r.readerId) || "Bir Okur",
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
        const list: WithdrawalRow[] = snap.docs.map((d) => {
          const data = d.data();
          const tsMs = data.requestedAt?.toDate?.()?.getTime?.() || 0;
          return {
            id: d.id,
            fullName: String(data.fullName || ""),
            paymentInfo: String(data.paymentInfo || data.iban || ""),
            amount: Number(data.amount || 0),
            currency: String(data.currency || "TL"),
            status: String(data.status || "pending"),
            requestedAt: tsMs
              ? new Date(tsMs).toLocaleDateString("tr-TR")
              : "Az önce",
          };
        });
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
      .then((snap) =>
        !cancelled &&
        setActiveSubs(
          snap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().writerName || "Yazar"),
            pic: String(d.data().writerPic || ""),
            date: d.data().subscribedAt?.toDate?.()
              ? d.data().subscribedAt.toDate().toLocaleDateString("tr-TR")
              : "",
          }))
        )
      )
      .catch(() => {});

    getDocs(
      query(
        collection(db, "users", user.uid, "subscribers"),
        orderBy("subscribedAt", "desc"),
        limit(50)
      )
    )
      .then((snap) =>
        !cancelled &&
        setMySubscribers(
          snap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().readerName || "Bir Okur"),
            pic: String(d.data().readerPic || ""),
            date: d.data().subscribedAt?.toDate?.()
              ? d.data().subscribedAt.toDate().toLocaleDateString("tr-TR")
              : "",
          }))
        )
      )
      .catch(() => {});

    return () => {
      cancelled = true;
    };
  }, [user]);

  const coins = profile?.codexCoins || 0;
  const earnedCoins = profile?.stats?.earnedCoins || 0;
  const subNetTL = profile?.stats?.subscriptionRevenue || 0;

  // Exact Mobile WalletScreen revenue & tax calculations
  const financials = useMemo(() => {
    const coinGrossDisplay = isLocalUser
      ? earnedCoins * COIN_TO_TL_RATE
      : earnedCoins * COIN_TO_USD_RATE;
    const coinTaxAmount = coinGrossDisplay * GIFT_TAX;
    const coinNetDisplay = coinGrossDisplay - coinTaxAmount;

    const subNetDisplay = isLocalUser ? subNetTL : subNetTL / USD_RATE;
    const subGrossDisplay = subNetDisplay / (1 - SUB_TAX);
    const subTaxAmount = subGrossDisplay - subNetDisplay;

    const totalNetDisplay = coinNetDisplay + subNetDisplay;

    const pendingTotalTL = withdrawals
      .filter((w) => w.status === "pending")
      .reduce((sum, w) => {
        const isTL =
          w.currency.toUpperCase() === "TL" ||
          w.currency.toUpperCase() === "TRY" ||
          w.currency === "₺";
        return sum + (isTL ? w.amount : w.amount * USD_RATE);
      }, 0);
    const pendingDisplay = isLocalUser ? pendingTotalTL : pendingTotalTL / USD_RATE;
    const availableDisplay = Math.max(0, totalNetDisplay - pendingDisplay);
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
      availableDisplay,
      canWithdraw,
    };
  }, [earnedCoins, subNetTL, isLocalUser, withdrawals, minLimit]);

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
        text: "Güvenlik gereği para çekme talebi için önce e-posta adresini doğrulamalısın.",
      });
      return;
    }
    if (!nameCheckValid) {
      setMsg({
        type: "err",
        text: "Hesap sahibinin geçerli Ad ve Soyad bilgisini gir.",
      });
      return;
    }
    if (!ibanCheckValid) {
      setMsg({
        type: "err",
        text: isLocalUser
          ? "Geçersiz TR IBAN numarası. TR ile başlayan 26 haneli doğru IBAN girin."
          : "Geçerli bir SWIFT / PayPal / hesap bilgisi girin.",
      });
      return;
    }
    if (!amountCheckValid) {
      setMsg({
        type: "err",
        text:
          parsedAmount < minLimit
            ? `Minimum çekim tutarı ${minLimit} ${currencySym}.`
            : `Çekilebilir bakiyeni aşamazsın (Maks: ${financials.availableDisplay.toFixed(2)} ${currencySym}).`,
      });
      return;
    }
    if (!confirmedCheck) {
      setMsg({
        type: "err",
        text: "Devam etmek için doğrulama ve kesinti onay kutusunu işaretle.",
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
              ? `Çekilebilir bakiye yetersiz (Mevcut: ${(res.data.available ?? financials.availableDisplay).toFixed(2)} ${currencySym}).`
              : "Talep doğrulanamadı.",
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
          requestedAt: "Az önce",
        },
        ...prev,
      ]);
      setAmount("");
      setConfirmedCheck(false);
      setMsg({
        type: "ok",
        text: "Çekim talebin kontrol sisteminden geçerek admin onayına iletildi.",
      });
    } catch (err: unknown) {
      const errMsg =
        err instanceof Error && err.message
          ? err.message
          : "Talep oluşturulurken hata oluştu.";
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
          <h1 className="folio-display text-2xl font-bold">Yazar Cüzdanı & Jetonlar</h1>
          <p className="text-sm text-ink-secondary">
            Coin bakiyeni, gelirlerini ve aboneliklerini görmek için giriş yap.
          </p>
          <div className="flex flex-wrap justify-center gap-3">
            <Link href="/login?next=%2Fwallet" className="folio-btn folio-btn-coral">
              Giriş Yap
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
          <span className="folio-badge folio-badge-coral">EKONOMİ & GELİR</span>
          <h1 className="folio-display text-3xl font-bold">Yazar Cüzdanı & Abonelikler</h1>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => switchTab("wallet")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "wallet" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <WalletIcon className="h-3.5 w-3.5" />
            <span>Cüzdan</span>
          </button>
          <button
            type="button"
            onClick={() => switchTab("subs")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "subs" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Users className="h-3.5 w-3.5" />
            <span>Abonelikler</span>
          </button>
        </div>
      </div>

      {tab === "wallet" && (
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
          {/* LEFT COLUMN: CODEX YAZAR KARTI + EARNINGS BREAKDOWN + TRANSACTIONS */}
          <div className="lg:col-span-7 space-y-6">
            {/* Contrast Codex Yazar Kartı (Mobildeki _buildCreatorCard ile birebir) */}
            <div className="relative overflow-hidden rounded-[22px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-6 sm:p-7 space-y-5 border border-white/10">
              <div className="pointer-events-none absolute -right-10 -top-10 h-36 w-36 rounded-full border-[16px] border-[var(--signal-coral)]/25" />

              <div className="flex flex-wrap items-center justify-between gap-3">
                <span className="inline-flex items-center gap-1.5 rounded-[8px] border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/20 px-2.5 py-1 folio-mono text-[11px] font-bold text-[var(--signal-coral)]">
                  CODEX YAZAR KARTI
                </span>
                <div className="inline-flex rounded-[10px] border border-white/15 bg-white/5 p-0.5 folio-mono text-[11px]">
                  <button
                    type="button"
                    onClick={() => setCurrencyMode("TL")}
                    className={`rounded-[8px] px-2.5 py-1 font-bold cursor-pointer transition-colors ${
                      isLocalUser ? "bg-[var(--signal-coral)] text-white" : "opacity-70 hover:opacity-100"
                    }`}
                  >
                    TRY (₺)
                  </button>
                  <button
                    type="button"
                    onClick={() => setCurrencyMode("USD")}
                    className={`rounded-[8px] px-2.5 py-1 font-bold cursor-pointer transition-colors ${
                      !isLocalUser ? "bg-[var(--signal-coral)] text-white" : "opacity-70 hover:opacity-100"
                    }`}
                  >
                    USD ($)
                  </button>
                </div>
              </div>

              <div className="space-y-1">
                <div className="folio-mono text-[11px] uppercase tracking-wider opacity-65">
                  ÇEKİLEBİLİR NET BAKİYE
                </div>
                <div className="folio-display text-4xl font-black tracking-tight">
                  {financials.availableDisplay.toFixed(2)} {currencySym}
                </div>
                {financials.pendingDisplay > 0 && (
                  <div className="folio-mono text-xs text-amber-300">
                    Bekleyen Çekim Talebi: -{financials.pendingDisplay.toFixed(2)} {currencySym} (Toplam Net:{" "}
                    {financials.totalNetDisplay.toFixed(2)} {currencySym})
                  </div>
                )}
              </div>

              <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
                <div className="text-sm font-semibold opacity-85">
                  {profile?.name || user?.displayName || "Codex Yazarı"} ·{" "}
                  <span className="folio-mono text-xs text-[var(--signal-coral)]">
                    Mevcut Cüzdan: {coins.toLocaleString("tr-TR")} Coin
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
                      <span>Çekilebilir</span>
                    </>
                  ) : (
                    <>
                      <Lock className="h-3.5 w-3.5" />
                      <span>Min. Limit: {minLimit} {currencySym}</span>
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
                    <div className="font-bold text-sm">Hediye, Melek & Satış</div>
                    <div className="folio-mono text-[11px] text-ink-muted">
                      {earnedCoins.toLocaleString("tr-TR")} Kazanılan Coin
                    </div>
                  </div>
                </div>
                <div className="space-y-1.5 text-xs">
                  <div className="flex justify-between">
                    <span className="text-ink-secondary">Brüt Kazanç</span>
                    <span className="folio-mono font-semibold">
                      {financials.coinGrossDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="flex justify-between text-[var(--status-danger)]">
                    <span>Sistem Kesintisi (%20)</span>
                    <span className="folio-mono font-semibold">
                      -{financials.coinTaxAmount.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="border-t border-border-subtle pt-1.5 flex justify-between font-bold text-[var(--status-success)]">
                    <span>Net Kazanç</span>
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
                    <div className="font-bold text-sm">Abonelik Gelirleri</div>
                    <div className="folio-mono text-[11px] text-ink-muted">
                      {mySubscribers.length} Aktif Abone
                    </div>
                  </div>
                </div>
                <div className="space-y-1.5 text-xs">
                  <div className="flex justify-between">
                    <span className="text-ink-secondary">Brüt Kazanç</span>
                    <span className="folio-mono font-semibold">
                      {financials.subGrossDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="flex justify-between text-[var(--status-danger)]">
                    <span>Sistem Kesintisi (%30)</span>
                    <span className="folio-mono font-semibold">
                      -{financials.subTaxAmount.toFixed(2)} {currencySym}
                    </span>
                  </div>
                  <div className="border-t border-border-subtle pt-1.5 flex justify-between font-bold text-[var(--status-success)]">
                    <span>Net Kazanç</span>
                    <span className="folio-mono">
                      {financials.subNetDisplay.toFixed(2)} {currencySym}
                    </span>
                  </div>
                </div>
              </div>
            </div>

            {/* Transaction History with Resolved Supporter Name + Tax Calculation */}
            <div className="folio-bento p-6 space-y-4">
              <h2 className="folio-display text-lg font-bold">Son Gelir İşlemleri</h2>
              {transactions.length === 0 ? (
                <p className="text-sm text-ink-muted">Henüz işlem kaydı yok.</p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {transactions.map((tx) => {
                    const isSub = tx.type.includes("subscription");
                    const taxRate = isSub ? SUB_TAX : GIFT_TAX;
                    const rate = isLocalUser ? COIN_TO_TL_RATE : COIN_TO_USD_RATE;
                    const gross = isSub
                      ? isLocalUser
                        ? tx.amount
                        : tx.amount / USD_RATE
                      : tx.amount * rate;
                    const deduction = gross * taxRate;
                    const net = gross - deduction;

                    return (
                      <div key={tx.id} className="py-3 flex items-center justify-between gap-3 text-sm">
                        <div className="min-w-0">
                          <div className="font-bold truncate">
                            {tx.readerName}
                            {isSub && tx.durationMonths ? ` · ${tx.durationMonths} Ay` : ""}
                          </div>
                          <div className="folio-mono text-xs text-ink-muted truncate">
                            {getTxTypeLabel(tx.type)}
                            {tx.storyTitle ? ` (${tx.storyTitle})` : ""} · {tx.timestamp}
                          </div>
                        </div>
                        <div className="text-right shrink-0">
                          <div
                            className={`folio-mono font-bold ${
                              isSub ? "text-petrol" : "text-[var(--status-success)]"
                            }`}
                          >
                            +{net.toFixed(2)} {currencySym}
                          </div>
                          <div className="folio-mono text-[11px] text-[var(--status-danger)]">
                            -{deduction.toFixed(2)} {currencySym} ({tx.amount} Coin)
                          </div>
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
                    Ödeme Kontrol & Çekim Talebi
                  </h2>
                </div>
                <span className="folio-badge folio-badge-petrol">DOĞRULAMALI</span>
              </div>

              {needsEmailVerify && user && (
                <div className="rounded-[12px] border border-[var(--status-danger)]/50 bg-[var(--status-danger)]/10 p-3.5 space-y-2 text-xs">
                  <div className="font-bold text-[var(--status-danger)] flex items-center gap-1.5">
                    <MailCheck className="h-4 w-4" />
                    <span>E-posta Doğrulaması Gerekli</span>
                  </div>
                  <p className="text-ink-secondary">
                    Ödeme güvenliği için para çekme talebinden önce hesabının e-postasını doğrulamalısın.
                  </p>
                  <button
                    type="button"
                    disabled={sendingVerifyEmail}
                    onClick={() => {
                      setSendingVerifyEmail(true);
                      sendEmailVerification(user)
                        .then(() =>
                          setMsg({ type: "ok", text: "Doğrulama e-postası gönderildi." })
                        )
                        .finally(() => setSendingVerifyEmail(false));
                    }}
                    className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                  >
                    {sendingVerifyEmail ? "Gönderiliyor..." : "Doğrulama E-postası Gönder"}
                  </button>
                </div>
              )}

              {/* Live Security Verification Checklist */}
              <div className="folio-bento-elevated p-3.5 space-y-1.5 text-xs">
                <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted mb-1 flex items-center gap-1">
                  <ShieldCheck className="h-3.5 w-3.5 text-coral" /> Kontrol Doğrulama Sistemi
                </div>
                <div className="flex items-center gap-2">
                  {!needsEmailVerify ? (
                    <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                  ) : (
                    <XCircle className="h-3.5 w-3.5 text-[var(--status-danger)] shrink-0" />
                  )}
                  <span>Kimlik & E-posta Doğrulaması</span>
                </div>
                <div className="flex items-center gap-2">
                  {nameCheckValid ? (
                    <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                  ) : (
                    <AlertCircle className="h-3.5 w-3.5 text-ink-muted shrink-0" />
                  )}
                  <span>Hesap Sahibi Ad Soyad Geçerliliği</span>
                </div>
                <div className="flex items-center gap-2">
                  {ibanCheckValid ? (
                    <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                  ) : (
                    <AlertCircle className="h-3.5 w-3.5 text-ink-muted shrink-0" />
                  )}
                  <span>
                    {isLocalUser
                      ? "TR IBAN ISO-13616 MOD-97 Doğrulaması"
                      : "Ödeme Hesap Bilgisi Doğrulaması"}
                  </span>
                </div>
                <div className="flex items-center gap-2">
                  {financials.canWithdraw && amountCheckValid ? (
                    <CheckCircle2 className="h-3.5 w-3.5 text-[var(--status-success)] shrink-0" />
                  ) : (
                    <AlertCircle className="h-3.5 w-3.5 text-ink-muted shrink-0" />
                  )}
                  <span>
                    Minimum ({minLimit} {currencySym}) & Net Bakiye Kontrolü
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
                    placeholder="Hesap Sahibi Ad Soyad"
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
                        : "SWIFT / PayPal e-posta / Banka Bilgisi"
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
                      TR ile başlayan 26 karakterlik geçerli IBAN giriniz.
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
                    placeholder={`Çekilecek Tutar (${currencySym})`}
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
                    Girdiğim banka bilgisinin kendi adıma ait olduğunu ve net hak edişim üzerinden
                    ödeme talebi oluşturduğumu onaylıyorum.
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
                    ? `Minimum Limit Yetersiz (${minLimit} ${currencySym})`
                    : submitting
                      ? "Doğrulanıyor ve Gönderiliyor..."
                      : "Doğrulamalı Çekim Talebi Oluştur"}
                </button>
              </form>
            </div>

            {/* Withdrawal Requests Tracking Card */}
            <div className="folio-bento p-6 space-y-3">
              <div className="flex items-center justify-between">
                <h3 className="folio-display text-base font-bold">Çekim Taleplerim</h3>
                <span className="folio-mono text-xs text-ink-muted">
                  {withdrawals.length} kayıt
                </span>
              </div>
              {withdrawals.length === 0 ? (
                <p className="text-xs text-ink-muted">Henüz para çekme talebin yok.</p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {withdrawals.map((w) => (
                    <div key={w.id} className="py-2.5 flex items-center justify-between gap-2 text-xs">
                      <div className="min-w-0">
                        <div className="font-bold truncate">
                          {w.amount.toFixed(2)} {w.currency}
                        </div>
                        <div className="folio-mono text-[11px] text-ink-muted truncate">
                          {w.paymentInfo} · {w.requestedAt}
                        </div>
                      </div>
                      <span
                        className={`folio-badge shrink-0 inline-flex items-center gap-1 ${
                          w.status === "approved"
                            ? "text-[var(--status-success)]"
                            : w.status === "rejected"
                              ? "text-[var(--status-danger)]"
                              : "text-amber-500"
                        }`}
                      >
                        <Clock className="h-3 w-3" />
                        <span>
                          {w.status === "approved"
                            ? "Onaylandı"
                            : w.status === "rejected"
                              ? "Reddedildi"
                              : "Beklemede"}
                        </span>
                      </span>
                    </div>
                  ))}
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
              Abone Olduğum Yazarlar ({activeSubs.length})
            </h2>
            {activeSubs.length === 0 ? (
              <p className="text-sm text-ink-muted">Aktif yazar aboneliğin yok.</p>
            ) : (
              <div className="divide-y divide-border-subtle">
                {activeSubs.map((s) => (
                  <Link
                    key={s.id}
                    href={`/user/${s.id}`}
                    className="py-3 flex items-center justify-between hover:text-coral"
                  >
                    <span className="font-semibold text-sm">{s.name}</span>
                    <span className="folio-mono text-xs text-ink-muted">{s.date}</span>
                  </Link>
                ))}
              </div>
            )}
          </div>

          <div className="folio-bento p-6 space-y-4">
            <h2 className="folio-display text-lg font-bold">
              Abonelerim ({mySubscribers.length})
            </h2>
            {mySubscribers.length === 0 ? (
              <p className="text-sm text-ink-muted">Henüz abonen bulunmuyor.</p>
            ) : (
              <div className="divide-y divide-border-subtle">
                {mySubscribers.map((s) => (
                  <Link
                    key={s.id}
                    href={`/user/${s.id}`}
                    className="py-3 flex items-center justify-between hover:text-coral"
                  >
                    <span className="font-semibold text-sm">{s.name}</span>
                    <span className="folio-mono text-xs text-ink-muted">{s.date}</span>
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

export default function WalletPage() {
  return (
    <Suspense
      fallback={
        <div className="mx-auto max-w-[1220px] px-4 py-12 text-center text-sm text-ink-muted">
          Yükleniyor...
        </div>
      }
    >
      <WalletInner />
    </Suspense>
  );
}
