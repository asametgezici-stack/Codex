"use client";

import React, {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useRef,
  useState,
} from "react";
import {
  getAdditionalUserInfo,
  getRedirectResult,
  GoogleAuthProvider,
  OAuthProvider,
  onAuthStateChanged,
  signInWithPopup,
  signInWithRedirect,
  signOut,
  User,
} from "firebase/auth";
import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  onSnapshot,
  query,
  serverTimestamp,
  setDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { auth, db, functions } from "@/lib/firebase-client";
import {
  baseUserStats,
  checkUserOnboardingState,
  extractAuthErrorCode,
  formatEmailToName,
  generateKeywords,
  isActivePremiumUser,
  parseTimestampMs,
  UserProfileDoc,
} from "@/lib/auth-helpers";
import {
  claimUniqueUsername,
  normalizeCanonicalUsernameSlug,
} from "@/lib/username-service";
import { resolveStaffAccess, StaffAccess } from "@/lib/admin-rbac";

export type { UserProfileDoc };

export interface ProfileSyncOverrides {
  name?: string;
  username?: string;
  gender?: string;
  birthDate?: string;
  bio?: string;
  markSetupDone?: boolean;
  appleDisplayName?: string;
  ageDeclarationMinimum?: 13 | 18;
}

interface AuthContextValue {
  user: User | null;
  profile: UserProfileDoc | null;
  profileLoaded: boolean;
  isAdmin: boolean;
  isSuperAdmin: boolean;
  isStaff: boolean;
  staffAccess: StaffAccess;
  myActiveSubscriberIds: ReadonlySet<string>;
  savedStoryIds: ReadonlySet<string>;
  setSavedStoryLocal: (storyId: string, saved: boolean) => void;
  loading: boolean;
  needsEmailVerification: boolean;
  needsProfileCompletion: boolean;
  authRedirectError: unknown | null;
  authRedirectProvider: "google" | "apple";
  clearRedirectError: () => void;
  signInWithGoogle: () => Promise<"signed-in" | "redirected">;
  signInWithApple: () => Promise<"signed-in" | "redirected">;
  signOutUser: () => Promise<void>;
  reloadAuthUser: () => Promise<User | null>;
  ensureUserProfile: (u: User, overrides?: ProfileSyncOverrides) => Promise<void>;
}

const DEFAULT_STAFF_ACCESS: StaffAccess = {
  isSuperAdmin: false,
  isStaff: false,
  adminRoles: [],
  supportCategories: [],
  effectiveSupportCategories: [],
};

const AuthContext = createContext<AuthContextValue>({
  user: null,
  profile: null,
  profileLoaded: false,
  isAdmin: false,
  isSuperAdmin: false,
  isStaff: false,
  staffAccess: DEFAULT_STAFF_ACCESS,
  myActiveSubscriberIds: new Set<string>(),
  savedStoryIds: new Set<string>(),
  setSavedStoryLocal: () => {},
  loading: true,
  needsEmailVerification: false,
  needsProfileCompletion: false,
  authRedirectError: null,
  authRedirectProvider: "google",
  clearRedirectError: () => {},
  signInWithGoogle: async () => "signed-in",
  signInWithApple: async () => "signed-in",
  signOutUser: async () => {},
  reloadAuthUser: async () => null,
  ensureUserProfile: async () => {},
});

export async function syncFirebaseUserProfile(
  user: User,
  overrides?: ProfileSyncOverrides
): Promise<void> {
  try {
    const userRef = doc(db, "users", user.uid);
    const snap = await getDoc(userRef);
    const existing = snap.exists() ? (snap.data() as Record<string, unknown>) : {};
    const isNew = !snap.exists();

    const existingName = String(existing.name || "").trim();
    const hasValidName =
      existingName.length > 0 &&
      existingName.toLowerCase() !== "user" &&
      !existingName.toLowerCase().startsWith("user_") &&
      existingName !== "Okur";

    let resolvedName = overrides?.name?.trim() || (hasValidName ? existingName : "");
    if (!resolvedName && overrides?.appleDisplayName?.trim()) {
      resolvedName = overrides.appleDisplayName.trim();
    }
    if (!resolvedName && user.displayName) {
      const dn = user.displayName.trim();
      if (dn && dn.toLowerCase() !== "user" && !dn.toLowerCase().startsWith("user_")) {
        resolvedName = dn;
      }
    }
    if (!resolvedName) {
      for (const p of user.providerData) {
        const pn = p.displayName?.trim() || "";
        if (pn && pn.toLowerCase() !== "user" && !pn.toLowerCase().startsWith("user_")) {
          resolvedName = pn;
          break;
        }
      }
    }
    if (!resolvedName && user.email) {
      const emailLocal = user.email.split("@")[0] || "";
      // Avoid turning Apple Private Relay random strings into a display name
      if (!user.email.toLowerCase().endsWith("@privaterelay.appleid.com")) {
        resolvedName = formatEmailToName(emailLocal);
      }
    }

    const existingUsername = String(existing.username || "").trim();
    const hasValidUsername =
      existingUsername.length > 0 &&
      existingUsername !== "@new_user" &&
      existingUsername !== "@okur" &&
      !existingUsername.includes("user_");

    const requestedSlug = overrides?.username?.trim()
      ? normalizeCanonicalUsernameSlug(overrides.username)
      : "";

    let resolvedPhoto = "";
    const existingPhoto = String(existing.profilePic || "").trim();
    if (
      existingPhoto &&
      !existingPhoto.includes("picsum.photos") &&
      !existingPhoto.includes("hikaye-uygulamasi-62d96")
    ) {
      resolvedPhoto = existingPhoto;
    } else if (user.photoURL) {
      resolvedPhoto = user.photoURL;
    } else {
      for (const p of user.providerData) {
        if (p.photoURL) {
          resolvedPhoto = p.photoURL;
          break;
        }
      }
    }

    if (isNew) {
      let provider = "email";
      for (const p of user.providerData) {
        if (p.providerId === "google.com") {
          provider = "google";
          break;
        }
        if (p.providerId === "apple.com") {
          provider = "apple";
          break;
        }
      }

      const computedMinorFromDob = (() => {
        if (!overrides?.birthDate) return null;
        const d = new Date(overrides.birthDate);
        if (Number.isNaN(d.getTime())) return null;
        const now = new Date();
        let age = now.getFullYear() - d.getFullYear();
        if (
          now.getMonth() < d.getMonth() ||
          (now.getMonth() === d.getMonth() && now.getDate() < d.getDate())
        ) {
          age--;
        }
        return age < 18;
      })();
      const effectiveMinAge: 13 | 18 | undefined =
        computedMinorFromDob === true
          ? 13
          : overrides?.ageDeclarationMinimum ??
            (computedMinorFromDob === false ? 18 : undefined);
      const isMinorSignup = effectiveMinAge === 13;

      const initialPayload: Record<string, unknown> = {
        name: resolvedName,
        name_lowercase: resolvedName.toLowerCase(),
        keywords: generateKeywords(resolvedName),
        // Leave empty for brand-new OAuth accounts so Step 2 lets them claim a unique handle
        username: "",
        username_lowercase: "",
        profilePic: resolvedPhoto,
        coverPic: "",
        bio: overrides?.bio?.trim() || "",
        location: "",
        role: "user",
        isAdmin: false,
        isPremium: false,
        isVerified: false,
        isFounder: false,
        codexCoins: 0,
        followerCount: 0,
        authProvider: provider,
        createdAt: serverTimestamp(),
        joinedAt: serverTimestamp(),
        stats: baseUserStats(),
        genres: ["Genel"],
        isDeleted: false,
        hideFollowLists: isMinorSignup,
        isProfileSetupDone: overrides?.markSetupDone === true,
      };
      if (overrides?.gender) {
        initialPayload.gender = overrides.gender;
      }

      await setDoc(userRef, initialPayload, { merge: true });

      // Atomically claim username in usernames/{slug} when explicitly provided (e.g. email registration)
      if (requestedSlug) {
        const claimRes = await claimUniqueUsername(user.uid, requestedSlug);
        if (!claimRes.ok) {
          throw new Error(
            claimRes.reason === "taken"
              ? "username-taken"
              : claimRes.reason === "reserved"
                ? "username-reserved"
                : "username-invalid"
          );
        }
      }

      const privatePayload: Record<string, unknown> = {};
      if (user.email) privatePayload.email = user.email.trim();
      if (overrides?.birthDate) privatePayload.birthDate = overrides.birthDate;
      if (effectiveMinAge !== undefined) {
        privatePayload.ageDeclarationAccepted = true;
        privatePayload.ageDeclarationVersion = 2;
        privatePayload.ageDeclarationMinimum = effectiveMinAge;
        privatePayload.ageDeclarationLevel =
          effectiveMinAge === 18 ? "18_plus" : "13_plus";
      }
      if (Object.keys(privatePayload).length > 0) {
        await setDoc(
          doc(db, "users", user.uid, "private", "account"),
          privatePayload,
          { merge: true }
        ).catch(() => {});
      }

      // Server-side callable writes joinIndex atomically via Admin SDK
      try {
        const allocateJoinIndex = httpsCallable(functions, "allocateJoinIndex");
        await allocateJoinIndex({});
      } catch {
        // Non-fatal if callable unavailable
      }
    } else {
      const updates: Record<string, unknown> = {};
      if ((!hasValidName && resolvedName) || overrides?.name) {
        updates.name = resolvedName;
        updates.name_lowercase = resolvedName.toLowerCase();
        updates.keywords = generateKeywords(resolvedName);
      }
      if (!existingPhoto && resolvedPhoto) {
        updates.profilePic = resolvedPhoto;
      }
      if (overrides?.gender) {
        updates.gender = overrides.gender;
      }
      if (overrides?.ageDeclarationMinimum === 13) {
        updates.hideFollowLists = true;
      }
      if (overrides?.markSetupDone) {
        updates.isProfileSetupDone = true;
      }
      if (Object.keys(updates).length > 0) {
        await setDoc(userRef, updates, { merge: true }).catch(() => {});
      }
      if (requestedSlug && (!hasValidUsername || overrides?.username)) {
        await claimUniqueUsername(user.uid, requestedSlug);
      }
      // Only write private/account when explicitly provided (prevents unconditional login write storm)
      const privatePayload: Record<string, unknown> = {};
      if (overrides?.birthDate) privatePayload.birthDate = overrides.birthDate;
      if (overrides?.ageDeclarationMinimum !== undefined) {
        privatePayload.ageDeclarationAccepted = true;
        privatePayload.ageDeclarationVersion = 2;
        privatePayload.ageDeclarationMinimum = overrides.ageDeclarationMinimum;
        privatePayload.ageDeclarationLevel =
          overrides.ageDeclarationMinimum === 18 ? "18_plus" : "13_plus";
      }
      if (Object.keys(privatePayload).length > 0) {
        await setDoc(
          doc(db, "users", user.uid, "private", "account"),
          privatePayload,
          { merge: true }
        ).catch(() => {});
      }
    }
  } catch (err) {
    // Rethrow explicit username claim errors so callers can surface them cleanly
    if (
      err instanceof Error &&
      (err.message === "username-taken" ||
        err.message === "username-reserved" ||
        err.message === "username-invalid")
    ) {
      throw err;
    }
    console.warn("[CodexAuth] syncFirebaseUserProfile non-fatal:", err);
  }
}

async function syncDeviceAndDailyStreak(uid: string, data: UserProfileDoc) {
  try {
    // Do not run background streak/mirror sync until Step 2 profile setup completes
    if (data.isProfileSetupDone === false) {
      return;
    }
    const lang =
      (typeof document !== "undefined" && document.documentElement.lang) ||
      (typeof navigator !== "undefined" ? navigator.language.split("-")[0] : "tr") ||
      "tr";

    const syncUpdates: Record<string, unknown> = {};
    if (data.deviceLanguage !== lang || !data.language) {
      syncUpdates.deviceLanguage = lang;
      syncUpdates.language = lang;
    }
    if (data.platform !== "Web") {
      syncUpdates.platform = "Web";
    }

    const stats = (data.stats as Record<string, unknown> | undefined) || {};
    const rawLastActive = stats.last_active_date;
    let lastActiveDate: Date | null = null;
    if (
      rawLastActive &&
      typeof rawLastActive === "object" &&
      typeof (rawLastActive as { toDate?: () => Date }).toDate === "function"
    ) {
      lastActiveDate = (rawLastActive as { toDate: () => Date }).toDate();
    } else if (typeof rawLastActive === "string" || typeof rawLastActive === "number") {
      const parsed = new Date(rawLastActive);
      if (!Number.isNaN(parsed.getTime())) lastActiveDate = parsed;
    }

    const now = new Date();
    const today = new Date(now.getFullYear(), now.getMonth(), now.getDate());
    let shouldUpdateStreak = true;
    let currentStreak = Number(stats.streak || 0);
    let maxStreak = Number(stats.max_streak || 0);

    if (lastActiveDate) {
      const lastDay = new Date(
        lastActiveDate.getFullYear(),
        lastActiveDate.getMonth(),
        lastActiveDate.getDate()
      );
      const diffDays = Math.round(
        (today.getTime() - lastDay.getTime()) / (1000 * 60 * 60 * 24)
      );
      if (diffDays <= 0) {
        shouldUpdateStreak = false;
      } else if (diffDays === 1) {
        currentStreak += 1;
      } else {
        currentStreak = 1;
      }
    } else {
      currentStreak = 1;
    }

    if (shouldUpdateStreak) {
      const nowObj = new Date();
      const todayKey = `${nowObj.getFullYear()}-${String(nowObj.getMonth() + 1).padStart(2, "0")}-${String(nowObj.getDate()).padStart(2, "0")}`;
      const checkInFn = httpsCallable(functions, "recordDailySessionCheckIn");
      await checkInFn({
        dateKey: todayKey,
        platform: "web",
        language: typeof navigator !== "undefined" ? (navigator.language || "tr").slice(0, 2) : "tr",
      }).catch(() => {});
    }

    if (Object.keys(syncUpdates).length > 0) {
      await setDoc(doc(db, "users", uid), syncUpdates, { merge: true }).catch(() => {});
    }

    // Mirror public profile attributes to user_stats/{uid} ONLY when fields actually changed
    // in this session (prevents unconditional write on every page reload / new tab).
    const joinNum = Number(data.joinIndex || 0);
    const isFounderBadge =
      data.isFounder === true || (joinNum > 0 && joinNum <= 1000);
    const publicPic =
      data.profilePic && !String(data.profilePic).includes("hikaye-uygulamasi-62d96")
        ? String(data.profilePic)
        : "";
    const normalizedUsernameSlug = normalizeCanonicalUsernameSlug(
      String(data.username_lowercase || data.username || "")
    );
    const mirrorPayload = {
      name: String(data.name || "Codex Author"),
      username: normalizedUsernameSlug,
      username_lowercase: normalizedUsernameSlug,
      bio: String(data.bio || ""),
      ...(publicPic ? { profilePic: publicPic } : {}),
      isVerified: data.isVerified === true,
      isFounder: isFounderBadge,
      isPremium: isActivePremiumUser(data),
      hideFollowLists: data.hideFollowLists === true,
      ...(data.premiumExpiryDate !== undefined
        ? { premiumExpiryDate: data.premiumExpiryDate }
        : {}),
      ...(joinNum > 0 ? { joinIndex: joinNum } : {}),
    };
    const mirrorStorageKey = `codex_user_stats_mirror_${uid}`;
    const mirrorFingerprint = JSON.stringify({
      n: mirrorPayload.name,
      u: mirrorPayload.username,
      b: mirrorPayload.bio,
      p: publicPic,
      v: mirrorPayload.isVerified,
      f: mirrorPayload.isFounder,
      pr: mirrorPayload.isPremium,
      j: joinNum,
    });
    let alreadyMirrored = false;
    try {
      if (typeof window !== "undefined") {
        alreadyMirrored = window.sessionStorage.getItem(mirrorStorageKey) === mirrorFingerprint;
      }
    } catch {}
    if (!alreadyMirrored) {
      await setDoc(doc(db, "user_stats", uid), mirrorPayload, { merge: true }).catch(
        () => {}
      );
      try {
        if (typeof window !== "undefined") {
          window.sessionStorage.setItem(mirrorStorageKey, mirrorFingerprint);
        }
      } catch {}
    }
  } catch {
    // Non-fatal background sync
  }
}

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [profile, setProfile] = useState<UserProfileDoc | null>(null);
  const [loadedProfileUid, setLoadedProfileUid] = useState<string | null>(null);
  const [tokenClaims, setTokenClaims] = useState<Record<string, unknown> | null>(null);
  const [myActiveSubscriberIds, setMyActiveSubscriberIds] = useState<ReadonlySet<string>>(
    () => new Set<string>()
  );
  const [savedStoryIds, setSavedStoryIds] = useState<ReadonlySet<string>>(
    () => new Set<string>()
  );
  const [loading, setLoading] = useState(true);
  const [, setAuthRevision] = useState(0);
  const [authRedirectError, setAuthRedirectError] = useState<unknown | null>(null);
  const [authRedirectProvider, setAuthRedirectProvider] = useState<"google" | "apple">("google");
  const syncedSessionUidRef = useRef<string | null>(null);

  useEffect(() => {
    getRedirectResult(auth)
      .then((res) => {
        if (typeof window !== "undefined") {
          window.sessionStorage.removeItem("codex_oauth_provider");
        }
        if (res?.user) {
          const extra = getAdditionalUserInfo(res);
          const profileObj = (extra?.profile as Record<string, unknown> | undefined) || {};
          const appleName =
            typeof profileObj.name === "string"
              ? profileObj.name
              : typeof profileObj.firstName === "string"
                ? `${profileObj.firstName} ${String(profileObj.lastName || "")}`.trim()
                : undefined;
          return syncFirebaseUserProfile(res.user, {
            appleDisplayName: appleName,
          });
        }
      })
      .catch((err: unknown) => {
        console.error("[CodexAuth] Redirect result error:", err);
        const saved =
          typeof window !== "undefined"
            ? window.sessionStorage.getItem("codex_oauth_provider")
            : null;
        if (saved === "apple") setAuthRedirectProvider("apple");
        else setAuthRedirectProvider("google");
        setAuthRedirectError(err);
      });

    let unsubProfile: (() => void) | null = null;

    const unsubAuth = onAuthStateChanged(auth, (firebaseUser) => {
      setUser(firebaseUser);
      setLoading(false);

      if (unsubProfile) {
        unsubProfile();
        unsubProfile = null;
      }

      if (firebaseUser) {
        firebaseUser
          .getIdTokenResult()
          .then((token) => {
            setTokenClaims((token.claims || {}) as Record<string, unknown>);
          })
          .catch(() => setTokenClaims(null));

        unsubProfile = onSnapshot(
          doc(db, "users", firebaseUser.uid),
          (snap) => {
            const rawDoc = snap.exists()
              ? (snap.data() as UserProfileDoc)
              : null;
            const docData = rawDoc
              ? {
                  ...rawDoc,
                  isPremium: isActivePremiumUser(rawDoc),
                }
              : null;
            setProfile(docData);
            setLoadedProfileUid(firebaseUser.uid);

            if (docData && syncedSessionUidRef.current !== firebaseUser.uid) {
              syncedSessionUidRef.current = firebaseUser.uid;
              void syncDeviceAndDailyStreak(firebaseUser.uid, docData);
            }
          },
          () => {
            setProfile(null);
            setLoadedProfileUid(firebaseUser.uid);
          }
        );
      } else {
        syncedSessionUidRef.current = null;
        setTokenClaims(null);
        setProfile(null);
        setLoadedProfileUid(null);
      }
    });

    return () => {
      unsubAuth();
      if (unsubProfile) unsubProfile();
    };
  }, []);

  // Automatically flip `profile.isPremium` to false the moment `premiumExpiryDate` passes
  // while the user has an open tab, immediately removing PRO badge and restoring ads.
  useEffect(() => {
    if (!profile?.isPremium || !profile.premiumExpiryDate) return;
    const expiryMs = parseTimestampMs(profile.premiumExpiryDate);
    if (expiryMs === null) return;
    let timerId: number | null = null;
    const maxTimeoutMs = 24 * 60 * 60 * 1000;

    const scheduleCheck = () => {
      const remainingMs = expiryMs - Date.now();
      if (remainingMs <= 0) {
        setProfile((prev) => (prev ? { ...prev, isPremium: false } : prev));
        return;
      }
      const delayMs = Math.min(remainingMs + 1000, maxTimeoutMs);
      timerId = window.setTimeout(scheduleCheck, delayMs);
    };

    scheduleCheck();
    return () => {
      if (timerId !== null) window.clearTimeout(timerId);
    };
  }, [profile?.isPremium, profile?.premiumExpiryDate]);

  // Stream ONLY this signed-in writer's own active subscribers so the private
  // "Abonen" badge renders strictly for the subscribed writer (zero clutter for others).
  useEffect(() => {
    if (!user || profile?.isSubscribedAuthor !== true) {
      const id = window.setTimeout(() => {
        setMyActiveSubscriberIds(new Set<string>());
      }, 0);
      return () => window.clearTimeout(id);
    }
    const unsub = onSnapshot(
      query(collection(db, "users", user.uid, "subscribers"), limit(200)),
      (snap) => {
        const nowMs = Date.now();
        const active = new Set<string>();
        snap.docs.forEach((d) => {
          const expMs = parseTimestampMs(d.data()?.expiryDate);
          if (expMs !== null && expMs > nowMs) {
            active.add(d.id);
          }
        });
        setMyActiveSubscriberIds(active);
      },
      () => {
        setMyActiveSubscriberIds(new Set<string>());
      }
    );
    return () => unsub();
  }, [user, profile?.isSubscribedAuthor]);

  // Fetch the signed-in user's saved library IDs ONCE per session instead of letting
  // every rendered StoryCard / HeroCarouselSlider fire an N+1 getDoc() call.
  useEffect(() => {
    if (!user?.uid) {
      const id = window.setTimeout(() => {
        setSavedStoryIds(new Set<string>());
      }, 0);
      return () => window.clearTimeout(id);
    }
    let cancelled = false;
    getDocs(query(collection(db, "users", user.uid, "library"), limit(250)))
      .then((snap) => {
        if (cancelled) return;
        const ids = new Set<string>();
        snap.docs.forEach((d) => {
          const data = d.data() as Record<string, unknown>;
          if (data.isSaved === true || (data.isSaved !== false && Boolean(data.addedAt))) {
            ids.add(d.id);
          }
        });
        setSavedStoryIds(ids);
      })
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, [user?.uid]);

  const setSavedStoryLocal = useCallback((storyId: string, saved: boolean) => {
    setSavedStoryIds((prev) => {
      const has = prev.has(storyId);
      if (has === saved) return prev;
      const next = new Set(prev);
      if (saved) next.add(storyId);
      else next.delete(storyId);
      return next;
    });
  }, []);

  const signInWithGoogle = useCallback(async (): Promise<"signed-in" | "redirected"> => {
    auth.languageCode =
      (typeof document !== "undefined" && document.documentElement.lang) || "tr";
    const provider = new GoogleAuthProvider();
    provider.addScope("email");
    provider.addScope("profile");
    provider.setCustomParameters({ prompt: "select_account" });

    try {
      const cred = await signInWithPopup(auth, provider);
      if (cred.user) {
        await syncFirebaseUserProfile(cred.user);
      }
      return "signed-in";
    } catch (err: unknown) {
      const code = extractAuthErrorCode(err);
      console.error("[CodexAuth] Google Sign-In failed:", code, err);
      if (code === "auth/popup-blocked") {
        if (typeof window !== "undefined") {
          window.sessionStorage.setItem("codex_oauth_provider", "google");
        }
        await signInWithRedirect(auth, provider);
        return "redirected";
      }
      throw err;
    }
  }, []);

  const signInWithApple = useCallback(async (): Promise<"signed-in" | "redirected"> => {
    auth.languageCode =
      (typeof document !== "undefined" && document.documentElement.lang) || "tr";
    const appleProvider = new OAuthProvider("apple.com");
    appleProvider.addScope("email");
    appleProvider.addScope("name");

    try {
      const cred = await signInWithPopup(auth, appleProvider);
      if (cred.user) {
        const extra = getAdditionalUserInfo(cred);
        const profileObj = (extra?.profile as Record<string, unknown> | undefined) || {};
        const appleName =
          typeof profileObj.name === "string"
            ? profileObj.name
            : typeof profileObj.firstName === "string"
              ? `${profileObj.firstName} ${String(profileObj.lastName || "")}`.trim()
              : undefined;
        await syncFirebaseUserProfile(cred.user, {
          appleDisplayName: appleName,
        });
      }
      return "signed-in";
    } catch (err: unknown) {
      const code = extractAuthErrorCode(err);
      console.error("[CodexAuth] Apple Sign-In failed:", code, err);
      if (code === "auth/popup-blocked") {
        if (typeof window !== "undefined") {
          window.sessionStorage.setItem("codex_oauth_provider", "apple");
        }
        await signInWithRedirect(auth, appleProvider);
        return "redirected";
      }
      throw err;
    }
  }, []);

  const signOutUser = useCallback(async () => {
    syncedSessionUidRef.current = null;
    await signOut(auth);
  }, []);

  const reloadAuthUser = useCallback(async () => {
    if (!auth.currentUser) return null;
    await auth.currentUser.reload();
    await auth.currentUser.getIdToken(true).catch(() => {});
    // Bump revision so React re-renders even though reload() mutates currentUser in place
    setUser(auth.currentUser);
    setAuthRevision((v) => v + 1);
    return auth.currentUser;
  }, []);

  const clearRedirectError = useCallback(() => {
    setAuthRedirectError(null);
  }, []);

  const profileLoaded = !!user && loadedProfileUid === user.uid;
  const onboarding = checkUserOnboardingState(user, profile);

  const staffAccess = resolveStaffAccess({
    claims: tokenClaims,
    profile: profile as unknown as Record<string, unknown> | null,
  });
  const isSuperAdmin = staffAccess.isSuperAdmin;
  const isStaff = staffAccess.isStaff;
  const isAdmin = isSuperAdmin;

  return (
    <AuthContext.Provider
      value={{
        user,
        profile,
        profileLoaded,
        isAdmin,
        isSuperAdmin,
        isStaff,
        staffAccess,
        myActiveSubscriberIds,
        savedStoryIds,
        setSavedStoryLocal,
        loading,
        needsEmailVerification: onboarding.needsEmailVerification,
        needsProfileCompletion: profileLoaded && onboarding.needsProfileCompletion,
        authRedirectError,
        authRedirectProvider,
        clearRedirectError,
        signInWithGoogle,
        signInWithApple,
        signOutUser,
        reloadAuthUser,
        ensureUserProfile: syncFirebaseUserProfile,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  return useContext(AuthContext);
}
