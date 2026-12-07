const admin = require("firebase-admin");

const USERNAME_MIN_LENGTH = 4;
const USERNAME_MAX_LENGTH = 24;
const USERNAME_COOLDOWN_DAYS = 14;
const USERNAME_SLUG_REGEX = /^[a-z0-9][a-z0-9._]{2,22}[a-z0-9]$/;

const RESERVED_USERNAME_SLUGS = new Set([
  "codex",
  "codex_official",
  "codexofficial",
  "codexlibrary",
  "codex_library",
  "codexstories",
  "codex_stories",
  "admin",
  "administrator",
  "moderator",
  "mod",
  "support",
  "destek",
  "help",
  "yardim",
  "system",
  "sistem",
  "official",
  "resmi",
  "staff",
  "root",
  "deleted",
  "okur",
  "new_user",
  "user",
  "api",
  "login",
  "register",
  "signup",
  "signin",
  "explore",
  "studio",
  "settings",
  "wallet",
  "messages",
  "notifications",
  "library",
  "clubs",
  "codys",
  "leaderboard",
  "quote-studio",
  "quotestudio",
  "about",
  "privacy",
  "terms",
  "rules",
  "contact",
  "store",
  "wrapped",
  "challenges",
  "discussions",
  "discussion",
  "story",
  "stories",
  "read",
  "playlist",
]);

function normalizeUsernameSlug(raw) {
  return String(raw || "")
    .trim()
    .toLowerCase()
    .replace(/^@+/, "")
    .replace(/\s+/g, "");
}

function validateUsernameSlug(raw) {
  const slug = normalizeUsernameSlug(raw);
  if (!slug || slug.length < USERNAME_MIN_LENGTH || slug.length > USERNAME_MAX_LENGTH) {
    return { valid: false, slug, reason: "invalid_format" };
  }
  if (!USERNAME_SLUG_REGEX.test(slug) || slug.includes("..")) {
    return { valid: false, slug, reason: "invalid_format" };
  }
  if (RESERVED_USERNAME_SLUGS.has(slug)) {
    return { valid: false, slug, reason: "reserved" };
  }
  return { valid: true, slug, reason: null };
}

function sanitizeBaseForSuggestions(rawSlug) {
  let base = String(rawSlug || "")
    .toLowerCase()
    .replace(/^@+/, "")
    .replace(/ğ/g, "g")
    .replace(/ü/g, "u")
    .replace(/ş/g, "s")
    .replace(/ı/g, "i")
    .replace(/ö/g, "o")
    .replace(/ç/g, "c")
    .replace(/[^a-z0-9._]/g, "")
    .replace(/\.{2,}/g, ".")
    .replace(/^[._]+|[._]+$/g, "");
  if (base.length < 3) base = "reader";
  if (base.length > 16) base = base.slice(0, 16).replace(/[._]+$/, "");
  return base;
}

async function generateSuggestions(db, baseRaw, excludeUid) {
  const base = sanitizeBaseForSuggestions(baseRaw);
  const year = String(new Date().getFullYear()).slice(-2);
  const rand2 = Math.floor(10 + Math.random() * 89);
  const rand3 = Math.floor(100 + Math.random() * 899);
  const candidates = [
    `${base}_${year}`,
    `${base}.${rand2}`,
    `${base}_reads`,
    `${base}${rand3}`,
    `the_${base}`,
  ]
    .map((c) => normalizeUsernameSlug(c))
    .filter((c) => validateUsernameSlug(c).valid);

  const uniqueCandidates = [...new Set(candidates)];
  if (uniqueCandidates.length === 0) return [];

  const refs = uniqueCandidates.map((s) => db.collection("usernames").doc(s));
  const snaps = await db.getAll(...refs);
  const available = [];
  for (let i = 0; i < snaps.length; i++) {
    const snap = snaps[i];
    if (!snap.exists || (excludeUid && snap.data()?.uid === excludeUid)) {
      available.push(uniqueCandidates[i]);
      if (available.length >= 3) break;
    }
  }
  return available;
}

async function checkUsernameAvailabilityLogic(db, rawUsername, requesterUid = null) {
  const check = validateUsernameSlug(rawUsername);
  if (!check.valid) {
    const suggestions =
      check.reason === "reserved"
        ? await generateSuggestions(db, check.slug, requesterUid)
        : [];
    return {
      available: false,
      slug: check.slug,
      reason: check.reason,
      suggestions,
    };
  }

  const slug = check.slug;
  const regSnap = await db.collection("usernames").doc(slug).get();
  if (regSnap.exists) {
    const ownerUid = String(regSnap.data()?.uid || "");
    if (requesterUid && ownerUid === requesterUid) {
      return { available: true, slug, reason: null, suggestions: [] };
    }
    const suggestions = await generateSuggestions(db, slug, requesterUid);
    return { available: false, slug, reason: "taken", suggestions };
  }

  // Also check legacy users collection in case backfill hasn't run yet for an older account
  const [legacyAtSnap, legacyLowerSnap] = await Promise.all([
    db.collection("users").where("username", "==", `@${slug}`).limit(2).get(),
    db.collection("users").where("username_lowercase", "==", slug).limit(2).get(),
  ]);
  const conflictDoc = [...legacyAtSnap.docs, ...legacyLowerSnap.docs].find(
    (d) => d.id !== requesterUid && d.data()?.isDeleted !== true,
  );
  if (conflictDoc) {
    const suggestions = await generateSuggestions(db, slug, requesterUid);
    return { available: false, slug, reason: "taken", suggestions };
  }

  return { available: true, slug, reason: null, suggestions: [] };
}

async function claimUsernameTransaction(db, uid, rawUsername, { isAdmin = false } = {}) {
  const check = validateUsernameSlug(rawUsername);
  if (!check.valid) {
    return { ok: false, reason: check.reason, slug: check.slug };
  }
  const newSlug = check.slug;
  const newHandle = `@${newSlug}`;

  // Pre-check legacy users collection outside transaction to guard un-migrated accounts
  const legacySnap = await db
    .collection("users")
    .where("username", "==", newHandle)
    .limit(2)
    .get();
  const legacyConflict = legacySnap.docs.find(
    (d) => d.id !== uid && d.data()?.isDeleted !== true,
  );
  if (legacyConflict) {
    // Opportunistically claim registry entry for the legacy owner so future checks are O(1)
    await db
      .collection("usernames")
      .doc(newSlug)
      .set(
        {
          uid: legacyConflict.id,
          username: newHandle,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        },
        { merge: true },
      )
      .catch(() => {});
    return { ok: false, reason: "taken", slug: newSlug };
  }

  const userRef = db.collection("users").doc(uid);
  const newRegRef = db.collection("usernames").doc(newSlug);

  const txResult = await db.runTransaction(async (tx) => {
    const [userSnap, newRegSnap] = await Promise.all([
      tx.get(userRef),
      tx.get(newRegRef),
    ]);

    const userData = userSnap.exists ? userSnap.data() || {} : {};
    const currentSlug = normalizeUsernameSlug(
      userData.username_lowercase || userData.username || "",
    );

    // Ownership check on target slug
    if (newRegSnap.exists && String(newRegSnap.data()?.uid || "") !== uid) {
      return { ok: false, reason: "taken", slug: newSlug };
    }

    // No-op if already owns exact normalized handle
    if (currentSlug === newSlug && userData.username === newHandle && userData.username_lowercase === newSlug) {
      if (!newRegSnap.exists) {
        tx.set(newRegRef, {
          uid,
          username: newHandle,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      }
      return { ok: true, slug: newSlug, username: newHandle, unchanged: true };
    }

    // Enforce 14-day cooldown for subsequent changes (skip for admins, initial setup, or empty current handle)
    const isInitialSetup =
      userData.isProfileSetupDone !== true || !currentSlug || currentSlug === "okur" || currentSlug === "new_user";
    if (!isAdmin && !isInitialSetup && userData.usernameLastChangedAt) {
      const lastChanged =
        typeof userData.usernameLastChangedAt.toDate === "function"
          ? userData.usernameLastChangedAt.toDate()
          : new Date(userData.usernameLastChangedAt);
      const msElapsed = Date.now() - lastChanged.getTime();
      const cooldownMs = USERNAME_COOLDOWN_DAYS * 24 * 60 * 60 * 1000;
      if (!Number.isNaN(msElapsed) && msElapsed < cooldownMs) {
        const remainingDays = Math.ceil((cooldownMs - msElapsed) / (24 * 60 * 60 * 1000));
        return { ok: false, reason: "cooldown", remainingDays, slug: newSlug };
      }
    }

    // Check old registry doc before mutating
    let oldRegRef = null;
    let oldRegSnap = null;
    if (currentSlug && currentSlug !== newSlug) {
      oldRegRef = db.collection("usernames").doc(currentSlug);
      oldRegSnap = await tx.get(oldRegRef);
    }

    const nowTs = admin.firestore.FieldValue.serverTimestamp();

    // Claim new registry entry
    tx.set(newRegRef, {
      uid,
      username: newHandle,
      updatedAt: nowTs,
    });

    // Release old registry entry if owned by this uid
    if (oldRegRef && oldRegSnap && oldRegSnap.exists && String(oldRegSnap.data()?.uid || "") === uid) {
      tx.delete(oldRegRef);
    }

    // Update user profile doc
    const userUpdates = {
      username: newHandle,
      username_lowercase: newSlug,
      updatedAt: nowTs,
    };
    if (!isInitialSetup && currentSlug && currentSlug !== newSlug) {
      userUpdates.usernameLastChangedAt = nowTs;
    }

    if (userSnap.exists) {
      tx.update(userRef, userUpdates);
    } else {
      tx.set(userRef, userUpdates, { merge: true });
    }

    // Mirror onto public user_stats doc
    const statsRef = db.collection("user_stats").doc(uid);
    tx.set(
      statsRef,
      {
        username: newSlug,
        username_lowercase: newSlug,
        updatedAt: nowTs,
      },
      { merge: true },
    );

    return { ok: true, slug: newSlug, username: newHandle };
  });

  return txResult;
}

async function releaseUsernamesForUid(db, uid) {
  try {
    const snap = await db.collection("usernames").where("uid", "==", uid).get();
    if (!snap.empty) {
      const batch = db.batch();
      for (const docSnap of snap.docs) {
        batch.delete(docSnap.ref);
      }
      await batch.commit();
    }
  } catch (err) {
    console.warn("releaseUsernamesForUid warning:", err?.message || err);
  }
}

async function backfillUsernameRegistryLogic(db) {
  let processed = 0;
  let claimed = 0;
  let deduplicated = 0;
  let skipped = 0;

  let lastDoc = null;
  let keepGoing = true;
  while (keepGoing) {
    let q = db.collection("users").orderBy("createdAt", "asc").limit(200);
    if (lastDoc) q = q.startAfter(lastDoc);
    const snap = await q.get();
    if (snap.empty) break;

    for (const userDoc of snap.docs) {
      processed++;
      const data = userDoc.data() || {};
      if (data.isDeleted === true) {
        skipped++;
        continue;
      }
      const raw = data.username_lowercase || data.username || "";
      let slug = normalizeUsernameSlug(raw);
      if (!slug || slug === "deleted") {
        skipped++;
        continue;
      }

      // Preserve official codex_library_official account on @codex
      const isOfficialAccount = userDoc.id === "codex_library_official";
      if (!isOfficialAccount && !validateUsernameSlug(slug).valid) {
        slug = sanitizeBaseForSuggestions(slug);
      }

      let finalSlug = slug;
      let suffix = 2;
      while (true) {
        const regRef = db.collection("usernames").doc(finalSlug);
        const existing = await regRef.get();
        if (!existing.exists || existing.data()?.uid === userDoc.id) {
          await regRef.set({
            uid: userDoc.id,
            username: `@${finalSlug}`,
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
          if (
            data.username !== `@${finalSlug}` ||
            data.username_lowercase !== finalSlug
          ) {
            await userDoc.ref.update({
              username: `@${finalSlug}`,
              username_lowercase: finalSlug,
            });
            await db.collection("user_stats").doc(userDoc.id).set(
              { username: finalSlug, username_lowercase: finalSlug },
              { merge: true },
            );
            if (finalSlug !== slug) deduplicated++;
          }
          claimed++;
          break;
        }
        finalSlug = `${slug.slice(0, 19)}_${suffix}`;
        suffix++;
      }
    }

    lastDoc = snap.docs[snap.docs.length - 1];
    keepGoing = snap.docs.length === 200;
  }

  return { processed, claimed, deduplicated, skipped };
}

module.exports = {
  USERNAME_MIN_LENGTH,
  USERNAME_MAX_LENGTH,
  USERNAME_COOLDOWN_DAYS,
  RESERVED_USERNAME_SLUGS,
  normalizeUsernameSlug,
  validateUsernameSlug,
  checkUsernameAvailabilityLogic,
  claimUsernameTransaction,
  releaseUsernamesForUid,
  backfillUsernameRegistryLogic,
};
