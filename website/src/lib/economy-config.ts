import { doc, getDoc } from "firebase/firestore";
import { db } from "./firebase-client";

export interface EconomyConfig {
  baseCoinPriceTL: number;
  baseCoinPriceUSD: number;
  cheapestPackageCoinTL: number;
  cheapestPackageCoinUSD: number;
  authorShare: number;
  bonusAuthorShare: number;
  coinPayoutTL: number;
  coinPayoutUSD: number;
  usdToTlRate: number;
  withdrawalTaxRate: number;
  minWithdrawTL: number;
  minWithdrawUSD: number;
  minChapterPrice: number;
  maxChapterPrice: number;
  minWriterSubCoins: number;
  maxWriterSubTL: number;
  maxWriterSubCoins: number;
}

export const DEFAULT_ECONOMY_CONFIG: EconomyConfig = {
  baseCoinPriceTL: 2.0,
  baseCoinPriceUSD: 0.05,
  cheapestPackageCoinTL: 1.7,
  cheapestPackageCoinUSD: 0.0425,
  authorShare: 0.7,
  bonusAuthorShare: 0.1,
  coinPayoutTL: 1.0,
  coinPayoutUSD: 0.025,
  usdToTlRate: 40.0,
  withdrawalTaxRate: 0.0,
  minWithdrawTL: 200.0,
  minWithdrawUSD: 25.0,
  minChapterPrice: 1,
  maxChapterPrice: 100,
  minWriterSubCoins: 5,
  maxWriterSubTL: 150.0,
  maxWriterSubCoins: 75,
};

function clamp(val: unknown, min: number, max: number, fallback: number): number {
  const n = Number(val);
  if (!Number.isFinite(n)) return fallback;
  return Math.min(max, Math.max(min, n));
}

export function normalizeEconomyConfig(raw?: Record<string, unknown> | null): EconomyConfig {
  const s = raw || {};
  return {
    baseCoinPriceTL: clamp(s.baseCoinPriceTL, 0.25, 100, DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL),
    baseCoinPriceUSD: clamp(s.baseCoinPriceUSD, 0.01, 10, DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD),
    cheapestPackageCoinTL: clamp(
      s.cheapestPackageCoinTL,
      0.2,
      100,
      DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinTL
    ),
    cheapestPackageCoinUSD: clamp(
      s.cheapestPackageCoinUSD,
      0.005,
      10,
      DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinUSD
    ),
    authorShare: clamp(s.authorShare, 0.1, 0.9, DEFAULT_ECONOMY_CONFIG.authorShare),
    bonusAuthorShare: clamp(s.bonusAuthorShare, 0, 0.5, DEFAULT_ECONOMY_CONFIG.bonusAuthorShare),
    coinPayoutTL: clamp(s.coinPayoutTL, 0.05, 50, DEFAULT_ECONOMY_CONFIG.coinPayoutTL),
    coinPayoutUSD: clamp(s.coinPayoutUSD, 0.001, 5, DEFAULT_ECONOMY_CONFIG.coinPayoutUSD),
    usdToTlRate: clamp(s.usdToTlRate, 1, 500, DEFAULT_ECONOMY_CONFIG.usdToTlRate),
    withdrawalTaxRate: clamp(s.withdrawalTaxRate, 0, 0.4, DEFAULT_ECONOMY_CONFIG.withdrawalTaxRate),
    minWithdrawTL: clamp(s.minWithdrawTL, 20, 50000, DEFAULT_ECONOMY_CONFIG.minWithdrawTL),
    minWithdrawUSD: clamp(s.minWithdrawUSD, 5, 5000, DEFAULT_ECONOMY_CONFIG.minWithdrawUSD),
    minChapterPrice: Math.round(clamp(s.minChapterPrice, 1, 50, DEFAULT_ECONOMY_CONFIG.minChapterPrice)),
    maxChapterPrice: Math.round(clamp(s.maxChapterPrice, 5, 1000, DEFAULT_ECONOMY_CONFIG.maxChapterPrice)),
    minWriterSubCoins: Math.round(clamp(s.minWriterSubCoins, 1, 50, DEFAULT_ECONOMY_CONFIG.minWriterSubCoins)),
    maxWriterSubTL: clamp(s.maxWriterSubTL, 20, 1000, DEFAULT_ECONOMY_CONFIG.maxWriterSubTL),
    maxWriterSubCoins: Math.round(clamp(s.maxWriterSubCoins, 5, 500, DEFAULT_ECONOMY_CONFIG.maxWriterSubCoins)),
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
    maxTL: Math.round(maxCoins * cfg.baseCoinPriceTL * 100) / 100,
    maxUSD: Math.round(maxCoins * cfg.baseCoinPriceUSD * 100) / 100,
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

export function getEffectiveUsdRate(cfg: EconomyConfig): number {
  return cfg.coinPayoutUSD > 0 ? cfg.coinPayoutTL / cfg.coinPayoutUSD : cfg.usdToTlRate;
}

export function computeWorstCaseMarginPctTR(cfg: EconomyConfig): number {
  const netStoreReceiptPerCoin = (cfg.cheapestPackageCoinTL / 1.2) * 0.7; // 20% KDV + 30% store fee
  const authorCashPerPaidCoin =
    cfg.authorShare * cfg.coinPayoutTL * (1 - cfg.withdrawalTaxRate);
  if (netStoreReceiptPerCoin <= 0) return -100;
  return Math.round(((netStoreReceiptPerCoin - authorCashPerPaidCoin) / netStoreReceiptPerCoin) * 1000) / 10;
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
