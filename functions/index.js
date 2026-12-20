const { onCall, onRequest, HttpsError } = require("firebase-functions/v2/https");
const {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten,
} = require("firebase-functions/v2/firestore");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const { setGlobalOptions } = require("firebase-functions/v2");
const admin = require("firebase-admin");
const crypto = require("crypto");
const {
  normalizeLang: normalizeSmartLang,
  getUserLocalHour,
  isWithinPrimeWindow,
  buildSmartNotificationForUser,
} = require("./smart_notifications");
const {
  normalizeNotifLang,
  extractUserLang,
  getNotifText,
} = require("./notification_i18n");
const {
  extractStoryTaxonomy,
  buildExploreTaxonomyIndex,
} = require("./discovery_taxonomy");
const {
  checkUsernameAvailabilityLogic,
  claimUsernameTransaction,
  releaseUsernamesForUid,
  backfillUsernameRegistryLogic,
} = require("./username_registry");
const {
  SITE_ORIGIN,
  buildStoryCanonicalUrl,
  submitUrlsToIndexNow,
} = require("./indexnow");
const {
  createAdminRbacSupportModule,
} = require("./admin_rbac_support");
const {
  createEcosystemStudioModule,
  recordStoryRevenueInTransaction,
} = require("./ecosystem_studio");
const {
  DEFAULT_ECONOMY_CONFIG,
  OPTION_A_COIN_PACKAGES,
  round2,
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
} = require("./economy");
const {
  createFoundingAuthorModule,
} = require("./founding_author");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

// Live `(default)` Firestore database is in `nam5` (matches `us-central1`).
setGlobalOptions({ region: "us-central1" });

const AUTHOR_REVENUE_SHARE = 0.70;
const ANDROID_PACKAGE_NAME = "com.codex.story.official";
const APPLE_BUNDLE_ID = "com.codex.story.official";
const APPLE_ROOT_CA_G3_SHA256 =
  "63343abfb89a6a03ebb57e9b3f5fa7be7c4f5c756f3017b3a8c488c3653e9179";
const APPLE_VERIFY_RECEIPT_PROD = "https://buy.itunes.apple.com/verifyReceipt";
const APPLE_VERIFY_RECEIPT_SANDBOX =
  "https://sandbox.itunes.apple.com/verifyReceipt";
const GOOGLE_OAUTH_TOKEN_URL = "https://oauth2.googleapis.com/token";
const ANDROID_PUBLISHER_SCOPE =
  "https://www.googleapis.com/auth/androidpublisher";
const ADMOB_SSV_KEYS_URL =
  "https://www.gstatic.com/admob/reward/verifier-keys.json";
const MAX_DAILY_AD_COINS = 10;
const AD_REWARD_COOLDOWN_MS = 60 * 1000;

const COIN_AMOUNTS = {
  coin_50: 50,
  coin_100: 100,
  coin_500: 500,
  coin_1000: 1000,
};

/**
 * Ensures the request is authenticated and optionally App Check verified.
 * @param {object} request Firebase callable request.
 * @return {string} Authenticated user UID.
 */
function verifyUser(request) {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "Giriş yapmalısınız.");
  }
  if (process.env.REQUIRE_APP_CHECK === "true" && !request.app) {
    throw new HttpsError(
      "failed-precondition",
      "Uygulama bütünlük doğrulaması (App Check) başarısız.",
    );
  }
  return request.auth.uid;
}

/**
 * Verifies administrator privileges via custom claims or user doc fallback.
 * @param {object} request Firebase callable request.
 * @return {Promise<string>} Admin UID.
 */
async function requireAdmin(request) {
  const uid = verifyUser(request);
  const token = request.auth.token || {};
  if (token.admin === true || token.role === "admin") return uid;

  const userDoc = await db.collection("users").doc(uid).get();
  const userData = userDoc.data() || {};
  if (userData.role === "admin" || userData.isAdmin === true) return uid;
  throw new HttpsError(
    "permission-denied",
    "Bu işlem için yönetici yetkisi gerekir.",
  );
}

/**
 * Checks if a user is story author or co-author.
 * @param {object} story Story document data.
 * @param {string} uid User ID.
 * @return {boolean} Whether user owns or co-authors the story.
 */
function isAuthorOrCoauthor(story, uid) {
  if (!story || !uid) return false;
  if (story.authorId === uid) return true;
  return Array.isArray(story.coAuthorIds) && story.coAuthorIds.includes(uid);
}

/**
 * Checks whether a user document has an active non-expired Codex Premium pass.
 * @param {object} userData Firestore user document data.
 * @return {boolean} Active premium status.
 */
function hasActivePremium(userData) {
  if (!userData || userData.isPremium !== true) return false;
  const rawExp = userData.premiumExpiryDate;
  if (!rawExp) return true;
  const expMs = typeof rawExp.toMillis === "function" ?
    rawExp.toMillis() :
    Date.parse(String(rawExp));
  return Number.isFinite(expMs) ? expMs > Date.now() : true;
}

/**
 * Extracts public badge, subscription, and profile metadata for user_stats mirror.
 * @param {object} data User document data.
 * @return {object} Public mirror fields.
 */
function buildPublicStatsMirror(data) {
  const joinIndexNum = Number(data.joinIndex || 0) || 0;
  const isFounder = data.isFounder === true ||
    (joinIndexNum > 0 && joinIndexNum <= 1000);
  const rawSubPrice = Number(data.subscriptionPriceCoins ?? data.subscriptionPrice ?? 0) || 0;
  const subPrice = rawSubPrice > 0
    ? resolveWriterSubCoinPrice(data, DEFAULT_ECONOMY_CONFIG)
    : 0;
  const subBenefits = normalizeSubscriptionBenefits(
    data.subscriptionBenefits ?? data.subscriptionBenefitsText,
  );
  const rawName = data.name ? String(data.name).trim() : "";
  const rawUsername = data.username ? String(data.username).trim().replace(/^@+/, "") : "";
  const trLower = (val) =>
    val.replace(/İ/g, "i").replace(/I/g, "ı").toLowerCase().replace(/\u0307/g, "");
  return {
    ...(rawName ? { name: rawName, name_lowercase: trLower(rawName) } : {}),
    ...(rawUsername ? { username: rawUsername, username_lowercase: trLower(rawUsername) } : {}),
    ...(data.profilePic != null ? { profilePic: String(data.profilePic || "") } : {}),
    ...(data.coverPic != null ? { coverPic: String(data.coverPic || "") } : {}),
    ...(data.bio != null ? { bio: String(data.bio || "") } : {}),
    ...(data.title != null ? { title: String(data.title || "") } : {}),
    isVerified: data.isVerified === true,
    isFounder,
    isPremium: hasActivePremium(data),
    ...(data.premiumExpiryDate !== undefined ? { premiumExpiryDate: data.premiumExpiryDate } : {}),
    isSubscribedAuthor: data.isSubscribedAuthor === true,
    ...(subPrice > 0 ? { subscriptionPrice: subPrice, subscriptionPriceCoins: subPrice } : {}),
    ...(subBenefits.length > 0 ? {
      subscriptionBenefits: subBenefits,
      subscriptionBenefitsText: subBenefits.join("\n"),
    } : {}),
    ...(joinIndexNum > 0 ? { joinIndex: joinIndexNum } : {}),
    ...(typeof data.followerCount === "number" ? { followerCount: data.followerCount, followers: data.followerCount } : {}),
  };
}

/**
 * Synchronizes Firebase Auth custom claims when admin flags change.
 */
exports.syncAdminClaims = onDocumentWritten(
  "users/{userId}",
  async (event) => {
    const userId = event.params.userId;
    const afterSnap = event.data?.after;
    const beforeSnap = event.data?.before;
    const afterData = afterSnap?.exists ? afterSnap.data() : null;
    const beforeData = beforeSnap?.exists ? beforeSnap.data() : null;

    try {
      await rbacSupport.syncStaffClaimsForUser(userId, beforeData, afterData);
    } catch (err) {
      console.error("syncAdminClaims error:", err);
    }
    return null;
  },
);

exports.allocateJoinIndex = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);
  const counterRef = db.collection("app_config").doc("counters");

  const [preUserDoc, preCounterDoc] = await Promise.all([
    userRef.get(),
    counterRef.get(),
  ]);
  const preExistingIndex = preUserDoc.data()?.joinIndex;
  if (Number.isInteger(preExistingIndex) && preExistingIndex > 0) {
    return { joinIndex: preExistingIndex };
  }

  let fallbackCount = 1000;
  if (!Number.isInteger(preCounterDoc.data()?.totalUsers)) {
    const userCount = await db.collection("users").count().get();
    fallbackCount = userCount.data().count || 1000;
  }

  return db.runTransaction(async (transaction) => {
    const [userDoc, counterDoc] = await Promise.all([
      transaction.get(userRef),
      transaction.get(counterRef),
    ]);
    const existingIndex = userDoc.data()?.joinIndex;
    if (Number.isInteger(existingIndex) && existingIndex > 0) {
      return { joinIndex: existingIndex };
    }
    const current = Number.isInteger(counterDoc.data()?.totalUsers) ?
      counterDoc.data().totalUsers : fallbackCount;
    const joinIndex = current + 1;
    transaction.set(counterRef, {
      totalUsers: joinIndex,
      lastUpdated: admin.firestore.FieldValue.serverTimestamp(),
    }, { merge: true });
    const isFounder = joinIndex <= 1000;
    transaction.set(userRef, {
      joinIndex: joinIndex,
      isFounder: isFounder,
    }, { merge: true });
    transaction.set(db.collection("user_stats").doc(uid), {
      joinIndex: joinIndex,
      isFounder: isFounder,
    }, { merge: true });
    return { joinIndex: joinIndex, isFounder: isFounder };
  });
});

exports.migratePrivateProfileData = onCall(async (request) => {
  await requireAdmin(request);
  const batchLimit = Number.isInteger(request.data?.limit) ?
    Math.min(200, Math.max(1, request.data.limit)) : 100;
  const startAfterId = typeof request.data?.startAfterId === "string" ?
    request.data.startAfterId : null;
  let query = db.collection("users")
    .orderBy(admin.firestore.FieldPath.documentId())
    .limit(batchLimit);
  if (startAfterId) query = query.startAfter(startAfterId);
  const users = await query.get();
  const batch = db.batch();
  let migrated = 0;
  for (const userDoc of users.docs) {
    const data = userDoc.data();
    const privateData = {};
    const publicUpdates = {};
    for (const field of ["email", "birthDate"]) {
      if (Object.prototype.hasOwnProperty.call(data, field)) {
        privateData[field] = data[field];
        publicUpdates[field] = admin.firestore.FieldValue.delete();
      }
    }
    if (Object.keys(privateData).length > 0) {
      batch.set(
        userDoc.ref.collection("private").doc("account"),
        privateData,
        { merge: true },
      );
      batch.update(userDoc.ref, publicUpdates);
      migrated++;
    }
  }
  if (migrated > 0) await batch.commit();
  return {
    migrated: migrated,
    nextStartAfterId: users.docs.length === batchLimit ?
      users.docs[users.docs.length - 1].id : null,
    hasMore: users.docs.length === batchLimit,
  };
});

exports.incrementHashtagCount = onCall(async (request) => {
  verifyUser(request);
  const rawTag = request.data?.tag;
  if (typeof rawTag !== "string") {
    throw new HttpsError("invalid-argument", "Etiket geçersiz.");
  }
  const tag = rawTag.trim().replace(/^#+/, "").toLowerCase();
  if (!/^[\p{L}\p{N}_]{1,40}$/u.test(tag)) {
    throw new HttpsError("invalid-argument", "Etiket biçimi geçersiz.");
  }
  await db.collection("hashtags").doc(`#${tag}`).set({
    count: admin.firestore.FieldValue.increment(1),
    lastUsed: admin.firestore.FieldValue.serverTimestamp(),
  }, { merge: true });
  return { success: true };
});

exports.castStoryPollVote = onCall(async (request) => {
  const uid = verifyUser(request);
  const { storyId, chapterId, choice, optionIndex } = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
    typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError("invalid-argument", "Anket oyu geçersiz.");
  }

  let resolvedIdx = -1;
  if (Number.isInteger(optionIndex) && optionIndex >= 0 && optionIndex <= 9) {
    resolvedIdx = optionIndex;
  } else if (typeof choice === "string") {
    const clean = choice.trim().toUpperCase();
    const letterIdx = ["A", "B", "C", "D"].indexOf(clean);
    if (letterIdx >= 0) {
      resolvedIdx = letterIdx;
    } else if (/^[0-9]$/.test(clean)) {
      resolvedIdx = Number(clean);
    }
  }
  if (resolvedIdx < 0 || resolvedIdx > 9) {
    throw new HttpsError("invalid-argument", "Anket oyu geçersiz.");
  }

  const chapterRef = db.collection("stories").doc(storyId)
    .collection("chapters").doc(chapterId);
  const pollRef = chapterRef.collection("polls").doc("active_poll");

  return db.runTransaction(async (transaction) => {
    const pollDoc = await transaction.get(pollRef);
    if (!pollDoc.exists) throw new HttpsError("not-found", "Anket bulunamadı.");
    const poll = pollDoc.data() || {};
    if (poll.isClosed === true ||
      (poll.expiresAt && typeof poll.expiresAt.toMillis === "function" &&
        poll.expiresAt.toMillis() <= Date.now())) {
      throw new HttpsError("failed-precondition", "Anket kapalı.");
    }
    const maxOpts = Array.isArray(poll.options) && poll.options.length >= 2 ?
      poll.options.length : 4;
    if (resolvedIdx >= maxOpts) {
      throw new HttpsError("invalid-argument", "Anket seçeneği geçersiz.");
    }
    if (poll.userVotes && Object.prototype.hasOwnProperty.call(poll.userVotes, uid)) {
      throw new HttpsError(
        "already-exists",
        "Bu ankette zaten oy kullandınız.",
      );
    }

    const idxKey = String(resolvedIdx);
    const pollUpdates = {
      [`userVotes.${uid}`]: resolvedIdx,
      [`votes.${idxKey}`]: admin.firestore.FieldValue.increment(1),
      totalVotes: admin.firestore.FieldValue.increment(1),
    };
    const legacyField = ["votesA", "votesB", "votesC", "votesD"][resolvedIdx];
    if (legacyField) {
      pollUpdates[legacyField] = admin.firestore.FieldValue.increment(1);
    }

    transaction.update(pollRef, pollUpdates);
    transaction.update(chapterRef, {
      [`pollVotes.${idxKey}`]: admin.firestore.FieldValue.increment(1),
    });
    return { success: true, optionIndex: resolvedIdx };
  });
});

/**
 * Server-validated writing streak rescue (deducts 10 Codex Coins atomically,
 * using bonusCoins first then codexCoins, writes immutable transaction ledger,
 * and marks today's writing_days doc as rescued).
 */
exports.rescueWritingStreak = onCall(async (request) => {
  const uid = verifyUser(request);
  const STREAK_RESCUE_COST = 10;
  const now = new Date();
  const serverToday = `${now.getUTCFullYear()}-${String(now.getUTCMonth() + 1).padStart(2, "0")}-${String(now.getUTCDate()).padStart(2, "0")}`;
  const rawDateKey = typeof request.data?.dateKey === "string" ?
    request.data.dateKey.trim() : "";
  let todayKey = serverToday;
  if (/^\d{4}-\d{2}-\d{2}$/.test(rawDateKey)) {
    const parsedMs = Date.parse(`${rawDateKey}T12:00:00Z`);
    if (Number.isFinite(parsedMs) && Math.abs(parsedMs - now.getTime()) <= 26 * 60 * 60 * 1000) {
      todayKey = rawDateKey;
    }
  }
  const streakKind = request.data?.streakType === "reading" ? "reading" : "writing";

  const userRef = db.collection("users").doc(uid);
  const dayCol = streakKind === "reading" ? "reading_days" : "writing_days";
  const dayRef = userRef.collection(dayCol).doc(todayKey);
  const txRef = db.collection("transactions").doc();

  return db.runTransaction(async (transaction) => {
    const [userDoc, dayDoc] = await Promise.all([
      transaction.get(userRef),
      transaction.get(dayRef),
    ]);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "User not found.");
    }
    const userData = userDoc.data() || {};
    const stats = userData.stats && typeof userData.stats === "object" ?
      userData.stats : {};
    const streaks = userData.streaks && typeof userData.streaks === "object" ?
      userData.streaks : {};
    const currentStreak = streakKind === "reading" ?
      Math.max(0, Math.floor(Number(streaks.reading?.current ?? userData.readingStreak ?? 0) || 0)) :
      Math.max(0, Math.floor(Number(streaks.writing?.current ?? stats.streak ?? 0) || 0));

    if (currentStreak < 3) {
      throw new HttpsError(
        "failed-precondition",
        "Streak rescue requires an active streak of at least 3 days.",
        { code: "STREAK_TOO_SHORT" },
      );
    }
    const monthKey = todayKey.slice(0, 7);
    const rescuesThisMonth = userData.streakRescueMonth === monthKey ?
      Number(userData.streakRescuesThisMonth || 0) : 0;
    if (rescuesThisMonth >= 2) {
      throw new HttpsError(
        "failed-precondition",
        "Monthly streak rescue limit reached (max 2/month).",
        { code: "MONTHLY_RESCUE_LIMIT" },
      );
    }
    const lastDate = streakKind === "reading" ?
      String(streaks.reading?.lastDate || userData.lastReadingDate || "") :
      String(streaks.writing?.lastDate || stats.last_write_date || "");
    if (lastDate === todayKey || dayDoc.data()?.rescued === true) {
      return {
        success: true,
        alreadyRescued: true,
        cost: 0,
        dateKey: todayKey,
        streak: currentStreak,
      };
    }
    if (lastDate && /^\d{4}-\d{2}-\d{2}$/.test(lastDate)) {
      const daysGap = Math.round(
        (Date.parse(`${todayKey}T00:00:00Z`) - Date.parse(`${lastDate}T00:00:00Z`)) /
          (24 * 60 * 60 * 1000),
      );
      if (daysGap > 2) {
        throw new HttpsError(
          "failed-precondition",
          "Streak rescue window expired (must rescue within 48 hours).",
          { code: "RESCUE_WINDOW_EXPIRED" },
        );
      }
    }

    const spend = splitCoinSpend(userData, STREAK_RESCUE_COST);
    if (!spend.ok) {
      return {
        success: false,
        error: "INSUFFICIENT_FUNDS",
        required: STREAK_RESCUE_COST,
      };
    }

    const userUpdates = buildReaderSpendUpdates(admin, spend, {
      streakRescueMonth: monthKey,
      streakRescuesThisMonth: rescuesThisMonth + 1,
      "stats.streak_rescued": admin.firestore.FieldValue.increment(1),
    });
    if (streakKind === "reading") {
      userUpdates.lastReadingDate = todayKey;
      userUpdates["streaks.reading.lastDate"] = todayKey;
    } else {
      userUpdates["stats.last_write_date"] = todayKey;
      userUpdates["streaks.writing.lastDate"] = todayKey;
    }

    transaction.update(userRef, userUpdates);
    transaction.set(
      dayRef,
      {
        date: todayKey,
        words: 0,
        rescued: true,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        lastUpdate: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
    transaction.set(txRef, {
      userId: uid,
      readerId: uid,
      type: "streak_rescue",
      streakType: streakKind,
      amount: STREAK_RESCUE_COST,
      bonusCoinsSpent: spend.bonusSpent,
      paidCoinsSpent: spend.paidSpent,
      dateKey: todayKey,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      cost: STREAK_RESCUE_COST,
      dateKey: todayKey,
      streak: currentStreak,
    };
  });
});

exports.recordReaderAnalytics = onCall(async (request) => {
  verifyUser(request);
  const {
    storyId,
    chapterId,
    dwellByParagraph,
    reachedEnd,
    lastActiveParagraph,
    totalParagraphs,
  } = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
    typeof chapterId !== "string" || !chapterId ||
    !dwellByParagraph || typeof dwellByParagraph !== "object" ||
    Array.isArray(dwellByParagraph) || typeof reachedEnd !== "boolean" ||
    !Number.isInteger(totalParagraphs) ||
    totalParagraphs < 1 || totalParagraphs > 10000 ||
    !Number.isInteger(lastActiveParagraph) || lastActiveParagraph < 0 ||
    lastActiveParagraph >= totalParagraphs) {
    throw new HttpsError("invalid-argument", "Okuma analitiği geçersiz.");
  }

  const entries = Object.entries(dwellByParagraph);
  if (entries.length > 200) {
    throw new HttpsError("invalid-argument", "Analitik paketi çok büyük.");
  }
  let totalDwell = 0;
  const normalizedEntries = [];
  for (const [rawIndex, rawSeconds] of entries) {
    const index = Number(rawIndex);
    const seconds = Number(rawSeconds);
    if (!Number.isInteger(index) || index < 0 || index >= totalParagraphs ||
      !Number.isFinite(seconds) || seconds <= 0.5 || seconds > 300) {
      throw new HttpsError("invalid-argument", "Paragraf süresi geçersiz.");
    }
    totalDwell += seconds;
    normalizedEntries.push([index, seconds]);
  }
  if (normalizedEntries.length === 0) return { success: true, recorded: false };

  const storyRef = db.collection("stories").doc(storyId);
  const chapterRef = storyRef.collection("chapters").doc(chapterId);
  const heatmapRef = chapterRef.collection("analytics").doc("heatmap");
  return db.runTransaction(async (transaction) => {
    const [storyDoc, chapterDoc] = await Promise.all([
      transaction.get(storyRef),
      transaction.get(chapterRef),
    ]);
    if (!storyDoc.exists || !chapterDoc.exists) {
      throw new HttpsError("not-found", "Hikaye veya bölüm bulunamadı.");
    }
    const updates = {
      lastUpdated: admin.firestore.FieldValue.serverTimestamp(),
      totalSessions: admin.firestore.FieldValue.increment(1),
    };
    if (reachedEnd) {
      updates.completions = admin.firestore.FieldValue.increment(1);
    } else {
      updates[`paragraphs.${lastActiveParagraph}.dropOffs`] =
        admin.firestore.FieldValue.increment(1);
    }
    for (const [index, seconds] of normalizedEntries) {
      updates[`paragraphs.${index}.views`] =
        admin.firestore.FieldValue.increment(1);
      updates[`paragraphs.${index}.totalDwell`] =
        admin.firestore.FieldValue.increment(seconds);
    }
    transaction.set(heatmapRef, updates, { merge: true });
    const storyUpdates = {
      "stats.totalDwellSeconds": admin.firestore.FieldValue.increment(
        Math.round(totalDwell),
      ),
    };
    if (reachedEnd) {
      storyUpdates["stats.completions"] =
        admin.firestore.FieldValue.increment(1);
    }
    transaction.update(storyRef, storyUpdates);
    return { success: true, recorded: true };
  });
});

// ==========================================
// 1. COIN VE SATIN ALMA FONKSİYONLARI (v2)
// ==========================================

/**
 * Normalizes a certificate SHA-256 fingerprint to lowercase hex.
 * @param {string} fingerprint Raw colon-separated fingerprint.
 * @return {string} Normalized lowercase hex fingerprint.
 */
function normalizeFingerprint(fingerprint) {
  return String(fingerprint || "").replace(/:/g, "").toLowerCase();
}

/**
 * Loads Google Play service account credentials from environment.
 * @return {{clientEmail: string, privateKey: string}} Credentials.
 */
function getGooglePlayCredentials() {
  const rawJson = process.env.GOOGLE_PLAY_SERVICE_ACCOUNT_JSON;
  if (rawJson) {
    try {
      const parsed = JSON.parse(rawJson);
      if (parsed.client_email && parsed.private_key) {
        return {
          clientEmail: parsed.client_email,
          privateKey: String(parsed.private_key).replace(/\\n/g, "\n"),
        };
      }
    } catch (err) {
      console.error("Invalid GOOGLE_PLAY_SERVICE_ACCOUNT_JSON:", err);
    }
  }
  const email = process.env.GOOGLE_PLAY_CLIENT_EMAIL;
  const key = process.env.GOOGLE_PLAY_PRIVATE_KEY;
  if (email && key) {
    return {
      clientEmail: email,
      privateKey: String(key).replace(/\\n/g, "\n"),
    };
  }
  throw new HttpsError(
    "failed-precondition",
    "Google Play doğrulama kimlik bilgileri sunucuda yapılandırılmamış.",
  );
}

/**
 * Exchanges a service account JWT for an AndroidPublisher access token.
 * @return {Promise<string>} OAuth2 bearer access token.
 */
async function getGooglePlayAccessToken() {
  const { clientEmail, privateKey } = getGooglePlayCredentials();
  const nowSec = Math.floor(Date.now() / 1000);
  const headerB64 = Buffer.from(
    JSON.stringify({ alg: "RS256", typ: "JWT" }),
  ).toString("base64url");
  const claimB64 = Buffer.from(
    JSON.stringify({
      iss: clientEmail,
      scope: ANDROID_PUBLISHER_SCOPE,
      aud: GOOGLE_OAUTH_TOKEN_URL,
      iat: nowSec,
      exp: nowSec + 300,
    }),
  ).toString("base64url");
  const assertionInput = `${headerB64}.${claimB64}`;
  const signature = crypto
    .sign("RSA-SHA256", Buffer.from(assertionInput), privateKey)
    .toString("base64url");
  const jwt = `${assertionInput}.${signature}`;

  const body = new URLSearchParams({
    grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
    assertion: jwt,
  });

  const resp = await fetch(GOOGLE_OAUTH_TOKEN_URL, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: body.toString(),
    signal: AbortSignal.timeout(10000),
  });
  if (!resp.ok) {
    throw new HttpsError(
      "unavailable",
      `Google OAuth sunucusu yanıt vermedi (${resp.status}).`,
    );
  }
  const json = await resp.json();
  if (!json.access_token) {
    throw new HttpsError(
      "unavailable",
      "Google Play erişim belirteci alınamadı.",
    );
  }
  return json.access_token;
}

/**
 * Verifies a Google Play purchase token via AndroidPublisher v3.
 * @param {string} purchaseToken Purchase token from Play Billing.
 * @param {string} expectedProductId Expected SKU/product ID.
 * @param {object} options Options ({isSubscription}).
 * @return {Promise<object>} Verified Google Play metadata.
 */
async function verifyGooglePlayPurchase(
  purchaseToken,
  expectedProductId,
  options = {},
) {
  const accessToken = await getGooglePlayAccessToken();
  const pkg = encodeURIComponent(ANDROID_PACKAGE_NAME);
  const tok = encodeURIComponent(purchaseToken.trim());
  const baseUrl =
    "https://androidpublisher.googleapis.com/androidpublisher/v3/applications";

  if (options.isSubscription) {
    const url =
      `${baseUrl}/${pkg}/purchases/subscriptionsv2/tokens/${tok}`;
    const resp = await fetch(url, {
      method: "GET",
      headers: { Authorization: `Bearer ${accessToken}` },
      signal: AbortSignal.timeout(10000),
    });
    if (!resp.ok) {
      throw new HttpsError(
        "permission-denied",
        `Google Play abonelik doğrulaması başarısız (${resp.status}).`,
      );
    }
    const subData = await resp.json();
    const state = subData.subscriptionState;
    if (
      state !== "SUBSCRIPTION_STATE_ACTIVE" &&
      state !== "SUBSCRIPTION_STATE_IN_GRACE_PERIOD"
    ) {
      throw new HttpsError(
        "failed-precondition",
        `Abonelik aktif değil (${state || "UNKNOWN"}).`,
      );
    }
    const items = Array.isArray(subData.lineItems) ? subData.lineItems : [];
    const matchedItem = items.find(
      (item) => item && item.productId === expectedProductId,
    );
    if (!matchedItem) {
      throw new HttpsError(
        "permission-denied",
        "Abonelik beklenen ürün kimliğiyle eşleşmiyor.",
      );
    }
    const expiryMs = matchedItem.expiryTime ?
      Date.parse(matchedItem.expiryTime) : null;
    if (!expiryMs || !Number.isFinite(expiryMs) || expiryMs <= Date.now()) {
      throw new HttpsError(
        "failed-precondition",
        "Google Play abonelik süresi dolmuş.",
      );
    }
    return {
      verified: true,
      format: "google_play_subscriptions_v2",
      orderId: subData.latestOrderId || null,
      expiresAtMs: expiryMs,
    };
  }

  const sku = encodeURIComponent(expectedProductId);
  const url = `${baseUrl}/${pkg}/purchases/products/${sku}/tokens/${tok}`;
  const resp = await fetch(url, {
    method: "GET",
    headers: { Authorization: `Bearer ${accessToken}` },
    signal: AbortSignal.timeout(10000),
  });
  if (!resp.ok) {
    throw new HttpsError(
      "permission-denied",
      `Google Play satın alma doğrulaması başarısız (${resp.status}).`,
    );
  }
  const prodData = await resp.json();
  if (prodData.purchaseState !== 0) {
    throw new HttpsError(
      "failed-precondition",
      "Satın alma tamamlanmamış veya iptal edilmiş.",
    );
  }
  return {
    verified: true,
    format: "google_play_products_v3",
    orderId: prodData.orderId || null,
    regionCode: prodData.regionCode || null,
    expiresAtMs: null,
  };
}

/**
 * Verifies an Apple StoreKit 2 JWS transaction against Apple Root CA - G3.
 * @param {string} jws Compact JWS token from StoreKit 2.
 * @param {string} expectedProductId Expected App Store product ID.
 * @param {object} options Verification options ({isSubscription}).
 * @return {object} Verified transaction metadata.
 */
function verifyAppleStoreKit2Jws(jws, expectedProductId, options = {}) {
  const parts = jws.split(".");
  if (parts.length !== 3 || parts.some((p) => !p)) {
    throw new HttpsError("invalid-argument", "Apple JWS verisi geçersiz.");
  }

  let header;
  let payload;
  try {
    header = JSON.parse(Buffer.from(parts[0], "base64url").toString("utf8"));
    payload = JSON.parse(Buffer.from(parts[1], "base64url").toString("utf8"));
  } catch (err) {
    throw new HttpsError(
      "invalid-argument",
      "Apple JWS içeriği çözümlenemedi.",
    );
  }

  if (
    !header ||
    header.alg !== "ES256" ||
    !Array.isArray(header.x5c) ||
    header.x5c.length < 2
  ) {
    throw new HttpsError(
      "permission-denied",
      "Apple işlem sertifika zinciri eksik veya geçersiz.",
    );
  }

  let certs;
  try {
    certs = header.x5c.map(
      (derB64) => new crypto.X509Certificate(Buffer.from(derB64, "base64")),
    );
  } catch (err) {
    throw new HttpsError(
      "invalid-argument",
      "Apple x5c sertifikaları okunamadı.",
    );
  }

  const checkTimeMs =
    typeof payload.signedDate === "number" ? payload.signedDate : Date.now();
  for (let i = 0; i < certs.length; i++) {
    const validFromMs = Date.parse(certs[i].validFrom);
    const validToMs = Date.parse(certs[i].validTo);
    if (
      !Number.isFinite(validFromMs) ||
      !Number.isFinite(validToMs) ||
      checkTimeMs < validFromMs ||
      checkTimeMs > validToMs
    ) {
      throw new HttpsError(
        "permission-denied",
        "Apple sertifikası geçerlilik süresi dışında.",
      );
    }
    if (i < certs.length - 1) {
      const parent = certs[i + 1];
      if (!certs[i].verify(parent.publicKey) || !certs[i].checkIssued(parent)) {
        throw new HttpsError(
          "permission-denied",
          "Apple sertifika zinciri doğrulanamadı.",
        );
      }
    }
  }

  const rootCert = certs[certs.length - 1];
  const rootFp = normalizeFingerprint(rootCert.fingerprint256);
  if (rootFp !== APPLE_ROOT_CA_G3_SHA256) {
    throw new HttpsError(
      "permission-denied",
      "Apple Root CA - G3 parmak izi eşleşmiyor.",
    );
  }

  const signedContent = Buffer.from(`${parts[0]}.${parts[1]}`, "utf8");
  const signature = Buffer.from(parts[2], "base64url");
  const isSignatureValid = crypto.verify(
    "sha256",
    signedContent,
    { key: certs[0].publicKey, dsaEncoding: "ieee-p1363" },
    signature,
  );
  if (!isSignatureValid) {
    throw new HttpsError(
      "permission-denied",
      "Apple JWS imzası doğrulanamadı.",
    );
  }

  if (payload.bundleId !== APPLE_BUNDLE_ID) {
    throw new HttpsError(
      "permission-denied",
      "Satın alma farklı bir uygulamaya ait.",
    );
  }

  if (payload.productId !== expectedProductId) {
    throw new HttpsError(
      "invalid-argument",
      "Satın alınan ürün kimliği eşleşmiyor.",
    );
  }

  if (payload.revocationDate != null) {
    throw new HttpsError(
      "failed-precondition",
      "Bu satın alma iptal/iade edilmiş.",
    );
  }

  let expiresAtMs = null;
  if (options.isSubscription && payload.expiresDate != null) {
    expiresAtMs = Number(payload.expiresDate);
    if (!Number.isFinite(expiresAtMs) || expiresAtMs <= Date.now()) {
      throw new HttpsError(
        "failed-precondition",
        "Abonelik süresi dolmuş görünüyor.",
      );
    }
  }

  return {
    verified: true,
    format: "storekit2_jws",
    transactionId: payload.transactionId ? String(payload.transactionId) : null,
    originalTransactionId: payload.originalTransactionId ?
      String(payload.originalTransactionId) :
      null,
    storefront: payload.storefront || null,
    currency: payload.currency || null,
    environment: payload.environment || null,
    expiresAtMs,
  };
}

/**
 * Posts a base64 receipt payload to Apple verifyReceipt endpoint.
 * @param {string} url Apple verifyReceipt URL.
 * @param {object} body Request body.
 * @return {Promise<object>} Parsed JSON response.
 */
async function postAppleVerifyReceipt(url, body) {
  const response = await fetch(url, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
    signal: AbortSignal.timeout(10000),
  });
  if (!response.ok) {
    throw new HttpsError(
      "unavailable",
      `Apple doğrulama sunucusu yanıt vermedi (${response.status}).`,
    );
  }
  return response.json();
}

/**
 * Verifies a legacy StoreKit 1 base64 receipt against Apple servers.
 * @param {string} receiptData Base64 encoded App Store receipt.
 * @param {string} expectedProductId Expected product ID.
 * @param {object} options Verification options ({isSubscription}).
 * @return {Promise<object>} Verified transaction metadata.
 */
async function verifyAppleLegacyReceipt(
  receiptData,
  expectedProductId,
  options = {},
) {
  const sharedSecret = process.env.APPLE_SHARED_SECRET;
  const requestBody = {
    "receipt-data": receiptData,
    "exclude-old-transactions": true,
  };
  if (sharedSecret) {
    requestBody.password = sharedSecret;
  }

  let result = await postAppleVerifyReceipt(
    APPLE_VERIFY_RECEIPT_PROD,
    requestBody,
  );
  if (result.status === 21007) {
    result = await postAppleVerifyReceipt(
      APPLE_VERIFY_RECEIPT_SANDBOX,
      requestBody,
    );
  } else if (result.status === 21008) {
    result = await postAppleVerifyReceipt(
      APPLE_VERIFY_RECEIPT_PROD,
      requestBody,
    );
  }

  if (result.status === 21004 && !sharedSecret) {
    throw new HttpsError(
      "failed-precondition",
      "Sunucu üzerinde APPLE_SHARED_SECRET yapılandırılmamış.",
    );
  }

  if (result.status !== 0) {
    throw new HttpsError(
      "permission-denied",
      `Apple makbuz doğrulaması başarısız (status: ${result.status}).`,
    );
  }

  if (result.receipt?.bundle_id !== APPLE_BUNDLE_ID) {
    throw new HttpsError(
      "permission-denied",
      "Makbuz farklı bir uygulamaya ait.",
    );
  }

  const allItems = [
    ...(Array.isArray(result.latest_receipt_info) ?
      result.latest_receipt_info :
      []),
    ...(Array.isArray(result.receipt?.in_app) ? result.receipt.in_app : []),
  ].filter(
    (item) =>
      item &&
      item.product_id === expectedProductId &&
      !item.cancellation_date_ms,
  );

  if (allItems.length === 0) {
    throw new HttpsError(
      "permission-denied",
      "Makbuzda geçerli ürün satın alması bulunamadı.",
    );
  }

  allItems.sort(
    (a, b) =>
      Number(b.expires_date_ms || b.purchase_date_ms || 0) -
      Number(a.expires_date_ms || a.purchase_date_ms || 0),
  );
  const latestItem = allItems[0];

  let expiresAtMs = null;
  if (options.isSubscription && latestItem.expires_date_ms != null) {
    expiresAtMs = Number(latestItem.expires_date_ms);
    if (!Number.isFinite(expiresAtMs) || expiresAtMs <= Date.now()) {
      throw new HttpsError(
        "failed-precondition",
        "Abonelik süresi dolmuş görünüyor.",
      );
    }
  }

  return {
    verified: true,
    format: "storekit1_receipt",
    transactionId: latestItem.transaction_id ?
      String(latestItem.transaction_id) :
      null,
    originalTransactionId: latestItem.original_transaction_id ?
      String(latestItem.original_transaction_id) :
      null,
    environment: result.environment || null,
    expiresAtMs,
  };
}

/**
 * Verifies an Apple App Store purchase token (SK2 JWS or SK1 base64 receipt).
 * @param {string} purchaseToken StoreKit verification data.
 * @param {string} expectedProductId Expected product identifier.
 * @param {object} options Verification options.
 * @return {Promise<object>} Verified transaction details.
 */
async function verifyApplePurchase(
  purchaseToken,
  expectedProductId,
  options = {},
) {
  const trimmed = purchaseToken.trim();
  if (trimmed.split(".").length === 3) {
    return verifyAppleStoreKit2Jws(trimmed, expectedProductId, options);
  }
  return verifyAppleLegacyReceipt(trimmed, expectedProductId, options);
}

exports.buyCoins = onCall(async (request) => {
  const uid = verifyUser(request);
  const { purchaseToken, productId, platform } = request.data || {};

  if (!purchaseToken || typeof purchaseToken !== "string") {
    throw new HttpsError(
      "invalid-argument",
      "Satın alma doğrulama verisi (purchaseToken) eksik.",
    );
  }

  if (!productId || typeof productId !== "string") {
    throw new HttpsError("invalid-argument", "Ürün kimliği (productId) eksik.");
  }

  const coinAmount = COIN_AMOUNTS[productId];
  if (!coinAmount) {
    throw new HttpsError(
      "invalid-argument",
      `Geçersiz ürün kimliği: ${productId}`,
    );
  }

  const normalizedPlatform =
    typeof platform === "string" ? platform.trim().toLowerCase() : "";
  let appleVerification = null;
  let googleVerification = null;

  if (normalizedPlatform === "ios" || normalizedPlatform === "macos") {
    appleVerification = await verifyApplePurchase(purchaseToken, productId, {
      isSubscription: false,
    });
  } else if (normalizedPlatform === "android") {
    googleVerification = await verifyGooglePlayPurchase(
      purchaseToken,
      productId,
      { isSubscription: false },
    );
  } else {
    throw new HttpsError("invalid-argument", "Desteklenmeyen platform.");
  }

  const idempotencySource = appleVerification?.transactionId ?
    `ios_tx_${appleVerification.transactionId}` :
    (googleVerification?.orderId ?
      `android_tx_${googleVerification.orderId}` :
      `${normalizedPlatform}_${purchaseToken}`);
  const safeToken = crypto
    .createHash("sha256")
    .update(idempotencySource)
    .digest("hex");
  const purchaseRef = db.collection("purchases").doc(safeToken);
  const userRef = db.collection("users").doc(uid);

  return await db.runTransaction(async (transaction) => {
    const purchaseDoc = await transaction.get(purchaseRef);
    if (purchaseDoc.exists) {
      const pData = purchaseDoc.data();
      if (pData && pData.userId === uid) {
        return {
          success: true,
          alreadyProcessed: true,
          coinsAdded: pData.amount,
          message: "Bu satın alma daha önce hesabınıza tanımlanmış.",
        };
      }
      throw new HttpsError(
        "already-exists",
        "Bu makbuz başka bir kullanıcı tarafından kullanılmış.",
      );
    }

    const userDoc = await transaction.get(userRef);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı profili bulunamadı.");
    }

    const verifiedRegion = String(
      appleVerification?.storefront || googleVerification?.regionCode || "",
    ).trim().toUpperCase();
    const verifiedCurrency = String(
      appleVerification?.currency || "",
    ).trim().toUpperCase();
    const isVerifiedGlobalUsd =
      (verifiedCurrency && verifiedCurrency !== "TRY") ||
      (verifiedRegion && verifiedRegion !== "TR" && verifiedRegion !== "TUR");
    const coinPool = isVerifiedGlobalUsd ? "usd" : "tr";

    transaction.set(purchaseRef, {
      userId: uid,
      productId: productId,
      amount: coinAmount,
      coinPool: coinPool,
      verifiedRegion: verifiedRegion || null,
      verifiedCurrency: verifiedCurrency || null,
      platform: normalizedPlatform,
      type: "coins",
      purchaseToken: purchaseToken,
      ...(appleVerification?.transactionId ? {
        appleTransactionId: appleVerification.transactionId,
        appleEnvironment: appleVerification.environment,
        verificationFormat: appleVerification.format,
      } : {}),
      ...(googleVerification ? {
        googleOrderId: googleVerification.orderId,
        verificationFormat: googleVerification.format,
      } : {}),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    const coinBucketField = coinPool === "usd" ? "usdPaidCoins" : "trPaidCoins";
    transaction.update(userRef, {
      "codexCoins": admin.firestore.FieldValue.increment(coinAmount),
      [coinBucketField]: admin.firestore.FieldValue.increment(coinAmount),
      "stats.totalCoinsPurchased":
        admin.firestore.FieldValue.increment(coinAmount),
      "stats.lastPurchaseAt": admin.firestore.FieldValue.serverTimestamp(),
    });

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: uid,
      readerId: uid,
      type: "coin_purchase",
      productId: productId,
      amount: coinAmount,
      coinPool: coinPool,
      platform: normalizedPlatform,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      coinsAdded: coinAmount,
      productId: productId,
      coinPool: coinPool,
    };
  });
});

/**
 * Deprecated unverified client-callable ad reward endpoint.
 * Rewarded ad bonus coins are granted exclusively via cryptographically
 * verified Google AdMob Server-Side Verification (`admobSsvCallback`).
 */
exports.rewardAdCoin = onCall(async (request) => {
  verifyUser(request);
  throw new HttpsError(
    "failed-precondition",
    "Reklam ödülleri yalnızca doğrulanmış AdMob sunucu geri çağrısı (SSV) ile verilir.",
  );
});

/**
 * Google AdMob Server-Side Verification (SSV) callback for Rewarded Ads.
 */
exports.admobSsvCallback = onRequest(async (req, res) => {
  try {
    const rawUrl = req.originalUrl || "";
    const qIdx = rawUrl.indexOf("?");
    if (qIdx < 0) {
      res.status(400).send("Missing query string");
      return;
    }
    const queryStr = rawUrl.slice(qIdx + 1);
    const sigMarker = "&signature=";
    const sigIdx = queryStr.indexOf(sigMarker);
    if (sigIdx < 0) {
      res.status(400).send("Missing signature");
      return;
    }
    const contentToVerify = queryStr.slice(0, sigIdx);
    const signatureB64 = String(req.query.signature || "");
    const keyId = String(req.query.key_id || "");
    const transactionId = String(req.query.transaction_id || "");
    const uid = String(req.query.user_id || "");
    const rawAmount = Number(req.query.reward_amount || 1);
    const rewardAmount = Number.isInteger(rawAmount) &&
      rawAmount >= 1 && rawAmount <= 10 ? rawAmount : 1;

    if (!signatureB64 || !keyId || !transactionId || !uid) {
      res.status(400).send("Incomplete SSV parameters");
      return;
    }

    const keysResp = await fetch(ADMOB_SSV_KEYS_URL, {
      signal: AbortSignal.timeout(8000),
    });
    if (!keysResp.ok) {
      res.status(503).send("Failed to fetch verifier keys");
      return;
    }
    const keysJson = await keysResp.json();
    const keyList = Array.isArray(keysJson.keys) ? keysJson.keys : [];
    const matched = keyList.find((k) => String(k.keyId) === keyId);
    if (!matched || !matched.pem) {
      res.status(400).send("Unknown key_id");
      return;
    }

    const normalizedSig = signatureB64.replace(/-/g, "+").replace(/_/g, "/");
    const verified = crypto.verify(
      "sha256",
      Buffer.from(contentToVerify, "utf8"),
      matched.pem,
      Buffer.from(normalizedSig, "base64"),
    );
    if (!verified) {
      res.status(403).send("Invalid signature");
      return;
    }

    const ssvRef = db.collection("admob_ssv_rewards").doc(transactionId);
    const userRef = db.collection("users").doc(uid);
    const todayKey = new Date().toISOString().slice(0, 10);

    await db.runTransaction(async (transaction) => {
      const [ssvDoc, userDoc] = await Promise.all([
        transaction.get(ssvRef),
        transaction.get(userRef),
      ]);
      if (ssvDoc.exists || !userDoc.exists) return;
      const stats = userDoc.data()?.stats || {};
      const todayCount = stats.adCoinsDayKey === todayKey &&
        Number.isInteger(stats.adCoinsToday) ? stats.adCoinsToday : 0;
      if (todayCount >= MAX_DAILY_AD_COINS) return;

      transaction.set(ssvRef, {
        userId: uid,
        rewardAmount: rewardAmount,
        adUnit: String(req.query.ad_unit || ""),
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      transaction.update(userRef, {
        "bonusCoins": admin.firestore.FieldValue.increment(rewardAmount),
        "stats.adCoinsEarned":
          admin.firestore.FieldValue.increment(rewardAmount),
        "stats.adCoinsDayKey": todayKey,
        "stats.adCoinsToday": todayCount + rewardAmount,
        "stats.lastAdRewardAt": admin.firestore.FieldValue.serverTimestamp(),
      });
    });

    res.status(200).send("OK");
  } catch (err) {
    console.error("admobSsvCallback error:", err);
    res.status(500).send("Internal error");
  }
});

// ==========================================
// PREMIUM ABONELİK FONKSİYONLARI
// ==========================================

exports.verifySubscription = onCall(async (request) => {
  const uid = verifyUser(request);
  const { purchaseToken, productId, platform } = request.data || {};

  if (!purchaseToken || typeof purchaseToken !== "string") {
    throw new HttpsError(
      "invalid-argument",
      "Abonelik doğrulama verisi (purchaseToken) eksik.",
    );
  }

  if (productId !== "codex_premium_monthly") {
    throw new HttpsError(
      "invalid-argument",
      `Geçersiz abonelik kimliği: ${productId}`,
    );
  }

  const normalizedPlatform =
    typeof platform === "string" ? platform.trim().toLowerCase() : "";
  let appleVerification = null;
  let googleVerification = null;

  if (normalizedPlatform === "ios" || normalizedPlatform === "macos") {
    appleVerification = await verifyApplePurchase(purchaseToken, productId, {
      isSubscription: true,
    });
  } else if (normalizedPlatform === "android") {
    googleVerification = await verifyGooglePlayPurchase(
      purchaseToken,
      productId,
      { isSubscription: true },
    );
  } else {
    throw new HttpsError("invalid-argument", "Desteklenmeyen platform.");
  }

  const idempotencySource = appleVerification?.transactionId ?
    `ios_sub_${appleVerification.transactionId}` :
    (googleVerification?.orderId ?
      `android_sub_${googleVerification.orderId}` :
      `${normalizedPlatform}_${purchaseToken}`);
  const safeToken = crypto
    .createHash("sha256")
    .update(idempotencySource)
    .digest("hex");
  const subRef = db.collection("subscriptions").doc(safeToken);
  const userRef = db.collection("users").doc(uid);

  const verifiedExpiryMs =
    appleVerification?.expiresAtMs || googleVerification?.expiresAtMs;
  const expiryDate = verifiedExpiryMs ?
    new Date(verifiedExpiryMs) :
    new Date(Date.now() + 31 * 24 * 60 * 60 * 1000);

  return await db.runTransaction(async (transaction) => {
    const [userDoc, subDoc] = await Promise.all([
      transaction.get(userRef),
      transaction.get(subRef),
    ]);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı profili bulunamadı.");
    }

    const subOwner = subDoc.data()?.userId;
    if (subDoc.exists && subOwner && subOwner !== uid) {
      throw new HttpsError(
        "already-exists",
        "Bu abonelik başka bir kullanıcı hesabına tanımlı.",
      );
    }

    transaction.set(subRef, {
      userId: uid,
      productId: productId,
      platform: normalizedPlatform,
      type: "subscription",
      purchaseToken: purchaseToken,
      ...(appleVerification?.transactionId ? {
        appleTransactionId: appleVerification.transactionId,
        appleOriginalTransactionId: appleVerification.originalTransactionId,
        appleEnvironment: appleVerification.environment,
        verificationFormat: appleVerification.format,
      } : {}),
      ...(googleVerification ? {
        googleOrderId: googleVerification.orderId,
        verificationFormat: googleVerification.format,
      } : {}),
      expiryDate: admin.firestore.Timestamp.fromDate(expiryDate),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    }, { merge: true });

    const isNewSubscriptionGrant = !subDoc.exists;
    transaction.update(userRef, {
      isPremium: true,
      premiumExpiryDate: admin.firestore.Timestamp.fromDate(expiryDate),
      subscriptionId: productId,
      subscriptionPlatform: normalizedPlatform,
      lastSubscriptionCheck: admin.firestore.FieldValue.serverTimestamp(),
      premiumExpiryReminderSentFor: admin.firestore.FieldValue.delete(),
      premiumExpiredNotifiedFor: admin.firestore.FieldValue.delete(),
      premiumExpiredAt: admin.firestore.FieldValue.delete(),
      ...(isNewSubscriptionGrant ? {
        bonusCoins: admin.firestore.FieldValue.increment(45),
      } : {}),
    });
    transaction.set(db.collection("user_stats").doc(uid), {
      isPremium: true,
      premiumExpiryDate: admin.firestore.Timestamp.fromDate(expiryDate),
    }, { merge: true });

    return {
      success: true,
      isPremium: true,
      expiryDate: expiryDate.toISOString(),
    };
  });
});

exports.renewSubscription = onCall(async (request) => {
  const adminUid = await requireAdmin(request);
  const targetUid =
    typeof request.data?.targetUid === "string" && request.data.targetUid ?
      request.data.targetUid :
      adminUid;
  const userRef = db.collection("users").doc(targetUid);
  const newExpiry = new Date(Date.now() + 31 * 24 * 60 * 60 * 1000);
  const newExpiryTs = admin.firestore.Timestamp.fromDate(newExpiry);

  await Promise.all([
    userRef.update({
      isPremium: true,
      premiumExpiryDate: newExpiryTs,
      bonusCoins: admin.firestore.FieldValue.increment(45),
      lastSubscriptionRenew: admin.firestore.FieldValue.serverTimestamp(),
      premiumExpiryReminderSentFor: admin.firestore.FieldValue.delete(),
      premiumExpiredNotifiedFor: admin.firestore.FieldValue.delete(),
      premiumExpiredAt: admin.firestore.FieldValue.delete(),
    }),
    db.collection("user_stats").doc(targetUid).set({
      isPremium: true,
      premiumExpiryDate: newExpiryTs,
    }, { merge: true }),
  ]);

  return { success: true, renewed: true, expiryDate: newExpiry.toISOString() };
});

exports.cancelSubscription = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);

  await userRef.update({
    autoRenew: false,
    cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  return { success: true, cancelled: true };
});

/**
 * Server-validated writer subscription pricing & perks updater.
 * Enforces anti-abuse ceiling (max 150 TL equivalent -> 75 Codex Coins at 2 TL/coin,
 * identical coin cap for Turkey and Global writers/readers).
 */
exports.updateWriterSubscriptionSettings = onCall(async (request) => {
  const uid = verifyUser(request);
  const economy = await getEconomyConfig(db);
  const bounds = getEffectiveWriterSubBounds(economy);

  const rawPrice = Number(request.data?.coinPrice);
  const reqLocale = String(request.data?.locale || "tr").toLowerCase();
  const isTr = reqLocale.startsWith("tr");
  if (
    !Number.isInteger(rawPrice) ||
    rawPrice < bounds.minCoins ||
    rawPrice > bounds.maxCoins
  ) {
    throw new HttpsError(
      "invalid-argument",
      isTr ?
        `Aylık yazar abonelik ücreti ${bounds.minCoins} ile ${bounds.maxCoins} Codex Coin (maks. ${bounds.maxTL} ₺) arasında olmalıdır.` :
        `Monthly writer subscription fee must be between ${bounds.minCoins} and ${bounds.maxCoins} Codex Coins (max $${bounds.maxUSD}).`,
    );
  }

  const userRef = db.collection("users").doc(uid);
  const userSnap = await userRef.get();
  if (!userSnap.exists) {
    throw new HttpsError("not-found", "Kullanıcı bulunamadı.");
  }
  const userData = userSnap.data() || {};
  if (userData.isSubscribedAuthor !== true) {
    throw new HttpsError(
      "failed-precondition",
      "Yazar abonelik sisteminiz henüz onaylanmamış.",
    );
  }

  const benefitsList = normalizeSubscriptionBenefits(request.data?.benefits);
  const benefitsText = benefitsList.join("\n");

  const patch = {
    subscriptionPrice: rawPrice,
    subscriptionPriceCoins: rawPrice,
    subscriptionBenefits: benefitsList,
    subscriptionBenefitsText: benefitsText,
    subscriptionUpdatedAt: admin.firestore.FieldValue.serverTimestamp(),
  };

  await Promise.all([
    userRef.update(patch),
    db.collection("user_stats").doc(uid).set(
      {
        isSubscribedAuthor: true,
        subscriptionPrice: rawPrice,
        subscriptionPriceCoins: rawPrice,
        subscriptionBenefits: benefitsList,
        subscriptionBenefitsText: benefitsText,
      },
      { merge: true },
    ),
  ]);

  return {
    success: true,
    coinPrice: rawPrice,
    benefits: benefitsList,
    bounds,
  };
});

// ==========================================
// ORTAK YAZAR (CO-AUTHOR) DAVET & RENK SİSTEMİ
// ==========================================
const CO_AUTHOR_PALETTE = [
  "#E84A27", // Signal Coral (Primary Author)
  "#2563EB", // Cobalt Ink Blue (Co-Author 1)
  "#0F766E", // Petrol Teal (Co-Author 2)
  "#7C3AED", // Royal Violet (Co-Author 3)
  "#D97706", // Warm Amber (Co-Author 4)
  "#DB2777", // Editorial Rose (Co-Author 5)
];

function buildCoAuthorColorMap(authorId, coAuthorIds, existingColors = {}) {
  const safeExisting =
    existingColors && typeof existingColors === "object" ? existingColors : {};
  const ordered = [authorId, ...coAuthorIds].filter(
    (id, idx, arr) => typeof id === "string" && id && arr.indexOf(id) === idx,
  );
  const used = new Set();
  const result = {};

  for (const uid of ordered) {
    const prev = safeExisting[uid];
    if (
      typeof prev === "string" &&
      /^#[0-9A-Fa-f]{6}$/.test(prev) &&
      !used.has(prev.toUpperCase())
    ) {
      result[uid] = prev;
      used.add(prev.toUpperCase());
    }
  }
  for (const uid of ordered) {
    if (result[uid]) continue;
    const nextColor =
      CO_AUTHOR_PALETTE.find((c) => !used.has(c.toUpperCase())) ||
      CO_AUTHOR_PALETTE[Object.keys(result).length % CO_AUTHOR_PALETTE.length];
    result[uid] = nextColor;
    used.add(nextColor.toUpperCase());
  }
  return result;
}

exports.inviteCoAuthor = onCall(async (request) => {
  const callerUid = verifyUser(request);
  const storyId = String(request.data?.storyId || "").trim();
  const targetUserId = String(request.data?.targetUserId || "").trim();
  if (!storyId || !targetUserId) {
    throw new HttpsError("invalid-argument", "Hikaye ve kullanıcı kimliği gerekli.");
  }

  const storyRef = db.collection("stories").doc(storyId);
  const targetUserRef = db.collection("users").doc(targetUserId);
  const callerUserRef = db.collection("users").doc(callerUid);

  const [storySnap, targetSnap, callerSnap] = await Promise.all([
    storyRef.get(),
    targetUserRef.get(),
    callerUserRef.get(),
  ]);
  if (!storySnap.exists) {
    throw new HttpsError("not-found", "Hikaye bulunamadı.");
  }
  if (!targetSnap.exists) {
    throw new HttpsError("not-found", "Davet edilecek kullanıcı bulunamadı.");
  }

  const story = storySnap.data() || {};
  const callerData = callerSnap.data() || {};
  const isAdminUser = callerData.role === "admin" || callerData.isAdmin === true;
  if (story.authorId !== callerUid && !isAdminUser) {
    throw new HttpsError(
      "permission-denied",
      "Yalnızca hikayenin ana yazarı ortak yazar davet edebilir.",
    );
  }
  if (targetUserId === story.authorId) {
    throw new HttpsError("invalid-argument", "Ana yazar kendisine davet gönderemez.");
  }

  const existingCoIds = Array.isArray(story.coAuthorIds) ? story.coAuthorIds : [];
  if (existingCoIds.includes(targetUserId)) {
    throw new HttpsError("already-exists", "Bu kullanıcı zaten ortak yazar.");
  }
  if (existingCoIds.length >= 5) {
    throw new HttpsError(
      "failed-precondition",
      "Bir hikayede en fazla 5 ortak yazar bulunabilir.",
    );
  }

  const inviteId = `${storyId}_${targetUserId}`;
  const inviteRef = db.collection("coauthor_invites").doc(inviteId);
  const targetData = targetSnap.data() || {};
  const storyTitle = String(story.title || "Hikaye").trim();
  const storyCover = String(story.coverUrl || story.img || "").trim();
  const inviterName = String(
    callerData.name || story.authorName || callerData.username || "Yazar",
  ).trim();
  const inviterPic = String(
    callerData.profilePic || callerData.photoURL || story.authorImage || "",
  ).trim();
  const inviteeName = String(
    targetData.name || targetData.username || "Yazar",
  ).trim();
  const inviteeUsername = String(targetData.username || "").trim();
  const inviteePic = String(
    targetData.profilePic || targetData.photoURL || "",
  ).trim();

  await inviteRef.set({
    storyId,
    storyTitle,
    storyCover,
    inviterId: story.authorId,
    inviterName,
    inviterPic,
    inviteeId: targetUserId,
    inviteeName,
    inviteeUsername,
    inviteePic,
    status: "pending",
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  await createIdempotentNotification({
    targetUserId,
    docId: `coauthor_invite_${inviteId}_${Date.now()}`,
    senderId: story.authorId,
    senderName: inviterName,
    senderImg: inviterPic,
    type: "co_author_invite",
    titleKey: "fnNotifCoAuthorInviteTitle",
    bodyKey: "fnNotifCoAuthorInviteBody",
    bodyVars: { inviterName, storyTitle },
    relatedId: storyId,
    storyId,
    storyTitle,
    extra: { inviteId, inviteStatus: "pending" },
  });

  return { success: true, inviteId, inviteeName };
});

exports.cancelCoAuthorInvite = onCall(async (request) => {
  const callerUid = verifyUser(request);
  const inviteId = String(request.data?.inviteId || "").trim();
  if (!inviteId) {
    throw new HttpsError("invalid-argument", "Davet kimliği gerekli.");
  }

  const inviteRef = db.collection("coauthor_invites").doc(inviteId);
  const [inviteSnap, callerSnap] = await Promise.all([
    inviteRef.get(),
    db.collection("users").doc(callerUid).get(),
  ]);
  if (!inviteSnap.exists) {
    throw new HttpsError("not-found", "Davet bulunamadı.");
  }
  const invite = inviteSnap.data() || {};
  const callerData = callerSnap.data() || {};
  const isAdminUser = callerData.role === "admin" || callerData.isAdmin === true;
  if (invite.inviterId !== callerUid && !isAdminUser) {
    throw new HttpsError("permission-denied", "Bu daveti iptal etme yetkiniz yok.");
  }
  if (invite.status !== "pending") {
    return { success: true, status: invite.status };
  }

  await inviteRef.update({
    status: "cancelled",
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  });
  return { success: true, status: "cancelled" };
});

exports.respondToCoAuthorInvite = onCall(async (request) => {
  const callerUid = verifyUser(request);
  const inviteId = String(request.data?.inviteId || "").trim();
  const accept = request.data?.accept === true;
  if (!inviteId) {
    throw new HttpsError("invalid-argument", "Davet kimliği gerekli.");
  }

  const inviteRef = db.collection("coauthor_invites").doc(inviteId);
  const result = await db.runTransaction(async (tx) => {
    const inviteSnap = await tx.get(inviteRef);
    if (!inviteSnap.exists) {
      throw new HttpsError("not-found", "Davet bulunamadı.");
    }
    const invite = inviteSnap.data() || {};
    if (invite.inviteeId !== callerUid) {
      throw new HttpsError("permission-denied", "Bu davet size ait değil.");
    }
    if (invite.status !== "pending") {
      return {
        alreadyHandled: true,
        status: invite.status,
        storyId: invite.storyId,
        inviterId: invite.inviterId,
        storyTitle: invite.storyTitle || "Hikaye",
        inviteeName: invite.inviteeName || "Yazar",
      };
    }

    const storyRef = db.collection("stories").doc(String(invite.storyId || ""));
    const [storySnap, userSnap] = await Promise.all([
      tx.get(storyRef),
      tx.get(db.collection("users").doc(callerUid)),
    ]);
    if (!storySnap.exists) {
      throw new HttpsError("not-found", "Hikaye artık mevcut değil.");
    }
    const story = storySnap.data() || {};
    const userData = userSnap.data() || {};
    const liveName = String(
      userData.name || invite.inviteeName || userData.username || "Yazar",
    ).trim();
    const livePic = String(
      userData.profilePic || userData.photoURL || invite.inviteePic || "",
    ).trim();

    if (!accept) {
      tx.update(inviteRef, {
        status: "declined",
        respondedAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      return {
        alreadyHandled: false,
        status: "declined",
        storyId: invite.storyId,
        inviterId: story.authorId,
        storyTitle: story.title || invite.storyTitle || "Hikaye",
        inviteeName: liveName,
        inviteePic: livePic,
      };
    }

    const prevCoIds = Array.isArray(story.coAuthorIds) ?
      story.coAuthorIds.filter((x) => typeof x === "string" && x) : [];
    const nextCoIds = prevCoIds.includes(callerUid) ?
      prevCoIds : [...prevCoIds, callerUid];

    // Normalize coAuthorNames into canonical Map<uid, name>
    const prevNamesMap = {};
    if (story.coAuthorNames && !Array.isArray(story.coAuthorNames) &&
      typeof story.coAuthorNames === "object") {
      for (const [k, v] of Object.entries(story.coAuthorNames)) {
        if (nextCoIds.includes(k) && typeof v === "string" && v.trim()) {
          prevNamesMap[k] = v.trim();
        }
      }
    } else if (Array.isArray(story.coAuthorNames)) {
      prevCoIds.forEach((uid, i) => {
        const n = story.coAuthorNames[i];
        if (typeof n === "string" && n.trim()) prevNamesMap[uid] = n.trim();
      });
    }
    prevNamesMap[callerUid] = liveName;

    const colors = buildCoAuthorColorMap(
      story.authorId,
      nextCoIds,
      story.coAuthorColors || {},
    );

    const prevList = Array.isArray(story.coAuthorList) ? story.coAuthorList : [];
    const listByUid = {};
    for (const entry of prevList) {
      if (entry && typeof entry.uid === "string") listByUid[entry.uid] = entry;
    }
    listByUid[callerUid] = {
      uid: callerUid,
      name: liveName,
      photoUrl: livePic,
      color: colors[callerUid],
    };
    const nextList = nextCoIds.map((uid) => ({
      uid,
      name: prevNamesMap[uid] || listByUid[uid]?.name || "Ortak Yazar",
      photoUrl: listByUid[uid]?.photoUrl || "",
      color: colors[uid] || CO_AUTHOR_PALETTE[1],
    }));

    tx.update(storyRef, {
      coAuthorIds: nextCoIds,
      coAuthorNames: prevNamesMap,
      coAuthorList: nextList,
      coAuthorColors: colors,
      isDuet: nextCoIds.length > 0,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    tx.update(inviteRef, {
      status: "accepted",
      inviteeName: liveName,
      inviteePic: livePic,
      respondedAt: admin.firestore.FieldValue.serverTimestamp(),
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      alreadyHandled: false,
      status: "accepted",
      storyId: invite.storyId,
      inviterId: story.authorId,
      storyTitle: story.title || invite.storyTitle || "Hikaye",
      inviteeName: liveName,
      inviteePic: livePic,
      assignedColor: colors[callerUid],
    };
  });

  if (!result.alreadyHandled && result.inviterId) {
    await createIdempotentNotification({
      targetUserId: result.inviterId,
      docId: `coauthor_resp_${inviteId}_${result.status}_${Date.now()}`,
      senderId: callerUid,
      senderName: result.inviteeName,
      senderImg: result.inviteePic || "",
      type: "co_author_response",
      titleKey: result.status === "accepted" ?
        "fnNotifCoAuthorAcceptedTitle" :
        "fnNotifCoAuthorDeclinedTitle",
      bodyKey: result.status === "accepted" ?
        "fnNotifCoAuthorAcceptedBody" :
        "fnNotifCoAuthorDeclinedBody",
      bodyVars: {
        inviteeName: result.inviteeName,
        storyTitle: result.storyTitle,
      },
      relatedId: result.storyId,
      storyId: result.storyId,
      storyTitle: result.storyTitle,
    });
  }

  return { success: true, ...result };
});

exports.removeCoAuthor = onCall(async (request) => {
  const callerUid = verifyUser(request);
  const storyId = String(request.data?.storyId || "").trim();
  const targetUserId = String(request.data?.targetUserId || callerUid).trim();
  if (!storyId || !targetUserId) {
    throw new HttpsError("invalid-argument", "Hikaye ve kullanıcı kimliği gerekli.");
  }

  const storyRef = db.collection("stories").doc(storyId);
  const callerSnap = await db.collection("users").doc(callerUid).get();
  const isAdminUser =
    callerSnap.data()?.role === "admin" || callerSnap.data()?.isAdmin === true;

  await db.runTransaction(async (tx) => {
    const storySnap = await tx.get(storyRef);
    if (!storySnap.exists) {
      throw new HttpsError("not-found", "Hikaye bulunamadı.");
    }
    const story = storySnap.data() || {};
    const isOwner = story.authorId === callerUid;
    const isSelfLeave = callerUid === targetUserId;
    if (!isOwner && !isSelfLeave && !isAdminUser) {
      throw new HttpsError("permission-denied", "Bu işlem için yetkiniz yok.");
    }

    const prevCoIds = Array.isArray(story.coAuthorIds) ?
      story.coAuthorIds.filter((x) => typeof x === "string" && x) : [];
    const nextCoIds = prevCoIds.filter((uid) => uid !== targetUserId);

    const nextNamesMap = {};
    if (story.coAuthorNames && !Array.isArray(story.coAuthorNames) &&
      typeof story.coAuthorNames === "object") {
      for (const [k, v] of Object.entries(story.coAuthorNames)) {
        if (nextCoIds.includes(k) && typeof v === "string" && v.trim()) {
          nextNamesMap[k] = v.trim();
        }
      }
    } else if (Array.isArray(story.coAuthorNames)) {
      prevCoIds.forEach((uid, i) => {
        if (uid !== targetUserId) {
          const n = story.coAuthorNames[i];
          if (typeof n === "string" && n.trim()) nextNamesMap[uid] = n.trim();
        }
      });
    }

    const nextColors = buildCoAuthorColorMap(
      story.authorId,
      nextCoIds,
      story.coAuthorColors || {},
    );
    const prevList = Array.isArray(story.coAuthorList) ? story.coAuthorList : [];
    const nextList = prevList
      .filter((e) => e && e.uid !== targetUserId && nextCoIds.includes(e.uid))
      .map((e) => ({
        ...e,
        color: nextColors[e.uid] || e.color || CO_AUTHOR_PALETTE[1],
      }));

    tx.update(storyRef, {
      coAuthorIds: nextCoIds,
      coAuthorNames: nextNamesMap,
      coAuthorList: nextList,
      coAuthorColors: nextColors,
      isDuet: nextCoIds.length > 0,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    const inviteRef = db.collection("coauthor_invites").doc(`${storyId}_${targetUserId}`);
    const inviteSnap = await tx.get(inviteRef);
    if (inviteSnap.exists) {
      tx.update(inviteRef, {
        status: isSelfLeave ? "left" : "removed",
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }
  });

  return { success: true, storyId, removedUserId: targetUserId };
});

/**
 * Atomic, tamper-proof writer subscription handler.
 * - Reads authoritative price from the writer's profile server-side (never trusts client price).
 * - Clamps against the anti-abuse ceiling (max 150 TL -> 75 Codex Coins for TR & Global).
 * - Prevents accidental double-billing (>3 days left) and seamlessly extends remaining days
 *   when renewing inside the 3-day pre-expiry window.
 */
exports.subscribeToWriter = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { writerId, coinPrice, expectedCoinPrice } = request.data || {};
  if (typeof writerId !== "string" || !writerId || writerId === readerId) {
    throw new HttpsError("invalid-argument", "Abonelik bilgileri geçersiz.");
  }

  const clientExpected = expectedCoinPrice !== undefined ?
    Number(expectedCoinPrice) :
    (coinPrice !== undefined ? Number(coinPrice) : null);

  const economy = await getEconomyConfig(db);
  const bounds = getEffectiveWriterSubBounds(economy);
  const readerRef = db.collection("users").doc(readerId);
  const writerRef = db.collection("users").doc(writerId);
  const readerSubRef = readerRef.collection("activeSubscriptions").doc(writerId);
  const writerSubRef = writerRef.collection("subscribers").doc(readerId);

  return db.runTransaction(async (transaction) => {
    const [readerDoc, writerDoc, existingSubDoc] = await Promise.all([
      transaction.get(readerRef),
      transaction.get(writerRef),
      transaction.get(readerSubRef),
    ]);
    if (!readerDoc.exists || !writerDoc.exists) {
      throw new HttpsError("not-found", "Okuyucu veya yazar bulunamadı.");
    }

    const readerData = readerDoc.data() || {};
    const writerData = writerDoc.data() || {};
    if (writerData.isSubscribedAuthor !== true) {
      throw new HttpsError(
        "failed-precondition",
        "Bu yazar için abonelik sistemi henüz aktif değil.",
      );
    }

    // Authoritative server-side price, strictly clamped to anti-abuse bounds (5..75 Coins)
    const authorPrice = resolveWriterSubCoinPrice(writerData, economy);
    if (
      authorPrice < bounds.minCoins ||
      authorPrice > bounds.maxCoins
    ) {
      throw new HttpsError(
        "failed-precondition",
        "Yazarın abonelik ücreti izin verilen sınırların dışında.",
      );
    }

    // Guard against bait-and-switch or client price tampering
    if (
      clientExpected !== null &&
      Number.isFinite(clientExpected) &&
      Math.floor(clientExpected) !== authorPrice
    ) {
      return {
        success: false,
        error: "PRICE_CHANGED",
        currentPrice: authorPrice,
      };
    }

    // Double-billing guard & seamless 3-day renewal extension
    const nowMs = Date.now();
    const renewalWindowMs = 3 * 24 * 60 * 60 * 1000;
    let existingExpMs = null;
    let firstSubscribedAt = admin.firestore.FieldValue.serverTimestamp();
    if (existingSubDoc.exists) {
      const existingData = existingSubDoc.data() || {};
      const rawExp = existingData.expiryDate;
      const parsedExp = typeof rawExp?.toMillis === "function" ?
        rawExp.toMillis() :
        Date.parse(String(rawExp || ""));
      if (Number.isFinite(parsedExp) && parsedExp > nowMs) {
        if (parsedExp - nowMs > renewalWindowMs) {
          return {
            success: false,
            error: "ALREADY_SUBSCRIBED",
            expiryDate: new Date(parsedExp).toISOString(),
          };
        }
        existingExpMs = parsedExp;
        if (existingData.firstSubscribedAt || existingData.subscribedAt) {
          firstSubscribedAt =
            existingData.firstSubscribedAt || existingData.subscribedAt;
        }
      }
    }

    const writerName = String(
      writerData.name || writerData.username || writerData.displayName ||
      "Codex Author",
    ).trim();
    const writerPic = String(
      writerData.profilePic || writerData.profilePicUrl || "",
    );
    const writerIsFounding = writerData.isFoundingAuthor === true;
    const spend = splitCoinSpend(readerData, authorPrice, economy, {
      isFoundingAuthor: writerIsFounding,
    });
    if (!spend.ok) {
      return { success: false, error: "INSUFFICIENT_FUNDS", currentPrice: authorPrice };
    }

    const baseMs = existingExpMs && existingExpMs > nowMs ? existingExpMs : nowMs;
    const expiryDate = new Date(baseMs + 30 * 24 * 60 * 60 * 1000);
    const expiryTs = admin.firestore.Timestamp.fromDate(expiryDate);
    const netCoins = spend.netAuthorCoins;

    const readerUpdates = buildReaderSpendUpdates(admin, spend, {
      "stats.gifts_sent": admin.firestore.FieldValue.increment(1),
    });
    transaction.update(readerRef, readerUpdates);

    transaction.update(
      writerRef,
      buildAuthorEarningUpdates(admin, spend, "subscription", 1, {
        "stats.subscriptionCoins": admin.firestore.FieldValue.increment(netCoins),
        "stats.total_sales": admin.firestore.FieldValue.increment(1),
      }),
    );

    // Public-safe subscription metadata (visible in user's public "Subscriptions" profile tab)
    transaction.set(readerSubRef, {
      writerId: writerId,
      writerName: writerName,
      writerPic: writerPic,
      subscribedAt: admin.firestore.FieldValue.serverTimestamp(),
      firstSubscribedAt: firstSubscribedAt,
      expiryDate: expiryTs,
      status: "active",
      price: authorPrice,
      reminder3dSentFor: null,
    });

    // Writer-private active subscriber record (powers the writer-only "Abonen" badge)
    transaction.set(writerSubRef, {
      readerId: readerId,
      readerName: readerData.name || readerData.username ||
        readerData.displayName || "Anonim",
      readerPic: readerData.profilePic || readerData.profilePicUrl || "",
      subscribedAt: admin.firestore.FieldValue.serverTimestamp(),
      firstSubscribedAt: firstSubscribedAt,
      expiryDate: expiryTs,
      status: "active",
      price: authorPrice,
    });

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      readerName: String(
        readerData.name || readerData.username || readerData.displayName || "Bir Okur",
      ).trim(),
      authorId: writerId,
      amount: authorPrice,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: netCoins,
      earnedNetTL: spend.earnedNetTL,
      earnedNetUSD: spend.earnedNetUSD,
      paidPoolTL: spend.paidPoolTL,
      platformFeeTL: spend.platformFeeTL,
      platformFeePct: spend.platformFeePct,
      isFoundingAuthor: writerIsFounding,
      coinOrigin: spend.coinOrigin,
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      type: "writer_subscription",
      renewed: Boolean(existingExpMs),
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      renewed: Boolean(existingExpMs),
      price: authorPrice,
      expiryDate: expiryDate.toISOString(),
    };
  });
});

/**
 * Atomic story patronage pledge handler (replaces client story stats write).
 */
exports.becomePatron = onCall(async (request) => {
  const uid = verifyUser(request);
  const { storyId, storyTitle, tier, coinAmount } = request.data || {};
  const validTiers = { silver: 100, gold: 250, diamond: 500 };
  const minCoins = validTiers[tier];

  if (typeof storyId !== "string" || !storyId || !minCoins ||
    !Number.isInteger(coinAmount) || coinAmount < minCoins ||
    coinAmount > 100000) {
    throw new HttpsError(
      "invalid-argument",
      "Destekçi paketi bilgileri geçersiz.",
    );
  }

  const economy = await getEconomyConfig(db);
  const userRef = db.collection("users").doc(uid);
  const storyRef = db.collection("stories").doc(storyId);
  const patronRef = storyRef.collection("patrons").doc(uid);

  return db.runTransaction(async (transaction) => {
    const [userDoc, storyDoc, patronDoc] = await Promise.all([
      transaction.get(userRef),
      transaction.get(storyRef),
      transaction.get(patronRef),
    ]);
    if (!userDoc.exists || !storyDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı veya hikaye bulunamadı.");
    }

    const userData = userDoc.data() || {};
    const storyData = storyDoc.data() || {};
    const authorId = storyData.authorId;
    let authorRef = null;
    let authorDoc = null;
    if (typeof authorId === "string" && authorId && authorId !== uid) {
      authorRef = db.collection("users").doc(authorId);
      authorDoc = await transaction.get(authorRef);
    }
    const authorIsFounding = authorDoc?.exists && authorDoc.data()?.isFoundingAuthor === true;
    const spend = splitCoinSpend(userData, coinAmount, economy, {
      isFoundingAuthor: authorIsFounding,
    });
    if (!spend.ok) {
      return { success: false, error: "INSUFFICIENT_FUNDS" };
    }

    const netCoins = spend.netAuthorCoins;
    const coSplitsMap = storyData.coAuthorRevenueSplits && typeof storyData.coAuthorRevenueSplits === "object"
      ? storyData.coAuthorRevenueSplits : {};
    const coAuthorIds = Array.isArray(storyData.coAuthorIds) ? storyData.coAuthorIds : [];
    const validSplits = [];
    let totalCoPct = 0;
    for (const coUid of coAuthorIds) {
      if (coUid && coUid !== authorId && coUid !== uid) {
        const pct = Math.min(80, Math.max(0, Number(coSplitsMap[coUid] || 0)));
        if (pct > 0 && totalCoPct + pct <= 80) {
          validSplits.push({ uid: coUid, pct });
          totalCoPct += pct;
        }
      }
    }
    const primaryRatio = (100 - totalCoPct) / 100;
    const primaryAuthorNet = round2(netCoins * primaryRatio);

    const patronUserUpdates = buildReaderSpendUpdates(admin, spend, {
      "stats.gifts_sent": admin.firestore.FieldValue.increment(1),
    });
    transaction.update(userRef, patronUserUpdates);

    if (authorRef && authorDoc && authorDoc.exists) {
      transaction.update(
        authorRef,
        buildAuthorEarningUpdates(admin, spend, "tip", primaryRatio, {
          "stats.total_sales": admin.firestore.FieldValue.increment(1),
        }),
      );
    }
    for (const sp of validSplits) {
      const coRatio = sp.pct / 100;
      const coShare = round2(netCoins * coRatio);
      if (coShare > 0) {
        transaction.set(
          db.collection("users").doc(sp.uid),
          buildAuthorEarningMergeObject(admin, spend, "co_author", coRatio),
          { merge: true },
        );
        const coTxRef = db.collection("transactions").doc();
        transaction.set(coTxRef, {
          userId: uid,
          readerId: uid,
          readerName: String(userData.name || userData.username || "Reader").trim(),
          authorId: sp.uid,
          storyId,
          storyTitle: typeof storyTitle === "string" ? storyTitle : (storyData.title || ""),
          tier,
          amount: coinAmount,
          paidCoinsSpent: spend.paidSpent,
          bonusCoinsSpent: spend.bonusSpent,
          netAmount: coShare,
          earnedNetTL: round2(spend.earnedNetTL * coRatio),
          earnedNetUSD: round2(spend.earnedNetUSD * coRatio),
          platformFeeTL: round2(spend.platformFeeTL * coRatio),
          platformFeePct: spend.platformFeePct,
          isFoundingAuthor: authorIsFounding,
          coinOrigin: spend.coinOrigin,
          splitPct: sp.pct,
          payoutRateTL: economy.coinPayoutTL,
          payoutRateUSD: economy.coinPayoutUSD,
          type: "co_author_share",
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      }
    }

    transaction.set(patronRef, {
      userId: uid,
      userName: userData.name || userData.username || "Reader",
      userAvatar: userData.profilePic || userData.profileImg ||
        userData.avatarUrl || "",
      tier: tier,
      coins: admin.firestore.FieldValue.increment(coinAmount),
      pledgedAt: admin.firestore.FieldValue.serverTimestamp(),
      storyTitle: typeof storyTitle === "string" ?
        storyTitle : (storyData.title || ""),
    }, { merge: true });

    const storyUpdates = {
      patronagePool: admin.firestore.FieldValue.increment(coinAmount),
    };
    if (!patronDoc.exists) {
      storyUpdates.patronCount = admin.firestore.FieldValue.increment(1);
    }
    transaction.update(storyRef, storyUpdates);

    const resolvedStoryTitle = typeof storyTitle === "string" && storyTitle.trim() ?
      storyTitle.trim() :
      String(storyData.title || storyData.name || "Story");
    const readerDisplayName = String(
      userData.name || userData.username || "Reader",
    ).trim();

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: uid,
      readerId: uid,
      readerName: readerDisplayName,
      readerUsername: String(userData.username || "").trim(),
      authorId: authorId || "",
      storyId: storyId,
      storyTitle: resolvedStoryTitle,
      tier: tier,
      amount: coinAmount,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: primaryAuthorNet,
      grossNetAmount: netCoins,
      ...(validSplits.length > 0 ? { coAuthorSplits: validSplits } : {}),
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      type: "patronage",
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    if (typeof authorId === "string" && authorId) {
      recordStoryRevenueInTransaction({
        transaction,
        db,
        storyId,
        chapterId: "",
        authorId,
        grossCoins: coinAmount,
        paidSpent: spend.paidSpent,
        bonusSpent: spend.bonusSpent,
        netAuthorCoins: netCoins,
        payoutRateTL: economy.coinPayoutTL,
        payoutRateUSD: economy.coinPayoutUSD,
        kind: "patronage",
      });
    }

    return { success: true, coinsContributed: coinAmount };
  });
});

exports.unlockChapter = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { storyId, chapterId } = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
    typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError("invalid-argument", "Hikaye ve bölüm gerekli.");
  }

  const economy = await getEconomyConfig(db);

  return db.runTransaction(async (transaction) => {
    const userRef = db.collection("users").doc(readerId);
    const storyRef = db.collection("stories").doc(storyId);
    const chapterRef = storyRef.collection("chapters").doc(chapterId);
    // Sort by publishedDate with projection (never reads full chapter body)
    const chaptersQuery = storyRef
      .collection("chapters")
      .orderBy("publishedDate")
      .select("publishedDate", "title", "order", "chapterNumber");

    const [userDoc, storyDoc, chapterDoc, chaptersSnap] = await Promise.all([
      transaction.get(userRef),
      transaction.get(storyRef),
      transaction.get(chapterRef),
      transaction.get(chaptersQuery),
    ]);
    if (!userDoc.exists || !storyDoc.exists || !chapterDoc.exists) {
      throw new HttpsError(
        "not-found",
        "Kullanıcı, hikaye veya bölüm bulunamadı.",
      );
    }

    const story = storyDoc.data();
    const authorId = story.authorId;
    const authorRef = db.collection("users").doc(authorId || "__invalid__");
    const authorDoc = authorId ? await transaction.get(authorRef) : null;
    if (!authorId || !authorDoc || !authorDoc.exists || authorId === readerId) {
      throw new HttpsError("failed-precondition", "Hikaye yazarı geçersiz.");
    }
    const rawChapterPrice = Number.isInteger(story.customChapterPrice) ?
      story.customChapterPrice : 5;
    const minChapterPrice = Math.max(1, Number(economy.minChapterPrice || 1));
    const maxChapterPrice = Math.max(minChapterPrice, Number(economy.maxChapterPrice || 100));
    const price = Math.min(maxChapterPrice, Math.max(minChapterPrice, rawChapterPrice));
    if (story.isOriginal !== true || story.isPaid === false || rawChapterPrice < 1 || rawChapterPrice > maxChapterPrice) {
      throw new HttpsError(
        "failed-precondition",
        `Bu bölüm ücretli olarak açılamaz (maks. ${maxChapterPrice} Coin).`,
      );
    }

    const chapterIndex =
      chaptersSnap.docs.findIndex((doc) => doc.id === chapterId);
    const freeChapters = Number.isInteger(story.freeChapters) ?
      Math.max(0, story.freeChapters) : 3;
    if (chapterIndex < 0 || chapterIndex < freeChapters) {
      throw new HttpsError(
        "failed-precondition",
        "Bu bölüm ücretsiz veya geçersiz.",
      );
    }

    const userData = userDoc.data();
    const unlockKey = `${storyId}_${chapterId}`;
    const unlockedMap = userData.unlockedChapters || {};
    if (unlockedMap[unlockKey] === true || unlockedMap[unlockKey] != null) {
      return { success: true, message: "Zaten açık." };
    }

    const authorIsFounding = authorDoc.data()?.isFoundingAuthor === true;
    const spend = splitCoinSpend(userData, price, economy, {
      isFoundingAuthor: authorIsFounding,
    });
    if (!spend.ok) {
      return {
        success: false,
        error: "INSUFFICIENT_FUNDS",
        message: "Yetersiz bakiye.",
      };
    }

    const netAuthorCoins = spend.netAuthorCoins;
    const readerUpdates = buildReaderSpendUpdates(admin, spend, {
      [`unlockedChapters.${unlockKey}`]: true,
    });
    transaction.update(userRef, readerUpdates);

    // Optional Co-Author Revenue Split (capped <= 50% total split to co-authors)
    const splits = story.coAuthorRevenueSplits && typeof story.coAuthorRevenueSplits === "object" ?
      story.coAuthorRevenueSplits : {};
    const validSplits = [];
    let totalCoPct = 0;
    const coAuthorIds = Array.isArray(story.coAuthorIds) ? story.coAuthorIds : [];
    for (const coUid of coAuthorIds) {
      const pct = Math.max(0, Math.min(50, Number(splits[coUid] || 0)));
      if (coUid && coUid !== authorId && pct > 0 && totalCoPct + pct <= 50) {
        totalCoPct += pct;
        validSplits.push({ uid: coUid, pct });
      }
    }
    const primaryRatio = 1 - totalCoPct / 100;
    const primaryAuthorNet = round2(netAuthorCoins * primaryRatio);
    transaction.update(
      authorRef,
      buildAuthorEarningUpdates(admin, spend, "sales", primaryRatio, {
        "stats.total_sales": admin.firestore.FieldValue.increment(1),
      }),
    );
    for (const sp of validSplits) {
      const coRatio = sp.pct / 100;
      const coShare = round2(netAuthorCoins * coRatio);
      if (coShare > 0) {
        transaction.set(
          db.collection("users").doc(sp.uid),
          buildAuthorEarningMergeObject(admin, spend, "co_author", coRatio),
          { merge: true },
        );
        const coTxRef = db.collection("transactions").doc();
        transaction.set(coTxRef, {
          userId: readerId,
          readerId: readerId,
          readerName: userData.name || userData.username || "Reader",
          authorId: sp.uid,
          storyId: storyId,
          chapterId: chapterId,
          storyTitle: story.title || story.name || "Story",
          chapterTitle: chapterDoc.data().title || "",
          amount: price,
          paidCoinsSpent: spend.paidSpent,
          bonusCoinsSpent: spend.bonusSpent,
          netAmount: coShare,
          earnedNetTL: round2(spend.earnedNetTL * coRatio),
          earnedNetUSD: round2(spend.earnedNetUSD * coRatio),
          platformFeeTL: round2(spend.platformFeeTL * coRatio),
          platformFeePct: spend.platformFeePct,
          isFoundingAuthor: authorIsFounding,
          coinOrigin: spend.coinOrigin,
          splitPct: sp.pct,
          payoutRateTL: economy.coinPayoutTL,
          payoutRateUSD: economy.coinPayoutUSD,
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
          type: "co_author_share",
        });
      }
    }

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      readerName: userData.name || userData.username || "Reader",
      authorId: authorId,
      storyId: storyId,
      chapterId: chapterId,
      storyTitle: story.title || story.name || "Story",
      chapterTitle: chapterDoc.data().title || "",
      amount: price,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: primaryAuthorNet,
      grossNetAmount: netAuthorCoins,
      earnedNetTL: round2(spend.earnedNetTL * primaryRatio),
      earnedNetUSD: round2(spend.earnedNetUSD * primaryRatio),
      paidPoolTL: round2(spend.paidPoolTL * primaryRatio),
      platformFeeTL: round2(spend.platformFeeTL * primaryRatio),
      platformFeePct: spend.platformFeePct,
      isFoundingAuthor: authorIsFounding,
      coinOrigin: spend.coinOrigin,
      ...(validSplits.length > 0 ? { coAuthorSplits: validSplits } : {}),
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      type: "purchase",
    });

    recordStoryRevenueInTransaction({
      transaction,
      db,
      storyId,
      chapterId,
      authorId,
      grossCoins: price,
      paidSpent: spend.paidSpent,
      bonusSpent: spend.bonusSpent,
      netAuthorCoins,
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      kind: "single_unlock",
    });

    return {
      success: true,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAuthorCoins,
    };
  });
});

exports.purchaseStory = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { storyId } = request.data || {};
  if (typeof storyId !== "string" || !storyId) {
    throw new HttpsError("invalid-argument", "Hikaye gerekli.");
  }
  const economy = await getEconomyConfig(db);
  const userRef = db.collection("users").doc(readerId);
  const storyRef = db.collection("stories").doc(storyId);
  const purchaseRef = db.collection("purchases").doc();

  return db.runTransaction(async (transaction) => {
    const [userDoc, storyDoc, chaptersSnap] = await Promise.all([
      transaction.get(userRef),
      transaction.get(storyRef),
      transaction.get(
        storyRef.collection("chapters")
          .orderBy("publishedDate")
          .select("publishedDate", "title"),
      ),
    ]);
    if (!userDoc.exists || !storyDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı veya hikaye bulunamadı.");
    }
    const userData = userDoc.data();
    const story = storyDoc.data();
    const authorId = story.authorId;
    if (story.isOriginal !== true || story.isPaid === false || typeof authorId !== "string" ||
      !authorId || authorId === readerId) {
      throw new HttpsError("failed-precondition", "Bu hikaye satın alınamaz.");
    }
    const freeChapters = Number.isInteger(story.freeChapters) ?
      Math.max(0, story.freeChapters) : 3;
    const minChapterPrice = Math.max(1, Number(economy.minChapterPrice || 1));
    const maxChapterPrice = Math.max(minChapterPrice, Number(economy.maxChapterPrice || 100));
    const pricePerChapter = Number.isInteger(story.customChapterPrice) ?
      story.customChapterPrice : 5;
    const discount = Number.isInteger(story.buyAllDiscount) ?
      Math.min(50, Math.max(0, story.buyAllDiscount)) : 20;
    if (pricePerChapter < minChapterPrice || pricePerChapter > maxChapterPrice) {
      throw new HttpsError("failed-precondition", "Hikaye fiyatı geçersiz.");
    }
    const unlocked = userData.unlockedChapters || {};
    const chaptersToUnlock = chaptersSnap.docs.slice(freeChapters)
      .filter((chapter) => unlocked[`${storyId}_${chapter.id}`] == null);
    if (chaptersToUnlock.length === 0) {
      return { success: true, alreadyUnlocked: true, price: 0 };
    }
    const price = Math.max(
      1,
      Math.round(chaptersToUnlock.length * pricePerChapter * (1 - discount / 100)),
    );
    const authorRef = db.collection("users").doc(authorId);
    const authorDoc = await transaction.get(authorRef);
    if (!authorDoc.exists) {
      throw new HttpsError("not-found", "Yazar bulunamadı.");
    }
    const authorIsFounding = authorDoc.data()?.isFoundingAuthor === true;
    const spend = splitCoinSpend(userData, price, economy, {
      isFoundingAuthor: authorIsFounding,
    });
    if (!spend.ok) {
      return { success: false, error: "INSUFFICIENT_FUNDS", price: price };
    }

    const netAuthorCoins = spend.netAuthorCoins;
    const userUpdates = buildReaderSpendUpdates(admin, spend);
    for (const chapter of chaptersToUnlock) {
      userUpdates[`unlockedChapters.${storyId}_${chapter.id}`] = {
        unlockedAt: admin.firestore.FieldValue.serverTimestamp(),
        method: "full_purchase",
      };
    }
    transaction.update(userRef, userUpdates);
    // Optional Co-Author Revenue Split (capped <= 50% total split to co-authors)
    const bulkSplits = story.coAuthorRevenueSplits && typeof story.coAuthorRevenueSplits === "object" ?
      story.coAuthorRevenueSplits : {};
    const validBulkSplits = [];
    let totalBulkCoPct = 0;
    const bulkCoAuthorIds = Array.isArray(story.coAuthorIds) ? story.coAuthorIds : [];
    for (const coUid of bulkCoAuthorIds) {
      const pct = Math.max(0, Math.min(50, Number(bulkSplits[coUid] || 0)));
      if (coUid && coUid !== authorId && pct > 0 && totalBulkCoPct + pct <= 50) {
        totalBulkCoPct += pct;
        validBulkSplits.push({ uid: coUid, pct });
      }
    }
    const primaryBulkRatio = 1 - totalBulkCoPct / 100;
    const primaryBulkNet = round2(netAuthorCoins * primaryBulkRatio);
    transaction.update(
      authorRef,
      buildAuthorEarningUpdates(admin, spend, "sales", primaryBulkRatio, {
        "stats.total_sales": admin.firestore.FieldValue.increment(1),
      }),
    );
    for (const sp of validBulkSplits) {
      const coRatio = sp.pct / 100;
      const coShare = round2(netAuthorCoins * coRatio);
      if (coShare > 0) {
        transaction.set(
          db.collection("users").doc(sp.uid),
          buildAuthorEarningMergeObject(admin, spend, "co_author", coRatio),
          { merge: true },
        );
        const coTxRef = db.collection("transactions").doc();
        transaction.set(coTxRef, {
          userId: readerId,
          readerId: readerId,
          readerName: String(
            userData.name || userData.username || userData.displayName || "Reader",
          ).trim(),
          authorId: sp.uid,
          storyId: storyId,
          storyTitle: story.title || story.name || "Story",
          amount: price,
          paidCoinsSpent: spend.paidSpent,
          bonusCoinsSpent: spend.bonusSpent,
          netAmount: coShare,
          earnedNetTL: round2(spend.earnedNetTL * coRatio),
          earnedNetUSD: round2(spend.earnedNetUSD * coRatio),
          platformFeeTL: round2(spend.platformFeeTL * coRatio),
          platformFeePct: spend.platformFeePct,
          isFoundingAuthor: authorIsFounding,
          coinOrigin: spend.coinOrigin,
          splitPct: sp.pct,
          chaptersUnlocked: chaptersToUnlock.length,
          payoutRateTL: economy.coinPayoutTL,
          payoutRateUSD: economy.coinPayoutUSD,
          type: "co_author_share",
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      }
    }
    transaction.set(purchaseRef, {
      userId: readerId,
      storyId: storyId,
      storyTitle: story.title || story.name || "Story",
      authorId: authorId,
      price: price,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: primaryBulkNet,
      grossNetAmount: netAuthorCoins,
      earnedNetTL: round2(spend.earnedNetTL * primaryBulkRatio),
      earnedNetUSD: round2(spend.earnedNetUSD * primaryBulkRatio),
      platformFeeTL: round2(spend.platformFeeTL * primaryBulkRatio),
      platformFeePct: spend.platformFeePct,
      isFoundingAuthor: authorIsFounding,
      coinOrigin: spend.coinOrigin,
      chaptersUnlocked: chaptersToUnlock.length,
      type: "full_purchase",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      readerName: String(
        userData.name || userData.username || userData.displayName || "Reader",
      ).trim(),
      authorId: authorId,
      storyId: storyId,
      storyTitle: story.title || story.name || "Story",
      amount: price,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: primaryBulkNet,
      grossNetAmount: netAuthorCoins,
      earnedNetTL: round2(spend.earnedNetTL * primaryBulkRatio),
      earnedNetUSD: round2(spend.earnedNetUSD * primaryBulkRatio),
      paidPoolTL: round2(spend.paidPoolTL * primaryBulkRatio),
      platformFeeTL: round2(spend.platformFeeTL * primaryBulkRatio),
      platformFeePct: spend.platformFeePct,
      isFoundingAuthor: authorIsFounding,
      coinOrigin: spend.coinOrigin,
      ...(validBulkSplits.length > 0 ? { coAuthorSplits: validBulkSplits } : {}),
      chaptersUnlocked: chaptersToUnlock.length,
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      type: "full_purchase",
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    recordStoryRevenueInTransaction({
      transaction,
      db,
      storyId,
      chapterId: null,
      authorId,
      grossCoins: price,
      paidSpent: spend.paidSpent,
      bonusSpent: spend.bonusSpent,
      netAuthorCoins,
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      kind: "bulk_purchase",
      chaptersUnlocked: chaptersToUnlock.length,
    });
    return { success: true, price: price };
  });
});

/**
 * Returns protected chapter content after server paywall verification.
 */
exports.getChapterContent = onCall(async (request) => {
  const uid = verifyUser(request);
  const { storyId, chapterId } = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
    typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError(
      "invalid-argument",
      "Hikaye ve bölüm kimliği gerekli.",
    );
  }

  const storyRef = db.collection("stories").doc(storyId);
  const chapterRef = storyRef.collection("chapters").doc(chapterId);
  const privateRef = chapterRef.collection("private").doc("content");

  const [storyDoc, chapterDoc, privateDoc] = await Promise.all([
    storyRef.get(),
    chapterRef.get(),
    privateRef.get(),
  ]);
  if (!storyDoc.exists || !chapterDoc.exists) {
    throw new HttpsError("not-found", "Hikaye veya bölüm bulunamadı.");
  }

  const story = storyDoc.data() || {};
  const chapter = chapterDoc.data() || {};
  let cachedUserDoc = null;
  const getCallerUser = async () => {
    if (!cachedUserDoc) {
      cachedUserDoc = await db.collection("users").doc(uid).get();
    }
    return cachedUserDoc.data() || {};
  };
  const callerData = await getCallerUser();
  const callerClaims = request.auth?.token || {};
  const isAdminUser =
    callerClaims.admin === true ||
    callerClaims.role === "admin" ||
    callerData.role === "admin" ||
    callerData.isAdmin === true;
  const isStaffOrAuthor = isAdminUser || isAuthorOrCoauthor(story, uid);

  if (!isStaffOrAuthor && (
    story.isPublished !== true ||
    story.moderationHidden === true ||
    chapter.moderationHidden === true
  )) {
    throw new HttpsError(
      "permission-denied",
      "Bu içerik şu anda okuyuculara açık değil.",
    );
  }

  if (chapter.isPremiumOnly === true && !isStaffOrAuthor) {
    const userData = await getCallerUser();
    const authorId = String(story.authorId || "");
    let isActiveSub = false;
    if (authorId) {
      const subDoc = await db
        .collection("users")
        .doc(uid)
        .collection("activeSubscriptions")
        .doc(authorId)
        .get();
      if (subDoc.exists) {
        const exp = subDoc.data()?.expiryDate;
        const expMs = typeof exp?.toMillis === "function" ?
          exp.toMillis() :
          Date.parse(String(exp || ""));
        if (Number.isFinite(expMs) && expMs > Date.now()) {
          isActiveSub = true;
        }
      }
    }
    if (!isAdminUser && !isActiveSub && !hasActivePremium(userData)) {
      throw new HttpsError(
        "permission-denied",
        "Bu bölüm yalnızca yazar abonelerine veya CODEX PRO üyelerine açıktır.",
      );
    }
  }

  if (story.isOriginal === true && story.isPaid !== false && !isStaffOrAuthor) {
    const freeChapters = Number.isInteger(story.freeChapters) ?
      Math.max(0, story.freeChapters) : 3;
    const orderSnap = await storyRef
      .collection("chapters")
      .orderBy("publishedDate")
      .select("publishedDate")
      .get();
    const idx = orderSnap.docs.findIndex((d) => d.id === chapterId);
    if (idx < 0 || idx >= freeChapters) {
      if (!uid) {
        throw new HttpsError(
          "unauthenticated",
          "Ücretli bölümü okumak için giriş yapmalısınız.",
        );
      }
      const userData = await getCallerUser();
      const unlocked = userData.unlockedChapters || {};
      const isAdminUser =
        userData.role === "admin" || userData.isAdmin === true;
      if (!isAdminUser && unlocked[`${storyId}_${chapterId}`] == null) {
        throw new HttpsError(
          "permission-denied",
          "Bu bölümü okumak için kilidini açmalısınız.",
        );
      }
    }
  }

  const privateData = privateDoc.exists ? (privateDoc.data() || {}) : null;
  const resolvedContent = privateData ? privateData.content : chapter.content;
  const resolvedParagraphAuthors = Array.isArray(privateData?.paragraphAuthors) ?
    privateData.paragraphAuthors :
    (Array.isArray(chapter.paragraphAuthors) ? chapter.paragraphAuthors : []);
  return {
    title: chapter.title || "",
    content: resolvedContent ?? "",
    paragraphAuthors: resolvedParagraphAuthors,
    authorId: String(chapter.authorId || story.authorId || ""),
    lastEditedBy: String(chapter.lastEditedBy || ""),
  };
});

/**
 * Admin migration: moves paid `isOriginal` chapter bodies to `private/content`.
 */
exports.migratePaidChapterContent = onCall(async (request) => {
  await requireAdmin(request);
  const batchLimit = Number.isInteger(request.data?.limit) ?
    Math.min(100, Math.max(1, request.data.limit)) : 50;
  const startAfterId = typeof request.data?.startAfterId === "string" ?
    request.data.startAfterId : null;

  let query = db
    .collection("stories")
    .where("isOriginal", "==", true)
    .orderBy(admin.firestore.FieldPath.documentId())
    .limit(batchLimit);
  if (startAfterId) query = query.startAfter(startAfterId);

  const storiesSnap = await query.get();
  let movedChapters = 0;

  for (const storyDoc of storiesSnap.docs) {
    const freeChapters = Number.isInteger(storyDoc.data()?.freeChapters) ?
      Math.max(0, storyDoc.data().freeChapters) : 3;
    const chaptersSnap = await storyDoc.ref
      .collection("chapters")
      .orderBy("publishedDate")
      .get();

    let batch = db.batch();
    let ops = 0;
    for (let i = freeChapters; i < chaptersSnap.docs.length; i++) {
      const chDoc = chaptersSnap.docs[i];
      const chData = chDoc.data() || {};
      if (chData.content != null) {
        batch.set(
          chDoc.ref.collection("private").doc("content"),
          {
            content: chData.content,
            migratedAt: admin.firestore.FieldValue.serverTimestamp(),
          },
          { merge: true },
        );
        batch.update(chDoc.ref, {
          content: admin.firestore.FieldValue.delete(),
          hasPrivateContent: true,
          isPaidLocked: true,
        });
        movedChapters++;
        ops += 2;
        if (ops >= 400) {
          await batch.commit();
          batch = db.batch();
          ops = 0;
        }
      }
    }
    if (ops > 0) await batch.commit();
  }

  return {
    processedStories: storiesSnap.docs.length,
    movedChapters: movedChapters,
    nextStartAfterId: storiesSnap.docs.length === batchLimit ?
      storiesSnap.docs[storiesSnap.docs.length - 1].id : null,
    hasMore: storiesSnap.docs.length === batchLimit,
  };
});

exports.giftChapter = onCall(async (request) => {
  const senderId = verifyUser(request);
  const { receiverId, storyId, chapterId } = request.data || {};
  if (typeof receiverId !== "string" || !receiverId ||
    receiverId === senderId ||
    typeof storyId !== "string" || !storyId ||
    typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError("invalid-argument", "Hediye bilgileri geçersiz.");
  }
  const economy = await getEconomyConfig(db);
  const senderRef = db.collection("users").doc(senderId);
  const receiverRef = db.collection("users").doc(receiverId);
  const storyRef = db.collection("stories").doc(storyId);
  const chapterRef = storyRef.collection("chapters").doc(chapterId);
  const giftRef = db.collection("gift_transactions").doc();
  return db.runTransaction(async (transaction) => {
    const [senderDoc, receiverDoc, storyDoc, chapterDoc] = await Promise.all([
      transaction.get(senderRef),
      transaction.get(receiverRef),
      transaction.get(storyRef),
      transaction.get(chapterRef),
    ]);
    if (!senderDoc.exists || !receiverDoc.exists ||
      !storyDoc.exists || !chapterDoc.exists) {
      throw new HttpsError(
        "not-found",
        "Kullanıcı, hikaye veya bölüm bulunamadı.",
      );
    }
    const story = storyDoc.data();
    const chData = chapterDoc.data() || {};
    const authorId = story.authorId;
    const maxChapterPrice = Number(economy.maxChapterPrice || 100);
    const price = Number.isInteger(story.customChapterPrice) ?
      story.customChapterPrice : 5;
    const freeChapters = Number.isFinite(Number(story.freeChapters))
      ? Math.max(0, Number(story.freeChapters))
      : 3;
    const chIndex = Number.isFinite(Number(chData.index ?? chData.order))
      ? Number(chData.index ?? chData.order)
      : 999;
    const isChapterFree = chData.isPaidLocked === false || (chData.isPaidLocked !== true && chIndex < freeChapters);
    if (story.isOriginal !== true || story.isPaid === false || isChapterFree ||
      typeof authorId !== "string" || !authorId || price < 1 || price > maxChapterPrice) {
      throw new HttpsError(
        "failed-precondition",
        "CHAPTER_NOT_GIFTABLE",
      );
    }
    const receiverData = receiverDoc.data();
    const unlockKey = `${storyId}_${chapterId}`;
    if (receiverData.unlockedChapters?.[unlockKey] != null) {
      return { success: false, error: "ALREADY_OWNED" };
    }
    const senderData = senderDoc.data();
    const authorRef = db.collection("users").doc(authorId);
    let authorDoc;
    if (authorId === senderId) {
      authorDoc = senderDoc;
    } else if (authorId === receiverId) {
      authorDoc = receiverDoc;
    } else {
      authorDoc = await transaction.get(authorRef);
    }
    if (!authorDoc.exists) {
      throw new HttpsError("not-found", "Yazar bulunamadı.");
    }
    const authorIsFounding = authorDoc.data()?.isFoundingAuthor === true;
    const spend = splitCoinSpend(senderData, price, economy, {
      isFoundingAuthor: authorIsFounding,
    });
    if (!spend.ok) return { success: false, error: "INSUFFICIENT_FUNDS" };

    const netAuthorCoins = spend.netAuthorCoins;
    const senderUpdates = buildReaderSpendUpdates(admin, spend, {
      "stats.gifts_sent": admin.firestore.FieldValue.increment(1),
    });
    transaction.update(senderRef, senderUpdates);
    transaction.update(receiverRef, {
      [`unlockedChapters.${unlockKey}`]: {
        unlockedAt: admin.firestore.FieldValue.serverTimestamp(),
        giftedBy: senderId,
        giftedByName: senderData.name || senderData.username || "Bir Okur",
      },
    });
    if (authorId !== senderId) {
      const giftSplits = story.coAuthorRevenueSplits && typeof story.coAuthorRevenueSplits === "object" ?
        story.coAuthorRevenueSplits : {};
      const validGiftSplits = [];
      let totalGiftCoPct = 0;
      const giftCoIds = Array.isArray(story.coAuthorIds) ? story.coAuthorIds : [];
      for (const coUid of giftCoIds) {
        const pct = Math.max(0, Math.min(50, Number(giftSplits[coUid] || 0)));
        if (coUid && coUid !== authorId && pct > 0 && totalGiftCoPct + pct <= 50) {
          totalGiftCoPct += pct;
          validGiftSplits.push({ uid: coUid, pct });
        }
      }
      const primaryGiftRatio = 1 - totalGiftCoPct / 100;
      const primaryGiftNet = round2(netAuthorCoins * primaryGiftRatio);
      transaction.update(
        authorRef,
        buildAuthorEarningUpdates(admin, spend, "sales", primaryGiftRatio, {
          "stats.total_sales": admin.firestore.FieldValue.increment(1),
        }),
      );
      const giftAuthorTxRef = db.collection("transactions").doc();
      transaction.set(giftAuthorTxRef, {
        userId: senderId,
        readerId: senderId,
        readerName: senderData.name || senderData.username || "Reader",
        receiverId: receiverId,
        authorId: authorId,
        storyId: storyId,
        chapterId: chapterId,
        storyTitle: story.title || story.name || "Story",
        chapterTitle: chData.title || "",
        amount: price,
        paidCoinsSpent: spend.paidSpent,
        bonusCoinsSpent: spend.bonusSpent,
        netAmount: primaryGiftNet,
        grossNetAmount: netAuthorCoins,
        earnedNetTL: round2(spend.earnedNetTL * primaryGiftRatio),
        earnedNetUSD: round2(spend.earnedNetUSD * primaryGiftRatio),
        paidPoolTL: round2(spend.paidPoolTL * primaryGiftRatio),
        platformFeeTL: round2(spend.platformFeeTL * primaryGiftRatio),
        platformFeePct: spend.platformFeePct,
        isFoundingAuthor: authorIsFounding,
        coinOrigin: spend.coinOrigin,
        payoutRateTL: economy.coinPayoutTL,
        payoutRateUSD: economy.coinPayoutUSD,
        type: "gift_chapter",
        timestamp: admin.firestore.FieldValue.serverTimestamp(),
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      for (const sp of validGiftSplits) {
        const coRatio = sp.pct / 100;
        const coShare = round2(netAuthorCoins * coRatio);
        if (coShare > 0) {
          transaction.set(
            db.collection("users").doc(sp.uid),
            buildAuthorEarningMergeObject(admin, spend, "co_author", coRatio),
            { merge: true },
          );
          const coGiftTxRef = db.collection("transactions").doc();
          transaction.set(coGiftTxRef, {
            userId: senderId,
            readerId: senderId,
            readerName: senderData.name || senderData.username || "Reader",
            authorId: sp.uid,
            storyId: storyId,
            chapterId: chapterId,
            storyTitle: story.title || story.name || "Story",
            chapterTitle: chData.title || "",
            amount: price,
            paidCoinsSpent: spend.paidSpent,
            bonusCoinsSpent: spend.bonusSpent,
            netAmount: coShare,
            earnedNetTL: round2(spend.earnedNetTL * coRatio),
            earnedNetUSD: round2(spend.earnedNetUSD * coRatio),
            platformFeeTL: round2(spend.platformFeeTL * coRatio),
            platformFeePct: spend.platformFeePct,
            isFoundingAuthor: authorIsFounding,
            coinOrigin: spend.coinOrigin,
            splitPct: sp.pct,
            payoutRateTL: economy.coinPayoutTL,
            payoutRateUSD: economy.coinPayoutUSD,
            type: "co_author_share",
            timestamp: admin.firestore.FieldValue.serverTimestamp(),
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
          });
        }
      }
    }
    transaction.set(giftRef, {
      senderId: senderId,
      senderName: senderData.name || senderData.username || "Reader",
      receiverId: receiverId,
      storyId: storyId,
      chapterId: chapterId,
      chapterTitle: chData.title || "",
      storyTitle: story.title || story.name || "Story",
      price: price,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: netAuthorCoins,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    if (authorId !== senderId) {
      recordStoryRevenueInTransaction({
        transaction,
        db,
        storyId,
        chapterId,
        authorId,
        grossCoins: price,
        paidSpent: spend.paidSpent,
        bonusSpent: spend.bonusSpent,
        netAuthorCoins,
        payoutRateTL: economy.coinPayoutTL,
        payoutRateUSD: economy.coinPayoutUSD,
        kind: "gift",
      });
    }
    return { success: true, price: price };
  });
});

exports.sendTip = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { authorId, amount, storyId, storyTitle, chapterTitle } = request.data || {};
  if (typeof authorId !== "string" || !authorId || authorId === readerId ||
    !Number.isInteger(amount) || amount < 1 || amount > 10000) {
    throw new HttpsError(
      "invalid-argument",
      "Bahşiş tutarı veya yazar geçersiz.",
    );
  }

  const economy = await getEconomyConfig(db);

  return db.runTransaction(async (transaction) => {
    const userRef = db.collection("users").doc(readerId);
    const authorRef = db.collection("users").doc(authorId);
    const [userDoc, authorDoc] = await Promise.all([
      transaction.get(userRef),
      transaction.get(authorRef),
    ]);
    if (!userDoc.exists || !authorDoc.exists) {
      throw new HttpsError("not-found", "Gönderen veya yazar bulunamadı.");
    }
    const userData = userDoc.data();
    const authorIsFounding = authorDoc.data()?.isFoundingAuthor === true;
    const spend = splitCoinSpend(userData, amount, economy, {
      isFoundingAuthor: authorIsFounding,
    });

    if (!spend.ok) {
      return {
        success: false,
        error: "INSUFFICIENT_FUNDS",
        message: "Yetersiz bakiye.",
      };
    }

    const netAuthorCoins = spend.netAuthorCoins;
    const tipperUpdates = buildReaderSpendUpdates(admin, spend, {
      "stats.gifts_sent": admin.firestore.FieldValue.increment(1),
    });
    transaction.update(userRef, tipperUpdates);

    transaction.update(
      authorRef,
      buildAuthorEarningUpdates(admin, spend, "tip", 1),
    );

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      readerName: userData.name || "Okuyucu",
      authorId: authorId,
      ...(typeof storyId === "string" && storyId ? { storyId } : {}),
      storyTitle: storyTitle || "Genel",
      chapterTitle: chapterTitle || "Bahşiş",
      amount: amount,
      paidCoinsSpent: spend.paidSpent,
      bonusCoinsSpent: spend.bonusSpent,
      netAmount: netAuthorCoins,
      earnedNetTL: spend.earnedNetTL,
      earnedNetUSD: spend.earnedNetUSD,
      paidPoolTL: spend.paidPoolTL,
      platformFeeTL: spend.platformFeeTL,
      platformFeePct: spend.platformFeePct,
      isFoundingAuthor: authorIsFounding,
      coinOrigin: spend.coinOrigin,
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      type: "tip",
    });
    recordStoryRevenueInTransaction({
      transaction,
      db,
      storyId: typeof storyId === "string" && storyId ? storyId : null,
      chapterId: null,
      authorId,
      grossCoins: amount,
      paidSpent: spend.paidSpent,
      bonusSpent: spend.bonusSpent,
      netAuthorCoins,
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      kind: "tip",
    });

    return { success: true };
  });
});

// ==========================================
// 2. GÜNCELLENMİŞ v2 BİLDİRİM FONKSİYONLARI
// ==========================================

const STORY_NOTIFICATION_TYPES = new Set([
  "story",
  "like",
  "comment",
  "inline_comment",
  "chapter",
  "new_chapter",
  "new_story",
  "story_like",
  "library_add",
  "gift",
  "gift_chapter",
  "co_author_invite",
  "like_comment",
  "patron",
  "tip",
  "purchase",
  "full_purchase",
  "smart_discovery",
]);

/**
 * Safely deletes a Firebase Storage file by download URL if it belongs to this project's bucket.
 * @param {string} rawUrl Download URL stored in Firestore.
 */
async function deleteStorageUrlIfOwned(rawUrl) {
  if (!rawUrl || typeof rawUrl !== "string") return;
  try {
    const bucket = admin.storage().bucket();
    const bucketName = bucket.name;
    const match = rawUrl.match(/\/b\/([^/]+)\/o\/([^?]+)/);
    if (!match) return;
    if (match[1] !== bucketName) return;
    const objectPath = decodeURIComponent(match[2]);
    if (objectPath) {
      await bucket.file(objectPath).delete({ ignoreNotFound: true });
    }
  } catch (err) {
    console.warn("Storage cleanup skipped:", err?.message || err);
  }
}

/**
 * Paginated Firestore query runner (safe batches for cascade delete/sync).
 * @param {FirebaseFirestore.Query} baseQuery Base Firestore query.
 * @param {Function} handler Async handler called with each batch of docs.
 */
async function paginateQueryBatch(baseQuery, handler, pageSize = 200) {
  let lastDoc = null;
  while (true) {
    let q = baseQuery.limit(pageSize);
    if (lastDoc) q = q.startAfter(lastDoc);
    const snap = await q.get();
    if (snap.empty) break;
    await handler(snap.docs);
    if (snap.docs.length < pageSize) break;
    lastDoc = snap.docs[snap.docs.length - 1];
  }
}

/**
 * Creates a deterministic in-app notification via `.create()` (ignoring ALREADY_EXISTS).
 * @param {object} params Notification fields.
 */
async function createIdempotentNotification({
  targetUserId,
  docId,
  senderId,
  senderName = "",
  senderImg = "",
  type = "info",
  title = "",
  body = "",
  titleKey = "",
  titleVars = null,
  bodyKey = "",
  bodyVars = null,
  targetLang = "",
  relatedId = "",
  storyId = "",
  storyTitle = "",
  chapterId = "",
  chapterTitle = "",
  postId = "",
  extra = {},
}) {
  if (!targetUserId || !docId || targetUserId === senderId) return false;
  try {
    let lang = targetLang ? normalizeNotifLang(targetLang) : "";
    if (!lang && (titleKey || bodyKey || !senderName || !title)) {
      const targetDoc = await db.collection("users").doc(targetUserId).get()
        .catch(() => null);
      lang = extractUserLang(targetDoc?.data());
    }
    lang = lang || "en";

    const enrichVars = (v) => {
      if (!v || typeof v !== "object") return {};
      const out = { ...v };
      for (const k of [
        "senderName",
        "likerName",
        "readerName",
        "followerName",
        "inviteeName",
      ]) {
        if (k in out && !out[k]) {
          out[k] = getNotifText(lang, "fnNotifDefaultReader");
        }
      }
      for (const k of ["inviterName", "authorName"]) {
        if (k in out && !out[k]) {
          out[k] = getNotifText(lang, "fnNotifDefaultAuthor");
        }
      }
      if ("storyTitle" in out && !out.storyTitle) {
        out.storyTitle = getNotifText(lang, "fnNotifDefaultStory");
      }
      if ("chapterTitle" in out && !out.chapterTitle) {
        out.chapterTitle = getNotifText(lang, "fnNotifDefaultChapter");
      }
      return out;
    };

    const resolvedSenderName = String(
      senderName || getNotifText(lang, "fnNotifDefaultReader"),
    );
    const resolvedTitle = titleKey
      ? getNotifText(lang, titleKey, enrichVars(titleVars))
      : String(title || getNotifText(lang, "fnNotifDefaultTitle"));
    const resolvedBody = bodyKey
      ? getNotifText(lang, bodyKey, enrichVars(bodyVars))
      : String(body || "");

    await db
      .collection("users")
      .doc(targetUserId)
      .collection("notifications")
      .doc(docId)
      .create({
        senderId: String(senderId || "system"),
        senderName: resolvedSenderName,
        senderImg: String(senderImg || ""),
        type: String(type || "info"),
        title: resolvedTitle,
        body: resolvedBody,
        relatedId: String(relatedId || storyId || postId || ""),
        ...(storyId ? { storyId: String(storyId) } : {}),
        ...(storyTitle ? { storyTitle: String(storyTitle) } : {}),
        ...(chapterId ? { chapterId: String(chapterId) } : {}),
        ...(chapterTitle ? { chapterTitle: String(chapterTitle) } : {}),
        ...(postId ? { postId: String(postId) } : {}),
        ...extra,
        isRead: false,
        needsUnreadIncrement: true,
        timestamp: admin.firestore.FieldValue.serverTimestamp(),
      });
    return true;
  } catch (err) {
    if (err.code === 6 || String(err.message || "").includes("ALREADY_EXISTS")) {
      return false;
    }
    console.error(`Notification create error (${targetUserId}/${docId}):`, err);
    return false;
  }
}

/**
 * Extracts `@username` handles and notifies mentioned users deterministically.
 */
async function notifyMentionedUsers({
  content,
  mentionContext,
  senderId,
  senderName,
  senderImg,
  relatedId,
  storyId = "",
  chapterId = "",
  docIdPrefix,
}) {
  if (!content || typeof content !== "string") return;
  const handles = new Set();
  const re = /@([a-zA-Z0-9_.-]{2,32})/g;
  let m;
  while ((m = re.exec(content)) !== null) {
    handles.add(m[1].toLowerCase());
    if (handles.size >= 10) break;
  }
  if (handles.size === 0) return;

  const snippet = content.length > 60 ? `${content.slice(0, 60)}...` : content;
  for (const h of handles) {
    try {
      let snap = await db
        .collection("users")
        .where("username", "==", `@${h}`)
        .limit(1)
        .get();
      if (snap.empty) {
        snap = await db
          .collection("users")
          .where("username", "==", h)
          .limit(1)
          .get();
      }
      if (snap.empty) continue;
      const targetDoc = snap.docs[0];
      if (targetDoc.id === senderId) continue;

      await createIdempotentNotification({
        targetUserId: targetDoc.id,
        targetLang: extractUserLang(targetDoc.data()),
        docId: `${docIdPrefix}_mention_${targetDoc.id}`,
        senderId,
        senderName,
        senderImg,
        type: "mention",
        titleKey: "fnNotifMentionTitle",
        bodyKey: "fnNotifMentionBody",
        bodyVars: { senderName, snippet },
        relatedId,
        storyId,
        chapterId,
        extra: { mentionContext },
      });
    } catch (err) {
      console.warn(`Mention lookup error (@${h}):`, err?.message || err);
    }
  }
}

const PERMANENT_FCM_ERROR_CODES = new Set([
  "messaging/registration-token-not-registered",
  "messaging/invalid-argument",
  "messaging/invalid-registration-token",
  "messaging/mismatched-credential",
  "messaging/unregistered",
]);

/**
 * Extracts all unique non-empty FCM device tokens stored on a user document.
 * @param {object} userData Firestore user document data.
 * @return {string[]} Unique FCM registration tokens.
 */
function extractUserTokens(userData) {
  if (!userData || typeof userData !== "object") return [];
  const tokens = new Set();
  if (Array.isArray(userData.fcmTokens)) {
    for (const token of userData.fcmTokens) {
      if (typeof token === "string" && token.trim()) {
        tokens.add(token.trim());
      }
    }
  }
  if (typeof userData.fcmToken === "string" && userData.fcmToken.trim()) {
    tokens.add(userData.fcmToken.trim());
  }
  return Array.from(tokens);
}

/**
 * Removes permanently invalid FCM tokens from a user document.
 * @param {string} userId Target user UID.
 * @param {string[]} badTokens Invalid tokens reported by FCM.
 * @param {string=} currentSingleToken Legacy fcmToken value on user doc.
 */
async function cleanupStaleUserTokens(userId, badTokens, currentSingleToken) {
  if (!userId || !Array.isArray(badTokens) || badTokens.length === 0) return;
  try {
    const updates = {
      fcmTokens: admin.firestore.FieldValue.arrayRemove(...badTokens),
    };
    if (currentSingleToken && badTokens.includes(currentSingleToken)) {
      updates.fcmToken = admin.firestore.FieldValue.delete();
    }
    await db.collection("users").doc(userId).update(updates);
  } catch (err) {
    console.warn(`Token temizleme hatası (${userId}):`, err);
  }
}

/**
 * Sends a multi-device push notification (iOS APNs + Android high-priority)
 * with dead-token pruning and retry queue fallback for transient failures.
 * @param {object} params Dispatch options.
 * @return {Promise<object>} Delivery summary.
 */
async function sendMulticastToTokens({
  userId,
  tokens,
  legacySingleToken,
  title,
  body,
  imageUrl = "",
  data = {},
  badgeCount = 1,
  channelId = "high_importance_channel",
  queueOnTransientFailure = true,
}) {
  if (!Array.isArray(tokens) || tokens.length === 0) {
    return {
      sent: 0,
      noToken: true,
      invalidTokens: [],
      transientTokens: [],
      errors: [],
    };
  }

  const safeImageUrl =
    typeof imageUrl === "string" && /^https?:\/\//i.test(imageUrl.trim()) ?
      imageUrl.trim() :
      "";

  const sanitizedData = { click_action: "FLUTTER_NOTIFICATION_CLICK" };
  for (const [k, v] of Object.entries(data)) {
    sanitizedData[k] = String(v == null ? "" : v);
  }
  if (!sanitizedData.title && title) sanitizedData.title = String(title);
  if (!sanitizedData.body && body) sanitizedData.body = String(body);

  const androidNotification = {
    sound: "default",
    channelId: channelId || "high_importance_channel",
    priority: "max",
    visibility: "public",
    defaultSound: true,
    defaultVibrateTimings: true,
    color: "#E84A27",
    ...(safeImageUrl ? { imageUrl: safeImageUrl } : {}),
  };
  if (typeof badgeCount === "number" && Number.isFinite(badgeCount)) {
    androidNotification.notificationCount = Math.max(0, Math.round(badgeCount));
  }

  const permanentBadTokens = [];
  const transientTokens = [];
  const errorDetails = [];
  let sentCount = 0;

  const dispatchChunk = async (tokenChunk) => {
    const resp = await admin.messaging().sendEachForMulticast({
      tokens: tokenChunk,
      notification: {
        title,
        body,
        ...(safeImageUrl ? { imageUrl: safeImageUrl } : {}),
      },
      data: sanitizedData,
      apns: {
        headers: {
          "apns-push-type": "alert",
          "apns-priority": "10",
          "apns-expiration": String(Math.floor(Date.now() / 1000) + 86400),
        },
        payload: {
          aps: {
            alert: { title, body },
            badge: typeof badgeCount === "number" ? Math.max(0, badgeCount) : 1,
            sound: "default",
            "mutable-content": 1,
          },
        },
        ...(safeImageUrl ? { fcmOptions: { imageUrl: safeImageUrl } } : {}),
      },
      android: {
        priority: "high",
        ttl: 86400 * 1000,
        notification: androidNotification,
      },
      webpush: {
        notification: {
          title,
          body,
          ...(safeImageUrl ? { image: safeImageUrl } : {}),
        },
      },
    });

    const chunkTransient = [];
    resp.responses.forEach((item, idx) => {
      if (item.success) {
        sentCount++;
      } else {
        const errCode = item.error?.code || "unknown";
        const errMsg = item.error?.message || String(item.error || "");
        const failedToken = tokenChunk[idx];
        errorDetails.push({ code: errCode, message: errMsg });
        if (PERMANENT_FCM_ERROR_CODES.has(errCode)) {
          permanentBadTokens.push(failedToken);
        } else {
          chunkTransient.push(failedToken);
        }
      }
    });
    return chunkTransient;
  };

  for (let i = 0; i < tokens.length; i += 500) {
    const chunk = tokens.slice(i, i + 500);
    const firstPassTransient = await dispatchChunk(chunk);
    if (firstPassTransient.length > 0) {
      await new Promise((resolve) => setTimeout(resolve, 400));
      const stillTransient = await dispatchChunk(firstPassTransient);
      transientTokens.push(...stillTransient);
    }
  }

  if (errorDetails.length > 0) {
    console.warn(
      `[FCM] Delivery warnings for user=${userId}: sent=${sentCount}/${tokens.length}, errors=${JSON.stringify(errorDetails.slice(0, 3))}`,
    );
  }

  if (permanentBadTokens.length > 0) {
    await cleanupStaleUserTokens(userId, permanentBadTokens, legacySingleToken);
  }

  if (transientTokens.length > 0 && queueOnTransientFailure) {
    try {
      await db.collection("notification_retry_queue").add({
        userId,
        tokens: transientTokens,
        title,
        body,
        imageUrl: safeImageUrl,
        data: sanitizedData,
        badgeCount: typeof badgeCount === "number" ? badgeCount : 1,
        channelId: channelId || "high_importance_channel",
        status: "pending",
        attempts: 1,
        nextAttemptAt: admin.firestore.Timestamp.fromMillis(
          Date.now() + 2 * 60 * 1000,
        ),
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    } catch (queueErr) {
      console.error("Bildirim retry kuyruğu yazma hatası:", queueErr);
    }
  }

  return {
    sent: sentCount,
    noToken: false,
    invalidTokens: permanentBadTokens,
    transientTokens,
    errors: errorDetails,
  };
}

exports.sendPushNotification = onDocumentCreated(
  "users/{userId}/notifications/{notificationId}",
  async (event) => {
    const userId = event.params.userId;
    const notificationData = event.data?.data();
    if (!notificationData) return null;

    try {
      const userRef = db.collection("users").doc(userId);
      const userDoc = await userRef.get();
      if (!userDoc.exists) return null;

      const userData = userDoc.data() || {};
      let currentBadgeCount = Number(userData.unreadCount || 0);

      if (notificationData.needsUnreadIncrement === true) {
        currentBadgeCount += 1;
        await userRef.update({
          unreadCount: admin.firestore.FieldValue.increment(1),
        });
      }

      const tokens = extractUserTokens(userData);
      const type = String(notificationData.type || "info");

      // Enforce user's 7-category granular notificationPrefs before pushing FCM
      const nPrefs = userData.notificationPrefs && typeof userData.notificationPrefs === "object"
        ? userData.notificationPrefs : null;
      if (nPrefs) {
        const lowerType = type.toLowerCase();
        const isCritical =
          lowerType.includes("live_support") ||
          lowerType.includes("security") ||
          lowerType.includes("withdrawal") ||
          lowerType === "admin";
        if (!isCritical) {
          let prefKey = null;
          if (lowerType === "chat" || lowerType === "direct_message" || lowerType === "message") {
            prefKey = "directMessages";
          } else if (lowerType.includes("club") || lowerType.includes("channel") || lowerType.includes("sprint") || lowerType.includes("poll")) {
            prefKey = "bookClubs";
          } else if (lowerType.includes("follow") || lowerType.includes("subscriber")) {
            prefKey = "followers";
          } else if (lowerType.includes("comment") || lowerType.includes("reply") || lowerType.includes("mention") || lowerType.includes("repost") || lowerType.includes("quote")) {
            prefKey = "comments";
          } else if (lowerType.includes("chapter") || lowerType.includes("story") || lowerType.includes("teaser")) {
            prefKey = "newChapters";
          } else if (lowerType.includes("announcement") || lowerType === "update" || lowerType === "curiosity" || lowerType === "system") {
            prefKey = "announcements";
          } else if (lowerType.includes("streak") || lowerType.includes("marathon") || lowerType.includes("growth")) {
            prefKey = "streak";
          }
          if (prefKey && nPrefs[prefKey] === false) {
            await event.data.ref.update({
              deliveryStatus: "muted_by_pref",
              mutedPrefKey: prefKey,
              needsUnreadIncrement: admin.firestore.FieldValue.delete(),
            }).catch(() => {});
            return { success: true, mutedByPref: prefKey };
          }
        }
      }
      const relatedId = String(notificationData.relatedId || "");
      const resolvedStoryId = String(
        notificationData.storyId ||
        (STORY_NOTIFICATION_TYPES.has(type) ||
          notificationData.mentionContext === "story_comment" ?
          relatedId :
          ""),
      );
      const resolvedChatId = String(
        notificationData.chatId || (type === "chat" ? relatedId : ""),
      );
      const title = String(notificationData.title || "Yeni Bildirim");
      const body = String(
        notificationData.body ||
        notificationData.message ||
        notificationData.content ||
        "Yeni bir etkileşim var.",
      );
      const imageUrl = String(
        notificationData.storyImg ||
        notificationData.coverUrl ||
        notificationData.imageUrl ||
        "",
      );
      const channelId = type === "chat" ?
        "chat_messages_channel" :
        "high_importance_channel";

      if (tokens.length === 0) {
        console.log(`[FCM] no_token for user=${userId} type=${type}`);
        await event.data.ref.update({
          deliveryStatus: "no_token",
          deliveryError: "NO_FCM_TOKEN_ON_USER_DOC",
          needsUnreadIncrement: admin.firestore.FieldValue.delete(),
        }).catch(() => { });
        return { success: false, reason: "no_token" };
      }

      const result = await sendMulticastToTokens({
        userId,
        tokens,
        legacySingleToken: userData.fcmToken,
        title,
        body,
        imageUrl,
        badgeCount: currentBadgeCount,
        channelId,
        data: {
          type,
          relatedId,
          storyId: resolvedStoryId,
          storyImg: imageUrl,
          chatId: resolvedChatId,
          chapterId: String(notificationData.chapterId || ""),
          discussionId: String(
            notificationData.discussionId ||
            (["discussion", "discussion_like", "discussion_comment", "discussion_reply", "discussion_repost", "reply", "repost"].includes(type) ?
              relatedId :
              ""),
          ),
          announcementId: String(
            notificationData.announcementId ||
            (type === "platform_announcement" ? relatedId : ""),
          ),
          clubId: String(
            notificationData.clubId ||
            (["book_club", "club_message", "club_invite"].includes(type) ? relatedId : ""),
          ),
          mentionContext: String(notificationData.mentionContext || ""),
          route: String(notificationData.route || ""),
          ticketId: String(
            notificationData.ticketId ||
            (["live_support_request", "live_support_reply"].includes(type) ? relatedId : ""),
          ),
          supportCategory: String(notificationData.supportCategory || ""),
          title,
          storyTitle: String(notificationData.storyTitle || ""),
          userId: String(notificationData.senderId || ""),
          senderId: String(notificationData.senderId || ""),
          senderImg: String(notificationData.senderImg || ""),
          click_action: "FLUTTER_NOTIFICATION_CLICK",
        },
      });

      const firstErr = Array.isArray(result.errors) && result.errors.length > 0 ?
        `${result.errors[0].code}: ${result.errors[0].message}`.slice(0, 240) :
        null;

      await event.data.ref.update({
        deliveryStatus: result.sent > 0 ?
          "delivered" :
          (result.transientTokens.length > 0 ? "retrying" : "failed"),
        deliveredDevices: result.sent,
        ...(firstErr && result.sent === 0 ? { deliveryError: firstErr } : {}),
        needsUnreadIncrement: admin.firestore.FieldValue.delete(),
      }).catch(() => { });

      return { success: result.sent > 0, ...result };
    } catch (error) {
      console.error(`Bildirim gönderme hatası (${userId}):`, error);
      return { error: error.message || String(error) };
    }
  },
);

/**
 * Retries transient FCM failures with exponential backoff (up to 3 attempts).
 */
exports.retryFailedNotifications = onSchedule(
  "every 30 minutes",
  async () => {
    const now = admin.firestore.Timestamp.now();
    const snap = await db.collection("notification_retry_queue")
      .where("status", "==", "pending")
      .where("nextAttemptAt", "<=", now)
      .limit(100)
      .get();

    if (snap.empty) return;

    for (const doc of snap.docs) {
      const item = doc.data() || {};
      const attempts = Number(item.attempts || 1);
      const userId = item.userId;
      const tokens = Array.isArray(item.tokens) ? item.tokens : [];
      if (!userId || tokens.length === 0) {
        await doc.ref.update({ status: "dropped" });
        continue;
      }

      const userDoc = await db.collection("users").doc(userId).get();
      const userData = userDoc.data() || {};
      const result = await sendMulticastToTokens({
        userId,
        tokens,
        legacySingleToken: userData.fcmToken,
        title: String(item.title || "Codex"),
        body: String(item.body || ""),
        data: item.data || {},
        badgeCount: Number(item.badgeCount || 1),
        channelId: String(item.channelId || "high_importance_channel"),
        queueOnTransientFailure: false,
      });

      if (result.sent > 0 || result.transientTokens.length === 0) {
        await doc.ref.update({
          status: result.sent > 0 ? "delivered" : "dropped_invalid_tokens",
          deliveredDevices: result.sent,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      } else if (attempts >= 3) {
        await doc.ref.update({
          status: "failed",
          attempts: attempts + 1,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      } else {
        const delayMs = attempts === 1 ? 5 * 60 * 1000 : 20 * 60 * 1000;
        await doc.ref.update({
          attempts: attempts + 1,
          tokens: result.transientTokens,
          nextAttemptAt: admin.firestore.Timestamp.fromMillis(
            Date.now() + delayMs,
          ),
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      }
    }
  },
);

/**
 * Guaranteed safety-net trigger for direct messages: creates deterministic
 * in-app notification if client disconnected before creating it.
 */
exports.onChatMessageCreated = onDocumentCreated(
  "chats/{chatId}/messages/{messageId}",
  async (event) => {
    const msg = event.data?.data();
    if (!msg) return null;

    const senderId = String(msg.senderId || "");
    const receiverId = String(msg.receiverId || "");
    if (!senderId || !receiverId || senderId === receiverId) return null;

    const { chatId, messageId } = event.params;
    const notifRef = db.collection("users").doc(receiverId)
      .collection("notifications").doc(`chat_msg_${messageId}`);

    try {
      const senderDoc = await db.collection("users").doc(senderId).get();
      const senderData = senderDoc.data() || {};
      const senderName = String(senderData.name || "New Message");
      const senderImg = String(senderData.profilePic || "");
      const type = String(msg.type || "text").toLowerCase();
      const rawContent = String(msg.content || "").trim();
      const looksLikeUrl = /^https?:\/\//i.test(rawContent);
      let body;
      if (type === "image") {
        body = "📷 Sent a photo";
      } else if (type === "audio" || type === "voice") {
        body = "🎤 Sent a voice message";
      } else if (type === "video") {
        body = "🎬 Sent a video";
      } else if (type === "story" || type === "teaser") {
        body = "✨ Shared a story";
      } else if (type === "quote") {
        body = "❝ Shared a quote";
      } else {
        body = looksLikeUrl ? "📎 Sent an attachment" : (rawContent || "New message");
      }

      await notifRef.create({
        senderId,
        title: senderName,
        body,
        type: "chat",
        senderName,
        senderImg,
        relatedId: chatId,
        chatId,
        isRead: false,
        needsUnreadIncrement: true,
        timestamp: admin.firestore.FieldValue.serverTimestamp(),
      });

      await db.collection("users").doc(receiverId).update({
        unreadMessagesCount: admin.firestore.FieldValue.increment(1),
      }).catch(() => { });
    } catch (err) {
      // ALREADY_EXISTS (code 6) means client ChatService already created it cleanly
      if (err.code !== 6 &&
        !String(err.message || "").includes("ALREADY_EXISTS")) {
        console.error("Chat message safety-net notification error:", err);
      }
    }
    return null;
  },
);

/**
 * Guaranteed safety-net trigger for story comments so the author is notified
 * even if the commenter loses network right after posting.
 */
exports.onStoryCommentCreated = onDocumentCreated(
  "stories/{storyId}/comments/{commentId}",
  async (event) => {
    const comment = event.data?.data();
    if (!comment) return null;

    const { storyId, commentId } = event.params;
    const commenterId = String(comment.userId || "");
    if (!commenterId) return null;

    try {
      const storyDoc = await db.collection("stories").doc(storyId).get();
      if (!storyDoc.exists) return null;
      const story = storyDoc.data() || {};
      const authorId = String(story.authorId || "");
      if (!authorId || authorId === commenterId) return null;

      const commenterName = String(comment.userName || "").trim();
      const text = String(comment.text || "").trim();
      // Shared deterministic docId prevents duplicate notifications when chapter comments mirror to stories/{storyId}/comments
      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `comment_notif_${commentId}`,
        senderId: commenterId,
        senderName: commenterName,
        senderImg: String(comment.userPic || ""),
        type: "comment",
        titleKey: "fnNotifNewCommentTitle",
        body: commenterName ? `${commenterName}: ${text}` : text,
        relatedId: storyId,
        storyId,
        storyTitle: String(story.title || ""),
        chapterId: String(comment.chapterId || ""),
      });

      await notifyMentionedUsers({
        content: text,
        mentionContext: "story_comment",
        senderId: commenterId,
        senderName: commenterName,
        senderImg: String(comment.userPic || ""),
        relatedId: storyId,
        storyId,
        chapterId: String(comment.chapterId || ""),
        docIdPrefix: `sc_${commentId}`,
      });
    } catch (err) {
      if (err.code !== 6 &&
        !String(err.message || "").includes("ALREADY_EXISTS")) {
        console.error("Story comment safety-net notification error:", err);
      }
    }
    return null;
  },
);

/**
 * Guarantees author + mention notifications for chapter comments (Web & Mobile).
 */
exports.onChapterCommentCreated = onDocumentCreated(
  "stories/{storyId}/chapters/{chapterId}/comments/{commentId}",
  async (event) => {
    const comment = event.data?.data();
    if (!comment) return null;
    const { storyId, chapterId, commentId } = event.params;
    const commenterId = String(comment.userId || "");
    if (!commenterId) return null;

    try {
      const storyDoc = await db.collection("stories").doc(storyId).get();
      if (!storyDoc.exists) return null;
      const story = storyDoc.data() || {};
      const authorId = String(story.authorId || "");
      const commenterName = String(comment.userName || "").trim();
      const commenterPic = String(comment.userPic || "");
      const text = String(comment.text || "").trim();
      const isInline = comment.paragraphIndex !== undefined &&
        comment.paragraphIndex !== null;

      if (authorId && authorId !== commenterId) {
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `comment_notif_${commentId}`,
          senderId: commenterId,
          senderName: commenterName,
          senderImg: commenterPic,
          type: isInline ? "inline_comment" : "comment",
          titleKey: isInline
            ? "fnNotifParagraphCommentTitle"
            : "fnNotifChapterCommentTitle",
          body: commenterName ? `${commenterName}: ${text}` : text,
          relatedId: storyId,
          storyId,
          storyTitle: String(story.title || ""),
          chapterId,
        });
      }

      await notifyMentionedUsers({
        content: text,
        mentionContext: "story_comment",
        senderId: commenterId,
        senderName: commenterName,
        senderImg: commenterPic,
        relatedId: storyId,
        storyId,
        chapterId,
        docIdPrefix: `cc_${commentId}`,
      });
    } catch (err) {
      console.error("onChapterCommentCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Guarantees parent commenter notification when anyone replies to a chapter comment (Web & Mobile).
 */
exports.onChapterCommentReplyCreated = onDocumentCreated(
  "stories/{storyId}/chapters/{chapterId}/comments/{commentId}/replies/{replyId}",
  async (event) => {
    const reply = event.data?.data();
    if (!reply) return null;
    const { storyId, chapterId, commentId, replyId } = event.params;
    const replierId = String(reply.userId || "").trim();
    if (!replierId) return null;
    try {
      const [parentSnap, storySnap] = await Promise.all([
        db.collection("stories").doc(storyId)
          .collection("chapters").doc(chapterId)
          .collection("comments").doc(commentId).get(),
        db.collection("stories").doc(storyId).get(),
      ]);
      const parentData = parentSnap.exists ? (parentSnap.data() || {}) : {};
      const parentUserId = String(parentData.userId || "").trim();
      const storyTitle = String(storySnap.data()?.title || "");
      const replierName = String(reply.userName || "").trim();
      const replierPic = String(reply.userPic || "");
      const text = String(reply.text || "").trim();

      if (parentUserId && parentUserId !== replierId) {
        await createIdempotentNotification({
          targetUserId: parentUserId,
          docId: `chapter_reply_${replyId}`,
          senderId: replierId,
          senderName: replierName,
          senderImg: replierPic,
          type: "reply",
          titleKey: "fnNotifNewReplyTitle",
          body: replierName ? `${replierName}: ${text}` : text,
          relatedId: storyId,
          storyId,
          storyTitle,
          chapterId,
        });
      }
    } catch (err) {
      console.error("onChapterCommentReplyCreated error:", err);
    }
    return null;
  },
);

/**
 * Guarantees notifications for inline paragraph comments (`inline_comments`).
 */
exports.onInlineCommentCreated = onDocumentCreated(
  "stories/{storyId}/chapters/{chapterId}/inline_comments/{inlineCommentId}",
  async (event) => {
    const comment = event.data?.data();
    if (!comment) return null;
    const { storyId, chapterId, inlineCommentId } = event.params;
    const commenterId = String(comment.userId || "");
    if (!commenterId) return null;

    try {
      const storyDoc = await db.collection("stories").doc(storyId).get();
      if (!storyDoc.exists) return null;
      const story = storyDoc.data() || {};
      const authorId = String(story.authorId || "");
      const commenterName = String(comment.userName || "").trim();
      const commenterPic = String(comment.userPic || "");
      const text = String(comment.text || "").trim();

      if (authorId && authorId !== commenterId) {
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `inline_comment_${inlineCommentId}`,
          senderId: commenterId,
          senderName: commenterName,
          senderImg: commenterPic,
          type: "inline_comment",
          titleKey: "fnNotifInlineCommentTitle",
          body: commenterName ? `${commenterName}: ${text}` : text,
          relatedId: storyId,
          storyId,
          storyTitle: String(story.title || ""),
          chapterId,
        });
      }

      await notifyMentionedUsers({
        content: text,
        mentionContext: "story_comment",
        senderId: commenterId,
        senderName: commenterName,
        senderImg: commenterPic,
        relatedId: storyId,
        storyId,
        chapterId,
        docIdPrefix: `ic_${inlineCommentId}`,
      });
    } catch (err) {
      console.error("onInlineCommentCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Notifies story author when a story receives a like (Web & Mobile).
 */
exports.onStoryLikeCreated = onDocumentCreated(
  "stories/{storyId}/likes/{userId}",
  async (event) => {
    const { storyId, userId } = event.params;
    try {
      const [storyDoc, likerDoc] = await Promise.all([
        db.collection("stories").doc(storyId).get(),
        db.collection("users").doc(userId).get(),
      ]);
      if (!storyDoc.exists) return null;
      const story = storyDoc.data() || {};
      const authorId = String(story.authorId || "");
      if (!authorId || authorId === userId) return null;
      const liker = likerDoc.data() || {};
      const likerName = String(liker.name || liker.username || "").trim();
      const likerImg = String(liker.profilePic || "");
      const storyTitle = String(story.title || "").trim();

      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `story_like_${storyId}_${userId}`,
        senderId: userId,
        senderName: likerName,
        senderImg: likerImg,
        type: "story_like",
        titleKey: "fnNotifStoryLikedTitle",
        bodyKey: "fnNotifStoryLikedBody",
        bodyVars: { likerName, storyTitle },
        relatedId: storyId,
        storyId,
        storyTitle,
      });
    } catch (err) {
      console.error("onStoryLikeCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Notifies story author when a chapter receives a like (Web & Mobile).
 */
exports.onChapterLikeCreated = onDocumentCreated(
  "stories/{storyId}/chapters/{chapterId}/chapter_likes/{userId}",
  async (event) => {
    const { storyId, chapterId, userId } = event.params;
    try {
      const [storyDoc, chapterDoc, likerDoc] = await Promise.all([
        db.collection("stories").doc(storyId).get(),
        db.collection("stories").doc(storyId).collection("chapters").doc(chapterId).get(),
        db.collection("users").doc(userId).get(),
      ]);
      if (!storyDoc.exists) return null;
      const story = storyDoc.data() || {};
      const authorId = String(story.authorId || "");
      if (!authorId || authorId === userId) return null;
      const liker = likerDoc.data() || {};
      const likerName = String(liker.name || liker.username || "").trim();
      const likerImg = String(liker.profilePic || "");
      const storyTitle = String(story.title || "").trim();
      const chapTitle = String(chapterDoc.data()?.title || "").trim();

      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `chap_like_${chapterId}_${userId}`,
        senderId: userId,
        senderName: likerName,
        senderImg: likerImg,
        type: "story_like",
        titleKey: "fnNotifChapterLikedTitle",
        bodyKey: "fnNotifChapterLikedBody",
        bodyVars: { likerName, storyTitle, chapterTitle: chapTitle },
        relatedId: storyId,
        storyId,
        storyTitle,
        chapterId,
        chapterTitle: chapTitle,
      });
    } catch (err) {
      console.error("onChapterLikeCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Notifies story author when a reader adds the story to their library.
 */
exports.onLibraryStoryAdded = onDocumentCreated(
  "users/{userId}/library/{storyId}",
  async (event) => {
    const { userId, storyId } = event.params;
    try {
      const [storyDoc, readerDoc] = await Promise.all([
        db.collection("stories").doc(storyId).get(),
        db.collection("users").doc(userId).get(),
      ]);
      if (!storyDoc.exists) return null;
      const story = storyDoc.data() || {};
      const authorId = String(story.authorId || "");
      if (!authorId || authorId === userId) return null;
      const reader = readerDoc.data() || {};
      const readerName = String(reader.name || reader.username || "").trim();
      const readerImg = String(reader.profilePic || "");
      const storyTitle = String(story.title || "").trim();

      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `lib_add_${storyId}_${userId}`,
        senderId: userId,
        senderName: readerName,
        senderImg: readerImg,
        type: "library_add",
        titleKey: "fnNotifLibraryAddedTitle",
        bodyKey: "fnNotifLibraryAddedBody",
        bodyVars: { readerName, storyTitle },
        relatedId: storyId,
        storyId,
        storyTitle,
      });
    } catch (err) {
      console.error("onLibraryStoryAdded notification error:", err);
    }
    return null;
  },
);

/**
 * Safety-net follower notification trigger for both Web and Mobile follows.
 */
exports.onFollowerCreated = onDocumentCreated(
  "users/{userId}/followers/{followerId}",
  async (event) => {
    const { userId, followerId } = event.params;
    if (!userId || !followerId || userId === followerId) return null;
    try {
      const followerDoc = await db.collection("users").doc(followerId).get();
      const fData = followerDoc.data() || {};
      const followerName = String(fData.name || fData.username || "").trim();
      const followerImg = String(fData.profilePic || "");

      await createIdempotentNotification({
        targetUserId: userId,
        docId: `follow_${userId}_${followerId}`,
        senderId: followerId,
        senderName: followerName,
        senderImg: followerImg,
        type: "follow",
        titleKey: "fnNotifNewFollowerTitle",
        titleVars: { followerName },
        bodyKey: "fnNotifNewFollowerBody",
        bodyVars: { followerName },
        relatedId: followerId,
      });
    } catch (err) {
      console.error("onFollowerCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Notifies discussion author on comment & handles @mentions.
 */
exports.onDiscussionCommentCreated = onDocumentCreated(
  "discussions/{postId}/comments/{commentId}",
  async (event) => {
    const comment = event.data?.data();
    if (!comment) return null;
    const { postId, commentId } = event.params;
    const authorId = String(comment.authorId || comment.userId || "");
    if (!authorId) return null;

    try {
      const postDoc = await db.collection("discussions").doc(postId).get();
      if (!postDoc.exists) return null;
      const post = postDoc.data() || {};
      const postOwnerId = String(post.authorId || "");
      const senderName = String(comment.authorName || comment.userName || "").trim();
      const senderImg = String(comment.authorImage || comment.userPic || "");
      const content = String(comment.content || comment.text || "").trim();

      if (postOwnerId && postOwnerId !== authorId) {
        await createIdempotentNotification({
          targetUserId: postOwnerId,
          docId: `disc_comment_${commentId}`,
          senderId: authorId,
          senderName,
          senderImg,
          type: "social_reply",
          titleKey: "fnNotifDiscussionCommentTitle",
          body: senderName ? `${senderName}: ${content}` : content,
          relatedId: postId,
          postId,
        });
      }

      await notifyMentionedUsers({
        content,
        mentionContext: "discussion_comment",
        senderId: authorId,
        senderName,
        senderImg,
        relatedId: postId,
        docIdPrefix: `dc_${commentId}`,
      });
    } catch (err) {
      console.error("onDiscussionCommentCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Notifies parent comment author when someone replies in a discussion thread.
 */
exports.onDiscussionReplyCreated = onDocumentCreated(
  "discussions/{postId}/comments/{commentId}/replies/{replyId}",
  async (event) => {
    const reply = event.data?.data();
    if (!reply) return null;
    const { postId, commentId, replyId } = event.params;
    const replierId = String(reply.authorId || reply.userId || "");
    if (!replierId) return null;

    try {
      const commentDoc = await db
        .collection("discussions")
        .doc(postId)
        .collection("comments")
        .doc(commentId)
        .get();
      if (!commentDoc.exists) return null;
      const comment = commentDoc.data() || {};
      const targetId = String(comment.authorId || comment.userId || "");
      const senderName = String(reply.authorName || reply.userName || "").trim();
      const senderImg = String(reply.authorImage || reply.userPic || "");
      const content = String(reply.content || reply.text || "").trim();

      if (targetId && targetId !== replierId) {
        await createIdempotentNotification({
          targetUserId: targetId,
          docId: `disc_reply_${replyId}`,
          senderId: replierId,
          senderName,
          senderImg,
          type: "social_reply",
          titleKey: "fnNotifDiscussionReplyTitle",
          body: senderName ? `${senderName}: ${content}` : content,
          relatedId: postId,
          postId,
        });
      }

      await notifyMentionedUsers({
        content,
        mentionContext: "discussion_reply",
        senderId: replierId,
        senderName,
        senderImg,
        relatedId: postId,
        docIdPrefix: `dr_${replyId}`,
      });
    } catch (err) {
      console.error("onDiscussionReplyCreated notification error:", err);
    }
    return null;
  },
);

/**
 * Notifies discussion author when newly liked (`discussions/{postId}.likes` grows).
 */
exports.onDiscussionUpdatedNotifications = onDocumentUpdated(
  "discussions/{postId}",
  async (event) => {
    const before = event.data?.before?.data() || {};
    const after = event.data?.after?.data() || {};
    const { postId } = event.params;
    const authorId = String(after.authorId || "");
    if (!authorId) return null;

    const beforeLikes = new Set(Array.isArray(before.likes) ? before.likes : []);
    const afterLikes = Array.isArray(after.likes) ? after.likes : [];
    const newLikers = afterLikes.filter((uid) => typeof uid === "string" && !beforeLikes.has(uid));

    const beforeReposts = new Set(Array.isArray(before.reposts) ? before.reposts : []);
    const afterReposts = Array.isArray(after.reposts) ? after.reposts : [];
    const newReposters = afterReposts.filter((uid) => typeof uid === "string" && !beforeReposts.has(uid));

    if (newLikers.length === 0 && newReposters.length === 0) return null;

    for (const likerId of newLikers.slice(0, 5)) {
      if (likerId === authorId) continue;
      const likerDoc = await db.collection("users").doc(likerId).get().catch(() => null);
      const liker = likerDoc?.data() || {};
      const likerName = String(liker.name || liker.username || "").trim();
      const likerImg = String(liker.profilePic || "");
      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `disc_like_${postId}_${likerId}`,
        senderId: likerId,
        senderName: likerName,
        senderImg: likerImg,
        type: "social_interaction",
        titleKey: "fnNotifDiscussionLikedTitle",
        bodyKey: "fnNotifDiscussionLikedBody",
        bodyVars: { likerName },
        relatedId: postId,
        postId,
      });
    }

    for (const reposterId of newReposters.slice(0, 5)) {
      if (reposterId === authorId) continue;
      const repDoc = await db.collection("users").doc(reposterId).get().catch(() => null);
      const rep = repDoc?.data() || {};
      const repName = String(rep.name || rep.username || "").trim();
      const repImg = String(rep.profilePic || "");
      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `disc_repost_${postId}_${reposterId}`,
        senderId: reposterId,
        senderName: repName,
        senderImg: repImg,
        type: "repost",
        titleKey: "fnNotifDiscussionLikedTitle",
        bodyKey: "fnNotifDiscussionLikedBody",
        bodyVars: { likerName: repName },
        relatedId: postId,
        postId,
      });
    }
    return null;
  },
);

/**
 * Notifies teaser (Cody's) author on like & comment.
 */
exports.onTeaserLikeCreated = onDocumentCreated(
  "story_teasers/{teaserId}/likes/{userId}",
  async (event) => {
    const { teaserId, userId } = event.params;
    try {
      const [teaserDoc, likerDoc] = await Promise.all([
        db.collection("story_teasers").doc(teaserId).get(),
        db.collection("users").doc(userId).get(),
      ]);
      if (!teaserDoc.exists) return null;
      const teaser = teaserDoc.data() || {};
      const authorId = String(teaser.authorId || "");
      if (!authorId || authorId === userId) return null;
      const liker = likerDoc.data() || {};
      const likerName = String(liker.name || liker.username || "").trim();
      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `teaser_like_${teaserId}_${userId}`,
        senderId: userId,
        senderName: likerName,
        senderImg: String(liker.profilePic || ""),
        type: "like",
        titleKey: "fnNotifTeaserLikedTitle",
        bodyKey: "fnNotifTeaserLikedBody",
        bodyVars: { likerName, storyTitle: String(teaser.storyTitle || "").trim() },
        relatedId: teaserId,
        storyId: String(teaser.storyId || ""),
        extra: { teaserId },
      });
    } catch (err) {
      console.error("onTeaserLikeCreated error:", err);
    }
    return null;
  },
);

exports.onTeaserCommentCreated = onDocumentCreated(
  "story_teasers/{teaserId}/comments/{commentId}",
  async (event) => {
    const comment = event.data?.data();
    if (!comment) return null;
    const { teaserId, commentId } = event.params;
    const userId = String(comment.userId || "");
    if (!userId) return null;
    try {
      const teaserDoc = await db.collection("story_teasers").doc(teaserId).get();
      if (!teaserDoc.exists) return null;
      const teaser = teaserDoc.data() || {};
      const authorId = String(teaser.authorId || "");
      if (!authorId || authorId === userId) return null;
      const userName = String(comment.userName || "").trim();
      const text = String(comment.text || "").trim();
      await createIdempotentNotification({
        targetUserId: authorId,
        docId: `teaser_comment_${commentId}`,
        senderId: userId,
        senderName: userName,
        senderImg: String(comment.userPic || ""),
        type: "comment",
        titleKey: "fnNotifTeaserCommentTitle",
        body: userName ? `${userName}: ${text}` : text,
        relatedId: teaserId,
        storyId: String(teaser.storyId || ""),
        extra: { teaserId },
      });
    } catch (err) {
      console.error("onTeaserCommentCreated error:", err);
    }
    return null;
  },
);

/**
 * Guarantees author notifications for tips, patronage, writer subscriptions, and unlocks.
 */
exports.onTransactionCreatedNotifications = onDocumentCreated(
  "transactions/{txId}",
  async (event) => {
    const tx = event.data?.data();
    if (!tx) return null;
    const txId = event.params.txId;
    const readerId = String(tx.readerId || tx.userId || "");
    const authorId = String(tx.authorId || "");
    const type = String(tx.type || "");
    const amount = Number(tx.amount || 0);
    if (!readerId || !authorId || readerId === authorId) return null;

    try {
      const senderDoc = await db.collection("users").doc(readerId).get();
      const sender = senderDoc.data() || {};
      const senderName = String(tx.readerName || sender.name || sender.username || "").trim();
      const senderImg = String(sender.profilePic || "");
      const storyId = String(tx.storyId || "");
      const storyTitle = String(tx.storyTitle || "").trim();

      if (type === "tip") {
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `tx_tip_${txId}`,
          senderId: readerId,
          senderName,
          senderImg,
          type: "gift",
          titleKey: "fnNotifTipReceivedTitle",
          bodyKey: "fnNotifTipReceivedBody",
          bodyVars: { senderName, amount, storyTitle },
          relatedId: storyId || readerId,
          storyId,
          storyTitle,
        });
      } else if (type === "patronage") {
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `tx_patron_${txId}`,
          senderId: readerId,
          senderName,
          senderImg,
          type: "gift",
          titleKey: "fnNotifPatronTitle",
          bodyKey: "fnNotifPatronBody",
          bodyVars: { senderName, storyTitle, amount },
          relatedId: storyId,
          storyId,
          storyTitle,
        });
      } else if (type === "writer_subscription") {
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `tx_sub_${txId}`,
          senderId: readerId,
          senderName,
          senderImg,
          type: "follow",
          titleKey: "fnNotifNewSubscriberTitle",
          bodyKey: "fnNotifNewSubscriberBody",
          bodyVars: { senderName },
          relatedId: readerId,
        });
      } else if (type === "purchase" || type === "full_purchase") {
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `tx_purchase_${txId}`,
          senderId: readerId,
          senderName,
          senderImg,
          type: "gift",
          titleKey: "fnNotifContentSaleTitle",
          bodyKey: "fnNotifContentSaleBody",
          bodyVars: { senderName, storyTitle, amount },
          relatedId: storyId || readerId,
          storyId,
          storyTitle,
        });
      }
    } catch (err) {
      console.error(`onTransactionCreatedNotifications error (${txId}):`, err);
    }
    return null;
  },
);

/**
 * Guarantees recipient & author notifications when a chapter is gifted.
 */
exports.onGiftTransactionCreatedNotifications = onDocumentCreated(
  "gift_transactions/{txId}",
  async (event) => {
    const g = event.data?.data();
    if (!g) return null;
    const txId = event.params.txId;
    const senderId = String(g.senderId || "");
    const receiverId = String(g.receiverId || "");
    const storyId = String(g.storyId || "");
    const chapterId = String(g.chapterId || "");
    const storyTitle = String(g.storyTitle || "").trim();
    const chapterTitle = String(g.chapterTitle || "").trim();
    const senderName = String(g.senderName || "").trim();
    if (!senderId || !receiverId) return null;

    try {
      const senderDoc = await db.collection("users").doc(senderId).get();
      const senderImg = String(senderDoc.data()?.profilePic || "");

      await createIdempotentNotification({
        targetUserId: receiverId,
        docId: `gift_chap_${txId}`,
        senderId,
        senderName,
        senderImg,
        type: "gift_chapter",
        titleKey: "fnNotifChapterGiftTitle",
        bodyKey: "fnNotifChapterGiftBody",
        bodyVars: { senderName, storyTitle, chapterTitle },
        relatedId: storyId,
        storyId,
        storyTitle,
        chapterId,
        chapterTitle,
      });
    } catch (err) {
      console.error(`onGiftTransactionCreatedNotifications error (${txId}):`, err);
    }
    return null;
  },
);

/**
 * Fans out an idempotent in-app notification (and triggers FCM push via
 * sendPushNotification) to every follower of `authorId`.
 * Uses `.create()` with deterministic document IDs so client-side writes and
 * server-side safety-net triggers never produce duplicate notifications.
 * @param {object} params Notification fan-out parameters.
 * @return {Promise<number>} Number of newly created notifications.
 */
async function fanOutFollowerNotifications({
  authorId,
  docIdPrefix,
  type,
  title = "",
  body = "",
  titleKey = "",
  titleVars = null,
  bodyKey = "",
  bodyVars = null,
  senderName,
  senderImg = "",
  storyId,
  storyTitle,
  chapterId = "",
  chapterTitle = "",
}) {
  if (!authorId || !docIdPrefix || !storyId) return 0;

  let createdCount = 0;
  let lastDoc = null;

  while (true) {
    let q = db
      .collection("users")
      .doc(authorId)
      .collection("followers")
      .orderBy(admin.firestore.FieldPath.documentId())
      .limit(300);
    if (lastDoc) {
      q = q.startAfter(lastDoc);
    }

    const followersSnap = await q.get();
    if (followersSnap.empty) break;

    const langByUid = {};
    if (titleKey || bodyKey) {
      const refs = followersSnap.docs
        .map((d) => d.id)
        .filter((fid) => fid && fid !== authorId)
        .map((fid) => db.collection("users").doc(fid));
      if (refs.length > 0) {
        try {
          const userSnaps = await db.getAll(...refs);
          for (const snap of userSnaps) {
            langByUid[snap.id] = extractUserLang(snap.data());
          }
        } catch (_) {
          // Fallback safely to English
        }
      }
    }

    const results = await Promise.allSettled(
      followersSnap.docs.map(async (followerDoc) => {
        const followerId = followerDoc.id;
        if (!followerId || followerId === authorId) return false;

        const fLang = langByUid[followerId] || "en";
        const resolvedStoryTitle = storyTitle || getNotifText(fLang, "fnNotifDefaultStory");
        const resolvedChapterTitle = chapterTitle || getNotifText(fLang, "fnNotifDefaultChapter");
        const finalTitle = titleKey
          ? getNotifText(fLang, titleKey, {
            storyTitle: resolvedStoryTitle,
            chapterTitle: resolvedChapterTitle,
            ...(titleVars || {}),
          })
          : title;
        const finalBody = bodyKey
          ? getNotifText(fLang, bodyKey, {
            storyTitle: resolvedStoryTitle,
            chapterTitle: resolvedChapterTitle,
            ...(bodyVars || {}),
          })
          : body;

        const notifRef = db
          .collection("users")
          .doc(followerId)
          .collection("notifications")
          .doc(`${docIdPrefix}_${followerId}`);

        try {
          await notifRef.create({
            senderId: authorId,
            title: finalTitle,
            body: finalBody,
            type,
            senderName: senderName || getNotifText(fLang, "fnNotifDefaultAuthor"),
            senderImg: String(senderImg || ""),
            relatedId: storyId,
            storyId,
            storyTitle: resolvedStoryTitle,
            ...(chapterId ? { chapterId } : {}),
            ...(chapterTitle ? { chapterTitle: resolvedChapterTitle } : {}),
            timestamp: admin.firestore.FieldValue.serverTimestamp(),
            isRead: false,
            needsUnreadIncrement: true,
          });
          return true;
        } catch (err) {
          if (err.code === 6 ||
            String(err.message || "").includes("ALREADY_EXISTS")) {
            return false;
          }
          console.error(
            `Follower notification create failed (${followerId}):`,
            err,
          );
          return false;
        }
      }),
    );

    for (const res of results) {
      if (res.status === "fulfilled" && res.value === true) {
        createdCount++;
      }
    }

    lastDoc = followersSnap.docs[followersSnap.docs.length - 1];
    if (followersSnap.docs.length < 300) break;
  }

  return createdCount;
}

/**
 * Keeps discovery feeds synced in real time when stories are published,
 * unpublished, or edited across Web & Mobile, and guarantees follower
 * notifications when a story transitions to published.
 */
exports.onStoryPublishChanged = onDocumentWritten(
  "stories/{storyId}",
  async (event) => {
    const before = event.data?.before?.data() || null;
    const after = event.data?.after?.data() || null;
    const storyId = event.params.storyId;

    const wasPublished = before?.isPublished === true;
    const isNowPublished = after?.isPublished === true;

    if (!after) {
      if (wasPublished) {
        await buildDiscoveryAggregations().catch((err) =>
          console.error("Feed rebuild after story delete failed:", err),
        );
      }
      return null;
    }

    const becamePublished = !wasPublished && isNowPublished;
    const becameUnpublished = wasPublished && !isNowPublished;
    const metadataChangedWhilePublished =
      isNowPublished &&
      before &&
      (before.title !== after.title ||
        before.coverUrl !== after.coverUrl ||
        before.language !== after.language ||
        before.isCompleted !== after.isCompleted ||
        before.isOriginal !== after.isOriginal ||
        before.isAudioStory !== after.isAudioStory);

    if (becamePublished) {
      const patch = {};
      if (!after.publishedDate) {
        patch.publishedDate = admin.firestore.FieldValue.serverTimestamp();
      }
      if (!after.updatedAt) {
        patch.updatedAt = admin.firestore.FieldValue.serverTimestamp();
      }
      if (!after.language || typeof after.language !== "string") {
        patch.language = "tr";
      } else if (after.language !== after.language.toLowerCase()) {
        patch.language = after.language.toLowerCase();
      }
      const trimmedTitle = String(after.title || "").trim();
      if (trimmedTitle && !after.title_lowercase) {
        patch.title_lowercase = trimmedTitle.toLowerCase();
      }

      const cleanSlug = (v) =>
        String(v || "")
          .trim()
          .replace(/^@+/, "")
          .toLowerCase()
          .replace(/\s+/g, "")
          .replace(/[^a-z0-9._-]/g, "");

      const authorId = String(after.authorId || "");
      let authorName = String(after.authorName || "Bir Yazar");
      let authorImg = String(after.authorImage || "");
      if (authorId) {
        const authorDoc = await db.collection("users").doc(authorId).get()
          .catch(() => null);
        const authorData = authorDoc?.data();
        if (authorData) {
          authorName = String(authorData.name || authorName);
          authorImg = String(authorData.profilePic || authorImg);
          if (!after.authorImage && authorImg) {
            patch.authorImage = authorImg;
          }
          const resolvedSlug = cleanSlug(authorData.username);
          if (resolvedSlug && after.authorUsername !== resolvedSlug) {
            patch.authorUsername = resolvedSlug;
          }
        }
      }

      if (Object.keys(patch).length > 0) {
        await event.data.after.ref.update(patch).catch((err) =>
          console.warn(`Story metadata backfill skipped (${storyId}):`, err),
        );
      }
    }

    const beforeCo = new Set(
      Array.isArray(before?.coAuthorIds) ? before.coAuthorIds : [],
    );
    const afterCo = Array.isArray(after.coAuthorIds) ? after.coAuthorIds : [];
    const addedCoAuthors = afterCo.filter(
      (uid) => typeof uid === "string" && uid && !beforeCo.has(uid),
    );
    if (addedCoAuthors.length > 0) {
      const inviterId = String(after.authorId || "system");
      const storyTitle = String(after.title || "").trim();
      const authorName = String(after.authorName || "").trim();
      const authorImg = String(after.authorImage || "");
      for (const coUid of addedCoAuthors) {
        // Skip duplicate notification if already handled via inviteCoAuthor/respondToCoAuthorInvite
        const inviteSnap = await db
          .collection("coauthor_invites")
          .doc(`${storyId}_${coUid}`)
          .get()
          .catch(() => null);
        if (inviteSnap && inviteSnap.exists) continue;
        await createIdempotentNotification({
          targetUserId: coUid,
          docId: `coauthor_${storyId}_${coUid}`,
          senderId: inviterId,
          senderName: authorName,
          senderImg: authorImg,
          type: "co_author_invite",
          titleKey: "fnNotifCoAuthorAddedTitle",
          bodyKey: "fnNotifCoAuthorAddedBody",
          bodyVars: { authorName, storyTitle },
          relatedId: storyId,
          storyId,
          storyTitle,
        });
      }
    }

    if (becamePublished || becameUnpublished || metadataChangedWhilePublished) {
      await buildDiscoveryAggregations().catch((err) =>
        console.error(`Feed rebuild after story change failed (${storyId}):`, err),
      );
    }

    return null;
  },
);

/**
 * Triggers follower notifications & refreshes discovery feeds whenever a chapter
 * transitions to published on a published story (from Web or Mobile).
 */
exports.onChapterPublishChanged = onDocumentWritten(
  "stories/{storyId}/chapters/{chapterId}",
  async (event) => {
    const before = event.data?.before?.data() || null;
    const after = event.data?.after?.data() || null;
    const { storyId, chapterId } = event.params;

    if (!after) return null;

    const wasPublished = before?.isPublished === true;
    const isNowPublished = after?.isPublished === true;
    if (wasPublished || !isNowPublished) return null;

    try {
      const storyRef = db.collection("stories").doc(storyId);
      const storyDoc = await storyRef.get();
      if (!storyDoc.exists) return null;

      const story = storyDoc.data() || {};
      await storyRef.update({
        lastChapterAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      }).catch(() => { });

      if (story.isPublished !== true) {
        return null;
      }

      const authorId = String(story.authorId || "");
      if (!authorId) return null;

      let authorName = String(story.authorName || "Bir Yazar");
      let authorImg = String(story.authorImage || "");
      const authorDoc = await db.collection("users").doc(authorId).get()
        .catch(() => null);
      const authorData = authorDoc?.data();
      if (authorData) {
        authorName = String(authorData.name || authorName);
        authorImg = String(authorData.profilePic || authorImg);
      }

      const storyTitle = String(story.title || "").trim();
      const chapterTitle = String(after.title || "").trim();

      await fanOutFollowerNotifications({
        authorId,
        docIdPrefix: `new_chapter_${chapterId}`,
        type: "new_chapter",
        titleKey: "fnNotifNewChapterTitle",
        bodyKey: "fnNotifNewChapterBody",
        senderName: authorName,
        senderImg: authorImg,
        storyId,
        storyTitle,
        chapterId,
        chapterTitle,
      });

      await buildDiscoveryAggregations().catch((err) =>
        console.error(`Feed rebuild after chapter publish failed (${storyId}):`, err),
      );
    } catch (err) {
      console.error(`onChapterPublishChanged error (${storyId}/${chapterId}):`, err);
    }

    return null;
  },
);

/**
 * Server-side bulk system notification dispatcher (safe batched commits).
 */
exports.sendBulkSystemNotification = onCall(async (request) => {
  await requireAdmin(request);
  const {
    targetUserIds,
    language,
    titles,
    messages,
    title,
    message,
    defaultLanguage = "tr",
  } = request.data || {};

  let totalSent = 0;
  let withPushToken = 0;

  const rawLangFilter = typeof language === "string" ?
    language.trim().toLowerCase() :
    "";
  const targetLangFilter =
    rawLangFilter && rawLangFilter !== "all" && rawLangFilter !== "*" ?
      normalizeSmartLang(rawLangFilter) :
      "";

  const commitBatchForDocs = async (userDocs) => {
    const batch = db.batch();
    let opsCount = 0;

    for (const userDoc of userDocs) {
      const data = userDoc.data() || {};
      if (data.isDeleted === true) continue;

      const userLang = normalizeSmartLang(
        data.deviceLanguage || data.language || defaultLanguage,
      );
      if (targetLangFilter && userLang !== targetLangFilter) {
        continue;
      }

      const resolvedTitle = titles && typeof titles === "object" ?
        (titles[userLang] || titles[defaultLanguage] ||
          Object.values(titles)[0] || "Codex") :
        (title || "Codex");
      const resolvedBody = messages && typeof messages === "object" ?
        (messages[userLang] || messages[defaultLanguage] ||
          Object.values(messages)[0] || "") :
        (message || "");

      if (!String(resolvedBody).trim()) continue;

      if (extractUserTokens(data).length > 0) {
        withPushToken++;
      }

      const notifRef = userDoc.ref.collection("notifications").doc();
      batch.set(notifRef, {
        senderId: "codex_system",
        title: resolvedTitle,
        message: resolvedBody,
        body: resolvedBody,
        content: resolvedBody,
        senderName: "Codex",
        type: "system",
        needsUnreadIncrement: false,
        timestamp: admin.firestore.FieldValue.serverTimestamp(),
        isRead: false,
      });
      batch.update(userDoc.ref, {
        unreadCount: admin.firestore.FieldValue.increment(1),
      });
      opsCount += 2;
      totalSent++;
    }

    if (opsCount > 0) {
      await batch.commit();
    }
  };

  if (Array.isArray(targetUserIds) && targetUserIds.length > 0) {
    for (let i = 0; i < targetUserIds.length; i += 200) {
      const sliceIds = targetUserIds.slice(i, i + 200);
      const refs = sliceIds.map((uid) => db.collection("users").doc(uid));
      const docs = await db.getAll(...refs);
      await commitBatchForDocs(docs.filter((d) => d.exists));
    }
    return { success: true, sent: totalSent, withPushToken };
  }

  let lastDoc = null;
  let hasMore = true;
  while (hasMore) {
    let q = db.collection("users")
      .select("deviceLanguage", "language", "isDeleted", "fcmToken", "fcmTokens")
      .orderBy(admin.firestore.FieldPath.documentId())
      .limit(200);
    if (lastDoc) q = q.startAfter(lastDoc);

    const snap = await q.get();
    if (snap.empty) break;

    await commitBatchForDocs(snap.docs);
    lastDoc = snap.docs[snap.docs.length - 1];
    hasMore = snap.docs.length === 200;
  }

  return { success: true, sent: totalSent, withPushToken };
});

/**
 * Diagnostic test push callable: sends an immediate push directly to the caller's
 * (or admin-specified user's) registered FCM tokens and returns full delivery diagnostics.
 */
exports.sendTestPushNotification = onCall(async (request) => {
  const callerUid = verifyUser(request);
  let targetUid = callerUid;
  if (
    typeof request.data?.targetUserId === "string" &&
    request.data.targetUserId.trim() &&
    request.data.targetUserId.trim() !== callerUid
  ) {
    await requireAdmin(request);
    targetUid = request.data.targetUserId.trim();
  }

  const userSnap = await db.collection("users").doc(targetUid).get();
  if (!userSnap.exists) {
    throw new HttpsError("not-found", "Kullanıcı profili bulunamadı.");
  }
  const userData = userSnap.data() || {};
  const tokens = extractUserTokens(userData);
  const lang = normalizeSmartLang(userData.deviceLanguage || userData.language || "tr");

  const title = lang === "tr" ?
    "🔔 Codex Test Bildirimi" :
    "🔔 Codex Test Push Notification";
  const body = lang === "tr" ?
    "Harika! Push bildirim sistemi cihazında sorunsuz çalışıyor." :
    "Great! Push notifications are working smoothly on your device.";

  if (tokens.length === 0) {
    return {
      success: false,
      reason: "no_token",
      sent: 0,
      tokenCount: 0,
      devicePlatform: userData.devicePlatform || "unknown",
      deviceLanguage: lang,
      errors: [{ code: "no_token", message: "Bu hesapta kayıtlı FCM cihaz token'ı bulunamadı. Uygulamayı telefonda açıp bildirim izni verin." }],
    };
  }

  const result = await sendMulticastToTokens({
    userId: targetUid,
    tokens,
    legacySingleToken: userData.fcmToken,
    title,
    body,
    badgeCount: Number(userData.unreadCount || 0) + 1,
    channelId: "high_importance_channel",
    queueOnTransientFailure: false,
    data: {
      type: "system",
      title,
      body,
    },
  });

  return {
    success: result.sent > 0,
    sent: result.sent,
    tokenCount: tokens.length,
    invalidCount: result.invalidTokens.length,
    transientCount: result.transientTokens.length,
    devicePlatform: userData.devicePlatform || "unknown",
    deviceLanguage: lang,
    errors: result.errors || [],
  };
});

/**
 * Loads fresh, rising, and hidden-gem stories grouped by language from precomputed
 * discovery feeds (with live published fallback).
 */
async function loadSmartNotificationStoryPools() {
  const poolsByLang = new Map();
  const feedSnaps = await db.collection("app_config").limit(40).get();

  for (const doc of feedSnaps.docs) {
    if (!doc.id.startsWith("home_feed_")) continue;
    const langKey = doc.id.replace("home_feed_", "").toLowerCase();
    const d = doc.data() || {};
    const ordered = [
      ...(Array.isArray(d.risingStars) ? d.risingStars : []),
      ...(Array.isArray(d.freshAuthors) ? d.freshAuthors : []),
      ...(Array.isArray(d.latest) ? d.latest : []),
      ...(Array.isArray(d.hiddenGems) ? d.hiddenGems : []),
      ...(Array.isArray(d.trendingNow) ? d.trendingNow : []),
    ];
    const dedup = [];
    const seen = new Set();
    for (const item of ordered) {
      if (!item || !item.id || seen.has(item.id)) continue;
      seen.add(item.id);
      dedup.push(item);
      if (dedup.length >= 30) break;
    }
    if (dedup.length > 0) {
      poolsByLang.set(langKey, dedup);
    }
  }

  // Fallback: query latest published stories directly if home_feed_all is missing
  if (!poolsByLang.has("all") || poolsByLang.get("all").length === 0) {
    const snap = await db.collection("stories")
      .where("isPublished", "==", true)
      .limit(40)
      .get();
    const fallbackList = snap.docs
      .map((d) => ({ id: d.id, ...(d.data() || {}) }))
      .filter((s) => s.title);
    if (fallbackList.length > 0) {
      poolsByLang.set("all", fallbackList);
      for (const s of fallbackList) {
        const l = normalizeSmartLang(s.language || "tr");
        if (!poolsByLang.has(l)) poolsByLang.set(l, []);
        poolsByLang.get(l).push(s);
      }
    }
  }

  return poolsByLang;
}

/**
 * Core Smart Curiosity Push Campaign runner (used by both scheduled sweep & admin trigger).
 * @param {object} options Execution options.
 * @return {Promise<object>} Campaign delivery metrics.
 */
async function runSmartCuriosityCampaign({
  force = false,
  targetSelfUid = null,
  overrideIntervalHours = null,
} = {}) {
  const nowMs = Date.now();
  const cfgRef = db.collection("app_config").doc("smart_notifications");
  const cfgSnap = await cfgRef.get().catch(() => null);
  const cfg = cfgSnap?.exists ? (cfgSnap.data() || {}) : {};

  if (!force && cfg.enabled === false) {
    return { skipped: true, reason: "disabled_in_config", sent: 0 };
  }

  const intervalHours = Math.max(
    6,
    Math.min(168, Number(overrideIntervalHours ?? cfg.intervalHours ?? 36) || 36),
  );
  const cooldownMs = intervalHours * 60 * 60 * 1000;
  const maxUsersPerRun = Math.max(
    50,
    Math.min(5000, Number(cfg.maxUsersPerRun || 1500) || 1500),
  );

  const poolsByLang = await loadSmartNotificationStoryPools();
  const waveKey = Math.floor(nowMs / (3 * 60 * 60 * 1000));
  const nowTs = admin.firestore.Timestamp.fromMillis(nowMs);

  let sent = 0;
  let skippedNoToken = 0;
  let skippedQuietHours = 0;
  let skippedCooldown = 0;
  let skippedOptOut = 0;
  let scanned = 0;

  const processDocs = async (userDocs) => {
    for (const userDoc of userDocs) {
      if (sent >= maxUsersPerRun) break;
      scanned++;
      const uid = userDoc.id;
      const data = userDoc.data() || {};
      if (data.isDeleted === true) continue;
      if (!force && data.smartNotificationsEnabled === false) {
        skippedOptOut++;
        continue;
      }

      const tokens = extractUserTokens(data);
      if (tokens.length === 0) {
        skippedNoToken++;
        continue;
      }

      if (!force) {
        const lastAtMs = data.lastSmartPushAt?.toMillis?.() || 0;
        if (lastAtMs > 0 && nowMs - lastAtMs < cooldownMs) {
          skippedCooldown++;
          continue;
        }
        const localHour = getUserLocalHour(data, nowMs);
        if (!isWithinPrimeWindow(localHour)) {
          skippedQuietHours++;
          continue;
        }
      }

      const userLang = normalizeSmartLang(data.deviceLanguage || data.language || "tr");
      const candidates =
        poolsByLang.get(userLang) ||
        poolsByLang.get("en") ||
        poolsByLang.get("all") ||
        poolsByLang.get("tr") ||
        [];

      const payload = buildSmartNotificationForUser({
        uid,
        userData: data,
        candidateStories: candidates,
        seedNumber: force ? nowMs : waveKey,
        nowMs,
      });

      const docId = force ?
        `smart_manual_${nowMs}_${uid.slice(0, 6)}` :
        `smart_wave_${waveKey}_${uid.slice(0, 6)}`;

      const created = await createIdempotentNotification({
        targetUserId: uid,
        docId,
        senderId: "codex_system",
        senderName: "Codex",
        type: payload.type,
        title: payload.title,
        body: payload.body,
        relatedId: payload.storyId || "",
        storyId: payload.storyId || "",
        storyTitle: payload.storyTitle || "",
        extra: {
          ...(payload.storyImg ? { storyImg: payload.storyImg, imageUrl: payload.storyImg } : {}),
          ...(payload.route ? { route: payload.route } : {}),
          templateKey: payload.templateKey,
          smartWave: waveKey,
        },
      });

      if (created) {
        sent++;
        const prevSeen = Array.isArray(data.lastSmartPushStoryIds) ?
          data.lastSmartPushStoryIds.map((x) => String(x)) :
          [];
        const nextSeen = payload.storyId ?
          [payload.storyId, ...prevSeen.filter((id) => id !== payload.storyId)].slice(0, 16) :
          prevSeen.slice(0, 16);

        const prevKeys = Array.isArray(data.lastSmartPushTemplateKeys) ?
          data.lastSmartPushTemplateKeys.map((x) => String(x)) :
          [];
        const nextKeys = payload.templateKey ?
          [payload.templateKey, ...prevKeys.filter((k) => k !== payload.templateKey)].slice(0, 14) :
          prevKeys.slice(0, 14);

        await userDoc.ref.update({
          lastSmartPushAt: nowTs,
          lastSmartPushStoryIds: nextSeen,
          lastSmartPushTemplateKeys: nextKeys,
        }).catch(() => { });
      }
    }
  };

  if (targetSelfUid) {
    const snap = await db.collection("users").doc(targetSelfUid).get();
    if (snap.exists) {
      await processDocs([snap]);
    }
  } else {
    let lastDoc = null;
    while (sent < maxUsersPerRun) {
      let q = db.collection("users")
        .select(
          "deviceLanguage",
          "language",
          "timezoneOffsetMinutes",
          "fcmToken",
          "fcmTokens",
          "isDeleted",
          "isFoundingAuthor",
          "smartNotificationsEnabled",
          "lastSmartPushAt",
          "lastSmartPushStoryIds",
          "lastSmartPushTemplateKeys",
        )
        .orderBy(admin.firestore.FieldPath.documentId())
        .limit(200);
      if (lastDoc) q = q.startAfter(lastDoc);
      const snap = await q.get();
      if (snap.empty) break;
      await processDocs(snap.docs);
      if (snap.docs.length < 200) break;
      lastDoc = snap.docs[snap.docs.length - 1];
    }
  }

  if (!targetSelfUid) {
    await cfgRef.set({
      enabled: cfg.enabled !== false,
      intervalHours,
      maxUsersPerRun,
      lastRunAt: nowTs,
      lastScannedCount: scanned,
      lastSentCount: sent,
      lastSkippedNoToken: skippedNoToken,
      lastSkippedQuietHours: skippedQuietHours,
      lastSkippedCooldown: skippedCooldown,
      lastSkippedOptOut: skippedOptOut,
      totalSentAllTime: admin.firestore.FieldValue.increment(sent),
    }, { merge: true }).catch(() => { });
  }

  console.log(
    `[SmartPush] done: sent=${sent}, scanned=${scanned}, noToken=${skippedNoToken}, quiet=${skippedQuietHours}, cooldown=${skippedCooldown}, optOut=${skippedOptOut}`,
  );

  return {
    success: true,
    sent,
    scanned,
    skippedNoToken,
    skippedQuietHours,
    skippedCooldown,
    skippedOptOut,
    intervalHours,
  };
}

/**
 * Automatic multilingual smart curiosity notification dispatcher (runs every 3 hours;
 * each user receives at most 1 rich story-discovery push per `intervalHours` during
 * their local 11:00–22:59 prime reading window).
 */
exports.dispatchSmartCuriosityNotifications = onSchedule(
  { schedule: "every 6 hours", timeoutSeconds: 300, memory: "512MiB" },
  async () => {
    try {
      await runSmartCuriosityCampaign({ force: false });
    } catch (err) {
      console.error("dispatchSmartCuriosityNotifications error:", err);
    }
  },
);

/**
 * Admin callable to test a live smart curiosity notification on themselves or trigger a wave.
 */
exports.triggerSmartCuriosityCampaign = onCall(
  { timeoutSeconds: 300, memory: "512MiB" },
  async (request) => {
    const adminUid = await requireAdmin(request);
    const targetSelfOnly = request.data?.targetSelfOnly === true;
    const force = request.data?.force === true || targetSelfOnly;
    const overrideIntervalHours = request.data?.intervalHours ?? null;

    return await runSmartCuriosityCampaign({
      force,
      targetSelfUid: targetSelfOnly ? adminUid : null,
      overrideIntervalHours,
    });
  },
);

/**
 * Deletes a user's references and content with pagination & recursive cleanup.
 * @param {string} userId Cleaned user UID.
 * @return {Promise<void>} Resolves when all batched updates complete.
 */
async function cleanupUserContent(userId) {
  const userRef = db.collection("users").doc(userId);

  const paginateAndRun = async (baseQuery, handler) => {
    let lastDoc = null;
    let keepGoing = true;
    while (keepGoing) {
      let q = baseQuery.limit(200);
      if (lastDoc) q = q.startAfter(lastDoc);
      const snap = await q.get();
      if (snap.empty) break;
      await handler(snap.docs);
      lastDoc = snap.docs[snap.docs.length - 1];
      keepGoing = snap.docs.length === 200;
    }
  };

  await paginateAndRun(userRef.collection("following"), async (docs) => {
    const targetRefs = docs.map((d) => db.collection("users").doc(d.id));
    const targetDocs = await db.getAll(...targetRefs);
    const batch = db.batch();
    let ops = 0;
    for (const targetDoc of targetDocs) {
      if (targetDoc.exists) {
        batch.update(targetDoc.ref, {
          "followerCount": admin.firestore.FieldValue.increment(-1),
          "stats.followers": admin.firestore.FieldValue.increment(-1),
        });
        batch.delete(targetDoc.ref.collection("followers").doc(userId));
        ops += 2;
      }
    }
    if (ops > 0) await batch.commit();
  });

  await paginateAndRun(userRef.collection("followers"), async (docs) => {
    const followerRefs = docs.map((d) => db.collection("users").doc(d.id));
    const followerDocs = await db.getAll(...followerRefs);
    const batch = db.batch();
    let ops = 0;
    for (const followerDoc of followerDocs) {
      if (followerDoc.exists) {
        batch.update(followerDoc.ref, {
          "stats.following": admin.firestore.FieldValue.increment(-1),
        });
        batch.delete(followerDoc.ref.collection("following").doc(userId));
        ops += 2;
      }
    }
    if (ops > 0) await batch.commit();
  });

  await paginateAndRun(
    db.collection("stories").where("authorId", "==", userId).select(),
    async (docs) => {
      for (const storyDoc of docs) {
        await db.recursiveDelete(storyDoc.ref);
      }
    },
  );

  await paginateAndRun(
    db.collection("discussions").where("authorId", "==", userId).select(),
    async (docs) => {
      for (const dDoc of docs) {
        await db.recursiveDelete(dDoc.ref);
      }
    },
  );

  await paginateAndRun(
    db.collection("reading_lists").where("creatorId", "==", userId).select(),
    async (docs) => {
      const batch = db.batch();
      for (const rDoc of docs) batch.delete(rDoc.ref);
      await batch.commit();
    },
  );

  await paginateAndRun(
    db.collection("story_teasers").where("authorId", "==", userId).select(),
    async (docs) => {
      for (const tDoc of docs) {
        await db.recursiveDelete(tDoc.ref);
      }
    },
  );

  await releaseUsernamesForUid(db, userId);
  await db.collection("user_stats").doc(userId).delete().catch(() => {});
}

/**
 * Recursively cleans up every trace of a deleted story across Firestore, notifications,
 * featured lists, quotes, teasers, author stats, storage cover, and discovery feeds.
 */
exports.onStoryDeleted = onDocumentDeleted(
  "stories/{storyId}",
  async (event) => {
    const story = event.data?.data() || {};
    const storyId = event.params.storyId;
    const authorId = String(story.authorId || "");

    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) {
        await db.recursiveDelete(subcol);
      }

      await paginateQueryBatch(
        db.collection("story_teasers").where("storyId", "==", storyId).select(),
        async (docs) => {
          for (const d of docs) await db.recursiveDelete(d.ref);
        },
      );

      await paginateQueryBatch(
        db.collection("daily_quotes").where("storyId", "==", storyId).select(),
        async (docs) => {
          const batch = db.batch();
          for (const d of docs) batch.delete(d.ref);
          await batch.commit();
        },
      );

      await paginateQueryBatch(
        db.collection("reading_lists").where("storyIds", "array-contains", storyId).select(),
        async (docs) => {
          const batch = db.batch();
          for (const d of docs) {
            batch.update(d.ref, {
              storyIds: admin.firestore.FieldValue.arrayRemove(storyId),
            });
          }
          await batch.commit();
        },
      );

      await paginateQueryBatch(
        db.collection("featured_playlists").where("storyIds", "array-contains", storyId).select(),
        async (docs) => {
          const batch = db.batch();
          for (const d of docs) {
            batch.update(d.ref, {
              storyIds: admin.firestore.FieldValue.arrayRemove(storyId),
            });
          }
          await batch.commit();
        },
      );

      const featuredDoc = await db.collection("app_config").doc("featured").get();
      if (featuredDoc.exists) {
        const fData = featuredDoc.data() || {};
        const fUpdates = {};
        for (const [k, v] of Object.entries(fData)) {
          if (Array.isArray(v) && v.includes(storyId)) {
            fUpdates[k] = admin.firestore.FieldValue.arrayRemove(storyId);
          }
        }
        if (Object.keys(fUpdates).length > 0) {
          await featuredDoc.ref.update(fUpdates).catch(() => { });
        }
      }

      await paginateQueryBatch(
        db.collectionGroup("notifications").where("storyId", "==", storyId).select(),
        async (docs) => {
          const batch = db.batch();
          for (const d of docs) batch.delete(d.ref);
          await batch.commit();
        },
      ).catch((err) => console.warn("Story notif cleanup skipped:", err?.message || err));

      if (authorId) {
        const publishedSnap = await db
          .collection("stories")
          .where("authorId", "==", authorId)
          .where("isPublished", "==", true)
          .select()
          .get();
        await db.collection("users").doc(authorId).update({
          "stats.works": publishedSnap.size,
        }).catch(() => { });
      }

      await Promise.all([
        deleteStorageUrlIfOwned(story.coverUrl),
        deleteStorageUrlIfOwned(story.worldMapUrl),
      ]);

      await buildDiscoveryAggregations().catch(() => { });
    } catch (err) {
      console.error(`onStoryDeleted cleanup failed (${storyId}):`, err);
    }
    return null;
  },
);

/**
 * Recursively deletes chapter subcollections and keeps story stats & feeds clean.
 */
exports.onChapterDeleted = onDocumentDeleted(
  "stories/{storyId}/chapters/{chapterId}",
  async (event) => {
    const { storyId, chapterId } = event.params;
    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) {
        await db.recursiveDelete(subcol);
      }

      const storyRef = db.collection("stories").doc(storyId);
      const storyDoc = await storyRef.get();
      if (!storyDoc.exists) return null;

      const remainingSnap = await storyRef
        .collection("chapters")
        .select("wordCount")
        .get();
      let totalWords = 0;
      for (const cDoc of remainingSnap.docs) {
        totalWords += Number(cDoc.data()?.wordCount || 0);
      }
      await storyRef.update({
        "stats.chapters": remainingSnap.size,
        "stats.totalWords": totalWords,
        "updatedAt": admin.firestore.FieldValue.serverTimestamp(),
      }).catch(() => { });

      await paginateQueryBatch(
        db.collectionGroup("notifications").where("storyId", "==", storyId).select("chapterId"),
        async (docs) => {
          const toDelete = docs.filter((d) => d.data()?.chapterId === chapterId);
          if (toDelete.length === 0) return;
          const batch = db.batch();
          for (const d of toDelete) batch.delete(d.ref);
          await batch.commit();
        },
      ).catch(() => { });
    } catch (err) {
      console.error(`onChapterDeleted failed (${storyId}/${chapterId}):`, err);
    }
    return null;
  },
);

/**
 * Cleans up deleted story/chapter/inline/discussion/teaser comments and their notifications.
 */
exports.onStoryCommentDeleted = onDocumentDeleted(
  "stories/{storyId}/comments/{commentId}",
  async (event) => {
    const { storyId, commentId } = event.params;
    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) await db.recursiveDelete(subcol);

      const storyRef = db.collection("stories").doc(storyId);
      const storyDoc = await storyRef.get();
      if (storyDoc.exists) {
        const s = storyDoc.data() || {};
        const authorId = String(s.authorId || "");
        if (authorId) {
          await db.collection("users").doc(authorId)
            .collection("notifications").doc(`story_comment_${commentId}`)
            .delete().catch(() => { });
        }
        const cur = Number(s.stats?.comments || 0);
        if (cur > 0) {
          await storyRef.update({ "stats.comments": admin.firestore.FieldValue.increment(-1) }).catch(() => { });
        }
      }
    } catch (err) {
      console.error(`onStoryCommentDeleted error (${storyId}/${commentId}):`, err);
    }
    return null;
  },
);

exports.onChapterCommentDeleted = onDocumentDeleted(
  "stories/{storyId}/chapters/{chapterId}/comments/{commentId}",
  async (event) => {
    const { storyId, chapterId, commentId } = event.params;
    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) await db.recursiveDelete(subcol);

      const storyRef = db.collection("stories").doc(storyId);
      const storyDoc = await storyRef.get();
      if (storyDoc.exists) {
        const s = storyDoc.data() || {};
        const authorId = String(s.authorId || "");
        if (authorId) {
          await db.collection("users").doc(authorId)
            .collection("notifications").doc(`chapter_comment_${commentId}`)
            .delete().catch(() => { });
        }
        const chapRef = storyRef.collection("chapters").doc(chapterId);
        const chapDoc = await chapRef.get();
        if (chapDoc.exists && Number(chapDoc.data()?.comments || 0) > 0) {
          await chapRef.update({ comments: admin.firestore.FieldValue.increment(-1) }).catch(() => { });
        }
        if (Number(s.stats?.comments || 0) > 0) {
          await storyRef.update({ "stats.comments": admin.firestore.FieldValue.increment(-1) }).catch(() => { });
        }
      }
    } catch (err) {
      console.error(`onChapterCommentDeleted error (${storyId}/${chapterId}/${commentId}):`, err);
    }
    return null;
  },
);

exports.onInlineCommentDeleted = onDocumentDeleted(
  "stories/{storyId}/chapters/{chapterId}/inline_comments/{inlineCommentId}",
  async (event) => {
    const { storyId, inlineCommentId } = event.params;
    try {
      const storyDoc = await db.collection("stories").doc(storyId).get();
      const authorId = String(storyDoc.data()?.authorId || "");
      if (authorId) {
        await db.collection("users").doc(authorId)
          .collection("notifications").doc(`inline_comment_${inlineCommentId}`)
          .delete().catch(() => { });
      }
    } catch (err) {
      console.error(`onInlineCommentDeleted error (${inlineCommentId}):`, err);
    }
    return null;
  },
);

exports.onDiscussionDeleted = onDocumentDeleted(
  "discussions/{postId}",
  async (event) => {
    const post = event.data?.data() || {};
    const { postId } = event.params;
    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) await db.recursiveDelete(subcol);
      await deleteStorageUrlIfOwned(post.imageUrl);
    } catch (err) {
      console.error(`onDiscussionDeleted error (${postId}):`, err);
    }
    return null;
  },
);

exports.onDiscussionCommentDeleted = onDocumentDeleted(
  "discussions/{postId}/comments/{commentId}",
  async (event) => {
    const { postId, commentId } = event.params;
    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) await db.recursiveDelete(subcol);
      const postRef = db.collection("discussions").doc(postId);
      const postDoc = await postRef.get();
      if (postDoc.exists) {
        const post = postDoc.data() || {};
        const postOwnerId = String(post.authorId || "");
        if (postOwnerId) {
          await db.collection("users").doc(postOwnerId)
            .collection("notifications").doc(`disc_comment_${commentId}`)
            .delete().catch(() => { });
        }
        if (Number(post.commentCount || 0) > 0) {
          await postRef.update({ commentCount: admin.firestore.FieldValue.increment(-1) }).catch(() => { });
        }
      }
    } catch (err) {
      console.error(`onDiscussionCommentDeleted error (${postId}/${commentId}):`, err);
    }
    return null;
  },
);

exports.onTeaserDeleted = onDocumentDeleted(
  "story_teasers/{teaserId}",
  async (event) => {
    const teaser = event.data?.data() || {};
    const { teaserId } = event.params;
    try {
      const subcols = await event.data.ref.listCollections();
      for (const subcol of subcols) await db.recursiveDelete(subcol);
      await deleteStorageUrlIfOwned(teaser.backgroundImageUrl);
    } catch (err) {
      console.error(`onTeaserDeleted error (${teaserId}):`, err);
    }
    return null;
  },
);

exports.onTeaserCommentDeleted = onDocumentDeleted(
  "story_teasers/{teaserId}/comments/{commentId}",
  async (event) => {
    const { teaserId, commentId } = event.params;
    try {
      const teaserDoc = await db.collection("story_teasers").doc(teaserId).get();
      const authorId = String(teaserDoc.data()?.authorId || "");
      if (authorId) {
        await db.collection("users").doc(authorId)
          .collection("notifications").doc(`teaser_comment_${commentId}`)
          .delete().catch(() => { });
      }
    } catch (err) {
      console.error(`onTeaserCommentDeleted error (${commentId}):`, err);
    }
    return null;
  },
);

/**
 * Propagates user avatar (`profilePic`) and display name (`name`) changes
 * across all stories, discussions, teasers, reading lists, chats, comments,
 * notifications, and discovery feeds.
 */
exports.onUserProfileUpdated = onDocumentUpdated(
  "users/{userId}",
  async (event) => {
    const before = event.data?.before?.data();
    const after = event.data?.after?.data();
    if (!before || !after) return null;

    const userId = event.params.userId;
    const oldPic = String(before.profilePic || "");
    const newPic = String(after.profilePic || "");
    const oldName = String(before.name || "");
    const newName = String(after.name || "");
    const cleanU = (v) =>
      String(v || "")
        .trim()
        .replace(/^@+/, "")
        .toLowerCase()
        .replace(/\s+/g, "")
        .replace(/[^a-z0-9._-]/g, "");
    const oldSlug = cleanU(before.username);
    const newSlug = cleanU(after.username);

    const picChanged = oldPic !== newPic;
    const nameChanged = Boolean(newName) && oldName !== newName;
    const usernameChanged = Boolean(newSlug) && oldSlug !== newSlug;
    const badgesOrSubChanged =
      before.isVerified !== after.isVerified ||
      before.isFounder !== after.isFounder ||
      before.joinIndex !== after.joinIndex ||
      before.isPremium !== after.isPremium ||
      before.premiumExpiryDate !== after.premiumExpiryDate ||
      before.isSubscribedAuthor !== after.isSubscribedAuthor ||
      before.subscriptionPrice !== after.subscriptionPrice ||
      before.subscriptionPriceCoins !== after.subscriptionPriceCoins ||
      JSON.stringify(before.subscriptionBenefits || null) !==
      JSON.stringify(after.subscriptionBenefits || null) ||
      before.bio !== after.bio ||
      before.title !== after.title ||
      before.coverPic !== after.coverPic ||
      before.followerCount !== after.followerCount;

    if (!picChanged && !nameChanged && !usernameChanged && !badgesOrSubChanged) {
      return null;
    }

    try {
      await db.collection("user_stats").doc(userId).set(
        buildPublicStatsMirror(after),
        { merge: true },
      ).catch(() => { });
    } catch (_) { }

    const badgesOnlyChanged =
      before.isVerified !== after.isVerified ||
      before.isFounder !== after.isFounder ||
      before.isPremium !== after.isPremium;

    if (!picChanged && !nameChanged && !usernameChanged && !badgesOnlyChanged) {
      return null;
    }

    let touchedStories = false;
    try {
      const commitUpdates = async (baseQuery, buildPatch) => {
        await paginateQueryBatch(baseQuery, async (docs) => {
          const batch = db.batch();
          for (const d of docs) {
            batch.update(d.ref, buildPatch(d));
          }
          await batch.commit();
        }, 200);
      };

      if (picChanged || nameChanged || usernameChanged) {
        await commitUpdates(
          db.collection("stories").where("authorId", "==", userId).select(),
          () => {
            touchedStories = true;
            return {
              ...(picChanged ? { authorImage: newPic } : {}),
              ...(nameChanged ? { authorName: newName } : {}),
              ...(usernameChanged ? { authorUsername: newSlug } : {}),
            };
          },
        );
      }

      await commitUpdates(
        db.collection("discussions").where("authorId", "==", userId).select(),
        () => ({
          ...(picChanged ? { authorImage: newPic, authorPic: newPic } : {}),
          ...(nameChanged ? { authorName: newName } : {}),
          ...(badgesOnlyChanged ? {
            isVerified: after.isVerified === true,
            isFounder: after.isFounder === true ||
              (Number(after.joinIndex || 0) > 0 && Number(after.joinIndex || 0) <= 1000),
            isPremium: hasActivePremium(after),
          } : {}),
        }),
      );

      if (!picChanged && !nameChanged && !usernameChanged) {
        return null;
      }

      await commitUpdates(
        db.collection("story_teasers").where("authorId", "==", userId).select(),
        () => ({
          ...(picChanged ? { authorPic: newPic, authorImage: newPic } : {}),
          ...(nameChanged ? { authorName: newName } : {}),
        }),
      );

      await commitUpdates(
        db.collection("reading_lists").where("creatorId", "==", userId).select(),
        () => ({
          ...(picChanged ? { creatorImage: newPic } : {}),
          ...(nameChanged ? { creatorName: newName } : {}),
        }),
      );

      await commitUpdates(
        db.collection("book_clubs").where("createdBy", "==", userId).select(),
        () => ({
          ...(picChanged ? { creatorImage: newPic } : {}),
          ...(nameChanged ? { creatorName: newName } : {}),
        }),
      );

      await commitUpdates(
        db.collection("chats").where("participants", "array-contains", userId).select(),
        () => ({
          ...(picChanged ? { [`participantMeta.${userId}.profilePic`]: newPic } : {}),
          ...(nameChanged ? { [`participantMeta.${userId}.name`]: newName } : {}),
        }),
      ).catch(() => { });

      await commitUpdates(
        db.collectionGroup("comments").where("userId", "==", userId).select(),
        () => ({
          ...(picChanged ? { userPic: newPic } : {}),
          ...(nameChanged ? { userName: newName } : {}),
        }),
      ).catch((err) => console.warn("Comment userId sync skipped:", err?.message || err));

      await commitUpdates(
        db.collectionGroup("comments").where("authorId", "==", userId).select(),
        () => ({
          ...(picChanged ? { authorImage: newPic } : {}),
          ...(nameChanged ? { authorName: newName } : {}),
        }),
      ).catch((err) => console.warn("Comment authorId sync skipped:", err?.message || err));

      await commitUpdates(
        db.collectionGroup("notifications").where("senderId", "==", userId).select(),
        () => ({
          ...(picChanged ? { senderImg: newPic } : {}),
          ...(nameChanged ? { senderName: newName } : {}),
        }),
      ).catch((err) => console.warn("Notification sender sync skipped:", err?.message || err));

      if (touchedStories) {
        await buildDiscoveryAggregations().catch(() => { });
      }
    } catch (err) {
      console.error(`onUserProfileUpdated error (${userId}):`, err);
    }
    return null;
  },
);

/**
 * Builds localized push & in-app copy for Codex Premium lifecycle alerts.
 * @param {string} rawLang User language code.
 * @param {"expiring"|"expired"} kind Lifecycle event kind.
 * @param {number} daysLeft Days remaining (for "expiring").
 * @return {{title: string, body: string}} Localized notification copy.
 */
function buildSubscriptionLifecycleCopy(rawLang, kind, daysLeft = 3) {
  const lang = normalizeNotifLang(rawLang || "en");
  const d = Math.max(1, Math.min(3, Number(daysLeft) || 3));

  if (kind === "expiring") {
    return {
      title: getNotifText(lang, "fnNotifPremiumExpiringTitle", { days: d }),
      body: getNotifText(lang, "fnNotifPremiumExpiringBody"),
    };
  }

  return {
    title: getNotifText(lang, "fnNotifPremiumExpiredTitle"),
    body: getNotifText(lang, "fnNotifPremiumExpiredBody"),
  };
}

/**
 * Multilingual push/in-app notification copy for Writer Subscription lifecycle events (all 60 languages).
 * @param {string} rawLang Preferred language code.
 * @param {"expiring"|"expired"} kind Lifecycle event kind.
 * @param {string} writerName Subscribed writer display name.
 * @param {number} daysLeft Days remaining (1..3).
 * @return {{title: string, body: string}} Localized notification copy.
 */
function buildWriterSubscriptionLifecycleCopy(
  rawLang,
  kind,
  writerName,
  daysLeft = 3,
) {
  const lang = normalizeNotifLang(rawLang || "en");
  const d = Math.max(1, Math.min(3, Number(daysLeft) || 3));
  const w = String(writerName || "Codex").trim();

  if (kind === "expiring") {
    return {
      title: getNotifText(lang, "fnNotifWriterSubExpiringTitle", { writer: w, days: d }),
      body: getNotifText(lang, "fnNotifWriterSubExpiringBody", { writer: w }),
    };
  }

  return {
    title: getNotifText(lang, "fnNotifWriterSubExpiredTitle", { writer: w }),
    body: getNotifText(lang, "fnNotifWriterSubExpiredBody", { writer: w }),
  };
}

/**
 * Hourly subscription lifecycle sweep (Codex PRO + Writer Subscriptions):
 * 1) Codex PRO: 3-day reminder + auto-revoke PRO badge & re-enable ads on expiry.
 * 2) Writer Subscriptions: 3-day reminder + auto-cleanup expired `activeSubscriptions` & `subscribers`
 *    docs (revoking the writer-only subscriber badge and public profile listing) + expiry notice.
 */
exports.expireExpiredSubscriptions = onSchedule("every 6 hours", async () => {
  const nowMs = Date.now();
  const nowTs = admin.firestore.Timestamp.fromMillis(nowMs);
  const threeDaysMs = 3 * 24 * 60 * 60 * 1000;
  const threeDaysAheadTs = admin.firestore.Timestamp.fromMillis(nowMs + threeDaysMs);
  let expiredCount = 0;
  let remindedCount = 0;
  let writerExpiredCount = 0;
  let writerRemindedCount = 0;

  try {
    await paginateQueryBatch(
      db.collection("users").where("isPremium", "==", true),
      async (docs) => {
        let batch = db.batch();
        let batchOps = 0;
        const pendingNotifications = [];

        const flushBatch = async () => {
          if (batchOps > 0) {
            await batch.commit();
            batch = db.batch();
            batchOps = 0;
          }
        };

        for (const d of docs) {
          const data = d.data() || {};
          const rawExp = data.premiumExpiryDate;
          if (!rawExp) continue; // Admin lifetime pass without expiry date

          const expMs = typeof rawExp.toMillis === "function" ?
            rawExp.toMillis() :
            Date.parse(String(rawExp));
          if (!Number.isFinite(expMs)) continue;

          const userLang = data.deviceLanguage || data.language || "tr";

          // 1. Subscription has expired → revoke PRO badge & re-enable ads
          if (expMs <= nowMs) {
            batch.update(d.ref, {
              isPremium: false,
              premiumExpiredAt: nowTs,
              premiumExpiredNotifiedFor: expMs,
            });
            batch.set(
              db.collection("user_stats").doc(d.id),
              {
                isPremium: false,
                premiumExpiryDate: rawExp,
              },
              { merge: true },
            );
            batchOps += 2;
            expiredCount++;

            if (Number(data.premiumExpiredNotifiedFor || 0) !== expMs) {
              const copy = buildSubscriptionLifecycleCopy(userLang, "expired", 0);
              pendingNotifications.push({
                targetUserId: d.id,
                docId: `sub_expired_${expMs}`,
                senderId: "codex_system",
                senderName: "Codex",
                type: "subscription_expired",
                title: copy.title,
                body: copy.body,
                extra: {
                  expiryDateMs: expMs,
                },
              });
            }

            if (batchOps >= 400) await flushBatch();
            continue;
          }

          // 2. Within 3 days of expiry → send single 3-day reminder notification
          const remainingMs = expMs - nowMs;
          if (
            remainingMs > 0 &&
            remainingMs <= threeDaysMs &&
            Number(data.premiumExpiryReminderSentFor || 0) !== expMs
          ) {
            const daysLeft = Math.max(
              1,
              Math.min(3, Math.ceil(remainingMs / (24 * 60 * 60 * 1000))),
            );
            batch.update(d.ref, {
              premiumExpiryReminderSentFor: expMs,
            });
            batchOps += 1;
            remindedCount++;

            const copy = buildSubscriptionLifecycleCopy(
              userLang,
              "expiring",
              daysLeft,
            );
            pendingNotifications.push({
              targetUserId: d.id,
              docId: `sub_expiring_3d_${expMs}`,
              senderId: "codex_system",
              senderName: "Codex",
              type: "subscription_expiring",
              title: copy.title,
              body: copy.body,
              extra: {
                daysLeft,
                expiryDateMs: expMs,
              },
            });

            if (batchOps >= 400) await flushBatch();
          }
        }

        await flushBatch();

        for (const notif of pendingNotifications) {
          await createIdempotentNotification(notif).catch((err) => {
            console.warn(`Sub notification error (${notif.targetUserId}):`, err?.message || err);
          });
        }
      },
      250,
    );

    // ─── PART 2: Writer Subscriptions (3-day reminder + auto-expiry cleanup) ───
    try {
      const readerLangCache = new Map();
      const getReaderLang = async (readerId) => {
        if (readerLangCache.has(readerId)) return readerLangCache.get(readerId);
        try {
          const snap = await db.collection("users").doc(readerId).get();
          const u = snap.data() || {};
          const lang = u.deviceLanguage || u.language || "tr";
          readerLangCache.set(readerId, lang);
          return lang;
        } catch (_) {
          readerLangCache.set(readerId, "tr");
          return "tr";
        }
      };

      await paginateQueryBatch(
        db.collectionGroup("activeSubscriptions")
          .where("expiryDate", "<=", threeDaysAheadTs),
        async (docs) => {
          let batch = db.batch();
          let batchOps = 0;
          const pendingNotifications = [];

          const flushBatch = async () => {
            if (batchOps > 0) {
              await batch.commit();
              batch = db.batch();
              batchOps = 0;
            }
          };

          for (const d of docs) {
            const parentUserRef = d.ref.parent?.parent;
            if (!parentUserRef || parentUserRef.parent?.id !== "users") continue;
            const readerId = parentUserRef.id;
            const writerId = d.id;
            const data = d.data() || {};
            const rawExp = data.expiryDate;
            const expMs = typeof rawExp?.toMillis === "function" ?
              rawExp.toMillis() :
              Date.parse(String(rawExp || ""));
            if (!Number.isFinite(expMs)) continue;

            const writerName = String(data.writerName || "Codex").trim();
            const writerPic = String(data.writerPic || "");

            if (expMs <= nowMs) {
              // Expired → delete both sides so ghost rows & writer-only badge disappear immediately
              batch.delete(d.ref);
              batch.delete(
                db.collection("users")
                  .doc(writerId)
                  .collection("subscribers")
                  .doc(readerId),
              );
              batchOps += 2;
              writerExpiredCount++;

              const lang = await getReaderLang(readerId);
              const copy = buildWriterSubscriptionLifecycleCopy(
                lang,
                "expired",
                writerName,
                0,
              );
              pendingNotifications.push({
                targetUserId: readerId,
                docId: `writer_sub_expired_${writerId}_${expMs}`,
                senderId: writerId,
                senderName: writerName,
                senderImg: writerPic,
                type: "writer_subscription_expired",
                title: copy.title,
                body: copy.body,
                relatedId: writerId,
                extra: {
                  writerId,
                  writerName,
                  expiryDateMs: expMs,
                },
              });

              if (batchOps >= 400) await flushBatch();
              continue;
            }

            // Within 3 days of expiry → send single 3-day reminder notification
            const remainingMs = expMs - nowMs;
            if (
              remainingMs > 0 &&
              remainingMs <= threeDaysMs &&
              Number(data.reminder3dSentFor || 0) !== expMs
            ) {
              const daysLeft = Math.max(
                1,
                Math.min(3, Math.ceil(remainingMs / (24 * 60 * 60 * 1000))),
              );
              batch.update(d.ref, {
                reminder3dSentFor: expMs,
              });
              batchOps += 1;
              writerRemindedCount++;

              const lang = await getReaderLang(readerId);
              const copy = buildWriterSubscriptionLifecycleCopy(
                lang,
                "expiring",
                writerName,
                daysLeft,
              );
              pendingNotifications.push({
                targetUserId: readerId,
                docId: `writer_sub_expiring_3d_${writerId}_${expMs}`,
                senderId: writerId,
                senderName: writerName,
                senderImg: writerPic,
                type: "writer_subscription_expiring",
                title: copy.title,
                body: copy.body,
                relatedId: writerId,
                extra: {
                  writerId,
                  writerName,
                  daysLeft,
                  expiryDateMs: expMs,
                },
              });

              if (batchOps >= 400) await flushBatch();
            }
          }

          await flushBatch();

          for (const notif of pendingNotifications) {
            await createIdempotentNotification(notif).catch((err) => {
              console.warn(
                `Writer sub notification error (${notif.targetUserId}):`,
                err?.message || err,
              );
            });
          }
        },
        250,
      );
    } catch (writerErr) {
      console.error("expireExpiredSubscriptions (writer subs) error:", writerErr);
    }

    if (
      expiredCount > 0 ||
      remindedCount > 0 ||
      writerExpiredCount > 0 ||
      writerRemindedCount > 0
    ) {
      console.log(
        `expireExpiredSubscriptions completed: proExpired=${expiredCount}, proReminded3d=${remindedCount}, writerExpired=${writerExpiredCount}, writerReminded3d=${writerRemindedCount}`,
      );
    }
  } catch (err) {
    console.error("expireExpiredSubscriptions error:", err);
  }
});

exports.onUserDelete = onDocumentDeleted("users/{userId}", async (event) => {
  return cleanupUserContent(event.params.userId);
});

exports.onUserMarkedDeleted = onDocumentUpdated(
  "users/{userId}",
  async (event) => {
    const beforeData = event.data?.before?.data();
    const afterData = event.data?.after?.data();
    if (!beforeData || !afterData) return null;
    if (beforeData.isDeleted === true || afterData.isDeleted !== true) {
      return null;
    }
    return cleanupUserContent(event.params.userId);
  });

exports.onMatchCreated = onDocumentCreated("chats/{chatId}", async (event) => {
  const chatData = event.data?.data();

  if (!chatData || !chatData.isMatch || !chatData.participants ||
    chatData.participants.length < 2) {
    return null;
  }

  const user1Id = chatData.participants[0];
  const user2Id = chatData.participants[1];
  const chatId = event.params.chatId;

  try {
    const [user1Doc, user2Doc] = await Promise.all([
      db.collection("users").doc(user1Id).get(),
      db.collection("users").doc(user2Id).get(),
    ]);

    const user1Data = user1Doc.data() || {};
    const user2Data = user2Doc.data() || {};

    const dispatchMatchToUser = async (targetId, otherId, otherData) => {
      const title = "Yeni Eşleşme! 🎉";
      const body = `${otherData.name || "Biri"} ile eşleştin! Hemen sohbet et.`;
      await db.collection("users").doc(targetId)
        .collection("notifications").doc(`match_${chatId}_${targetId}`)
        .create({
          senderId: otherId,
          title,
          body,
          type: "chat",
          senderName: String(otherData.name || "Biri"),
          senderImg: String(otherData.profilePic || ""),
          relatedId: chatId,
          chatId,
          isRead: false,
          needsUnreadIncrement: true,
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
        }).catch((err) => {
          if (err.code !== 6 &&
            !String(err.message || "").includes("ALREADY_EXISTS")) {
            console.error(`Match notification create error (${targetId}):`, err);
          }
        });
    };

    await Promise.all([
      dispatchMatchToUser(user1Id, user2Id, user2Data),
      dispatchMatchToUser(user2Id, user1Id, user1Data),
    ]);
  } catch (err) {
    console.error("onMatchCreated error:", err);
  }
  return null;
});

// ==========================================
// 3. ZAMANLANMIŞ DISCOVERY & HOME FEED ÖN-DERLEYİCİSİ
// ==========================================

/**
 * Serializes a story doc into compact discovery feed metadata.
 * Includes habit-scoring fields (tags, format, word count, rating, timestamps).
 * @param {object} doc Firestore QueryDocumentSnapshot.
 * @return {object} Compact story card map.
 */
function serializeFeedStory(doc) {
  const data = doc.data() || {};
  const stats = data.stats || {};
  const hasAudio = data.hasAudio === true ||
    (data.podcast && data.podcast.isEnabled === true) ||
    data.storyFormat === "audio";
  const coAuthorIds = Array.isArray(data.coAuthorIds) ?
    data.coAuthorIds.filter((x) => typeof x === "string" && x) : [];
  const isDuet = coAuthorIds.length > 0 || data.isDuet === true;
  const coAuthorNames = data.coAuthorNames && typeof data.coAuthorNames === "object" ?
    data.coAuthorNames : {};
  const coAuthorColors = data.coAuthorColors && typeof data.coAuthorColors === "object" ?
    data.coAuthorColors : {};
  const rawSummary = String(data.summary || data.synopsis || "").trim();
  const summary = rawSummary.length > 320 ? `${rawSummary.slice(0, 317)}...` : rawSummary;
  return {
    id: doc.id,
    _id: doc.id,
    title: data.title || "",
    authorId: data.authorId || "",
    authorName: data.authorName || "",
    authorUsername: String(data.authorUsername || "")
      .trim()
      .replace(/^@+/, "")
      .toLowerCase(),
    coverUrl: data.coverUrl || data.img || "",
    categories: Array.isArray(data.categories) ? data.categories : [],
    tags: Array.isArray(data.tags) ? data.tags.slice(0, 8) : [],
    language: data.language || "tr",
    storyFormat: data.storyFormat || (hasAudio ? "audio" : "text"),
    hasAudio,
    isDuet,
    coAuthorIds,
    coAuthorNames,
    coAuthorColors,
    isOriginal: data.isOriginal === true,
    isCompleted: data.isCompleted === true,
    isMature: data.isMature === true,
    chapterCount: Number(stats.chapters || data.chapterCount || 0),
    totalWords: Number(stats.totalWords || data.totalWords || 0),
    rating: Number(data.rating || stats.rating || 0),
    stats,
    summary,
    publishedDate: data.publishedDate ? data.publishedDate.toMillis() : null,
    updatedAt: data.updatedAt ? data.updatedAt.toMillis() : null,
    lastChapterAt: data.lastChapterAt ? data.lastChapterAt.toMillis() : null,
    createdAt: data.createdAt ? data.createdAt.toMillis() : null,
  };
}

/**
 * Computes deterministic 6-hour rotation jitter in [0.93, 1.07] so similarly-scored
 * rising/new stories rotate fairly across reader visits without thrashing.
 */
function deterministicRotationJitter(storyId, nowMs) {
  const bucket = Math.floor(nowMs / (6 * 3600000));
  const seed = `${storyId}:${bucket}`;
  let h = 2166136261;
  for (let i = 0; i < seed.length; i++) {
    h ^= seed.charCodeAt(i);
    h = Math.imul(h, 16777619);
  }
  const unit = ((h >>> 0) % 1000) / 1000; // [0, 1)
  return 0.93 + unit * 0.14;
}

/**
 * Evaluates story craft & completeness so well-crafted new books get full launch
 * boost while empty/placeholder drafts are suppressed from discovery slots.
 */
function computeCraftScore(item) {
  let craft = 0.35;
  const cover = String(item.coverUrl || item.img || "").trim();
  const hasRealCover = cover.length > 8 &&
    !cover.includes("default") &&
    !cover.includes("placeholder");
  if (hasRealCover) craft += 0.25;

  const summary = String(item.summary || "").trim();
  if (summary.length >= 45) {
    craft += 0.25;
  } else if (summary.length >= 15) {
    craft += 0.12;
  }

  const chapters = Number(item.chapterCount || item.stats?.chapters || 0);
  const words = Number(item.totalWords || item.stats?.totalWords || 0);
  if (words >= 1200 || chapters >= 3) {
    craft += 0.35;
  } else if (words >= 400 || chapters >= 2) {
    craft += 0.24;
  } else if (chapters >= 1 || words >= 120) {
    craft += 0.12;
  }

  const hasCat = Array.isArray(item.categories) && item.categories.length > 0;
  const hasTags = Array.isArray(item.tags) && item.tags.length > 0;
  if (hasCat && hasTags) {
    craft += 0.15;
  } else if (hasCat || hasTags) {
    craft += 0.08;
  }

  return Math.min(1.35, craft);
}

/**
 * Codex Wattpad-Class Discovery & Fair-Exposure Scoring Engine.
 * Combines:
 *  1. Sub-linear engagement volume (prevents rich-get-richer veteran monopoly)
 *  2. Bayesian-smoothed engagement/completion conversion rate (rewards early quality)
 *  3. Craft/completeness gate (boosts real new books, suppresses empty drafts)
 *  4. 14-day New-Book Launch Incubator boost
 *  5. Fresh Voice / Emerging Author boost (< 100 followers or joined < 45d or <= 2 works)
 *  6. Active Chapter Momentum boost (updated < 24h / 72h / 7d)
 *  7. Gravity time decay + deterministic 6-hour fair rotation jitter
 *
 * @param {object} item Serialized feed story.
 * @param {object|null} authorMeta Batched author metadata.
 * @param {number} nowMs Current epoch ms.
 * @return {object} Scoring metrics & discovery metadata.
 */
function computeDiscoveryMetrics(item, authorMeta, nowMs) {
  const s = item.stats || {};
  const views = Math.max(0, Number(s.views || 0));
  const likes = Math.max(0, Number(s.likes || 0));
  const comments = Math.max(0, Number(s.comments || 0));
  const libraryAdds = Math.max(0, Number(s.libraryAdds || s.bookmarks || 0));
  const completions = Math.max(0, Number(s.completions || 0));
  const ratingCount = Math.max(0, Number(s.ratingCount || 0));
  const ratingSum = Math.max(0, Number(s.ratingSum || 0));
  const avgRating = ratingCount > 0 ? ratingSum / ratingCount : Number(item.rating || 0);

  const craft = computeCraftScore(item);

  // 1. Sub-linear engagement volume (prevents old 10k-view hits from locking out newcomers)
  const volumeScore =
    14 +
    Math.log1p(views) * 6.0 +
    Math.log1p(likes) * 14.0 +
    Math.log1p(comments) * 18.0 +
    Math.log1p(libraryAdds) * 16.0 +
    Math.log1p(completions) * 20.0;

  // 2. Bayesian-smoothed conversion rate (rewards strong early reader resonance)
  const weightedActions =
    likes + comments * 2.0 + libraryAdds * 1.6 + completions * 2.2;
  const bayesianRate = (weightedActions + 2.5) / (views + 25);
  const qualityRateBonus = Math.min(0.85, bayesianRate) * 115;

  // 3. Rating quality lift
  const ratingBoost = ratingCount > 0 && avgRating > 0
    ? Math.max(-8, (avgRating - 3.0) * Math.log1p(ratingCount) * 10)
    : 0;

  const baseQuality = Math.max(10, (volumeScore + qualityRateBonus + ratingBoost) * craft);

  // 4. 14-day New-Book Launch Incubator Boost (craft-gated)
  const birthTs = item.createdAt || item.publishedDate || nowMs;
  const bookAgeDays = Math.max(0, (nowMs - birthTs) / 86400000);
  let launchBoost = 1.0;
  if (craft >= 0.72) {
    if (bookAgeDays <= 3) launchBoost = 2.15;
    else if (bookAgeDays <= 7) launchBoost = 1.65;
    else if (bookAgeDays <= 14) launchBoost = 1.32;
    else if (bookAgeDays <= 30) launchBoost = 1.12;
  }

  // 5. Emerging / Fresh Author Boost
  const followers = Number(authorMeta?.followers || 0);
  const authorAgeDays = authorMeta?.joinedAtMs
    ? Math.max(0, (nowMs - authorMeta.joinedAtMs) / 86400000)
    : 999;
  const worksCount = Number(authorMeta?.worksCount || 1);
  const isEmergingAuthor =
    followers < 100 || authorAgeDays <= 45 || worksCount <= 2;
  const authorBoost = isEmergingAuthor
    ? 1.42
    : followers < 500
      ? 1.16
      : 1.0;

  // 6. Active Chapter Update Momentum
  const updateTs =
    item.lastChapterAt ||
    item.updatedAt ||
    item.publishedDate ||
    item.createdAt ||
    nowMs;
  const lastUpdateHours = Math.max(0, (nowMs - updateTs) / 3600000);
  const isHotUpdate = lastUpdateHours <= 48;
  let momentumBoost = 1.0;
  if (lastUpdateHours <= 24) momentumBoost = 1.50;
  else if (lastUpdateHours <= 72) momentumBoost = 1.28;
  else if (lastUpdateHours <= 168) momentumBoost = 1.12;

  // 7. Gentle gravity decay + 6-hour deterministic fair rotation
  const decay = Math.pow(lastUpdateHours / 24 + 2.2, -0.92);
  const jitter = deterministicRotationJitter(item.id, nowMs);

  const discoveryScore =
    baseQuality * launchBoost * authorBoost * momentumBoost * decay * jitter;

  // Dedicated Rising / Underdog Score (surfaces promising new books with < 5k views)
  const underdogCurve = 1.0 / Math.log1p(views / 120 + 1.8);
  const risingScore =
    (qualityRateBonus * 1.45 + Math.log1p(weightedActions) * 22 + 24) *
    craft *
    (bookAgeDays <= 14 ? 2.4 : bookAgeDays <= 45 ? 1.55 : 0.85) *
    (isEmergingAuthor ? 1.75 : 1.0) *
    momentumBoost *
    underdogCurve *
    jitter;

  let discoveryBadge = null;
  if (bookAgeDays <= 14 && craft >= 0.8) {
    discoveryBadge = "rising";
  } else if (isHotUpdate && craft >= 0.65) {
    discoveryBadge = "hot_update";
  } else if (isEmergingAuthor && craft >= 0.8) {
    discoveryBadge = "new_author";
  } else if (views < 2500 && craft >= 0.72 && bayesianRate >= 0.14) {
    discoveryBadge = "hidden_gem";
  }

  return {
    discoveryScore,
    risingScore,
    craft,
    bookAgeDays,
    isEmergingAuthor,
    isHotUpdate,
    discoveryBadge,
  };
}

/**
 * Anti-monopoly diversity re-ranker:
 * - Caps max books per author in a shelf
 * - Never places two books by the same author consecutively
 * - Avoids 3+ consecutive books from the exact same primary category
 */
function diversifyStories(
  sortedList,
  { limit = 15, maxPerAuthor = 2, maxConsecutiveCategory = 2 } = {},
) {
  const result = [];
  const usedIds = new Set();
  const authorCounts = new Map();
  const remaining = [...sortedList];

  const getPrimaryCat = (s) =>
    Array.isArray(s.categories) && s.categories.length > 0
      ? String(s.categories[0]).trim()
      : "";

  const tryPick = (strict) => {
    for (let i = 0; i < remaining.length && result.length < limit; i++) {
      const cand = remaining[i];
      if (!cand || usedIds.has(cand.id)) continue;
      const aid = String(cand.authorId || cand.authorName || "");
      const aCount = aid ? (authorCounts.get(aid) || 0) : 0;
      if (aid && aCount >= maxPerAuthor) continue;

      if (strict && result.length > 0) {
        const prevAid = String(
          result[result.length - 1].authorId ||
          result[result.length - 1].authorName ||
          "",
        );
        if (aid && aid === prevAid) continue;

        const cat = getPrimaryCat(cand);
        if (cat && result.length >= maxConsecutiveCategory) {
          let sameRun = true;
          for (let k = 1; k <= maxConsecutiveCategory; k++) {
            if (getPrimaryCat(result[result.length - k]) !== cat) {
              sameRun = false;
              break;
            }
          }
          if (sameRun) continue;
        }
      }

      usedIds.add(cand.id);
      if (aid) authorCounts.set(aid, aCount + 1);
      result.push(cand);
      remaining.splice(i, 1);
      i--;
    }
  };

  tryPick(true);
  if (result.length < limit) tryPick(false);
  return result.slice(0, limit);
}

/**
 * Injects guaranteed rising/new-book exploration slots into a primary feed
 * (Wattpad-style exploration/exploitation blend) without duplicating items.
 */
function injectExplorationSlots(primary, risingPool, slots = [3, 7, 11], limit = 15) {
  const out = [...primary];
  const existingIds = new Set(out.map((s) => s.id));
  const candidates = risingPool.filter((s) => !existingIds.has(s.id));
  let cIdx = 0;

  for (const pos of slots) {
    if (cIdx >= candidates.length) break;
    const insertAt = Math.min(pos, out.length);
    const pick = candidates[cIdx++];
    existingIds.add(pick.id);
    out.splice(insertAt, 0, pick);
  }
  return out.slice(0, limit);
}

/**
 * Builds pre-aggregated category counts, Wattpad-style per-category ranks,
 * rising/new-author pools, and per-language home feed documents.
 * @return {Promise<object>} Aggregation summary.
 */
async function buildDiscoveryAggregations() {
  const nowMs = Date.now();
  const publishedSnap = await db.collection("stories")
    .where("isPublished", "==", true)
    .select(
      "title",
      "authorId",
      "authorName",
      "authorUsername",
      "authorImage",
      "coverUrl",
      "img",
      "categories",
      "tags",
      "language",
      "storyFormat",
      "podcast",
      "coAuthorIds",
      "isOriginal",
      "isCompleted",
      "isMature",
      "rating",
      "stats",
      "summary",
      "publishedDate",
      "updatedAt",
      "lastChapterAt",
      "createdAt",
    )
    .limit(1500)
    .get();

  // Batch-load all unique author profiles (enables Fresh Voice boost, Rising Writers,
  // and authorUsername backfill in a single pass)
  const uniqueAuthorIds = Array.from(
    new Set(
      publishedSnap.docs
        .map((d) => String(d.data().authorId || "").trim())
        .filter(Boolean),
    ),
  );
  const authorMetaMap = new Map();
  for (let i = 0; i < uniqueAuthorIds.length; i += 300) {
    const chunk = uniqueAuthorIds.slice(i, i + 300);
    const refs = chunk.map((uid) => db.collection("users").doc(uid));
    const snaps = refs.length > 0 ? await db.getAll(...refs) : [];
    for (const snap of snaps) {
      if (!snap.exists) continue;
      const ud = snap.data() || {};
      const uStats = ud.stats || {};
      const slug = String(ud.username || "")
        .trim()
        .replace(/^@+/, "")
        .replace(/[^a-zA-Z0-9._-]/g, "");
      const joinedAtMs = ud.joinedAt?.toMillis?.() ||
        ud.createdAt?.toMillis?.() ||
        0;
      authorMetaMap.set(snap.id, {
        uid: snap.id,
        name: String(ud.name || ud.displayName || "").trim(),
        username: slug,
        profilePic: String(ud.profilePic || ud.photoURL || "").trim(),
        isVerified: ud.isVerified === true,
        isFounder: ud.isFounder === true,
        isPremium: hasActivePremium(ud),
        joinIndex: Number(ud.joinIndex || 0) || 0,
        followers: Number(ud.followerCount ?? uStats.followers ?? 0) || 0,
        worksCount: Number(uStats.works || 0) || 0,
        totalViews: Number(uStats.totalViews || 0) || 0,
        joinedAtMs,
      });
    }
  }

  // Backfill authorUsername onto published stories missing it
  const missingUsernameDocs = publishedSnap.docs.filter((d) => {
    const u = String(d.data().authorUsername || "").trim();
    const aid = String(d.data().authorId || "").trim();
    return !u && aid && authorMetaMap.get(aid)?.username;
  });
  if (missingUsernameDocs.length > 0) {
    let backfillBatch = db.batch();
    let backfillOps = 0;
    for (const storyDoc of missingUsernameDocs) {
      const aid = String(storyDoc.data().authorId || "").trim();
      const slug = authorMetaMap.get(aid)?.username;
      if (!slug) continue;
      backfillBatch.update(storyDoc.ref, { authorUsername: slug });
      backfillOps++;
      if (backfillOps >= 400) {
        await backfillBatch.commit();
        backfillBatch = db.batch();
        backfillOps = 0;
      }
    }
    if (backfillOps > 0) await backfillBatch.commit();
  }

  const categoryCounts = {};
  const byLang = {};
  const allStories = [];

  for (const doc of publishedSnap.docs) {
    const item = serializeFeedStory(doc);
    const authorMeta = item.authorId ? authorMetaMap.get(item.authorId) : null;
    if (!item.authorUsername && authorMeta?.username) {
      item.authorUsername = authorMeta.username;
    }
    if (!item.authorImage && authorMeta?.profilePic) {
      item.authorImage = authorMeta.profilePic;
    }
    const rawStoryData = doc.data() || {};
    const taxonomy = extractStoryTaxonomy(rawStoryData);
    item._taxonomy = taxonomy;
    item._rawDocRef = doc.ref;
    item._existingTaxonomyHash = String(rawStoryData.taxonomyHash || "");
    item.normalizedTags = taxonomy.normalizedTags;
    item.moods = taxonomy.moods;
    const metrics = computeDiscoveryMetrics(item, authorMeta, nowMs);
    item._score = metrics.discoveryScore;
    item._risingScore = metrics.risingScore;
    item._craft = metrics.craft;
    item._bookAgeDays = metrics.bookAgeDays;
    item._isEmergingAuthor = metrics.isEmergingAuthor;
    if (metrics.discoveryBadge) {
      item.discoveryBadge = metrics.discoveryBadge;
    }
    allStories.push(item);

    const lang = String(item.language || "tr").toLowerCase();
    if (!byLang[lang]) byLang[lang] = [];
    byLang[lang].push(item);

    for (const cat of item.categories) {
      if (typeof cat === "string" && cat.trim()) {
        const key = cat.trim();
        categoryCounts[key] = (categoryCounts[key] || 0) + 1;
      }
    }
  }

  await db.collection("app_config").doc("category_counts").set({
    counts: categoryCounts,
    totalPublished: publishedSnap.size,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  }, { merge: true });

  const stripInternal = (items) =>
    items.map(({
      _score,
      _risingScore,
      _craft,
      _bookAgeDays,
      _isEmergingAuthor,
      _taxonomy,
      _rawDocRef,
      _existingTaxonomyHash,
      ...rest
    }) => rest);

  const buildFeedSections = (list) => {
    // Compute Wattpad-style per-category rank (#1, #2, #3...) inside this language
    const byCategory = new Map();
    for (const s of list) {
      const primaryCat = Array.isArray(s.categories) && s.categories.length > 0
        ? String(s.categories[0]).trim()
        : "";
      if (!primaryCat) continue;
      if (!byCategory.has(primaryCat)) byCategory.set(primaryCat, []);
      byCategory.get(primaryCat).push(s);
    }
    const rankMap = new Map();
    for (const [cat, catList] of byCategory.entries()) {
      catList.sort((a, b) => b._score - a._score);
      catList.forEach((s, idx) => {
        rankMap.set(s.id, { rank: idx + 1, category: cat });
      });
    }
    const rankedList = list.map((s) => {
      const r = rankMap.get(s.id);
      if (!r) return s;
      return {
        ...s,
        discoveryRank: r.rank,
        discoveryCategory: r.category,
        discoveryBadge: s.discoveryBadge || (r.rank <= 3 ? "top_ranked" : null),
      };
    });

    const relaxedAuthorCap = rankedList.length < 30 ? 3 : 2;
    const strictAuthorCap = rankedList.length < 25 ? 2 : 1;

    // Rising Stars: brand-new (<30d) or under-discovered (<2500 views) well-crafted books
    const risingPrimary = rankedList
      .filter((s) =>
        s._craft >= 0.72 &&
        (s._bookAgeDays <= 30 || (s.stats?.views || 0) < 2500),
      )
      .sort((a, b) => b._risingScore - a._risingScore);
    const risingCandidates = risingPrimary.length >= 10
      ? risingPrimary
      : [...rankedList].sort((a, b) => b._risingScore - a._risingScore);
    const risingStars = diversifyStories(risingCandidates, {
      limit: 24,
      maxPerAuthor: strictAuthorCap,
      maxConsecutiveCategory: 2,
    });

    // Fresh Authors: best story per emerging/new writer
    const freshAuthorCandidates = rankedList
      .filter((s) => s._isEmergingAuthor && s._craft >= 0.60)
      .sort((a, b) => b._risingScore - a._risingScore);
    const freshAuthors = diversifyStories(
      freshAuthorCandidates.length >= 8 ? freshAuthorCandidates : risingCandidates,
      { limit: 24, maxPerAuthor: strictAuthorCap, maxConsecutiveCategory: 2 },
    );

    // Trending Now: smart discovery score + guaranteed exploration slots (#4, #8, #12, #16)
    const coreTrending = diversifyStories(
      [...rankedList].sort((a, b) => b._score - a._score),
      { limit: 24, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 2 },
    );
    const trendingNow = injectExplorationSlots(
      coreTrending,
      risingStars,
      [3, 7, 11, 15],
      24,
    );

    // Popular: balanced views + smart velocity, diversified so 1 author can't dominate
    const popular = diversifyStories(
      [...rankedList].sort((a, b) =>
        (Math.log1p(b.stats?.views || 0) * 18 + b._score * 2.2) -
        (Math.log1p(a.stats?.views || 0) * 18 + a._score * 2.2),
      ),
      { limit: 24, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 2 },
    );

    const liked = diversifyStories(
      [...rankedList].sort((a, b) =>
        ((b.stats?.likes || 0) + b._score * 0.4) -
        ((a.stats?.likes || 0) + a._score * 0.4),
      ),
      { limit: 24, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 2 },
    );

    const latestPrimary = [...rankedList]
      .filter((s) => s._craft >= 0.50)
      .sort((a, b) =>
        (b.lastChapterAt || b.updatedAt || b.createdAt || b.publishedDate || 0) -
        (a.lastChapterAt || a.updatedAt || a.createdAt || a.publishedDate || 0),
      );
    const latest = diversifyStories(
      latestPrimary.length >= 12
        ? latestPrimary
        : [...rankedList].sort((a, b) =>
          (b.lastChapterAt || b.updatedAt || b.createdAt || b.publishedDate || 0) -
          (a.lastChapterAt || a.updatedAt || a.createdAt || a.publishedDate || 0),
        ),
      { limit: 24, maxPerAuthor: strictAuthorCap, maxConsecutiveCategory: 2 },
    );

    const originals = diversifyStories(
      rankedList
        .filter((s) => s.isOriginal === true)
        .sort((a, b) => b._score - a._score),
      { limit: 20, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 2 },
    );

    const completed = diversifyStories(
      rankedList
        .filter((s) => s.isCompleted === true)
        .sort((a, b) => b._score - a._score),
      { limit: 24, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 2 },
    );

    const hiddenGemsPrimary = rankedList
      .filter((s) => (s.stats?.views || 0) < 2500 && s._craft >= 0.65)
      .sort((a, b) => b._risingScore - a._risingScore);
    const hiddenGems = diversifyStories(
      hiddenGemsPrimary.length >= 8 ? hiddenGemsPrimary : risingCandidates,
      { limit: 24, maxPerAuthor: strictAuthorCap, maxConsecutiveCategory: 2 },
    );

    const shortReadsPrimary = rankedList
      .filter((s) =>
        (s.totalWords > 0 && s.totalWords < 10000) ||
        (s.chapterCount > 0 && s.chapterCount <= 10),
      )
      .sort((a, b) => b._score - a._score);
    const shortReads = diversifyStories(
      shortReadsPrimary,
      { limit: 20, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 2 },
    );

    const audioStories = diversifyStories(
      rankedList
        .filter((s) => s.hasAudio === true || s.storyFormat === "audio")
        .sort((a, b) => b._score - a._score),
      { limit: 18, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 3 },
    );

    const interactiveStories = diversifyStories(
      rankedList
        .filter((s) => s.storyFormat === "interactive")
        .sort((a, b) => b._score - a._score),
      { limit: 18, maxPerAuthor: relaxedAuthorCap, maxConsecutiveCategory: 3 },
    );

    // Book of the Week: high-craft standout with cover + synopsis (rotated weekly)
    const spotlightPool = rankedList
      .filter((s) => !s.isMature && s.coverUrl && (s.summary || "").length >= 40)
      .sort((a, b) => b._score - a._score)
      .slice(0, 12);
    const weekNumber = Math.floor(nowMs / (7 * 86400000));
    const bookOfTheWeekRaw = spotlightPool.length > 0
      ? spotlightPool[weekNumber % spotlightPool.length]
      : (trendingNow[0] || popular[0] || null);

    // Top 4 Populated Category Shelves (excluding mature)
    const categoryEntries = Array.from(byCategory.entries())
      .filter(([cat, arr]) => cat !== "Yetişkin" && arr.length >= 3)
      .sort((a, b) => b[1].length - a[1].length)
      .slice(0, 4);
    const categoryShelves = categoryEntries.map(([category, arr]) => ({
      category,
      count: arr.length,
      stories: stripInternal(
        diversifyStories(arr, {
          limit: 14,
          maxPerAuthor: relaxedAuthorCap,
          maxConsecutiveCategory: 14,
        }),
      ),
    }));

    // Rising Writers Spotlight: blends 50% top active writers + 50% rising/new voices
    const authorBestMap = new Map();
    for (const s of rankedList) {
      if (!s.authorId) continue;
      const prev = authorBestMap.get(s.authorId);
      if (!prev || s._risingScore > prev._risingScore) {
        authorBestMap.set(s.authorId, s);
      }
    }
    const writerPool = [];
    for (const [aid, bestStory] of authorBestMap.entries()) {
      const meta = authorMetaMap.get(aid);
      const displayName = (meta?.name || bestStory.authorName || "").trim();
      if (!displayName || displayName.toLowerCase() === "user" || displayName.startsWith("User_")) {
        continue;
      }
      writerPool.push({
        uid: aid,
        name: displayName,
        username: meta?.username || bestStory.authorUsername || "",
        profilePic: meta?.profilePic || bestStory.authorImage || "",
        isVerified: meta?.isVerified === true,
        isFounder: meta?.isFounder === true,
        isPremium: meta?.isPremium === true,
        joinIndex: meta?.joinIndex || 0,
        followersCount: meta?.followers || 0,
        totalViews: meta?.totalViews || bestStory.stats?.views || 0,
        isRising: bestStory._isEmergingAuthor === true,
        _rankScore: bestStory._score,
        _risingRank: bestStory._risingScore,
      });
    }
    const topWriters = [...writerPool]
      .sort((a, b) => b._rankScore - a._rankScore)
      .slice(0, 6);
    const emergingWriters = [...writerPool]
      .filter((w) => w.isRising)
      .sort((a, b) => b._risingRank - a._risingRank);
    const risingWriters = [];
    const seenW = new Set();
    let tIdx = 0;
    let eIdx = 0;
    while (risingWriters.length < 12 && (tIdx < topWriters.length || eIdx < emergingWriters.length)) {
      if (tIdx < topWriters.length) {
        const w = topWriters[tIdx++];
        if (!seenW.has(w.uid)) {
          seenW.add(w.uid);
          const { _rankScore, _risingRank, ...cleanW } = w;
          risingWriters.push(cleanW);
        }
      }
      if (risingWriters.length < 12 && eIdx < emergingWriters.length) {
        const w = emergingWriters[eIdx++];
        if (!seenW.has(w.uid)) {
          seenW.add(w.uid);
          const { _rankScore, _risingRank, ...cleanW } = w;
          risingWriters.push(cleanW);
        }
      }
    }

    return {
      popular: stripInternal(popular),
      liked: stripInternal(liked),
      trendingNow: stripInternal(trendingNow),
      risingStars: stripInternal(risingStars),
      freshAuthors: stripInternal(freshAuthors),
      risingWriters,
      latest: stripInternal(latest),
      originals: stripInternal(originals),
      completed: stripInternal(completed),
      hiddenGems: stripInternal(hiddenGems),
      shortReads: stripInternal(shortReads),
      audioStories: stripInternal(audioStories),
      interactiveStories: stripInternal(interactiveStories),
      bookOfTheWeek: bookOfTheWeekRaw ? stripInternal([bookOfTheWeekRaw])[0] : null,
      categoryShelves,
    };
  };

  const languages = Object.keys(byLang);
  let batch = db.batch();
  let writeOps = 0;

  // Build Wattpad-style per-tag rankings & Explore index (global + per-language)
  const globalTax = buildExploreTaxonomyIndex(allStories);
  const perLangRankMap = new Map();

  for (const lang of languages) {
    const langStories = byLang[lang] || [];
    const langTax = buildExploreTaxonomyIndex(
      langStories.length >= 5 ? langStories : allStories,
    );
    for (const [sid, ranks] of langTax.tagRanksByStoryId.entries()) {
      if (!perLangRankMap.has(sid)) perLangRankMap.set(sid, ranks);
    }
    batch.set(db.collection("app_config").doc(`explore_index_${lang}`), {
      language: lang,
      ...langTax.exploreIndex,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    writeOps++;
    if (writeOps >= 400) {
      await batch.commit();
      batch = db.batch();
      writeOps = 0;
    }
  }

  batch.set(db.collection("app_config").doc("explore_index"), {
    language: "all",
    ...globalTax.exploreIndex,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  });
  writeOps++;

  // Attach bestTagRank onto serialized feed items before generating home feeds
  for (const s of allStories) {
    const ranks = perLangRankMap.get(s.id) || globalTax.tagRanksByStoryId.get(s.id) || [];
    if (ranks.length > 0) {
      s.tagRanks = ranks;
      s.bestTagRank = ranks[0];
    }
  }

  // Diff-sync taxonomy & Wattpad tagRanks onto every published story document
  let storiesTaxUpdated = 0;
  for (const s of allStories) {
    const tax = s._taxonomy;
    const ranks = perLangRankMap.get(s.id) || globalTax.tagRanksByStoryId.get(s.id) || [];
    const bestTagRank = ranks.length > 0 ? ranks[0] : null;
    const payload = {
      normalizedTags: tax.normalizedTags,
      moods: tax.moods,
      moodScores: tax.moodScores,
      searchKeywords: tax.searchKeywords,
      tagRanks: ranks,
      ...(bestTagRank ? { bestTagRank } : {}),
    };
    const nextHash = crypto
      .createHash("sha1")
      .update(JSON.stringify(payload))
      .digest("hex")
      .slice(0, 16);
    if (nextHash === s._existingTaxonomyHash) continue;

    batch.update(s._rawDocRef, {
      ...payload,
      ...(!bestTagRank ? { bestTagRank: admin.firestore.FieldValue.delete() } : {}),
      taxonomyHash: nextHash,
    });
    writeOps++;
    storiesTaxUpdated++;
    if (writeOps >= 380) {
      await batch.commit();
      batch = db.batch();
      writeOps = 0;
    }
  }

  for (const lang of languages) {
    const source = byLang[lang].length >= 5 ? byLang[lang] : allStories;
    const sections = buildFeedSections(source);
    batch.set(db.collection("app_config").doc(`home_feed_${lang}`), {
      language: lang,
      algorithmVersion: 2,
      ...sections,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    writeOps++;
    if (writeOps >= 400) {
      await batch.commit();
      batch = db.batch();
      writeOps = 0;
    }
  }
  if (writeOps > 0) await batch.commit();

  return {
    totalPublished: publishedSnap.size,
    languagesBuilt: languages.length,
    categoriesCount: Object.keys(categoryCounts).length,
    trendingTagsCount: globalTax.exploreIndex.trendingTags.length,
    storiesTaxUpdated,
    algorithmVersion: 2,
  };
}

/**
 * Immediately enriches story taxonomy (normalizedTags, moods, moodScores, searchKeywords)
 * whenever metadata changes, and refreshes discovery feeds when a new book publishes.
 */
exports.onStoryPublished = onDocumentWritten("stories/{storyId}", async (event) => {
  const before = event.data?.before?.data() || null;
  const after = event.data?.after?.data() || null;
  if (!after) return null;

  const metaChanged =
    !before ||
    before.title !== after.title ||
    before.summary !== after.summary ||
    before.description !== after.description ||
    before.authorName !== after.authorName ||
    JSON.stringify(before.tags || []) !== JSON.stringify(after.tags || []) ||
    JSON.stringify(before.categories || []) !== JSON.stringify(after.categories || []) ||
    JSON.stringify(before.manualMoods || []) !== JSON.stringify(after.manualMoods || []) ||
    !Array.isArray(after.moods) ||
    !Array.isArray(after.normalizedTags);

  if (metaChanged) {
    try {
      const tax = extractStoryTaxonomy(after);
      const existingRanks = Array.isArray(after.tagRanks) ? after.tagRanks : [];
      const existingBest = after.bestTagRank || null;
      const hashPayload = {
        normalizedTags: tax.normalizedTags,
        moods: tax.moods,
        moodScores: tax.moodScores,
        searchKeywords: tax.searchKeywords,
        tagRanks: existingRanks,
        ...(existingBest ? { bestTagRank: existingBest } : {}),
      };
      const nextHash = crypto
        .createHash("sha1")
        .update(JSON.stringify(hashPayload))
        .digest("hex")
        .slice(0, 16);

      if (nextHash !== String(after.taxonomyHash || "")) {
        await event.data.after.ref.update({
          normalizedTags: tax.normalizedTags,
          moods: tax.moods,
          moodScores: tax.moodScores,
          searchKeywords: tax.searchKeywords,
          taxonomyHash: nextHash,
        });
      }
    } catch (err) {
      console.error(`Story taxonomy sync error (${event.params.storyId}):`, err);
    }
  }

  const justPublished = before?.isPublished !== true && after.isPublished === true;
  if (!justPublished) return null;
  try {
    await buildDiscoveryAggregations();
  } catch (err) {
    console.error(`onStoryPublished feed rebuild failed (${event.params.storyId}):`, err);
  }
  return null;
});

/**
 * Builds 100% real, Wattpad-standard leaderboards from live published stories and
 * active, non-deleted, non-system user profiles, storing the public snapshot at
 * `app_config/leaderboards` so Mobile & Web render identical tamper-proof rankings.
 */
async function buildLeaderboardsAggregation() {
  const isExcludedSystemOrDeletedUser = (uid, data) => {
    if (!uid || uid === "codex_library_official") return true;
    const u = data || {};
    if (
      u.isDeleted === true ||
      u.deleted === true ||
      u.status === "deleted" ||
      u.isBanned === true ||
      u.isTest === true
    ) {
      return true;
    }
    const cleanHandle = String(u.username || "")
      .trim()
      .toLowerCase()
      .replace(/^@/, "");
    if (cleanHandle === "codex" || cleanHandle === "deleted") return true;
    return false;
  };

  const resolveDisplayName = (data) => {
    const rawName = String(data?.name || data?.displayName || "").trim();
    const rawUser = String(data?.username || "").trim().replace(/^@/, "");
    const lower = rawName.toLowerCase();
    const invalid =
      !rawName ||
      lower === "user" ||
      lower === "okur" ||
      lower === "anonim" ||
      lower === "anonymous" ||
      lower === "silinmiş kullanıcı" ||
      lower.startsWith("user_");
    if (!invalid) return rawName;
    if (rawUser && !rawUser.toLowerCase().startsWith("user_") && rawUser.toLowerCase() !== "deleted") {
      return rawUser;
    }
    return "";
  };

  // 1. Aggregate top published stories using field projection (saves bandwidth & RAM)
  const topStoriesPool = [];
  const authorStoryAgg = new Map(); // authorId -> { works, views, likes, comments, words }

  await paginateQueryBatch(
    db.collection("stories")
      .where("isPublished", "==", true)
      .select(
        "title",
        "coverUrl",
        "authorId",
        "authorName",
        "category",
        "categories",
        "stats",
        "views",
        "likes",
        "chapterCount",
        "wordCount",
        "rating",
        "ratingCount",
        "isDeleted",
        "status",
        "moderationHidden",
      ),
    async (docs) => {
      for (const d of docs) {
        const s = d.data() || {};
        if (s.isDeleted === true || s.status === "deleted" || s.moderationHidden === true) continue;
        const authorId = String(s.authorId || "").trim();
        if (!authorId || authorId === "codex_library_official") continue;

        const st = s.stats && typeof s.stats === "object" ? s.stats : {};
        const views = Math.max(0, Number(st.views || s.views || 0) || 0);
        const likes = Math.max(0, Number(st.likes || s.likes || 0) || 0);
        const comments = Math.max(0, Number(st.totalComments || st.comments || 0) || 0);
        const chapters = Math.max(1, Number(st.chapters || s.chapterCount || 1) || 1);
        const totalWords = Math.max(0, Number(st.totalWords || s.wordCount || 0) || 0);
        const rating = Math.max(0, Math.min(5, Number(st.rating || s.rating || 0) || 0));
        const ratingCount = Math.max(0, Number(st.ratingCount || s.ratingCount || 0) || 0);

        const prev = authorStoryAgg.get(authorId) || {
          works: 0,
          views: 0,
          likes: 0,
          comments: 0,
          words: 0,
        };
        prev.works += 1;
        prev.views += views;
        prev.likes += likes;
        prev.comments += comments;
        prev.words += totalWords;
        authorStoryAgg.set(authorId, prev);

        const engagementScore = Math.round(
          views + likes * 6 + comments * 8 + rating * Math.min(ratingCount, 50) * 5,
        );
        if (engagementScore > 0) {
          const title = String(s.title || "").trim();
          if (title) {
            topStoriesPool.push({
              storyId: d.id,
              title,
              coverUrl: String(s.coverUrl || ""),
              authorId,
              authorName: String(s.authorName || "").trim(),
              category: String(
                s.category ||
                (Array.isArray(s.categories) && s.categories[0]) ||
                "",
              ),
              views,
              likes,
              comments,
              chapters,
              rating: Math.round(rating * 10) / 10,
              ratingCount,
              engagementScore,
            });
          }
        }
      }
    },
    300,
  );

  topStoriesPool.sort((a, b) =>
    (b.engagementScore - a.engagementScore) || (b.views - a.views),
  );
  const topStories = topStoriesPool.slice(0, 25);

  // 2. BILLING SHIELD (>99% cost cut): Replace full `users` collection scan with
  //    targeted indexed top-60 projected queries + batch fetch of top author profiles!
  const userSelectFields = [
    "name",
    "displayName",
    "username",
    "profilePic",
    "photoURL",
    "isVerified",
    "isFounder",
    "joinIndex",
    "isPremium",
    "premiumUntil",
    "isDeleted",
    "deleted",
    "status",
    "isBanned",
    "isTest",
    "followerCount",
    "xp",
    "readingStreak",
    "streaks",
    "weeklyStats",
    "stats",
  ];

  const candidateUsers = new Map(); // uid -> userData
  const addDocs = (snap) => {
    if (!snap || !snap.docs) return;
    for (const d of snap.docs) {
      if (!candidateUsers.has(d.id)) candidateUsers.set(d.id, d.data() || {});
    }
  };

  const indexedQueries = [
    db.collection("users").orderBy("stats.words", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("stats.chapters", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("stats.written_words", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("followerCount", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("stats.comments", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("xp", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("readingStreak", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("stats.gifts_sent", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("weeklyStats.wordsRead", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
    db.collection("users").orderBy("weeklyStats.wordsWritten", "desc").limit(60).select(...userSelectFields).get().catch(() => null),
  ];

  const [prevLbSnap, ...qResults] = await Promise.all([
    db.collection("app_config").doc("leaderboards").get().catch(() => null),
    ...indexedQueries,
  ]);
  for (const res of qResults) addDocs(res);

  // Batch-fetch top 60 authors by views & works via getAll (1 batched RPC instead of full user scan!)
  const topAuthorIds = new Set([
    ...[...authorStoryAgg.entries()].sort((a, b) => b[1].views - a[1].views).slice(0, 50).map(([id]) => id),
    ...[...authorStoryAgg.entries()].sort((a, b) => b[1].works - a[1].works).slice(0, 50).map(([id]) => id),
    ...[...authorStoryAgg.entries()].sort((a, b) => b[1].words - a[1].words).slice(0, 50).map(([id]) => id),
  ]);
  const missingAuthorRefs = [...topAuthorIds]
    .filter((id) => !candidateUsers.has(id))
    .map((id) => db.collection("users").doc(id));
  for (let i = 0; i < missingAuthorRefs.length; i += 80) {
    const chunk = missingAuthorRefs.slice(i, i + 80);
    const docs = await db.getAll(...chunk).catch(() => []);
    for (const d of docs) {
      if (d && d.exists) candidateUsers.set(d.id, d.data() || {});
    }
  }

  const buckets = {
    author_reads: [],
    author_works: [],
    author_words: [],
    reader_words: [],
    reader_chapters: [],
    top_followers: [],
    top_community: [],
    top_xp: [],
    top_streaks: [],
    top_patrons: [],
    weekly_readers: [],
    weekly_writers: [],
  };

  const nowDate = new Date();
  const curWeekKey = `${nowDate.getUTCFullYear()}-W${String(Math.ceil(nowDate.getUTCDate() / 7)).padStart(2, "0")}`;

  for (const [uid, u] of candidateUsers.entries()) {
    if (isExcludedSystemOrDeletedUser(uid, u)) continue;
    const name = resolveDisplayName(u);
    if (!name) continue;

    const st = u.stats && typeof u.stats === "object" ? u.stats : {};
    const agg = authorStoryAgg.get(uid);
    const joinIndexNum = Number(u.joinIndex || 0) || 0;
    const baseRow = {
      uid,
      id: uid,
      name,
      username: String(u.username || "").trim(),
      profilePic: String(u.profilePic || u.photoURL || ""),
      isVerified: u.isVerified === true,
      isFounder: u.isFounder === true || (joinIndexNum > 0 && joinIndexNum <= 1000),
      isPremium: hasActivePremium(u),
      ...(joinIndexNum > 0 ? { joinIndex: joinIndexNum } : {}),
    };

    const realAuthorViews = agg ? agg.views : 0;
    const realAuthorWorks = agg ? agg.works : 0;
    const realWrittenWords = Math.max(
      Math.floor(Number(st.written_words || 0) || 0),
      agg ? agg.words : 0,
    );
    const wordsRead = Math.floor(Number(st.words || 0) || 0);
    const chaptersRead = Math.floor(Number(st.chapters || 0) || 0);
    const followers = Math.max(
      Math.floor(Number(u.followerCount || 0) || 0),
      Math.floor(Number(st.followers || 0) || 0),
    );
    const communityScore =
      Math.floor(Number(st.comments || 0) || 0) +
      Math.floor(Number(st.ratings || 0) || 0);
    const totalXp = Math.max(
      Math.floor(Number(u.xp || 0) || 0),
      Math.floor(Number(st.xp || 0) || 0),
    );
    const activeStreak = Math.max(
      Math.floor(Number(u.streaks?.reading?.current || 0) || 0),
      Math.floor(Number(u.streaks?.writing?.current || 0) || 0),
      Math.floor(Number(u.readingStreak || 0) || 0),
    );
    const giftsSent = Math.floor(Number(st.gifts_sent || 0) || 0);
    const wStats = u.weeklyStats && typeof u.weeklyStats === "object" ? u.weeklyStats : {};
    const weeklyWordsRead = wStats.weekKey === curWeekKey ? Math.floor(Number(wStats.wordsRead || 0) || 0) : 0;
    const weeklyWordsWritten = wStats.weekKey === curWeekKey ? Math.floor(Number(wStats.wordsWritten || 0) || 0) : 0;

    if (realAuthorViews > 0) buckets.author_reads.push({ ...baseRow, score: realAuthorViews, works: realAuthorWorks });
    if (realAuthorWorks > 0) buckets.author_works.push({ ...baseRow, score: realAuthorWorks, views: realAuthorViews });
    if (realWrittenWords > 0) buckets.author_words.push({ ...baseRow, score: realWrittenWords });
    if (wordsRead > 0) buckets.reader_words.push({ ...baseRow, score: wordsRead });
    if (chaptersRead > 0) buckets.reader_chapters.push({ ...baseRow, score: chaptersRead });
    if (followers > 0) buckets.top_followers.push({ ...baseRow, score: followers });
    if (communityScore > 0) buckets.top_community.push({ ...baseRow, score: communityScore });
    if (totalXp > 0) buckets.top_xp.push({ ...baseRow, score: totalXp });
    if (activeStreak > 0) buckets.top_streaks.push({ ...baseRow, score: activeStreak });
    if (giftsSent > 0) buckets.top_patrons.push({ ...baseRow, score: giftsSent });
    if (weeklyWordsRead > 0) buckets.weekly_readers.push({ ...baseRow, score: weeklyWordsRead });
    if (weeklyWordsWritten > 0) buckets.weekly_writers.push({ ...baseRow, score: weeklyWordsWritten });
  }

  const prevData = prevLbSnap && prevLbSnap.exists ? (prevLbSnap.data() || {}) : {};
  const finalizeWithDelta = (key, arr, tieField) => {
    const prevList = Array.isArray(prevData[key]) ? prevData[key] : [];
    const prevRankMap = new Map();
    prevList.forEach((r, idx) => {
      const id = String(r?.uid || r?.id || "");
      if (id) prevRankMap.set(id, idx + 1);
    });
    return arr
      .sort((a, b) => (b.score - a.score) || ((b[tieField] || 0) - (a[tieField] || 0)))
      .slice(0, 25)
      .map((row, idx) => {
        const prevRank = prevRankMap.get(row.uid);
        const rankDelta = prevRank ? prevRank - (idx + 1) : null;
        return { ...row, rankDelta };
      });
  };

  const topXpRows = finalizeWithDelta("top_xp", buckets.top_xp);
  const payload = {
    version: 3,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    weekKey: curWeekKey,
    top_stories: topStories,
    author_reads: finalizeWithDelta("author_reads", buckets.author_reads, "works"),
    author_works: finalizeWithDelta("author_works", buckets.author_works, "views"),
    author_words: finalizeWithDelta("author_words", buckets.author_words),
    reader_words: finalizeWithDelta("reader_words", buckets.reader_words),
    reader_chapters: finalizeWithDelta("reader_chapters", buckets.reader_chapters),
    top_followers: finalizeWithDelta("top_followers", buckets.top_followers),
    top_community: finalizeWithDelta("top_community", buckets.top_community),
    top_xp: topXpRows,
    topXp: topXpRows, // Legacy compatibility alias for UserProfileTabsClient
    top_streaks: finalizeWithDelta("top_streaks", buckets.top_streaks),
    top_patrons: finalizeWithDelta("top_patrons", buckets.top_patrons),
    weekly_readers: finalizeWithDelta("weekly_readers", buckets.weekly_readers),
    weekly_writers: finalizeWithDelta("weekly_writers", buckets.weekly_writers),
  };

  await db.collection("app_config").doc("leaderboards").set(payload);
  return {
    topStories: topStories.length,
    authorReads: payload.author_reads.length,
    readerWords: payload.reader_words.length,
    topFollowers: payload.top_followers.length,
    topXp: payload.top_xp.length,
    candidatesScanned: candidateUsers.size,
  };
}

exports.rebuildDiscoveryFeeds = onSchedule(
  { schedule: "every 3 hours", memory: "512MiB", timeoutSeconds: 180 },
  async () => {
    await buildDiscoveryAggregations();
    await buildLeaderboardsAggregation().catch((err) =>
      console.error("Scheduled buildLeaderboardsAggregation error:", err),
    );
  },
);

exports.rebuildDiscoveryFeedsNow = onCall(async (request) => {
  await requireAdmin(request);
  const discovery = await buildDiscoveryAggregations();
  const leaderboards = await buildLeaderboardsAggregation().catch(() => null);
  return { discovery, leaderboards };
});

exports.rebuildLeaderboardsNow = onCall(async (request) => {
  await requireAdmin(request);
  return buildLeaderboardsAggregation();
});

// ==========================================
// 4. AGORA TOKEN GENERATION (Lazy-loaded module)
// ==========================================

exports.generateAgoraToken = onCall(async (request) => {
  const userId = verifyUser(request);
  const { RtcTokenBuilder, RtcRole } = require("agora-access-token");
  const appId = process.env.AGORA_APP_ID;
  const appCertificate = process.env.AGORA_APP_CERTIFICATE;

  if (!appId || !appCertificate || appId === "YOUR_APP_ID" ||
    appCertificate === "YOUR_APP_CERTIFICATE") {
    throw new HttpsError(
      "failed-precondition",
      "Agora ses servisi sunucu üzerinde yapılandırılmamış.",
    );
  }

  const { channelId, roomId } = request.data || {};
  if (typeof channelId !== "string" || !channelId ||
    (roomId != null && (typeof roomId !== "string" || !roomId))) {
    throw new HttpsError("invalid-argument", "Kanal veya oda geçersiz.");
  }

  const channelRef = db.collection("channels").doc(channelId);
  const channelDoc = await channelRef.get();
  if (!channelDoc.exists) {
    throw new HttpsError("not-found", "Kanal bulunamadı.");
  }
  const [memberDoc, roomDoc] = await Promise.all([
    channelRef.collection("members").doc(userId).get(),
    roomId ? channelRef.collection("rooms").doc(roomId).get() :
      Promise.resolve(null),
  ]);
  const channel = channelDoc.data() || {};
  const member = memberDoc.data() || {};
  if (channel.ownerId !== userId && !memberDoc.exists) {
    throw new HttpsError("permission-denied", "Kanal üyesi olmanız gerekir.");
  }
  if (roomId && !roomDoc.exists) {
    throw new HttpsError("not-found", "Ses odası bulunamadı.");
  }
  if (roomId && roomDoc.data().isPrivate === true) {
    const roomMember = await channelRef.collection("rooms").doc(roomId)
      .collection("members").doc(userId).get();
    if (!roomMember.exists && channel.ownerId !== userId &&
      member.role !== "admin") {
      throw new HttpsError(
        "permission-denied",
        "Bu ses odasına erişiminiz yok.",
      );
    }
  }

  let uid = 2166136261;
  for (let i = 0; i < userId.length; i++) {
    uid = Math.imul(uid ^ userId.charCodeAt(i), 16777619) >>> 0;
  }
  if (uid === 0) uid = 1;
  const channelName = roomId ? `${channelId}_${roomId}` : channelId;
  const role = RtcRole.PUBLISHER;

  const expirationTimeInSeconds = 3600;
  const currentTimestamp = Math.floor(Date.now() / 1000);
  const privilegeExpiredTs = currentTimestamp + expirationTimeInSeconds;

  try {
    const token = RtcTokenBuilder.buildTokenWithUid(
      appId,
      appCertificate,
      channelName,
      uid,
      role,
      privilegeExpiredTs,
    );
    return { token: token };
  } catch (err) {
    console.error(err);
    throw new HttpsError("internal", "Token generation failed");
  }
});

/**
 * Validates Turkish IBAN format and ISO 13616 MOD-97 checksum.
 * @param {string} raw Raw IBAN string.
 * @return {boolean} True when valid TR IBAN.
 */
function isValidTurkishIban(raw) {
  const clean = String(raw || "").replace(/\s+/g, "").toUpperCase();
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

const PAYOUT_MAX_ACTIVE_PENDING = 3;

function roundCurrency(val) {
  return round2(val);
}

/**
 * Verified writer payout request handler with atomic escrow locking on users/{uid}.
 * Uses live Seçenek A economy settings from `app_config/economy`.
 */
exports.requestWithdrawal = onCall(async (request) => {
  const uid = verifyUser(request);
  const token = request.auth?.token || {};
  const provider = token.firebase?.sign_in_provider;
  if (provider === "password" && token.email_verified !== true) {
    throw new HttpsError(
      "failed-precondition",
      "Please verify your email address before requesting a payout.",
      { code: "EMAIL_NOT_VERIFIED" },
    );
  }

  const economy = await getEconomyConfig(db);
  const usdRate = usdToTlParity(economy);

  const data = request.data || {};
  const fullName = String(data.fullName || "").trim();
  const paymentInfo = String(data.paymentInfo || data.iban || "").trim();
  const rawCurrency = String(data.currency || "TL").trim().toUpperCase();
  const isTL = rawCurrency === "TL" || rawCurrency === "TRY" || rawCurrency === "₺";
  const amount = roundCurrency(data.amount);

  if (fullName.length < 4 || fullName.length > 100 ||
    fullName.split(/\s+/).filter(Boolean).length < 2) {
    throw new HttpsError(
      "invalid-argument",
      "Please enter the account holder's full first and last name.",
      { code: "INVALID_FULL_NAME" },
    );
  }

  const normalizedPayment = isTL
    ? paymentInfo.replace(/\s+/g, "").toUpperCase()
    : paymentInfo;

  if (isTL) {
    if (!isValidTurkishIban(normalizedPayment)) {
      throw new HttpsError(
        "invalid-argument",
        "Invalid Turkish IBAN. Enter a valid 26-character IBAN starting with TR.",
        { code: "INVALID_IBAN" },
      );
    }
  } else if (normalizedPayment.length < 6 || normalizedPayment.length > 160) {
    throw new HttpsError(
      "invalid-argument",
      "Please enter valid SWIFT / PayPal payout account details.",
      { code: "INVALID_PAYMENT_INFO" },
    );
  }

  const minLimit = isTL ? economy.minWithdrawTL : economy.minWithdrawUSD;
  if (!Number.isFinite(amount) || amount < minLimit) {
    throw new HttpsError(
      "invalid-argument",
      `Minimum withdrawal amount is ${minLimit} ${isTL ? "TRY" : "USD"}.`,
      { code: "BELOW_MIN_WITHDRAWAL", minLimit, currency: isTL ? "TRY" : "USD" },
    );
  }

  const requestedTL = roundCurrency(
    isTL ? amount : amount * usdRate,
  );
  if (requestedTL > economy.maxWithdrawTL) {
    throw new HttpsError(
      "invalid-argument",
      `Maximum single withdrawal limit is ${economy.maxWithdrawTL} TRY.`,
      { code: "ABOVE_MAX_WITHDRAWAL", maxWithdrawTL: economy.maxWithdrawTL },
    );
  }

  const userRef = db.collection("users").doc(uid);

  // Account for any legacy pending requests created before atomic escrowLocked existed
  // Single-field query avoids composite index requirements.
  const legacyPendingSnap = await db.collection("withdrawal_requests")
    .where("userId", "==", uid)
    .where("status", "==", "pending")
    .limit(100)
    .get();

  let legacyUnescrowedTL = 0;
  let legacyUnescrowedCount = 0;
  for (const docSnap of legacyPendingSnap.docs) {
    const pData = docSnap.data() || {};
    if (pData.status !== "pending" || pData.escrowLocked === true) continue;
    const pAmt = Number(pData.amount || 0);
    const pCur = String(pData.currency || "TL").toUpperCase();
    const pIsTL = pCur === "TL" || pCur === "TRY" || pCur === "₺";
    legacyUnescrowedTL += pIsTL ? pAmt : pAmt * usdRate;
    legacyUnescrowedCount += 1;
  }

  return db.runTransaction(async (tx) => {
    const userDoc = await tx.get(userRef);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "User account not found.", {
        code: "USER_NOT_FOUND",
      });
    }
    const uData = userDoc.data() || {};
    if (uData.isBanned === true) {
      throw new HttpsError(
        "permission-denied",
        "Suspended accounts cannot request withdrawals.",
        { code: "ACCOUNT_SUSPENDED" },
      );
    }

    const stats = uData.stats || {};
    const totalNetTL = computeAuthorTotalNetTL(stats, economy);
    const withdrawnTL = Math.max(0, roundCurrency(stats.withdrawnTL || 0));
    const storedPendingTL = Math.max(
      0,
      roundCurrency(stats.pendingWithdrawalTL || 0),
    );
    const storedPendingCount = Math.max(
      0,
      Number(stats.pendingWithdrawalCount || 0),
    );

    const effectivePendingTL = roundCurrency(
      storedPendingTL + legacyUnescrowedTL,
    );
    const effectivePendingCount = storedPendingCount + legacyUnescrowedCount;

    if (effectivePendingCount >= PAYOUT_MAX_ACTIVE_PENDING) {
      throw new HttpsError(
        "failed-precondition",
        `You can have at most ${PAYOUT_MAX_ACTIVE_PENDING} pending withdrawal requests at once.`,
        { code: "MAX_PENDING_REACHED", maxPending: PAYOUT_MAX_ACTIVE_PENDING },
      );
    }

    const availableTL = Math.max(
      0,
      roundCurrency(totalNetTL - withdrawnTL - effectivePendingTL),
    );

    if (requestedTL > availableTL + 0.01) {
      return {
        success: false,
        error: "INSUFFICIENT_BALANCE",
        available: roundCurrency(
          isTL ? availableTL : availableTL / usdRate,
        ),
      };
    }

    const nextPendingTL = roundCurrency(storedPendingTL + requestedTL);
    const nextPendingCount = storedPendingCount + 1;
    const availableAfterTL = Math.max(0, roundCurrency(availableTL - requestedTL));
    const userName = String(
      uData.name || uData.username || uData.displayName || fullName,
    ).trim();

    tx.update(userRef, {
      "stats.pendingWithdrawalTL": nextPendingTL,
      "stats.pendingWithdrawalCount": nextPendingCount,
    });

    const reqRef = db.collection("withdrawal_requests").doc();
    tx.set(reqRef, {
      userId: uid,
      userName,
      fullName,
      paymentInfo: normalizedPayment,
      iban: normalizedPayment,
      amount,
      amountTL: requestedTL,
      currency: isTL ? "TL" : "USD",
      payoutRateTL: economy.coinPayoutTL,
      payoutRateUSD: economy.coinPayoutUSD,
      usdToTlRate: usdRate,
      escrowLocked: true,
      verifiedIban: isTL,
      emailVerified: token.email_verified === true,
      totalNetTLAtRequest: totalNetTL,
      withdrawnTLAtRequest: withdrawnTL,
      pendingTLAtRequest: effectivePendingTL,
      availableAfterTL,
      status: "pending",
      requestedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      requestId: reqRef.id,
      amountTL: requestedTL,
      availableRemaining: roundCurrency(
        isTL ? availableAfterTL : availableAfterTL / usdRate,
      ),
    };
  });
});

/**
 * Allows a writer to cancel their own still-pending withdrawal request,
 * atomically releasing the locked escrow balance back to available funds.
 */
exports.cancelWithdrawalRequest = onCall(async (request) => {
  const uid = verifyUser(request);
  const requestId = String(request.data?.requestId || "").trim();
  if (!requestId) {
    throw new HttpsError("invalid-argument", "Invalid withdrawal request ID.", {
      code: "INVALID_REQUEST_ID",
    });
  }

  const economy = await getEconomyConfig(db);
  const usdRate = usdToTlParity(economy);
  const reqRef = db.collection("withdrawal_requests").doc(requestId);
  const userRef = db.collection("users").doc(uid);

  return db.runTransaction(async (tx) => {
    const [reqSnap, userSnap] = await Promise.all([
      tx.get(reqRef),
      tx.get(userRef),
    ]);
    if (!reqSnap.exists) {
      throw new HttpsError("not-found", "Withdrawal request not found.", {
        code: "REQUEST_NOT_FOUND",
      });
    }
    const reqData = reqSnap.data() || {};
    if (reqData.userId !== uid) {
      throw new HttpsError(
        "permission-denied",
        "You can only cancel your own withdrawal request.",
        { code: "FORBIDDEN_REQUEST" },
      );
    }
    if (reqData.status !== "pending") {
      throw new HttpsError(
        "failed-precondition",
        "Only pending withdrawal requests can be cancelled.",
        { code: "REQUEST_NOT_PENDING" },
      );
    }

    const reqCur = String(reqData.currency || "TL").toUpperCase();
    const reqIsTL = reqCur === "TL" || reqCur === "TRY" || reqCur === "₺";
    const reqAmountTL = roundCurrency(
      Number(reqData.amountTL ||
        (reqIsTL
          ? Number(reqData.amount || 0)
          : Number(reqData.amount || 0) * usdRate)),
    );

    tx.update(reqRef, {
      status: "cancelled",
      cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    if (userSnap.exists && reqData.escrowLocked === true) {
      const stats = userSnap.data()?.stats || {};
      const curPendingTL = Number(stats.pendingWithdrawalTL || 0);
      const curPendingCount = Number(stats.pendingWithdrawalCount || 0);
      tx.update(userRef, {
        "stats.pendingWithdrawalTL": Math.max(
          0,
          roundCurrency(curPendingTL - reqAmountTL),
        ),
        "stats.pendingWithdrawalCount": Math.max(0, curPendingCount - 1),
      });
    }

    return { success: true, releasedTL: reqAmountTL };
  });
});

/**
 * Server-authoritative Admin payout processor (Approve or Reject).
 * Moves locked escrow to stats.withdrawnTL on approval (never touches codexCoins),
 * releases escrow on rejection, writes immutable ledger & admin audit logs,
 * and notifies the writer.
 */
exports.processWithdrawalRequest = onCall(async (request) => {
  const { uid: adminUid } = await rbacSupport.requireAdminRole(request, ["finance_admin", "super_admin"]);
  const data = request.data || {};
  const requestId = String(data.requestId || "").trim();
  const action = String(data.action || "").trim().toLowerCase();
  const transferRef = String(data.transferRef || "").trim().slice(0, 120);
  const adminNote = String(data.adminNote || "").trim().slice(0, 300);

  if (!requestId || (action !== "approve" && action !== "reject")) {
    throw new HttpsError(
      "invalid-argument",
      "A valid request ID and action (approve/reject) are required.",
      { code: "INVALID_PAYOUT_ACTION" },
    );
  }

  const economy = await getEconomyConfig(db);
  const usdRate = usdToTlParity(economy);
  const reqRef = db.collection("withdrawal_requests").doc(requestId);

  const outcome = await db.runTransaction(async (tx) => {
    const reqSnap = await tx.get(reqRef);
    if (!reqSnap.exists) {
      throw new HttpsError("not-found", "Withdrawal request not found.", {
        code: "REQUEST_NOT_FOUND",
      });
    }
    const reqData = reqSnap.data() || {};
    if (reqData.status !== "pending") {
      throw new HttpsError(
        "failed-precondition",
        `This request has already been processed (status: ${reqData.status}).`,
        { code: "ALREADY_PROCESSED", status: reqData.status },
      );
    }

    const targetUid = String(reqData.userId || "").trim();
    if (!targetUid) {
      throw new HttpsError(
        "failed-precondition",
        "Withdrawal request is missing user ID.",
        { code: "MISSING_USER_ID" },
      );
    }

    const userRef = db.collection("users").doc(targetUid);
    const userSnap = await tx.get(userRef);
    if (!userSnap.exists) {
      throw new HttpsError("not-found", "Author account not found.", {
        code: "AUTHOR_NOT_FOUND",
      });
    }

    const uData = userSnap.data() || {};
    const stats = uData.stats || {};
    const reqCur = String(reqData.currency || "TL").toUpperCase();
    const reqIsTL = reqCur === "TL" || reqCur === "TRY" || reqCur === "₺";
    const reqAmount = roundCurrency(reqData.amount || 0);
    const reqAmountTL = roundCurrency(
      Number(reqData.amountTL ||
        (reqIsTL ? reqAmount : reqAmount * usdRate)),
    );
    const escrowLocked = reqData.escrowLocked === true;

    const currentWithdrawnTL = Math.max(0, roundCurrency(stats.withdrawnTL || 0));
    const currentPendingTL = Math.max(
      0,
      roundCurrency(stats.pendingWithdrawalTL || 0),
    );
    const currentPendingCount = Math.max(
      0,
      Number(stats.pendingWithdrawalCount || 0),
    );

    const nextPendingTL = escrowLocked
      ? Math.max(0, roundCurrency(currentPendingTL - reqAmountTL))
      : currentPendingTL;
    const nextPendingCount = escrowLocked
      ? Math.max(0, currentPendingCount - 1)
      : currentPendingCount;

    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    const auditRef = db.collection("admin_logs").doc();
    const notifRef = userRef.collection("notifications").doc();

    if (action === "approve") {
      const totalNetTL = computeAuthorTotalNetTL(stats, economy);
      const remainingUnpaidTL = roundCurrency(totalNetTL - currentWithdrawnTL);
      if (reqAmountTL > remainingUnpaidTL + 0.50) {
        throw new HttpsError(
          "failed-precondition",
          `Insufficient payable net balance (Remaining: ${remainingUnpaidTL} TRY, Requested: ${reqAmountTL} TRY).`,
          {
            code: "INSUFFICIENT_PAYABLE_BALANCE",
            remainingUnpaidTL,
            reqAmountTL,
          },
        );
      }

      const nextWithdrawnTL = roundCurrency(currentWithdrawnTL + reqAmountTL);

      tx.update(userRef, {
        "stats.withdrawnTL": nextWithdrawnTL,
        "stats.pendingWithdrawalTL": nextPendingTL,
        "stats.pendingWithdrawalCount": nextPendingCount,
      });

      tx.update(reqRef, {
        status: "paid",
        processedAt: nowTs,
        processedBy: adminUid,
        ...(transferRef ? { transferRef } : {}),
        ...(adminNote ? { adminNote } : {}),
      });

      const ledgerRef = db.collection("transactions").doc();
      tx.set(ledgerRef, {
        userId: targetUid,
        authorId: targetUid,
        readerId: targetUid,
        readerName: reqData.fullName || uData.name || "Codex",
        storyTitle: transferRef || "",
        payoutMethod: "bank_transfer",
        amount: reqAmount,
        amountTL: reqAmountTL,
        currency: reqData.currency || "TL",
        requestId,
        ...(transferRef ? { transferRef } : {}),
        type: "withdrawal_paid",
        timestamp: nowTs,
        createdAt: nowTs,
      });

      tx.set(auditRef, {
        action: "withdrawal_approved",
        adminUid,
        adminId: adminUid,
        targetType: "withdrawal_request",
        targetId: requestId,
        targetUserId: targetUid,
        requestId,
        amount: reqAmount,
        amountTL: reqAmountTL,
        currency: reqData.currency || "TL",
        transferRef: transferRef || null,
        adminNote: adminNote || null,
        details: { targetUserId: targetUid, amount: reqAmount, currency: reqData.currency || "TL" },
        createdAt: nowTs,
      });

      const writerLang = extractUserLang(uData);
      const curLabel = reqData.currency || (writerLang === "tr" ? "TL" : "USD");
      const refSuffix = transferRef ? ` (Ref: ${transferRef})` : "";
      const paidTitle = getNotifText(writerLang, "fnNotifWithdrawalPaidTitle");
      const paidBody = getNotifText(writerLang, "fnNotifWithdrawalPaidBody", {
        amount: reqAmount,
        currency: curLabel,
        refSuffix,
      });
      const paidPushBody = getNotifText(writerLang, "fnNotifWithdrawalPaidPushBody", {
        amount: reqAmount,
        currency: curLabel,
        refSuffix,
      });
      tx.set(notifRef, {
        type: "withdrawal_paid",
        title: paidTitle,
        message: paidBody,
        requestId,
        isRead: false,
        timestamp: nowTs,
        createdAt: nowTs,
      });

      return {
        success: true,
        status: "paid",
        targetUid,
        fcmToken: uData.fcmToken || null,
        notifTitle: paidTitle,
        notifBody: paidPushBody,
      };
    } else {
      tx.update(userRef, {
        "stats.pendingWithdrawalTL": nextPendingTL,
        "stats.pendingWithdrawalCount": nextPendingCount,
      });

      tx.update(reqRef, {
        status: "rejected",
        processedAt: nowTs,
        processedBy: adminUid,
        rejectionReason: adminNote || null,
        adminNote: adminNote || null,
      });

      tx.set(auditRef, {
        action: "withdrawal_rejected",
        adminUid,
        adminId: adminUid,
        targetType: "withdrawal_request",
        targetId: requestId,
        targetUserId: targetUid,
        requestId,
        amount: reqAmount,
        amountTL: reqAmountTL,
        currency: reqData.currency || "TL",
        rejectionReason: adminNote || null,
        details: { targetUserId: targetUid, amount: reqAmount, rejectionReason: adminNote || null },
        createdAt: nowTs,
      });

      const writerLang = extractUserLang(uData);
      const curLabel = reqData.currency || (writerLang === "tr" ? "TL" : "USD");
      const reasonSuffix = adminNote
        ? getNotifText(writerLang, "fnNotifWithdrawalReasonPrefix", { reason: adminNote })
        : "";
      const rejTitle = getNotifText(writerLang, "fnNotifWithdrawalRejectedTitle");
      const rejBody = getNotifText(writerLang, "fnNotifWithdrawalRejectedBody", {
        amount: reqAmount,
        currency: curLabel,
        reasonSuffix,
      });
      const rejPushBody = getNotifText(writerLang, "fnNotifWithdrawalRejectedPushBody", {
        amount: reqAmount,
        currency: curLabel,
        reasonSuffix,
      });
      tx.set(notifRef, {
        type: "withdrawal_rejected",
        title: rejTitle,
        message: rejBody,
        requestId,
        isRead: false,
        timestamp: nowTs,
        createdAt: nowTs,
      });

      return {
        success: true,
        status: "rejected",
        targetUid,
        fcmToken: uData.fcmToken || null,
        notifTitle: rejTitle,
        notifBody: rejPushBody,
      };
    }
  });

  // Best-effort FCM push notification to writer
  if (outcome.fcmToken) {
    try {
      await admin.messaging().send({
        token: outcome.fcmToken,
        notification: {
          title: outcome.notifTitle,
          body: outcome.notifBody,
        },
        data: {
          type: outcome.status === "paid" ? "withdrawal_paid" : "withdrawal_rejected",
          requestId,
        },
      });
    } catch (pushErr) {
      console.warn("Withdrawal push notification failed:", pushErr);
    }
  }

  return {
    success: true,
    status: outcome.status,
    requestId,
  };
});

// ==========================================
// 5. COIN PACKAGES SETUP
// ==========================================

exports.setupCoinPackages = onCall(async (request) => {
  await rbacSupport.requireAdminRole(request, ["finance_admin", "super_admin"]);

  const results = [];

  for (const rawPkg of OPTION_A_COIN_PACKAGES) {
    const pkg = { ...rawPkg };
    const docId = pkg.id;
    delete pkg.id;

    await db.collection("coin_packages").doc(docId).set(pkg, { merge: true });
    results.push(docId);
  }

  await db.collection("app_config").doc("economy").set(
    {
      ...DEFAULT_ECONOMY_CONFIG,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    },
    { merge: true },
  );

  return {
    success: true,
    addedPackages: results,
    economyConfig: DEFAULT_ECONOMY_CONFIG,
  };
});

// ============================================================================
// DYNAMIC SEO SSR & SITEMAP FOR GOOGLE / SOCIAL CRAWLERS
// ============================================================================

const SEO_SITE_BASE_URL = "https://codexstories.com";
const SEO_DEFAULT_IMAGE = `${SEO_SITE_BASE_URL}/icons/Icon-512.png`;
const SEO_ALLOWED_HOSTS = new Set([
  "codexstories.com",
  "www.codexstories.com",
  "codex-dd290.web.app",
  "codex-dd290.firebaseapp.com",
]);

let cachedSpaShell = {
  html: null,
  fetchedAt: 0,
  host: "",
};

function escapeHtml(value) {
  return String(value ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");
}

function escapeXml(value) {
  return String(value ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&apos;");
}

function safeJsonLd(obj) {
  return JSON.stringify(obj).replace(/</g, "\\u003c").replace(/>/g, "\\u003e");
}

function truncateText(text, maxLen = 160) {
  const clean = String(text ?? "").replace(/\s+/g, " ").trim();
  if (clean.length <= maxLen) return clean;
  return `${clean.slice(0, maxLen - 3).trim()}...`;
}

function toIsoDate(ts) {
  if (!ts) return new Date().toISOString().split("T")[0];
  try {
    if (typeof ts.toDate === "function") {
      return ts.toDate().toISOString().split("T")[0];
    }
    const d = new Date(ts);
    if (!Number.isNaN(d.getTime())) {
      return d.toISOString().split("T")[0];
    }
  } catch (_) { }
  return new Date().toISOString().split("T")[0];
}

function isSafeHttpUrl(url) {
  const clean = String(url ?? "").trim();
  return (
    (clean.startsWith("https://") || clean.startsWith("http://")) &&
    !clean.includes("picsum.photos")
  );
}

async function getSpaIndexShell(req) {
  const rawHost = String(
    req.headers["x-forwarded-host"] || req.headers.host || ""
  )
    .split(",")[0]
    .trim()
    .toLowerCase();
  const safeHost = SEO_ALLOWED_HOSTS.has(rawHost)
    ? rawHost
    : "codex-dd290.web.app";

  const now = Date.now();
  if (
    cachedSpaShell.html &&
    cachedSpaShell.host === safeHost &&
    now - cachedSpaShell.fetchedAt < 5 * 60 * 1000
  ) {
    return cachedSpaShell.html;
  }

  try {
    const resp = await fetch(`https://${safeHost}/index.html`, {
      headers: { "User-Agent": "CodexSeoRenderer/1.0" },
    });
    if (resp.ok) {
      const html = await resp.text();
      if (html && html.includes("<head>") && html.includes("flutter_bootstrap.js")) {
        cachedSpaShell = { html, fetchedAt: now, host: safeHost };
        return html;
      }
    }
  } catch (e) {
    console.warn("getSpaIndexShell fallback:", e.message);
  }

  return `<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Codex - Hikaye ve Roman Platformu</title>
  <meta name="description" content="Codex ile hikayeler, romanlar, yazarlar ve tartışmalar keşfedin.">
  <link rel="canonical" href="${SEO_SITE_BASE_URL}/">
  <meta property="og:title" content="Codex">
  <meta property="og:description" content="Codex ile hikayeler keşfedin.">
  <meta property="og:image" content="${SEO_DEFAULT_IMAGE}">
  <meta property="og:url" content="${SEO_SITE_BASE_URL}/">
  <meta name="twitter:title" content="Codex">
  <meta name="twitter:description" content="Codex ile hikayeler keşfedin.">
  <meta name="twitter:image" content="${SEO_DEFAULT_IMAGE}">
  <meta name="twitter:url" content="${SEO_SITE_BASE_URL}/">
  <script id="dynamic-jsonld" type="application/ld+json">{}</script>
</head>
<body>
  <!-- SEO_PRERENDER -->
  <script src="/flutter_bootstrap.js" async></script>
</body>
</html>`;
}

function replaceOrInsertMeta(html, attrName, attrValue, contentValue) {
  const escapedContent = escapeHtml(contentValue);
  const regex = new RegExp(
    `<meta[^>]*${attrName}=["']${attrValue.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}["'][^>]*>`,
    "i"
  );
  const tag = `<meta ${attrName}="${attrValue}" content="${escapedContent}">`;
  if (regex.test(html)) {
    return html.replace(regex, tag);
  }
  return html.replace("</head>", `  ${tag}\n</head>`);
}

function injectSeoIntoHtml(shellHtml, seo) {
  let out = shellHtml;
  const fullTitle = seo.title.includes("Codex")
    ? seo.title
    : `${seo.title} - Codex`;
  const canonicalUrl = seo.canonicalUrl || SEO_SITE_BASE_URL;
  const description = truncateText(
    seo.description || "Codex hikaye, roman, yazar ve edebiyat topluluğu.",
    160
  );
  const imageUrl = isSafeHttpUrl(seo.imageUrl) ? seo.imageUrl : SEO_DEFAULT_IMAGE;

  if (seo.lang) {
    out = out.replace(
      /<html([^>]*)lang=["'][^"']*["']([^>]*)>/i,
      `<html$1lang="${escapeHtml(seo.lang)}"$2>`
    );
  }

  out = out.replace(
    /<title>[\s\S]*?<\/title>/i,
    `<title>${escapeHtml(fullTitle)}</title>`
  );
  out = out.replace(
    /<link[^>]*rel=["']canonical["'][^>]*>/i,
    `<link rel="canonical" href="${escapeHtml(canonicalUrl)}">`
  );

  if (seo.noindex) {
    out = replaceOrInsertMeta(out, "name", "robots", "noindex, nofollow");
  } else {
    out = replaceOrInsertMeta(
      out,
      "name",
      "robots",
      "index, follow, max-image-preview:large, max-snippet:-1"
    );
  }

  out = replaceOrInsertMeta(out, "name", "title", fullTitle);
  out = replaceOrInsertMeta(out, "name", "description", description);
  if (seo.keywords && seo.keywords.length > 0) {
    out = replaceOrInsertMeta(out, "name", "keywords", seo.keywords.join(", "));
  }
  out = replaceOrInsertMeta(out, "property", "og:type", seo.ogType || "website");
  out = replaceOrInsertMeta(out, "property", "og:title", fullTitle);
  out = replaceOrInsertMeta(out, "property", "og:description", description);
  out = replaceOrInsertMeta(out, "property", "og:url", canonicalUrl);
  out = replaceOrInsertMeta(out, "property", "og:image", imageUrl);
  out = replaceOrInsertMeta(out, "property", "og:image:secure_url", imageUrl);

  out = replaceOrInsertMeta(out, "name", "twitter:title", fullTitle);
  out = replaceOrInsertMeta(out, "name", "twitter:description", description);
  out = replaceOrInsertMeta(out, "name", "twitter:url", canonicalUrl);
  out = replaceOrInsertMeta(out, "name", "twitter:image", imageUrl);

  if (seo.jsonLd) {
    const ldRegex =
      /<script id=["']dynamic-jsonld["'] type=["']application\/ld\+json["']>[\s\S]*?<\/script>/i;
    const ldTag = `<script id="dynamic-jsonld" type="application/ld+json">${safeJsonLd(seo.jsonLd)}</script>`;
    if (ldRegex.test(out)) {
      out = out.replace(ldRegex, ldTag);
    } else {
      out = out.replace("</head>", `  ${ldTag}\n</head>`);
    }
  }

  if (seo.bodyHtml) {
    const prerenderBlock = `<div id="seo-prerender" style="max-width:760px;margin:96px auto 40px;padding:20px;font-family:system-ui,-apple-system,sans-serif;color:#1b1a17;line-height:1.6;">${seo.bodyHtml}</div>`;
    if (out.includes("<!-- SEO_PRERENDER -->")) {
      out = out.replace("<!-- SEO_PRERENDER -->", prerenderBlock);
    } else {
      out = out.replace(/<body([^>]*)>/i, `<body$1>\n  ${prerenderBlock}`);
    }
  }

  return out;
}

async function resolvePublicUserDoc(idOrUsername) {
  const raw = decodeURIComponent(String(idOrUsername ?? "")).trim();
  if (!raw) return null;

  const direct = await db.collection("users").doc(raw).get();
  if (direct.exists) return direct;

  const clean = raw.replace(/^@+/, "");
  const candidates = Array.from(new Set([raw, clean, `@${clean}`, clean.toLowerCase(), `@${clean.toLowerCase()}`]));
  const q = await db
    .collection("users")
    .where("username", "in", candidates.slice(0, 10))
    .limit(1)
    .get();
  if (!q.empty) return q.docs[0];
  return null;
}

exports.sitemapXml = onRequest(async (req, res) => {
  try {
    const nowIso = new Date().toISOString().split("T")[0];
    const staticPages = [
      { loc: `${SEO_SITE_BASE_URL}/`, changefreq: "daily", priority: "1.0" },
      { loc: `${SEO_SITE_BASE_URL}/explore`, changefreq: "daily", priority: "0.9" },
      { loc: `${SEO_SITE_BASE_URL}/discussions`, changefreq: "hourly", priority: "0.9" },
      { loc: `${SEO_SITE_BASE_URL}/leaderboard`, changefreq: "daily", priority: "0.7" },
      { loc: `${SEO_SITE_BASE_URL}/codys`, changefreq: "daily", priority: "0.8" },
      { loc: `${SEO_SITE_BASE_URL}/about`, changefreq: "monthly", priority: "0.5" },
      { loc: `${SEO_SITE_BASE_URL}/rules`, changefreq: "monthly", priority: "0.4" },
      { loc: `${SEO_SITE_BASE_URL}/privacy`, changefreq: "monthly", priority: "0.4" },
      { loc: `${SEO_SITE_BASE_URL}/terms`, changefreq: "monthly", priority: "0.4" },
      { loc: `${SEO_SITE_BASE_URL}/contact`, changefreq: "monthly", priority: "0.4" },
    ];

    const [storiesSnap, usersSnap, discussionsSnap] = await Promise.all([
      db
        .collection("stories")
        .where("isPublished", "==", true)
        .limit(3000)
        .get(),
      db.collection("users").limit(3000).get(),
      db
        .collection("discussions")
        .orderBy("timestamp", "desc")
        .limit(2000)
        .get(),
    ]);

    const lines = [
      '<?xml version="1.0" encoding="UTF-8"?>',
      '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"',
      '        xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">',
    ];

    for (const p of staticPages) {
      lines.push("  <url>");
      lines.push(`    <loc>${escapeXml(p.loc)}</loc>`);
      lines.push(`    <lastmod>${nowIso}</lastmod>`);
      lines.push(`    <changefreq>${p.changefreq}</changefreq>`);
      lines.push(`    <priority>${p.priority}</priority>`);
      lines.push("  </url>");
    }

    for (const doc of storiesSnap.docs) {
      const d = doc.data() || {};
      const title = String(d.title || "").trim();
      if (!title) continue;
      const cover = String(d.coverUrl || d.img || "").trim();
      const rawU = String(d.authorUsername || "")
        .trim()
        .replace(/^@+/, "")
        .toLowerCase()
        .replace(/[^a-z0-9._-]/g, "");
      const storyLoc = rawU
        ? `${SEO_SITE_BASE_URL}/story/${encodeURIComponent(rawU)}/${encodeURIComponent(doc.id)}`
        : `${SEO_SITE_BASE_URL}/story/${encodeURIComponent(doc.id)}`;
      const lastmod = toIsoDate(d.updatedAt || d.publishedDate || d.createdAt);
      lines.push("  <url>");
      lines.push(`    <loc>${storyLoc}</loc>`);
      lines.push(`    <lastmod>${lastmod}</lastmod>`);
      lines.push("    <changefreq>weekly</changefreq>");
      lines.push("    <priority>0.9</priority>");
      if (isSafeHttpUrl(cover)) {
        lines.push("    <image:image>");
        lines.push(`      <image:loc>${escapeXml(cover)}</image:loc>`);
        lines.push(`      <image:title>${escapeXml(title)}</image:title>`);
        lines.push("    </image:image>");
      }
      lines.push("  </url>");
    }

    for (const doc of usersSnap.docs) {
      const d = doc.data() || {};
      if (d.isDeleted === true || d.isBanned === true) continue;
      const displayName = String(d.name || d.username || "").trim();
      if (!displayName) continue;
      const avatar = String(d.profilePic || "").trim();
      const lastmod = toIsoDate(d.updatedAt || d.createdAt);
      lines.push("  <url>");
      lines.push(`    <loc>${SEO_SITE_BASE_URL}/user/${encodeURIComponent(doc.id)}</loc>`);
      lines.push(`    <lastmod>${lastmod}</lastmod>`);
      lines.push("    <changefreq>weekly</changefreq>");
      lines.push("    <priority>0.7</priority>");
      if (isSafeHttpUrl(avatar)) {
        lines.push("    <image:image>");
        lines.push(`      <image:loc>${escapeXml(avatar)}</image:loc>`);
        lines.push(`      <image:title>${escapeXml(displayName)}</image:title>`);
        lines.push("    </image:image>");
      }
      lines.push("  </url>");
    }

    for (const doc of discussionsSnap.docs) {
      const d = doc.data() || {};
      if (d.isDeleted === true) continue;
      const content = String(d.content || d.title || "").trim();
      if (!content) continue;
      const lastmod = toIsoDate(d.timestamp || d.createdAt);
      lines.push("  <url>");
      lines.push(`    <loc>${SEO_SITE_BASE_URL}/discussion/${encodeURIComponent(doc.id)}</loc>`);
      lines.push(`    <lastmod>${lastmod}</lastmod>`);
      lines.push("    <changefreq>daily</changefreq>");
      lines.push("    <priority>0.7</priority>");
      lines.push("  </url>");
    }

    lines.push("</urlset>");

    res.set("Content-Type", "application/xml; charset=utf-8");
    res.set("Cache-Control", "public, max-age=1800, s-maxage=3600");
    return res.status(200).send(lines.join("\n"));
  } catch (err) {
    console.error("sitemapXml error:", err);
    return res.status(500).send("Sitemap generation failed");
  }
});

exports.seoRenderer = onRequest(async (req, res) => {
  try {
    const cleanPath = String(req.path || "/").replace(/\/+$/, "") || "/";
    const lowerPath = cleanPath.toLowerCase();
    const segments = cleanPath.split("/").filter(Boolean);
    const shellHtml = await getSpaIndexShell(req);

    // 1. Story Detail (/story/<id> or /story/<username>/<id> or /story?id=<id>)
    if (lowerPath === "/story" || lowerPath.startsWith("/story/")) {
      const storyId = String(
        req.query.id || (segments.length >= 3 ? segments[2] : segments[1]) || "",
      ).trim();
      if (storyId) {
        const storyDoc = await db.collection("stories").doc(storyId).get();
        if (!storyDoc.exists) {
          const notFoundHtml = injectSeoIntoHtml(shellHtml, {
            title: "Hikaye Bulunamadı - Codex",
            description: "Aradığınız hikaye bulunamadı veya kaldırılmış olabilir.",
            canonicalUrl: `${SEO_SITE_BASE_URL}/story/${encodeURIComponent(storyId)}`,
            noindex: true,
            bodyHtml: "<h1>Hikaye Bulunamadı</h1><p><a href=\"/explore\">Codex Keşfet</a></p>",
          });
          res.set("Content-Type", "text/html; charset=utf-8");
          return res.status(404).send(notFoundHtml);
        }

        const d = storyDoc.data() || {};
        const isPublished = d.isPublished === true;
        const title = String(d.title || "Hikaye");
        const authorName = String(d.authorName || d.author || "Codex Yazarı");
        const authorId = String(d.authorId || "");
        const summary = String(d.summary || d.blurb || "");
        const coverUrl = String(d.coverUrl || d.img || "");
        const category = String(d.category || "");
        const lang = String(d.language || "tr");
        const tags = Array.isArray(d.tags) ? d.tags.map(String) : [];
        const stats = d.stats || {};
        const views = Number(stats.views || 0);
        const canonicalUrl = `${SEO_SITE_BASE_URL}/story/${encodeURIComponent(storyId)}`;

        const chaptersSnap = await db
          .collection("stories")
          .doc(storyId)
          .collection("chapters")
          .orderBy("index")
          .limit(30)
          .get()
          .catch(() => ({ docs: [] }));

        const chapterLinks = chaptersSnap.docs
          .filter((c) => (c.data() || {}).isPublished !== false)
          .map((c) => {
            const cd = c.data() || {};
            const chTitle = String(cd.title || `Bölüm ${Number(cd.index || 0) + 1}`);
            return `<li><a href="/read/${encodeURIComponent(storyId)}/${encodeURIComponent(c.id)}">${escapeHtml(chTitle)}</a></li>`;
          })
          .join("");

        const authorHtml = authorId
          ? `<a href="/user/${encodeURIComponent(authorId)}">${escapeHtml(authorName)}</a>`
          : escapeHtml(authorName);

        const bodyHtml = `
          <article>
            <h1>${escapeHtml(title)}</h1>
            <p>Yazar: ${authorHtml}${category ? ` · Tür: ${escapeHtml(category)}` : ""}</p>
            ${isSafeHttpUrl(coverUrl) ? `<img src="${escapeHtml(coverUrl)}" alt="${escapeHtml(title)}" style="max-width:240px;border-radius:12px;">` : ""}
            <p>${escapeHtml(summary)}</p>
            ${chapterLinks ? `<h2>Bölümler</h2><ol>${chapterLinks}</ol>` : ""}
            <p><a href="/explore">Daha fazla hikaye keşfet</a></p>
          </article>
        `;

        const html = injectSeoIntoHtml(shellHtml, {
          title: `${title} - ${authorName}`,
          description: summary || `${title} - ${authorName} tarafından Codex'te yayınlandı.`,
          keywords: [title, authorName, category, ...tags, "hikaye", "roman", "Codex"].filter(Boolean),
          canonicalUrl,
          imageUrl: coverUrl,
          ogType: "book",
          lang,
          noindex: !isPublished,
          jsonLd: {
            "@context": "https://schema.org",
            "@type": "Book",
            "name": title,
            "description": truncateText(summary || `${title} - ${authorName}`, 300),
            "author": {
              "@type": "Person",
              "name": authorName,
              ...(authorId ? { "url": `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(authorId)}` } : {}),
            },
            "genre": category || "Literature",
            "inLanguage": lang,
            "image": isSafeHttpUrl(coverUrl) ? coverUrl : SEO_DEFAULT_IMAGE,
            "url": canonicalUrl,
            ...(views > 0
              ? {
                "interactionStatistic": {
                  "@type": "InteractionCounter",
                  "interactionType": "https://schema.org/ReadAction",
                  "userInteractionCount": views,
                },
              }
              : {}),
          },
          bodyHtml,
        });

        res.set("Content-Type", "text/html; charset=utf-8");
        res.set("Cache-Control", "public, max-age=300, s-maxage=900");
        return res.status(200).send(html);
      }
    }

    // 2. Chapter Reader Route (/read/<storyId>/<chapterId> or /read?storyId=...&chapterId=...)
    if (lowerPath === "/read" || lowerPath.startsWith("/read/")) {
      const storyId = String(req.query.storyId || segments[1] || "").trim();
      const chapterId = String(req.query.chapterId || segments[2] || "").trim();
      if (storyId) {
        const storyDoc = await db.collection("stories").doc(storyId).get();
        const sd = storyDoc.exists ? storyDoc.data() || {} : {};
        let chapterTitle = "";
        if (chapterId) {
          const chDoc = await db
            .collection("stories")
            .doc(storyId)
            .collection("chapters")
            .doc(chapterId)
            .get();
          if (chDoc.exists) {
            chapterTitle = String((chDoc.data() || {}).title || "");
          }
        }
        const storyTitle = String(sd.title || "Hikaye");
        const authorName = String(sd.authorName || "Codex Yazarı");
        const coverUrl = String(sd.coverUrl || sd.img || "");
        const canonicalUrl = chapterId
          ? `${SEO_SITE_BASE_URL}/read/${encodeURIComponent(storyId)}/${encodeURIComponent(chapterId)}`
          : `${SEO_SITE_BASE_URL}/story/${encodeURIComponent(storyId)}`;

        const fullTitle = chapterTitle ? `${chapterTitle} - ${storyTitle}` : storyTitle;
        const html = injectSeoIntoHtml(shellHtml, {
          title: fullTitle,
          description: sd.summary || `${storyTitle} - ${authorName}`,
          canonicalUrl,
          imageUrl: coverUrl,
          ogType: "article",
          lang: String(sd.language || "tr"),
          noindex: sd.isPublished !== true,
          bodyHtml: `<article><h1>${escapeHtml(fullTitle)}</h1><p>Yazar: ${escapeHtml(authorName)}</p><p><a href="/story/${encodeURIComponent(storyId)}">Hikayeye dön</a></p></article>`,
        });
        res.set("Content-Type", "text/html; charset=utf-8");
        res.set("Cache-Control", "public, max-age=300, s-maxage=900");
        return res.status(storyDoc.exists ? 200 : 404).send(html);
      }
    }

    // 3. Public User / Author Profile (/user/<idOrUsername>, /user?id=..., /profile/<idOrUsername>)
    if (
      lowerPath === "/user" ||
      lowerPath.startsWith("/user/") ||
      lowerPath.startsWith("/profile/")
    ) {
      const param = String(req.query.id || segments[1] || "").trim();
      if (param) {
        const userDoc = await resolvePublicUserDoc(param);
        if (!userDoc) {
          const notFoundHtml = injectSeoIntoHtml(shellHtml, {
            title: "Kullanıcı Bulunamadı - Codex",
            description: "Aradığınız yazar veya okur profili bulunamadı.",
            canonicalUrl: `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(param)}`,
            noindex: true,
            bodyHtml: "<h1>Profil Bulunamadı</h1><p><a href=\"/explore\">Codex Keşfet</a></p>",
          });
          res.set("Content-Type", "text/html; charset=utf-8");
          return res.status(404).send(notFoundHtml);
        }

        const u = userDoc.data() || {};
        if (u.isDeleted === true || u.isBanned === true) {
          const disabledHtml = injectSeoIntoHtml(shellHtml, {
            title: "Profil Kullanılamıyor - Codex",
            description: "Bu profil şu anda görüntülenemiyor.",
            canonicalUrl: `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(userDoc.id)}`,
            noindex: true,
            bodyHtml: "<h1>Profil Kullanılamıyor</h1>",
          });
          res.set("Content-Type", "text/html; charset=utf-8");
          return res.status(404).send(disabledHtml);
        }

        const uid = userDoc.id;
        const name = String(u.name || u.username || "Codex Yazarı");
        const username = String(u.username || "").replace(/^@+/, "");
        const bio = String(u.bio || u.about || "");
        const avatar = String(u.profilePic || "");
        const canonicalUrl = `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(uid)}`;

        const storiesSnap = await db
          .collection("stories")
          .where("authorId", "==", uid)
          .where("isPublished", "==", true)
          .limit(20)
          .get()
          .catch(() => ({ docs: [] }));

        const storyListHtml = storiesSnap.docs
          .map((s) => {
            const sd = s.data() || {};
            return `<li><a href="/story/${encodeURIComponent(s.id)}">${escapeHtml(sd.title || "Hikaye")}</a></li>`;
          })
          .join("");

        const html = injectSeoIntoHtml(shellHtml, {
          title: username ? `${name} (@${username})` : `${name} - Profil`,
          description: bio || `${name} adlı yazarın Codex profili, eserleri ve okuma listeleri.`,
          keywords: [name, username, "yazar", "Codex", "hikaye yazarı"].filter(Boolean),
          canonicalUrl,
          imageUrl: avatar,
          ogType: "profile",
          jsonLd: {
            "@context": "https://schema.org",
            "@type": "ProfilePage",
            "mainEntity": {
              "@type": "Person",
              "name": name,
              ...(username ? { "alternateName": `@${username}` } : {}),
              "description": truncateText(bio, 240),
              "image": isSafeHttpUrl(avatar) ? avatar : SEO_DEFAULT_IMAGE,
              "url": canonicalUrl,
            },
          },
          bodyHtml: `
            <main>
              <h1>${escapeHtml(name)}${username ? ` (@${escapeHtml(username)})` : ""}</h1>
              ${isSafeHttpUrl(avatar) ? `<img src="${escapeHtml(avatar)}" alt="${escapeHtml(name)}" style="width:96px;height:96px;border-radius:48px;">` : ""}
              ${bio ? `<p>${escapeHtml(bio)}</p>` : ""}
              ${storyListHtml ? `<h2>Yayınlanan Eserler</h2><ul>${storyListHtml}</ul>` : ""}
            </main>
          `,
        });

        res.set("Content-Type", "text/html; charset=utf-8");
        res.set("Cache-Control", "public, max-age=300, s-maxage=900");
        return res.status(200).send(html);
      }
    }

    // 4. Discussion Post (/discussion/<id>, /discussions/<id>, ?id=<id>)
    if (
      lowerPath === "/discussion" ||
      lowerPath.startsWith("/discussion/") ||
      lowerPath === "/discussions" ||
      lowerPath.startsWith("/discussions/")
    ) {
      const postId = String(req.query.id || segments[1] || "").trim();
      if (postId) {
        const postDoc = await db.collection("discussions").doc(postId).get();
        if (!postDoc.exists) {
          const notFoundHtml = injectSeoIntoHtml(shellHtml, {
            title: "Tartışma Bulunamadı - Codex",
            description: "Aradığınız tartışma gönderisi bulunamadı.",
            canonicalUrl: `${SEO_SITE_BASE_URL}/discussion/${encodeURIComponent(postId)}`,
            noindex: true,
            bodyHtml: "<h1>Tartışma Bulunamadı</h1><p><a href=\"/discussions\">Tartışmalar</a></p>",
          });
          res.set("Content-Type", "text/html; charset=utf-8");
          return res.status(404).send(notFoundHtml);
        }

        const p = postDoc.data() || {};
        const postTitle = String(p.title || "").trim();
        const content = String(p.content || "").trim();
        const authorName = String(p.authorName || "Codex Üyesi");
        const authorId = String(p.authorId || "");
        const imageUrl = String(p.imageUrl || p.storyCover || "");
        const storyId = String(p.storyId || "");
        const storyTitle = String(p.storyTitle || "");
        const canonicalUrl = `${SEO_SITE_BASE_URL}/discussion/${encodeURIComponent(postId)}`;
        const headline = postTitle || truncateText(content, 70) || `${authorName} - Tartışma`;

        const commentsSnap = await db
          .collection("discussions")
          .doc(postId)
          .collection("comments")
          .orderBy("timestamp", "desc")
          .limit(15)
          .get()
          .catch(() => ({ docs: [] }));

        const commentsHtml = commentsSnap.docs
          .map((c) => {
            const cd = c.data() || {};
            return `<li><strong>${escapeHtml(cd.authorName || "Okur")}:</strong> ${escapeHtml(cd.content || "")}</li>`;
          })
          .join("");

        const html = injectSeoIntoHtml(shellHtml, {
          title: `${headline} - Codex Tartışma`,
          description: content || `${authorName} tarafından başlatılan Codex topluluk tartışması.`,
          keywords: ["Codex", "tartışma", "kitap kulübü", "edebiyat", authorName, storyTitle].filter(Boolean),
          canonicalUrl,
          imageUrl,
          ogType: "article",
          jsonLd: {
            "@context": "https://schema.org",
            "@type": "DiscussionForumPosting",
            "headline": headline,
            "articleBody": truncateText(content, 1000),
            "author": {
              "@type": "Person",
              "name": authorName,
              ...(authorId ? { "url": `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(authorId)}` } : {}),
            },
            "datePublished": toIsoDate(p.timestamp || p.createdAt),
            "url": canonicalUrl,
          },
          bodyHtml: `
            <article>
              <h1>${escapeHtml(headline)}</h1>
              <p>Yazar: ${authorId ? `<a href="/user/${encodeURIComponent(authorId)}">${escapeHtml(authorName)}</a>` : escapeHtml(authorName)}</p>
              <p>${escapeHtml(content)}</p>
              ${storyId ? `<p>İlgili Hikaye: <a href="/story/${encodeURIComponent(storyId)}">${escapeHtml(storyTitle || "Hikayeyi İncele")}</a></p>` : ""}
              ${isSafeHttpUrl(imageUrl) ? `<img src="${escapeHtml(imageUrl)}" alt="${escapeHtml(headline)}" style="max-width:480px;border-radius:12px;">` : ""}
              ${commentsHtml ? `<h2>Yorumlar</h2><ul>${commentsHtml}</ul>` : ""}
            </article>
          `,
        });

        res.set("Content-Type", "text/html; charset=utf-8");
        res.set("Cache-Control", "public, max-age=300, s-maxage=900");
        return res.status(200).send(html);
      }

      // Discussions Hub (/discussions without id)
      const listSnap = await db
        .collection("discussions")
        .orderBy("timestamp", "desc")
        .limit(40)
        .get();
      const itemsHtml = listSnap.docs
        .map((doc) => {
          const d = doc.data() || {};
          const t = String(d.title || "").trim() || truncateText(d.content || "Tartışma", 80);
          return `<li><a href="/discussion/${encodeURIComponent(doc.id)}">${escapeHtml(t)}</a></li>`;
        })
        .join("");

      const hubHtml = injectSeoIntoHtml(shellHtml, {
        title: "Tartışmalar ve Kitap Kulübü - Codex",
        description: "Okurlar ve yazarların hikaye analizleri, kitap kulübü sohbetleri ve topluluk tartışmaları.",
        canonicalUrl: `${SEO_SITE_BASE_URL}/discussions`,
        bodyHtml: `<main><h1>Codex Topluluk Tartışmaları</h1><ul>${itemsHtml}</ul></main>`,
      });
      res.set("Content-Type", "text/html; charset=utf-8");
      res.set("Cache-Control", "public, max-age=300, s-maxage=900");
      return res.status(200).send(hubHtml);
    }

    // 5. Explore Hub (/explore)
    if (lowerPath === "/explore") {
      const storiesSnap = await db
        .collection("stories")
        .where("isPublished", "==", true)
        .limit(50)
        .get();
      const itemsHtml = storiesSnap.docs
        .map((doc) => {
          const d = doc.data() || {};
          const authorLink = d.authorId
            ? ` - <a href="/user/${encodeURIComponent(d.authorId)}">${escapeHtml(d.authorName || "Yazar")}</a>`
            : "";
          return `<li><a href="/story/${encodeURIComponent(doc.id)}">${escapeHtml(d.title || "Hikaye")}</a>${authorLink}</li>`;
        })
        .join("");
      const exploreHtml = injectSeoIntoHtml(shellHtml, {
        title: "Keşfet - Hikayeler ve Yazarlar",
        description: "Codex Keşfet ile yayınlanmış hikayeleri, romanları ve yazarları keşfedin.",
        canonicalUrl: `${SEO_SITE_BASE_URL}/explore`,
        bodyHtml: `<main><h1>Codex Keşfet</h1><ul>${itemsHtml}</ul></main>`,
      });
      res.set("Content-Type", "text/html; charset=utf-8");
      res.set("Cache-Control", "public, max-age=300, s-maxage=900");
      return res.status(200).send(exploreHtml);
    }

    res.set("Content-Type", "text/html; charset=utf-8");
    return res.status(200).send(shellHtml);
  } catch (err) {
    console.error("seoRenderer error:", err);
    const fallback = await getSpaIndexShell(req);
    res.set("Content-Type", "text/html; charset=utf-8");
    return res.status(200).send(fallback);
  }
});

/**
 * Automatically publishes stories scheduled via "Publish Later" (`isScheduled == true`
 * and `scheduledPublishAt <= now`). Runs every 5 minutes.
 */
exports.publishScheduledStories = onSchedule("every 15 minutes", async () => {
  const nowTs = admin.firestore.Timestamp.now();
  try {
    const dueSnap = await db
      .collection("stories")
      .where("isScheduled", "==", true)
      .where("scheduledPublishAt", "<=", nowTs)
      .limit(50)
      .get();

    if (dueSnap.empty) return;

    let publishedCount = 0;
    for (const docSnap of dueSnap.docs) {
      const data = docSnap.data() || {};
      if (data.isPublished === true) {
        await docSnap.ref.update({
          isScheduled: false,
          scheduledPublishAt: admin.firestore.FieldValue.delete(),
        }).catch(() => {});
        continue;
      }

      const titleStr = String(data.title || "").trim();
      await docSnap.ref.update({
        isPublished: true,
        isScheduled: false,
        scheduledPublishAt: admin.firestore.FieldValue.delete(),
        publishedDate: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        ...(!data.title_lowercase && titleStr
          ? { title_lowercase: titleStr.toLowerCase() }
          : {}),
      });

      const authorId = String(data.authorId || "").trim();
      if (authorId) {
        await db
          .collection("users")
          .doc(authorId)
          .update({ "stats.works": admin.firestore.FieldValue.increment(1) })
          .catch(() => {});
      }
      publishedCount++;
    }

    if (publishedCount > 0) {
      console.log(`publishScheduledStories: auto-published ${publishedCount} scheduled story(ies).`);
    }
  } catch (err) {
    console.error("publishScheduledStories error:", err);
  }
});

// ============================================================================
// ATOMIC GLOBAL USERNAME REGISTRY & AVAILABILITY CHECKS
// ============================================================================

/**
 * Checks if a username slug is valid, non-reserved, and globally available.
 * Callable without auth (so the Register screen can check live before signup).
 */
exports.checkUsernameAvailability = onCall(
  { cors: true },
  async (request) => {
    const rawUsername = String(request.data?.username || "");
    const requesterUid = request.auth?.uid || null;
    return await checkUsernameAvailabilityLogic(db, rawUsername, requesterUid);
  },
);

/**
 * Atomically claims a globally unique username for the signed-in user inside
 * a Firestore transaction (`usernames/{slug}` + `users/{uid}` + `user_stats/{uid}`).
 */
exports.claimUsername = onCall(
  { cors: true },
  async (request) => {
    if (!request.auth?.uid) {
      throw new HttpsError("unauthenticated", "Authentication required.");
    }
    const uid = request.auth.uid;
    const rawUsername = String(request.data?.username || "");
    const callerSnap = await db.collection("users").doc(uid).get();
    const callerData = callerSnap.exists ? callerSnap.data() || {} : {};
    const isAdmin = callerData.isAdmin === true || callerData.role === "admin";

    const res = await claimUsernameTransaction(db, uid, rawUsername, { isAdmin });
    if (!res.ok) {
      if (res.reason === "taken") {
        throw new HttpsError("already-exists", "username-taken");
      }
      if (res.reason === "reserved") {
        throw new HttpsError("permission-denied", "username-reserved");
      }
      if (res.reason === "cooldown") {
        throw new HttpsError(
          "failed-precondition",
          `username-cooldown:${res.remainingDays || 14}`,
        );
      }
      throw new HttpsError("invalid-argument", "username-invalid");
    }
    return res;
  },
);

/**
 * Admin-only one-time migration callable to backfill `usernames/{slug}` for
 * all existing users and resolve any legacy duplicates cleanly.
 */
exports.backfillUsernameRegistry = onCall(
  { cors: true, timeoutSeconds: 540 },
  async (request) => {
    if (!request.auth?.uid) {
      throw new HttpsError("unauthenticated", "Authentication required.");
    }
    const callerSnap = await db.collection("users").doc(request.auth.uid).get();
    const callerData = callerSnap.exists ? callerSnap.data() || {} : {};
    if (callerData.isAdmin !== true && callerData.role !== "admin") {
      throw new HttpsError("permission-denied", "Admin access required.");
    }
    return await backfillUsernameRegistryLogic(db);
  },
);

// ============================================================================
// INDEXNOW AUTOMATIC SEARCH ENGINE SYNC (Bing, Yahoo, DuckDuckGo, Yandex)
// ============================================================================

exports.onStoryWrittenIndexNow = onDocumentWritten(
  "stories/{storyId}",
  async (event) => {
    const storyId = event.params.storyId;
    const before = event.data?.before?.data() || null;
    const after = event.data?.after?.data() || null;

    const wasPublic = before?.isPublished === true && before?.isMature !== true;
    const isPublic = after?.isPublished === true && after?.isMature !== true;
    if (!wasPublic && !isPublic) return;

    const significantChange =
      !before ||
      !after ||
      before.isPublished !== after.isPublished ||
      before.title !== after.title ||
      before.summary !== after.summary ||
      before.authorUsername !== after.authorUsername ||
      (before.stats?.chapters || 0) !== (after.stats?.chapters || 0);

    if (!significantChange) return;

    const urls = [
      buildStoryCanonicalUrl(storyId, after || before || {}),
      `${SITE_ORIGIN}/sitemap.xml`,
    ];
    if (after?.authorId) {
      urls.push(`${SITE_ORIGIN}/user/${after.authorId}`);
    }
    await submitUrlsToIndexNow(urls);
  },
);

exports.onDiscussionCreatedIndexNow = onDocumentCreated(
  "discussions/{discussionId}",
  async (event) => {
    const data = event.data?.data() || {};
    if (data.isDeleted === true) return;
    const discussionId = event.params.discussionId;
    await submitUrlsToIndexNow([
      `${SITE_ORIGIN}/discussion/${discussionId}`,
      `${SITE_ORIGIN}/discussions`,
    ]);
  },
);

/**
 * Admin-only callable that broadcasts a `platform_announcements/{announcementId}`
 * update across all 60 localized FCM topics (`codex_lang_<lang>`) so every user
 * receives the push notification in their own device language with zero user-collection scans.
 */
exports.broadcastPlatformAnnouncement = onCall(async (request) => {
  await rbacSupport.requireAdminRole(request, ["editorial_admin", "super_admin"]);

  const announcementId = String(request.data?.announcementId || "").trim();
  if (!announcementId) {
    throw new HttpsError("invalid-argument", "announcementId is required.");
  }

  const docRef = db.collection("platform_announcements").doc(announcementId);
  const snap = await docRef.get();
  if (!snap.exists) {
    throw new HttpsError("not-found", "Announcement not found.");
  }

  const data = snap.data() || {};
  if (data.isPublished === false) {
    throw new HttpsError("failed-precondition", "Announcement is not published.");
  }

  const titlesMap = (data.titles && typeof data.titles === "object") ? data.titles : {};
  const bodiesMap = (data.bodies && typeof data.bodies === "object") ? data.bodies : {};
  const fallbackTitle = String(data.title || titlesMap.en || titlesMap.tr || "Codex").trim();
  const fallbackBody = String(data.body || bodiesMap.en || bodiesMap.tr || "").trim();
  const safeImageUrl =
    typeof data.imageUrl === "string" && data.imageUrl.startsWith("https://") ?
      data.imageUrl.trim() :
      "";

  const ALL_60_LANGS = [
    "af", "ar", "az", "bg", "bn", "ca", "cs", "da", "de", "el",
    "en", "es", "et", "fa", "fi", "fil", "fr", "gu", "he", "hi",
    "hr", "hu", "id", "is", "it", "ja", "ka", "kk", "km", "kn",
    "ko", "lt", "lv", "mk", "ml", "mr", "ms", "my", "nb", "ne",
    "nl", "pa", "pl", "pt", "ro", "ru", "si", "sk", "sl", "sq",
    "sr", "sv", "sw", "ta", "te", "th", "tr", "uk", "ur", "vi", "zh",
  ];

  let sentTopics = 0;
  const failedTopics = [];
  const chunkSize = 12;

  for (let i = 0; i < ALL_60_LANGS.length; i += chunkSize) {
    const chunk = ALL_60_LANGS.slice(i, i + chunkSize);
    await Promise.all(
      chunk.map(async (lang) => {
        const cleanLang = lang.replace(/[^a-z]/g, "");
        const topic = `codex_lang_${cleanLang}`;
        const locTitle = String(
          titlesMap[cleanLang] || titlesMap.en || fallbackTitle,
        ).trim().slice(0, 120);
        const locBody = String(
          bodiesMap[cleanLang] || bodiesMap.en || fallbackBody,
        ).trim().slice(0, 240);

        try {
          await admin.messaging().send({
            topic,
            notification: {
              title: locTitle || "Codex",
              body: locBody,
              ...(safeImageUrl ? { imageUrl: safeImageUrl } : {}),
            },
            data: {
              type: "platform_announcement",
              announcementId,
              relatedId: announcementId,
              title: locTitle || "Codex",
              route: "announcements",
              click_action: "FLUTTER_NOTIFICATION_CLICK",
            },
            android: {
              priority: "high",
              notification: {
                channelId: "high_importance_channel",
                clickAction: "FLUTTER_NOTIFICATION_CLICK",
                ...(safeImageUrl ? { imageUrl: safeImageUrl } : {}),
              },
            },
            apns: {
              headers: {
                "apns-push-type": "alert",
                "apns-priority": "10",
              },
              payload: {
                aps: {
                  alert: { title: locTitle || "Codex", body: locBody },
                  sound: "default",
                  "mutable-content": 1,
                },
              },
              ...(safeImageUrl ? { fcmOptions: { imageUrl: safeImageUrl } } : {}),
            },
          });
          sentTopics++;
        } catch (err) {
          failedTopics.push({ topic, error: err?.message || String(err) });
        }
      }),
    );
  }

  await docRef.update({
    sendPush: true,
    pushSentAt: admin.firestore.FieldValue.serverTimestamp(),
    pushSentTopicsCount: sentTopics,
  }).catch(() => {});

  return {
    success: sentTopics > 0,
    sentTopics,
    failedCount: failedTopics.length,
  };
});

/**
 * Community safety Auto-Quarantine: when 5+ distinct users report the same
 * story, discussion, or teaser, automatically sets `moderationHidden: true`
 * and flags the report as urgent for admin review.
 */
exports.onReportCreatedAutoQuarantine = onDocumentCreated(
  "reports/{reportId}",
  async (event) => {
    const data = event.data?.data();
    if (!data) return null;

    const targetId = String(data.targetId || data.storyId || data.postId || "").trim();
    const rawType = String(data.targetType || data.type || "").trim().toLowerCase();
    if (!targetId) return null;

    try {
      const recentSnap = await db
        .collection("reports")
        .where("targetId", "==", targetId)
        .limit(25)
        .get();

      const uniqueReporters = new Set();
      for (const docSnap of recentSnap.docs) {
        const d = docSnap.data() || {};
        const rep = String(d.reporterId || d.userId || "").trim();
        if (rep) uniqueReporters.add(rep);
      }

      if (uniqueReporters.size < 5) return null;

      await event.data.ref.update({
        priority: "urgent",
        autoQuarantined: true,
        uniqueReporterCount: uniqueReporters.size,
      }).catch(() => {});

      const colMap = {
        story: "stories",
        discussion: "discussions",
        discussion_post: "discussions",
        post: "discussions",
        teaser: "story_teasers",
        story_teaser: "story_teasers",
      };
      const targetCollection = colMap[rawType];
      if (!targetCollection) return null;

      const targetRef = db.collection(targetCollection).doc(targetId);
      const targetDoc = await targetRef.get();
      if (!targetDoc.exists) return null;
      if (targetDoc.data()?.moderationHidden === true) return null;

      await targetRef.update({
        moderationHidden: true,
        autoQuarantinedAt: admin.firestore.FieldValue.serverTimestamp(),
        autoQuarantineReason: "community_reports_threshold",
        autoQuarantineReportCount: uniqueReporters.size,
      });

      return { quarantined: true, targetCollection, targetId, reporters: uniqueReporters.size };
    } catch (err) {
      console.error("onReportCreatedAutoQuarantine error:", err);
      return null;
    }
  },
);

/**
 * Helper: writes an immutable audit log entry to `admin_logs`.
 */
async function writeAdminAuditLog({ adminUid, action, targetType, targetId, details = {} }) {
  try {
    await db.collection("admin_logs").add({
      adminUid: String(adminUid || ""),
      action: String(action || ""),
      targetType: String(targetType || "system"),
      targetId: String(targetId || ""),
      details,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  } catch (err) {
    console.warn("writeAdminAuditLog non-fatal error:", err);
  }
}

/**
 * Admin-only real ban / timed suspension / unban callable.
 * Updates `users/{targetUid}`, toggles Firebase Auth `disabled`, revokes active
 * refresh tokens when banning, and records an immutable `admin_logs` entry.
 */
exports.adminSetUserBanStatus = onCall(async (request) => {
  const { uid: adminUid } = await rbacSupport.requireAdminRole(request, ["moderation_admin", "super_admin"]);
  const targetUid = String(request.data?.targetUid || "").trim();
  const isBanned = request.data?.isBanned === true || request.data?.ban === true;
  const suspendDays = Number(request.data?.suspendDays || 0);
  const reason = String(request.data?.reason || "").trim().slice(0, 500);

  if (!targetUid) {
    throw new HttpsError("invalid-argument", "targetUid is required.");
  }
  if (targetUid === adminUid) {
    throw new HttpsError("failed-precondition", "Cannot ban your own admin account.");
  }

  const userRef = db.collection("users").doc(targetUid);
  // Protect super_admin accounts from being banned by non-super-admins (or any staff)
  const targetSnap = await userRef.get();
  if (targetSnap.exists) {
    const td = targetSnap.data() || {};
    const targetRoles = Array.isArray(td.adminRoles) ? td.adminRoles : [];
    const targetIsSuperAdmin =
      td.role === "admin" ||
      td.isAdmin === true ||
      targetRoles.includes("super_admin");
    if (targetIsSuperAdmin) {
      throw new HttpsError(
        "permission-denied",
        "Super Admin accounts cannot be suspended or banned via moderation.",
      );
    }
  }
  const bannedUntil =
    isBanned && Number.isFinite(suspendDays) && suspendDays > 0
      ? admin.firestore.Timestamp.fromMillis(
          Date.now() + Math.min(suspendDays, 3650) * 24 * 60 * 60 * 1000,
        )
      : null;

  await userRef.set(
    {
      isBanned,
      bannedReason: isBanned ? (reason || "Community guidelines violation") : null,
      bannedUntil,
      bannedBy: isBanned ? adminUid : null,
      bannedAt: isBanned ? admin.firestore.FieldValue.serverTimestamp() : null,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    },
    { merge: true },
  );

  // Enforce immediately at Firebase Auth level for permanent bans; re-enable on unban.
  try {
    if (isBanned && !bannedUntil) {
      await admin.auth().updateUser(targetUid, { disabled: true });
      await admin.auth().revokeRefreshTokens(targetUid);
    } else if (isBanned && bannedUntil) {
      await admin.auth().revokeRefreshTokens(targetUid);
    } else {
      await admin.auth().updateUser(targetUid, { disabled: false });
    }
  } catch (authErr) {
    console.warn(`adminSetUserBanStatus Auth sync warning (${targetUid}):`, authErr?.message);
  }

  await writeAdminAuditLog({
    adminUid,
    action: isBanned ? (bannedUntil ? "user_suspended" : "user_banned") : "user_unbanned",
    targetType: "user",
    targetId: targetUid,
    details: { isBanned, suspendDays: suspendDays || 0, reason },
  });

  return { success: true, targetUid, isBanned, suspendDays: suspendDays || 0 };
});

/**
 * Admin-only unified user governance callable:
 * - adjust_coins: atomic +/- codexCoins delta
 * - set_premium: grant/revoke Codex Premium with expiry
 * - set_age_safety: toggle 13-17 minor safety lock (`hideFollowLists` + `private/account`)
 * - toggle_badge: grant/revoke custom badge ID
 * - restore_deleted: recover a soft-deleted account
 * Every operation writes an immutable audit log entry to `admin_logs`.
 */
exports.adminManageUserGovernance = onCall(async (request) => {
  const targetUid = String(request.data?.targetUid || "").trim();
  const action = String(request.data?.action || "").trim();
  if (!targetUid || !action) {
    throw new HttpsError("invalid-argument", "targetUid and action are required.");
  }

  const actionRoleMap = {
    adjust_coins: ["finance_admin", "super_admin"],
    set_premium: ["finance_admin", "super_admin"],
    set_age_safety: ["moderation_admin", "super_admin"],
    toggle_badge: ["community_admin", "editorial_admin", "super_admin"],
    restore_deleted: ["moderation_admin", "super_admin"],
  };
  const { uid: adminUid } = await rbacSupport.requireAdminRole(
    request,
    actionRoleMap[action] || ["super_admin"],
  );

  const userRef = db.collection("users").doc(targetUid);

  if (action === "adjust_coins") {
    const rawDelta = request.data?.delta ?? request.data?.coinDelta ?? 0;
    const delta = Math.round(Number(rawDelta));
    if (!Number.isFinite(delta) || delta === 0 || Math.abs(delta) > 1000000) {
      throw new HttpsError("invalid-argument", "Valid non-zero coin delta required.");
    }
    const reason = String(request.data?.reason || "Admin adjustment").trim().slice(0, 200);
    const nextBalance = await db.runTransaction(async (tx) => {
      const snap = await tx.get(userRef);
      const current = Number(snap.data()?.codexCoins || 0);
      const next = Math.max(0, current + delta);
      const nowTs = admin.firestore.FieldValue.serverTimestamp();
      tx.set(
        userRef,
        {
          codexCoins: next,
          updatedAt: nowTs,
        },
        { merge: true },
      );
      tx.set(db.collection("transactions").doc(), {
        userId: targetUid,
        type: "admin_adjustment",
        amount: delta,
        coins: delta,
        balanceAfter: next,
        currency: "COIN",
        reason,
        adminUid,
        timestamp: nowTs,
        createdAt: nowTs,
      });
      return next;
    });
    await writeAdminAuditLog({
      adminUid,
      action: "adjust_coins",
      targetType: "user",
      targetId: targetUid,
      details: { delta, nextBalance, reason },
    });
    return { success: true, action, delta, nextBalance };
  }

  if (action === "set_premium") {
    const isPremium = request.data?.isPremium === true;
    const rawDays = request.data?.days ?? request.data?.premiumDays ?? 30;
    const days = Math.max(1, Math.min(3650, Math.round(Number(rawDays || 30))));
    const expiryDate = isPremium
      ? admin.firestore.Timestamp.fromMillis(Date.now() + days * 24 * 60 * 60 * 1000)
      : null;
    await Promise.all([
      userRef.set(
        {
          isPremium,
          premiumExpiryDate: expiryDate,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        },
        { merge: true },
      ),
      db.collection("user_stats").doc(targetUid).set(
        {
          isPremium,
          premiumExpiryDate: expiryDate,
        },
        { merge: true },
      ).catch(() => {}),
    ]);
    await writeAdminAuditLog({
      adminUid,
      action: isPremium ? "grant_premium" : "revoke_premium",
      targetType: "user",
      targetId: targetUid,
      details: { isPremium, days: isPremium ? days : 0 },
    });
    return { success: true, action, isPremium, days: isPremium ? days : 0 };
  }

  if (action === "set_age_safety") {
    const isMinor = request.data?.isMinor === true;
    const minAge = isMinor ? 13 : 18;
    await Promise.all([
      userRef.set(
        {
          hideFollowLists: isMinor,
          isMinor,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        },
        { merge: true },
      ),
      userRef.collection("private").doc("account").set(
        {
          ageDeclarationAccepted: true,
          ageDeclarationVersion: 2,
          ageDeclarationMinimum: minAge,
          ageDeclarationLevel: isMinor ? "13_plus" : "18_plus",
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        },
        { merge: true },
      ),
    ]);
    await writeAdminAuditLog({
      adminUid,
      action: "set_age_safety",
      targetType: "user",
      targetId: targetUid,
      details: { isMinor, ageDeclarationLevel: isMinor ? "13_plus" : "18_plus" },
    });
    return { success: true, action, isMinor };
  }

  if (action === "toggle_badge") {
    const badgeId = String(request.data?.badgeId || "").trim().slice(0, 60);
    const grant = request.data?.grant !== false;
    if (!badgeId) {
      throw new HttpsError("invalid-argument", "badgeId is required.");
    }
    await userRef.set(
      {
        badges: grant
          ? admin.firestore.FieldValue.arrayUnion(badgeId)
          : admin.firestore.FieldValue.arrayRemove(badgeId),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
    await writeAdminAuditLog({
      adminUid,
      action: grant ? "grant_badge" : "revoke_badge",
      targetType: "user",
      targetId: targetUid,
      details: { badgeId, grant },
    });
    return { success: true, action, badgeId, grant };
  }

  if (action === "restore_deleted") {
    await userRef.set(
      {
        isDeleted: false,
        deleted: false,
        deletedAt: null,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
    try {
      await admin.auth().updateUser(targetUid, { disabled: false });
    } catch (_) {}
    await writeAdminAuditLog({
      adminUid,
      action: "restore_deleted_user",
      targetType: "user",
      targetId: targetUid,
      details: {},
    });
    return { success: true, action };
  }

  throw new HttpsError("invalid-argument", `Unknown action: ${action}`);
});

// ==========================================
// RBAC, SCOPED LIVE SUPPORT & PLATFORM STATS
// ==========================================
const rbacSupport = createAdminRbacSupportModule({
  db,
  verifyUser,
  writeAdminAuditLog,
  createIdempotentNotification,
  extractUserLang,
});

exports.adminAssignStaffRoles = rbacSupport.adminAssignStaffRoles;
exports.createSupportTicket = rbacSupport.createSupportTicket;
exports.claimSupportTicket = rbacSupport.claimSupportTicket;
exports.sendSupportMessage = rbacSupport.sendSupportMessage;
exports.transferSupportTicket = rbacSupport.transferSupportTicket;
exports.closeSupportTicket = rbacSupport.closeSupportTicket;
exports.rateSupportTicket = rbacSupport.rateSupportTicket;
exports.getSupportTicketContext = rbacSupport.getSupportTicketContext;
exports.adminSearchDirectory = rbacSupport.adminSearchDirectory;
exports.adminReviewCreatorApplication = rbacSupport.adminReviewCreatorApplication;
exports.adminRefreshPlatformStats = rbacSupport.adminRefreshPlatformStats;
exports.rebuildAdminPlatformStats = rbacSupport.rebuildAdminPlatformStats;
exports.adminModerateReport = rbacSupport.adminModerateReport;
exports.adminTranslateBatch = rbacSupport.adminTranslateBatch;

// ==========================================
// ECOSYSTEM, ANALYTICS, GROWTH, CLUBS & STUDIO V2
// ==========================================
const ecoStudio = createEcosystemStudioModule({
  db,
  verifyUser,
  hasActivePremium,
  createIdempotentNotification,
  writeAdminAuditLog,
});

exports.recordChapterSession = ecoStudio.recordChapterSession;
exports.recordWritingProgress = ecoStudio.recordWritingProgress;
exports.claimGrowthReward = ecoStudio.claimGrowthReward;
exports.purchaseGrowthItem = ecoStudio.purchaseGrowthItem;
exports.getOrBuildWrappedSnapshot = ecoStudio.getOrBuildWrappedSnapshot;
exports.backfillStoryAnalyticsSummary = ecoStudio.backfillStoryAnalyticsSummary;
exports.setRoomPassword = ecoStudio.setRoomPassword;
exports.verifyAndJoinLockedRoom = ecoStudio.verifyAndJoinLockedRoom;
exports.createClubPoll = ecoStudio.createClubPoll;
exports.voteClubPoll = ecoStudio.voteClubPoll;
exports.startReadingSprint = ecoStudio.startReadingSprint;
exports.checkInReadingSprint = ecoStudio.checkInReadingSprint;
exports.onChannelDeleted = ecoStudio.onChannelDeleted;
exports.deleteStoryCharacter = ecoStudio.deleteStoryCharacter;
exports.flushTeaserViews = ecoStudio.flushTeaserViews;
exports.publishScheduledChapters = ecoStudio.publishScheduledChapters;
exports.awardWeeklyLeaderboardPrizes = ecoStudio.awardWeeklyLeaderboardPrizes;
exports.createMarathonEvent = ecoStudio.createMarathonEvent;
exports.migrateBookClubsToChannels = ecoStudio.migrateBookClubsToChannels;
exports.recordDailySessionCheckIn = ecoStudio.recordDailySessionCheckIn;
exports.syncOwnProfileStats = ecoStudio.syncOwnProfileStats;
exports.awardActivityXp = ecoStudio.awardActivityXp;
exports.deleteStoryCascade = ecoStudio.deleteStoryCascade;

// ==========================================
// FOUNDING AUTHOR PROGRAM (FIRST 100 VERIFIED AUTHORS)
// ==========================================
const foundingAuthor = createFoundingAuthorModule({
  db,
  verifyUser,
  requireAdminRole: rbacSupport.requireAdminRole,
  writeAdminAuditLog,
  createIdempotentNotification,
  extractUserLang,
});

exports.getFoundingAuthorStatus = foundingAuthor.getFoundingAuthorStatus;
exports.submitFoundingAuthorApplication = foundingAuthor.submitFoundingAuthorApplication;
exports.adminListFoundingAuthorApplications = foundingAuthor.adminListFoundingAuthorApplications;
exports.adminReviewFoundingAuthorApplication = foundingAuthor.adminReviewFoundingAuthorApplication;

/**
 * Revokes a Sign in with Apple OAuth token during account deletion (Apple Guideline 5.1.1(v)).
 * Requires `APPLE_TEAM_ID`, `APPLE_SIGNIN_KEY_ID`, and `APPLE_SIGNIN_PRIVATE_KEY` env vars;
 * degrades gracefully without blocking account deletion when not yet provisioned.
 */
exports.revokeAppleSignInToken = onCall(async (request) => {
  verifyUser(request);
  const authCode = String(request.data?.authorizationCode || "").trim();
  if (!authCode) {
    return { revoked: false, reason: "missing_code" };
  }

  const teamId = String(process.env.APPLE_TEAM_ID || "T7484L9YLH").trim();
  const keyId = String(process.env.APPLE_SIGNIN_KEY_ID || "").trim();
  const rawKey = String(process.env.APPLE_SIGNIN_PRIVATE_KEY || "").trim();
  if (!teamId || !keyId || !rawKey) {
    return { revoked: false, reason: "apple_signin_secret_not_configured" };
  }

  try {
    const privateKeyPem = rawKey.includes("BEGIN PRIVATE KEY")
      ? rawKey.replace(/\\n/g, "\n")
      : Buffer.from(rawKey, "base64").toString("utf8");

    const nowSec = Math.floor(Date.now() / 1000);
    const headerB64 = Buffer.from(
      JSON.stringify({ alg: "ES256", kid: keyId }),
    ).toString("base64url");
    const payloadB64 = Buffer.from(
      JSON.stringify({
        iss: teamId,
        iat: nowSec,
        exp: nowSec + 300,
        aud: "https://appleid.apple.com",
        sub: APPLE_BUNDLE_ID,
      }),
    ).toString("base64url");
    const signingInput = `${headerB64}.${payloadB64}`;
    const sig = crypto.sign("sha256", Buffer.from(signingInput), {
      key: privateKeyPem,
      dsaEncoding: "ieee-p1363",
    });
    const clientSecret = `${signingInput}.${sig.toString("base64url")}`;

    // 1. Exchange authorizationCode for refresh_token
    const tokenResp = await fetch("https://appleid.apple.com/auth/token", {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams({
        client_id: APPLE_BUNDLE_ID,
        client_secret: clientSecret,
        code: authCode,
        grant_type: "authorization_code",
      }),
      signal: AbortSignal.timeout(10000),
    });
    const tokenJson = await tokenResp.json().catch(() => ({}));
    const tokenToRevoke = tokenJson.refresh_token || tokenJson.access_token;
    if (!tokenResp.ok || !tokenToRevoke) {
      return {
        revoked: false,
        reason: tokenJson.error || `token_http_${tokenResp.status}`,
      };
    }

    // 2. Revoke token at Apple
    const revokeResp = await fetch("https://appleid.apple.com/auth/revoke", {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams({
        client_id: APPLE_BUNDLE_ID,
        client_secret: clientSecret,
        token: tokenToRevoke,
        token_type_hint: tokenJson.refresh_token ? "refresh_token" : "access_token",
      }),
      signal: AbortSignal.timeout(10000),
    });

    return {
      revoked: revokeResp.ok,
      status: revokeResp.status,
    };
  } catch (err) {
    console.warn("revokeAppleSignInToken error:", err?.message || err);
    return { revoked: false, reason: "exception" };
  }
});
