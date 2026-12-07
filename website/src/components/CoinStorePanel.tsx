"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, getDocs, orderBy, query } from "firebase/firestore";
import {
  CheckCircle2,
  Coins,
  Crown,
  ShieldCheck,
  Smartphone,
  Sparkles,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { db } from "@/lib/firebase-client";
import { DEFAULT_ECONOMY_CONFIG } from "@/lib/economy-config";
import { formatLocaleNumber } from "@/lib/i18n/helpers";

interface CoinPackageItem {
  id: string;
  coins: number;
  bonusCoins: number;
  priceTL: number;
  priceUSD: number;
  popular: boolean;
  label?: string;
}

const FALLBACK_PACKAGES: CoinPackageItem[] = [
  { id: "coin_50", coins: 50, bonusCoins: 0, priceTL: 99.99, priceUSD: 2.49, popular: false },
  { id: "coin_100", coins: 100, bonusCoins: 0, priceTL: 189.99, priceUSD: 4.79, popular: true },
  { id: "coin_500", coins: 500, bonusCoins: 0, priceTL: 899.99, priceUSD: 22.49, popular: false },
  { id: "coin_1000", coins: 1000, bonusCoins: 0, priceTL: 1699.99, priceUSD: 42.49, popular: false },
];

export function CoinStorePanel({ focusPremium = false }: { focusPremium?: boolean }) {
  const { user, profile } = useAuth();
  const { locale, t } = useI18n();
  const [packages, setPackages] = useState<CoinPackageItem[]>(FALLBACK_PACKAGES);
  const [selectedPkg, setSelectedPkg] = useState<CoinPackageItem | null>(null);
  const currency: "TL" | "USD" = locale === "tr" ? "TL" : "USD";

  useEffect(() => {
    getDocs(query(collection(db, "coin_packages"), orderBy("price", "asc")))
      .catch(() => getDocs(collection(db, "coin_packages")))
      .then((snap) => {
        if (snap.empty) return;
        const rows: CoinPackageItem[] = snap.docs
          .map((d): CoinPackageItem | null => {
            const data = d.data() as Record<string, unknown>;
            if (data.isActive === false) return null;
            return {
              id: d.id,
              coins: Number(data.coins || data.amount || 0),
              bonusCoins: Number(data.bonusCoins || data.bonus || 0),
              priceTL: Number(data.priceTL || data.price || 0),
              priceUSD: Number(data.priceUSD || 0),
              popular: data.isPopular === true || data.popular === true,
              label: data.label ? String(data.label) : undefined,
            };
          })
          .filter((x): x is CoinPackageItem => Boolean(x && x.coins > 0))
          .sort((a, b) => a.coins - b.coins);
        if (rows.length > 0) setPackages(rows);
      })
      .catch(() => {});
  }, []);

  const paidCoins = Number(profile?.codexCoins || 0) || 0;
  const bonusCoins = Number(profile?.bonusCoins || 0) || 0;
  const currentCoins = paidCoins + bonusCoins;
  const isPremium = Boolean(profile?.isPremium);

  const premiumBlock = (
    <div
      className={`rounded-[22px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-6 sm:p-7 border space-y-4 ${
        focusPremium ? "border-[var(--signal-coral)] ring-2 ring-coral/35" : "border-white/15"
      }`}
    >
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div className="flex items-center gap-3">
          <div className="h-12 w-12 rounded-[14px] bg-[var(--signal-coral)] text-white flex items-center justify-center shrink-0">
            <Crown className="h-6 w-6" />
          </div>
          <div>
            <div className="flex items-center gap-2">
              <span className="folio-mono text-[10px] font-bold bg-[var(--signal-coral)] text-white px-2 py-0.5 rounded">
                CODEX PRO
              </span>
              {isPremium && (
                <span className="folio-mono text-[10px] font-bold bg-emerald-500/20 text-emerald-300 px-2 py-0.5 rounded">
                  {t("adminActiveUpper", "ACTIVE")}
                </span>
              )}
            </div>
            <h2 className="folio-display text-xl sm:text-2xl font-extrabold mt-1">
              {t("premiumMembership", "Premium Membership")}
            </h2>
          </div>
        </div>
        <button
          type="button"
          onClick={() =>
            setSelectedPkg({
              id: "codex_premium_monthly",
              coins: 0,
              bonusCoins: 0,
              priceTL: 149,
              priceUSD: 4.99,
              popular: true,
              label: t("premiumMembership", "Premium Membership"),
            })
          }
          className="folio-btn folio-btn-coral !py-2.5 !px-5 !text-xs cursor-pointer"
        >
          <Sparkles className="h-4 w-4" />
          <span>{isPremium ? t("webManageInApp", "Manage Plan") : t("upgradeToPro", "Upgrade")}</span>
        </button>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-2.5 text-xs opacity-90 pt-1">
        {[
          t("premiumPerksNoAds", "Ad-free reading everywhere"),
          t("premiumPerksExclusive", "Access VIP & Pro exclusive chapters"),
          t("premiumPerksBadge", "Special PRO badge across comments & club rooms"),
        ].map((perk) => (
          <div
            key={perk}
            className="flex items-center gap-2 rounded-[12px] bg-white/8 border border-white/10 px-3 py-2"
          >
            <CheckCircle2 className="h-3.5 w-3.5 text-[var(--signal-coral)] shrink-0" />
            <span>{perk}</span>
          </div>
        ))}
      </div>
    </div>
  );

  const balanceBlock = (
    <div className="folio-bento p-5 sm:p-6 flex flex-wrap items-center justify-between gap-4">
      <div className="flex items-center gap-3.5">
        <div className="h-12 w-12 rounded-[14px] bg-[var(--signal-coral)]/12 text-coral flex items-center justify-center shrink-0">
          <Coins className="h-6 w-6" />
        </div>
        <div>
          <div className="folio-mono text-[11px] uppercase text-ink-muted">
            {t("webCurrentBalanceLabel", "YOUR CODEX BALANCE")}
          </div>
          <div className="folio-display text-2xl sm:text-3xl font-black text-ink-primary flex flex-wrap items-center gap-2">
            <span>
              {user ? `${formatLocaleNumber(currentCoins, locale)} ${t("coin", "Coins")}` : t("signIn", "Sign In")}
            </span>
            {user && bonusCoins > 0 && (
              <span className="folio-mono text-[11px] font-bold rounded-full bg-[var(--petrol-teal)]/14 text-[var(--petrol-teal)] px-2.5 py-0.5">
                +{formatLocaleNumber(bonusCoins, locale)} Bonus
              </span>
            )}
          </div>
        </div>
      </div>

      <span className="folio-badge folio-mono text-xs font-bold">
        {currency === "TL" ? "TRY (₺)" : "USD ($)"}
      </span>
    </div>
  );

  return (
    <div className="space-y-6">
      {focusPremium ? (
        <>
          {premiumBlock}
          {balanceBlock}
        </>
      ) : (
        <>
          {balanceBlock}
          {premiumBlock}
        </>
      )}

      {/* Packages Grid */}
      <div className="space-y-3">
        <div className="flex items-center justify-between">
          <h2 className="folio-display text-xl font-bold text-ink-primary">
            {t("jetonPaketleri", "Coin Packages")}
          </h2>
          <span className="folio-badge uppercase">
            {t("coinStoreOneTime", "ONE-TIME PURCHASE")}
          </span>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5 gap-4">
          {packages.map((pkg) => {
            const priceLabel =
              currency === "TL"
                ? `₺${(pkg.priceTL > 0 ? pkg.priceTL : Math.max(20, pkg.coins * DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL)).toFixed(2)}`
                : `$${(pkg.priceUSD > 0 ? pkg.priceUSD : Math.max(0.99, pkg.coins * DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD)).toFixed(2)}`;
            return (
              <div
                key={pkg.id}
                className={`folio-bento folio-bento-interactive p-5 flex flex-col justify-between gap-4 relative ${
                  pkg.popular ? "border-coral ring-1 ring-coral/35" : ""
                }`}
              >
                {pkg.popular && (
                  <span className="folio-badge folio-badge-coral !text-[9px] self-start">
                    {t("mostPopular", "POPULAR")}
                  </span>
                )}
                <div className="space-y-2 text-center py-2">
                  <div className="h-12 w-12 rounded-2xl bg-[var(--signal-coral)]/12 text-coral flex items-center justify-center mx-auto">
                    <Coins className="h-6 w-6" />
                  </div>
                  <div className="folio-display text-2xl font-black text-ink-primary">
                    {formatLocaleNumber(pkg.coins, locale)}
                  </div>
                  <div className="folio-mono text-[11px] text-ink-muted uppercase">
                    {t("coin", "COINS")}
                  </div>
                  {pkg.bonusCoins > 0 && (
                    <span className="folio-badge folio-badge-petrol !text-[10px]">
                      +{pkg.bonusCoins} {t("bonus", "Bonus")}
                    </span>
                  )}
                </div>

                <button
                  type="button"
                  onClick={() => setSelectedPkg(pkg)}
                  className="folio-btn folio-btn-coral w-full !py-2.5 !text-xs cursor-pointer"
                >
                  {priceLabel}
                </button>
              </div>
            );
          })}
        </div>
      </div>

      {/* Store Mobile Checkout Modal (Google Play / App Store verified IAP security) */}
      {selectedPkg && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4 bg-card">
            <div className="flex items-center gap-3">
              <div className="h-10 w-10 rounded-xl bg-[var(--signal-coral)]/12 text-coral flex items-center justify-center shrink-0">
                <Smartphone className="h-5 w-5" />
              </div>
              <div>
                <h3 className="folio-display text-lg font-bold text-ink-primary">
                  {selectedPkg.label || `${selectedPkg.coins} Codex Coins`}
                </h3>
                <p className="folio-mono text-xs text-coral">{selectedPkg.id}</p>
              </div>
            </div>
            <p className="text-sm text-ink-secondary leading-relaxed">
              {t(
                "webStoreAppBillingNotice",
                "For account protection and platform billing compliance, Coin packs and Premium memberships are processed through Google Play or the Apple App Store on your Codex mobile app and sync instantaneously to this web account."
              )}
            </p>
            <div className="flex items-center gap-2 rounded-[12px] border border-border-subtle bg-canvas p-3 text-xs text-ink-secondary">
              <ShieldCheck className="h-4 w-4 text-emerald-500 shrink-0" />
              <span>
                {t(
                  "webStoreInstantSyncNote",
                  "Any unlocked chapters, full book bundles, and Coin balance sync automatically across Web, Android, and iOS."
                )}
              </span>
            </div>
            <div className="flex flex-wrap justify-end gap-2 pt-2">
              {!user && (
                <Link
                  href="/login?next=%2Fwallet%3Ftab%3Dstore"
                  className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                >
                  {t("login", "Sign In")}
                </Link>
              )}
              <button
                type="button"
                onClick={() => setSelectedPkg(null)}
                className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs cursor-pointer"
              >
                {t("close", "OK")}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
