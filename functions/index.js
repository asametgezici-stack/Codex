const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { onDocumentCreated, onDocumentDeleted } = require("firebase-functions/v2/firestore");
const { setGlobalOptions } = require("firebase-functions/v2");
const admin = require("firebase-admin");
const crypto = require("crypto");

// Uygulamayı ve ayarları başlat
if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

// Global seçenekleri ayarla (Örn: us-central1 bölgesi)
setGlobalOptions({ region: "us-central1" });

/**
 * Kullanıcıyı doğrular (v2 uyumlu)
 */
function verifyUser(request) {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "Giriş yapmalısınız.");
  }
  return request.auth.uid;
}

async function requireAdmin(request) {
  const uid = verifyUser(request);
  const token = request.auth.token || {};
  if (token.admin === true || token.role === "admin") return uid;

  const userDoc = await db.collection("users").doc(uid).get();
  const userData = userDoc.data() || {};
  if (userData.role === "admin" || userData.isAdmin === true) return uid;
  throw new HttpsError("permission-denied", "Bu işlem için yönetici yetkisi gerekir.");
}

exports.allocateJoinIndex = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);
  const counterRef = db.collection("app_config").doc("counters");
  const userCount = await db.collection("users").count().get();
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
      counterDoc.data().totalUsers : (userCount.count || 1000);
    const joinIndex = current + 1;
    transaction.set(counterRef, {
      totalUsers: joinIndex,
      lastUpdated: admin.firestore.FieldValue.serverTimestamp(),
    }, { merge: true });
    transaction.set(userRef, { joinIndex: joinIndex }, { merge: true });
    return { joinIndex: joinIndex };
  });
});

exports.migratePrivateProfileData = onCall(async (request) => {
  await requireAdmin(request);
  const limit = Number.isInteger(request.data?.limit) ?
    Math.min(200, Math.max(1, request.data.limit)) : 100;
  const startAfterId = typeof request.data?.startAfterId === "string" ?
    request.data.startAfterId : null;
  let query = db.collection("users")
    .orderBy(admin.firestore.FieldPath.documentId())
    .limit(limit);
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
      batch.set(userDoc.ref.collection("private").doc("account"), privateData, { merge: true });
      batch.update(userDoc.ref, publicUpdates);
      migrated++;
    }
  }
  if (migrated > 0) await batch.commit();
  return {
    migrated: migrated,
    nextStartAfterId: users.docs.length === limit ? users.docs[users.docs.length - 1].id : null,
    hasMore: users.docs.length === limit,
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
  const { storyId, chapterId, choice } = request.data || {};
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
      throw new HttpsError("already-exists", "Bu ankette zaten oy kullandınız.");
    }
    const countField = choice === "A" ? "votesA" : "votesB";
    transaction.update(pollRef, {
      [`userVotes.${uid}`]: choice,
      [countField]: admin.firestore.FieldValue.increment(1),
    });
    return { success: true };
  });
});

exports.recordReaderAnalytics = onCall(async (request) => {
  verifyUser(request);
  const { storyId, chapterId, dwellByParagraph, reachedEnd, lastActiveParagraph,
    totalParagraphs } = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
      typeof chapterId !== "string" || !chapterId ||
      !dwellByParagraph || typeof dwellByParagraph !== "object" ||
      Array.isArray(dwellByParagraph) || typeof reachedEnd !== "boolean" ||
      !Number.isInteger(totalParagraphs) || totalParagraphs < 1 || totalParagraphs > 10000 ||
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
      updates[`paragraphs.${index}.views`] = admin.firestore.FieldValue.increment(1);
      updates[`paragraphs.${index}.totalDwell`] =
        admin.firestore.FieldValue.increment(seconds);
    }
    transaction.set(heatmapRef, updates, { merge: true });
    const storyUpdates = {
      "stats.totalDwellSeconds": admin.firestore.FieldValue.increment(Math.round(totalDwell)),
    };
    if (reachedEnd) {
      storyUpdates["stats.completions"] = admin.firestore.FieldValue.increment(1);
    }
    transaction.update(storyRef, storyUpdates);
    return { success: true, recorded: true };
  });
});

// ==========================================
// 1. COIN VE SATIN ALMA FONKSİYONLARI (v2)
// ==========================================

const COIN_AMOUNTS = {
  coin_50: 50,
  coin_100: 100,
  coin_500: 500,
  coin_1000: 1000,
};

exports.buyCoins = onCall(async (request) => {
  const uid = verifyUser(request);
  const { purchaseToken, productId, platform } = request.data || {};

  if (!purchaseToken || typeof purchaseToken !== "string") {
    throw new HttpsError("invalid-argument", "Satın alma doğrulama verisi (purchaseToken) eksik.");
  }

  if (!productId || typeof productId !== "string") {
    throw new HttpsError("invalid-argument", "Ürün kimliği (productId) eksik.");
  }

  const coinAmount = COIN_AMOUNTS[productId];
  if (!coinAmount) {
    throw new HttpsError("invalid-argument", `Geçersiz ürün kimliği: ${productId}`);
  }

  // Güvenli Firestore belge ID'si oluştur (SHA-256 hash)
  const safeToken = crypto.createHash("sha256").update(purchaseToken).digest("hex");
  const purchaseRef = db.collection("purchases").doc(safeToken);
  const userRef = db.collection("users").doc(uid);

  return await db.runTransaction(async (transaction) => {
    // 1. Idempotency / Mükerrer harcama kontrolü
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
      throw new HttpsError("already-exists", "Bu makbuz başka bir kullanıcı tarafından kullanılmış.");
    }

    // 2. Kullanıcı profilini al
    const userDoc = await transaction.get(userRef);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı profili bulunamadı.");
    }

    // 3. Makbuzu kaydet (tekrar kullanılamaz)
    transaction.set(purchaseRef, {
      userId: uid,
      productId: productId,
      amount: coinAmount,
      platform: platform || "android",
      type: "coins",
      purchaseToken: purchaseToken,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    // 4. Kullanıcının jeton bakiyesini artır
    transaction.update(userRef, {
      codexCoins: admin.firestore.FieldValue.increment(coinAmount),
      "stats.totalCoinsPurchased": admin.firestore.FieldValue.increment(coinAmount),
      "stats.lastPurchaseAt": admin.firestore.FieldValue.serverTimestamp(),
    });

    // 5. İşlem kaydı (transaction log) oluştur
    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      userId: uid,
      type: "coin_purchase",
      productId: productId,
      amount: coinAmount,
      platform: platform || "android",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      coinsAdded: coinAmount,
      productId: productId,
    };
  });
});

exports.rewardAdCoin = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);

  await userRef.update({
    codexCoins: admin.firestore.FieldValue.increment(1),
    "stats.adCoinsEarned": admin.firestore.FieldValue.increment(1),
    "stats.lastAdRewardAt": admin.firestore.FieldValue.serverTimestamp(),
  });

  return { success: true, coinsAdded: 1 };
});

// ==========================================
// PREMIUM ABONELİK FONKSİYONLARI
// ==========================================

/**
 * Premium abonelik satın alma doğrulama
 * Flutter'dan çağrılır, Google Play / App Store satın almayı onaylar ve hesabı günceller
 */
exports.verifySubscription = onCall(async (request) => {
  const uid = verifyUser(request);
  const { purchaseToken, productId, platform } = request.data || {};

  if (!purchaseToken || typeof purchaseToken !== "string") {
    throw new HttpsError("invalid-argument", "Abonelik doğrulama verisi (purchaseToken) eksik.");
  }

  if (productId !== "codex_premium_monthly") {
    throw new HttpsError("invalid-argument", `Geçersiz abonelik kimliği: ${productId}`);
  }

  const safeToken = crypto.createHash("sha256").update(purchaseToken).digest("hex");
  const subRef = db.collection("subscriptions").doc(safeToken);
  const userRef = db.collection("users").doc(uid);

  // 31 günlük abonelik süresi
  const expiryDate = new Date(Date.now() + 31 * 24 * 60 * 60 * 1000);

  return await db.runTransaction(async (transaction) => {
    const userDoc = await transaction.get(userRef);
    if (!userDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı profili bulunamadı.");
    }

    // Abonelik makbuzunu kaydet
    transaction.set(subRef, {
      userId: uid,
      productId: productId,
      platform: platform || "android",
      type: "subscription",
      purchaseToken: purchaseToken,
      expiryDate: admin.firestore.Timestamp.fromDate(expiryDate),
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    }, { merge: true });

    // Kullanıcı belgesini güncelle
    transaction.update(userRef, {
      isPremium: true,
      premiumExpiryDate: admin.firestore.Timestamp.fromDate(expiryDate),
      subscriptionId: productId,
      subscriptionPlatform: platform || "android",
      lastSubscriptionCheck: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      success: true,
      isPremium: true,
      expiryDate: expiryDate.toISOString(),
    };
  });
});

/**
 * Abonelik yenileme işlemi
 * Manuel olarak veya Pub/Sub webhook ile çağrılabilir
 * Her yenilemede 45 coin ekler
 */
exports.renewSubscription = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);
  const newExpiry = new Date(Date.now() + 31 * 24 * 60 * 60 * 1000);

  await userRef.update({
    isPremium: true,
    premiumExpiryDate: admin.firestore.Timestamp.fromDate(newExpiry),
    codexCoins: admin.firestore.FieldValue.increment(45),
    lastSubscriptionRenew: admin.firestore.FieldValue.serverTimestamp(),
  });

  return { success: true, renewed: true, expiryDate: newExpiry.toISOString() };
});

/**
 * Abonelik iptal işlemi
 */
exports.cancelSubscription = onCall(async (request) => {
  const uid = verifyUser(request);
  const userRef = db.collection("users").doc(uid);

  await userRef.update({
    autoRenew: false,
    cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  return { success: true, cancelled: true };
});

exports.unlockChapter = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { storyId, chapterId } = request.data || {};
  if (typeof storyId !== "string" || !storyId ||
      typeof chapterId !== "string" || !chapterId) {
    throw new HttpsError("invalid-argument", "Hikaye ve bölüm gerekli.");
  }

  return db.runTransaction(async (transaction) => {
    const userRef = db.collection("users").doc(readerId);
    const storyRef = db.collection("stories").doc(storyId);
    const chapterRef = storyRef.collection("chapters").doc(chapterId);
    const chaptersQuery = storyRef.collection("chapters").orderBy("chapterNumber");
    const userDoc = await transaction.get(userRef);
    const storyDoc = await transaction.get(storyRef);
    const chapterDoc = await transaction.get(chapterRef);
    const chaptersSnap = await transaction.get(chaptersQuery);
    if (!userDoc.exists || !storyDoc.exists || !chapterDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı, hikaye veya bölüm bulunamadı.");
    }

    const story = storyDoc.data();
    const authorId = story.authorId;
    const authorRef = db.collection("users").doc(authorId || "__invalid__");
    const authorDoc = authorId ? await transaction.get(authorRef) : null;
    if (!authorId || !authorDoc || !authorDoc.exists || authorId === readerId) {
      throw new HttpsError("failed-precondition", "Hikaye yazarı geçersiz.");
    }
    const price = Number.isInteger(story.customChapterPrice) ? story.customChapterPrice : 5;
    if (story.isOriginal !== true || price < 1 || price > 100000) {
      throw new HttpsError("failed-precondition", "Bu bölüm ücretli olarak açılamaz.");
    }

    const chapterIndex = chaptersSnap.docs.findIndex((doc) => doc.id === chapterId);
    const freeChapters = Number.isInteger(story.freeChapters) ?
      Math.max(0, story.freeChapters) : 3;
    if (chapterIndex < 0 || chapterIndex < freeChapters) {
      throw new HttpsError("failed-precondition", "Bu bölüm ücretsiz veya geçersiz.");
    }

    const userData = userDoc.data();
    const currentCoins = Number.isInteger(userData.codexCoins) ? userData.codexCoins : 0;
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
      return { success: true, message: "Zaten açık." };
    }

    transaction.update(userRef, {
      codexCoins: admin.firestore.FieldValue.increment(-price),
      [`unlockedChapters.${unlockKey}`]: true,
    });

    transaction.update(authorRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(price),
    });

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      readerId: readerId,
      readerName: userData.name || "Okuyucu",
      authorId: authorId,
      storyTitle: story.title || story.name || "Hikaye",
      chapterTitle: chapterDoc.data().title || "Bölüm",
      amount: price,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      type: "purchase",
    });

    return { success: true };
  });
});

exports.purchaseStory = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { storyId } = request.data || {};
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
      transaction.get(storyRef.collection("chapters").orderBy("publishedDate")),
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
      return { success: true, alreadyUnlocked: true, price: 0 };
    }
    const price = Math.round(chaptersToUnlock.length * pricePerChapter * (1 - discount / 100));
    const currentCoins = Number.isInteger(userData.codexCoins) ? userData.codexCoins : 0;
    if (currentCoins < price) {
      return { success: false, error: "INSUFFICIENT_FUNDS", price: price };
    }
    const authorRef = db.collection("users").doc(authorId);
    const authorDoc = await transaction.get(authorRef);
    if (!authorDoc.exists) throw new HttpsError("not-found", "Yazar bulunamadı.");

    const userUpdates = { codexCoins: admin.firestore.FieldValue.increment(-price) };
    for (const chapter of chaptersToUnlock) {
      userUpdates[`unlockedChapters.${storyId}_${chapter.id}`] = {
        unlockedAt: admin.firestore.FieldValue.serverTimestamp(),
        method: "full_purchase",
      };
    }
    transaction.update(userRef, userUpdates);
    transaction.update(authorRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(Math.round(price * 0.7)),
      "stats.total_sales": admin.firestore.FieldValue.increment(1),
    });
    transaction.set(purchaseRef, {
      userId: readerId,
      storyId: storyId,
      storyTitle: story.title || story.name || "Hikaye",
      authorId: authorId,
      price: price,
      chaptersUnlocked: chaptersToUnlock.length,
      type: "full_purchase",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    return { success: true, price: price };
  });
});

exports.giftChapter = onCall(async (request) => {
  const senderId = verifyUser(request);
  const { receiverId, storyId, chapterId } = request.data || {};
  if (typeof receiverId !== "string" || !receiverId || receiverId === senderId ||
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
    if (!senderDoc.exists || !receiverDoc.exists || !storyDoc.exists || !chapterDoc.exists) {
      throw new HttpsError("not-found", "Kullanıcı, hikaye veya bölüm bulunamadı.");
    }
    const story = storyDoc.data();
    const authorId = story.authorId;
    const price = Number.isInteger(story.customChapterPrice) ? story.customChapterPrice : 5;
    if (story.isOriginal !== true || typeof authorId !== "string" || !authorId ||
        price < 1 || price > 100000) {
      throw new HttpsError("failed-precondition", "Bu bölüm hediye edilemiyor.");
    }
    const receiverData = receiverDoc.data();
    const unlockKey = `${storyId}_${chapterId}`;
    if (receiverData.unlockedChapters?.[unlockKey] != null) {
      return { success: false, error: "ALREADY_OWNED" };
    }
    const senderData = senderDoc.data();
    const coins = Number.isInteger(senderData.codexCoins) ? senderData.codexCoins : 0;
    if (coins < price) return { success: false, error: "INSUFFICIENT_FUNDS" };
    const authorRef = db.collection("users").doc(authorId);
    const authorDoc = authorId === senderId ? senderDoc :
      (authorId === receiverId ? receiverDoc : await transaction.get(authorRef));
    if (!authorDoc.exists) throw new HttpsError("not-found", "Yazar bulunamadı.");

    transaction.update(senderRef, {
      codexCoins: admin.firestore.FieldValue.increment(-price),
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
        "stats.earnedCoins": admin.firestore.FieldValue.increment(Math.round(price * 0.7)),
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
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    return { success: true, price: price };
  });
});

exports.sendTip = onCall(async (request) => {
  const readerId = verifyUser(request);
  const { authorId, amount, storyTitle, chapterTitle } = request.data || {};
  if (typeof authorId !== "string" || !authorId || authorId === readerId ||
      !Number.isInteger(amount) || amount < 1 || amount > 10000) {
    throw new HttpsError("invalid-argument", "Bahşiş tutarı veya yazar geçersiz.");
  }

  return db.runTransaction(async (transaction) => {
    const userRef = db.collection("users").doc(readerId);
    const authorRef = db.collection("users").doc(authorId);
    const userDoc = await transaction.get(userRef);
    const authorDoc = await transaction.get(authorRef);
    if (!userDoc.exists || !authorDoc.exists) {
      throw new HttpsError("not-found", "Gönderen veya yazar bulunamadı.");
    }
    const userData = userDoc.data();
    const currentCoins = Number.isInteger(userData.codexCoins) ? userData.codexCoins : 0;

    if (currentCoins < amount) {
      return {
        success: false,
        error: "INSUFFICIENT_FUNDS",
        message: "Yetersiz bakiye.",
      };
    }

    transaction.update(userRef, {
      codexCoins: admin.firestore.FieldValue.increment(-amount),
    });

    transaction.update(authorRef, {
      "stats.earnedCoins": admin.firestore.FieldValue.increment(amount),
    });

    const txRef = db.collection("transactions").doc();
    transaction.set(txRef, {
      readerId: readerId,
      readerName: userData.name || "Okuyucu",
      authorId: authorId,
      storyTitle: storyTitle || "Genel",
      chapterTitle: chapterTitle || "Bahşiş",
      amount: amount,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
      type: "tip",
    });

    return { success: true };
  });
});

// ==========================================
// 2. GÜNCELLENMİŞ v2 BİLDİRİM FONKSİYONU
// ==========================================

exports.sendPushNotification = onDocumentCreated("users/{userId}/notifications/{notificationId}", async (event) => {
  const userId = event.params.userId;
  const notificationData = event.data.data(); // v2'de veri alma şekli

  // 1. Hedef kullanıcının bilgilerini al
  const userDoc = await db.collection("users").doc(userId).get();

  if (!userDoc.exists) {
    console.log(`Kullanıcı (${userId}) bulunamadı.`);
    return null;
  }

  const userData = userDoc.data();
  const fcmToken = userData.fcmToken;
  const currentBadgeCount = userData.unreadCount || 0;

  if (!fcmToken) {
    console.log(`Kullanıcının (${userId}) FCM Token'ı yok.`);
    return null;
  }

  // 2. Mesajı Hazırla
  const message = {
    notification: {
      title: notificationData.title || "Yeni Bildirim",
      body: notificationData.body || "İçerik yok",
    },
    data: {
      click_action: "FLUTTER_NOTIFICATION_CLICK",
      type: String(notificationData.type || "info"),
      relatedId: String(notificationData.relatedId || ""),
      storyId: String(notificationData.storyId || ""),
      userId: String(notificationData.relatedId || ""),
      chatId: String(notificationData.chatId || ""),
    },
    apns: {
      payload: {
        aps: {
          badge: currentBadgeCount,
          sound: "default",
        },
      },
    },
    android: {
      priority: "high",
      notification: {
        notificationCount: currentBadgeCount,
        sound: "default",
        channelId: "high_importance_channel",
      },
    },
    token: fcmToken,
  };

  // 3. Gönder
  try {
    const response = await admin.messaging().send(message);
    console.log(`Bildirim başarıyla gönderildi: ${response} | Badge: ${currentBadgeCount}`);
    return { success: true };
  } catch (error) {
    console.error("Bildirim gönderme hatası:", error);
    if (error.code === "messaging/registration-token-not-registered" ||
      error.code === "messaging/invalid-argument") {
      await db.collection("users").doc(userId).update({
        fcmToken: admin.firestore.FieldValue.delete(),
      });
    }
    return { error: error.code };
  }
});

/**
 * Kullanıcı silindiğinde tüm referansları ve içerikleri temizleyen tetikleyici (v2).
 */
exports.onUserDelete = onDocumentDeleted("users/{userId}", async (event) => {
  const userId = event.params.userId;
  const batch = db.batch();

  // 1. Kullanıcının takip ettiği kişilerin takipçi sayısını düşür
  const followingSnap = await db.collection("users").doc(userId).collection("following").get();
  followingSnap.forEach((doc) => {
    const targetRef = db.collection("users").doc(doc.id);
    batch.update(targetRef, {
      "followerCount": admin.firestore.FieldValue.increment(-1),
      "stats.followers": admin.firestore.FieldValue.increment(-1),
    });
    batch.delete(targetRef.collection("followers").doc(userId));
  });

  // 2. Kullanıcıyı takip edenlerin takip edilen sayısını düşür
  const followersSnap = await db.collection("users").doc(userId).collection("followers").get();
  followersSnap.forEach((doc) => {
    const followerRef = db.collection("users").doc(doc.id);
    batch.update(followerRef, {
      "stats.following": admin.firestore.FieldValue.increment(-1),
    });
    batch.delete(followerRef.collection("following").doc(userId));
  });

  // 3. Kullanıcının yazdığı tüm hikayeleri sil
  const storiesSnap = await db.collection("stories").where("authorId", "==", userId).get();
  storiesSnap.forEach((doc) => batch.delete(doc.ref));

  // 4. Kullanıcının başlattığı tüm tartışmaları sil
  const discussionsSnap = await db.collection("discussions").where("authorId", "==", userId).get();
  discussionsSnap.forEach((doc) => batch.delete(doc.ref));

  // 5. Okuma listelerinden kullanıcıyı sil
  const readingListsSnap = await db.collection("reading_lists").where("creatorId", "==", userId).get();
  readingListsSnap.forEach((doc) => batch.delete(doc.ref));

  return batch.commit();
});

/**
 * Yeni bir eşleşme (Chat) oluştuğunda her iki tarafa bildirim gönderir.
 */
exports.onMatchCreated = onDocumentCreated("chats/{chatId}", async (event) => {
  const chatData = event.data.data();

  // Sadece eşleşme ise ve katılımcılar varsa çalış
  if (!chatData || !chatData.isMatch || !chatData.participants || chatData.participants.length < 2) {
    return null;
  }

  const user1Id = chatData.participants[0];
  const user2Id = chatData.participants[1];
  const chatId = event.params.chatId;

  // Kullanıcı bilgilerini çek
  const [user1Doc, user2Doc] = await Promise.all([
    db.collection("users").doc(user1Id).get(),
    db.collection("users").doc(user2Id).get(),
  ]);

  const user1Data = user1Doc.data();
  const user2Data = user2Doc.data();

  const notifications = [];

  // User 1'e bildirim (User 2 ile eşleşti)
  if (user1Data && user1Data.fcmToken) {
    notifications.push({
      token: user1Data.fcmToken,
      notification: {
        title: "Yeni Eşleşme! 🎉",
        body: `${user2Data.name || "Biri"} ile eşleştin! Hemen sohbet et.`,
      },
      data: { type: "chat", chatId: chatId, userId: user2Id, userImage: user2Data.profilePic || "" },
    });
  }

  // User 2'ye bildirim (User 1 ile eşleşti)
  if (user2Data && user2Data.fcmToken) {
    notifications.push({
      token: user2Data.fcmToken,
      notification: {
        title: "Yeni Eşleşme! 🎉",
        body: `${user1Data.name || "Biri"} ile eşleştin! Hemen sohbet et.`,
      },
      data: { type: "chat", chatId: chatId, userId: user1Id, userImage: user1Data.profilePic || "" },
    });
  }

  if (notifications.length > 0) {
    await admin.messaging().sendEach(notifications);
  }
});

// ==========================================
// 4. AGORA TOKEN GENERATION
// ==========================================
const { RtcTokenBuilder, RtcRole } = require("agora-access-token");

exports.generateAgoraToken = onCall(async (request) => {
  const userId = verifyUser(request);
  const appId = process.env.AGORA_APP_ID;
  const appCertificate = process.env.AGORA_APP_CERTIFICATE;

  if (!appId || !appCertificate || appId === "YOUR_APP_ID" || appCertificate === "YOUR_APP_CERTIFICATE") {
    console.error("Agora configuration error: AGORA_APP_ID or AGORA_APP_CERTIFICATE environment variables are missing.");
    throw new HttpsError("failed-precondition", "Agora ses servisi sunucu üzerinde yapılandırılmamış.");
  }

  const { channelId, roomId } = request.data || {};
  if (typeof channelId !== "string" || !channelId ||
      (roomId != null && (typeof roomId !== "string" || !roomId))) {
    throw new HttpsError("invalid-argument", "Kanal veya oda geçersiz.");
  }

  const channelRef = db.collection("channels").doc(channelId);
  const channelDoc = await channelRef.get();
  if (!channelDoc.exists) throw new HttpsError("not-found", "Kanal bulunamadı.");
  const [memberDoc, roomDoc] = await Promise.all([
    channelRef.collection("members").doc(userId).get(),
    roomId ? channelRef.collection("rooms").doc(roomId).get() : Promise.resolve(null),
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
    if (!roomMember.exists && channel.ownerId !== userId && member.role !== "admin") {
      throw new HttpsError("permission-denied", "Bu ses odasına erişiminiz yok.");
    }
  }

  // Derive a stable, non-zero Agora UID from the authenticated Firebase UID.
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

  if (!channelName) {
    throw new HttpsError("invalid-argument", "Channel name is required");
  }

  try {
    const token = RtcTokenBuilder.buildTokenWithUid(appId, appCertificate, channelName, uid, role, privilegeExpiredTs);
    return { token: token };
  } catch (err) {
    console.error(err);
    throw new HttpsError("internal", "Token generation failed");
  }
});

// ==========================================
// 5. COIN PACKAGES SETUP
// ==========================================

/**
 * Firestore'a tüm coin paketlerini ve premium aboneliği ekler
 * Bu fonksiyon sadece bir kez çağrılmalı
 */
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
      price: 139,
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

    await db.collection("coin_packages").doc(docId).set(pkg, { merge: true });
    results.push(docId);
  }

  return { success: true, addedPackages: results };
});
