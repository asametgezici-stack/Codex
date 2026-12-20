import { doc, getDoc } from "firebase/firestore";
import { db } from "./firebase-client";

export interface EconomyConfig {
  baseCoinPriceTL: number;
  baseCoinPriceUSD: number;
  cheapestPackageCoinTL: number;
  cheapestPackageCoinUSD: number;
  netCoinValueTL: number;
  netCoinValueUSD: number;
  legacyCoinNetTL: number;
  authorShare: number;
  foundingAuthorShare: number;
  bonusAuthorShare: number;
  coinPayoutTL: number;
  coinPayoutUSD: number;
  foundingPayoutTL: number;
  foundingPayoutUSD: number;
  usdToTlRate: number;
  withdrawalTaxRate: number;
  minWithdrawTL: number;
  minWithdrawUSD: number;
  maxWithdrawTL: number;
  minChapterPrice: number;
  maxChapterPrice: number;
  minWriterSubCoins: number;
  maxWriterSubTL: number;
  maxWriterSubCoins: number;
  premiumMonthlyPriceTL: number;
  premiumMonthlyPriceUSD: number;
  version: number;
}

export interface OptionACoinPackage {
  id: string;
  amount: number;
  coins: number;
  bonusCoins: number;
  price: number;
  priceTL: number;
  priceUSD: number;
  productId: string;
  name: string;
  type: "consumable" | "subscription";
  isPopular: boolean;
  isActive: boolean;
  order: number;
}

export const DEFAULT_ECONOMY_CONFIG: EconomyConfig = {
  baseCoinPriceTL: 3.0,
  baseCoinPriceUSD: 0.25,
  cheapestPackageCoinTL: 2.55,
  cheapestPackageCoinUSD: 0.21,
  netCoinValueTL: 1.75,
  netCoinValueUSD: 0.145,
  legacyCoinNetTL: 1.0,
  authorShare: 0.7,
  foundingAuthorShare: 1.0,
  bonusAuthorShare: 0.1,
  coinPayoutTL: 1.225, // Standard TR net per paid coin (1.75 * 0.70)
  coinPayoutUSD: 0.1015, // Standard Global net per paid coin (0.145 * 0.70)
  foundingPayoutTL: 1.75, // Founding Author TR net per paid coin (1.75 * 1.00)
  foundingPayoutUSD: 0.145, // Founding Author Global net per paid coin (0.145 * 1.00)
  usdToTlRate: 42.0,
  withdrawalTaxRate: 0.0,
  minWithdrawTL: 250.0,
  minWithdrawUSD: 25.0,
  maxWithdrawTL: 500000.0,
  minChapterPrice: 1,
  maxChapterPrice: 100,
  minWriterSubCoins: 5,
  maxWriterSubTL: 225.0,
  maxWriterSubCoins: 75,
  premiumMonthlyPriceTL: 219.99,
  premiumMonthlyPriceUSD: 14.99,
  version: 3,
};

export const OPTION_A_COIN_PACKAGES: readonly OptionACoinPackage[] = [
  {
    id: "coin_50",
    amount: 50,
    coins: 50,
    bonusCoins: 0,
    price: 149.99,
    priceTL: 149.99,
    priceUSD: 12.49,
    productId: "coin_50",
    name: "50 Codex Coin",
    type: "consumable",
    isPopular: false,
    isActive: true,
    order: 1,
  },
  {
    id: "coin_100",
    amount: 100,
    coins: 100,
    bonusCoins: 0,
    price: 284.99,
    priceTL: 284.99,
    priceUSD: 23.99,
    productId: "coin_100",
    name: "100 Codex Coin",
    type: "consumable",
    isPopular: true,
    isActive: true,
    order: 2,
  },
  {
    id: "coin_500",
    amount: 500,
    coins: 500,
    bonusCoins: 0,
    price: 1349.99,
    priceTL: 1349.99,
    priceUSD: 112.49,
    productId: "coin_500",
    name: "500 Codex Coin",
    type: "consumable",
    isPopular: false,
    isActive: true,
    order: 3,
  },
  {
    id: "coin_1000",
    amount: 1000,
    coins: 1000,
    bonusCoins: 0,
    price: 2549.99,
    priceTL: 2549.99,
    priceUSD: 209.99,
    productId: "coin_1000",
    name: "1000 Codex Coin",
    type: "consumable",
    isPopular: false,
    isActive: true,
    order: 4,
  },
  {
    id: "codex_premium_monthly",
    amount: 45,
    coins: 45,
    bonusCoins: 45,
    price: 219.99,
    priceTL: 219.99,
    priceUSD: 14.99,
    productId: "codex_premium_monthly",
    name: "Codex Premium",
    type: "subscription",
    isPopular: true,
    isActive: true,
    order: 0,
  },
] as const;

export function round2(val: unknown): number {
  const n = Number(val || 0);
  if (!Number.isFinite(n)) return 0;
  return Math.round(n * 100) / 100;
}

export function round4(val: unknown): number {
  const n = Number(val || 0);
  if (!Number.isFinite(n)) return 0;
  return Math.round(n * 10000) / 10000;
}

function clamp(val: unknown, min: number, max: number, fallback: number): number {
  const n = Number(val);
  if (!Number.isFinite(n)) return fallback;
  return Math.min(max, Math.max(min, n));
}

export function normalizeEconomyConfig(raw?: Record<string, unknown> | null): EconomyConfig {
  const src = raw && typeof raw === "object" ? raw : {};
  // If remote Firestore doc is still an older v1/v2 doc, enforce v3 defaults for dual-region fields
  const isV3 = Number(src.version || 0) >= 3;
  const s = isV3 ? src : {};

  const usdToTlRate = clamp(s.usdToTlRate, 1, 500, DEFAULT_ECONOMY_CONFIG.usdToTlRate);
  const netCoinValueTL = clamp(s.netCoinValueTL, 0.2, 50, DEFAULT_ECONOMY_CONFIG.netCoinValueTL);
  const netCoinValueUSD = clamp(s.netCoinValueUSD, 0.01, 5, DEFAULT_ECONOMY_CONFIG.netCoinValueUSD);
  const authorShare = clamp(s.authorShare, 0.1, 0.95, DEFAULT_ECONOMY_CONFIG.authorShare);
  const foundingAuthorShare = clamp(
    s.foundingAuthorShare,
    0.7,
    1.0,
    DEFAULT_ECONOMY_CONFIG.foundingAuthorShare
  );
  const coinPayoutTL = round4(netCoinValueTL * authorShare);
  const coinPayoutUSD = round4(netCoinValueUSD * authorShare);

  return {
    baseCoinPriceTL: clamp(s.baseCoinPriceTL, 0.5, 100, DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL),
    baseCoinPriceUSD: clamp(s.baseCoinPriceUSD, 0.05, 10, DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD),
    cheapestPackageCoinTL: clamp(
      s.cheapestPackageCoinTL,
      0.4,
      100,
      DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinTL
    ),
    cheapestPackageCoinUSD: clamp(
      s.cheapestPackageCoinUSD,
      0.04,
      10,
      DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinUSD
    ),
    netCoinValueTL,
    netCoinValueUSD,
    legacyCoinNetTL: clamp(s.legacyCoinNetTL, 0.1, 10, DEFAULT_ECONOMY_CONFIG.legacyCoinNetTL),
    authorShare,
    foundingAuthorShare,
    bonusAuthorShare: clamp(s.bonusAuthorShare, 0, 0.5, DEFAULT_ECONOMY_CONFIG.bonusAuthorShare),
    coinPayoutTL,
    coinPayoutUSD,
    foundingPayoutTL: round4(netCoinValueTL * foundingAuthorShare),
    foundingPayoutUSD: round4(netCoinValueUSD * foundingAuthorShare),
    usdToTlRate,
    withdrawalTaxRate: clamp(s.withdrawalTaxRate, 0, 0.4, DEFAULT_ECONOMY_CONFIG.withdrawalTaxRate),
    minWithdrawTL: clamp(s.minWithdrawTL, 20, 50000, DEFAULT_ECONOMY_CONFIG.minWithdrawTL),
    minWithdrawUSD: clamp(s.minWithdrawUSD, 5, 5000, DEFAULT_ECONOMY_CONFIG.minWithdrawUSD),
    maxWithdrawTL: clamp(s.maxWithdrawTL, 1000, 2000000, DEFAULT_ECONOMY_CONFIG.maxWithdrawTL),
    minChapterPrice: Math.round(clamp(s.minChapterPrice, 1, 50, DEFAULT_ECONOMY_CONFIG.minChapterPrice)),
    maxChapterPrice: Math.round(clamp(s.maxChapterPrice, 5, 1000, DEFAULT_ECONOMY_CONFIG.maxChapterPrice)),
    minWriterSubCoins: Math.round(
      clamp(s.minWriterSubCoins, 1, 50, DEFAULT_ECONOMY_CONFIG.minWriterSubCoins)
    ),
    maxWriterSubTL: clamp(s.maxWriterSubTL, 20, 2000, DEFAULT_ECONOMY_CONFIG.maxWriterSubTL),
    maxWriterSubCoins: Math.round(
      clamp(s.maxWriterSubCoins, 5, 500, DEFAULT_ECONOMY_CONFIG.maxWriterSubCoins)
    ),
    premiumMonthlyPriceTL: clamp(
      s.premiumMonthlyPriceTL,
      10,
      5000,
      DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceTL
    ),
    premiumMonthlyPriceUSD: clamp(
      s.premiumMonthlyPriceUSD,
      1,
      500,
      DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceUSD
    ),
    version: 3,
  };
}

/**
 * Computes pre-v3 locked legacy balance in TL (`legacyCoins * 1.00 TL + legacy subscriptionRevenue`).
 * Guaranteed zero retroactive inflation and zero 2× subscription double-counting.
 */
export function computeAuthorLegacyNetTL(
  stats?: Record<string, unknown> | null,
  economy: EconomyConfig = DEFAULT_ECONOMY_CONFIG
): number {
  const totalEarnedCoins = Math.max(0, Number(stats?.earnedCoins || 0));
  const v3EarnedCoins = Math.max(0, Number(stats?.v3EarnedCoins || 0));
  const legacyCoins = Math.max(0, round2(totalEarnedCoins - v3EarnedCoins));
  const legacySubNetTL = Math.max(0, Number(stats?.subscriptionRevenue || 0));
  return round2(legacyCoins * economy.legacyCoinNetTL + legacySubNetTL);
}

/**
 * Computes a writer's exact lifetime net withdrawable earnings in TL from `users/{uid}.stats`,
 * matching `functions/economy.js` (`computeAuthorTotalNetTL`) 1-to-1.
 */
export function computeAuthorTotalNetTL(
  stats?: Record<string, unknown> | null,
  economy: EconomyConfig = DEFAULT_ECONOMY_CONFIG
): number {
  const legacyNetTL = computeAuthorLegacyNetTL(stats, economy);
  const v3NetTL = Math.max(0, Number(stats?.v3NetEarnedTL || 0));
  return round2((legacyNetTL + v3NetTL) * (1 - economy.withdrawalTaxRate));
}

export function getAuthorNetPerPaidCoin(
  economy: EconomyConfig,
  isFoundingAuthor: boolean
): { tl: number; usd: number; share: number; sharePct: number } {
  const share = isFoundingAuthor ? economy.foundingAuthorShare : economy.authorShare;
  return {
    tl: isFoundingAuthor ? economy.foundingPayoutTL : economy.coinPayoutTL,
    usd: isFoundingAuthor ? economy.foundingPayoutUSD : economy.coinPayoutUSD,
    share,
    sharePct: Math.round(share * 100),
  };
}

export function getEffectiveWriterSubBounds(cfg: EconomyConfig): {
  minCoins: number;
  maxCoins: number;
  maxTL: number;
  maxUSD: number;
} {
  const minCoins = Math.max(1, Math.round(cfg.minWriterSubCoins || 5));
  const byTl =
    cfg.baseCoinPriceTL > 0
      ? Math.floor(cfg.maxWriterSubTL / cfg.baseCoinPriceTL)
      : cfg.maxWriterSubCoins;
  const maxCoins = Math.max(minCoins, Math.min(Math.round(cfg.maxWriterSubCoins || 75), byTl));
  return {
    minCoins,
    maxCoins,
    maxTL: round2(maxCoins * cfg.baseCoinPriceTL),
    maxUSD: round2(maxCoins * cfg.baseCoinPriceUSD),
  };
}

export function clampWriterSubPrice(raw: unknown, cfg: EconomyConfig = DEFAULT_ECONOMY_CONFIG): number {
  const { minCoins, maxCoins } = getEffectiveWriterSubBounds(cfg);
  const n = Number(raw);
  if (!Number.isFinite(n) || n <= 0) {
    return Math.min(maxCoins, Math.max(minCoins, 50));
  }
  return Math.min(maxCoins, Math.max(minCoins, Math.floor(n)));
}

export function parseSubscriptionBenefits(raw: unknown): string[] {
  let items: string[] = [];
  if (Array.isArray(raw)) {
    items = raw.map((x) => String(x || "").trim());
  } else if (typeof raw === "string") {
    items = raw.split(/\r?\n/).map((s) => s.trim());
  }
  return items.filter(Boolean).slice(0, 6);
}

/**
 * Withdrawal FX parity (TRY per 1 USD).
 * Because TR (3.00 ₺/coin) and Global ($0.25/coin) coin prices are decoupled,
 * payout conversion uses `cfg.usdToTlRate` directly rather than dividing coin prices.
 */
export function getEffectiveUsdRate(cfg: EconomyConfig): number {
  return clamp(cfg.usdToTlRate, 1, 500, DEFAULT_ECONOMY_CONFIG.usdToTlRate);
}

export function computeWorstCaseMarginPctTR(cfg: EconomyConfig): number {
  // Worst case on TR cheapest pack: 20% KDV + 30% Store commission
  const netStoreReceiptPerCoin = (cfg.cheapestPackageCoinTL / 1.2) * 0.7;
  const standardAuthorCashPerPaidCoin = cfg.coinPayoutTL * (1 - cfg.withdrawalTaxRate);
  if (netStoreReceiptPerCoin <= 0) return -100;
  return (
    Math.round(
      ((netStoreReceiptPerCoin - standardAuthorCashPerPaidCoin) / netStoreReceiptPerCoin) * 1000
    ) / 10
  );
}

let cachedEconomy: EconomyConfig | null = null;
let cachedAt = 0;

export async function fetchEconomyConfig(): Promise<EconomyConfig> {
  if (cachedEconomy && Date.now() - cachedAt < 5 * 60 * 1000) {
    return cachedEconomy;
  }
  try {
    const snap = await getDoc(doc(db, "app_config", "economy"));
    cachedEconomy = normalizeEconomyConfig(
      snap.exists() ? (snap.data() as Record<string, unknown>) : null
    );
    cachedAt = Date.now();
    return cachedEconomy;
  } catch {
    return cachedEconomy || DEFAULT_ECONOMY_CONFIG;
  }
}
