"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, getDocs, orderBy, query } from "firebase/firestore";
import {
  CheckCircle2,
  ShieldCheck,
  Smartphone,
  Sparkles,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { db } from "@/lib/firebase-client";
import {
  DEFAULT_ECONOMY_CONFIG,
  OPTION_A_COIN_PACKAGES,
} from "@/lib/economy-config";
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

interface PackVisualMeta {
  icon: string;
  badgeKey: string;
  badgeFallback: string;
  savingsTag?: string;
  descKey: string;
  descFallback: string;
  ribbonClass: string;
  frameRingClass: string;
  cardAccentClass: string;
  featured: boolean;
}

function getPackVisualMeta(coins: number): PackVisualMeta {
  if (coins >= 1000) {
    return {
      icon: "/icons/store/coin_1000.webp",
      badgeKey: "vip",
      badgeFallback: "VIP",
      savingsTag: "-15%",
      descKey: "storePackDesc1000",
      descFallback: "Best value collector pack for avid readers with 15% savings.",
      ribbonClass:
        "bg-[#F97316]/16 text-[#EA580C] dark:text-[#FB923C] border-b border-[#F97316]/25",
      frameRingClass:
        "border-[#F97316]/50 shadow-[0_10px_28px_-10px_rgba(249,115,22,0.55)]",
      cardAccentClass: "border-[#F97316]/55 ring-1 ring-[#F97316]/30",
      featured: true,
    };
  }
  if (coins >= 500) {
    return {
      icon: "/icons/store/coin_500.webp",
      badgeKey: "bestSeller",
      badgeFallback: "BEST SELLER",
      savingsTag: "-10%",
      descKey: "storePackDesc500",
      descFallback: "Ideal for full novels and writer subscriptions with 10% savings.",
      ribbonClass:
        "bg-amber-500/14 text-amber-700 dark:text-amber-300 border-b border-amber-500/25",
      frameRingClass:
        "border-amber-400/45 shadow-[0_10px_24px_-12px_rgba(245,158,11,0.45)]",
      cardAccentClass: "border-amber-500/35",
      featured: false,
    };
  }
  if (coins >= 100) {
    return {
      icon: "/icons/store/coin_100.webp",
      badgeKey: "populer",
      badgeFallback: "POPULAR",
      savingsTag: "-5%",
      descKey: "storePackDesc100",
      descFallback: "Read ongoing serials smoothly with 5% per-coin savings.",
      ribbonClass:
        "bg-emerald-500/14 text-emerald-700 dark:text-emerald-300 border-b border-emerald-500/25",
      frameRingClass:
        "border-emerald-400/40 shadow-[0_10px_24px_-12px_rgba(16,185,129,0.4)]",
      cardAccentClass: "border-emerald-500/35",
      featured: false,
    };
  }
  return {
    icon: "/icons/store/coin_50.webp",
    badgeKey: "coinStoreStarterBadge",
    badgeFallback: "STARTER",
    descKey: "storePackDesc50",
    descFallback: "Unlock your first paid chapters and support favorite authors.",
    ribbonClass:
      "bg-ink-primary/6 text-ink-secondary border-b border-border-subtle",
    frameRingClass:
      "border-white/15 shadow-[0_10px_24px_-12px_rgba(14,16,23,0.45)]",
    cardAccentClass: "",
    featured: false,
  };
}

const FALLBACK_PACKAGES: CoinPackageItem[] = OPTION_A_COIN_PACKAGES.filter(
  (p) => p.type === "consumable"
).map((p) => ({
  id: p.id,
  coins: p.coins,
  bonusCoins: p.bonusCoins,
  priceTL: p.priceTL,
  priceUSD: p.priceUSD,
  popular: p.isPopular,
}));

const V3_CANONICAL_BY_ID = new Map(
  OPTION_A_COIN_PACKAGES.map((p) => [p.id, p])
);

const LEGACY_V2_TL_PRICES = new Set([99.99, 189.99, 899.99, 1699.99, 149, 149.0]);

export function CoinStorePanel({ focusPremium = false }: { focusPremium?: boolean }) {
  const { user, profile } = useAuth();
  const { locale, t } = useI18n();
  const [packages, setPackages] = useState<CoinPackageItem[]>(FALLBACK_PACKAGES);
  const [premiumPkg, setPremiumPkg] = useState<{ priceTL: number; priceUSD: number; bonusCoins: number }>({
    priceTL: DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceTL,
    priceUSD: DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceUSD,
    bonusCoins: 45,
  });
  const [selectedPkg, setSelectedPkg] = useState<CoinPackageItem | null>(null);
  const [currencyOverride, setCurrencyOverride] = useState<"TL" | "USD" | null>(null);
  const currency: "TL" | "USD" = currencyOverride ?? (locale === "tr" ? "TL" : "USD");

  useEffect(() => {
    getDocs(query(collection(db, "coin_packages"), orderBy("price", "asc")))
      .catch(() => getDocs(collection(db, "coin_packages")))
      .then((snap) => {
        if (snap.empty) return;
        const rows: CoinPackageItem[] = snap.docs
          .map((d): CoinPackageItem | null => {
            const data = d.data() as Record<string, unknown>;
            const idLower = d.id.toLowerCase();
            const typeLower = String(data.type || "").toLowerCase();
            const coins = Number(data.coins || data.amount || 0);
            const canonical = V3_CANONICAL_BY_ID.get(idLower);

            if (
              typeLower === "subscription" ||
              idLower.includes("premium") ||
              idLower === "codex_premium_monthly"
            ) {
              const rawTL = Number(data.priceTL || data.price || 0);
              const rawUSD = Number(data.priceUSD || 0);
              const isStaleV2 =
                rawTL <= 0 ||
                LEGACY_V2_TL_PRICES.has(rawTL) ||
                (rawUSD > 0 && rawUSD < 10);
              const pTL = isStaleV2
                ? DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceTL
                : rawTL;
              const pUSD = isStaleV2
                ? DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceUSD
                : rawUSD > 0
                  ? rawUSD
                  : DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceUSD;
              const bCoins = Number(data.coins || data.bonusCoins || 45);
              if (pTL > 0 && pUSD > 0) {
                setPremiumPkg({ priceTL: pTL, priceUSD: pUSD, bonusCoins: bCoins });
              }
              return null;
            }
            // Strictly exclude subscription/premium docs from one-time Coin Pack grid
            if (
              data.isActive === false ||
              idLower.includes("sub") ||
              coins < 50
            ) {
              return null;
            }
            const rawTL = Number(data.priceTL || data.price || 0);
            const rawUSD = Number(data.priceUSD || 0);
            const isStaleV2Pack =
              Boolean(canonical) &&
              (LEGACY_V2_TL_PRICES.has(rawTL) ||
                (canonical && rawUSD > 0 && rawUSD < canonical.priceUSD * 0.6));
            const resolvedTL = isStaleV2Pack && canonical
              ? canonical.priceTL
              : rawTL > 0
                ? rawTL
                : Math.round(coins * DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL * 100) / 100;
            const resolvedUSD = isStaleV2Pack && canonical
              ? canonical.priceUSD
              : rawUSD > 0
                ? rawUSD
                : Math.round(coins * DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD * 100) / 100;
            return {
              id: d.id,
              coins,
              bonusCoins: Number(data.bonusCoins || data.bonus || 0),
              priceTL: resolvedTL,
              priceUSD: resolvedUSD,
              popular: data.isPopular === true || data.popular === true,
              label: data.label ? String(data.label) : undefined,
            };
          })
          .filter((x): x is CoinPackageItem => Boolean(x && x.coins >= 50))
          .sort((a, b) => a.coins - b.coins);
        if (rows.length > 0) setPackages(rows);
      })
      .catch(() => {});
  }, []);

  const paidCoins = Number(profile?.codexCoins || 0) || 0;
  const bonusCoins = Number(profile?.bonusCoins || 0) || 0;
  const currentCoins = paidCoins + bonusCoins;
  const isPremium = Boolean(profile?.isPremium);
  const premiumPriceLabel =
    currency === "TL"
      ? `₺${premiumPkg.priceTL.toLocaleString("tr-TR", { minimumFractionDigits: 2 })}`
      : `$${premiumPkg.priceUSD.toFixed(2)}`;

  const premiumBlock = (
    <div
      className={`folio-dark-stage p-6 sm:p-7 space-y-5 ${
        focusPremium ? "ring-2 ring-[#F97316]/50" : ""
      }`}
    >
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-5">
        <div className="flex items-center gap-4">
          <div className="h-[76px] w-[76px] rounded-[20px] overflow-hidden border border-amber-400/40 bg-[#0E1017] shrink-0 shadow-[0_12px_30px_-10px_rgba(249,115,22,0.5)]">
            <img
              src="/icons/store/codex_premium.webp"
              alt="Codex Premium"
              className="h-full w-full object-cover"
            />
          </div>
          <div className="space-y-1">
            <div className="flex flex-wrap items-center gap-2">
              <span className="folio-mono text-[10px] font-bold bg-[#F97316] text-[#0E1017] px-2.5 py-0.5 rounded-md tracking-wider">
                CODEX PRO
              </span>
              {isPremium && (
                <span className="folio-mono text-[10px] font-bold bg-emerald-500/20 text-emerald-300 border border-emerald-400/30 px-2.5 py-0.5 rounded-md">
                  {t("adminActiveUpper", "ACTIVE")}
                </span>
              )}
            </div>
            <h2 className="folio-display text-2xl sm:text-3xl font-bold text-[#FAF7F2]">
              {t("premiumMembership", "Codex Premium")}
            </h2>
            <p className="text-xs sm:text-sm text-[#FAF7F2]/75 max-w-xl leading-relaxed">
              {t(
                "storePremiumSubtitle",
                "Ad-free reading, +45 monthly bonus coins & exclusive PRO perks."
              )}
            </p>
          </div>
        </div>

        <div className="flex items-center md:flex-col md:items-end justify-between gap-3 shrink-0 border-t border-white/10 pt-4 md:border-t-0 md:pt-0">
          <div className="text-left md:text-right">
            <div className="folio-display text-2xl sm:text-3xl font-extrabold text-[#FAF7F2] leading-none">
              {premiumPriceLabel}
            </div>
            <div className="folio-mono text-[11px] text-[#F97316] mt-1">
              {t("storePerMonth", "/ month")}
            </div>
          </div>
          <button
            type="button"
            onClick={() =>
              setSelectedPkg({
                id: "codex_premium_monthly",
                coins: 0,
                bonusCoins: premiumPkg.bonusCoins,
                priceTL: premiumPkg.priceTL,
                priceUSD: premiumPkg.priceUSD,
                popular: true,
                label: t("premiumMembership", "Codex Premium"),
              })
            }
            className="folio-btn folio-btn-coral !py-2.5 !px-6 !text-xs cursor-pointer"
          >
            <Sparkles className="h-4 w-4" />
            <span>
              {isPremium ? t("webManageInApp", "Manage Plan") : t("upgradeToPro", "Upgrade")}
            </span>
          </button>
        </div>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-2.5 text-xs text-[#FAF7F2]/90">
        {[
          t("premiumPerksNoAds", "Ad-free reading everywhere"),
          "+45 " + t("codexCoin", "Codex Coin") + " " + t("storePerMonth", "/ month"),
          t("premiumPerksExclusive", "Access VIP & Pro exclusive chapters"),
          t("premiumPerksBadge", "Special PRO badge across comments & club rooms"),
        ].map((perk) => (
          <div
            key={perk}
            className="flex items-center gap-2 rounded-[12px] bg-white/[0.06] border border-white/10 px-3 py-2.5"
          >
            <CheckCircle2 className="h-3.5 w-3.5 text-[#F97316] shrink-0" />
            <span className="leading-snug">{perk}</span>
          </div>
        ))}
      </div>
    </div>
  );

  const balanceBlock = (
    <div className="folio-bento p-5 sm:p-6 flex flex-wrap items-center justify-between gap-4">
      <div className="flex items-center gap-4">
        <div className="h-14 w-14 rounded-[16px] overflow-hidden border border-[#F97316]/35 bg-[#0E1017] shrink-0 shadow-[0_8px_22px_-8px_rgba(249,115,22,0.45)]">
          <img
            src="/icons/store/codex_balance.webp"
            alt="Codex Coin"
            className="h-full w-full object-cover"
          />
        </div>
        <div>
          <div className="folio-mono text-[11px] uppercase text-ink-muted tracking-wider">
            {t("webCurrentBalanceLabel", "YOUR CODEX BALANCE")}
          </div>
          <div className="folio-display text-2xl sm:text-3xl font-bold text-ink-primary flex flex-wrap items-center gap-2 mt-0.5">
            <span>
              {user
                ? `${formatLocaleNumber(currentCoins, locale)} ${t("codexCoin", "Codex Coin")}`
                : t("signIn", "Sign In")}
            </span>
            {user && bonusCoins > 0 && (
              <span className="folio-mono text-[11px] font-bold rounded-full bg-[var(--petrol-teal)]/14 text-[var(--petrol-teal)] px-2.5 py-0.5">
                +{formatLocaleNumber(bonusCoins, locale)} Bonus
              </span>
            )}
          </div>
        </div>
      </div>

      <div className="inline-flex items-center rounded-[11px] border border-border-subtle bg-elevated p-0.5 folio-mono text-[11px] font-bold">
        <button
          type="button"
          onClick={() => setCurrencyOverride("TL")}
          className={`rounded-[9px] px-2.5 py-1 transition-colors cursor-pointer ${
            currency === "TL"
              ? "bg-[var(--signal-coral)] text-white"
              : "text-ink-secondary hover:text-ink-primary"
          }`}
        >
          TRY (₺)
        </button>
        <button
          type="button"
          onClick={() => setCurrencyOverride("USD")}
          className={`rounded-[9px] px-2.5 py-1 transition-colors cursor-pointer ${
            currency === "USD"
              ? "bg-[var(--signal-coral)] text-white"
              : "text-ink-secondary hover:text-ink-primary"
          }`}
        >
          USD ($)
        </button>
      </div>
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

      {/* One-Time Coin Packages — Symmetric 4-Column Editorial Grid */}
      <div className="space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div>
            <h2 className="folio-display text-2xl font-bold text-ink-primary">
              {t("jetonPaketleri", "Coin Packages")}
            </h2>
          </div>
          <span className="folio-badge uppercase">
            {t("coinStoreOneTime", "ONE-TIME PURCHASE")}
          </span>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
          {packages.map((pkg) => {
            const visual = getPackVisualMeta(pkg.coins);
            const resolvedTL =
              pkg.priceTL > 0
                ? pkg.priceTL
                : Math.max(20, pkg.coins * DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL);
            const resolvedUSD =
              pkg.priceUSD > 0
                ? pkg.priceUSD
                : Math.max(0.99, pkg.coins * DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD);
            const priceLabel =
              currency === "TL"
                ? `₺${resolvedTL.toLocaleString("tr-TR", {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2,
                  })}`
                : `$${resolvedUSD.toFixed(2)}`;
            const unitRate =
              currency === "TL"
                ? `₺${(resolvedTL / pkg.coins).toFixed(2).replace(".", ",")} / coin`
                : `$${(resolvedUSD / pkg.coins).toFixed(3)} / coin`;

            return (
              <div
                key={pkg.id}
                className={`group folio-bento folio-bento-interactive overflow-hidden flex flex-col justify-between ${visual.cardAccentClass}`}
              >
                {/* Uniform Top Tier Ribbon on EVERY card for pixel-perfect vertical alignment */}
                <div
                  className={`h-9 px-4 flex items-center justify-between folio-mono text-[10px] font-extrabold tracking-wider uppercase ${visual.ribbonClass}`}
                >
                  <span>{t(visual.badgeKey, visual.badgeFallback)}</span>
                  {visual.savingsTag ? (
                    <span className="px-1.5 py-0.5 rounded bg-black/10 dark:bg-white/10">
                      {visual.savingsTag}
                    </span>
                  ) : (
                    <span className="opacity-60">1×</span>
                  )}
                </div>

                {/* Centered Framed Nano Banana Artwork Pedestal + Description */}
                <div className="p-5 flex-1 flex flex-col items-center text-center gap-3.5">
                  <div
                    className={`h-32 w-32 rounded-[22px] overflow-hidden border bg-[#0E1017] p-0 shrink-0 transition-transform duration-300 group-hover:scale-[1.04] ${visual.frameRingClass}`}
                  >
                    <img
                      src={visual.icon}
                      alt={`${pkg.coins} Codex Coin`}
                      className="h-full w-full object-cover"
                    />
                  </div>

                  <div className="space-y-0.5">
                    <div className="folio-display text-3xl font-extrabold text-ink-primary leading-none">
                      {formatLocaleNumber(pkg.coins, locale)}
                    </div>
                    <div className="folio-mono text-[10.5px] font-bold text-[var(--signal-coral)] tracking-widest uppercase">
                      {t("codexCoin", "CODEX COIN")}
                    </div>
                  </div>

                  <p className="text-xs text-ink-secondary leading-relaxed min-h-[38px] max-w-[230px]">
                    {t(visual.descKey, visual.descFallback)}
                  </p>

                  <span className="folio-mono text-[10.5px] text-ink-muted bg-elevated px-2.5 py-1 rounded-full border border-border-subtle">
                    {unitRate}
                  </span>
                </div>

                {/* Aligned Bottom CTA Button */}
                <div className="px-5 pb-5 pt-1">
                  <button
                    type="button"
                    onClick={() => setSelectedPkg(pkg)}
                    className={`folio-btn w-full !py-2.5 !text-sm font-bold cursor-pointer ${
                      visual.featured ? "folio-btn-coral" : "folio-btn-contrast"
                    }`}
                  >
                    {priceLabel}
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      </div>

      {/* Store Mobile Checkout Modal (Google Play / App Store verified IAP security) */}
      {selectedPkg && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4 bg-card">
            <div className="flex items-center gap-3.5">
              <div className="h-12 w-12 rounded-[14px] overflow-hidden border border-[#F97316]/40 bg-[#0E1017] shrink-0">
                <img
                  src={
                    selectedPkg.id === "codex_premium_monthly"
                      ? "/icons/store/codex_premium.webp"
                      : getPackVisualMeta(selectedPkg.coins).icon
                  }
                  alt={selectedPkg.label || `${selectedPkg.coins} Codex Coin`}
                  className="h-full w-full object-cover"
                />
              </div>
              <div>
                <h3 className="folio-display text-lg font-bold text-ink-primary">
                  {selectedPkg.label || `${selectedPkg.coins} Codex Coin`}
                </h3>
                <p className="folio-mono text-xs text-coral">
                  {currency === "TL"
                    ? `₺${selectedPkg.priceTL.toLocaleString("tr-TR", { minimumFractionDigits: 2 })}`
                    : `$${selectedPkg.priceUSD.toFixed(2)}`}
                </p>
              </div>
            </div>
            <p className="text-sm text-ink-secondary leading-relaxed">
              {t(
                "webStoreAppBillingNotice",
                "For account protection and platform billing compliance, Coin packs and Premium memberships are processed through Google Play or the Apple App Store on your Codex mobile app and sync instantaneously to this web account."
              )}
            </p>
            <div className="grid grid-cols-2 gap-2">
              <a
                href="https://play.google.com/store/apps/details?id=com.codex.story.official"
                target="_blank"
                rel="noopener noreferrer"
                className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs justify-center"
              >
                <span>Google Play</span>
              </a>
              <a
                href="https://apps.apple.com/app/codex-read-write/id6742828647"
                target="_blank"
                rel="noopener noreferrer"
                className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs justify-center"
              >
                <span>App Store</span>
              </a>
            </div>
            <div className="rounded-[14px] border border-[#F97316]/30 bg-[#0E1017] p-3.5 text-[#FAF7F2] flex items-center gap-3.5">
              <img
                src="https://api.qrserver.com/v1/create-qr-code/?size=110x110&data=https%3A%2F%2Fcodexstories.com%2Fwallet%3Ftab%3Dstore&bgcolor=0E1017&color=FAF7F2"
                alt="Codex Mobile App QR"
                width={76}
                height={76}
                className="h-[76px] w-[76px] rounded-[10px] border border-white/15 bg-[#0E1017] p-1 shrink-0"
              />
              <div className="min-w-0 space-y-1">
                <div className="folio-mono text-[10px] font-bold uppercase tracking-wider text-[#F97316]">
                  QR · MOBILE CHECKOUT
                </div>
                <p className="text-xs text-[#FAF7F2]/80 leading-snug">
                  {t(
                    "webStoreInstantSyncNote",
                    "Scan with your phone to complete checkout in the Codex app — coins sync instantly."
                  )}
                </p>
              </div>
            </div>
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
                  prefetch={false}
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
                <Smartphone className="h-3.5 w-3.5" />
                <span>{t("ok", "OK")}</span>
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
