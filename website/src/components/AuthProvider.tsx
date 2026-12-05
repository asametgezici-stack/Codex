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
  doc,
  getDoc,
  increment,
  onSnapshot,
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
  UserProfileDoc,
} from "@/lib/auth-helpers";

export type { UserProfileDoc };

export interface ProfileSyncOverrides {
  name?: string;
  username?: string;
  gender?: string;
  birthDate?: string;
  bio?: string;
  markSetupDone?: boolean;
  appleDisplayName?: string;
}

interface AuthContextValue {
  user: User | null;
  profile: UserProfileDoc | null;
  profileLoaded: boolean;
  isAdmin: boolean;
  loading: boolean;
  needsEmailVerification: boolean;
  needsProfileCompletion: boolean;
  authRedirectError: unknown | null;
  clearRedirectError: () => void;
  signInWithGoogle: () => Promise<void>;
  signInWithApple: () => Promise<void>;
  signOutUser: () => Promise<void>;
  reloadAuthUser: () => Promise<User | null>;
  ensureUserProfile: (u: User, overrides?: ProfileSyncOverrides) => Promise<void>;
}

const AuthContext = createContext<AuthContextValue>({
  user: null,
  profile: null,
  profileLoaded: false,
  isAdmin: false,
  loading: true,
  needsEmailVerification: false,
  needsProfileCompletion: false,
  authRedirectError: null,
  clearRedirectError: () => {},
  signInWithGoogle: async () => {},
  signInWithApple: async () => {},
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
      resolvedName = formatEmailToName(user.email.split("@")[0] || "");
    }
    if (!resolvedName) resolvedName = "Okur";

    const existingUsername = String(existing.username || "").trim();
    const hasValidUsername =
      existingUsername.length > 0 &&
      existingUsername !== "@new_user" &&
      existingUsername !== "@okur" &&
      !existingUsername.includes("user_");

    let resolvedUsername =
      overrides?.username?.trim() || (hasValidUsername ? existingUsername : "");
    if (resolvedUsername && !resolvedUsername.startsWith("@")) {
      resolvedUsername = `@${resolvedUsername.toLowerCase()}`;
    }
    if (!resolvedUsername) {
      if (user.email) {
        resolvedUsername = `@${user.email.split("@")[0].toLowerCase()}`;
      } else {
        resolvedUsername = `@${resolvedName.toLowerCase().replace(/\s+/g, "") || `okur${user.uid.slice(0, 4)}`}`;
      }
    }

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

      const initialPayload: Record<string, unknown> = {
        name: resolvedName,
        name_lowercase: resolvedName.toLowerCase(),
        keywords: generateKeywords(resolvedName),
        username: resolvedUsername,
        profilePic: resolvedPhoto,
        coverPic: "",
        bio: overrides?.bio?.trim() || "Codex Okuru",
        location: "Dünya",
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
        isProfileSetupDone: overrides?.markSetupDone === true,
      };
      if (overrides?.gender) {
        initialPayload.gender = overrides.gender;
      }

      await setDoc(userRef, initialPayload, { merge: true });

      const privatePayload: Record<string, unknown> = {};
      if (user.email) privatePayload.email = user.email.trim();
      if (overrides?.birthDate) privatePayload.birthDate = overrides.birthDate;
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
      if (!hasValidName || overrides?.name) {
        updates.name = resolvedName;
        updates.name_lowercase = resolvedName.toLowerCase();
        updates.keywords = generateKeywords(resolvedName);
      }
      if (!hasValidUsername || overrides?.username) {
        updates.username = resolvedUsername;
      }
      if (!existingPhoto && resolvedPhoto) {
        updates.profilePic = resolvedPhoto;
      }
      if (overrides?.gender) {
        updates.gender = overrides.gender;
      }
      if (overrides?.markSetupDone) {
        updates.isProfileSetupDone = true;
      }
      if (Object.keys(updates).length > 0) {
        await setDoc(userRef, updates, { merge: true }).catch(() => {});
      }
      const privatePayload: Record<string, unknown> = {};
      if (user.email) privatePayload.email = user.email.trim();
      if (overrides?.birthDate) privatePayload.birthDate = overrides.birthDate;
      if (Object.keys(privatePayload).length > 0) {
        await setDoc(
          doc(db, "users", user.uid, "private", "account"),
          privatePayload,
          { merge: true }
        ).catch(() => {});
      }
    }
  } catch (err) {
    console.warn("[CodexAuth] syncFirebaseUserProfile non-fatal:", err);
  }
}

async function syncDeviceAndDailyStreak(uid: string, data: UserProfileDoc) {
  try {
    const lang =
      (typeof document !== "undefined" && document.documentElement.lang) ||
      (typeof navigator !== "undefined" ? navigator.language.split("-")[0] : "tr") ||
      "tr";

    const syncUpdates: Record<string, unknown> = {};
    const rawUser = String(data.username || "").trim();
    const rawName = String(data.name || "").trim();
    if (
      rawUser.length > 0 &&
      !rawUser.includes("user_") &&
      rawName.length > 0 &&
      rawName.toLowerCase() !== "user" &&
      data.isProfileSetupDone !== true
    ) {
      syncUpdates.isProfileSetupDone = true;
    }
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
      if (currentStreak > maxStreak) maxStreak = currentStreak;
      syncUpdates.stats = {
        last_active_date: serverTimestamp(),
        streak: currentStreak,
        max_streak: maxStreak,
        days_active: increment(1),
      };
    }

    if (Object.keys(syncUpdates).length > 0) {
      await setDoc(doc(db, "users", uid), syncUpdates, { merge: true }).catch(() => {});
    }

    // Mirror public profile attributes to user_stats/{uid} so SSR /user/[id] stays synced
    const joinNum = Number(data.joinIndex || 0);
    const isFounderBadge =
      data.isFounder === true || (joinNum > 0 && joinNum <= 1000);
    const publicPic =
      data.profilePic && !String(data.profilePic).includes("hikaye-uygulamasi-62d96")
        ? String(data.profilePic)
        : "";
    await setDoc(
      doc(db, "user_stats", uid),
      {
        name: String(data.name || "Codex Yazarı"),
        username: String(data.username || ""),
        bio: String(data.bio || ""),
        ...(publicPic ? { profilePic: publicPic } : {}),
        isVerified: data.isVerified === true,
        isFounder: isFounderBadge,
        isPremium: data.isPremium === true,
        ...(joinNum > 0 ? { joinIndex: joinNum } : {}),
      },
      { merge: true }
    ).catch(() => {});
  } catch {
    // Non-fatal background sync
  }
}

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [profile, setProfile] = useState<UserProfileDoc | null>(null);
  const [loadedProfileUid, setLoadedProfileUid] = useState<string | null>(null);
  const [isAdminClaim, setIsAdminClaim] = useState(false);
  const [loading, setLoading] = useState(true);
  const [authRedirectError, setAuthRedirectError] = useState<unknown | null>(null);
  const syncedSessionUidRef = useRef<string | null>(null);

  useEffect(() => {
    getRedirectResult(auth)
      .then((res) => {
        if (res?.user) {
          return syncFirebaseUserProfile(res.user);
        }
      })
      .catch((err: unknown) => {
        console.error("[CodexAuth] Redirect result error:", err);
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
            setIsAdminClaim(
              token.claims?.admin === true || token.claims?.role === "admin"
            );
          })
          .catch(() => setIsAdminClaim(false));

        unsubProfile = onSnapshot(
          doc(db, "users", firebaseUser.uid),
          (snap) => {
            const docData = snap.exists()
              ? (snap.data() as UserProfileDoc)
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
        setIsAdminClaim(false);
        setProfile(null);
        setLoadedProfileUid(null);
      }
    });

    return () => {
      unsubAuth();
      if (unsubProfile) unsubProfile();
    };
  }, []);

  const signInWithGoogle = useCallback(async () => {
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
    } catch (err: unknown) {
      const code = extractAuthErrorCode(err);
      console.error("[CodexAuth] Google Sign-In failed:", code, err);
      if (code === "auth/popup-blocked") {
        await signInWithRedirect(auth, provider);
        return;
      }
      throw err;
    }
  }, []);

  const signInWithApple = useCallback(async () => {
    auth.languageCode =
      (typeof document !== "undefined" && document.documentElement.lang) || "tr";
    const appleProvider = new OAuthProvider("apple.com");
    appleProvider.addScope("email");
    appleProvider.addScope("name");

    try {
      const cred = await signInWithPopup(auth, appleProvider);
      if (cred.user) {
        await syncFirebaseUserProfile(cred.user);
      }
    } catch (err: unknown) {
      const code = extractAuthErrorCode(err);
      console.error("[CodexAuth] Apple Sign-In failed:", code, err);
      if (code === "auth/popup-blocked") {
        await signInWithRedirect(auth, appleProvider);
        return;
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
    setUser(auth.currentUser);
    return auth.currentUser;
  }, []);

  const clearRedirectError = useCallback(() => {
    setAuthRedirectError(null);
  }, []);

  const profileLoaded = !!user && loadedProfileUid === user.uid;
  const onboarding = checkUserOnboardingState(user, profile);

  const isAdmin =
    isAdminClaim ||
    profile?.isAdmin === true ||
    profile?.role === "admin";

  return (
    <AuthContext.Provider
      value={{
        user,
        profile,
        profileLoaded,
        isAdmin,
        loading,
        needsEmailVerification: onboarding.needsEmailVerification,
        needsProfileCompletion: profileLoaded && onboarding.needsProfileCompletion,
        authRedirectError,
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
