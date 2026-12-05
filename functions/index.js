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
      readerName: String(
          readerData.name || readerData.username || readerData.displayName || "Bir Okur",
      ).trim(),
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

    const resolvedStoryTitle = typeof storyTitle === "string" && storyTitle.trim() ?
      storyTitle.trim() :
      String(storyData.title || storyData.name || "Hikaye");
    const readerDisplayName = String(
        userData.name || userData.username || "Bir Okur",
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
  const uid = verifyUser(request);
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
  "patron",
  "tip",
  "purchase",
  "full_purchase",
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
      await bucket.file(objectPath).delete({ignoreNotFound: true});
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
  senderName = "Bir Okur",
  senderImg = "",
  type = "info",
  title,
  body,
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
    await db
        .collection("users")
        .doc(targetUserId)
        .collection("notifications")
        .doc(docId)
        .create({
          senderId: String(senderId || "system"),
          senderName: String(senderName || "Bir Okur"),
          senderImg: String(senderImg || ""),
          type: String(type || "info"),
          title: String(title || "Yeni Bildirim"),
          body: String(body || ""),
          relatedId: String(relatedId || storyId || postId || ""),
          ...(storyId ? {storyId: String(storyId)} : {}),
          ...(storyTitle ? {storyTitle: String(storyTitle)} : {}),
          ...(chapterId ? {chapterId: String(chapterId)} : {}),
          ...(chapterTitle ? {chapterTitle: String(chapterTitle)} : {}),
          ...(postId ? {postId: String(postId)} : {}),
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
        docId: `${docIdPrefix}_mention_${targetDoc.id}`,
        senderId,
        senderName,
        senderImg,
        type: "mention",
        title: "Bahsedildin",
        body: `${senderName} senden bahsetti: ${snippet}`,
        relatedId,
        storyId,
        chapterId,
        extra: {mentionContext},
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
      const {storyId, chapterId, commentId} = event.params;
      const commenterId = String(comment.userId || "");
      if (!commenterId) return null;

      try {
        const storyDoc = await db.collection("stories").doc(storyId).get();
        if (!storyDoc.exists) return null;
        const story = storyDoc.data() || {};
        const authorId = String(story.authorId || "");
        const commenterName = String(comment.userName || "Bir Okur");
        const commenterPic = String(comment.userPic || "");
        const text = String(comment.text || "").trim();
        const isInline = comment.paragraphIndex !== undefined &&
          comment.paragraphIndex !== null;

        if (authorId && authorId !== commenterId) {
          await createIdempotentNotification({
            targetUserId: authorId,
            docId: `chapter_comment_${commentId}`,
            senderId: commenterId,
            senderName: commenterName,
            senderImg: commenterPic,
            type: isInline ? "inline_comment" : "comment",
            title: isInline ? "Paragrafa Yeni Yorum" : "Bölüme Yeni Yorum",
            body: `${commenterName}: ${text}`,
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
 * Guarantees notifications for inline paragraph comments (`inline_comments`).
 */
exports.onInlineCommentCreated = onDocumentCreated(
    "stories/{storyId}/chapters/{chapterId}/inline_comments/{inlineCommentId}",
    async (event) => {
      const comment = event.data?.data();
      if (!comment) return null;
      const {storyId, chapterId, inlineCommentId} = event.params;
      const commenterId = String(comment.userId || "");
      if (!commenterId) return null;

      try {
        const storyDoc = await db.collection("stories").doc(storyId).get();
        if (!storyDoc.exists) return null;
        const story = storyDoc.data() || {};
        const authorId = String(story.authorId || "");
        const commenterName = String(comment.userName || "Bir Okur");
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
            title: "Satır İçi Yorum",
            body: `${commenterName}: ${text}`,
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
      const {storyId, userId} = event.params;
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
        const likerName = String(liker.name || liker.username || "Bir Okur");
        const likerImg = String(liker.profilePic || "");
        const storyTitle = String(story.title || "Hikaye");

        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `story_like_${storyId}_${userId}`,
          senderId: userId,
          senderName: likerName,
          senderImg: likerImg,
          type: "story_like",
          title: "Hikayen Beğenildi",
          body: `${likerName}, "${storyTitle}" hikayeni beğendi.`,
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
      const {storyId, chapterId, userId} = event.params;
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
        const likerName = String(liker.name || liker.username || "Bir Okur");
        const likerImg = String(liker.profilePic || "");
        const storyTitle = String(story.title || "Hikaye");
        const chapTitle = String(chapterDoc.data()?.title || "Bölüm");

        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `chap_like_${chapterId}_${userId}`,
          senderId: userId,
          senderName: likerName,
          senderImg: likerImg,
          type: "story_like",
          title: "Bölümün Beğenildi",
          body: `${likerName}, "${storyTitle}" (${chapTitle}) bölümünü beğendi.`,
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
      const {userId, storyId} = event.params;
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
        const readerName = String(reader.name || reader.username || "Bir Okur");
        const readerImg = String(reader.profilePic || "");
        const storyTitle = String(story.title || "Hikaye");

        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `lib_add_${storyId}_${userId}`,
          senderId: userId,
          senderName: readerName,
          senderImg: readerImg,
          type: "library_add",
          title: "Kütüphaneye Eklendi",
          body: `${readerName}, "${storyTitle}" hikayeni kütüphanesine ekledi.`,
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
      const {userId, followerId} = event.params;
      if (!userId || !followerId || userId === followerId) return null;
      try {
        const followerDoc = await db.collection("users").doc(followerId).get();
        const fData = followerDoc.data() || {};
        const followerName = String(fData.name || fData.username || "Bir Okur");
        const followerImg = String(fData.profilePic || "");

        await createIdempotentNotification({
          targetUserId: userId,
          docId: `follow_${userId}_${followerId}`,
          senderId: followerId,
          senderName: followerName,
          senderImg: followerImg,
          type: "follow",
          title: `${followerName} seni takip etmeye başladı`,
          body: `${followerName} seni takip etmeye başladı.`,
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
      const {postId, commentId} = event.params;
      const authorId = String(comment.authorId || comment.userId || "");
      if (!authorId) return null;

      try {
        const postDoc = await db.collection("discussions").doc(postId).get();
        if (!postDoc.exists) return null;
        const post = postDoc.data() || {};
        const postOwnerId = String(post.authorId || "");
        const senderName = String(comment.authorName || comment.userName || "Bir Okur");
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
            title: "Tartışmana Yeni Yorum",
            body: `${senderName}: ${content}`,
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
      const {postId, commentId, replyId} = event.params;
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
        const senderName = String(reply.authorName || reply.userName || "Bir Okur");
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
            title: "Yorumuna Yanıt Geldi",
            body: `${senderName}: ${content}`,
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
      const {postId} = event.params;
      const beforeLikes = new Set(Array.isArray(before.likes) ? before.likes : []);
      const afterLikes = Array.isArray(after.likes) ? after.likes : [];
      const newLikers = afterLikes.filter((uid) => typeof uid === "string" && !beforeLikes.has(uid));
      if (newLikers.length === 0) return null;

      const authorId = String(after.authorId || "");
      if (!authorId) return null;

      for (const likerId of newLikers.slice(0, 5)) {
        if (likerId === authorId) continue;
        const likerDoc = await db.collection("users").doc(likerId).get().catch(() => null);
        const liker = likerDoc?.data() || {};
        const likerName = String(liker.name || liker.username || "Bir Okur");
        const likerImg = String(liker.profilePic || "");
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `disc_like_${postId}_${likerId}`,
          senderId: likerId,
          senderName: likerName,
          senderImg: likerImg,
          type: "social_interaction",
          title: "Tartışman Beğenildi",
          body: `${likerName} tartışmanı beğendi.`,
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
      const {teaserId, userId} = event.params;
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
        const likerName = String(liker.name || liker.username || "Bir Okur");
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `teaser_like_${teaserId}_${userId}`,
          senderId: userId,
          senderName: likerName,
          senderImg: String(liker.profilePic || ""),
          type: "like",
          title: "Cody's Alıntın Beğenildi",
          body: `${likerName}, "${teaser.storyTitle || "hikaye"}" alıntını beğendi.`,
          relatedId: String(teaser.storyId || ""),
          storyId: String(teaser.storyId || ""),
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
      const {teaserId, commentId} = event.params;
      const userId = String(comment.userId || "");
      if (!userId) return null;
      try {
        const teaserDoc = await db.collection("story_teasers").doc(teaserId).get();
        if (!teaserDoc.exists) return null;
        const teaser = teaserDoc.data() || {};
        const authorId = String(teaser.authorId || "");
        if (!authorId || authorId === userId) return null;
        const userName = String(comment.userName || "Bir Okur");
        const text = String(comment.text || "").trim();
        await createIdempotentNotification({
          targetUserId: authorId,
          docId: `teaser_comment_${commentId}`,
          senderId: userId,
          senderName: userName,
          senderImg: String(comment.userPic || ""),
          type: "comment",
          title: "Cody's Alıntına Yorum",
          body: `${userName}: ${text}`,
          relatedId: String(teaser.storyId || ""),
          storyId: String(teaser.storyId || ""),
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
        const senderName = String(tx.readerName || sender.name || sender.username || "Bir Okur");
        const senderImg = String(sender.profilePic || "");
        const storyId = String(tx.storyId || "");
        const storyTitle = String(tx.storyTitle || "Hikaye");

        if (type === "tip") {
          await createIdempotentNotification({
            targetUserId: authorId,
            docId: `tx_tip_${txId}`,
            senderId: readerId,
            senderName,
            senderImg,
            type: "gift",
            title: "Yeni Bahşiş Aldın!",
            body: `${senderName} sana ${amount} Codex Coin bahşiş gönderdi (${storyTitle}).`,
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
            title: "Yeni Hikaye Destekçisi!",
            body: `${senderName}, "${storyTitle}" hikayene ${amount} Coin ile destek oldu!`,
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
            title: "Yeni Yazar Abonen Var!",
            body: `${senderName} sana aylık abone oldu.`,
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
            title: "Yeni Bölüm / Hikaye Satışı",
            body: `${senderName}, "${storyTitle}" içeriğini açtı (${amount} Coin).`,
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
      const storyTitle = String(g.storyTitle || "Hikaye");
      const chapterTitle = String(g.chapterTitle || "Bölüm");
      const senderName = String(g.senderName || "Bir Okur");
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
          title: "Sana Bölüm Hediye Edildi!",
          body: `${senderName} sana "${storyTitle} - ${chapterTitle}" bölümünü hediye etti.`,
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
  title,
  body,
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

    const results = await Promise.allSettled(
        followersSnap.docs.map(async (followerDoc) => {
          const followerId = followerDoc.id;
          if (!followerId || followerId === authorId) return false;

          const notifRef = db
              .collection("users")
              .doc(followerId)
              .collection("notifications")
              .doc(`${docIdPrefix}_${followerId}`);

          try {
            await notifRef.create({
              senderId: authorId,
              title,
              body,
              type,
              senderName,
              senderImg: String(senderImg || ""),
              relatedId: storyId,
              storyId,
              storyTitle,
              ...(chapterId ? {chapterId} : {}),
              ...(chapterTitle ? {chapterTitle} : {}),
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

        if (authorId) {
          const storyTitle = trimmedTitle || "İsimsiz";
          await fanOutFollowerNotifications({
            authorId,
            docIdPrefix: `new_story_${storyId}`,
            type: "new_story",
            title: `Yeni Hikaye: ${storyTitle}`,
            body: `${authorName} yeni bir hikaye yayınladı: ${storyTitle}`,
            senderName: authorName,
            senderImg: authorImg,
            storyId,
            storyTitle,
          });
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
        const storyTitle = String(after.title || "Hikaye");
        const authorName = String(after.authorName || "Bir Yazar");
        const authorImg = String(after.authorImage || "");
        for (const coUid of addedCoAuthors) {
          await createIdempotentNotification({
            targetUserId: coUid,
            docId: `coauthor_${storyId}_${coUid}`,
            senderId: inviterId,
            senderName: authorName,
            senderImg: authorImg,
            type: "co_author_invite",
            title: "Ortak Yazar Olarak Eklendin",
            body: `${authorName} seni "${storyTitle}" hikayesine ortak yazar olarak ekledi.`,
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
      const {storyId, chapterId} = event.params;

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
        }).catch(() => {});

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

        const storyTitle = String(story.title || "Hikaye");
        const chapterTitle = String(after.title || "Yeni Bölüm");

        await fanOutFollowerNotifications({
          authorId,
          docIdPrefix: `new_chapter_${chapterId}`,
          type: "new_chapter",
          title: `${storyTitle} - Yeni Bölüm!`,
          body: `${chapterTitle} yayında! Hemen okumaya başla.`,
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

  await paginateAndRun(
      db.collection("story_teasers").where("authorId", "==", userId).select(),
      async (docs) => {
        for (const tDoc of docs) {
          await db.recursiveDelete(tDoc.ref);
        }
      },
  );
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
            await featuredDoc.ref.update(fUpdates).catch(() => {});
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
          }).catch(() => {});
        }

        await Promise.all([
          deleteStorageUrlIfOwned(story.coverUrl),
          deleteStorageUrlIfOwned(story.worldMapUrl),
        ]);

        await buildDiscoveryAggregations().catch(() => {});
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
      const {storyId, chapterId} = event.params;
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
        }).catch(() => {});

        await paginateQueryBatch(
            db.collectionGroup("notifications").where("storyId", "==", storyId).select("chapterId"),
            async (docs) => {
              const toDelete = docs.filter((d) => d.data()?.chapterId === chapterId);
              if (toDelete.length === 0) return;
              const batch = db.batch();
              for (const d of toDelete) batch.delete(d.ref);
              await batch.commit();
            },
        ).catch(() => {});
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
      const {storyId, commentId} = event.params;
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
                .delete().catch(() => {});
          }
          const cur = Number(s.stats?.comments || 0);
          if (cur > 0) {
            await storyRef.update({"stats.comments": admin.firestore.FieldValue.increment(-1)}).catch(() => {});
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
      const {storyId, chapterId, commentId} = event.params;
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
                .delete().catch(() => {});
          }
          const chapRef = storyRef.collection("chapters").doc(chapterId);
          const chapDoc = await chapRef.get();
          if (chapDoc.exists && Number(chapDoc.data()?.comments || 0) > 0) {
            await chapRef.update({comments: admin.firestore.FieldValue.increment(-1)}).catch(() => {});
          }
          if (Number(s.stats?.comments || 0) > 0) {
            await storyRef.update({"stats.comments": admin.firestore.FieldValue.increment(-1)}).catch(() => {});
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
      const {storyId, inlineCommentId} = event.params;
      try {
        const storyDoc = await db.collection("stories").doc(storyId).get();
        const authorId = String(storyDoc.data()?.authorId || "");
        if (authorId) {
          await db.collection("users").doc(authorId)
              .collection("notifications").doc(`inline_comment_${inlineCommentId}`)
              .delete().catch(() => {});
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
      const {postId} = event.params;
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
      const {postId, commentId} = event.params;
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
                .delete().catch(() => {});
          }
          if (Number(post.commentCount || 0) > 0) {
            await postRef.update({commentCount: admin.firestore.FieldValue.increment(-1)}).catch(() => {});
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
      const {teaserId} = event.params;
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
      const {teaserId, commentId} = event.params;
      try {
        const teaserDoc = await db.collection("story_teasers").doc(teaserId).get();
        const authorId = String(teaserDoc.data()?.authorId || "");
        if (authorId) {
          await db.collection("users").doc(authorId)
              .collection("notifications").doc(`teaser_comment_${commentId}`)
              .delete().catch(() => {});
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
      if (!picChanged && !nameChanged && !usernameChanged) return null;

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

        await commitUpdates(
            db.collection("stories").where("authorId", "==", userId).select(),
            () => {
              touchedStories = true;
              return {
                ...(picChanged ? {authorImage: newPic} : {}),
                ...(nameChanged ? {authorName: newName} : {}),
                ...(usernameChanged ? {authorUsername: newSlug} : {}),
              };
            },
        );

        await commitUpdates(
            db.collection("discussions").where("authorId", "==", userId).select(),
            () => ({
              ...(picChanged ? {authorImage: newPic, authorPic: newPic} : {}),
              ...(nameChanged ? {authorName: newName} : {}),
            }),
        );

        await commitUpdates(
            db.collection("story_teasers").where("authorId", "==", userId).select(),
            () => ({
              ...(picChanged ? {authorPic: newPic, authorImage: newPic} : {}),
              ...(nameChanged ? {authorName: newName} : {}),
            }),
        );

        await commitUpdates(
            db.collection("reading_lists").where("creatorId", "==", userId).select(),
            () => ({
              ...(picChanged ? {creatorImage: newPic} : {}),
              ...(nameChanged ? {creatorName: newName} : {}),
            }),
        );

        await commitUpdates(
            db.collection("book_clubs").where("creatorId", "==", userId).select(),
            () => ({
              ...(picChanged ? {creatorImage: newPic} : {}),
              ...(nameChanged ? {creatorName: newName} : {}),
            }),
        );

        await commitUpdates(
            db.collection("chats").where("participants", "array-contains", userId).select(),
            () => ({
              ...(picChanged ? {[`participantMeta.${userId}.profilePic`]: newPic} : {}),
              ...(nameChanged ? {[`participantMeta.${userId}.name`]: newName} : {}),
            }),
        ).catch(() => {});

        await commitUpdates(
            db.collectionGroup("comments").where("userId", "==", userId).select(),
            () => ({
              ...(picChanged ? {userPic: newPic} : {}),
              ...(nameChanged ? {userName: newName} : {}),
            }),
        ).catch((err) => console.warn("Comment userId sync skipped:", err?.message || err));

        await commitUpdates(
            db.collectionGroup("comments").where("authorId", "==", userId).select(),
            () => ({
              ...(picChanged ? {authorImage: newPic} : {}),
              ...(nameChanged ? {authorName: newName} : {}),
            }),
        ).catch((err) => console.warn("Comment authorId sync skipped:", err?.message || err));

        await commitUpdates(
            db.collectionGroup("notifications").where("senderId", "==", userId).select(),
            () => ({
              ...(picChanged ? {senderImg: newPic} : {}),
              ...(nameChanged ? {senderName: newName} : {}),
            }),
        ).catch((err) => console.warn("Notification sender sync skipped:", err?.message || err));

        if (touchedStories) {
          await buildDiscoveryAggregations().catch(() => {});
        }
      } catch (err) {
        console.error(`onUserProfileUpdated error (${userId}):`, err);
      }
      return null;
    },
);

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
    authorUsername: String(data.authorUsername || "")
        .trim()
        .replace(/^@+/, "")
        .toLowerCase(),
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
          "authorUsername",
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

  // Backfill authorUsername onto any published story docs missing it so unauthenticated
  // /story/<id> SSR requests can permanently redirect to /story/<username>/<id>.
  const missingUsernameDocs = publishedSnap.docs.filter((d) => {
    const u = String(d.data().authorUsername || "").trim();
    return !u && typeof d.data().authorId === "string" && d.data().authorId.trim();
  });
  const backfilledUsernames = new Map();
  if (missingUsernameDocs.length > 0) {
    const uniqueAuthorIds = Array.from(
        new Set(missingUsernameDocs.map((d) => String(d.data().authorId).trim())),
    );
    const authorRefs = uniqueAuthorIds.map((uid) => db.collection("users").doc(uid));
    const authorSnaps = authorRefs.length > 0 ? await db.getAll(...authorRefs) : [];
    const authorSlugMap = new Map();
    for (const snap of authorSnaps) {
      if (!snap.exists) continue;
      const raw = String(snap.data()?.username || "")
          .trim()
          .replace(/^@+/, "")
          .replace(/[^a-zA-Z0-9._-]/g, "");
      if (raw) authorSlugMap.set(snap.id, raw);
    }

    let backfillBatch = db.batch();
    let backfillOps = 0;
    for (const storyDoc of missingUsernameDocs) {
      const aid = String(storyDoc.data().authorId || "").trim();
      const slug = authorSlugMap.get(aid);
      if (!slug) continue;
      backfilledUsernames.set(storyDoc.id, slug);
      backfillBatch.update(storyDoc.ref, {authorUsername: slug});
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
    if (!item.authorUsername && backfilledUsernames.has(doc.id)) {
      item.authorUsername = backfilledUsernames.get(doc.id);
    }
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

/**
 * Verified writer payout request handler (identity, IBAN checksum, balance & pending check).
 */
exports.requestWithdrawal = onCall(async (request) => {
  const uid = verifyUser(request);
  const token = request.auth?.token || {};
  const provider = token.firebase?.sign_in_provider;
  if (provider === "password" && token.email_verified !== true) {
    throw new HttpsError(
        "failed-precondition",
        "Para çekme talebi için önce e-posta adresinizi doğrulamanız gerekir.",
    );
  }

  const data = request.data || {};
  const fullName = String(data.fullName || "").trim();
  const paymentInfo = String(data.paymentInfo || data.iban || "").trim();
  const rawCurrency = String(data.currency || "TL").trim().toUpperCase();
  const isTL = rawCurrency === "TL" || rawCurrency === "TRY" || rawCurrency === "₺";
  const amount = Number(data.amount || 0);

  if (fullName.length < 4 || fullName.split(/\s+/).filter(Boolean).length < 2) {
    throw new HttpsError(
        "invalid-argument",
        "Hesap sahibinin geçerli Ad ve Soyad bilgisini girin.",
    );
  }

  const normalizedPayment = isTL
    ? paymentInfo.replace(/\s+/g, "").toUpperCase()
    : paymentInfo;

  if (isTL) {
    if (!isValidTurkishIban(normalizedPayment)) {
      throw new HttpsError(
          "invalid-argument",
          "Geçersiz TR IBAN numarası. TR ile başlayan 26 haneli geçerli bir IBAN girin.",
      );
    }
  } else if (normalizedPayment.length < 6) {
    throw new HttpsError(
        "invalid-argument",
        "Geçerli bir SWIFT/PayPal/hesap bilgisi girin.",
    );
  }

  const minLimit = isTL ? 200.0 : 25.0;
  if (!Number.isFinite(amount) || amount < minLimit) {
    throw new HttpsError(
        "invalid-argument",
        `Minimum çekim tutarı ${minLimit} ${isTL ? "TL" : "USD"}'dir.`,
    );
  }

  const usdRate = 34.0;
  const userRef = db.collection("users").doc(uid);
  const pendingSnap = await db.collection("withdrawal_requests")
      .where("userId", "==", uid)
      .where("status", "==", "pending")
      .get();

  let pendingAmountTL = 0;
  for (const docSnap of pendingSnap.docs) {
    const pData = docSnap.data() || {};
    const pAmt = Number(pData.amount || 0);
    const pCur = String(pData.currency || "TL").toUpperCase();
    const pIsTL = pCur === "TL" || pCur === "TRY" || pCur === "₺";
    pendingAmountTL += pIsTL ? pAmt : pAmt * usdRate;
  }

  return db.runTransaction(async (tx) => {
    const userDoc = await tx.get(userRef);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı hesabı bulunamadı.");
    }
    const uData = userDoc.data() || {};
    const stats = uData.stats || {};
    const earnedCoins = Number(stats.earnedCoins || 0);
    const subNetTL = Number(stats.subscriptionRevenue || 0);

    // Match Mobile WalletScreen calculation: 1 Coin = 3 TL gross, %20 gift/sale deduction
    const coinNetTL = earnedCoins * 3.0 * (1 - 0.20);
    const totalNetTL = coinNetTL + subNetTL;
    const availableTL = Math.max(0, totalNetTL - pendingAmountTL);
    const requestedTL = isTL ? amount : amount * usdRate;

    if (requestedTL > availableTL + 0.01) {
      return {
        success: false,
        error: "INSUFFICIENT_BALANCE",
        available: isTL ? availableTL : availableTL / usdRate,
      };
    }

    const reqRef = db.collection("withdrawal_requests").doc();
    tx.set(reqRef, {
      userId: uid,
      fullName,
      paymentInfo: normalizedPayment,
      iban: normalizedPayment,
      amount: Math.round(amount * 100) / 100,
      currency: isTL ? "TL" : "USD",
      verifiedIban: isTL ? true : false,
      emailVerified: token.email_verified === true,
      totalNetTLAtRequest: Math.round(totalNetTL * 100) / 100,
      pendingTLAtRequest: Math.round(pendingAmountTL * 100) / 100,
      status: "pending",
      requestedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      requestId: reqRef.id,
      availableRemaining: Math.max(
          0,
          (availableTL - requestedTL) / (isTL ? 1 : usdRate),
      ),
    };
  });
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
  } catch (_) {}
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
      headers: {"User-Agent": "CodexSeoRenderer/1.0"},
    });
    if (resp.ok) {
      const html = await resp.text();
      if (html && html.includes("<head>") && html.includes("flutter_bootstrap.js")) {
        cachedSpaShell = {html, fetchedAt: now, host: safeHost};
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
      {loc: `${SEO_SITE_BASE_URL}/`, changefreq: "daily", priority: "1.0"},
      {loc: `${SEO_SITE_BASE_URL}/explore`, changefreq: "daily", priority: "0.9"},
      {loc: `${SEO_SITE_BASE_URL}/discussions`, changefreq: "hourly", priority: "0.9"},
      {loc: `${SEO_SITE_BASE_URL}/leaderboard`, changefreq: "daily", priority: "0.7"},
      {loc: `${SEO_SITE_BASE_URL}/codys`, changefreq: "daily", priority: "0.8"},
      {loc: `${SEO_SITE_BASE_URL}/about`, changefreq: "monthly", priority: "0.5"},
      {loc: `${SEO_SITE_BASE_URL}/rules`, changefreq: "monthly", priority: "0.4"},
      {loc: `${SEO_SITE_BASE_URL}/privacy`, changefreq: "monthly", priority: "0.4"},
      {loc: `${SEO_SITE_BASE_URL}/terms`, changefreq: "monthly", priority: "0.4"},
      {loc: `${SEO_SITE_BASE_URL}/contact`, changefreq: "monthly", priority: "0.4"},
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
          .catch(() => ({docs: []}));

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
              ...(authorId ? {"url": `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(authorId)}`} : {}),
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
          .catch(() => ({docs: []}));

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
              ...(username ? {"alternateName": `@${username}`} : {}),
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
          .catch(() => ({docs: []}));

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
              ...(authorId ? {"url": `${SEO_SITE_BASE_URL}/user/${encodeURIComponent(authorId)}`} : {}),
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
