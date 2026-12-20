import type { User } from "firebase/auth";

export interface UserProfileDoc {
  name?: string;
  username?: string;
  username_lowercase?: string;
  profilePic?: string;
  coverPic?: string;
  bio?: string;
  title?: string;
  writingStyle?: string;
  birthDate?: string;
  instagram?: string;
  twitter?: string;
  tiktok?: string;
  customUrl?: string;
  customUrlTitle?: string;
  location?: string;
  city?: string;
  country?: string;
  gender?: string;
  age?: number;
  language?: string;
  contentLanguage?: string;
  isAdultMode?: boolean;
  deviceLanguage?: string;
  platform?: string;
  role?: string;
  joinIndex?: number;
  isAdmin?: boolean;
  isPremium?: boolean;
  premiumExpiryDate?: unknown;
  isVerified?: boolean;
  isFounder?: boolean;
  isFoundingAuthor?: boolean;
  foundingAuthorNumber?: number | null;
  foundingAuthorStatus?: "none" | "pending" | "approved" | "rejected" | "revoked" | string;
  foundingAuthorApprovedAt?: unknown;
  isSubscribedAuthor?: boolean;
  verificationRequested?: boolean;
  subscriptionRequested?: boolean;
  subscriptionPrice?: number;
  subscriptionPriceCoins?: number;
  subscriptionBenefits?: string[];
  xp?: number;
  isDeleted?: boolean;
  isBanned?: boolean;
  bannedReason?: string;
  bannedUntil?: unknown;
  hideFollowLists?: boolean;
  isMinor?: boolean;
  isProfileSetupDone?: boolean;
  codexCoins?: number;
  trPaidCoins?: number;
  usdPaidCoins?: number;
  bonusCoins?: number;
  unreadCount?: number;
  unreadMessagesCount?: number;
  followerCount?: number;
  genres?: string[];
  blockedUsers?: string[];
  unlockedChapters?: Record<string, unknown>;
  stats?: Record<string, number>;
}

export function parseTimestampMs(raw: unknown): number | null {
  if (raw == null) return null;
  if (typeof raw === "number") {
    if (!Number.isFinite(raw) || raw <= 0) return null;
    return raw > 1e11 ? raw : raw * 1000;
  }
  if (typeof raw === "string") {
    const parsed = Date.parse(raw);
    return Number.isFinite(parsed) ? parsed : null;
  }
  if (raw instanceof Date) {
    const ms = raw.getTime();
    return Number.isFinite(ms) ? ms : null;
  }
  if (typeof raw === "object") {
    const obj = raw as {
      toMillis?: () => number;
      toDate?: () => Date;
      seconds?: number;
      _seconds?: number;
    };
    if (typeof obj.toMillis === "function") {
      const ms = obj.toMillis();
      return Number.isFinite(ms) ? ms : null;
    }
    if (typeof obj.toDate === "function") {
      const ms = obj.toDate().getTime();
      return Number.isFinite(ms) ? ms : null;
    }
    const secs =
      typeof obj.seconds === "number"
        ? obj.seconds
        : typeof obj._seconds === "number"
          ? obj._seconds
          : null;
    if (secs !== null && Number.isFinite(secs)) {
      return secs * 1000;
    }
  }
  return null;
}

export function isActivePremiumUser(
  data?:
    | { isPremium?: unknown; premiumExpiryDate?: unknown }
    | Record<string, unknown>
    | null,
): boolean {
  if (!data || data.isPremium !== true) return false;
  if (data.premiumExpiryDate === undefined || data.premiumExpiryDate === null) {
    return true;
  }
  const expiryMs = parseTimestampMs(data.premiumExpiryDate);
  return expiryMs !== null && expiryMs > Date.now();
}

export function isPioneerMember(
  data?:
    | { isFounder?: unknown; joinIndex?: unknown }
    | Record<string, unknown>
    | null,
): boolean {
  if (!data) return false;
  if (data.isFounder === true) return true;
  const idx = Number(data.joinIndex ?? 0);
  return Number.isFinite(idx) && idx > 0 && idx <= 1000;
}

/**
 * Verified Founding Author (First 100 Verified Authors Program).
 * Strictly separate from legacy `isFounder` / `isPioneerMember` (first 1,000 members).
 */
export function isFoundingAuthorUser(
  data?:
    | { isFoundingAuthor?: unknown }
    | Record<string, unknown>
    | null,
): boolean {
  return Boolean(data && data.isFoundingAuthor === true);
}

/**
 * Returns true if the user enjoys an ad-free browsing experience across Codex Web:
 * active Codex Premium subscribers OR Verified Founding Authors (First 100).
 */
export function isAdFreeUser(
  data?:
    | {
        isPremium?: unknown;
        premiumExpiryDate?: unknown;
        isFoundingAuthor?: unknown;
      }
    | Record<string, unknown>
    | null,
): boolean {
  return isActivePremiumUser(data) || isFoundingAuthorUser(data);
}

export function generateKeywords(name: string): string[] {
  const lower = name.trim().toLowerCase();
  if (!lower) return [];
  const words = lower.split(/\s+/).filter(Boolean);
  const keywords = new Set<string>();
  for (const w of [lower, ...words]) {
    let prefix = "";
    for (const ch of w) {
      prefix += ch;
      keywords.add(prefix);
    }
  }
  return Array.from(keywords).slice(0, 60);
}

export function baseUserStats(): Record<string, number> {
  return {
    followers: 0,
    following: 0,
    works: 0,
    words: 0,
    books: 0,
    chapters: 0,
    ratings: 0,
    comments: 0,
    valid_chapters: 0,
    streak: 0,
    library_count: 0,
    written_words: 0,
    earnedCoins: 0,
  };
}

export function formatEmailToName(emailPart: string): string {
  if (!emailPart) return "";
  let cleaned = emailPart.replace(/\d+$/, "");
  if (!cleaned) cleaned = emailPart;
  cleaned = cleaned.replace(/[._\-+]/g, " ").trim();
  const words = cleaned.split(/\s+/).filter(Boolean);
  const formatted = words
    .map((w) => w[0].toUpperCase() + w.slice(1).toLowerCase())
    .join(" ");
  return formatted || emailPart;
}

export function normalizeUsernameSlug(raw: string): string {
  return raw
    .trim()
    .toLowerCase()
    .replace(/^@+/, "")
    .replace(/\s+/g, "");
}

export function calculateAgeFromBirthDate(birthDateIso?: string): number | null {
  if (!birthDateIso) return null;
  const trimmed = birthDateIso.trim();
  let parsed: Date;
  const isoDateOnly = trimmed.match(/^(\d{4})-(\d{2})-(\d{2})$/);
  const dmyMatch = trimmed.match(/^(\d{1,2})\/(\d{1,2})\/(\d{4})$/);
  if (isoDateOnly) {
    parsed = new Date(
      Number(isoDateOnly[1]),
      Number(isoDateOnly[2]) - 1,
      Number(isoDateOnly[3])
    );
  } else if (dmyMatch) {
    parsed = new Date(
      Number(dmyMatch[3]),
      Number(dmyMatch[2]) - 1,
      Number(dmyMatch[1])
    );
  } else {
    parsed = new Date(trimmed);
  }
  if (Number.isNaN(parsed.getTime())) return null;
  const year = parsed.getFullYear();
  if (year < 1900) return null;
  const now = new Date();
  if (parsed.getTime() > now.getTime()) return null;
  let age = now.getFullYear() - year;
  const mDiff = now.getMonth() - parsed.getMonth();
  if (mDiff < 0 || (mDiff === 0 && now.getDate() < parsed.getDate())) {
    age -= 1;
  }
  return age;
}

export function isAgeAtLeast13(birthDateIso?: string): boolean {
  const age = calculateAgeFromBirthDate(birthDateIso);
  return age !== null && age >= 13 && age <= 125;
}

export function getMaxBirthDateIsoFor13Plus(): string {
  const now = new Date();
  const y = now.getFullYear() - 13;
  const m = String(now.getMonth() + 1).padStart(2, "0");
  const d = String(now.getDate()).padStart(2, "0");
  return `${y}-${m}-${d}`;
}

export function computePasswordStrength(password: string): 0 | 1 | 2 | 3 | 4 {
  if (!password) return 0;
  let score = 0;
  if (password.length >= 6) score += 1;
  if (password.length >= 10) score += 1;
  if (/[A-Z]/.test(password) && /[a-z]/.test(password)) score += 1;
  if (/\d/.test(password) && /[^A-Za-z0-9]/.test(password)) score += 1;
  else if (/\d/.test(password) && password.length >= 8) score += 1;
  return Math.min(4, score) as 0 | 1 | 2 | 3 | 4;
}

export function checkUserOnboardingState(
  user: User | null,
  profile: UserProfileDoc | null
): {
  needsEmailVerification: boolean;
  needsProfileCompletion: boolean;
} {
  if (!user) {
    return {
      needsEmailVerification: false,
      needsProfileCompletion: false,
    };
  }

  const isSocial = user.providerData.some(
    (p) => p.providerId === "google.com" || p.providerId === "apple.com"
  );
  const isEmailOnly =
    !isSocial && user.providerData.some((p) => p.providerId === "password");
  if (isEmailOnly && !user.emailVerified) {
    return {
      needsEmailVerification: true,
      needsProfileCompletion: false,
    };
  }

  if (!profile) {
    return {
      needsEmailVerification: false,
      needsProfileCompletion: true,
    };
  }

  // Explicitly unfinished signup (e.g., brand-new Google/Apple account): ALWAYS require Step 2!
  if (profile.isProfileSetupDone === false) {
    return {
      needsEmailVerification: false,
      needsProfileCompletion: true,
    };
  }

  if (profile.isProfileSetupDone === true) {
    return {
      needsEmailVerification: false,
      needsProfileCompletion: false,
    };
  }

  // Legacy accounts created before `isProfileSetupDone` existed
  const rawUsername = String(profile.username || "").trim();
  const hasUsername =
    rawUsername.length > 0 &&
    !rawUsername.includes("user_") &&
    rawUsername !== "@okur" &&
    rawUsername !== "@new_user";

  const rawName = String(profile.name || "").trim();
  const hasName =
    rawName.length > 0 &&
    rawName.toLowerCase() !== "user" &&
    !rawName.toLowerCase().startsWith("user_") &&
    rawName !== "Okur" &&
    rawName !== "Codex Üyesi";

  return {
    needsEmailVerification: false,
    needsProfileCompletion: !(hasName && hasUsername),
  };
}

export function extractAuthErrorCode(err: unknown): string {
  if (!err || typeof err !== "object") return "";
  const rec = err as { code?: unknown; message?: unknown };
  if (typeof rec.code === "string" && rec.code) return rec.code;
  if (typeof rec.message === "string") {
    const match = rec.message.match(/auth\/[a-z0-9-]+/i);
    if (match) return match[0].toLowerCase();
  }
  return "";
}

export function formatFirebaseAuthError(
  err: unknown,
  provider: "google" | "apple" | "email",
  hostname: string,
  t: (key: string, fallback?: string, vars?: Record<string, string | number>) => string
): string {
  const code = extractAuthErrorCode(err);

  if (code === "auth/unauthorized-domain") {
    return t(
      "webAuthUnauthorizedDomain",
      'Domain "{host}" is not in Firebase Authentication Authorized Domains. Add it in Firebase Console or test on the live domain.',
      { host: hostname || "localhost" }
    );
  }
  if (code === "auth/operation-not-allowed") {
    if (provider === "apple") {
      return t(
        "webAuthAppleDisabled",
        "Apple Sign-In is not enabled in Firebase Authentication settings yet."
      );
    }
    return t(
      "webAuthMethodDisabled",
      "This sign-in method is not enabled in Firebase Console."
    );
  }
  if (code === "auth/popup-closed-by-user") {
    return provider === "apple"
      ? t("webAuthApplePopupClosed", "Apple sign-in window was closed.")
      : t("webAuthGooglePopupClosed", "Google sign-in window was closed.");
  }
  if (code === "auth/popup-blocked") {
    return t(
      "webAuthPopupBlocked",
      "Popup blocked by your browser. Please allow popups for this site."
    );
  }
  if (code === "auth/cancelled-popup-request") {
    return t(
      "webAuthPopupCancelled",
      "Previous sign-in popup was cancelled, please click again."
    );
  }
  if (code === "auth/account-exists-with-different-credential") {
    return t(
      "webAuthDifferentCredential",
      "An account already exists with this email using a different sign-in method."
    );
  }
  if (code === "auth/email-already-in-use") {
    return t("emailAlreadyInUse", "Email already in use.");
  }
  if (code === "auth/weak-password") {
    return t("weakPassword", "Password too weak.");
  }
  if (code === "auth/invalid-email") {
    return t("invalidEmail", "You entered an invalid email address.");
  }
  if (code === "auth/user-not-found") {
    return t("userNotFound", "No account found with this email address.");
  }
  if (
    code === "auth/invalid-credential" ||
    code === "auth/wrong-password"
  ) {
    return t("passwordWrong", "Incorrect email or password.");
  }
  if (code === "auth/too-many-requests") {
    return t(
      "authTooManyRequests",
      "Too many attempts. Please wait a moment and try again."
    );
  }
  if (code === "auth/requires-recent-login") {
    return t(
      "authRequiresRecentLogin",
      "For your security, please sign in again to continue."
    );
  }
  if (code === "auth/provider-already-linked") {
    return t(
      "authProviderAlreadyLinked",
      "This sign-in method is already linked to your account."
    );
  }
  if (code === "auth/credential-already-in-use") {
    return t(
      "emailAlreadyInUse",
      "This credential is already linked to another account."
    );
  }
  if (code === "auth/network-request-failed") {
    return t(
      "webAuthNetworkError",
      "Network connection failed. Please check your internet connection."
    );
  }

  const rawMsg = err instanceof Error ? err.message : "";
  return t("loginFailed", "Login failed: {error}", {
    error: code || rawMsg || "Auth error",
  });
}
