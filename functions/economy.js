/**
 * Codex Dual-Region Coin Unit-Economics & Zero-Loss Author Ledger Engine (v3).
 *
 * Pricing anchors (decoupled TR vs Global USD):
 * - Turkey (TR):    1 Codex Coin = 3.00 TL (packages: 149.99 / 284.99 / 1349.99 / 2549.99 TL; Premium: 219.99 TL/mo)
 * - Global (USD):   1 Codex Coin = $0.25   (packages: $12.49 / $23.99 / $112.49 / $209.99;   Premium: $14.99/mo)
 *
 * Zero-Loss & Zero-Arbitrage Guarantees:
 * - `buyCoins` tags purchased coins by verified store receipt origin into `trPaidCoins` vs `usdPaidCoins`
 *   (untagged pre-v3 balances default to legacy `1.00 TL` net value -> zero retroactive inflation).
 * - Post-KDV/VAT & Apple/Google Store Commission net pool per paid coin:
 *     - TR Pool:     1.75 TL  (safe even on 15% off coin_1000: 2.55 TL -> 2.125 ex-KDV -> 1.806 TL net >= 1.75 TL)
 *     - Global Pool: $0.145   (safe even on 15% off coin_1000 + EU 20% VAT + 15% Store: $0.149 net >= $0.145)
 * - Author revenue share applied on top of post-store/tax net pool:
 *     - Founding Author (First 100 Verified): 100% of post-store/tax net (0% Codex platform fee!)
 *     - Standard Author:                      70% of post-store/tax net (30% Codex platform fee)
 *     - Free/AdMob/PRO bonusCoins:            10% for all authors (prevents ad-bot arbitrage)
 * - Every v3 sale locks its exact TL & USD net value into `stats.v3NetEarnedTL` & `stats.v3EarnedCoins`,
 *   so historical balances NEVER inflate when prices change and TRY/USD arbitrage is mathematically impossible.
 */

const DEFAULT_ECONOMY_CONFIG = Object.freeze({
  baseCoinPriceTL: 3.0,
  baseCoinPriceUSD: 0.25,
  cheapestPackageCoinTL: 2.55,
  cheapestPackageCoinUSD: 0.21,
  netCoinValueTL: 1.75,
  netCoinValueUSD: 0.145,
  legacyCoinNetTL: 1.0,
  authorShare: 0.70,
  foundingAuthorShare: 1.0,
  bonusAuthorShare: 0.10,
  coinPayoutTL: 1.225, // Standard TR net per paid coin (1.75 * 0.70)
  coinPayoutUSD: 0.1015, // Standard Global net per paid coin (0.145 * 0.70)
  foundingPayoutTL: 1.75, // Founding TR net per paid coin (1.75 * 1.00)
  foundingPayoutUSD: 0.145, // Founding Global net per paid coin (0.145 * 1.00)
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
});

const OPTION_A_COIN_PACKAGES = [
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
    description: "50 Codex Coin (3,00 ₺ / $0.25)",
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
    description: "100 Codex Coin (%5 avantajlı)",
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
    description: "500 Codex Coin (%10 avantajlı)",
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
    description: "1000 Codex Coin (%15 en avantajlı paket)",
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

function round4(val) {
  return Math.round(Number(val || 0) * 10000) / 10000;
}

function clampNum(val, min, max, fallback) {
  const n = Number(val);
  if (!Number.isFinite(n)) return fallback;
  return Math.min(max, Math.max(min, n));
}

function normalizeEconomyConfig(raw) {
  const src = raw && typeof raw === "object" ? raw : {};
  // If remote Firestore doc is still an older v1/v2 doc, enforce v3 defaults for new dual-region fields
  const isV3 = Number(src.version || 0) >= 3;
  const srcV3 = isV3 ? src : {};

  const usdToTlRate = clampNum(srcV3.usdToTlRate, 1, 500, DEFAULT_ECONOMY_CONFIG.usdToTlRate);
  const netCoinValueTL = clampNum(srcV3.netCoinValueTL, 0.2, 50, DEFAULT_ECONOMY_CONFIG.netCoinValueTL);
  const netCoinValueUSD = clampNum(srcV3.netCoinValueUSD, 0.01, 5, DEFAULT_ECONOMY_CONFIG.netCoinValueUSD);
  const authorShare = clampNum(srcV3.authorShare, 0.1, 0.95, DEFAULT_ECONOMY_CONFIG.authorShare);
  const foundingAuthorShare = clampNum(
      srcV3.foundingAuthorShare,
      0.7,
      1.0,
      DEFAULT_ECONOMY_CONFIG.foundingAuthorShare,
  );
  const coinPayoutTL = round4(netCoinValueTL * authorShare);
  const coinPayoutUSD = round4(netCoinValueUSD * authorShare);

  return {
    baseCoinPriceTL: clampNum(srcV3.baseCoinPriceTL, 0.5, 100, DEFAULT_ECONOMY_CONFIG.baseCoinPriceTL),
    baseCoinPriceUSD: clampNum(srcV3.baseCoinPriceUSD, 0.05, 10, DEFAULT_ECONOMY_CONFIG.baseCoinPriceUSD),
    cheapestPackageCoinTL: clampNum(
        srcV3.cheapestPackageCoinTL,
        0.4,
        100,
        DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinTL,
    ),
    cheapestPackageCoinUSD: clampNum(
        srcV3.cheapestPackageCoinUSD,
        0.04,
        10,
        DEFAULT_ECONOMY_CONFIG.cheapestPackageCoinUSD,
    ),
    netCoinValueTL,
    netCoinValueUSD,
    legacyCoinNetTL: clampNum(srcV3.legacyCoinNetTL, 0.1, 10, DEFAULT_ECONOMY_CONFIG.legacyCoinNetTL),
    authorShare,
    foundingAuthorShare,
    bonusAuthorShare: clampNum(srcV3.bonusAuthorShare, 0.0, 0.5, DEFAULT_ECONOMY_CONFIG.bonusAuthorShare),
    coinPayoutTL,
    coinPayoutUSD,
    foundingPayoutTL: round4(netCoinValueTL * foundingAuthorShare),
    foundingPayoutUSD: round4(netCoinValueUSD * foundingAuthorShare),
    usdToTlRate,
    withdrawalTaxRate: clampNum(srcV3.withdrawalTaxRate, 0.0, 0.4, DEFAULT_ECONOMY_CONFIG.withdrawalTaxRate),
    minWithdrawTL: clampNum(srcV3.minWithdrawTL, 20, 50000, DEFAULT_ECONOMY_CONFIG.minWithdrawTL),
    minWithdrawUSD: clampNum(srcV3.minWithdrawUSD, 5, 5000, DEFAULT_ECONOMY_CONFIG.minWithdrawUSD),
    maxWithdrawTL: clampNum(srcV3.maxWithdrawTL, 1000, 2000000, DEFAULT_ECONOMY_CONFIG.maxWithdrawTL),
    minChapterPrice: Math.round(clampNum(srcV3.minChapterPrice, 1, 50, DEFAULT_ECONOMY_CONFIG.minChapterPrice)),
    maxChapterPrice: Math.round(clampNum(srcV3.maxChapterPrice, 5, 1000, DEFAULT_ECONOMY_CONFIG.maxChapterPrice)),
    minWriterSubCoins: Math.round(clampNum(srcV3.minWriterSubCoins, 1, 50, DEFAULT_ECONOMY_CONFIG.minWriterSubCoins)),
    maxWriterSubTL: clampNum(srcV3.maxWriterSubTL, 20, 2000, DEFAULT_ECONOMY_CONFIG.maxWriterSubTL),
    maxWriterSubCoins: Math.round(clampNum(srcV3.maxWriterSubCoins, 5, 500, DEFAULT_ECONOMY_CONFIG.maxWriterSubCoins)),
    premiumMonthlyPriceTL: clampNum(
        srcV3.premiumMonthlyPriceTL,
        10,
        5000,
        DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceTL,
    ),
    premiumMonthlyPriceUSD: clampNum(
        srcV3.premiumMonthlyPriceUSD,
        1,
        500,
        DEFAULT_ECONOMY_CONFIG.premiumMonthlyPriceUSD,
    ),
    version: 3,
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
 * Splits a coin spend cleanly between free `bonusCoins` (spent first) and origin-tagged
 * paid coins (`legacy -> trPaidCoins -> usdPaidCoins`), computing exact locked TL/USD
 * writer payouts with Founding Author 0% Codex platform fee and zero cross-border arbitrage.
 *
 * @param {object} userData Reader user document data.
 * @param {number} price Total coins to spend (positive integer).
 * @param {object} economy Normalized economy config.
 * @param {object} [options] Optional `{ isFoundingAuthor?: boolean }`.
 * @return {object} Split breakdown and locked payout amounts.
 */
function splitCoinSpend(userData, price, economy = DEFAULT_ECONOMY_CONFIG, options = {}) {
  const isFoundingAuthor = options?.isFoundingAuthor === true;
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
      trPaidSpent: 0,
      usdPaidSpent: 0,
      legacyPaidSpent: 0,
      netAuthorCoins: 0,
      paidPoolTL: 0,
      earnedNetTL: 0,
      earnedNetUSD: 0,
      trEarnedNetTL: 0,
      usdEarnedNetTL: 0,
      platformFeeTL: 0,
      platformFeeSavedTL: 0,
      platformFeePct: isFoundingAuthor ? 0 : Math.round((1 - economy.authorShare) * 100),
      authorShareApplied: isFoundingAuthor ? economy.foundingAuthorShare : economy.authorShare,
      isFoundingAuthor,
      coinOrigin: "none",
    };
  }

  // Clamp origin buckets safely inside `codexCoins`
  const trBucket = Math.min(paidBalance, Math.max(0, Math.floor(Number(userData?.trPaidCoins || 0))));
  const usdBucket = Math.min(
      Math.max(0, paidBalance - trBucket),
      Math.max(0, Math.floor(Number(userData?.usdPaidCoins || 0))),
  );
  const legacyBucket = Math.max(0, paidBalance - trBucket - usdBucket);

  // 1. Spend free/bonus coins first
  const bonusSpent = Math.min(bonusBalance, price);
  let remainingPaid = price - bonusSpent;
  const paidSpent = remainingPaid;

  // 2. FIFO paid consumption: legacy (old 2 TL era) -> TR (3 TL) -> Global USD ($0.25)
  const legacyPaidSpent = Math.min(legacyBucket, remainingPaid);
  remainingPaid -= legacyPaidSpent;
  const trPaidSpent = Math.min(trBucket, remainingPaid);
  remainingPaid -= trPaidSpent;
  const usdPaidSpent = Math.min(usdBucket, remainingPaid);

  const share = isFoundingAuthor ? economy.foundingAuthorShare : economy.authorShare;
  const fx = economy.usdToTlRate || DEFAULT_ECONOMY_CONFIG.usdToTlRate;

  // Post-KDV/VAT & Apple/Google Store net pool in TL
  const trPoolTL = trPaidSpent * economy.netCoinValueTL;
  const legacyPoolTL = legacyPaidSpent * economy.legacyCoinNetTL;
  const usdPoolTL = usdPaidSpent * economy.netCoinValueUSD * fx;
  const paidPoolTL = round2(trPoolTL + legacyPoolTL + usdPoolTL);

  // Bonus coin earning (AdMob/PRO yield cap — protects against ad-bot arbitrage)
  const bonusNetTL = round2(bonusSpent * economy.netCoinValueTL * economy.bonusAuthorShare);

  const trEarnedNetTL = round2((trPoolTL + legacyPoolTL) * share + bonusNetTL);
  const usdEarnedNetTL = round2(usdPoolTL * share);
  const earnedNetTL = round2(trEarnedNetTL + usdEarnedNetTL);
  const earnedNetUSD = round2(earnedNetTL / fx);

  const platformFeeTL = round2(paidPoolTL * Math.max(0, 1 - share));
  const platformFeeSavedTL = isFoundingAuthor
    ? round2(paidPoolTL * Math.max(0, 1 - economy.authorShare))
    : 0;
  const platformFeePct = Math.round(Math.max(0, 1 - share) * 100);

  const netAuthorCoins = round2(paidSpent * share + bonusSpent * economy.bonusAuthorShare);

  let coinOrigin = "bonus";
  if (paidSpent > 0) {
    if (usdPaidSpent > 0 && trPaidSpent === 0 && legacyPaidSpent === 0) {
      coinOrigin = "usd";
    } else if (usdPaidSpent > 0) {
      coinOrigin = "mixed";
    } else {
      coinOrigin = "tr";
    }
  }

  return {
    ok: true,
    paidBalance,
    bonusBalance,
    totalBalance,
    paidSpent,
    bonusSpent,
    trPaidSpent,
    usdPaidSpent,
    legacyPaidSpent,
    netAuthorCoins,
    paidPoolTL,
    earnedNetTL,
    earnedNetUSD,
    trEarnedNetTL,
    usdEarnedNetTL,
    platformFeeTL,
    platformFeeSavedTL,
    platformFeePct,
    authorShareApplied: share,
    isFoundingAuthor,
    coinOrigin,
  };
}

/**
 * Builds Firestore update fields to deduct spent coins from a reader's document
 * (keeping `codexCoins`, `trPaidCoins`, `usdPaidCoins`, and `bonusCoins` in exact sync).
 */
function buildReaderSpendUpdates(admin, spend, extraFields = {}) {
  const updates = { ...extraFields };
  if (spend.paidSpent > 0) {
    updates.codexCoins = admin.firestore.FieldValue.increment(-spend.paidSpent);
  }
  if (spend.trPaidSpent > 0) {
    updates.trPaidCoins = admin.firestore.FieldValue.increment(-spend.trPaidSpent);
  }
  if (spend.usdPaidSpent > 0) {
    updates.usdPaidCoins = admin.firestore.FieldValue.increment(-spend.usdPaidSpent);
  }
  if (spend.bonusSpent > 0) {
    updates.bonusCoins = admin.firestore.FieldValue.increment(-spend.bonusSpent);
  }
  return updates;
}

/**
 * Builds Firestore dotted update fields for `users/{authorId}` on a v3 earning event.
 * Supports primary author (`ratio = 1 - coPct/100`) and co-author (`ratio = pct/100`) splits.
 *
 * @param {object} admin firebase-admin namespace.
 * @param {object} spend Output of `splitCoinSpend`.
 * @param {"sales"|"subscription"|"tip"|"co_author"} category Lifetime breakdown category.
 * @param {number} [ratio=1] Split ratio in (0, 1].
 * @param {object} [extraFields={}] Additional dotted fields (e.g. `stats.total_sales`).
 * @return {object} Dotted Firestore update map.
 */
function buildAuthorEarningUpdates(admin, spend, category = "sales", ratio = 1, extraFields = {}) {
  const inc = (v) => admin.firestore.FieldValue.increment(v);
  const netCoins = round2(spend.netAuthorCoins * ratio);
  const netTL = round2(spend.earnedNetTL * ratio);
  const netUSD = round2(spend.earnedNetUSD * ratio);
  const grossPoolTL = round2(spend.paidPoolTL * ratio);
  const feeTL = round2(spend.platformFeeTL * ratio);
  const savedTL = round2(spend.platformFeeSavedTL * ratio);
  const trNetTL = round2(spend.trEarnedNetTL * ratio);
  const usdNetTL = round2(spend.usdEarnedNetTL * ratio);

  const updates = { ...extraFields };
  if (netCoins > 0) {
    updates["stats.earnedCoins"] = inc(netCoins);
    updates["stats.v3EarnedCoins"] = inc(netCoins);
  }
  if (netTL > 0) {
    updates["stats.v3NetEarnedTL"] = inc(netTL);
  }
  if (netUSD > 0) {
    updates["stats.v3NetEarnedUSD"] = inc(netUSD);
  }
  if (grossPoolTL > 0) {
    updates["stats.v3GrossPoolTL"] = inc(grossPoolTL);
  }
  if (feeTL > 0) {
    updates["stats.v3PlatformFeeTL"] = inc(feeTL);
  }
  if (savedTL > 0) {
    updates["stats.v3PlatformFeeSavedTL"] = inc(savedTL);
  }
  if (trNetTL > 0) {
    updates["stats.v3TrNetTL"] = inc(trNetTL);
  }
  if (usdNetTL > 0) {
    updates["stats.v3UsdNetTL"] = inc(usdNetTL);
  }

  if (netTL > 0) {
    if (category === "subscription") {
      updates["stats.v3SubsNetTL"] = inc(netTL);
    } else if (category === "tip") {
      updates["stats.v3TipsNetTL"] = inc(netTL);
    } else if (category === "co_author") {
      updates["stats.v3CoAuthorNetTL"] = inc(netTL);
    } else {
      updates["stats.v3SalesNetTL"] = inc(netTL);
    }
  }
  return updates;
}

/**
 * Builds a nested `{ stats: ... }` object for `transaction.set(ref, ..., { merge: true })`
 * (used for co-authors whose `users/{coUid}` doc may be merged).
 */
function buildAuthorEarningMergeObject(admin, spend, category = "co_author", ratio = 1) {
  const flat = buildAuthorEarningUpdates(admin, spend, category, ratio);
  const stats = {};
  for (const [k, v] of Object.entries(flat)) {
    if (k.startsWith("stats.")) {
      stats[k.slice("stats.".length)] = v;
    }
  }
  return { stats };
}

/**
 * Computes a writer's exact lifetime net withdrawable earnings in TL from `users/{uid}.stats`.
 *
 * Zero-inflation invariant:
 * - Any coins earned BEFORE v3 (`earnedCoins - v3EarnedCoins`) remain permanently valued at
 *   `legacyCoinNetTL` (`1.00 TL`), plus any legacy `subscriptionRevenue`.
 * - Every v3 coin earned is permanently valued at its locked transaction-time `v3NetEarnedTL`.
 *
 * @param {object} stats User stats map.
 * @param {object} economy Normalized economy config.
 * @return {number} Total net TL (2-decimal).
 */
function computeAuthorTotalNetTL(stats, economy = DEFAULT_ECONOMY_CONFIG) {
  const totalEarnedCoins = Math.max(0, Number(stats?.earnedCoins || 0));
  const v3EarnedCoins = Math.max(0, Number(stats?.v3EarnedCoins || 0));
  const legacyCoins = Math.max(0, round2(totalEarnedCoins - v3EarnedCoins));
  const legacySubNetTL = Math.max(0, Number(stats?.subscriptionRevenue || 0));
  const legacyNetTL = round2(legacyCoins * economy.legacyCoinNetTL + legacySubNetTL);
  const v3NetTL = Math.max(0, Number(stats?.v3NetEarnedTL || 0));
  return round2((legacyNetTL + v3NetTL) * (1 - economy.withdrawalTaxRate));
}

/**
 * Returns the FX rate used when converting locked TRY ledger earnings to USD payout requests.
 * NOTE: Because TR (3 TL/coin) and Global ($0.25/coin) coin prices are decoupled, withdrawal FX
 * MUST use `economy.usdToTlRate` directly rather than dividing coin prices.
 */
function usdToTlParity(economy = DEFAULT_ECONOMY_CONFIG) {
  return clampNum(economy?.usdToTlRate, 1, 500, DEFAULT_ECONOMY_CONFIG.usdToTlRate);
}

/**
 * Returns the effective anti-abuse writer subscription coin bounds.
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
  const { minCoins, maxCoins } = getEffectiveWriterSubBounds(economy);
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
  round4,
  normalizeEconomyConfig,
  getEconomyConfig,
  splitCoinSpend,
  buildReaderSpendUpdates,
  buildAuthorEarningUpdates,
  buildAuthorEarningMergeObject,
  computeAuthorTotalNetTL,
  usdToTlParity,
  getEffectiveWriterSubBounds,
  resolveWriterSubCoinPrice,
  normalizeSubscriptionBenefits,
};
