/**
 * Codex Coin Unit-Economics & Zero-Loss Payout Engine (Seçenek A).
 *
 * Pricing anchor:
 * - Store base price: 1 Codex Coin = 2.00 TL (TR) / $0.05 (Global)
 * - Max bulk discount: 15% on coin_1000 (1.70 TL / $0.0425 per coin)
 * - Author revenue share on paid coins: 70% exact (2-decimal, no rounding leak)
 * - Writer payout rate: 1 earnedCoin = 1.00 TL (TR) / $0.025 (Global), 0% hidden withdrawal tax
 * - Profit guarantee: Even under worst-case (coin_1000 + 20% KDV + 30% Store Fee):
 *     Net store receipt per 5 coins = 4.96 TL; Writer receives 3.50 earnedCoins = 3.50 TL -> +1.46 TL (+29% margin)
 * - Anti-arbitrage: Free/AdMob/PRO bonus coins are tracked in `bonusCoins` separately from
 *   purchased `codexCoins` and accrue `bonusAuthorShare` (default 10%, matching real AdMob yield).
 */

const DEFAULT_ECONOMY_CONFIG = Object.freeze({
  baseCoinPriceTL: 2.0,
  baseCoinPriceUSD: 0.05,
  cheapestPackageCoinTL: 1.70,
  cheapestPackageCoinUSD: 0.0425,
  authorShare: 0.70,
  bonusAuthorShare: 0.10,
  coinPayoutTL: 1.0,
  coinPayoutUSD: 0.025,
  usdToTlRate: 40.0,
  withdrawalTaxRate: 0.0,
  minWithdrawTL: 200.0,
  minWithdrawUSD: 25.0,
  maxWithdrawTL: 500000.0,
  minChapterPrice: 1,
  maxChapterPrice: 100,
  minWriterSubCoins: 5,
  maxWriterSubTL: 150.0,
  maxWriterSubCoins: 75,
  version: 2,
});

const OPTION_A_COIN_PACKAGES = [
  {
    id: "coin_50",
    amount: 50,
    coins: 50,
    bonusCoins: 0,
    price: 99.99,
    priceTL: 99.99,
    priceUSD: 2.49,
    productId: "coin_50",
    name: "50 Codex Coin",
    description: "50 adet Codex Coin (2,00 ₺ / coin)",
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
    price: 189.99,
    priceTL: 189.99,
    priceUSD: 4.79,
    productId: "coin_100",
    name: "100 Codex Coin",
    description: "100 adet Codex Coin (%5 avantajlı)",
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
    price: 899.99,
    priceTL: 899.99,
    priceUSD: 22.49,
    productId: "coin_500",
    name: "500 Codex Coin",
    description: "500 adet Codex Coin (%10 avantajlı)",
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
    price: 1699.99,
    priceTL: 1699.99,
    priceUSD: 42.49,
    productId: "coin_1000",
    name: "1000 Codex Coin",
    description: "1000 adet Codex Coin (%15 en avantajlı paket)",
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
    price: 149,
    priceTL: 149,
    priceUSD: 4.99,
    productId: "codex_premium_monthly",
    name: "Codex Premium",
    description: "Reklamsız deneyim + Aylık 45 Bonus Codex Coin + PRO Rozeti",
    type: "subscription",
    features: [
      "Reklamsız deneyim",
      "Her ay 45 Bonus Codex Coin",
      "Özel PRO rozeti",
    ],
    billingPeriod: "monthly",
    isPopular: true,
    isActive: true,
    order: 0,
  },
];

function round2(val) {
  return Math.round(Number(val || 0) * 100) / 100;
}

function clampNum(val, min, max, fallback) {
  const n = Number(val);
  if (!Number.isFinite(n)) return fallback;
  return Math.min(max, Math.max(min, n));
}

function normalizeEconomyConfig(raw) {
  const src = raw && typeof raw === "object" ? raw : {};
  const usdToTlRate = clampNum(src.usdToTlRate, 1, 500, DEFAULT_ECONOMY_CONFIG.usdToTlRate);
  const coinPayoutTL = clampNum(src.coinPayoutTL, 0.05, 50, DEFAULT_ECONOMY_CONFIG.coinPayoutTL);
  const coinPayoutUSD = clampNum(
      src.coinPayoutUSD,
      0.001,
      5,
      round2((coinPayoutTL / usdToTlRate) * 10) / 10 || DEFAULT_ECONOMY_CONFIG.coinPayoutUSD,
  );
  return {
    baseCoinPriceTL: clampNum(src.baseCoinPriceTL, 0.25, 100, DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL),
    baseCoinPriceUSD: clampNum(src.baseCoinPriceUSD, 0.01, 10, DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD),
    cheapestPackageCoinTL: clampNum(
        src.cheapestPackageCoinTL,
        0.2,
        100,
        DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinTL,
    ),
    cheapestPackageCoinUSD: clampNum(
        src.cheapestPackageCoinUSD,
        0.005,
        10,
        DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinUSD,
    ),
    authorShare: clampNum(src.authorShare, 0.1, 0.9, DEFAULT_ECONOMY_CONFIG.authorShare),
    bonusAuthorShare: clampNum(src.bonusAuthorShare, 0.0, 0.5, DEFAULT_ECONOMY_CONFIG.bonusAuthorShare),
    coinPayoutTL,
    coinPayoutUSD,
    usdToTlRate,
    withdrawalTaxRate: clampNum(src.withdrawalTaxRate, 0.0, 0.4, DEFAULT_ECONOMY_CONFIG.withdrawalTaxRate),
    minWithdrawTL: clampNum(src.minWithdrawTL, 20, 50000, DEFAULT_ECONOMY_CONFIG.minWithdrawTL),
    minWithdrawUSD: clampNum(src.minWithdrawUSD, 5, 5000, DEFAULT_ECONOMY_CONFIG.minWithdrawUSD),
    maxWithdrawTL: clampNum(src.maxWithdrawTL, 1000, 2000000, DEFAULT_ECONOMY_CONFIG.maxWithdrawTL),
    minChapterPrice: Math.round(clampNum(src.minChapterPrice, 1, 50, DEFAULT_ECONOMY_CONFIG.minChapterPrice)),
    maxChapterPrice: Math.round(clampNum(src.maxChapterPrice, 5, 1000, DEFAULT_ECONOMY_CONFIG.maxChapterPrice)),
    minWriterSubCoins: Math.round(clampNum(src.minWriterSubCoins, 1, 50, DEFAULT_ECONOMY_CONFIG.minWriterSubCoins)),
    maxWriterSubTL: clampNum(src.maxWriterSubTL, 20, 1000, DEFAULT_ECONOMY_CONFIG.maxWriterSubTL),
    maxWriterSubCoins: Math.round(clampNum(src.maxWriterSubCoins, 5, 500, DEFAULT_ECONOMY_CONFIG.maxWriterSubCoins)),
    version: 2,
  };
}

let cachedEconomy = null;
let cachedEconomyAt = 0;

/**
 * Loads live economy settings from `app_config/economy` with a 60s in-memory cache.
 * @param {FirebaseFirestore.Firestore} db Firestore instance.
 * @return {Promise<object>} Normalized economy config.
 */
async function getEconomyConfig(db) {
  const now = Date.now();
  if (cachedEconomy && now - cachedEconomyAt < 60 * 1000) {
    return cachedEconomy;
  }
  try {
    const snap = await db.collection("app_config").doc("economy").get();
    cachedEconomy = normalizeEconomyConfig(snap.exists ? snap.data() : null);
    cachedEconomyAt = now;
    return cachedEconomy;
  } catch (_) {
    return cachedEconomy || normalizeEconomyConfig(null);
  }
}

/**
 * Splits a coin spend cleanly between free `bonusCoins` (spent first) and paid `codexCoins`,
 * computing exact 2-decimal writer earnings with anti-arbitrage protection.
 *
 * @param {object} userData Reader user document data.
 * @param {number} price Total coins to spend (positive integer).
 * @param {object} economy Normalized economy config.
 * @return {object} Split breakdown and Firestore increment fields.
 */
function splitCoinSpend(userData, price, economy = DEFAULT_ECONOMY_CONFIG) {
  const paidBalance = Math.max(0, Math.floor(Number(userData?.codexCoins || 0)));
  const bonusBalance = Math.max(0, Math.floor(Number(userData?.bonusCoins || 0)));
  const totalBalance = paidBalance + bonusBalance;

  if (!Number.isInteger(price) || price <= 0 || totalBalance < price) {
    return {
      ok: false,
      paidBalance,
      bonusBalance,
      totalBalance,
      paidSpent: 0,
      bonusSpent: 0,
      netAuthorCoins: 0,
    };
  }

  // Consume free/bonus coins first, then paid coins
  const bonusSpent = Math.min(bonusBalance, price);
  const paidSpent = price - bonusSpent;
  const netAuthorCoins = round2(
      paidSpent * economy.authorShare + bonusSpent * economy.bonusAuthorShare,
  );

  return {
    ok: true,
    paidBalance,
    bonusBalance,
    totalBalance,
    paidSpent,
    bonusSpent,
    netAuthorCoins,
  };
}

/**
 * Computes a writer's lifetime net withdrawable earnings in TL from `users/{uid}.stats`.
 * @param {object} stats User stats map.
 * @param {object} economy Normalized economy config.
 * @return {number} Total net TL (2-decimal).
 */
function computeAuthorTotalNetTL(stats, economy = DEFAULT_ECONOMY_CONFIG) {
  const earnedCoins = Math.max(0, Number(stats?.earnedCoins || 0));
  const legacySubNetTL = Math.max(0, Number(stats?.subscriptionRevenue || 0));
  const coinNetTL =
    earnedCoins * economy.coinPayoutTL * (1 - economy.withdrawalTaxRate);
  return round2(coinNetTL + legacySubNetTL);
}

/**
 * Converts a USD withdrawal amount to TL using exact coin payout parity
 * (`coinPayoutTL / coinPayoutUSD`, matching `usdToTlRate = 40.0` under Seçenek A).
 */
function usdToTlParity(economy = DEFAULT_ECONOMY_CONFIG) {
  if (economy.coinPayoutUSD > 0) {
    return round2(economy.coinPayoutTL / economy.coinPayoutUSD);
  }
  return economy.usdToTlRate;
}

/**
 * Returns the effective anti-abuse writer subscription coin bounds.
 * Caps monthly writer subscription at `maxWriterSubTL` (default 150 TL -> 75 Coins at 2 TL/coin),
 * applying the exact same coin ceiling for both Turkey (TL) and global (USD) readers/writers.
 */
function getEffectiveWriterSubBounds(economy = DEFAULT_ECONOMY_CONFIG) {
  const minCoins = Math.max(1, Math.round(Number(economy.minWriterSubCoins || 5)));
  const maxByTL = economy.baseCoinPriceTL > 0
    ? Math.floor(economy.maxWriterSubTL / economy.baseCoinPriceTL)
    : DEFAULT_ECONOMY_CONFIG.maxWriterSubCoins;
  const configuredMax = Math.round(Number(economy.maxWriterSubCoins || 75));
  const maxCoins = Math.max(minCoins, Math.min(configuredMax, maxByTL));
  return {
    minCoins,
    maxCoins,
    maxTL: round2(maxCoins * economy.baseCoinPriceTL),
    maxUSD: round2(maxCoins * economy.baseCoinPriceUSD),
  };
}

/**
 * Resolves a writer's authoritative monthly subscription price in Codex Coins,
 * always clamped within anti-abuse bounds (`minCoins..maxCoins`).
 */
function resolveWriterSubCoinPrice(writerData, economy = DEFAULT_ECONOMY_CONFIG) {
  const {minCoins, maxCoins} = getEffectiveWriterSubBounds(economy);
  const raw = Number(
      writerData?.subscriptionPriceCoins ?? writerData?.subscriptionPrice ?? 50,
  );
  if (!Number.isFinite(raw) || raw <= 0) {
    return Math.min(maxCoins, Math.max(minCoins, 50));
  }
  return Math.min(maxCoins, Math.max(minCoins, Math.floor(raw)));
}

/**
 * Normalizes writer subscription benefits whether provided as an array or a newline-separated string.
 */
function normalizeSubscriptionBenefits(raw) {
  let items = [];
  if (Array.isArray(raw)) {
    items = raw.map((x) => String(x || "").trim());
  } else if (typeof raw === "string") {
    items = raw.split(/\r?\n/).map((s) => s.trim());
  }
  const seen = new Set();
  const clean = [];
  for (const item of items) {
    const trimmed = item.replace(/\s+/g, " ").trim().slice(0, 140);
    if (!trimmed) continue;
    const key = trimmed.toLowerCase();
    if (seen.has(key)) continue;
    seen.add(key);
    clean.push(trimmed);
    if (clean.length >= 6) break;
  }
  return clean;
}

module.exports = {
  DEFAULT_ECONOMY_CONFIG,
  OPTION_A_COIN_PACKAGES,
  round2,
  normalizeEconomyConfig,
  getEconomyConfig,
  splitCoinSpend,
  computeAuthorTotalNetTL,
  usdToTlParity,
  getEffectiveWriterSubBounds,
  resolveWriterSubCoinPrice,
  normalizeSubscriptionBenefits,
};
