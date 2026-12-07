"use client";

import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  query,
  runTransaction,
  serverTimestamp,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { db, functions } from "./firebase-client";

export const USERNAME_MIN_LENGTH = 4;
export const USERNAME_MAX_LENGTH = 24;
export const USERNAME_SLUG_REGEX = /^[a-z0-9][a-z0-9._]{2,22}[a-z0-9]$/;

export const RESERVED_USERNAME_SLUGS = new Set([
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

export function normalizeCanonicalUsernameSlug(raw: string): string {
  return String(raw || "")
    .trim()
    .toLowerCase()
    .replace(/^@+/, "")
    .replace(/\s+/g, "");
}

export function validateUsernameFormat(raw: string): {
  valid: boolean;
  slug: string;
  reason: "invalid_format" | "reserved" | null;
} {
  const slug = normalizeCanonicalUsernameSlug(raw);
  if (
    !slug ||
    slug.length < USERNAME_MIN_LENGTH ||
    slug.length > USERNAME_MAX_LENGTH
  ) {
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

export interface UsernameAvailabilityResult {
  available: boolean;
  slug: string;
  reason: "invalid_format" | "reserved" | "taken" | "error" | null;
  suggestions: string[];
}

function buildLocalSuggestions(rawSlug: string): string[] {
  const base = rawSlug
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
    .replace(/^[._]+|[._]+$/g, "")
    .slice(0, 15) || "reader";
  const yr = String(new Date().getFullYear()).slice(-2);
  const rand = Math.floor(10 + Math.random() * 89);
  return [`${base}_${yr}`, `${base}.${rand}`, `${base}_reads`].filter(
    (s) => validateUsernameFormat(s).valid
  );
}

export async function checkUsernameAvailability(
  rawUsername: string,
  requesterUid?: string | null
): Promise<UsernameAvailabilityResult> {
  const check = validateUsernameFormat(rawUsername);
  if (!check.valid) {
    return {
      available: false,
      slug: check.slug,
      reason: check.reason,
      suggestions:
        check.reason === "reserved" ? buildLocalSuggestions(check.slug) : [],
    };
  }

  const slug = check.slug;

  // Primary path: Cloud Function callable (checks registry + legacy users securely)
  try {
    const fn = httpsCallable<
      { username: string },
      {
        available: boolean;
        slug: string;
        reason: "invalid_format" | "reserved" | "taken" | null;
        suggestions?: string[];
      }
    >(functions, "checkUsernameAvailability");
    const res = await fn({ username: slug });
    return {
      available: Boolean(res.data?.available),
      slug: res.data?.slug || slug,
      reason: res.data?.reason || null,
      suggestions: Array.isArray(res.data?.suggestions)
        ? res.data.suggestions
        : [],
    };
  } catch {
    // Fallback when function is not yet deployed: O(1) usernames/{slug} lookup
  }

  try {
    const regSnap = await getDoc(doc(db, "usernames", slug));
    if (regSnap.exists()) {
      const ownerUid = String(regSnap.data()?.uid || "");
      if (requesterUid && ownerUid === requesterUid) {
        return { available: true, slug, reason: null, suggestions: [] };
      }
      return {
        available: false,
        slug,
        reason: "taken",
        suggestions: buildLocalSuggestions(slug),
      };
    }

    // If signed in, also check legacy users collection
    if (requesterUid) {
      const [atSnap, lowSnap] = await Promise.all([
        getDocs(
          query(
            collection(db, "users"),
            where("username", "==", `@${slug}`),
            limit(2)
          )
        ),
        getDocs(
          query(
            collection(db, "users"),
            where("username_lowercase", "==", slug),
            limit(2)
          )
        ),
      ]);
      const conflict = [...atSnap.docs, ...lowSnap.docs].find(
        (d) => d.id !== requesterUid && d.data()?.isDeleted !== true
      );
      if (conflict) {
        return {
          available: false,
          slug,
          reason: "taken",
          suggestions: buildLocalSuggestions(slug),
        };
      }
    }

    return { available: true, slug, reason: null, suggestions: [] };
  } catch {
    return { available: false, slug, reason: "error", suggestions: [] };
  }
}

export interface ClaimUsernameResult {
  ok: boolean;
  slug: string;
  username?: string;
  reason?: "invalid_format" | "reserved" | "taken" | "cooldown" | "error";
  remainingDays?: number;
}

export async function claimUniqueUsername(
  uid: string,
  rawUsername: string
): Promise<ClaimUsernameResult> {
  const check = validateUsernameFormat(rawUsername);
  if (!check.valid) {
    return { ok: false, slug: check.slug, reason: check.reason || "invalid_format" };
  }
  const newSlug = check.slug;
  const newHandle = `@${newSlug}`;

  // Primary path: Server-side atomic transaction callable
  try {
    const fn = httpsCallable<
      { username: string },
      { ok: boolean; slug: string; username: string }
    >(functions, "claimUsername");
    const res = await fn({ username: newSlug });
    if (res.data?.ok) {
      return { ok: true, slug: res.data.slug, username: res.data.username };
    }
  } catch (err: unknown) {
    const rec = err as { code?: string; message?: string };
    const msg = String(rec?.message || "");
    const code = String(rec?.code || "");
    if (msg.includes("username-taken") || code.includes("already-exists")) {
      return { ok: false, slug: newSlug, reason: "taken" };
    }
    if (msg.includes("username-reserved")) {
      return { ok: false, slug: newSlug, reason: "reserved" };
    }
    if (msg.includes("username-cooldown")) {
      const m = msg.match(/username-cooldown:(\d+)/);
      return {
        ok: false,
        slug: newSlug,
        reason: "cooldown",
        remainingDays: m ? Number(m[1]) : 14,
      };
    }
    if (msg.includes("username-invalid")) {
      return { ok: false, slug: newSlug, reason: "invalid_format" };
    }
    // Only fall back to client transaction if function itself isn't deployed/reachable
  }

  // Atomic Firestore Transaction fallback (enforced by firestore.rules usernames/{slug})
  try {
    const userRef = doc(db, "users", uid);
    const newRegRef = doc(db, "usernames", newSlug);

    const txRes = await runTransaction(db, async (tx) => {
      const [userSnap, newRegSnap] = await Promise.all([
        tx.get(userRef),
        tx.get(newRegRef),
      ]);

      const userData = userSnap.exists()
        ? (userSnap.data() as Record<string, unknown>)
        : {};
      const currentSlug = normalizeCanonicalUsernameSlug(
        String(userData.username_lowercase || userData.username || "")
      );

      if (newRegSnap.exists() && String(newRegSnap.data()?.uid || "") !== uid) {
        return { ok: false as const, slug: newSlug, reason: "taken" as const };
      }

      const isInitial =
        userData.isProfileSetupDone !== true ||
        !currentSlug ||
        currentSlug === "okur" ||
        currentSlug === "new_user";

      const isAdmin =
        userData.isAdmin === true || userData.role === "admin";

      if (!isAdmin && !isInitial && userData.usernameLastChangedAt) {
        const rawTs = userData.usernameLastChangedAt as { toDate?: () => Date };
        const lastDate =
          typeof rawTs?.toDate === "function"
            ? rawTs.toDate()
            : new Date(String(rawTs));
        const ms = Date.now() - lastDate.getTime();
        const cooldownMs = 14 * 24 * 60 * 60 * 1000;
        if (!Number.isNaN(ms) && ms < cooldownMs) {
          return {
            ok: false as const,
            slug: newSlug,
            reason: "cooldown" as const,
            remainingDays: Math.ceil((cooldownMs - ms) / (24 * 60 * 60 * 1000)),
          };
        }
      }

      let oldRegRef = null;
      let oldRegSnap = null;
      if (currentSlug && currentSlug !== newSlug) {
        oldRegRef = doc(db, "usernames", currentSlug);
        oldRegSnap = await tx.get(oldRegRef);
      }

      const nowTs = serverTimestamp();
      if (!newRegSnap.exists()) {
        tx.set(newRegRef, {
          uid,
          username: newHandle,
          updatedAt: nowTs,
        });
      }

      if (
        oldRegRef &&
        oldRegSnap &&
        oldRegSnap.exists() &&
        String(oldRegSnap.data()?.uid || "") === uid
      ) {
        tx.delete(oldRegRef);
      }

      const updates: Record<string, unknown> = {
        username: newHandle,
        username_lowercase: newSlug,
        updatedAt: nowTs,
      };
      if (!isInitial && currentSlug && currentSlug !== newSlug) {
        updates.usernameLastChangedAt = nowTs;
      }

      if (userSnap.exists()) {
        tx.update(userRef, updates);
      } else {
        tx.set(userRef, updates, { merge: true });
      }

      tx.set(
        doc(db, "user_stats", uid),
        {
          username: newSlug,
          username_lowercase: newSlug,
          updatedAt: nowTs,
        },
        { merge: true }
      );

      return { ok: true as const, slug: newSlug, username: newHandle };
    });

    return txRes;
  } catch (err: unknown) {
    console.error("[UsernameService] claimUniqueUsername failed:", err);
    return { ok: false, slug: newSlug, reason: "error" };
  }
}
