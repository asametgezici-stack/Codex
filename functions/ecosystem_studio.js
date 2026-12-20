const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { onDocumentDeleted } = require("firebase-functions/v2/firestore");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const admin = require("firebase-admin");
const crypto = require("crypto");
const { getEconomyConfig, splitCoinSpend, round2 } = require("./economy");
const { getNotifText, extractUserLang } = require("./notification_i18n");

const XP_LEVELS = [
  0, 150, 450, 1000, 2000, 3800, 6500, 10500, 16500, 25000,
];

function computeXpLevel(totalXp) {
  const xp = Math.max(0, Math.floor(Number(totalXp || 0)));
  let level = 1;
  for (let i = 0; i < XP_LEVELS.length; i++) {
    if (xp >= XP_LEVELS[i]) level = i + 1;
  }
  return level;
}

function utcDateKey(date = new Date()) {
  const y = date.getUTCFullYear();
  const m = String(date.getUTCMonth() + 1).padStart(2, "0");
  const d = String(date.getUTCDate()).padStart(2, "0");
  return `${y}-${m}-${d}`;
}

function monthKeyFromDateKey(dateKey) {
  return String(dateKey || utcDateKey()).slice(0, 7);
}

function validateClientDateKey(rawDateKey) {
  const serverNow = new Date();
  const serverToday = utcDateKey(serverNow);
  if (typeof rawDateKey !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(rawDateKey.trim())) {
    return serverToday;
  }
  const clean = rawDateKey.trim();
  const parsedMs = Date.parse(`${clean}T12:00:00Z`);
  if (!Number.isFinite(parsedMs)) return serverToday;
  // Allow ±24h around server UTC to accommodate user local timezones without spoofing
  if (Math.abs(parsedMs - serverNow.getTime()) > 26 * 60 * 60 * 1000) {
    return serverToday;
  }
  return clean;
}

function dayDiffKeys(olderKey, newerKey) {
  if (!olderKey || !newerKey) return 9999;
  const a = Date.parse(`${olderKey}T00:00:00Z`);
  const b = Date.parse(`${newerKey}T00:00:00Z`);
  if (!Number.isFinite(a) || !Number.isFinite(b)) return 9999;
  return Math.round((b - a) / (24 * 60 * 60 * 1000));
}

function normalizeGender(raw) {
  const g = String(raw || "").trim().toLowerCase();
  if (!g) return "unknown";
  if (["female", "kadın", "kadin", "woman", "f", "k", "femme", "mujer", "weiblich"].includes(g)) {
    return "female";
  }
  if (["male", "erkek", "man", "m", "e", "homme", "hombre", "männlich"].includes(g)) {
    return "male";
  }
  return "other";
}

function computeAgeBucket(birthDateRaw, ageRaw) {
  let age = Number(ageRaw || 0);
  if ((!Number.isFinite(age) || age <= 0) && birthDateRaw) {
    let ms = NaN;
    if (typeof birthDateRaw?.toMillis === "function") ms = birthDateRaw.toMillis();
    else ms = Date.parse(String(birthDateRaw));
    if (Number.isFinite(ms)) {
      age = Math.floor((Date.now() - ms) / (365.25 * 24 * 60 * 60 * 1000));
    }
  }
  if (!Number.isFinite(age) || age < 13 || age > 110) return "unknown";
  if (age <= 17) return "13-17";
  if (age <= 24) return "18-24";
  if (age <= 34) return "25-34";
  return "35+";
}

function hashRoomPassword(password, saltHex) {
  const salt = saltHex || crypto.randomBytes(16).toString("hex");
  const derived = crypto.scryptSync(password, salt, 32).toString("hex");
  return { salt, hash: derived };
}

function verifyRoomPasswordHash(password, salt, expectedHash) {
  if (!salt || !expectedHash) return false;
  const derived = crypto.scryptSync(password, salt, 32);
  const expected = Buffer.from(expectedHash, "hex");
  if (derived.length !== expected.length) return false;
  return crypto.timingSafeEqual(derived, expected);
}

/**
 * Shared atomic helper used by unlockChapter, purchaseStory, giftChapter, sendTip, becomePatron, lore_pass
 * to keep `stories/{storyId}/analytics/summary` & `users/{authorId}/analytics/studio_summary` 100% accurate
 * with ZERO extra client reads.
 */
function recordStoryRevenueInTransaction({
  transaction,
  db,
  storyId,
  chapterId,
  authorId,
  grossCoins,
  paidSpent,
  bonusSpent,
  netAuthorCoins,
  payoutRateTL,
  payoutRateUSD,
  kind, // 'single_unlock' | 'bulk_purchase' | 'tip' | 'patronage' | 'gift' | 'lore_pass'
  chaptersUnlocked = 1,
}) {
  const inc = admin.firestore.FieldValue.increment;
  const nowTs = admin.firestore.FieldValue.serverTimestamp();
  const today = utcDateKey();
  const estTL = round2(netAuthorCoins * Number(payoutRateTL || 1.0));
  const estUSD = round2(netAuthorCoins * Number(payoutRateUSD || 0.025));

  if (storyId) {
    const summaryRef = db
      .collection("stories")
      .doc(storyId)
      .collection("analytics")
      .doc("summary");

    const revenue = {
      grossCoins: inc(grossCoins),
      paidCoinsSpent: inc(paidSpent),
      bonusCoinsSpent: inc(bonusSpent),
      netEarnedCoins: inc(netAuthorCoins),
      estimatedPayoutTL: inc(estTL),
      estimatedPayoutUSD: inc(estUSD),
    };
    const todayStats = {
      netEarnedCoins: inc(netAuthorCoins),
    };
    const chapterEntry = {};

    if (kind === "single_unlock" || kind === "gift") {
      revenue.singleChapterUnlocks = inc(1);
      todayStats.unlocks = inc(1);
      if (chapterId) {
        chapterEntry.unlocks = inc(1);
        chapterEntry.grossCoins = inc(grossCoins);
        chapterEntry.netEarnedCoins = inc(netAuthorCoins);
      }
    } else if (kind === "bulk_purchase") {
      revenue.bulkPurchases = inc(1);
      revenue.bulkChaptersUnlocked = inc(chaptersUnlocked);
      todayStats.unlocks = inc(chaptersUnlocked);
    } else if (kind === "tip") {
      revenue.tipsCoinsGross = inc(grossCoins);
      revenue.tipsCoinsNet = inc(netAuthorCoins);
    } else if (kind === "patronage") {
      revenue.patronageCoinsGross = inc(grossCoins);
      revenue.patronageCoinsNet = inc(netAuthorCoins);
    } else if (kind === "lore_pass") {
      revenue.lorePassSales = inc(1);
      revenue.lorePassCoinsNet = inc(netAuthorCoins);
    }

    const nestedPayload = {
      schemaVersion: 2,
      updatedAt: nowTs,
      revenue,
      daily30: {
        [today]: todayStats,
      },
    };
    if (chapterId && Object.keys(chapterEntry).length > 0) {
      nestedPayload.chapters = {
        [chapterId]: chapterEntry,
      };
    }

    // Properly nested objects for set(..., { merge: true }) so Admin SDK
    // merges into nested maps instead of creating literal dotted keys.
    transaction.set(summaryRef, nestedPayload, { merge: true });
  }

  if (authorId) {
    const authorSummaryRef = db
      .collection("users")
      .doc(authorId)
      .collection("analytics")
      .doc("studio_summary");
    transaction.set(
      authorSummaryRef,
      {
        updatedAt: nowTs,
        grossCoins: inc(grossCoins),
        paidCoinsSpent: inc(paidSpent),
        bonusCoinsSpent: inc(bonusSpent),
        netEarnedCoins: inc(netAuthorCoins),
        estimatedPayoutTL: inc(estTL),
        estimatedPayoutUSD: inc(estUSD),
        bySource: {
          [kind]: inc(netAuthorCoins),
        },
        daily30: {
          [today]: {
            netEarnedCoins: inc(netAuthorCoins),
          },
        },
      },
      { merge: true },
    );
  }
}

function createEcosystemStudioModule({
  db,
  verifyUser,
  hasActivePremium,
  createIdempotentNotification,
  writeAdminAuditLog,
}) {
  /**
   * 1. Unified Reader Session Telemetry & Analytics Ingestion (Mobile + Web)
   * Replaces ad-hoc client writes & fake Web 0s heatmaps with real 1-read rollups,
   * server-validated Reading Streak + Daily Quests + XP.
   */
  const recordChapterSession = onCall(async (request) => {
    const uid = request.auth?.uid || null;
    const data = request.data || {};
    const storyId = String(data.storyId || "").trim();
    const chapterId = String(data.chapterId || "").trim();
    if (!storyId || !chapterId) {
      throw new HttpsError("invalid-argument", "storyId and chapterId are required.");
    }

    const dwellSeconds = Math.max(0, Math.min(3600, Math.round(Number(data.dwellSeconds || 0))));
    const wordsRead = Math.max(0, Math.min(30000, Math.round(Number(data.wordsRead || 0))));
    const reachedEnd = data.reachedEnd === true;
    const isFirstOpen = data.isFirstOpen === true;
    const platform = ["ios", "android", "web"].includes(String(data.platform || "").toLowerCase())
      ? String(data.platform).toLowerCase()
      : "web";
    const mode = String(data.mode || "").toLowerCase() === "audio" ? "audio" : "text";
    const locale = String(data.locale || "tr").trim().toLowerCase().slice(0, 5) || "tr";
    const chapterIndex = Math.max(0, Math.min(2000, Math.floor(Number(data.chapterIndex || 0))));
    const chapterTitle = String(data.chapterTitle || "").trim().slice(0, 140);
    const totalParagraphs = Math.max(0, Math.min(2000, Math.floor(Number(data.totalParagraphs || 0))));
    const lastActiveParagraph = Math.max(0, Math.min(1999, Math.floor(Number(data.lastActiveParagraph || 0))));
    const todayKey = validateClientDateKey(data.dateKey);
    const hourUtc = String(new Date().getUTCHours()).padStart(2, "0");

    // Bucket paragraphDwell cleanly to <= 200 buckets (supports >200-paragraph chapters!)
    const rawPDwell = data.paragraphDwell && typeof data.paragraphDwell === "object" ? data.paragraphDwell : {};
    const bucketSize = totalParagraphs > 200 ? Math.ceil(totalParagraphs / 200) : 1;
    const bucketedDwell = {};
    for (const [k, v] of Object.entries(rawPDwell)) {
      const pIdx = parseInt(k, 10);
      const sec = Math.round(Number(v || 0));
      if (!Number.isFinite(pIdx) || pIdx < 0 || !Number.isFinite(sec) || sec <= 0) continue;
      const bKey = String(Math.min(199, Math.floor(pIdx / bucketSize)));
      bucketedDwell[bKey] = Math.min(600, (bucketedDwell[bKey] || 0) + Math.min(600, sec));
    }

    const inc = admin.firestore.FieldValue.increment;
    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    const storyRef = db.collection("stories").doc(storyId);
    const chapterRef = storyRef.collection("chapters").doc(chapterId);
    const summaryRef = storyRef.collection("analytics").doc("summary");
    const heatmapRef = chapterRef.collection("analytics").doc("heatmap");

    // Resolve audience metadata server-side when signed in (fixes Turkish-only gender & private birthDate)
    let genderBucket = "unknown";
    let ageBucket = "unknown";
    let tierBucket = "free";
    let isStoryAuthor = false;

    const storySnap = await storyRef.get();
    if (!storySnap.exists) {
      throw new HttpsError("not-found", "Story not found.");
    }
    const storyData = storySnap.data() || {};
    const storyAuthorId = String(storyData.authorId || "");
    const coAuthorIds = Array.isArray(storyData.coAuthorIds) ? storyData.coAuthorIds : [];
    if (uid && (uid === storyAuthorId || coAuthorIds.includes(uid))) {
      isStoryAuthor = true;
    }

    let userData = null;
    if (uid) {
      const [uSnap, privSnap, subSnap] = await Promise.all([
        db.collection("users").doc(uid).get(),
        db.collection("users").doc(uid).collection("private").doc("account").get().catch(() => null),
        storyAuthorId
          ? db.collection("users").doc(uid).collection("activeSubscriptions").doc(storyAuthorId).get().catch(() => null)
          : Promise.resolve(null),
      ]);
      userData = uSnap.data() || {};
      const privData = privSnap && privSnap.exists ? (privSnap.data() || {}) : {};
      genderBucket = normalizeGender(privData.gender || userData.gender);
      ageBucket = computeAgeBucket(privData.birthDate || userData.birthDate, privData.age || userData.age);

      if (subSnap && subSnap.exists) {
        const exp = subSnap.data()?.expiryDate;
        const expMs = typeof exp?.toMillis === "function" ? exp.toMillis() : Date.parse(String(exp || ""));
        if (Number.isFinite(expMs) && expMs > Date.now()) {
          tierBucket = "writerSub";
        }
      }
      if (tierBucket === "free" && hasActivePremium(userData)) {
        tierBucket = "codexPro";
      }
    }

    // 1. Update Story & Chapter Analytics (skip inflating author's own story views)
    const batch = db.batch();
    const shouldCountRead = !isStoryAuthor && (isFirstOpen || dwellSeconds >= 5 || reachedEnd);

    if (shouldCountRead) {
      // Use nested object merge (NEVER dotted keys in .set(..., { merge: true })!)
      const dailyEntry = {
        views: inc(1),
        dwellSec: inc(dwellSeconds),
        ...(reachedEnd && dwellSeconds >= 8 ? { completions: inc(1) } : {}),
      };
      const chapterEntry = {
        index: chapterIndex,
        views: inc(1),
        totalDwellSec: inc(dwellSeconds),
        ...(chapterTitle ? { title: chapterTitle } : {}),
        ...(reachedEnd && dwellSeconds >= 8 ? { completions: inc(1) } : {}),
      };
      const totalsObj = {
        chapterReads: inc(1),
        totalDwellSeconds: inc(dwellSeconds),
        ...(isFirstOpen ? { storyViews: inc(1) } : {}),
        ...(reachedEnd && dwellSeconds >= 8 ? { chapterCompletions: inc(1) } : {}),
      };
      const audienceObj = {
        platforms: { [platform]: inc(1) },
        modes: { [mode]: inc(1) },
        languages: { [locale]: inc(1) },
        tiers: { [tierBucket]: inc(1) },
        ...(isFirstOpen
          ? {
              gender: { [genderBucket]: inc(1) },
              age: { [ageBucket]: inc(1) },
            }
          : {}),
      };
      const summaryNested = {
        schemaVersion: 2,
        updatedAt: nowTs,
        totals: totalsObj,
        daily30: { [todayKey]: dailyEntry },
        hourlyUtc: { [String(hourUtc)]: inc(1) },
        audience: audienceObj,
        chapters: { [chapterId]: chapterEntry },
      };

      if (isFirstOpen) {
        batch.update(storyRef, {
          "stats.views": inc(1),
          "stats.totalDwellSeconds": inc(dwellSeconds),
        });
        batch.set(
          storyRef.collection("daily_stats").doc(todayKey),
          { date: todayKey, views: inc(1) },
          { merge: true },
        );
      } else if (dwellSeconds > 0) {
        batch.update(storyRef, {
          "stats.totalDwellSeconds": inc(dwellSeconds),
        });
      }

      if (reachedEnd && dwellSeconds >= 8) {
        batch.update(storyRef, { "stats.completions": inc(1) });
      }

      batch.set(summaryRef, summaryNested, { merge: true });
      batch.set(chapterRef, { views: inc(1) }, { merge: true });
    }

    // 2. Update Real Paragraph Heatmap (nested maps so .set({ merge: true }) writes real nested fields!)
    if (!isStoryAuthor && dwellSeconds >= 3 && Object.keys(bucketedDwell).length > 0) {
      const viewsMap = {};
      const dwellMap = {};
      for (const [bKey, sec] of Object.entries(bucketedDwell)) {
        viewsMap[String(bKey)] = inc(1);
        dwellMap[String(bKey)] = inc(sec);
      }
      const hmNested = {
        totalSessions: inc(1),
        bucketSize,
        totalParagraphs,
        updatedAt: nowTs,
        views: viewsMap,
        totalDwell: dwellMap,
      };
      if (reachedEnd && dwellSeconds >= 8) {
        hmNested.completions = inc(1);
      } else {
        const dropBucket = String(Math.min(199, Math.floor(lastActiveParagraph / bucketSize)));
        hmNested.dropOffs = { [dropBucket]: inc(1) };
      }
      batch.set(heatmapRef, hmNested, { merge: true });
    }

    await batch.commit().catch((err) => {
      console.warn("recordChapterSession analytics batch warn:", err?.message);
    });

    // 3. Server-Validated Reader Streak, Daily Quest & XP (anti-cheat!)
    let xpAwarded = 0;
    let leveledUp = false;
    let newLevel = 1;
    let newReadingStreak = 0;

    if (uid && userData && (dwellSeconds >= 8 || reachedEnd)) {
      const userRef = db.collection("users").doc(uid);
      const readingDayRef = userRef.collection("reading_days").doc(todayKey);

      const res = await db.runTransaction(async (tx) => {
        const [uDoc, dayDoc] = await Promise.all([tx.get(userRef), tx.get(readingDayRef)]);
        if (!uDoc.exists) return null;
        const u = uDoc.data() || {};
        const dData = dayDoc.exists ? (dayDoc.data() || {}) : {};
        const stats = u.stats && typeof u.stats === "object" ? u.stats : {};
        const streaks = u.streaks && typeof u.streaks === "object" ? u.streaks : {};
        const rStreak = streaks.reading && typeof streaks.reading === "object" ? streaks.reading : {};

        const prevDate = String(rStreak.lastDate || u.lastReadingDate || "");
        let curStreak = Math.max(0, Math.floor(Number(rStreak.current ?? u.readingStreak ?? 0)));
        let maxStreak = Math.max(curStreak, Math.floor(Number(rStreak.max ?? 0)));

        const diff = dayDiffKeys(prevDate, todayKey);
        if (!prevDate) curStreak = 1;
        else if (diff === 1) curStreak += 1;
        else if (diff > 1) curStreak = 1;
        if (curStreak > maxStreak) maxStreak = curStreak;

        const addMinutes = Math.max(1, Math.min(60, Math.round(dwellSeconds / 60)));
        const prevTodayMins = prevDate === todayKey ? Number(rStreak.todayMinutes ?? u.dailyReadingMinutes ?? 0) : 0;
        const nextTodayMins = Math.min(600, prevTodayMins + addMinutes);

        // Anti-velocity daily XP cap: max 1,200 reading XP/day
        const xpEarnedToday = Number(dData.xpEarned || 0);
        const doubleXpUntil = u.boosts?.doubleXpUntil;
        const hasDoubleXp = typeof doubleXpUntil?.toMillis === "function" && doubleXpUntil.toMillis() > Date.now();
        let rawXp = reachedEnd ? Math.max(12, Math.min(45, Math.round(wordsRead / 80))) : Math.min(15, addMinutes * 2);
        if (hasDoubleXp) rawXp *= 2;
        const grantedXp = Math.max(0, Math.min(rawXp, 1200 - xpEarnedToday));

        const prevXp = Math.max(Number(u.xp || 0), Number(stats.xp || 0));
        const nextXp = prevXp + grantedXp;
        const oldLvl = computeXpLevel(prevXp);
        const nextLvl = computeXpLevel(nextXp);

        const weekKey = `${todayKey.slice(0, 4)}-W${String(Math.ceil((new Date(`${todayKey}T00:00:00Z`).getUTCDate()) / 7)).padStart(2, "0")}`;
        const prevWeekKey = String(u.weeklyStats?.weekKey || "");
        const weekWordsBase = prevWeekKey === weekKey ? Number(u.weeklyStats?.wordsRead || 0) : 0;
        const weekChapsBase = prevWeekKey === weekKey ? Number(u.weeklyStats?.chaptersRead || 0) : 0;

        // Guard word inflation: cap at 250 words/sec dwell max (plausible fast reading <= 15 wps -> ~900 wpm)
        const plausibleWords = Math.min(wordsRead, Math.max(300, dwellSeconds * 18));

        const userUpdate = {
          readingStreak: curStreak,
          dailyReadingMinutes: nextTodayMins,
          lastReadingDate: todayKey,
          "streaks.reading.current": curStreak,
          "streaks.reading.max": maxStreak,
          "streaks.reading.lastDate": todayKey,
          "streaks.reading.todayMinutes": nextTodayMins,
          "stats.total_read_minutes": inc(addMinutes),
          "stats.words": inc(plausibleWords),
          ...(reachedEnd ? { "stats.chapters": inc(1) } : {}),
          "weeklyStats.weekKey": weekKey,
          "weeklyStats.wordsRead": weekWordsBase + plausibleWords,
          "weeklyStats.chaptersRead": weekChapsBase + (reachedEnd ? 1 : 0),
          [`dailyQuests.${todayKey}.minutesRead`]: inc(addMinutes),
          ...(reachedEnd ? { [`dailyQuests.${todayKey}.chaptersRead`]: inc(1) } : {}),
        };
        if (grantedXp > 0) {
          userUpdate.xp = nextXp;
          userUpdate["stats.xp"] = nextXp;
          userUpdate["stats.level"] = nextLvl;
        }

        tx.update(userRef, userUpdate);
        tx.set(
          readingDayRef,
          {
            date: todayKey,
            minutes: inc(addMinutes),
            words: inc(plausibleWords),
            chapters: inc(reachedEnd ? 1 : 0),
            xpEarned: inc(grantedXp),
            updatedAt: nowTs,
          },
          { merge: true },
        );

        return {
          xpAwarded: grantedXp,
          leveledUp: nextLvl > oldLvl,
          newLevel: nextLvl,
          newReadingStreak: curStreak,
        };
      });

      if (res) {
        xpAwarded = res.xpAwarded;
        leveledUp = res.leveledUp;
        newLevel = res.newLevel;
        newReadingStreak = res.newReadingStreak;
      }
    }

    return {
      success: true,
      xpAwarded,
      leveledUp,
      newLevel,
      readingStreak: newReadingStreak,
    };
  });

  /**
   * 2. Server-Validated Writing Progress, Writing Streak, Heatmap & Marathon Tracker
   * Replaces dead `StreakService.recordWritingDay()` & fixes exponential written_words inflation!
   */
  const recordWritingProgress = onCall(async (request) => {
    const uid = verifyUser(request);
    const data = request.data || {};
    const wordDelta = Math.max(-5000, Math.min(15000, Math.round(Number(data.wordDelta || 0))));
    const positiveDelta = Math.max(0, wordDelta);
    const todayKey = validateClientDateKey(data.dateKey);
    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    const inc = admin.firestore.FieldValue.increment;

    const userRef = db.collection("users").doc(uid);
    const dayRef = userRef.collection("writing_days").doc(todayKey);

    const txResult = await db.runTransaction(async (tx) => {
      const [uDoc, dayDoc] = await Promise.all([tx.get(userRef), tx.get(dayRef)]);
      if (!uDoc.exists) throw new HttpsError("not-found", "User not found.");
      const u = uDoc.data() || {};
      const dData = dayDoc.exists ? (dayDoc.data() || {}) : {};
      const stats = u.stats && typeof u.stats === "object" ? u.stats : {};
      const streaks = u.streaks && typeof u.streaks === "object" ? u.streaks : {};
      const wStreak = streaks.writing && typeof streaks.writing === "object" ? streaks.writing : {};

      const prevDate = String(wStreak.lastDate || stats.last_write_date || "");
      let curStreak = Math.max(0, Math.floor(Number(wStreak.current ?? 0)));
      let maxStreak = Math.max(curStreak, Math.floor(Number(wStreak.max ?? 0)));
      const prevTodayWords = prevDate === todayKey ? Number(wStreak.todayWords ?? dData.words ?? 0) : 0;
      const nextTodayWords = prevTodayWords + positiveDelta;

      if (positiveDelta > 0) {
        const diff = dayDiffKeys(prevDate, todayKey);
        if (!prevDate) curStreak = 1;
        else if (diff === 1) curStreak += 1;
        else if (diff > 1) curStreak = 1;
        if (curStreak > maxStreak) maxStreak = curStreak;
      }

      // Server-validated Writing XP (max 600 XP/day)
      const prevXpToday = Number(dData.xpEarned || 0);
      const doubleXpUntil = u.boosts?.doubleXpUntil;
      const hasDoubleXp = typeof doubleXpUntil?.toMillis === "function" && doubleXpUntil.toMillis() > Date.now();
      let rawXp = Math.floor(positiveDelta / 25);
      if (hasDoubleXp) rawXp *= 2;
      const grantedXp = Math.max(0, Math.min(rawXp, 600 - prevXpToday));

      const prevXp = Math.max(Number(u.xp || 0), Number(stats.xp || 0));
      const nextXp = prevXp + grantedXp;
      const oldLvl = computeXpLevel(prevXp);
      const nextLvl = computeXpLevel(nextXp);
      const nextWrittenWords = Math.max(0, Number(stats.written_words || 0) + wordDelta);

      const weekKey = `${todayKey.slice(0, 4)}-W${String(Math.ceil((new Date(`${todayKey}T00:00:00Z`).getUTCDate()) / 7)).padStart(2, "0")}`;
      const prevWeekKey = String(u.weeklyStats?.weekKey || "");
      const weekWrittenBase = prevWeekKey === weekKey ? Number(u.weeklyStats?.wordsWritten || 0) : 0;

      const userUpdate = {
        "stats.written_words": nextWrittenWords,
        "weeklyStats.weekKey": weekKey,
        "weeklyStats.wordsWritten": weekWrittenBase + positiveDelta,
        ...(positiveDelta > 0
          ? {
              "stats.last_write_date": todayKey,
              "streaks.writing.current": curStreak,
              "streaks.writing.max": maxStreak,
              "streaks.writing.lastDate": todayKey,
              "streaks.writing.todayWords": nextTodayWords,
              [`dailyQuests.${todayKey}.wordsWritten`]: inc(positiveDelta),
            }
          : {}),
      };
      if (grantedXp > 0) {
        userUpdate.xp = nextXp;
        userUpdate["stats.xp"] = nextXp;
        userUpdate["stats.level"] = nextLvl;
      }

      tx.update(userRef, userUpdate);
      if (positiveDelta > 0) {
        tx.set(
          dayRef,
          {
            date: todayKey,
            words: inc(positiveDelta),
            xpEarned: inc(grantedXp),
            lastUpdate: nowTs,
          },
          { merge: true },
        );
      }

      return {
        writingStreak: curStreak,
        maxWritingStreak: maxStreak,
        todayWords: nextTodayWords,
        xpAwarded: grantedXp,
        leveledUp: nextLvl > oldLvl,
        newLevel: nextLvl,
      };
    });

    // Update active Writing Marathon participant progress if joined
    if (positiveDelta > 0) {
      const activeEvents = await db
        .collection("events")
        .where("status", "==", "active")
        .limit(5)
        .get()
        .catch(() => ({ docs: [] }));

      for (const ev of activeEvents.docs) {
        const participants = Array.isArray(ev.data()?.participants) ? ev.data().participants : [];
        if (participants.includes(uid)) {
          await ev.ref
            .collection("participants")
            .doc(uid)
            .set(
              {
                uid,
                words: inc(positiveDelta),
                updatedAt: nowTs,
              },
              { merge: true },
            )
            .catch(() => {});
        }
      }
    }

    return { success: true, ...txResult };
  });

  /**
   * 3. Abuse-Proof Server-Validated Growth Rewards (bonusCoins ONLY — zero-loss margin)
   */
  const claimGrowthReward = onCall(async (request) => {
    const uid = verifyUser(request);
    const kind = String(request.data?.kind || "").trim();
    const todayKey = validateClientDateKey(request.data?.dateKey);
    const periodKey = String(request.data?.periodKey || todayKey).trim().slice(0, 32);

    const validKinds = [
      "daily_quest_chest",
      "streak_milestone_7",
      "streak_milestone_30",
      "challenge_complete",
      "wrapped_share",
      "level_milestone",
    ];
    if (!validKinds.includes(kind)) {
      throw new HttpsError("invalid-argument", "Invalid reward kind.");
    }

    // Canonical server-enforced periodKey per reward kind (blocks arbitrary periodKey farming!)
    const currentYear = todayKey.slice(0, 4);
    const currentMonth = todayKey.slice(0, 7);
    let canonicalPeriodKey = todayKey;
    if (kind === "daily_quest_chest") {
      canonicalPeriodKey = todayKey;
    } else if (kind === "streak_milestone_7" || kind === "streak_milestone_30") {
      canonicalPeriodKey = currentMonth;
    } else if (kind === "wrapped_share") {
      canonicalPeriodKey = currentYear;
    } else if (kind === "challenge_complete") {
      // Must reference an existing challengeId/month key with valid format
      const safeChallengeKey = periodKey.replace(/[^a-zA-Z0-9_-]/g, "");
      if (!safeChallengeKey || safeChallengeKey.length < 4) {
        throw new HttpsError("invalid-argument", "Valid challenge identifier required.");
      }
      canonicalPeriodKey = `${currentYear}_${safeChallengeKey}`;
    } else if (kind === "level_milestone") {
      const targetLvl = parseInt(periodKey, 10);
      if (![3, 5, 7, 10].includes(targetLvl)) {
        throw new HttpsError("invalid-argument", "Invalid level milestone.");
      }
      canonicalPeriodKey = `lvl_${targetLvl}`;
    }

    const rewardId = `${kind}_${canonicalPeriodKey}`.replace(/[^a-zA-Z0-9_-]/g, "_");
    const userRef = db.collection("users").doc(uid);
    const claimRef = userRef.collection("claimed_rewards").doc(rewardId);

    // Pre-verify challenge completion outside tx if kind === 'challenge_complete'
    let challengeVerified = false;
    if (kind === "challenge_complete") {
      const challengeDoc = await userRef
        .collection("challenges")
        .doc(periodKey)
        .get()
        .catch(() => null);
      if (challengeDoc && challengeDoc.exists) {
        const ch = challengeDoc.data() || {};
        const prog = Number(ch.progress || ch.current || 0);
        const goal = Number(ch.target || ch.goal || 1);
        challengeVerified = ch.completed === true || (goal > 0 && prog >= goal);
      } else {
        // Also verify active annual reading goal (`readingGoal` vs `stats.books_read` / `booksReadThisYear`)
        const uPreSnap = await userRef.get();
        const uPre = uPreSnap.data() || {};
        const goalCount = Number(uPre.readingGoal || 0);
        const readCount = Number(uPre.booksReadThisYear || uPre.stats?.books_read || 0);
        if (periodKey.startsWith("goal_") && goalCount >= 3 && readCount >= goalCount) {
          challengeVerified = true;
        }
      }
    }

    return db.runTransaction(async (tx) => {
      const [uDoc, cDoc] = await Promise.all([tx.get(userRef), tx.get(claimRef)]);
      if (!uDoc.exists) throw new HttpsError("not-found", "User not found.");
      if (cDoc.exists) {
        return { success: true, alreadyClaimed: true, bonusCoinsAwarded: 0, xpAwarded: 0 };
      }

      const u = uDoc.data() || {};
      const stats = u.stats && typeof u.stats === "object" ? u.stats : {};
      const streaks = u.streaks && typeof u.streaks === "object" ? u.streaks : {};
      const rStreak = Math.max(Number(streaks.reading?.current || 0), Number(u.readingStreak || 0));
      const wStreak = Number(streaks.writing?.current || 0);
      const bestStreak = Math.max(rStreak, wStreak);
      const dq = (u.dailyQuests && u.dailyQuests[todayKey]) || {};

      let bonusCoins = 0;
      let xpBonus = 0;
      let freezeTokens = 0;

      if (kind === "daily_quest_chest") {
        let done = 0;
        if (Number(dq.minutesRead || 0) >= 10 || Number(u.dailyReadingMinutes || 0) >= 10) done++;
        if (Number(dq.chaptersRead || 0) >= 1) done++;
        if (Number(dq.wordsWritten || 0) >= 150 || Number(dq.commentsPosted || 0) >= 1) done++;
        if (done < 2) {
          throw new HttpsError("failed-precondition", "Complete at least 2 daily quests first.");
        }
        bonusCoins = 2;
        xpBonus = 50;
      } else if (kind === "streak_milestone_7") {
        if (bestStreak < 7) {
          throw new HttpsError("failed-precondition", "7-day streak required.");
        }
        bonusCoins = 3;
        xpBonus = 100;
        freezeTokens = 1;
      } else if (kind === "streak_milestone_30") {
        if (bestStreak < 30) {
          throw new HttpsError("failed-precondition", "30-day streak required.");
        }
        bonusCoins = 10;
        xpBonus = 300;
        freezeTokens = 1;
      } else if (kind === "wrapped_share") {
        if (Number(stats.words || 0) < 2000) {
          throw new HttpsError("failed-precondition", "Read at least 2,000 words to unlock Wrapped bonus.");
        }
        bonusCoins = 5;
        xpBonus = 75;
      } else if (kind === "challenge_complete") {
        if (!challengeVerified) {
          throw new HttpsError("failed-precondition", "Challenge completion could not be verified on server.");
        }
        bonusCoins = 5;
        xpBonus = 150;
      } else if (kind === "level_milestone") {
        const targetLvl = parseInt(periodKey, 10);
        const curLvl = computeXpLevel(Math.max(Number(u.xp || 0), Number(stats.xp || 0)));
        const map = { 3: 5, 5: 10, 7: 20, 10: 50 };
        if (!map[targetLvl] || curLvl < targetLvl) {
          throw new HttpsError("failed-precondition", "Level milestone not reached.");
        }
        bonusCoins = map[targetLvl];
      }

      const nowTs = admin.firestore.FieldValue.serverTimestamp();
      const inc = admin.firestore.FieldValue.increment;
      const prevXp = Math.max(Number(u.xp || 0), Number(stats.xp || 0));
      const nextXp = prevXp + xpBonus;
      const nextLvl = computeXpLevel(nextXp);

      const userUpdates = {
        bonusCoins: inc(bonusCoins),
        ...(xpBonus > 0 ? { xp: nextXp, "stats.xp": nextXp, "stats.level": nextLvl } : {}),
      };
      if (freezeTokens > 0) {
        const curFreezes = Math.min(2, Number(u.streakFreezes || 0) + freezeTokens);
        userUpdates.streakFreezes = curFreezes;
      }

      tx.update(userRef, userUpdates);
      tx.set(claimRef, {
        kind,
        periodKey,
        bonusCoins,
        xpBonus,
        freezeTokens,
        claimedAt: nowTs,
      });
      tx.set(db.collection("transactions").doc(), {
        userId: uid,
        readerId: uid,
        type: "growth_reward",
        rewardKind: kind,
        amount: bonusCoins,
        bonusCoinsAwarded: bonusCoins,
        timestamp: nowTs,
        createdAt: nowTs,
      });

      return {
        success: true,
        alreadyClaimed: false,
        bonusCoinsAwarded: bonusCoins,
        xpAwarded: xpBonus,
        streakFreezeAwarded: freezeTokens,
        newLevel: nextLvl,
      };
    });
  });

  /**
   * 4. Unified High-Margin Coin Sink (Streak Rescue, 2x XP, Profile Frames, Quote Packs, Teaser Boost, Lore Pass)
   */
  const purchaseGrowthItem = onCall(async (request) => {
    const uid = verifyUser(request);
    const data = request.data || {};
    const itemType = String(data.itemType || "").trim();
    const itemId = String(data.itemId || "").trim().slice(0, 80);
    const todayKey = validateClientDateKey(data.dateKey);
    const economy = await getEconomyConfig(db);

    const CATALOG = {
      streak_rescue: 10,
      double_xp_48h: 15,
      club_extra_slot: 30,
    };
    const FRAMES = {
      obsidian_gold: 25,
      ember_coral: 35,
      celestial_ink: 50,
      royal_vellum: 75,
    };
    const QUOTE_PACKS = {
      gothic_ink: 15,
      ottoman_manuscript: 20,
      cyber_noir: 15,
      autumn_library: 25,
    };
    const TEASER_BOOSTS = {
      "24h": { cost: 15, hours: 24, weight: 2.2 },
      "48h": { cost: 30, hours: 48, weight: 2.6 },
      "72h": { cost: 50, hours: 72, weight: 3.0 },
    };

    let cost = 0;
    if (itemType === "profile_frame") {
      cost = FRAMES[itemId] || 0;
    } else if (itemType === "quote_pack") {
      cost = QUOTE_PACKS[itemId] || 0;
    } else if (itemType === "teaser_boost") {
      const tier = TEASER_BOOSTS[String(data.duration || "24h")];
      if (!tier || !itemId) throw new HttpsError("invalid-argument", "Valid teaserId and duration required.");
      cost = tier.cost;
    } else if (itemType === "lore_pass") {
      if (!itemId) throw new HttpsError("invalid-argument", "storyId required.");
      cost = Math.max(5, Math.min(25, Math.round(Number(data.price || 10))));
    } else if (CATALOG[itemType]) {
      cost = CATALOG[itemType];
    } else {
      throw new HttpsError("invalid-argument", "Unknown itemType.");
    }

    if (cost <= 0) throw new HttpsError("invalid-argument", "Invalid itemId.");

    const userRef = db.collection("users").doc(uid);
    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    const inc = admin.firestore.FieldValue.increment;

    return db.runTransaction(async (tx) => {
      const uDoc = await tx.get(userRef);
      if (!uDoc.exists) throw new HttpsError("not-found", "User not found.");
      const u = uDoc.data() || {};

      // Special case: streak_rescue supports free Streak Freeze Token or 10 Coins
      const useFreeFreeze = itemType === "streak_rescue" && data.useFreeFreeze === true && Number(u.streakFreezes || 0) > 0;
      let spend = { ok: true, paidSpent: 0, bonusSpent: 0, netAuthorCoins: 0 };

      if (itemType === "streak_rescue") {
        const streakKind = data.streakType === "reading" ? "reading" : "writing";
        const curStreak =
          streakKind === "reading"
            ? Math.max(Number(u.streaks?.reading?.current || 0), Number(u.readingStreak || 0))
            : Math.max(Number(u.streaks?.writing?.current || 0), Number(u.stats?.streak || 0));
        if (curStreak < 3) {
          throw new HttpsError("failed-precondition", "Streak rescue requires an active streak of at least 3 days.");
        }
        const monthKey = monthKeyFromDateKey(todayKey);
        const rescuesThisMonth = u.streakRescueMonth === monthKey ? Number(u.streakRescuesThisMonth || 0) : 0;
        if (!useFreeFreeze && rescuesThisMonth >= 2) {
          throw new HttpsError("failed-precondition", "Monthly streak rescue limit reached (max 2/month).");
        }
        const lastDate =
          streakKind === "reading"
            ? String(u.streaks?.reading?.lastDate || u.lastReadingDate || "")
            : String(u.streaks?.writing?.lastDate || u.stats?.last_write_date || "");
        if (lastDate === todayKey) {
          return { success: true, alreadyRescued: true, cost: 0 };
        }
        if (lastDate && /^\d{4}-\d{2}-\d{2}$/.test(lastDate)) {
          const lastMs = Date.parse(`${lastDate}T00:00:00Z`);
          const todayMs = Date.parse(`${todayKey}T00:00:00Z`);
          const daysGap = Math.round((todayMs - lastMs) / (24 * 60 * 60 * 1000));
          if (daysGap > 2) {
            throw new HttpsError("failed-precondition", "Streak rescue window expired (must rescue within 48 hours).");
          }
        }
      }

      if (!useFreeFreeze) {
        spend = splitCoinSpend(u, cost, economy);
        if (!spend.ok) {
          return { success: false, error: "INSUFFICIENT_FUNDS", required: cost };
        }
      }

      // Prepare target refs BEFORE writes (Firestore transaction rule)
      let storyDoc = null;
      let authorRef = null;
      let teaserRef = null;
      if (itemType === "lore_pass") {
        const sRef = db.collection("stories").doc(itemId);
        storyDoc = await tx.get(sRef);
        if (!storyDoc.exists) throw new HttpsError("not-found", "Story not found.");
        const sData = storyDoc.data() || {};
        const authorId = String(sData.authorId || "");
        if (!authorId || authorId === uid) {
          throw new HttpsError("failed-precondition", "Author already owns lore.");
        }
        authorRef = db.collection("users").doc(authorId);
      } else if (itemType === "teaser_boost") {
        teaserRef = db.collection("story_teasers").doc(itemId);
        const tDoc = await tx.get(teaserRef);
        if (!tDoc.exists) throw new HttpsError("not-found", "Cody teaser not found.");
        if (String(tDoc.data()?.authorId || "") !== uid) {
          throw new HttpsError("permission-denied", "Only the teaser author can boost it.");
        }
      }

      const userUpdates = {};
      if (useFreeFreeze) {
        userUpdates.streakFreezes = inc(-1);
      } else {
        if (spend.paidSpent > 0) userUpdates.codexCoins = inc(-spend.paidSpent);
        if (spend.bonusSpent > 0) userUpdates.bonusCoins = inc(-spend.bonusSpent);
      }

      if (itemType === "streak_rescue") {
        const streakKind = data.streakType === "reading" ? "reading" : "writing";
        const monthKey = monthKeyFromDateKey(todayKey);
        const prevMonthCount = u.streakRescueMonth === monthKey ? Number(u.streakRescuesThisMonth || 0) : 0;
        userUpdates.streakRescueMonth = monthKey;
        userUpdates.streakRescuesThisMonth = prevMonthCount + 1;
        userUpdates["stats.streak_rescued"] = inc(1);
        if (streakKind === "reading") {
          userUpdates.lastReadingDate = todayKey;
          userUpdates["streaks.reading.lastDate"] = todayKey;
          tx.set(
            userRef.collection("reading_days").doc(todayKey),
            { date: todayKey, rescued: true, updatedAt: nowTs },
            { merge: true },
          );
        } else {
          userUpdates["stats.last_write_date"] = todayKey;
          userUpdates["streaks.writing.lastDate"] = todayKey;
          tx.set(
            userRef.collection("writing_days").doc(todayKey),
            { date: todayKey, rescued: true, lastUpdate: nowTs },
            { merge: true },
          );
        }
      } else if (itemType === "double_xp_48h") {
        const until = admin.firestore.Timestamp.fromMillis(Date.now() + 48 * 60 * 60 * 1000);
        userUpdates["boosts.doubleXpUntil"] = until;
      } else if (itemType === "profile_frame") {
        userUpdates.unlockedFrames = admin.firestore.FieldValue.arrayUnion(itemId);
        userUpdates.activeProfileFrame = itemId;
      } else if (itemType === "quote_pack") {
        userUpdates.unlockedQuotePacks = admin.firestore.FieldValue.arrayUnion(itemId);
      } else if (itemType === "club_extra_slot") {
        userUpdates.maxOwnedClubs = inc(1);
      } else if (itemType === "teaser_boost" && teaserRef) {
        const tier = TEASER_BOOSTS[String(data.duration || "24h")];
        const expTs = admin.firestore.Timestamp.fromMillis(Date.now() + tier.hours * 60 * 60 * 1000);
        tx.update(teaserRef, {
          isBoosted: true,
          boostExpiresAt: expTs,
          boostWeight: tier.weight,
          updatedAt: nowTs,
        });
      } else if (itemType === "lore_pass" && storyDoc && authorRef) {
        const sData = storyDoc.data() || {};
        const authorId = String(sData.authorId || "");
        tx.set(
          userRef.collection("unlocked_lore").doc(itemId),
          { storyId: itemId, unlockedAt: nowTs, price: cost },
          { merge: true },
        );
        tx.update(authorRef, {
          "stats.earnedCoins": inc(spend.netAuthorCoins),
        });
        recordStoryRevenueInTransaction({
          transaction: tx,
          db,
          storyId: itemId,
          chapterId: null,
          authorId,
          grossCoins: cost,
          paidSpent: spend.paidSpent,
          bonusSpent: spend.bonusSpent,
          netAuthorCoins: spend.netAuthorCoins,
          payoutRateTL: economy.coinPayoutTL,
          payoutRateUSD: economy.coinPayoutUSD,
          kind: "lore_pass",
        });
      }

      if (Object.keys(userUpdates).length > 0) {
        tx.update(userRef, userUpdates);
      }

      tx.set(db.collection("transactions").doc(), {
        userId: uid,
        readerId: uid,
        type: itemType,
        itemId: itemId || itemType,
        amount: useFreeFreeze ? 0 : cost,
        paidCoinsSpent: spend.paidSpent,
        bonusCoinsSpent: spend.bonusSpent,
        usedFreeFreeze: useFreeFreeze,
        timestamp: nowTs,
        createdAt: nowTs,
      });

      return {
        success: true,
        itemType,
        itemId,
        cost: useFreeFreeze ? 0 : cost,
        usedFreeFreeze: useFreeFreeze,
      };
    });
  });

  /**
   * 5. 1-Read Cached Monthly / Annual Codex Wrapped Snapshot Builder
   * Fixes inverted percentile math, period scoping, and unbounded client library reads!
   */
  const getOrBuildWrappedSnapshot = onCall(async (request) => {
    const uid = verifyUser(request);
    const now = new Date();
    const rawPeriod = String(request.data?.periodKey || now.getUTCFullYear()).trim();
    const periodKey = /^\d{4}(-\d{2})?$/.test(rawPeriod) ? rawPeriod : String(now.getUTCFullYear());
    const forceRefresh = request.data?.forceRefresh === true;

    const wrapRef = db.collection("users").doc(uid).collection("wrapped").doc(periodKey);
    const existing = await wrapRef.get();
    if (existing.exists && !forceRefresh) {
      const d = existing.data() || {};
      const builtAt = typeof d.builtAt?.toMillis === "function" ? d.builtAt.toMillis() : 0;
      // Cache for 6 hours unless forceRefresh requested (rate-limited to 15m)
      if (Date.now() - builtAt < 6 * 60 * 60 * 1000) {
        return { success: true, cached: true, wrapped: d };
      }
    } else if (existing.exists && forceRefresh) {
      const d = existing.data() || {};
      const builtAt = typeof d.builtAt?.toMillis === "function" ? d.builtAt.toMillis() : 0;
      if (Date.now() - builtAt < 15 * 60 * 1000) {
        return { success: true, cached: true, wrapped: d };
      }
    }

    const isMonthly = periodKey.length === 7;
    const prefixStart = isMonthly ? `${periodKey}-01` : `${periodKey}-01-01`;
    const prefixEnd = isMonthly ? `${periodKey}-31` : `${periodKey}-12-31`;

    const [userSnap, libSnap, readDaysSnap, writeDaysSnap, txSnap] = await Promise.all([
      db.collection("users").doc(uid).get(),
      db.collection("users").doc(uid).collection("library").limit(250).get(),
      db
        .collection("users")
        .doc(uid)
        .collection("reading_days")
        .where("date", ">=", prefixStart)
        .where("date", "<=", prefixEnd)
        .limit(366)
        .get()
        .catch(() => ({ docs: [] })),
      db
        .collection("users")
        .doc(uid)
        .collection("writing_days")
        .where("date", ">=", prefixStart)
        .where("date", "<=", prefixEnd)
        .limit(366)
        .get()
        .catch(() => ({ docs: [] })),
      db
        .collection("transactions")
        .where("readerId", "==", uid)
        .limit(100)
        .get()
        .catch(() => ({ docs: [] })),
    ]);

    const u = userSnap.data() || {};
    const stats = u.stats && typeof u.stats === "object" ? u.stats : {};

    let periodMinutes = 0;
    let periodWordsRead = 0;
    let periodChapters = 0;
    let activeReadDays = 0;
    for (const d of readDaysSnap.docs) {
      const r = d.data() || {};
      const mins = Number(r.minutes || 0);
      const wrds = Number(r.words || 0);
      const chs = Number(r.chapters || 0);
      if (mins > 0 || wrds > 0 || chs > 0) activeReadDays++;
      periodMinutes += mins;
      periodWordsRead += wrds;
      periodChapters += chs;
    }

    let periodWordsWritten = 0;
    let activeWriteDays = 0;
    for (const d of writeDaysSnap.docs) {
      const w = Number(d.data()?.words || 0);
      if (w > 0) activeWriteDays++;
      periodWordsWritten += w;
    }

    // Fallback to lifetime stats for legacy periods before reading_days existed
    const lifetimeWords = Math.max(0, Math.floor(Number(stats.words || 0)));
    const lifetimeMinutes = Math.max(0, Math.floor(Number(stats.total_read_minutes || 0)));
    const lifetimeWritten = Math.max(0, Math.floor(Number(stats.written_words || 0)));
    const effectiveWordsRead = periodWordsRead > 0 ? periodWordsRead : (!isMonthly ? lifetimeWords : 0);
    const effectiveMinutes = periodMinutes > 0 ? periodMinutes : (!isMonthly ? lifetimeMinutes : 0);
    const effectiveWritten = periodWordsWritten > 0 ? periodWordsWritten : (!isMonthly ? lifetimeWritten : 0);

    let storiesRead = 0;
    let savedBooksCount = 0;
    let libChapters = 0;
    const authorCounts = {};
    const genreCounts = {};
    const coverCollage = [];

    for (const d of libSnap.docs) {
      const item = d.data() || {};
      if (item.isSaved === true || item.savedAt) savedBooksCount++;
      const readChs = Array.isArray(item.readChapters) ? item.readChapters.length : 0;
      const lastRead = item.lastReadAt || item.updatedAt;
      let matchesPeriod = !isMonthly;
      if (lastRead) {
        const dt = typeof lastRead?.toDate === "function" ? lastRead.toDate() : new Date(String(lastRead));
        if (!Number.isNaN(dt.getTime())) {
          const dk = utcDateKey(dt);
          matchesPeriod = dk.startsWith(periodKey);
        }
      }
      if (matchesPeriod && (readChs > 0 || item.lastChapterId)) {
        storiesRead++;
        libChapters += Math.max(readChs, 1);
        const aName = String(item.authorName || "").trim();
        if (aName) authorCounts[aName] = (authorCounts[aName] || 0) + 1;
        const cat = String(item.category || "").trim();
        if (cat) genreCounts[cat] = (genreCounts[cat] || 0) + 1;
        const cov = String(item.coverUrl || "").trim();
        if (cov && coverCollage.length < 4) coverCollage.push(cov);
      }
    }

    // Merge user genre_affinity when library categories are sparse
    const affinity = stats.genre_affinity && typeof stats.genre_affinity === "object" ? stats.genre_affinity : {};
    if (Object.keys(genreCounts).length === 0) {
      for (const [k, v] of Object.entries(affinity)) {
        const n = Number(v || 0);
        if (k && n > 0) genreCounts[k] = n;
      }
    }

    const sortedGenres = Object.entries(genreCounts)
      .sort((a, b) => b[1] - a[1])
      .slice(0, 6)
      .map(([genre, score]) => ({ genre, score }));
    const topGenre = sortedGenres[0]?.genre || "";
    const topAuthor = Object.entries(authorCounts).sort((a, b) => b[1] - a[1])[0]?.[0] || "";

    // Patronage summary (authors supported via Coins!)
    let coinsSupported = 0;
    const supportedAuthorIds = new Set();
    for (const d of txSnap.docs) {
      const tx = d.data() || {};
      if (["purchase", "full_purchase", "tip", "patronage", "subscription", "lore_pass"].includes(String(tx.type || ""))) {
        coinsSupported += Number(tx.amount || 0);
        if (tx.authorId) supportedAuthorIds.add(String(tx.authorId));
      }
    }

    // FIXED Percentile calculation: #1 reader gets Top 1%, NOT Top 100%!
    let topPercentile = 50;
    try {
      const [totalSnap, aboveSnap] = await Promise.all([
        db.collection("users").count().get(),
        db.collection("users").where("stats.words", ">", lifetimeWords).count().get(),
      ]);
      const totalUsers = Math.max(1, totalSnap.data().count);
      const usersAbove = Math.max(0, aboveSnap.data().count);
      topPercentile = Math.max(1, Math.min(100, Math.ceil(((usersAbove + 1) / totalUsers) * 100)));
    } catch (_) {}

    const maxStreak = Math.max(
      Number(u.streaks?.reading?.max || 0),
      Number(u.streaks?.writing?.max || 0),
      Number(stats.max_streak || 0),
      Number(u.readingStreak || 0),
    );
    const effectiveChapters = Math.max(periodChapters, libChapters);
    const novelsEquivalent = Math.round((effectiveWordsRead / 70000) * 10) / 10;

    // Archetype classification
    let archetype = "explorer";
    if (effectiveWritten >= 10000) archetype = "architect";
    else if (maxStreak >= 14) archetype = "flame_keeper";
    else if (effectiveWordsRead >= 100000) archetype = "marathoner";
    else if (sortedGenres.length >= 4) archetype = "polymath";
    else if (effectiveMinutes >= 300) archetype = "night_owl";

    const wrapped = {
      periodKey,
      isMonthly,
      storiesRead,
      chaptersRead: effectiveChapters,
      savedBooksCount,
      wordsRead: effectiveWordsRead,
      wordsWritten: effectiveWritten,
      totalReadMinutes: effectiveMinutes,
      activeReadDays,
      activeWriteDays,
      maxStreak,
      topPercentile,
      topGenre,
      topAuthor,
      genreBreakdown: sortedGenres,
      coverCollage,
      novelsEquivalent,
      archetype,
      coinsSupported,
      authorsSupportedCount: supportedAuthorIds.size,
      builtAt: admin.firestore.FieldValue.serverTimestamp(),
    };

    await wrapRef.set(wrapped, { merge: true });
    return { success: true, cached: false, wrapped };
  });

  /**
   * 6. Backfill 1-Read Story Analytics Summary (Author / Co-Author / Admin)
   */
  const backfillStoryAnalyticsSummary = onCall(async (request) => {
    const uid = verifyUser(request);
    const storyId = String(request.data?.storyId || "").trim();
    if (!storyId) throw new HttpsError("invalid-argument", "storyId required.");

    const storyRef = db.collection("stories").doc(storyId);
    const [storySnap, callerSnap] = await Promise.all([
      storyRef.get(),
      db.collection("users").doc(uid).get(),
    ]);
    if (!storySnap.exists) throw new HttpsError("not-found", "Story not found.");

    const story = storySnap.data() || {};
    const caller = callerSnap.data() || {};
    const isStaff = caller.role === "admin" || caller.isAdmin === true;
    const coAuthors = Array.isArray(story.coAuthorIds) ? story.coAuthorIds : [];
    if (!isStaff && story.authorId !== uid && !coAuthors.includes(uid)) {
      throw new HttpsError("permission-denied", "Only story authors can backfill analytics.");
    }

    const [chaptersSnap, dailySnap, txSnap] = await Promise.all([
      storyRef
        .collection("chapters")
        .select("title", "views", "likes", "commentsCount", "index", "order", "publishedDate", "isPaidLocked", "isPremiumOnly", "reactionStats")
        .limit(200)
        .get(),
      storyRef.collection("daily_stats").orderBy("date", "desc").limit(30).get().catch(() => ({ docs: [] })),
      db.collection("transactions").where("storyId", "==", storyId).limit(200).get().catch(() => ({ docs: [] })),
    ]);

    const st = story.stats && typeof story.stats === "object" ? story.stats : {};
    const chaptersMap = {};
    let totalChapterViews = 0;

    const sortedChaps = [...chaptersSnap.docs].sort((a, b) => {
      const ia = Number(a.data()?.index ?? a.data()?.order ?? 9999);
      const ib = Number(b.data()?.index ?? b.data()?.order ?? 9999);
      if (ia !== ib) return ia - ib;
      const ta = a.data()?.publishedDate?.toMillis?.() || 0;
      const tb = b.data()?.publishedDate?.toMillis?.() || 0;
      return ta - tb;
    });

    sortedChaps.forEach((doc, idx) => {
      const c = doc.data() || {};
      const views = Math.max(0, Number(c.views || 0));
      totalChapterViews += views;
      chaptersMap[doc.id] = {
        index: idx,
        title: String(c.title || `Chapter ${idx + 1}`).slice(0, 140),
        isPaid: c.isPaidLocked === true,
        isPremiumOnly: c.isPremiumOnly === true,
        views,
        completions: 0,
        totalDwellSec: 0,
        likes: Math.max(0, Number(c.likes || 0)),
        comments: Math.max(0, Number(c.commentsCount || 0)),
        reactions: c.reactionStats && typeof c.reactionStats === "object" ? c.reactionStats : {},
        unlocks: 0,
        grossCoins: 0,
        netEarnedCoins: 0,
      };
    });

    const daily30 = {};
    for (const d of dailySnap.docs) {
      const row = d.data() || {};
      const dk = String(row.date || d.id);
      if (/^\d{4}-\d{2}-\d{2}$/.test(dk)) {
        daily30[dk] = {
          views: Math.max(0, Number(row.views || 0)),
          completions: 0,
          dwellSec: 0,
          unlocks: 0,
          netEarnedCoins: 0,
        };
      }
    }

    const revenue = {
      grossCoins: 0,
      paidCoinsSpent: 0,
      bonusCoinsSpent: 0,
      netEarnedCoins: 0,
      estimatedPayoutTL: 0,
      estimatedPayoutUSD: 0,
      singleChapterUnlocks: 0,
      bulkPurchases: 0,
      bulkChaptersUnlocked: 0,
      tipsCoinsGross: 0,
      tipsCoinsNet: 0,
      patronageCoinsGross: 0,
      patronageCoinsNet: 0,
      lorePassSales: 0,
    };

    for (const d of txSnap.docs) {
      const tx = d.data() || {};
      const gross = Math.max(0, Number(tx.amount || 0));
      const paid = Math.max(0, Number(tx.paidCoinsSpent || gross));
      const bonus = Math.max(0, Number(tx.bonusCoinsSpent || 0));
      const net = Math.max(0, Number(tx.netAmount || round2(gross * 0.7)));
      revenue.grossCoins += gross;
      revenue.paidCoinsSpent += paid;
      revenue.bonusCoinsSpent += bonus;
      revenue.netEarnedCoins = round2(revenue.netEarnedCoins + net);
      revenue.estimatedPayoutTL = round2(revenue.estimatedPayoutTL + net * Number(tx.payoutRateTL || 1.0));
      revenue.estimatedPayoutUSD = round2(revenue.estimatedPayoutUSD + net * Number(tx.payoutRateUSD || 0.025));

      const kind = String(tx.type || "");
      if (kind === "purchase") {
        revenue.singleChapterUnlocks += 1;
        if (tx.chapterId && chaptersMap[tx.chapterId]) {
          chaptersMap[tx.chapterId].unlocks += 1;
          chaptersMap[tx.chapterId].grossCoins += gross;
          chaptersMap[tx.chapterId].netEarnedCoins = round2(chaptersMap[tx.chapterId].netEarnedCoins + net);
        }
      } else if (kind === "full_purchase") {
        revenue.bulkPurchases += 1;
        revenue.bulkChaptersUnlocked += Math.max(1, Number(tx.chaptersUnlocked || 1));
      } else if (kind === "tip") {
        revenue.tipsCoinsGross += gross;
        revenue.tipsCoinsNet = round2(revenue.tipsCoinsNet + net);
      } else if (kind === "patronage") {
        revenue.patronageCoinsGross += gross;
        revenue.patronageCoinsNet = round2(revenue.patronageCoinsNet + net);
      }
    }

    const demo = story.demographics && typeof story.demographics === "object" ? story.demographics : {};
    const summary = {
      schemaVersion: 2,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      totals: {
        storyViews: Math.max(0, Number(st.views || story.views || 0)),
        chapterReads: Math.max(totalChapterViews, Number(st.views || 0)),
        chapterCompletions: Math.max(0, Number(st.completions || 0)),
        totalDwellSeconds: Math.max(0, Number(st.totalDwellSeconds || st.totalReadSeconds || 0)),
        likes: Math.max(0, Number(st.likes || story.likes || 0)),
        comments: Math.max(0, Number(st.totalComments || st.comments || 0)),
        libraryAdds: Math.max(0, Number(st.library_count || 0)),
      },
      revenue,
      chapters: chaptersMap,
      daily30,
      audience: {
        gender: {
          female: Number(demo.gender?.female || 0),
          male: Number(demo.gender?.male || 0),
          other: Number(demo.gender?.other || 0),
        },
        age: {
          "13-17": Number(demo.age?.["13-17"] || 0),
          "18-24": Number(demo.age?.["18-24"] || 0),
          "25-34": Number(demo.age?.["25-34"] || 0),
          "35+": Number(demo.age?.["35+"] || 0),
        },
      },
    };

    await storyRef.collection("analytics").doc("summary").set(summary, { merge: true });
    return { success: true, summary };
  });

  /**
   * 7. Book Club Locked Room Password Security (Salted scrypt hash — zero plaintext leaks!)
   */
  const setRoomPassword = onCall(async (request) => {
    const uid = verifyUser(request);
    const channelId = String(request.data?.channelId || "").trim();
    const roomId = String(request.data?.roomId || "").trim();
    const password = String(request.data?.password || "").trim();
    if (!channelId || !roomId || password.length < 3 || password.length > 64) {
      throw new HttpsError("invalid-argument", "channelId, roomId and password (3-64 chars) required.");
    }

    const chRef = db.collection("channels").doc(channelId);
    const [chSnap, memSnap] = await Promise.all([
      chRef.get(),
      chRef.collection("members").doc(uid).get(),
    ]);
    if (!chSnap.exists) throw new HttpsError("not-found", "Book club not found.");
    const ch = chSnap.data() || {};
    const memRole = String(memSnap.data()?.role || "");
    if (ch.ownerId !== uid && memRole !== "admin" && memRole !== "owner") {
      throw new HttpsError("permission-denied", "Only club admins can lock rooms.");
    }

    const { salt, hash } = hashRoomPassword(password);
    const roomRef = chRef.collection("rooms").doc(roomId);
    const batch = db.batch();
    batch.set(
      roomRef,
      {
        type: "locked",
        isLocked: true,
        password: admin.firestore.FieldValue.delete(), // Purge any legacy plaintext password!
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
    batch.set(roomRef.collection("private").doc("auth"), {
      salt,
      hash,
      updatedBy: uid,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    batch.set(
      roomRef.collection("members").doc(uid),
      { uid, role: ch.ownerId === uid ? "owner" : "admin", joinedAt: admin.firestore.FieldValue.serverTimestamp() },
      { merge: true },
    );
    await batch.commit();
    return { success: true };
  });

  const verifyAndJoinLockedRoom = onCall(async (request) => {
    const uid = verifyUser(request);
    const channelId = String(request.data?.channelId || "").trim();
    const roomId = String(request.data?.roomId || "").trim();
    const password = String(request.data?.password || "").trim();
    if (!channelId || !roomId || !password) {
      throw new HttpsError("invalid-argument", "channelId, roomId, and password required.");
    }

    const chRef = db.collection("channels").doc(channelId);
    const roomRef = chRef.collection("rooms").doc(roomId);
    const [banSnap, roomSnap, authSnap] = await Promise.all([
      chRef.collection("bans").doc(uid).get(),
      roomRef.get(),
      roomRef.collection("private").doc("auth").get(),
    ]);
    if (banSnap.exists) throw new HttpsError("permission-denied", "Banned from this club.");
    if (!roomSnap.exists) throw new HttpsError("not-found", "Room not found.");

    let valid = false;
    if (authSnap.exists) {
      const a = authSnap.data() || {};
      valid = verifyRoomPasswordHash(password, a.salt, a.hash);
    } else if (roomSnap.data()?.password) {
      // Legacy fallback: verify then auto-migrate to salted hash!
      valid = String(roomSnap.data().password) === password;
      if (valid) {
        const { salt, hash } = hashRoomPassword(password);
        await Promise.all([
          roomRef.collection("private").doc("auth").set({ salt, hash, migratedAt: admin.firestore.FieldValue.serverTimestamp() }),
          roomRef.update({ password: admin.firestore.FieldValue.delete(), type: "locked", isLocked: true }),
        ]);
      }
    }

    if (!valid) {
      return { success: false, error: "WRONG_PASSWORD" };
    }

    await roomRef.collection("members").doc(uid).set(
      {
        uid,
        role: "member",
        joinedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
    return { success: true };
  });

  /**
   * 8. Book Club Polls (Book-of-the-Month Voting) & Live Reading Sprints
   */
  const createClubPoll = onCall(async (request) => {
    const uid = verifyUser(request);
    const channelId = String(request.data?.channelId || "").trim();
    const question = String(request.data?.question || "").trim().slice(0, 180);
    const rawOptions = Array.isArray(request.data?.options) ? request.data.options : [];
    const durationHours = Math.max(1, Math.min(168, Number(request.data?.durationHours || 72)));
    const isBookOfMonth = request.data?.isBookOfMonth === true;

    if (!channelId || !question || rawOptions.length < 2 || rawOptions.length > 4) {
      throw new HttpsError("invalid-argument", "Question and 2-4 options required.");
    }

    const chRef = db.collection("channels").doc(channelId);
    const [chSnap, memSnap] = await Promise.all([
      chRef.get(),
      chRef.collection("members").doc(uid).get(),
    ]);
    if (!chSnap.exists) throw new HttpsError("not-found", "Book club not found.");
    const role = String(memSnap.data()?.role || "");
    if (chSnap.data()?.ownerId !== uid && role !== "admin" && role !== "owner") {
      throw new HttpsError("permission-denied", "Only club admins can create polls.");
    }

    const options = rawOptions.map((o, idx) => ({
      id: `opt_${idx}`,
      label: String(o?.label || o || "").trim().slice(0, 100),
      storyId: String(o?.storyId || "").trim(),
      coverUrl: String(o?.coverUrl || "").trim(),
      votes: 0,
    }));

    const pollRef = chRef.collection("polls").doc();
    const expiresAt = admin.firestore.Timestamp.fromMillis(Date.now() + durationHours * 60 * 60 * 1000);
    await pollRef.set({
      question,
      options,
      voters: {},
      totalVotes: 0,
      isBookOfMonth,
      status: "active",
      createdBy: uid,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      expiresAt,
    });
    return { success: true, pollId: pollRef.id };
  });

  const voteClubPoll = onCall(async (request) => {
    const uid = verifyUser(request);
    const channelId = String(request.data?.channelId || "").trim();
    const pollId = String(request.data?.pollId || "").trim();
    const optionIndex = Math.floor(Number(request.data?.optionIndex));
    if (!channelId || !pollId || !Number.isInteger(optionIndex) || optionIndex < 0 || optionIndex > 3) {
      throw new HttpsError("invalid-argument", "Valid channelId, pollId and optionIndex required.");
    }

    const chRef = db.collection("channels").doc(channelId);
    const pollRef = chRef.collection("polls").doc(pollId);
    const closeNow = request.data?.closePoll === true;

    return db.runTransaction(async (tx) => {
      const [chSnap, pSnap] = await Promise.all([tx.get(chRef), tx.get(pollRef)]);
      if (!pSnap.exists) throw new HttpsError("not-found", "Poll not found.");
      const p = pSnap.data() || {};
      const options = Array.isArray(p.options) ? p.options.map((o) => ({ ...o })) : [];
      if (optionIndex >= options.length) throw new HttpsError("invalid-argument", "Option out of range.");

      if (closeNow && chSnap.data()?.ownerId === uid) {
        const winner = [...options].sort((a, b) => Number(b.votes || 0) - Number(a.votes || 0))[0];
        tx.update(pollRef, { status: "closed", winnerId: winner?.id || null });
        if (p.isBookOfMonth && winner?.storyId) {
          tx.update(chRef, {
            featuredStoryId: winner.storyId,
            featuredStoryTitle: winner.label,
            featuredStoryCover: winner.coverUrl || "",
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
        }
        return { success: true, closed: true, winner };
      }

      if (p.status !== "active") throw new HttpsError("failed-precondition", "Poll is closed.");
      const voters = { ...(p.voters || {}) };
      const prevIdx = voters[uid];
      let totalVotes = Number(p.totalVotes || 0);
      if (prevIdx !== undefined && options[prevIdx]) {
        options[prevIdx].votes = Math.max(0, Number(options[prevIdx].votes || 0) - 1);
      } else {
        totalVotes += 1;
      }
      options[optionIndex].votes = Number(options[optionIndex].votes || 0) + 1;
      voters[uid] = optionIndex;

      tx.update(pollRef, { options, voters, totalVotes });
      return { success: true, options, totalVotes };
    });
  });

  const startReadingSprint = onCall(async (request) => {
    const uid = verifyUser(request);
    const channelId = String(request.data?.channelId || "").trim();
    const durationMinutes = [15, 25, 45].includes(Number(request.data?.durationMinutes))
      ? Number(request.data.durationMinutes)
      : 25;
    const goalLabel = String(request.data?.goalLabel || "").trim().slice(0, 120);
    if (!channelId) throw new HttpsError("invalid-argument", "channelId required.");

    const chRef = db.collection("channels").doc(channelId);
    const memSnap = await chRef.collection("members").doc(uid).get();
    if (!memSnap.exists) throw new HttpsError("permission-denied", "Join club first.");

    const nowMs = Date.now();
    const endsAt = admin.firestore.Timestamp.fromMillis(nowMs + durationMinutes * 60 * 1000);
    const sprintRef = chRef.collection("sprints").doc("active");
    await sprintRef.set({
      startedBy: uid,
      durationMinutes,
      goalLabel,
      startedAt: admin.firestore.FieldValue.serverTimestamp(),
      endsAt,
      participants: [uid],
      checkIns: {},
      status: "active",
    });
    return { success: true, durationMinutes, endsAtMs: nowMs + durationMinutes * 60 * 1000 };
  });

  const checkInReadingSprint = onCall(async (request) => {
    const uid = verifyUser(request);
    const channelId = String(request.data?.channelId || "").trim();
    const pagesRead = Math.max(1, Math.min(500, Math.round(Number(request.data?.pagesRead || 10))));
    const todayKey = validateClientDateKey(request.data?.dateKey);
    if (!channelId) throw new HttpsError("invalid-argument", "channelId required.");

    const sprintRef = db.collection("channels").doc(channelId).collection("sprints").doc("active");
    const userRef = db.collection("users").doc(uid);
    const dailyClaimRef = userRef.collection("claimed_rewards").doc(`sprint_checkin_${todayKey}`);

    return db.runTransaction(async (tx) => {
      const [sDoc, uDoc, cDoc] = await Promise.all([tx.get(sprintRef), tx.get(userRef), tx.get(dailyClaimRef)]);
      if (!sDoc.exists) throw new HttpsError("not-found", "No active sprint.");
      const s = sDoc.data() || {};
      const nowTs = admin.firestore.FieldValue.serverTimestamp();
      const inc = admin.firestore.FieldValue.increment;

      tx.update(sprintRef, {
        participants: admin.firestore.FieldValue.arrayUnion(uid),
        [`checkIns.${uid}`]: { pagesRead, checkedInAt: nowTs },
      });

      let bonusCoin = 0;
      if (!cDoc.exists && uDoc.exists) {
        bonusCoin = 1;
        const u = uDoc.data() || {};
        const nextXp = Math.max(Number(u.xp || 0), Number(u.stats?.xp || 0)) + 25;
        tx.update(userRef, {
          bonusCoins: inc(1),
          xp: nextXp,
          "stats.xp": nextXp,
          "stats.level": computeXpLevel(nextXp),
        });
        tx.set(dailyClaimRef, { kind: "sprint_checkin", channelId, bonusCoins: 1, claimedAt: nowTs });
      }
      return { success: true, pagesRead, bonusCoinsAwarded: bonusCoin };
    });
  });

  /**
   * 9. Orphan Subcollection & Storage Cleanup when a Book Club is Deleted
   */
  const onChannelDeleted = onDocumentDeleted("channels/{channelId}", async (event) => {
    const { channelId } = event.params;
    const chRef = db.collection("channels").doc(channelId);
    const subcols = ["messages", "rooms", "members", "categories", "bans", "polls", "sprints"];
    for (const sub of subcols) {
      try {
        await db.recursiveDelete(chRef.collection(sub));
      } catch (err) {
        console.warn(`onChannelDeleted cleanup ${sub} warn:`, err?.message);
      }
    }
    try {
      const bucket = admin.storage().bucket();
      await bucket.deleteFiles({ prefix: `channels/${channelId}/` });
    } catch (_) {}
  });

  /**
   * 10. Cascade Character Delete (cleans up character_relations & factions!)
   */
  const deleteStoryCharacter = onCall(async (request) => {
    const uid = verifyUser(request);
    const storyId = String(request.data?.storyId || "").trim();
    const characterId = String(request.data?.characterId || "").trim();
    if (!storyId || !characterId) {
      throw new HttpsError("invalid-argument", "storyId and characterId required.");
    }

    const storyRef = db.collection("stories").doc(storyId);
    const [storySnap, uSnap] = await Promise.all([storyRef.get(), db.collection("users").doc(uid).get()]);
    if (!storySnap.exists) throw new HttpsError("not-found", "Story not found.");
    const story = storySnap.data() || {};
    const u = uSnap.data() || {};
    const isStaff = u.role === "admin" || u.isAdmin === true;
    const coAuthors = Array.isArray(story.coAuthorIds) ? story.coAuthorIds : [];
    if (!isStaff && story.authorId !== uid && !coAuthors.includes(uid)) {
      throw new HttpsError("permission-denied", "Not authorized to edit this Story World.");
    }

    const [relFrom, relTo, factionsSnap] = await Promise.all([
      storyRef.collection("character_relations").where("fromId", "==", characterId).limit(100).get().catch(() => ({ docs: [] })),
      storyRef.collection("character_relations").where("toId", "==", characterId).limit(100).get().catch(() => ({ docs: [] })),
      storyRef.collection("factions").limit(100).get().catch(() => ({ docs: [] })),
    ]);

    const batch = db.batch();
    batch.delete(storyRef.collection("characters").doc(characterId));
    for (const d of relFrom.docs) batch.delete(d.ref);
    for (const d of relTo.docs) batch.delete(d.ref);
    for (const d of factionsSnap.docs) {
      const f = d.data() || {};
      const members = Array.isArray(f.members) ? f.members : [];
      const hasMem = members.includes(characterId);
      const isLeader = f.leaderId === characterId || f.leader === characterId;
      if (hasMem || isLeader) {
        const up = {};
        if (hasMem) up.members = admin.firestore.FieldValue.arrayRemove(characterId);
        if (isLeader) {
          up.leaderId = "";
          up.leader = "";
        }
        batch.update(d.ref, up);
      }
    }
    await batch.commit();
    return { success: true, cleanedRelations: relFrom.docs.length + relTo.docs.length };
  });

  /**
   * 11. Session-Deduped Batched Teaser View Counter (Zero swipe write spam!)
   */
  const flushTeaserViews = onCall(async (request) => {
    const rawIds = Array.isArray(request.data?.teaserIds) ? request.data.teaserIds : [];
    const uniqueIds = [...new Set(rawIds.map((x) => String(x || "").trim()).filter(Boolean))].slice(0, 30);
    if (uniqueIds.length === 0) return { success: true, updated: 0 };

    const batch = db.batch();
    const inc = admin.firestore.FieldValue.increment;
    for (const id of uniqueIds) {
      batch.set(db.collection("story_teasers").doc(id), { viewsCount: inc(1) }, { merge: true });
    }
    await batch.commit().catch(() => {});
    return { success: true, updated: uniqueIds.length };
  });

  /**
   * 12. Real Per-Chapter Scheduled Publishing Cron (Every 15 Minutes)
   */
  const publishScheduledChapters = onSchedule("every 15 minutes", async () => {
    const now = admin.firestore.Timestamp.now();
    const snap = await db
      .collectionGroup("chapters")
      .where("status", "==", "scheduled")
      .where("scheduledPublishAt", "<=", now)
      .limit(50)
      .get()
      .catch(() => ({ docs: [] }));

    for (const d of snap.docs) {
      try {
        const storyRef = d.ref.parent.parent;
        await d.ref.update({
          status: "published",
          isPublished: true,
          publishedDate: now,
          updatedAt: now,
        });
        if (storyRef) {
          await storyRef.update({
            "stats.chapters": admin.firestore.FieldValue.increment(1),
            updatedAt: now,
          });
        }
      } catch (err) {
        console.warn("publishScheduledChapters error:", d.id, err?.message);
      }
    }
  });

  /**
   * 13. Weekly Leaderboard Podium Rewards (Every Sunday 23:55 UTC)
   * Capped low-liability bonusCoins + 7-day Obsidian Gold/Silver/Bronze Laurel Frame
   */
  const awardWeeklyLeaderboardPrizes = onSchedule("55 23 * * 0", async () => {
    const lbSnap = await db.collection("app_config").doc("leaderboards").get();
    if (!lbSnap.exists) return;
    const lb = lbSnap.data() || {};
    const weekId = utcDateKey();
    const laurelUntil = admin.firestore.Timestamp.fromMillis(Date.now() + 7 * 24 * 60 * 60 * 1000);

    const awardBoard = async (rows, boardKey) => {
      const top10 = Array.isArray(rows) ? rows.slice(0, 10) : [];
      for (let i = 0; i < top10.length; i++) {
        const row = top10[i];
        const targetUid = String(row?.uid || "");
        if (!targetUid) continue;
        const rank = i + 1;
        const coins = rank === 1 ? 25 : rank <= 3 ? 15 : 5;
        const laurelTier = rank === 1 ? "gold" : rank <= 3 ? "silver" : "bronze";
        try {
          const claimRef = db
            .collection("users")
            .doc(targetUid)
            .collection("claimed_rewards")
            .doc(`weekly_lb_${boardKey}_${weekId}`);
          const exists = await claimRef.get();
          if (exists.exists) continue;

          const uRef = db.collection("users").doc(targetUid);
          // Anti-sybil gate: require verified email & account age >= 7 days
          const [uDocSnap, authRec] = await Promise.all([
            uRef.get().catch(() => null),
            admin.auth().getUser(targetUid).catch(() => null),
          ]);
          if (!uDocSnap || !uDocSnap.exists) continue;
          const uInfo = uDocSnap.data() || {};
          if (uInfo.isBanned === true || uInfo.isDeleted === true) continue;
          const createdMs = authRec?.metadata?.creationTime
            ? Date.parse(authRec.metadata.creationTime)
            : (uInfo.createdAt?.toMillis?.() || 0);
          if (createdMs > 0 && Date.now() - createdMs < 7 * 24 * 60 * 60 * 1000) {
            continue;
          }
          if (authRec && authRec.email && authRec.emailVerified === false) {
            continue;
          }

          await db.runTransaction(async (tx) => {
            tx.update(uRef, {
              bonusCoins: admin.firestore.FieldValue.increment(coins),
              "frames.weeklyLaurelTier": laurelTier,
              "frames.weeklyLaurelUntil": laurelUntil,
            });
            tx.set(claimRef, {
              kind: "weekly_leaderboard",
              boardKey,
              rank,
              bonusCoins: coins,
              claimedAt: admin.firestore.FieldValue.serverTimestamp(),
            });
          });

          const userLang = extractUserLang(uInfo);
          await createIdempotentNotification({
            targetUserId: targetUid,
            docId: `weekly_lb_${boardKey}_${weekId}_${targetUid}`,
            type: "system",
            title: getNotifText(userLang, "fnNotifWeeklyLeaderboardTitle", { rank }),
            body: getNotifText(userLang, "fnNotifWeeklyLeaderboardBody", { coins }),
            relatedId: "leaderboard",
          });
        } catch (err) {
          console.warn("awardWeeklyLeaderboardPrizes warn:", targetUid, err?.message);
        }
      }
    };

    await awardBoard(lb.weekly_readers || lb.reader_words, "readers");
    await awardBoard(lb.weekly_writers || lb.author_words, "writers");
  });

  /**
   * 14. Admin Writing Marathon Event Creator + Legacy Book Clubs Migration
   */
  const createMarathonEvent = onCall(async (request) => {
    const uid = verifyUser(request);
    const callerSnap = await db.collection("users").doc(uid).get();
    const c = callerSnap.data() || {};
    const roles = Array.isArray(c.adminRoles) ? c.adminRoles : [];
    const allowed = c.role === "admin" || c.isAdmin === true || roles.includes("super_admin") || roles.includes("editorial_admin");
    if (!allowed) throw new HttpsError("permission-denied", "Admin access required.");

    const title = String(request.data?.title || "").trim().slice(0, 120);
    const description = String(request.data?.description || "").trim().slice(0, 400);
    const targetWords = Math.max(500, Math.min(200000, Math.round(Number(request.data?.targetWords || 10000))));
    const durationDays = Math.max(1, Math.min(60, Math.round(Number(request.data?.durationDays || 14))));
    if (!title) throw new HttpsError("invalid-argument", "title required.");

    const nowMs = Date.now();
    const ref = await db.collection("events").add({
      title,
      description,
      target: targetWords,
      targetWords,
      status: "active",
      participants: [],
      startDate: admin.firestore.Timestamp.fromMillis(nowMs),
      endDate: admin.firestore.Timestamp.fromMillis(nowMs + durationDays * 24 * 60 * 60 * 1000),
      createdBy: uid,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    await writeAdminAuditLog({
      adminUid: uid,
      action: "create_marathon_event",
      targetType: "event",
      targetId: ref.id,
      details: { title, targetWords, durationDays },
    });
    return { success: true, eventId: ref.id };
  });

  const migrateBookClubsToChannels = onCall(async (request) => {
    const uid = verifyUser(request);
    const callerSnap = await db.collection("users").doc(uid).get();
    const c = callerSnap.data() || {};
    if (c.role !== "admin" && c.isAdmin !== true) {
      throw new HttpsError("permission-denied", "Super admin required.");
    }
    const oldSnap = await db.collection("book_clubs").limit(100).get();
    let migrated = 0;
    for (const d of oldSnap.docs) {
      const bc = d.data() || {};
      const chRef = db.collection("channels").doc(d.id);
      const exists = await chRef.get();
      if (exists.exists) continue;
      const ownerId = String(bc.createdBy || bc.creatorId || uid);
      const members = Array.isArray(bc.members) ? bc.members : [ownerId];
      await chRef.set({
        name: String(bc.name || "Book Club"),
        description: String(bc.description || ""),
        category: String(bc.category || "general"),
        isPublic: true,
        ownerId,
        membersCount: Math.max(1, members.length),
        featuredStoryId: String(bc.storyId || ""),
        featuredStoryTitle: String(bc.storyTitle || ""),
        featuredStoryCover: String(bc.storyCover || ""),
        migratedFromBookClubs: true,
        createdAt: bc.createdAt || admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      await chRef.collection("members").doc(ownerId).set({
        uid: ownerId,
        role: "owner",
        joinedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      migrated++;
    }
    return { success: true, migrated };
  });

  /**
   * 20. Server-Safe Daily Session Check-In (updates locked stats.max_streak / days_active)
   */
  const recordDailySessionCheckIn = onCall(async (request) => {
    const uid = await verifyUser(request);
    const data = request.data || {};
    const todayKey = validateClientDateKey(data.dateKey);
    const platform = ["ios", "android", "web"].includes(String(data.platform || "").toLowerCase())
      ? String(data.platform).toLowerCase()
      : null;
    const language = typeof data.language === "string" && data.language.trim().length >= 2 && data.language.trim().length <= 12
      ? data.language.trim().toLowerCase()
      : null;

    const userRef = db.collection("users").doc(uid);
    return db.runTransaction(async (tx) => {
      const snap = await tx.get(userRef);
      if (!snap.exists) return { success: false, skipped: true };
      const u = snap.data() || {};
      const stats = (u.stats && typeof u.stats === "object") ? u.stats : {};
      const lastDate = String(stats.last_active_date || "");

      const updates = {};
      if (platform && u.platform !== platform) updates.platform = platform;
      if (language && u.language !== language) updates.language = language;

      if (lastDate === todayKey) {
        if (Object.keys(updates).length > 0) {
          tx.update(userRef, updates);
        }
        return {
          success: true,
          skipped: true,
          streak: Number(stats.streak || 1),
          maxStreak: Number(stats.max_streak || 1),
        };
      }

      const diff = dayDiffKeys(lastDate, todayKey);
      let currentStreak = Number(stats.streak || 0);
      if (diff === 1) {
        currentStreak += 1;
      } else {
        currentStreak = 1;
      }
      const prevMax = Number(stats.max_streak || 0);
      const nextMax = Math.max(prevMax, currentStreak);

      updates["stats.last_active_date"] = todayKey;
      updates["stats.streak"] = currentStreak;
      updates["stats.max_streak"] = nextMax;
      updates["stats.days_active"] = admin.firestore.FieldValue.increment(1);
      updates.lastActiveAt = admin.firestore.FieldValue.serverTimestamp();
      tx.update(userRef, updates);

      return {
        success: true,
        skipped: false,
        streak: currentStreak,
        maxStreak: nextMax,
      };
    });
  });

  /**
   * 21. Server-Safe Own Profile Stats Sync (replaces 5,500-read client scan + locked field writes)
   */
  const syncOwnProfileStats = onCall(async (request) => {
    const uid = await verifyUser(request);
    const userRef = db.collection("users").doc(uid);
    const userSnap = await userRef.get();
    if (!userSnap.exists) {
      throw new HttpsError("not-found", "User not found.");
    }
    const u = userSnap.data() || {};

    const [followersAgg, followingAgg, libraryAgg, storiesSnap] = await Promise.all([
      userRef.collection("followers").count().get(),
      userRef.collection("following").count().get(),
      userRef.collection("library").count().get(),
      db.collection("stories")
        .where("authorId", "==", uid)
        .limit(250)
        .select("isPublished", "status", "stats", "wordCount", "reads")
        .get(),
    ]);

    const followerCount = Number(followersAgg.data().count || 0);
    const followingCount = Number(followingAgg.data().count || 0);
    const libraryCount = Number(libraryAgg.data().count || 0);

    let publishedWorks = 0;
    let totalReads = 0;
    let totalLikes = 0;
    let totalWrittenWords = 0;
    for (const d of storiesSnap.docs) {
      const s = d.data() || {};
      const st = (s.stats && typeof s.stats === "object") ? s.stats : {};
      const isPub = s.isPublished === true || s.status === "published";
      if (isPub) publishedWorks += 1;
      totalReads += Number(st.reads || s.reads || 0);
      totalLikes += Number(st.likes || 0);
      totalWrittenWords += Number(st.words || s.wordCount || 0);
    }

    const existingStats = (u.stats && typeof u.stats === "object") ? u.stats : {};
    const xpVal = Math.max(Number(u.xp || 0), Number(existingStats.xp || 0));
    const levelVal = computeXpLevel(xpVal);
    const finalWrittenWords = Math.max(Number(existingStats.written_words || 0), totalWrittenWords);

    const batch = db.batch();
    batch.update(userRef, {
      followerCount,
      followingCount,
      xp: xpVal,
      "stats.followers": followerCount,
      "stats.following": followingCount,
      "stats.works": publishedWorks,
      "stats.reads": totalReads,
      "stats.likes": totalLikes,
      "stats.library": libraryCount,
      "stats.written_words": finalWrittenWords,
      "stats.xp": xpVal,
      "stats.level": levelVal,
    });
    batch.set(
      db.collection("user_stats").doc(uid),
      {
        uid,
        name: String(u.name || u.displayName || "").trim(),
        username: String(u.username || "").trim(),
        username_lowercase: String(u.username_lowercase || u.username || "").trim().toLowerCase(),
        profilePic: String(u.profilePic || ""),
        followerCount,
        followingCount,
        xp: xpVal,
        isVerified: u.isVerified === true,
        isFounder: u.isFounder === true,
        isPremium: u.isPremium === true,
        joinIndex: Number(u.joinIndex || 0),
        hideFollowLists: u.hideFollowLists === true,
        stats: {
          followers: followerCount,
          following: followingCount,
          works: publishedWorks,
          reads: totalReads,
          likes: totalLikes,
          written_words: finalWrittenWords,
          xp: xpVal,
          level: levelVal,
        },
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
    await batch.commit();

    return {
      success: true,
      followerCount,
      followingCount,
      works: publishedWorks,
      reads: totalReads,
      likes: totalLikes,
      libraryCount,
      writtenWords: finalWrittenWords,
      xp: xpVal,
      level: levelVal,
    };
  });

  /**
   * 22. Server-Safe Activity XP Awarder (replaces client direct writes in xp_service.dart)
   */
  const XP_ACTIVITY_TABLE = {
    focusReading: 15,
    readChapter: 25,
    writeComment: 10,
    writeDiscussion: 15,
    likeStory: 2,
    publishChapter: 40,
  };

  const awardActivityXp = onCall(async (request) => {
    const uid = await verifyUser(request);
    const data = request.data || {};
    const activity = String(data.activity || "").trim();
    const baseAmount = XP_ACTIVITY_TABLE[activity];
    if (!baseAmount) {
      throw new HttpsError("invalid-argument", "Unsupported XP activity.");
    }
    const todayKey = validateClientDateKey(data.dateKey);
    const userRef = db.collection("users").doc(uid);

    return db.runTransaction(async (tx) => {
      const snap = await tx.get(userRef);
      if (!snap.exists) return { success: false, awarded: 0 };
      const u = snap.data() || {};
      const stats = (u.stats && typeof u.stats === "object") ? u.stats : {};
      const xpDate = String(stats.activityXpDate || "");
      const earnedToday = xpDate === todayKey ? Number(stats.activityXpToday || 0) : 0;

      // Daily cap prevents automated XP farming
      const DAILY_CAP = 300;
      if (earnedToday >= DAILY_CAP) {
        const curXp = Math.max(Number(u.xp || 0), Number(stats.xp || 0));
        return {
          success: true,
          capped: true,
          awarded: 0,
          newXp: curXp,
          level: computeXpLevel(curXp),
          leveledUp: false,
        };
      }

      const boostTs = u.boosts?.doubleXpUntil || u.xpBoostUntil;
      const boostUntilMs = boostTs && typeof boostTs.toMillis === "function"
        ? boostTs.toMillis()
        : 0;
      const multiplier = boostUntilMs > Date.now() ? 2 : 1;
      const awarded = Math.min(DAILY_CAP - earnedToday, baseAmount * multiplier);
      const oldXp = Math.max(Number(u.xp || 0), Number(stats.xp || 0));
      const newXp = oldXp + awarded;
      const oldLevel = computeXpLevel(oldXp);
      const newLevel = computeXpLevel(newXp);

      tx.update(userRef, {
        xp: newXp,
        "stats.xp": newXp,
        "stats.level": newLevel,
        "stats.activityXpDate": todayKey,
        "stats.activityXpToday": earnedToday + awarded,
      });

      return {
        success: true,
        capped: false,
        awarded,
        multiplier,
        newXp,
        level: newLevel,
        leveledUp: newLevel > oldLevel,
      };
    });
  });

  /**
   * 23. Owner/Admin Cascading Story Delete (prevents orphaned subcollections & >500 batch failure)
   */
  const deleteStoryCascade = onCall(async (request) => {
    const uid = await verifyUser(request);
    const storyId = String(request.data?.storyId || "").trim();
    if (!storyId) {
      throw new HttpsError("invalid-argument", "storyId is required.");
    }
    const storyRef = db.collection("stories").doc(storyId);
    const [storySnap, callerSnap] = await Promise.all([
      storyRef.get(),
      db.collection("users").doc(uid).get(),
    ]);
    if (!storySnap.exists) return { success: true, alreadyDeleted: true };

    const story = storySnap.data() || {};
    const caller = callerSnap.data() || {};
    const isAdmin = caller.isAdmin === true || caller.role === "admin";
    if (story.authorId !== uid && !isAdmin) {
      throw new HttpsError("permission-denied", "Only the story author or an admin can delete this story.");
    }

    const deleteCollectionPaged = async (colRef) => {
      let deleted = 0;
      while (deleted < 2500) {
        const snap = await colRef.limit(300).get();
        if (snap.empty) break;
        const batch = db.batch();
        for (const docSnap of snap.docs) {
          batch.delete(docSnap.ref);
          deleted += 1;
        }
        await batch.commit();
        if (snap.size < 300) break;
      }
      return deleted;
    };

    // Delete chapter nested subcollections then chapters
    const chaptersSnap = await storyRef.collection("chapters").limit(500).get();
    for (const chDoc of chaptersSnap.docs) {
      await Promise.all([
        deleteCollectionPaged(chDoc.ref.collection("private")),
        deleteCollectionPaged(chDoc.ref.collection("versions")),
        deleteCollectionPaged(chDoc.ref.collection("comments")),
        deleteCollectionPaged(chDoc.ref.collection("inline_comments")),
        deleteCollectionPaged(chDoc.ref.collection("analytics")),
        deleteCollectionPaged(chDoc.ref.collection("reactions")),
        deleteCollectionPaged(chDoc.ref.collection("polls")),
        deleteCollectionPaged(chDoc.ref.collection("voice_notes")),
        deleteCollectionPaged(chDoc.ref.collection("narrations")),
        deleteCollectionPaged(chDoc.ref.collection("chapter_likes")),
      ]);
    }
    // Delete family_trees members subcollections first
    const treesSnap = await storyRef.collection("family_trees").limit(100).get().catch(() => ({ docs: [] }));
    for (const tDoc of treesSnap.docs) {
      await deleteCollectionPaged(tDoc.ref.collection("members"));
    }
    await Promise.all([
      deleteCollectionPaged(storyRef.collection("chapters")),
      deleteCollectionPaged(storyRef.collection("characters")),
      deleteCollectionPaged(storyRef.collection("factions")),
      deleteCollectionPaged(storyRef.collection("glossary")),
      deleteCollectionPaged(storyRef.collection("timeline")),
      deleteCollectionPaged(storyRef.collection("character_relations")),
      deleteCollectionPaged(storyRef.collection("map_pins")),
      deleteCollectionPaged(storyRef.collection("family_trees")),
      deleteCollectionPaged(storyRef.collection("comments")),
      deleteCollectionPaged(storyRef.collection("inline_comments")),
      deleteCollectionPaged(storyRef.collection("analytics")),
      deleteCollectionPaged(storyRef.collection("analytics_shards")),
      deleteCollectionPaged(storyRef.collection("daily_stats")),
      deleteCollectionPaged(storyRef.collection("ratings")),
      deleteCollectionPaged(storyRef.collection("patrons")),
    ]);

    await storyRef.delete();

    // Update author's published works count if story was published
    if (story.authorId && (story.isPublished === true || story.status === "published")) {
      await db.collection("users").doc(story.authorId).update({
        "stats.works": admin.firestore.FieldValue.increment(-1),
      }).catch(() => {});
    }

    return { success: true, storyId };
  });

  return {
    recordChapterSession,
    recordWritingProgress,
    claimGrowthReward,
    purchaseGrowthItem,
    getOrBuildWrappedSnapshot,
    backfillStoryAnalyticsSummary,
    setRoomPassword,
    verifyAndJoinLockedRoom,
    createClubPoll,
    voteClubPoll,
    startReadingSprint,
    checkInReadingSprint,
    onChannelDeleted,
    deleteStoryCharacter,
    flushTeaserViews,
    publishScheduledChapters,
    awardWeeklyLeaderboardPrizes,
    createMarathonEvent,
    migrateBookClubsToChannels,
    recordDailySessionCheckIn,
    syncOwnProfileStats,
    awardActivityXp,
    deleteStoryCascade,
  };
}

module.exports = {
  createEcosystemStudioModule,
  recordStoryRevenueInTransaction,
};
