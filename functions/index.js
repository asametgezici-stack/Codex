const {onCall, onRequest, HttpsError} = require("firebase-functions/v2/https");
const {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten,
} = require("firebase-functions/v2/firestore");
const {onSchedule} = require("firebase-functions/v2/scheduler");
const {setGlobalOptions} = require("firebase-functions/v2");
const admin = require("firebase-admin");
const crypto = require("crypto");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

// Live `(default)` Firestore database is in `nam5` (matches `us-central1`).
setGlobalOptions({region: "us-central1"});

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

      const wasAdmin = Boolean(
          beforeData &&
          (beforeData.role === "admin" || beforeData.isAdmin === true),
      );
      const isNowAdmin = Boolean(
          afterData &&
          (afterData.role === "admin" || afterData.isAdmin === true),
      );

      if (wasAdmin === isNowAdmin) return null;

      try {
        const userRecord = await admin.auth().getUser(userId);
        const existingClaims = {...(userRecord.customClaims || {})};
        if (isNowAdmin) {
          existingClaims.admin = true;
          existingClaims.role = "admin";
        } else {
          delete existingClaims.admin;
          if (existingClaims.role === "admin") {
            delete existingClaims.role;
          }
        }
        await admin.auth().setCustomUserClaims(userId, existingClaims);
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
    return {joinIndex: preExistingIndex};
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
      return {joinIndex: existingIndex};
    }
    const current = Number.isInteger(counterDoc.data()?.totalUsers) ?
      counterDoc.data().totalUsers : fallbackCount;
    const joinIndex = current + 1;
    transaction.set(counterRef, {
      totalUsers: joinIndex,
      lastUpdated: admin.firestore.FieldValue.serverTimestamp(),
    }, {merge: true});
    transaction.set(userRef, {joinIndex: joinIndex}, {merge: true});
    return {joinIndex: joinIndex};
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
          {merge: true},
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
  }, {merge: true});
  return {success: true};
});

exports.castStoryPollVote = onCall(async (request) => {
  const uid = verifyUser(request);
  const {storyId, chapterId, choice} = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
      typeof chapterId !== "string" || !chapterId ||
      !["A", "B"].includes(choice)) {
    throw new HttpsError("invalid-argument", "Anket oyu geçersiz.");
  }
  const pollRef = db.collection("stories").doc(storyId)
      .collection("chapters").doc(chapterId)
      .collection("polls").doc("active_poll");
  return db.runTransaction(async (transaction) => {
    const pollDoc = await transaction.get(pollRef);
    if (!pollDoc.exists) throw new HttpsError("not-found", "Anket bulunamadı.");
    const poll = pollDoc.data();
    if (poll.isClosed === true ||
        (poll.expiresAt && poll.expiresAt.toMillis() <= Date.now())) {
      throw new HttpsError("failed-precondition", "Anket kapalı.");
    }
    if (poll.userVotes && poll.userVotes[uid]) {
      throw new HttpsError(
          "already-exists",
          "Bu ankette zaten oy kullandınız.",
      );
    }
    const countField = choice === "A" ? "votesA" : "votesB";
    transaction.update(pollRef, {
      [`userVotes.${uid}`]: choice,
      [countField]: admin.firestore.FieldValue.increment(1),
    });
    return {success: true};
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
  if (normalizedEntries.length === 0) return {success: true, recorded: false};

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
    transaction.set(heatmapRef, updates, {merge: true});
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
    return {success: true, recorded: true};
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
  const {clientEmail, privateKey} = getGooglePlayCredentials();
  const nowSec = Math.floor(Date.now() / 1000);
  const headerB64 = Buffer.from(
      JSON.stringify({alg: "RS256", typ: "JWT"}),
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
    headers: {"Content-Type": "application/x-www-form-urlencoded"},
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
      headers: {Authorization: `Bearer ${accessToken}`},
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
    headers: {Authorization: `Bearer ${accessToken}`},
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
      {key: certs[0].publicKey, dsaEncoding: "ieee-p1363"},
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
    headers: {"Content-Type": "application/json"},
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
  const {purchaseToken, productId, platform} = request.data || {};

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
        {isSubscription: false},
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

    transaction.set(purchaseRef, {
      userId: uid,
      productId: productId,
      amount: coinAmount,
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

    transaction.update(userRef, {
      "codexCoins": admin.firestore.FieldValue.increment(coinAmount),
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
      platform: normalizedPlatform,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      coinsAdded: coinAmount,
      productId: productId,
    };
  });
});

/**
 * Rewarded ad coin grant with strict daily cap & cooldown.
 */
exports.rewardAdCoin = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);
  const todayKey = new Date().toISOString().slice(0, 10);

  return db.runTransaction(async (transaction) => {
    const userDoc = await transaction.get(userRef);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı profili bulunamadı.");
    }
    const stats = userDoc.data()?.stats || {};
    const lastAdAt = stats.lastAdRewardAt;
    if (lastAdAt && typeof lastAdAt.toMillis === "function") {
      const elapsed = Date.now() - lastAdAt.toMillis();
      if (elapsed < AD_REWARD_COOLDOWN_MS) {
        throw new HttpsError(
            "resource-exhausted",
            "Yeni reklam ödülü için lütfen biraz bekleyin.",
        );
      }
    }

    const prevDay = stats.adCoinsDayKey;
    const isSameDay = prevDay === todayKey;
    const todayCount = isSameDay && Number.isInteger(stats.adCoinsToday) ?
      stats.adCoinsToday : 0;
    if (todayCount >= MAX_DAILY_AD_COINS) {
      throw new HttpsError(
          "resource-exhausted",
          "Günlük reklam ödül limitine ulaştınız.",
      );
    }

    transaction.update(userRef, {
      "codexCoins": admin.firestore.FieldValue.increment(1),
      "stats.adCoinsEarned": admin.firestore.FieldValue.increment(1),
      "stats.adCoinsDayKey": todayKey,
      "stats.adCoinsToday": todayCount + 1,
      "stats.lastAdRewardAt": admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      coinsAdded: 1,
      remainingToday: MAX_DAILY_AD_COINS - (todayCount + 1),
    };
  });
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
        "codexCoins": admin.firestore.FieldValue.increment(rewardAmount),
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
  const {purchaseToken, productId, platform} = request.data || {};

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
        {isSubscription: true},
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
    }, {merge: true});

    transaction.update(userRef, {
      isPremium: true,
      premiumExpiryDate: admin.firestore.Timestamp.fromDate(expiryDate),
      subscriptionId: productId,
      subscriptionPlatform: normalizedPlatform,
      lastSubscriptionCheck: admin.firestore.FieldValue.serverTimestamp(),
    });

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

  await userRef.update({
    isPremium: true,
    premiumExpiryDate: admin.firestore.Timestamp.fromDate(newExpiry),
    codexCoins: admin.firestore.FieldValue.increment(45),
    lastSubscriptionRenew: admin.firestore.FieldValue.serverTimestamp(),
  });

  return {success: true, renewed: true, expiryDate: newExpiry.toISOString()};
});

exports.cancelSubscription = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);

  await userRef.update({
    autoRenew: false,
    cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  return {success: true, cancelled: true};
});

/**
 * Atomic writer subscription handler (replaces unsafe client balance write).
 */
exports.subscribeToWriter = onCall(async (request) => {
  const readerId = verifyUser(request);
  const {writerId, coinPrice} = request.data || {};
  if (typeof writerId !== "string" || !writerId || writerId === readerId ||
      !Number.isInteger(coinPrice) || coinPrice < 1 || coinPrice > 100000) {
    throw new HttpsError("invalid-argument", "Abonelik bilgileri geçersiz.");
  }

  const readerRef = db.collection("users").doc(readerId);
  const writerRef = db.collection("users").doc(writerId);

  return db.runTransaction(async (transaction) => {
    const [readerDoc, writerDoc] = await Promise.all([
      transaction.get(readerRef),
      transaction.get(writerRef),
    ]);
    if (!readerDoc.exists || !writerDoc.exists) {
      throw new HttpsError("not-found", "Okuyucu veya yazar bulunamadı.");
    }

    const readerData = readerDoc.data() || {};
    const currentCoins = Number.isInteger(readerData.codexCoins) ?
      readerData.codexCoins : 0;
    if (currentCoins < coinPrice) {
      return {success: false, error: "INSUFFICIENT_FUNDS"};
    }

    const expiryDate = new Date(Date.now() + 30 * 24 * 60 * 60 * 1000);
    const expiryTs = admin.firestore.Timestamp.fromDate(expiryDate);
    const netCoins = Math.round(coinPrice * AUTHOR_REVENUE_SHARE);

    transaction.update(readerRef, {
      codexCoins: admin.firestore.FieldValue.increment(-coinPrice),
    });

    transaction.update(writerRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(netCoins),
      "stats.subscriptionRevenue":
        admin.firestore.FieldValue.increment(netCoins),
    });

    transaction.set(
        readerRef.collection("activeSubscriptions").doc(writerId),
        {
          writerId: writerId,
          subscribedAt: admin.firestore.FieldValue.serverTimestamp(),
          expiryDate: expiryTs,
          price: coinPrice,
        },
    );

    transaction.set(
        writerRef.collection("subscribers").doc(readerId),
        {
          readerId: readerId,
          readerName: readerData.name || readerData.username ||
          readerData.displayName || "Anonim",
          readerPic: readerData.profilePic || readerData.profilePicUrl || "",
          subscribedAt: admin.firestore.FieldValue.serverTimestamp(),
          expiryDate: expiryTs,
          price: coinPrice,
        },
    );

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      authorId: writerId,
      amount: coinPrice,
      netAmount: netCoins,
      type: "writer_subscription",
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {success: true, expiryDate: expiryDate.toISOString()};
  });
});

/**
 * Atomic story patronage pledge handler (replaces client story stats write).
 */
exports.becomePatron = onCall(async (request) => {
  const uid = verifyUser(request);
  const {storyId, storyTitle, tier, coinAmount} = request.data || {};
  const validTiers = {silver: 100, gold: 250, diamond: 500};
  const minCoins = validTiers[tier];

  if (typeof storyId !== "string" || !storyId || !minCoins ||
      !Number.isInteger(coinAmount) || coinAmount < minCoins ||
      coinAmount > 100000) {
    throw new HttpsError(
        "invalid-argument",
        "Destekçi paketi bilgileri geçersiz.",
    );
  }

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
    const currentCoins = Number.isInteger(userData.codexCoins) ?
      userData.codexCoins : 0;
    if (currentCoins < coinAmount) {
      return {success: false, error: "INSUFFICIENT_FUNDS"};
    }

    const netCoins = Math.round(coinAmount * AUTHOR_REVENUE_SHARE);
    transaction.update(userRef, {
      codexCoins: admin.firestore.FieldValue.increment(-coinAmount),
    });

    if (typeof authorId === "string" && authorId && authorId !== uid) {
      const authorRef = db.collection("users").doc(authorId);
      const authorDoc = await transaction.get(authorRef);
      if (authorDoc.exists) {
        transaction.update(authorRef, {
          "stats.earnedCoins": admin.firestore.FieldValue.increment(netCoins),
        });
      }
    }

    transaction.set(patronRef, {
      userId: uid,
      userName: userData.name || userData.username || "Okur",
      userAvatar: userData.profilePic || userData.profileImg ||
        userData.avatarUrl || "",
      tier: tier,
      coins: admin.firestore.FieldValue.increment(coinAmount),
      pledgedAt: admin.firestore.FieldValue.serverTimestamp(),
      storyTitle: typeof storyTitle === "string" ?
        storyTitle : (storyData.title || ""),
    }, {merge: true});

    const storyUpdates = {
      patronagePool: admin.firestore.FieldValue.increment(coinAmount),
    };
    if (!patronDoc.exists) {
      storyUpdates.patronCount = admin.firestore.FieldValue.increment(1);
    }
    transaction.update(storyRef, storyUpdates);

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: uid,
      readerId: uid,
      authorId: authorId || "",
      storyId: storyId,
      amount: coinAmount,
      netAmount: netCoins,
      type: "patronage",
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {success: true, coinsContributed: coinAmount};
  });
});

exports.unlockChapter = onCall(async (request) => {
  const readerId = verifyUser(request);
  const {storyId, chapterId} = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
      typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError("invalid-argument", "Hikaye ve bölüm gerekli.");
  }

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
    const price = Number.isInteger(story.customChapterPrice) ?
      story.customChapterPrice : 5;
    if (story.isOriginal !== true || price < 1 || price > 100000) {
      throw new HttpsError(
          "failed-precondition",
          "Bu bölüm ücretli olarak açılamaz.",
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
    const currentCoins = Number.isInteger(userData.codexCoins) ?
      userData.codexCoins : 0;
    if (currentCoins < price) {
      return {
        success: false,
        error: "INSUFFICIENT_FUNDS",
        message: "Yetersiz bakiye.",
      };
    }

    const unlockKey = `${storyId}_${chapterId}`;
    const unlockedMap = userData.unlockedChapters || {};
    if (unlockedMap[unlockKey] === true || unlockedMap[unlockKey] != null) {
      return {success: true, message: "Zaten açık."};
    }

    const netAuthorCoins = Math.round(price * AUTHOR_REVENUE_SHARE);

    transaction.update(userRef, {
      codexCoins: admin.firestore.FieldValue.increment(-price),
      [`unlockedChapters.${unlockKey}`]: true,
    });

    transaction.update(authorRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(netAuthorCoins),
    });

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      readerName: userData.name || "Okuyucu",
      authorId: authorId,
      storyTitle: story.title || story.name || "Hikaye",
      chapterTitle: chapterDoc.data().title || "Bölüm",
      amount: price,
      netAmount: netAuthorCoins,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      type: "purchase",
    });

    return {success: true};
  });
});

exports.purchaseStory = onCall(async (request) => {
  const readerId = verifyUser(request);
  const {storyId} = request.data || {};
  if (typeof storyId !== "string" || !storyId) {
    throw new HttpsError("invalid-argument", "Hikaye gerekli.");
  }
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
    if (story.isOriginal !== true || typeof authorId !== "string" ||
        !authorId || authorId === readerId) {
      throw new HttpsError("failed-precondition", "Bu hikaye satın alınamaz.");
    }
    const freeChapters = Number.isInteger(story.freeChapters) ?
      Math.max(0, story.freeChapters) : 3;
    const pricePerChapter = Number.isInteger(story.customChapterPrice) ?
      story.customChapterPrice : 5;
    const discount = Number.isInteger(story.buyAllDiscount) ?
      Math.min(90, Math.max(0, story.buyAllDiscount)) : 20;
    if (pricePerChapter < 1 || pricePerChapter > 100000) {
      throw new HttpsError("failed-precondition", "Hikaye fiyatı geçersiz.");
    }
    const unlocked = userData.unlockedChapters || {};
    const chaptersToUnlock = chaptersSnap.docs.slice(freeChapters)
        .filter((chapter) => unlocked[`${storyId}_${chapter.id}`] == null);
    if (chaptersToUnlock.length === 0) {
      return {success: true, alreadyUnlocked: true, price: 0};
    }
    const price = Math.round(
        chaptersToUnlock.length * pricePerChapter * (1 - discount / 100),
    );
    const currentCoins = Number.isInteger(userData.codexCoins) ?
      userData.codexCoins : 0;
    if (currentCoins < price) {
      return {success: false, error: "INSUFFICIENT_FUNDS", price: price};
    }
    const authorRef = db.collection("users").doc(authorId);
    const authorDoc = await transaction.get(authorRef);
    if (!authorDoc.exists) {
      throw new HttpsError("not-found", "Yazar bulunamadı.");
    }

    const netAuthorCoins = Math.round(price * AUTHOR_REVENUE_SHARE);
    const userUpdates = {
      codexCoins: admin.firestore.FieldValue.increment(-price),
    };
    for (const chapter of chaptersToUnlock) {
      userUpdates[`unlockedChapters.${storyId}_${chapter.id}`] = {
        unlockedAt: admin.firestore.FieldValue.serverTimestamp(),
        method: "full_purchase",
      };
    }
    transaction.update(userRef, userUpdates);
    transaction.update(authorRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(netAuthorCoins),
      "stats.total_sales": admin.firestore.FieldValue.increment(1),
    });
    transaction.set(purchaseRef, {
      userId: readerId,
      storyId: storyId,
      storyTitle: story.title || story.name || "Hikaye",
      authorId: authorId,
      price: price,
      netAmount: netAuthorCoins,
      chaptersUnlocked: chaptersToUnlock.length,
      type: "full_purchase",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    return {success: true, price: price};
  });
});

/**
 * Returns protected chapter content after server paywall verification.
 */
exports.getChapterContent = onCall(async (request) => {
  const uid = request.auth?.uid || null;
  const {storyId, chapterId} = request.data || {};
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

  if (story.isOriginal === true && !isAuthorOrCoauthor(story, uid)) {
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
      const userDoc = await db.collection("users").doc(uid).get();
      const userData = userDoc.data() || {};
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

  const resolvedContent = privateDoc.exists ?
    privateDoc.data()?.content :
    chapter.content;
  return {
    title: chapter.title || "",
    content: resolvedContent ?? "",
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
            {merge: true},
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
  const {receiverId, storyId, chapterId} = request.data || {};
  if (typeof receiverId !== "string" || !receiverId ||
      receiverId === senderId ||
      typeof storyId !== "string" || !storyId ||
      typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError("invalid-argument", "Hediye bilgileri geçersiz.");
  }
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
    const authorId = story.authorId;
    const price = Number.isInteger(story.customChapterPrice) ?
      story.customChapterPrice : 5;
    if (story.isOriginal !== true || typeof authorId !== "string" ||
        !authorId || price < 1 || price > 100000) {
      throw new HttpsError(
          "failed-precondition",
          "Bu bölüm hediye edilemiyor.",
      );
    }
    const receiverData = receiverDoc.data();
    const unlockKey = `${storyId}_${chapterId}`;
    if (receiverData.unlockedChapters?.[unlockKey] != null) {
      return {success: false, error: "ALREADY_OWNED"};
    }
    const senderData = senderDoc.data();
    const coins = Number.isInteger(senderData.codexCoins) ?
      senderData.codexCoins : 0;
    if (coins < price) return {success: false, error: "INSUFFICIENT_FUNDS"};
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

    const netAuthorCoins = Math.round(price * AUTHOR_REVENUE_SHARE);

    transaction.update(senderRef, {
      "codexCoins": admin.firestore.FieldValue.increment(-price),
      "stats.gifts_sent": admin.firestore.FieldValue.increment(1),
    });
    transaction.update(receiverRef, {
      [`unlockedChapters.${unlockKey}`]: {
        unlockedAt: admin.firestore.FieldValue.serverTimestamp(),
        giftedBy: senderId,
        giftedByName: senderData.name || senderData.username || "Bir Okur",
      },
    });
    if (authorId !== senderId) {
      transaction.update(authorRef, {
        "stats.earnedCoins":
          admin.firestore.FieldValue.increment(netAuthorCoins),
      });
    }
    transaction.set(giftRef, {
      senderId: senderId,
      senderName: senderData.name || senderData.username || "Bir Okur",
      receiverId: receiverId,
      storyId: storyId,
      chapterId: chapterId,
      chapterTitle: chapterDoc.data().title || "Bölüm",
      storyTitle: story.title || story.name || "Hikaye",
      price: price,
      netAmount: netAuthorCoins,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    return {success: true, price: price};
  });
});

exports.sendTip = onCall(async (request) => {
  const readerId = verifyUser(request);
  const {authorId, amount, storyTitle, chapterTitle} = request.data || {};
  if (typeof authorId !== "string" || !authorId || authorId === readerId ||
      !Number.isInteger(amount) || amount < 1 || amount > 10000) {
    throw new HttpsError(
        "invalid-argument",
        "Bahşiş tutarı veya yazar geçersiz.",
    );
  }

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
    const currentCoins = Number.isInteger(userData.codexCoins) ?
      userData.codexCoins : 0;

    if (currentCoins < amount) {
      return {
        success: false,
        error: "INSUFFICIENT_FUNDS",
        message: "Yetersiz bakiye.",
      };
    }

    const netAuthorCoins = Math.round(amount * AUTHOR_REVENUE_SHARE);

    transaction.update(userRef, {
      codexCoins: admin.firestore.FieldValue.increment(-amount),
    });

    transaction.update(authorRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(netAuthorCoins),
    });

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: readerId,
      readerId: readerId,
      readerName: userData.name || "Okuyucu",
      authorId: authorId,
      storyTitle: storyTitle || "Genel",
      chapterTitle: chapterTitle || "Bahşiş",
      amount: amount,
      netAmount: netAuthorCoins,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      type: "tip",
    });

    return {success: true};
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
]);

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
  data = {},
  badgeCount = 1,
  channelId = "high_importance_channel",
  queueOnTransientFailure = true,
}) {
  if (!Array.isArray(tokens) || tokens.length === 0) {
    return {sent: 0, noToken: true, invalidTokens: [], transientTokens: []};
  }

  const sanitizedData = {click_action: "FLUTTER_NOTIFICATION_CLICK"};
  for (const [k, v] of Object.entries(data)) {
    sanitizedData[k] = String(v == null ? "" : v);
  }

  const androidNotification = {
    sound: "default",
    channelId: channelId || "high_importance_channel",
  };
  if (typeof badgeCount === "number" && Number.isFinite(badgeCount)) {
    androidNotification.notificationCount = Math.max(0, Math.round(badgeCount));
  }

  const permanentBadTokens = [];
  const transientTokens = [];
  let sentCount = 0;

  const dispatchChunk = async (tokenChunk) => {
    const resp = await admin.messaging().sendEachForMulticast({
      tokens: tokenChunk,
      notification: {title, body},
      data: sanitizedData,
      apns: {
        headers: {
          "apns-push-type": "alert",
          "apns-priority": "10",
          "apns-expiration": String(Math.floor(Date.now() / 1000) + 86400),
        },
        payload: {
          aps: {
            alert: {title, body},
            badge: typeof badgeCount === "number" ? Math.max(0, badgeCount) : 1,
            sound: "default",
            "mutable-content": 1,
          },
        },
      },
      android: {
        priority: "high",
        ttl: 86400 * 1000,
        notification: androidNotification,
      },
    });

    const chunkTransient = [];
    resp.responses.forEach((item, idx) => {
      if (item.success) {
        sentCount++;
      } else {
        const errCode = item.error?.code || "";
        const failedToken = tokenChunk[idx];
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
        const body = String(notificationData.body || "Yeni bir etkileşim var.");
        const channelId = type === "chat" ?
          "chat_messages_channel" :
          "high_importance_channel";

        if (tokens.length === 0) {
          await event.data.ref.update({
            deliveryStatus: "no_token",
            needsUnreadIncrement: admin.firestore.FieldValue.delete(),
          }).catch(() => {});
          return {success: false, reason: "no_token"};
        }

        const result = await sendMulticastToTokens({
          userId,
          tokens,
          legacySingleToken: userData.fcmToken,
          title,
          body,
          badgeCount: currentBadgeCount,
          channelId,
          data: {
            type,
            relatedId,
            storyId: resolvedStoryId,
            chatId: resolvedChatId,
            chapterId: String(notificationData.chapterId || ""),
            storyTitle: String(notificationData.storyTitle || ""),
            userId: String(notificationData.senderId || ""),
            senderId: String(notificationData.senderId || ""),
            senderImg: String(notificationData.senderImg || ""),
          },
        });

        await event.data.ref.update({
          deliveryStatus: result.sent > 0 ?
            "delivered" :
            (result.transientTokens.length > 0 ? "retrying" : "failed"),
          deliveredDevices: result.sent,
          needsUnreadIncrement: admin.firestore.FieldValue.delete(),
        }).catch(() => {});

        return {success: result.sent > 0, ...result};
      } catch (error) {
        console.error(`Bildirim gönderme hatası (${userId}):`, error);
        return {error: error.message || String(error)};
      }
    },
);

/**
 * Retries transient FCM failures with exponential backoff (up to 3 attempts).
 */
exports.retryFailedNotifications = onSchedule(
    "every 10 minutes",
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
          await doc.ref.update({status: "dropped"});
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

      const {chatId, messageId} = event.params;
      const notifRef = db.collection("users").doc(receiverId)
          .collection("notifications").doc(`chat_msg_${messageId}`);

      try {
        const senderDoc = await db.collection("users").doc(senderId).get();
        const senderData = senderDoc.data() || {};
        const senderName = String(senderData.name || "Yeni Mesaj");
        const senderImg = String(senderData.profilePic || "");
        const type = String(msg.type || "text");
        const body = type === "image" ?
          "📸 Fotoğraf gönderdi" :
          (type === "teaser" ? "Sana bir hikaye gönderdi." :
            String(msg.content || "Yeni mesaj"));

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
        }).catch(() => {});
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

      const {storyId, commentId} = event.params;
      const commenterId = String(comment.userId || "");
      if (!commenterId) return null;

      try {
        const storyDoc = await db.collection("stories").doc(storyId).get();
        if (!storyDoc.exists) return null;
        const story = storyDoc.data() || {};
        const authorId = String(story.authorId || "");
        if (!authorId || authorId === commenterId) return null;

        const commenterName = String(comment.userName || "Bir okur");
        const text = String(comment.text || "").trim();
        const notifRef = db.collection("users").doc(authorId)
            .collection("notifications").doc(`story_comment_${commentId}`);

        await notifRef.create({
          senderId: commenterId,
          title: "Yeni Yorum 💬",
          body: `${commenterName}: ${text}`,
          type: "comment",
          senderName: commenterName,
          senderImg: String(comment.userPic || ""),
          relatedId: storyId,
          storyId,
          storyTitle: String(story.title || ""),
          chapterId: String(comment.chapterId || ""),
          isRead: false,
          needsUnreadIncrement: true,
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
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

  const commitBatchForDocs = async (userDocs) => {
    const batch = db.batch();
    let opsCount = 0;

    for (const userDoc of userDocs) {
      const data = userDoc.data() || {};
      const userLang = (data.deviceLanguage || data.language || defaultLanguage)
          .toString()
          .toLowerCase()
          .trim();

      const resolvedTitle = titles && typeof titles === "object" ?
        (titles[userLang] || titles[defaultLanguage] ||
         Object.values(titles)[0] || "Codex") :
        (title || "Codex");
      const resolvedBody = messages && typeof messages === "object" ?
        (messages[userLang] || messages[defaultLanguage] ||
         Object.values(messages)[0] || "") :
        (message || "");

      if (!String(resolvedBody).trim()) continue;

      const notifRef = userDoc.ref.collection("notifications").doc();
      batch.set(notifRef, {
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
    return {success: true, sent: totalSent};
  }

  let lastDoc = null;
  let hasMore = true;
  while (hasMore) {
    let q = db.collection("users")
        .select("deviceLanguage", "language");
    if (typeof language === "string" && language.trim()) {
      q = q.where("deviceLanguage", "==", language.trim().toLowerCase());
    }
    q = q.orderBy(admin.firestore.FieldPath.documentId()).limit(200);
    if (lastDoc) q = q.startAfter(lastDoc);

    const snap = await q.get();
    if (snap.empty) break;

    await commitBatchForDocs(snap.docs);
    lastDoc = snap.docs[snap.docs.length - 1];
    hasMore = snap.docs.length === 200;
  }

  return {success: true, sent: totalSent};
});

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
}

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
  const hasAudio = (data.podcast && data.podcast.isEnabled === true) ||
    data.storyFormat === "audio";
  const isDuet = Array.isArray(data.coAuthorIds) && data.coAuthorIds.length > 0;
  return {
    _id: doc.id,
    title: data.title || "",
    authorId: data.authorId || "",
    authorName: data.authorName || "",
    coverUrl: data.coverUrl || data.img || "",
    categories: Array.isArray(data.categories) ? data.categories : [],
    tags: Array.isArray(data.tags) ? data.tags : [],
    language: data.language || "tr",
    storyFormat: data.storyFormat || (hasAudio ? "audio" : "text"),
    hasAudio,
    isDuet,
    isOriginal: data.isOriginal === true,
    isCompleted: data.isCompleted === true,
    isMature: data.isMature === true,
    chapterCount: Number(stats.chapters || 0),
    totalWords: Number(stats.totalWords || 0),
    rating: Number(data.rating || 0),
    stats,
    summary: data.summary || "",
    publishedDate: data.publishedDate ? data.publishedDate.toMillis() : null,
    updatedAt: data.updatedAt ? data.updatedAt.toMillis() : null,
    lastChapterAt: data.lastChapterAt ? data.lastChapterAt.toMillis() : null,
    createdAt: data.createdAt ? data.createdAt.toMillis() : null,
  };
}

/**
 * Computes time-decayed engagement & efficiency score for server-side discovery lists.
 * @param {object} item Serialized feed story.
 * @return {number} Computed discovery score.
 */
function computeDiscoveryScore(item) {
  const s = item.stats || {};
  const views = Number(s.views || 0);
  const likes = Number(s.likes || 0);
  const comments = Number(s.comments || 0);
  const libraryAdds = Number(s.libraryAdds || s.bookmarks || 0);
  const ratingCount = Number(s.ratingCount || 0);
  const ratingSum = Number(s.ratingSum || 0);
  const avgRating = ratingCount > 0 ? ratingSum / ratingCount : Number(item.rating || 0);

  const efficiencyRatio = views > 0 ?
    Math.min(0.45, (likes + comments * 1.5 + libraryAdds * 1.2) / views) :
    0;
  const engagement =
    18 +
    Math.log(Math.max(0, views) + 1) * 6.5 +
    likes * 4.5 +
    comments * 6.0 +
    libraryAdds * 5.0 +
    avgRating * 6.0 +
    efficiencyRatio * 80;

  const ts = item.lastChapterAt ||
    item.updatedAt ||
    item.publishedDate ||
    item.createdAt ||
    Date.now();
  const hoursOld = Math.max(0, (Date.now() - ts) / 3600000);
  const decay = Math.pow(hoursOld / 24 + 2.5, -1.05);
  return engagement * decay;
}

/**
 * Builds pre-aggregated category counts and per-language home feed documents.
 * @return {Promise<object>} Aggregation summary.
 */
async function buildDiscoveryAggregations() {
  const publishedSnap = await db.collection("stories")
      .where("isPublished", "==", true)
      .select(
          "title",
          "authorId",
          "authorName",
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

  const categoryCounts = {};
  const byLang = {};
  const allStories = [];

  for (const doc of publishedSnap.docs) {
    const item = serializeFeedStory(doc);
    item._score = computeDiscoveryScore(item);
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
  }, {merge: true});

  const stripInternalScore = (items) =>
    items.map(({_score, ...rest}) => rest);

  const buildFeedSections = (list) => {
    const popular = [...list]
        .sort((a, b) => ((b.stats?.views || 0) + b._score * 3) -
          ((a.stats?.views || 0) + a._score * 3))
        .slice(0, 15);
    const liked = [...list]
        .sort((a, b) => (b.stats?.likes || 0) - (a.stats?.likes || 0))
        .slice(0, 15);
    const trendingNow = [...list]
        .sort((a, b) => b._score - a._score)
        .slice(0, 15);
    const latest = [...list]
        .sort((a, b) => (b.lastChapterAt || b.createdAt || b.publishedDate || 0) -
          (a.lastChapterAt || a.createdAt || a.publishedDate || 0))
        .slice(0, 15);
    const originals = list
        .filter((s) => s.isOriginal === true)
        .sort((a, b) => b._score - a._score)
        .slice(0, 15);
    const completed = list
        .filter((s) => s.isCompleted === true)
        .sort((a, b) => b._score - a._score)
        .slice(0, 15);
    const hiddenGems = list
        .filter((s) => (s.stats?.views || 0) < 2500)
        .sort((a, b) => b._score - a._score)
        .slice(0, 15);
    const shortReads = list
        .filter((s) => (s.totalWords > 0 && s.totalWords < 7000) ||
          (s.chapterCount > 0 && s.chapterCount <= 8))
        .sort((a, b) => b._score - a._score)
        .slice(0, 15);
    return {
      popular: stripInternalScore(popular),
      liked: stripInternalScore(liked),
      trendingNow: stripInternalScore(trendingNow),
      latest: stripInternalScore(latest),
      originals: stripInternalScore(originals),
      completed: stripInternalScore(completed),
      hiddenGems: stripInternalScore(hiddenGems),
      shortReads: stripInternalScore(shortReads),
    };
  };

  const languages = Object.keys(byLang);
  let batch = db.batch();
  let writeOps = 0;

  for (const lang of languages) {
    const source = byLang[lang].length >= 5 ? byLang[lang] : allStories;
    const sections = buildFeedSections(source);
    batch.set(db.collection("app_config").doc(`home_feed_${lang}`), {
      language: lang,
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
  };
}

exports.rebuildDiscoveryFeeds = onSchedule("every 30 minutes", async () => {
  await buildDiscoveryAggregations();
});

exports.rebuildDiscoveryFeedsNow = onCall(async (request) => {
  await requireAdmin(request);
  return buildDiscoveryAggregations();
});

// ==========================================
// 4. AGORA TOKEN GENERATION (Lazy-loaded module)
// ==========================================

exports.generateAgoraToken = onCall(async (request) => {
  const userId = verifyUser(request);
  const {RtcTokenBuilder, RtcRole} = require("agora-access-token");
  const appId = process.env.AGORA_APP_ID;
  const appCertificate = process.env.AGORA_APP_CERTIFICATE;

  if (!appId || !appCertificate || appId === "YOUR_APP_ID" ||
      appCertificate === "YOUR_APP_CERTIFICATE") {
    throw new HttpsError(
        "failed-precondition",
        "Agora ses servisi sunucu üzerinde yapılandırılmamış.",
    );
  }

  const {channelId, roomId} = request.data || {};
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
    return {token: token};
  } catch (err) {
    console.error(err);
    throw new HttpsError("internal", "Token generation failed");
  }
});

// ==========================================
// 5. COIN PACKAGES SETUP
// ==========================================

exports.setupCoinPackages = onCall(async (request) => {
  await requireAdmin(request);

  const packages = [
    {
      id: "coin_50",
      amount: 50,
      price: 49,
      priceUSD: 0.99,
      productId: "coin_50",
      name: "50 Codex Coin",
      description: "50 adet Codex Coin",
      type: "consumable",
      isActive: true,
      order: 1,
    },
    {
      id: "coin_100",
      amount: 100,
      price: 89,
      priceUSD: 1.79,
      productId: "coin_100",
      name: "100 Codex Coin",
      description: "100 adet Codex Coin",
      type: "consumable",
      isActive: true,
      order: 2,
    },
    {
      id: "coin_500",
      amount: 500,
      price: 399,
      priceUSD: 7.99,
      productId: "coin_500",
      name: "500 Codex Coin",
      description: "500 adet Codex Coin",
      type: "consumable",
      isActive: true,
      order: 3,
    },
    {
      id: "coin_1000",
      amount: 1000,
      price: 659,
      priceUSD: 14.99,
      productId: "coin_1000",
      name: "1000 Codex Coin",
      description: "1000 adet Codex Coin",
      type: "consumable",
      isActive: true,
      order: 4,
    },
    {
      id: "codex_premium_monthly",
      amount: 45,
      price: 149,
      priceUSD: 7.90,
      productId: "codex_premium_monthly",
      name: "Codex Premium",
      description: "Reklamsız deneyim + Aylık 45 Codex Coin",
      type: "subscription",
      features: [
        "Reklamsız deneyim",
        "Her ay 45 Codex Coin",
        "Özel premium rozeti",
      ],
      billingPeriod: "monthly",
      isActive: true,
      order: 0,
    },
  ];

  const results = [];

  for (const pkg of packages) {
    const docId = pkg.id;
    delete pkg.id;

    await db.collection("coin_packages").doc(docId).set(pkg, {merge: true});
    results.push(docId);
  }

  return {success: true, addedPackages: results};
});
