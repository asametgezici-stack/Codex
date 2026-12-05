import type { User } from "firebase/auth";

export interface UserProfileDoc {
  name?: string;
  username?: string;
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
  isVerified?: boolean;
  isFounder?: boolean;
  verificationRequested?: boolean;
  subscriptionRequested?: boolean;
  subscriptionPrice?: number;
  isDeleted?: boolean;
  isProfileSetupDone?: boolean;
  codexCoins?: number;
  followerCount?: number;
  genres?: string[];
  blockedUsers?: string[];
  unlockedChapters?: Record<string, unknown>;
  stats?: Record<string, number>;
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
  const parsed = new Date(birthDateIso);
  if (Number.isNaN(parsed.getTime())) return null;
  const now = new Date();
  let age = now.getFullYear() - parsed.getFullYear();
  const mDiff = now.getMonth() - parsed.getMonth();
  if (mDiff < 0 || (mDiff === 0 && now.getDate() < parsed.getDate())) {
    age -= 1;
  }
  return age;
}

export function isAgeAtLeast13(birthDateIso?: string): boolean {
  const age = calculateAgeFromBirthDate(birthDateIso);
  return age !== null && age >= 13;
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

  const isEmailUser = user.providerData.some(
    (p) => p.providerId === "password"
  );
  if (isEmailUser && !user.emailVerified) {
    return {
      needsEmailVerification: true,
      needsProfileCompletion: false,
    };
  }

  const isDone = profile?.isProfileSetupDone === true;
  const rawUsername = String(profile?.username || "").trim();
  const hasUsername =
    rawUsername.length > 0 &&
    !rawUsername.includes("user_") &&
    rawUsername !== "@okur" &&
    rawUsername !== "@new_user";

  const rawName = String(profile?.name || "").trim();
  const hasName =
    rawName.length > 0 &&
    rawName.toLowerCase() !== "user" &&
    !rawName.toLowerCase().startsWith("user_") &&
    rawName !== "Okur" &&
    rawName !== "Codex Üyesi";

  const canProceed = isDone || (hasName && hasUsername);
  return {
    needsEmailVerification: false,
    needsProfileCompletion: !canProceed,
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
    return `"${hostname || "localhost"}" alan adı Firebase Authentication → Authorized Domains listesinde ekli değil. Canlı domain (codexstories.com) üzerinde çalışır; yerelde test etmek için Firebase Console'dan "${hostname || "localhost"}" adresini ekleyin.`;
  }
  if (code === "auth/operation-not-allowed") {
    if (provider === "apple") {
      return "Apple Web OAuth Code Flow henüz Firebase Console → Authentication → Sign-in method → Apple ayarlarında aktif değil (Services ID + Team ID + Key ID + .p8 anahtarı gerekli).";
    }
    return "Bu giriş yöntemi Firebase Console üzerinde etkinleştirilmemiş.";
  }
  if (code === "auth/popup-closed-by-user") {
    return provider === "apple"
      ? "Apple giriş penceresi kullanıcı tarafından kapatıldı."
      : "Google giriş penceresi kullanıcı tarafından kapatıldı.";
  }
  if (code === "auth/popup-blocked") {
    return "Tarayıcı açılır pencereyi engelledi. Lütfen açılır pencerelere izin verin.";
  }
  if (code === "auth/cancelled-popup-request") {
    return "Önceki giriş penceresi iptal edildi, lütfen tekrar tıklayın.";
  }
  if (code === "auth/account-exists-with-different-credential") {
    return "Bu e-posta adresi farklı bir giriş yöntemiyle (ör. e-posta/şifre) zaten kayıtlı.";
  }
  if (code === "auth/email-already-in-use") {
    return t("emailAlreadyInUse", "Bu e-posta adresi zaten başka bir hesap tarafından kullanılıyor.");
  }
  if (code === "auth/weak-password") {
    return t("weakPassword", "Şifre çok zayıf. Lütfen en az 6 karakter girin.");
  }
  if (code === "auth/invalid-email") {
    return t("invalidEmail", "Geçersiz bir e-posta adresi girdiniz.");
  }
  if (
    code === "auth/invalid-credential" ||
    code === "auth/wrong-password" ||
    code === "auth/user-not-found"
  ) {
    return t("passwordWrong", "E-posta veya şifre hatalı.");
  }
  if (code === "auth/network-request-failed") {
    return "Ağ bağlantısı kurulamadı. İnternet bağlantınızı ve tarayıcı eklentilerini kontrol edin.";
  }

  const rawMsg = err instanceof Error ? err.message : "";
  return t("loginFailed", "Giriş başarısız", {
    error: code || rawMsg || "Auth error",
  });
}
