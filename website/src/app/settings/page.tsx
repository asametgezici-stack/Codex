"use client";

import React, { Suspense, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import {
  calculateAgeFromBirthDate,
  isMinorFromDocs,
  WebPrivacySafetyCard,
} from "@/components/WebPrivacySafetyCard";
import {
  EmailAuthProvider,
  GoogleAuthProvider,
  OAuthProvider,
  deleteUser,
  linkWithCredential,
  reauthenticateWithCredential,
  reauthenticateWithPopup,
  sendEmailVerification,
  updatePassword,
  updateProfile,
} from "firebase/auth";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  Award,
  BadgeCheck,
  Bell,
  BookOpen,
  Check,
  Clock,
  Copy,
  DollarSign,
  Download,
  Edit3,
  Eye,
  EyeOff,
  Flame,
  Gavel,
  Globe,
  HelpCircle,
  ImagePlus,
  KeyRound,
  Lock,
  LogOut,
  MailCheck,
  Monitor,
  Palette,
  Search,
  Send,
  Shield,
  ShieldAlert,
  Sparkles,
  Trash2,
  Trophy,
  Type,
  User as UserIcon,
  Users,
  UserX,
  Wallet,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { AppVersionBadge } from "@/components/AppVersionBadge";
import { SafeImg } from "@/components/SafeImg";
import {
  claimUniqueUsername,
  normalizeCanonicalUsernameSlug,
} from "@/lib/username-service";
import { useFolioTheme } from "@/components/ThemeProvider";
import { parseTimestampMs } from "@/lib/auth-helpers";
import {
  clampWriterSubPrice,
  DEFAULT_ECONOMY_CONFIG,
  EconomyConfig,
  fetchEconomyConfig,
  getAuthorNetPerPaidCoin,
  getEffectiveWriterSubBounds,
  parseSubscriptionBenefits,
} from "@/lib/economy-config";
import { db, functions } from "@/lib/firebase-client";
import {
  LANGUAGE_NAMES,
  SUPPORTED_LANGUAGE_CODES,
  SupportedLocale,
} from "@/lib/i18n/languages";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { ALL_CATEGORIES } from "@/lib/types";

type SettingsTab =
  | "account"
  | "privacy"
  | "notifications"
  | "language"
  | "appearance"
  | "income"
  | "features"
  | "support"
  | "admin";

type NotifPrefs = {
  newChapters: boolean;
  comments: boolean;
  directMessages: boolean;
  bookClubs: boolean;
  followers: boolean;
  announcements: boolean;
  streak: boolean;
};

const DEFAULT_NOTIF_PREFS: NotifPrefs = {
  newChapters: true,
  comments: true,
  directMessages: true,
  bookClubs: true,
  followers: true,
  announcements: true,
  streak: true,
};

interface BlockedEntry {
  id: string;
  userName: string;
  profilePic?: string;
}

interface AuthorEligibilityStats {
  works: number;
  views: number;
  followers: number;
  loaded: boolean;
}

const VALID_TABS: SettingsTab[] = [
  "account",
  "privacy",
  "notifications",
  "language",
  "appearance",
  "income",
  "features",
  "support",
  "admin",
];

function normalizeTabParam(raw: string | null): SettingsTab {
  if (raw === "legal") return "support";
  if (raw && (VALID_TABS as string[]).includes(raw)) {
    return raw as SettingsTab;
  }
  return "account";
}

function SettingsContent() {
  const router = useRouter();
  const searchParams = useSearchParams();
  const initialTab = normalizeTabParam(searchParams.get("tab"));

  const { user, profile, isStaff, loading, signOutUser } = useAuth();
  const { locale, setLocale, t } = useI18n();
  const { preference, setTheme } = useFolioTheme();

  const [activeTab, setActiveTab] = useState<SettingsTab>(initialTab);
  const [langSearch, setLangSearch] = useState("");
  const [feedbackBanner, setFeedbackBanner] = useState<{
    type: "ok" | "err";
    text: string;
  } | null>(null);

  // Authoritative private/account minor & birthdate state (1 read on mount)
  const [privateAccountDoc, setPrivateAccountDoc] = useState<Record<
    string,
    unknown
  > | null>(null);

  useEffect(() => {
    if (!user) return;
    let active = true;
    getDoc(doc(db, "users", user.uid, "private", "account"))
      .then((snap) => {
        if (active && snap.exists()) {
          setPrivateAccountDoc(snap.data() as Record<string, unknown>);
        }
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, [user]);

  const isMinorAccount = useMemo(
    () =>
      isMinorFromDocs(
        profile as unknown as Record<string, unknown> | null,
        privateAccountDoc
      ),
    [profile, privateAccountDoc]
  );

  // Profile Edit State
  const [editOpen, setEditOpen] = useState(false);
  const [editName, setEditName] = useState("");
  const [editBio, setEditBio] = useState("");
  const [editUsername, setEditUsername] = useState("");
  const [editCoverPic, setEditCoverPic] = useState("");
  const [uploadingCover, setUploadingCover] = useState(false);
  const [editTitle, setEditTitle] = useState("");
  const [editLocation, setEditLocation] = useState("");
  const [editWritingStyle, setEditWritingStyle] = useState("");
  const [editBirthDate, setEditBirthDate] = useState("");
  const [editGenres, setEditGenres] = useState<string[]>([]);
  const [editInstagram, setEditInstagram] = useState("");
  const [editTwitter, setEditTwitter] = useState("");
  const [editTiktok, setEditTiktok] = useState("");
  const [editCustomUrl, setEditCustomUrl] = useState("");
  const [editCustomUrlTitle, setEditCustomUrlTitle] = useState("");
  const [savingProfile, setSavingProfile] = useState(false);

  // Content preferences, Reading size, Notification prefs, Cache & Export
  const [contentLangOverride, setContentLangOverride] = useState<string | null>(
    null
  );
  const [adultModeOverride, setAdultModeOverride] = useState<boolean | null>(
    null
  );
  const [readerFontSize, setReaderFontSize] = useState<number>(() => {
    if (typeof window === "undefined") return 18;
    try {
      const saved = Number(localStorage.getItem("codex_reader_size"));
      return Number.isFinite(saved) && saved >= 14 && saved <= 26 ? saved : 18;
    } catch {
      return 18;
    }
  });
  const [readerFontFamily, setReaderFontFamily] = useState<string>(() => {
    if (typeof window === "undefined") return "Inter";
    try {
      return localStorage.getItem("codex_reader_font") || "Inter";
    } catch {
      return "Inter";
    }
  });
  const [readerSurface, setReaderSurface] = useState<string>(() => {
    if (typeof window === "undefined") return "parchment";
    try {
      return localStorage.getItem("codex_reader_surface") || "parchment";
    } catch {
      return "parchment";
    }
  });
  const [cacheKb, setCacheKb] = useState<number>(0);
  const [notifPrefs, setNotifPrefs] = useState<NotifPrefs>(DEFAULT_NOTIF_PREFS);
  const [notifLoaded, setNotifLoaded] = useState(false);
  const [savingNotifKey, setSavingNotifKey] = useState<string | null>(null);
  const [exportingData, setExportingData] = useState(false);
  const [clearingCache, setClearingCache] = useState(false);

  // Writer monetization & eligibility
  const [subPriceOverride, setSubPriceOverride] = useState<string | null>(null);
  const [subBenefitsOverride, setSubBenefitsOverride] = useState<string | null>(
    null
  );
  const [savingSubPrice, setSavingSubPrice] = useState(false);
  const [eligibility, setEligibility] = useState<AuthorEligibilityStats>({
    works: 0,
    views: 0,
    followers: 0,
    loaded: false,
  });
  const [submittingVerif, setSubmittingVerif] = useState(false);
  const [submittingSubReq, setSubmittingSubReq] = useState(false);

  // Support ticket & FAQ search
  const [supportSubject, setSupportSubject] = useState("");
  const [supportMessage, setSupportMessage] = useState("");
  const [sendingSupport, setSendingSupport] = useState(false);
  const [faqQuery, setFaqQuery] = useState("");

  const contentLang =
    contentLangOverride ??
    profile?.contentLanguage ??
    (typeof window !== "undefined"
      ? (() => {
          try {
            return localStorage.getItem("codex_content_language") || "all";
          } catch {
            return "all";
          }
        })()
      : "all");

  // Child safety: minors (13-17) are ALWAYS locked out of +18 adult content
  const adultMode = isMinorAccount
    ? false
    : (adultModeOverride ??
      (typeof profile?.isAdultMode === "boolean"
        ? profile.isAdultMode
        : typeof window !== "undefined"
          ? (() => {
              try {
                return localStorage.getItem("codex_adult_mode") === "1";
              } catch {
                return false;
              }
            })()
          : false));

  const [economy, setEconomy] = useState<EconomyConfig>(DEFAULT_ECONOMY_CONFIG);
  useEffect(() => {
    let active = true;
    fetchEconomyConfig()
      .then((cfg) => {
        if (active) setEconomy(cfg);
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, []);

  const subBounds = getEffectiveWriterSubBounds(economy);
  const rawSubPrice =
    profile?.subscriptionPriceCoins ?? profile?.subscriptionPrice;
  const subPriceInput =
    subPriceOverride ?? String(clampWriterSubPrice(rawSubPrice, economy));
  const subBenefitsInput =
    subBenefitsOverride ??
    parseSubscriptionBenefits(profile?.subscriptionBenefits).join("\n");
  const [subscribersOpen, setSubscribersOpen] = useState(false);
  const [subscribersList, setSubscribersList] = useState<
    Array<{ id: string; name: string; username: string; profilePic: string }>
  >([]);
  const [subscribersLoading, setSubscribersLoading] = useState(false);
  const [legalModalOpen, setLegalModalOpen] = useState(false);

  // Change Password State
  const [pwdOpen, setPwdOpen] = useState(false);
  const [curPwd, setCurPwd] = useState("");
  const [newPwd, setNewPwd] = useState("");
  const [confirmPwd, setConfirmPwd] = useState("");
  const [showCurPwd, setShowCurPwd] = useState(false);
  const [showNewPwd, setShowNewPwd] = useState(false);
  const [savingPwd, setSavingPwd] = useState(false);

  // Blocked Users State (loaded automatically on Privacy tab)
  const [blockedList, setBlockedList] = useState<BlockedEntry[]>([]);
  const [blockedSearch, setBlockedSearch] = useState("");
  const [blockedLoading, setBlockedLoading] = useState(false);

  // Delete Account Modal
  const [deleteOpen, setDeleteOpen] = useState(false);
  const [deletePwd, setDeletePwd] = useState("");
  const [deletingAcc, setDeletingAcc] = useState(false);

  const selectTab = (tab: SettingsTab) => {
    setActiveTab(tab);
    setFeedbackBanner(null);
    router.replace(`/settings?tab=${tab}`, { scroll: false });
  };

  // Load blocked users once when Privacy tab opens
  useEffect(() => {
    if (activeTab !== "privacy" || !user) return;
    let active = true;
    setBlockedLoading(true);
    getDocs(collection(db, "users", user.uid, "blocked_users"))
      .then((snap) => {
        if (!active) return;
        setBlockedList(
          snap.docs.map((d) => ({
            id: d.id,
            userName: String(d.data().userName || ""),
            profilePic: String(d.data().profilePic || ""),
          }))
        );
      })
      .catch(() => {})
      .finally(() => {
        if (active) setBlockedLoading(false);
      });
    return () => {
      active = false;
    };
  }, [activeTab, user]);

  // Load notification prefs once when Notifications tab opens
  useEffect(() => {
    if (activeTab !== "notifications" || !user || notifLoaded) return;
    let active = true;
    getDoc(doc(db, "users", user.uid))
      .then((snap) => {
        if (!active) return;
        const raw = snap.data()?.notificationPrefs;
        if (raw && typeof raw === "object") {
          setNotifPrefs({
            newChapters: raw.newChapters !== false,
            comments: raw.comments !== false,
            directMessages: raw.directMessages !== false,
            bookClubs: raw.bookClubs !== false,
            followers: raw.followers !== false,
            announcements: raw.announcements !== false,
            streak: raw.streak !== false,
          });
        }
        setNotifLoaded(true);
      })
      .catch(() => {
        if (active) setNotifLoaded(true);
      });
    return () => {
      active = false;
    };
  }, [activeTab, user, notifLoaded]);

  // Load author stats ONCE when Income tab opens (enforces Mobile verification & subscription criteria)
  useEffect(() => {
    if (activeTab !== "income" || !user || eligibility.loaded) return;
    let active = true;
    getDoc(doc(db, "user_stats", user.uid))
      .then((snap) => {
        if (!active) return;
        const s = snap.data() || {};
        const pRecord = (profile || {}) as Record<string, unknown>;
        const pStats = (pRecord.stats as Record<string, unknown> | undefined) || {};
        const works =
          Number(s.published_stories ?? s.works ?? pStats.published_stories ?? pStats.stories ?? 0) || 0;
        const views =
          Number(s.views ?? s.totalViews ?? pStats.total_views ?? pStats.views ?? 0) || 0;
        const followers =
          Number(pRecord.followerCount ?? s.followers ?? pStats.followers ?? 0) || 0;
        setEligibility({ works, views, followers, loaded: true });
      })
      .catch(() => {
        if (active) setEligibility((prev) => ({ ...prev, loaded: true }));
      });
    return () => {
      active = false;
    };
  }, [activeTab, user, eligibility.loaded, profile]);

  const openSubscribersModal = async () => {
    if (!user) return;
    setSubscribersOpen(true);
    setSubscribersLoading(true);
    try {
      const snap = await getDocs(
        collection(db, "users", user.uid, "subscribers")
      );
      const nowMs = Date.now();
      setSubscribersList(
        snap.docs
          .filter((d) => {
            const expMs = parseTimestampMs(d.data()?.expiryDate);
            return expMs !== null && expMs > nowMs;
          })
          .map((d) => ({
            id: d.id,
            name: String(
              d.data().name ||
                d.data().readerName ||
                d.data().subscriberName ||
                ""
            ),
            username: String(d.data().username || ""),
            profilePic: String(d.data().readerPic || d.data().profilePic || ""),
          }))
      );
    } catch {
      setSubscribersList([]);
    } finally {
      setSubscribersLoading(false);
    }
  };

  const handleSaveContentLang = async (nextLang: string) => {
    const normalized = nextLang === "all" ? "" : nextLang;
    setContentLangOverride(nextLang);
    try {
      localStorage.setItem("codex_content_language", nextLang);
    } catch {}
    if (!user) return;
    await setDoc(
      doc(db, "users", user.uid),
      { contentLanguage: normalized },
      { merge: true }
    ).catch(() => {});
    setFeedbackBanner({
      type: "ok",
      text: t(
        "webContentLanguageSaved",
        "Your story content language preference has been saved."
      ),
    });
  };

  const handleToggleAdultMode = async () => {
    if (isMinorAccount) {
      setFeedbackBanner({
        type: "err",
        text: t(
          "settingsV2AdultFilterMinorLocked",
          "Protected for ages 13–17. Mature (+18) content is permanently hidden."
        ),
      });
      return;
    }
    const next = !adultMode;
    setAdultModeOverride(next);
    try {
      localStorage.setItem("codex_adult_mode", next ? "1" : "0");
    } catch {}
    if (!user) return;
    await setDoc(
      doc(db, "users", user.uid),
      { isAdultMode: next },
      { merge: true }
    ).catch(() => {});
    setFeedbackBanner({
      type: "ok",
      text: next
        ? t("webAdultContentEnabledMsg", "+18 adult content will be shown.")
        : t("webAdultFilterEnabledMsg", "+18 content filter enabled."),
    });
  };

  const refreshCacheEstimate = () => {
    if (typeof window === "undefined") return;
    try {
      let bytes = 0;
      for (let i = 0; i < localStorage.length; i++) {
        const k = localStorage.key(i);
        if (!k) continue;
        const v = localStorage.getItem(k) || "";
        bytes += (k.length + v.length) * 2;
      }
      setCacheKb(Math.max(1, Math.round(bytes / 1024)));
    } catch {
      setCacheKb(0);
    }
  };

  useEffect(() => {
    if (activeTab === "appearance") {
      refreshCacheEstimate();
    }
  }, [activeTab]);

  const handleUpdateReaderFontSize = (nextSize: number) => {
    const clamped = Math.min(26, Math.max(14, Math.round(nextSize)));
    setReaderFontSize(clamped);
    try {
      localStorage.setItem("codex_reader_size", String(clamped));
    } catch {}
    if (user) {
      setDoc(
        doc(db, "users", user.uid),
        { readingPrefs: { fontSize: clamped } },
        { merge: true }
      ).catch(() => {});
    }
  };

  const handleUpdateReaderFontFamily = (family: string) => {
    setReaderFontFamily(family);
    try {
      localStorage.setItem("codex_reader_font", family);
    } catch {}
    if (user) {
      setDoc(
        doc(db, "users", user.uid),
        { readingPrefs: { fontFamily: family } },
        { merge: true }
      ).catch(() => {});
    }
  };

  const handleUpdateReaderSurface = (surface: string) => {
    setReaderSurface(surface);
    try {
      localStorage.setItem("codex_reader_surface", surface);
    } catch {}
    if (user) {
      setDoc(
        doc(db, "users", user.uid),
        { readingPrefs: { surface } },
        { merge: true }
      ).catch(() => {});
    }
  };

  const handleToggleNotifPref = async (key: keyof NotifPrefs) => {
    if (!user || savingNotifKey) return;
    const prev = notifPrefs[key];
    const next = !prev;
    const updated = { ...notifPrefs, [key]: next };
    setNotifPrefs(updated);
    setSavingNotifKey(key);
    try {
      await setDoc(
        doc(db, "users", user.uid),
        { notificationPrefs: updated },
        { merge: true }
      );
    } catch {
      setNotifPrefs((p) => ({ ...p, [key]: prev }));
    } finally {
      setSavingNotifKey(null);
    }
  };

  const handleExportAccountData = async () => {
    if (!user || exportingData) return;
    setExportingData(true);
    try {
      const [uSnap, pSnap] = await Promise.all([
        getDoc(doc(db, "users", user.uid)),
        getDoc(doc(db, "users", user.uid, "private", "account")).catch(
          () => null
        ),
      ]);
      const payload = {
        exportedAt: new Date().toISOString(),
        auth: {
          uid: user.uid,
          email: user.email,
          displayName: user.displayName,
          emailVerified: user.emailVerified,
          providers: user.providerData.map((p) => p.providerId),
        },
        profile: uSnap.data() || {},
        privateAccount: pSnap?.data() || {},
      };
      const blob = new Blob([JSON.stringify(payload, null, 2)], {
        type: "application/json",
      });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = `codex_account_data_${user.uid.slice(0, 8)}.json`;
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
      setFeedbackBanner({
        type: "ok",
        text: t("settingsV2ExportDataDone", "Your account data export is ready."),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webRequestSendFailed", "Request could not be sent."),
      });
    } finally {
      setExportingData(false);
    }
  };

  const handleClearLocalCache = async () => {
    if (clearingCache) return;
    setClearingCache(true);
    try {
      if (typeof window !== "undefined") {
        const keepKeys = new Set([
          "codex_locale",
          "codex_theme",
          "codex_reader_size",
          "codex_reader_surface",
          "codex_reader_font",
          "codex_reader_warmth",
          "codex_content_language",
          "codex_adult_mode",
        ]);
        try {
          for (let i = localStorage.length - 1; i >= 0; i--) {
            const k = localStorage.key(i);
            if (k && !keepKeys.has(k) && !k.startsWith("firebase:")) {
              localStorage.removeItem(k);
            }
          }
          sessionStorage.clear();
        } catch {}
        if ("caches" in window) {
          const names = await caches.keys().catch(() => []);
          await Promise.all(names.map((n) => caches.delete(n).catch(() => {})));
        }
      }
      setFeedbackBanner({
        type: "ok",
        text: t("settingsV2CacheClearedMsg", "Cache cleared successfully."),
      });
      refreshCacheEstimate();
    } finally {
      setClearingCache(false);
    }
  };

  const handleSaveSubPrice = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || savingSubPrice || !profile?.isSubscribedAuthor) return;
    const price = clampWriterSubPrice(
      Number.parseInt(subPriceInput, 10),
      economy
    );
    const benefitsList = parseSubscriptionBenefits(subBenefitsInput);
    setSavingSubPrice(true);
    try {
      const fn = httpsCallable<
        { coinPrice: number; benefits: string[]; locale?: string },
        { success: boolean; coinPrice: number; benefits: string[] }
      >(functions, "updateWriterSubscriptionSettings");
      const res = await fn({
        coinPrice: price,
        benefits: benefitsList,
        locale,
      });
      const savedPrice = res.data?.coinPrice ?? price;
      const savedBenefits = Array.isArray(res.data?.benefits)
        ? res.data.benefits
        : benefitsList;
      setSubPriceOverride(String(savedPrice));
      setSubBenefitsOverride(savedBenefits.join("\n"));
      setFeedbackBanner({
        type: "ok",
        text: t(
          "webSubPriceUpdated",
          "Monthly subscription fee updated to {price} Coins.",
          { price: savedPrice }
        ),
      });
    } catch (err) {
      const errText =
        err instanceof Error && err.message
          ? err.message
          : t("webSubPriceSaveFailed", "Subscription fee could not be saved.");
      setFeedbackBanner({ type: "err", text: errText });
    } finally {
      setSavingSubPrice(false);
    }
  };

  const openEditProfile = () => {
    setEditName(profile?.name || user?.displayName || "");
    setEditUsername((profile?.username || "").replace(/^@/, ""));
    setEditBio(profile?.bio || "");
    setEditCoverPic(profile?.coverPic || "");
    setEditTitle(profile?.title || "");
    setEditLocation(profile?.location || "");
    setEditWritingStyle(profile?.writingStyle || "");
    const privBirth = String(privateAccountDoc?.birthDate || "").trim();
    setEditBirthDate(
      privBirth
        ? privBirth.slice(0, 10)
        : profile?.birthDate
          ? String(profile.birthDate).slice(0, 10)
          : ""
    );
    setEditGenres(Array.isArray(profile?.genres) ? profile.genres : []);
    setEditInstagram(profile?.instagram || "");
    setEditTwitter(profile?.twitter || "");
    setEditTiktok(profile?.tiktok || "");
    setEditCustomUrl(profile?.customUrl || "");
    setEditCustomUrlTitle(profile?.customUrlTitle || "");
    setEditOpen(true);
  };

  const handleCoverUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    setUploadingCover(true);
    try {
      const path = `user_covers/${user.uid}_${Date.now()}.jpg`;
      const url = await uploadCompressedWebImage({
        file,
        storagePath: path,
        preset: "banner",
      });
      setEditCoverPic(url);
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webCoverUploadFailed", "Cover image could not be uploaded."),
      });
    } finally {
      setUploadingCover(false);
    }
  };

  const handleSaveProfile = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || savingProfile) return;
    setSavingProfile(true);
    try {
      const cleanName = editName.trim() || "Okur";
      const currentSlug = normalizeCanonicalUsernameSlug(
        profile?.username || ""
      );
      const requestedSlug = normalizeCanonicalUsernameSlug(editUsername);

      let finalSlug = currentSlug;
      if (requestedSlug && requestedSlug !== currentSlug) {
        const claimRes = await claimUniqueUsername(user.uid, requestedSlug);
        if (!claimRes.ok) {
          const errText =
            claimRes.reason === "taken"
              ? t("usernameTaken", "This username is already taken.")
              : claimRes.reason === "reserved"
                ? t(
                    "usernameReserved",
                    "This username is reserved and cannot be used."
                  )
                : claimRes.reason === "cooldown"
                  ? t(
                      "usernameCooldownError",
                      "You can change your username once every 14 days."
                    )
                  : t(
                      "usernameFormatHint",
                      "4–24 characters: lowercase letters (a-z), numbers, dots, or underscores."
                    );
          setFeedbackBanner({ type: "err", text: errText });
          setSavingProfile(false);
          return;
        }
        finalSlug = claimRes.slug;
      }

      let minorByBirth: boolean | undefined = undefined;
      if (editBirthDate.trim()) {
        const age = calculateAgeFromBirthDate(editBirthDate.trim());
        if (age !== null) {
          minorByBirth = age < 18;
        }
      }

      const extraFields: Record<string, unknown> = {
        name: cleanName,
        name_lowercase: cleanName.toLowerCase(),
        bio: editBio.trim(),
        coverPic: editCoverPic.trim(),
        title: editTitle.trim(),
        location: editLocation.trim(),
        writingStyle: editWritingStyle.trim(),
        genres: editGenres,
        instagram: editInstagram.trim(),
        twitter: editTwitter.trim(),
        tiktok: editTiktok.trim(),
        customUrl: editCustomUrl.trim(),
        customUrlTitle: editCustomUrlTitle.trim(),
      };
      if (minorByBirth === true) {
        extraFields.hideFollowLists = true;
        extraFields.isAdultMode = false;
      }
      await updateDoc(doc(db, "users", user.uid), extraFields);
      await updateProfile(user, { displayName: cleanName }).catch(() => {});

      if (editBirthDate.trim()) {
        await setDoc(
          doc(db, "users", user.uid, "private", "account"),
          { birthDate: editBirthDate.trim(), updatedAt: serverTimestamp() },
          { merge: true }
        ).catch(() => {});
        setPrivateAccountDoc((prev) => ({
          ...(prev || {}),
          birthDate: editBirthDate.trim(),
        }));
      }

      await setDoc(
        doc(db, "user_stats", user.uid),
        {
          name: cleanName,
          ...(finalSlug
            ? { username: finalSlug, username_lowercase: finalSlug }
            : {}),
          bio: extraFields.bio,
          coverPic: extraFields.coverPic,
          title: extraFields.title,
          location: extraFields.location,
          writingStyle: extraFields.writingStyle,
          genres: extraFields.genres,
          instagram: extraFields.instagram,
          twitter: extraFields.twitter,
          tiktok: extraFields.tiktok,
          customUrl: extraFields.customUrl,
          customUrlTitle: extraFields.customUrlTitle,
        },
        { merge: true }
      ).catch(() => {});
      setEditOpen(false);
      setFeedbackBanner({
        type: "ok",
        text: t("profileUpdated", "Profile updated!"),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webProfileUpdateFailed", "Profile could not be updated."),
      });
    } finally {
      setSavingProfile(false);
    }
  };

  const handleAvatarUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    try {
      const path = `user_profiles/${user.uid}_${Date.now()}.jpg`;
      const url = await uploadCompressedWebImage({
        file,
        storagePath: path,
        preset: "avatar",
      });
      await updateProfile(user, { photoURL: url });
      await updateDoc(doc(db, "users", user.uid), { profilePic: url });
      await setDoc(
        doc(db, "user_stats", user.uid),
        { profilePic: url },
        { merge: true }
      ).catch(() => {});
      setFeedbackBanner({
        type: "ok",
        text: t(
          "webAvatarUploadedSuccess",
          "Profile photo compressed and uploaded!"
        ),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webPhotoUploadFailed", "Photo could not be uploaded."),
      });
    }
  };

  const handleChangePassword = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !user.email || savingPwd) return;
    setSavingPwd(true);
    try {
      if (newPwd !== confirmPwd) {
        setFeedbackBanner({
          type: "err",
          text: t("passwordsDoNotMatch", "Passwords do not match."),
        });
        setSavingPwd(false);
        return;
      }
      if (isPasswordAccount) {
        const cred = EmailAuthProvider.credential(user.email, curPwd);
        await reauthenticateWithCredential(user, cred);
        await updatePassword(user, newPwd);
        setFeedbackBanner({
          type: "ok",
          text: t(
            "settingsV2PasswordUpdated",
            "Your password has been updated."
          ),
        });
      } else {
        const cred = EmailAuthProvider.credential(user.email, newPwd);
        await linkWithCredential(user, cred);
        setFeedbackBanner({
          type: "ok",
          text: t(
            "settingsAddPasswordSuccess",
            "Password linked to your account."
          ),
        });
      }
      setPwdOpen(false);
      setCurPwd("");
      setNewPwd("");
      setConfirmPwd("");
    } catch (err) {
      const code = (err as { code?: string })?.code || "";
      setFeedbackBanner({
        type: "err",
        text: !isPasswordAccount
          ? code === "auth/requires-recent-login"
            ? t(
                "webDeleteAccountReauthFailed",
                "Please sign in again to complete this security action."
              )
            : t(
                "webRequestSendFailed",
                "Could not link a password to your account."
              )
          : t(
              "webPasswordChangeFailed",
              "Current password could not be verified or new password is invalid."
            ),
      });
    } finally {
      setSavingPwd(false);
    }
  };

  const handleUnblock = async (blockedId: string) => {
    if (!user) return;
    try {
      await deleteDoc(doc(db, "users", user.uid, "blocked_users", blockedId));
      setBlockedList((prev) => prev.filter((x) => x.id !== blockedId));
      setFeedbackBanner({
        type: "ok",
        text: t("unblockSuccess", "User unblocked."),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webRequestSendFailed", "Action failed. Please try again."),
      });
    }
  };

  const handleDeleteAccount = async () => {
    if (!user || deletingAcc) return;
    setDeletingAcc(true);
    try {
      const providers = user.providerData.map((p) => p.providerId);
      if (providers.includes("password") && user.email && deletePwd.trim()) {
        await reauthenticateWithCredential(
          user,
          EmailAuthProvider.credential(user.email, deletePwd)
        );
      } else if (providers.includes("apple.com")) {
        await reauthenticateWithPopup(user, new OAuthProvider("apple.com"));
      } else if (providers.includes("google.com")) {
        await reauthenticateWithPopup(user, new GoogleAuthProvider());
      } else if (user.email) {
        await reauthenticateWithCredential(
          user,
          EmailAuthProvider.credential(user.email, deletePwd)
        );
      }

      const uid = user.uid;
      const oldSlug = normalizeCanonicalUsernameSlug(profile?.username || "");
      await deleteDoc(doc(db, "users", uid, "private", "account")).catch(
        () => {}
      );
      await updateDoc(doc(db, "users", uid), {
        isDeleted: true,
        deletedAt: serverTimestamp(),
        name: "Deleted User",
        name_lowercase: "deleted user",
        username: "@deleted",
        username_lowercase: "",
        profilePic: "",
        coverPic: "",
        photoUrl: "",
        bio: "",
        location: "",
        fcmToken: "",
        email: "",
        birthDate: "",
      }).catch(() => {});
      if (oldSlug) {
        await deleteDoc(doc(db, "usernames", oldSlug)).catch(() => {});
      }
      await deleteDoc(doc(db, "user_stats", uid)).catch(() => {});
      await deleteUser(user);
      router.push("/");
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t(
          "webDeleteAccountReauthFailed",
          "Identity verification for account deletion could not be completed."
        ),
      });
    } finally {
      setDeletingAcc(false);
    }
  };

  const isEligibleForVerification =
    eligibility.works >= 1 &&
    eligibility.views >= 10000 &&
    eligibility.followers >= 1000;
  const isEligibleForSubscription = eligibility.works >= 1;

  const handleRequestVerification = async () => {
    if (!user || submittingVerif || !isEligibleForVerification) return;
    setSubmittingVerif(true);
    try {
      await updateDoc(doc(db, "users", user.uid), {
        verificationRequested: true,
        verificationRequestDate: serverTimestamp(),
      });
      setFeedbackBanner({
        type: "ok",
        text: t(
          "verificationPending",
          "Your verified writer badge request has been received."
        ),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webRequestSendFailed", "Request could not be sent."),
      });
    } finally {
      setSubmittingVerif(false);
    }
  };

  const handleRequestSubscription = async () => {
    if (!user || submittingSubReq || !isEligibleForSubscription) return;
    setSubmittingSubReq(true);
    try {
      await updateDoc(doc(db, "users", user.uid), {
        subscriptionRequested: true,
        subscriptionRequestDate: serverTimestamp(),
      });
      setFeedbackBanner({
        type: "ok",
        text: t(
          "subscriptionPending",
          "Writer subscription application submitted."
        ),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t(
          "webApplicationSendFailed",
          "Application could not be submitted."
        ),
      });
    } finally {
      setSubmittingSubReq(false);
    }
  };

  const handleSendSupportTicket = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || sendingSupport) return;
    const cleanMsg = supportMessage.trim();
    const cleanSubj = supportSubject.trim();
    if (cleanMsg.length < 3) return;
    setSendingSupport(true);
    try {
      await addDoc(collection(db, "user_feedback"), {
        userId: user.uid,
        userName: (profile?.name || user.displayName || "Codex User").slice(
          0,
          120
        ),
        userEmail: (user.email || "").slice(0, 320),
        userProfilePic: (profile?.profilePic || user.photoURL || "").slice(
          0,
          2048
        ),
        subject: cleanSubj.slice(0, 200) || "Web Support",
        message: cleanMsg.slice(0, 5000),
        status: "open",
        isRead: false,
        source: "web_settings",
        createdAt: serverTimestamp(),
      });
      setSupportSubject("");
      setSupportMessage("");
      setFeedbackBanner({
        type: "ok",
        text: t(
          "settingsV2SupportSentSuccess",
          "Your support ticket has been sent. We will reply shortly!"
        ),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webRequestSendFailed", "Request could not be sent."),
      });
    } finally {
      setSendingSupport(false);
    }
  };

  const filteredLanguages = SUPPORTED_LANGUAGE_CODES.filter((code) => {
    const q = langSearch.toLowerCase().trim();
    if (!q) return true;
    return (
      code.toLowerCase().includes(q) ||
      LANGUAGE_NAMES[code].toLowerCase().includes(q)
    );
  });

  const supportFaqs = useMemo(() => {
    const raw = [
      {
        q: t("webHelpFaq1Q", "How can I start writing a story?"),
        a: t(
          "webHelpFaq1A",
          "Open Studio (/studio) from the menu to create a new story, add chapters, and publish."
        ),
      },
      {
        q: t(
          "webHelpFaq2Q",
          "Are my mobile app account and library visible on the web?"
        ),
        a: t(
          "webHelpFaq2A",
          "Yes. Both platforms share the same Firebase account and library."
        ),
      },
      {
        q: t("webHelpFaq3Q", "How do I change the site language?"),
        a: t(
          "webHelpFaq3A",
          "Choose any of the 60 supported languages under Language & Region."
        ),
      },
      {
        q: t("webHelpFaq4Q", "How can I withdraw my earnings to my bank account?"),
        a: t(
          "webHelpFaq4A",
          "Visit Author Wallet (/wallet) once your balance reaches the minimum payout threshold."
        ),
      },
      {
        q: t("webHelpFaq5Q", "Can I use Quote Studio and Scheduled Publishing?"),
        a: t(
          "webHelpFaq5A",
          "Yes! Open Quote Studio from Explore or schedule chapters directly in Studio."
        ),
      },
    ];
    const q = faqQuery.trim().toLowerCase();
    if (!q) return raw;
    return raw.filter(
      (f) => f.q.toLowerCase().includes(q) || f.a.toLowerCase().includes(q)
    );
  }, [faqQuery, t]);

  const tabs: Array<{
    id: SettingsTab;
    label: string;
    icon: React.ComponentType<{ className?: string }>;
  }> = [
    {
      id: "account",
      label: t("settingsV2SectionAccount", "Account & Profile"),
      icon: UserIcon,
    },
    {
      id: "privacy",
      label: t("privacySafetyCenterTitle", "Privacy & Safety"),
      icon: Shield,
    },
    {
      id: "notifications",
      label: t("settingsV2NotificationsTitle", "Notification Preferences"),
      icon: Bell,
    },
    {
      id: "language",
      label: t("settingsV2SectionLanguageContent", "Language & Content"),
      icon: Globe,
    },
    {
      id: "appearance",
      label: t("settingsV2SectionAppearanceReading", "Appearance & Reading"),
      icon: Palette,
    },
    {
      id: "income",
      label: t("incomeSection", "Writer & Income"),
      icon: DollarSign,
    },
    {
      id: "features",
      label: t("featuresSection", "Features"),
      icon: Sparkles,
    },
    {
      id: "support",
      label: t("settingsV2SectionStorageSupport", "Storage, Help & Legal"),
      icon: HelpCircle,
    },
    ...(isStaff
      ? [
          {
            id: "admin" as const,
            label: t("adminPanel", "Admin Panel"),
            icon: ShieldAlert,
          },
        ]
      : []),
  ];

  const isPasswordAccount = !!user?.providerData.some(
    (p) => p.providerId === "password"
  );

  const displayUsername = useMemo(() => {
    const raw = (profile?.username || "").trim();
    if (!raw) return "";
    return raw.startsWith("@") ? raw : `@${raw}`;
  }, [profile?.username]);

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Literary Profile Header */}
      <div className="rounded-[22px] border border-[#F97316]/30 bg-gradient-to-br from-[#0E1017] via-[#131722] to-[#1D1514] p-6 text-[#FAF7F2] shadow-lg">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div className="flex items-center gap-4 min-w-0">
            {user ? (
              <label className="relative h-16 w-16 shrink-0 rounded-full border-2 border-[#F97316] overflow-hidden bg-white/10 flex items-center justify-center cursor-pointer group">
                <SafeImg
                  src={profile?.profilePic || user.photoURL || ""}
                  alt={t("webAvatarAlt", "Avatar")}
                  loading="eager"
                  className="h-full w-full object-cover"
                  fallback={<UserIcon className="h-7 w-7 text-[#FAF7F2]/70" />}
                />
                <input
                  type="file"
                  accept="image/*"
                  onChange={handleAvatarUpload}
                  className="sr-only"
                />
                <span className="absolute inset-0 bg-black/55 opacity-0 group-hover:opacity-100 text-[10px] font-bold text-white flex items-center justify-center transition-opacity">
                  {t("webChange", "Change")}
                </span>
              </label>
            ) : (
              <div className="h-14 w-14 rounded-2xl bg-[#F97316]/15 border border-[#F97316]/35 flex items-center justify-center">
                <Shield className="h-6 w-6 text-[#F97316]" />
              </div>
            )}
            <div className="min-w-0 space-y-1">
              <div className="flex flex-wrap items-center gap-2">
                <span className="inline-flex items-center rounded-full border border-[#F97316]/40 bg-[#F97316]/15 px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-[#F97316]">
                  {t("settings", "SETTINGS")}
                </span>
                {profile?.isVerified && (
                  <span className="inline-flex items-center gap-1 rounded-full border border-[#F97316]/35 bg-[#F97316]/15 px-2 py-0.5 folio-mono text-[10px] font-bold text-[#F97316]">
                    <BadgeCheck className="h-3 w-3" /> VERIFIED
                  </span>
                )}
                {profile?.isPremium && (
                  <span className="inline-flex items-center rounded-full border border-amber-400/35 bg-amber-400/15 px-2 py-0.5 folio-mono text-[10px] font-bold text-amber-300">
                    PRO
                  </span>
                )}
                {isStaff && (
                  <span className="inline-flex items-center rounded-full border border-rose-400/35 bg-rose-500/15 px-2 py-0.5 folio-mono text-[10px] font-bold text-rose-300">
                    {t("admin", "Admin")}
                  </span>
                )}
              </div>
              <h1 className="folio-display text-xl sm:text-2xl font-bold truncate">
                {user
                  ? profile?.name || user.displayName || t("okur", "Reader")
                  : t("settings", "Settings")}
              </h1>
              {user && (
                <p className="folio-mono text-xs text-[#FAF7F2]/65 truncate">
                  {[displayUsername, user.email].filter(Boolean).join(" · ")}
                </p>
              )}
            </div>
          </div>

          {user && (
            <div className="flex flex-wrap items-center gap-2.5">
              <button
                type="button"
                onClick={openEditProfile}
                className="inline-flex items-center gap-1.5 rounded-[12px] border border-white/15 bg-white/10 px-3.5 py-2 text-xs font-bold text-[#FAF7F2] hover:bg-white/15 transition-colors cursor-pointer"
              >
                <Edit3 className="h-3.5 w-3.5 text-[#F97316]" />
                <span>{t("editProfileTitle", "Edit Profile")}</span>
              </button>
              <button
                type="button"
                onClick={() => {
                  signOutUser();
                  router.push("/");
                }}
                className="inline-flex items-center gap-1.5 rounded-[12px] border border-rose-500/35 bg-rose-500/10 px-3.5 py-2 text-xs font-bold text-rose-300 hover:bg-rose-500/20 transition-colors cursor-pointer"
              >
                <LogOut className="h-3.5 w-3.5" />
                <span>{t("logout", "Logout")}</span>
              </button>
            </div>
          )}
        </div>
      </div>

      {feedbackBanner && (
        <div
          className={`folio-bento p-4 text-sm font-semibold flex items-center justify-between gap-3 ${
            feedbackBanner.type === "ok"
              ? "border-[var(--status-success)] text-[var(--status-success)]"
              : "border-[var(--status-danger)] text-[var(--status-danger)]"
          }`}
        >
          <span>{feedbackBanner.text}</span>
          <button
            type="button"
            onClick={() => setFeedbackBanner(null)}
            className="opacity-70 hover:opacity-100 cursor-pointer"
          >
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12 items-start">
        {/* Sidebar Navigation (horizontal scroll pills on mobile, sticky rail on lg+) */}
        <aside className="lg:col-span-3 folio-bento p-2 flex overflow-x-auto gap-1.5 lg:flex-col lg:space-y-1 lg:gap-0 lg:sticky lg:top-20 no-scrollbar">
          {tabs.map((tab) => {
            const Icon = tab.icon;
            const active = activeTab === tab.id;
            return (
              <button
                key={tab.id}
                type="button"
                onClick={() => selectTab(tab.id)}
                className={`shrink-0 lg:w-full flex items-center gap-2.5 lg:gap-3 rounded-[12px] px-3.5 py-2 lg:py-2.5 text-xs lg:text-sm font-semibold transition-colors cursor-pointer text-left ${
                  active
                    ? "bg-[var(--signal-coral)]/12 text-coral border border-[var(--signal-coral)]/30"
                    : "text-ink-secondary hover:bg-elevated hover:text-ink-primary border border-transparent"
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="whitespace-nowrap lg:truncate">{tab.label}</span>
              </button>
            );
          })}
        </aside>

        {/* Main Panel Content */}
        <section className="lg:col-span-9 space-y-5">
          {/* TAB 1: ACCOUNT & PROFILE */}
          {activeTab === "account" && (
            <div className="space-y-4">
              {!loading && !user ? (
                <div className="folio-bento p-8 text-center space-y-4">
                  <p className="text-sm text-ink-secondary">
                    {t(
                      "webSettingsLoginPrompt",
                      "Sign in to manage your account settings, edit your profile, and view your subscriptions."
                    )}
                  </p>
                  <Link
                    prefetch={false}
                    href="/login?next=%2Fsettings"
                    className="folio-btn folio-btn-coral"
                  >
                    {t("login", "Login")}
                  </Link>
                </div>
              ) : (
                <>
                  {user && !user.emailVerified && isPasswordAccount && (
                    <div className="folio-bento p-4 flex flex-wrap items-center justify-between gap-3 border-amber-500/45 bg-amber-500/5">
                      <div className="flex items-center gap-2.5 text-sm">
                        <MailCheck className="h-4 w-4 text-amber-500 shrink-0" />
                        <span>
                          {t(
                            "webEmailNotVerifiedNotice",
                            "Your email address has not been verified yet."
                          )}
                        </span>
                      </div>
                      <button
                        type="button"
                        onClick={() =>
                          sendEmailVerification(user)
                            .then(() =>
                              setFeedbackBanner({
                                type: "ok",
                                text: t(
                                  "webVerificationEmailSent",
                                  "Verification email sent."
                                ),
                              })
                            )
                            .catch(() => {})
                        }
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                      >
                        {t("webSendVerificationShort", "Send Verification")}
                      </button>
                    </div>
                  )}

                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                    <button
                      type="button"
                      onClick={openEditProfile}
                      className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5 text-left cursor-pointer"
                    >
                      <Edit3 className="h-5 w-5 text-coral shrink-0" />
                      <div>
                        <div className="font-bold text-sm">
                          {t("editProfileTitle", "Edit Profile")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {t(
                            "bioLabel",
                            "Update your avatar, cover, bio, genres, and links"
                          )}
                        </div>
                      </div>
                    </button>

                    <Link
                      prefetch={false}
                      href="/wallet?tab=subscriptions"
                      className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5"
                    >
                      <Sparkles className="h-5 w-5 text-amber-500 shrink-0" />
                      <div>
                        <div className="font-bold text-sm">
                          {t("mySubscriptionsTitle", "My Subscriptions")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {t(
                            "webMySubscriptionsDesc",
                            "Writers you subscribe to and your subscriptions"
                          )}
                        </div>
                      </div>
                    </Link>

                    {(isPasswordAccount ||
                      (user?.email &&
                        !user.email
                          .toLowerCase()
                          .endsWith("@privaterelay.appleid.com"))) && (
                      <button
                        type="button"
                        onClick={() => setPwdOpen(true)}
                        className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5 text-left cursor-pointer"
                      >
                        <KeyRound className="h-5 w-5 text-petrol shrink-0" />
                        <div>
                          <div className="font-bold text-sm">
                            {isPasswordAccount
                              ? t("changePassword", "Change Password")
                              : t(
                                  "settingsAddPasswordTitle",
                                  "Create a Login Password"
                                )}
                          </div>
                          <div className="text-xs text-ink-secondary">
                            {isPasswordAccount
                              ? t(
                                  "webChangePasswordDesc",
                                  "Securely update your account password"
                                )
                              : t(
                                  "settingsAddPasswordDesc",
                                  "Link a password to your social account so you can also sign in with email."
                                )}
                          </div>
                        </div>
                      </button>
                    )}

                    <button
                      type="button"
                      disabled={exportingData}
                      onClick={handleExportAccountData}
                      className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5 text-left cursor-pointer disabled:opacity-60"
                    >
                      <Download className="h-5 w-5 text-teal-500 shrink-0" />
                      <div>
                        <div className="font-bold text-sm">
                          {t(
                            "settingsV2ExportDataTitle",
                            "Download My Data (GDPR)"
                          )}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {exportingData
                            ? t("loading", "Loading...")
                            : t(
                                "settingsV2ExportDataSubtitle",
                                "Export your profile and preferences as JSON"
                              )}
                        </div>
                      </div>
                    </button>

                    <button
                      type="button"
                      onClick={() => setDeleteOpen(true)}
                      className="folio-bento p-5 flex items-center gap-3.5 text-left border-[var(--status-danger)]/40 hover:border-[var(--status-danger)] cursor-pointer sm:col-span-2"
                    >
                      <Trash2 className="h-5 w-5 text-[var(--status-danger)] shrink-0" />
                      <div>
                        <div className="font-bold text-sm text-[var(--status-danger)]">
                          {t("deleteAccount", "Delete Account")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {t(
                            "webDeleteAccountShortDesc",
                            "Permanently delete your account and all your data"
                          )}
                        </div>
                      </div>
                    </button>
                  </div>
                </>
              )}
            </div>
          )}

          {/* TAB 2: PRIVACY, SAFETY & BLOCKED USERS */}
          {activeTab === "privacy" && (
            <div className="space-y-5">
              {!loading && !user ? (
                <div className="folio-bento p-8 text-center space-y-4">
                  <p className="text-sm text-ink-secondary">
                    {t(
                      "webSettingsLoginPrompt",
                      "Sign in to manage your privacy and safety settings."
                    )}
                  </p>
                  <Link
                    prefetch={false}
                    href="/login?next=%2Fsettings%3Ftab%3Dprivacy"
                    className="folio-btn folio-btn-coral"
                  >
                    {t("login", "Login")}
                  </Link>
                </div>
              ) : (
                <>
                  <WebPrivacySafetyCard />

                  <div className="folio-bento p-5 sm:p-6 space-y-4">
                    <div className="flex items-center justify-between gap-3">
                      <div className="flex items-center gap-2.5">
                        <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-rose-500/12 text-rose-500">
                          <UserX className="h-4.5 w-4.5" />
                        </div>
                        <div>
                          <h3 className="folio-display text-base font-bold">
                            {t("webBlockedUsersTitle", "Blocked Users")} (
                            {blockedList.length})
                          </h3>
                          <p className="text-xs text-ink-secondary">
                            {t(
                              "webBlockedUsersDesc",
                              "View and unblock users on your block list"
                            )}
                          </p>
                        </div>
                      </div>
                    </div>

                    {blockedList.length > 0 && (
                      <div className="relative">
                        <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
                        <input
                          type="search"
                          value={blockedSearch}
                          onChange={(e) => setBlockedSearch(e.target.value)}
                          placeholder={t("search", "Search")}
                          className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
                        />
                      </div>
                    )}

                    {blockedLoading ? (
                      <p className="text-xs text-ink-muted py-4">
                        {t("loading", "Loading...")}
                      </p>
                    ) : blockedList.length === 0 ? (
                      <p className="text-xs text-ink-muted py-2">
                        {t("noBlockedUsers", "You have not blocked any users.")}
                      </p>
                    ) : (
                      <div className="divide-y divide-border-subtle">
                        {blockedList
                          .filter((b) =>
                            !blockedSearch.trim()
                              ? true
                              : (b.userName || "")
                                  .toLowerCase()
                                  .includes(blockedSearch.trim().toLowerCase())
                          )
                          .map((b) => (
                          <div
                            key={b.id}
                            className="py-3 flex items-center justify-between gap-3"
                          >
                            <Link
                              prefetch={false}
                              href={`/user/${b.id}`}
                              className="flex items-center gap-3 min-w-0 hover:text-coral transition-colors"
                            >
                              <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0 border border-border-subtle">
                                <SafeImg
                                  src={b.profilePic || ""}
                                  alt={b.userName || t("unknown", "Unknown")}
                                  className="h-full w-full object-cover"
                                  fallback={
                                    <div className="h-full w-full flex items-center justify-center">
                                      <UserIcon className="h-4 w-4 text-ink-muted" />
                                    </div>
                                  }
                                />
                              </div>
                              <span className="text-sm font-semibold truncate">
                                {b.userName && b.userName !== "Unknown User"
                                  ? b.userName
                                  : t("unknown", "Unknown")}
                              </span>
                            </Link>
                            <button
                              type="button"
                              onClick={() => handleUnblock(b.id)}
                              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs shrink-0"
                            >
                              {t("unblock", "Unblock")}
                            </button>
                          </div>
                        ))}
                      </div>
                    )}
                  </div>
                </>
              )}
            </div>
          )}

          {/* TAB 3: GRANULAR NOTIFICATION PREFERENCES (MOBILE PARITY) */}
          {activeTab === "notifications" && (
            <div className="folio-bento p-6 space-y-5">
              {!loading && !user ? (
                <div className="py-6 text-center space-y-4">
                  <p className="text-sm text-ink-secondary">
                    {t(
                      "webSettingsLoginPrompt",
                      "Sign in to manage notification preferences."
                    )}
                  </p>
                  <Link
                    prefetch={false}
                    href="/login?next=%2Fsettings%3Ftab%3Dnotifications"
                    className="folio-btn folio-btn-coral"
                  >
                    {t("login", "Login")}
                  </Link>
                </div>
              ) : (
                <>
                  <div className="flex items-center gap-3">
                    <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-coral/12 text-coral">
                      <Bell className="h-5 w-5" />
                    </div>
                    <div>
                      <h2 className="folio-display text-xl font-bold">
                        {t(
                          "settingsV2NotificationsTitle",
                          "Notification Preferences"
                        )}
                      </h2>
                      <p className="text-xs text-ink-secondary">
                        {t(
                          "settingsV2NotificationsSubtitle",
                          "Choose which alerts you receive"
                        )}
                      </p>
                    </div>
                  </div>

                  <div className="divide-y divide-border-subtle">
                    {(
                      [
                        [
                          "newChapters",
                          t(
                            "settingsV2NotifNewChapters",
                            "New Chapters & Updates"
                          ),
                        ],
                        [
                          "comments",
                          t("settingsV2NotifComments", "Comments & Replies"),
                        ],
                        [
                          "directMessages",
                          t("settingsV2NotifDirectMessages", "Direct Messages"),
                        ],
                        [
                          "bookClubs",
                          t("settingsV2NotifBookClubs", "Book Clubs"),
                        ],
                        [
                          "followers",
                          t(
                            "settingsV2NotifFollowers",
                            "New Followers & Likes"
                          ),
                        ],
                        [
                          "announcements",
                          t(
                            "settingsV2NotifAnnouncements",
                            "Platform News & Updates"
                          ),
                        ],
                        [
                          "streak",
                          t(
                            "settingsV2NotifStreak",
                            "Reading & Writing Reminders"
                          ),
                        ],
                      ] as Array<[keyof NotifPrefs, string]>
                    ).map(([key, label]) => {
                      const enabled = notifPrefs[key];
                      return (
                        <div
                          key={key}
                          className="py-3.5 flex items-center justify-between gap-4"
                        >
                          <span className="text-sm font-semibold text-ink-primary">
                            {label}
                          </span>
                          <button
                            type="button"
                            disabled={savingNotifKey === key}
                            onClick={() => handleToggleNotifPref(key)}
                            className={`h-7 w-12 rounded-full transition-colors p-1 cursor-pointer shrink-0 ${
                              enabled
                                ? "bg-[var(--signal-coral)]"
                                : "bg-border-subtle"
                            }`}
                            aria-label={label}
                          >
                            <span
                              className={`block h-5 w-5 rounded-full bg-white transition-transform ${
                                enabled ? "translate-x-5" : "translate-x-0"
                              }`}
                            />
                          </button>
                        </div>
                      );
                    })}
                  </div>
                </>
              )}
            </div>
          )}

          {/* TAB 4: 60 LANGUAGES + 60 CONTENT LANGUAGES + CHILD-SAFE +18 */}
          {activeTab === "language" && (
            <div className="space-y-5">
              {/* Story Content Language (All 60 Languages) & Child-Safe +18 */}
              <div className="folio-bento p-6 space-y-4">
                <h2 className="folio-display text-lg font-bold">
                  {t(
                    "webReadingContentPrefsTitle",
                    "Reading & Content Preferences"
                  )}
                </h2>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div className="space-y-1.5">
                    <label className="text-xs font-semibold text-ink-secondary">
                      {t(
                        "settingsV2ContentLanguageTitle",
                        "Story Content Language"
                      )}
                    </label>
                    <select
                      value={contentLang || "all"}
                      onChange={(e) => handleSaveContentLang(e.target.value)}
                      className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    >
                      <option value="all">
                        {t("settingsV2ContentLanguageAll", "All Languages")}
                      </option>
                      {SUPPORTED_LANGUAGE_CODES.map((code) => (
                        <option key={code} value={code}>
                          {LANGUAGE_NAMES[code]}
                        </option>
                      ))}
                    </select>
                  </div>

                  <div
                    className={`folio-bento-elevated p-4 flex items-center justify-between gap-3 ${
                      isMinorAccount
                        ? "border-amber-500/40 bg-amber-500/5"
                        : ""
                    }`}
                  >
                    <div>
                      <div className="text-sm font-bold flex items-center gap-1.5">
                        {isMinorAccount ? (
                          <Lock className="h-4 w-4 text-amber-500 shrink-0" />
                        ) : (
                          <Eye className="h-4 w-4 text-coral shrink-0" />
                        )}
                        <span>
                          {t(
                            "webShowAdultContentToggle",
                            "Show +18 Adult Content"
                          )}
                        </span>
                      </div>
                      <p
                        className={`text-xs mt-0.5 ${
                          isMinorAccount
                            ? "text-amber-600 dark:text-amber-400 font-medium"
                            : "text-ink-muted"
                        }`}
                      >
                        {isMinorAccount
                          ? t(
                              "settingsV2AdultFilterMinorLocked",
                              "Protected for ages 13–17. Mature (+18) content is permanently hidden."
                            )
                          : t(
                              "webShowAdultContentDesc",
                              "Include mature-rated works in Discover and search"
                            )}
                      </p>
                    </div>
                    <button
                      type="button"
                      disabled={isMinorAccount}
                      onClick={handleToggleAdultMode}
                      className={`h-7 w-12 rounded-full transition-colors p-1 shrink-0 ${
                        isMinorAccount
                          ? "bg-border-subtle opacity-50 cursor-not-allowed"
                          : adultMode
                            ? "bg-[var(--signal-coral)] cursor-pointer"
                            : "bg-border-subtle cursor-pointer"
                      }`}
                      aria-label={t(
                        "webShowAdultContentToggle",
                        "Show +18 Adult Content"
                      )}
                    >
                      <span
                        className={`block h-5 w-5 rounded-full bg-white transition-transform ${
                          adultMode && !isMinorAccount
                            ? "translate-x-5"
                            : "translate-x-0"
                        }`}
                      />
                    </button>
                  </div>
                </div>
              </div>

              {/* 60 App Languages */}
              <div className="folio-bento p-6 space-y-5">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <div>
                    <h2 className="folio-display text-xl font-bold">
                      {t("settingsV2AppLanguageTitle", "App Language")}
                    </h2>
                    <p className="text-sm text-ink-secondary">
                      {t(
                        "webLanguageSectionDesc",
                        "The website opens in your browser language; you can select any language below."
                      )}
                    </p>
                  </div>
                  <button
                    type="button"
                    onClick={() => setLocale("auto")}
                    className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs"
                  >
                    {t("settingsV2AppLanguageAuto", "Device Language (Auto)")}
                  </button>
                </div>

                <div className="relative">
                  <Search className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-muted" />
                  <input
                    type="search"
                    value={langSearch}
                    onChange={(e) => setLangSearch(e.target.value)}
                    placeholder={t(
                      "webSearchLanguagePlaceholder",
                      "Search language or code (tr, en, de, ja, ar...)"
                    )}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
                  />
                </div>

                <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-2.5">
                  {filteredLanguages.map((code) => {
                    const selected = code === locale;
                    return (
                      <button
                        key={code}
                        type="button"
                        onClick={() => setLocale(code as SupportedLocale)}
                        className={`flex items-center justify-between rounded-[14px] border px-4 py-3 text-sm font-semibold transition-colors cursor-pointer ${
                          selected
                            ? "border-coral bg-[var(--signal-coral)]/12 text-coral"
                            : "border-border-subtle bg-canvas text-ink-primary hover:border-coral/60"
                        }`}
                      >
                        <span className="truncate">{LANGUAGE_NAMES[code]}</span>
                        {selected && <Check className="h-4 w-4 shrink-0" />}
                      </button>
                    );
                  })}
                </div>
              </div>
            </div>
          )}

          {/* TAB 5: APPEARANCE, READING FONT SIZE & CACHE */}
          {activeTab === "appearance" && (
            <div className="space-y-4">
              <div className="folio-bento p-6 space-y-5">
                <div>
                  <h2 className="folio-display text-xl font-bold">
                    {t("appearanceSettings", "Appearance Settings")}
                  </h2>
                  <p className="text-sm text-ink-secondary">
                    {t(
                      "webThemeModePrompt",
                      "Select the Kinetic Folio theme as system, light, or dark."
                    )}
                  </p>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
                  <button
                    type="button"
                    onClick={() => setTheme("light")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "light"
                        ? "!border-coral bg-[#F2F2EE] text-[#111110]"
                        : ""
                    }`}
                  >
                    <span className="folio-badge folio-badge-coral">
                      {t("webLightBadge", "LIGHT")}
                    </span>
                    <div className="folio-display text-base font-bold">
                      {t("themeLight", "Gallery Limestone")}
                    </div>
                    <p className="text-xs opacity-75">
                      {t(
                        "webLightThemeDesc",
                        "Warm paper surface with high readability."
                      )}
                    </p>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTheme("dark")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "dark"
                        ? "!border-coral bg-[#141619] text-[#F5F5F0]"
                        : ""
                    }`}
                  >
                    <span className="folio-badge folio-badge-petrol">
                      {t("webDarkBadge", "DARK")}
                    </span>
                    <div className="folio-display text-base font-bold">
                      {t("themeDark", "Obsidian Block")}
                    </div>
                    <p className="text-xs opacity-75">
                      {t(
                        "webDarkThemeDesc",
                        "Low-glare dark mode for night reading."
                      )}
                    </p>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTheme("system")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "system"
                        ? "!border-coral bg-[var(--signal-coral)]/10"
                        : ""
                    }`}
                  >
                    <span className="folio-badge inline-flex items-center gap-1">
                      <Monitor className="h-3 w-3" />{" "}
                      {t("webSystemBadge", "SYSTEM")}
                    </span>
                    <div className="folio-display text-base font-bold">
                      {t("themeSystem", "Auto (System)")}
                    </div>
                    <p className="text-xs opacity-75">
                      {t(
                        "webSystemThemeDesc",
                        "Automatically adapts to your device light/dark setting."
                      )}
                    </p>
                  </button>
                </div>
              </div>

              {/* Default Reading Font Size (Synced with ChapterReaderClient) */}
              <div className="folio-bento p-6 space-y-4">
                <div className="flex items-center justify-between gap-3">
                  <div className="flex items-center gap-2.5">
                    <Type className="h-5 w-5 text-coral" />
                    <h3 className="folio-display text-lg font-bold">
                      {t(
                        "settingsV2ReadingDefaultsTitle",
                        "Default Reading Font Size"
                      )}
                    </h3>
                  </div>
                  <span className="folio-badge folio-badge-coral folio-mono">
                    {readerFontSize} PX
                  </span>
                </div>
                <input
                  type="range"
                  min={14}
                  max={26}
                  step={1}
                  value={readerFontSize}
                  onChange={(e) =>
                    handleUpdateReaderFontSize(Number(e.target.value))
                  }
                  className="w-full accent-[var(--signal-coral)]"
                />
                <div
                  className="rounded-[14px] border border-border-subtle p-4 transition-colors"
                  style={{
                    backgroundColor:
                      readerSurface === "nocturnal"
                        ? "#0E1017"
                        : readerSurface === "sepia"
                          ? "#F3E7D3"
                          : readerSurface === "paper"
                            ? "#FFFFFF"
                            : "#FDFBF7",
                    color:
                      readerSurface === "nocturnal"
                        ? "#FAF7F2"
                        : readerSurface === "sepia"
                          ? "#3E2C1C"
                          : "#1F2937",
                  }}
                >
                  <p
                    className={`leading-relaxed ${
                      readerFontFamily === "Playfair Display"
                        ? "folio-display"
                        : readerFontFamily === "JetBrains Mono"
                          ? "folio-mono"
                          : ""
                    }`}
                    style={{ fontSize: `${readerFontSize}px` }}
                  >
                    {t(
                      "settingsV2ReadingSampleText",
                      "Every story opens a new universe."
                    )}
                  </p>
                </div>
                <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
                  <div className="flex flex-wrap items-center gap-1.5">
                    {(
                      [
                        ["Inter", "Sans"],
                        ["Playfair Display", "Serif"],
                        ["JetBrains Mono", "Mono"],
                      ] as const
                    ).map(([fontId, label]) => (
                      <button
                        key={fontId}
                        type="button"
                        onClick={() => handleUpdateReaderFontFamily(fontId)}
                        className={`rounded-lg border px-3 py-1 text-xs font-bold cursor-pointer ${
                          readerFontFamily === fontId
                            ? "border-coral bg-[var(--signal-coral)]/15 text-coral"
                            : "border-border-subtle bg-elevated text-ink-secondary"
                        }`}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                  <div className="flex items-center gap-2">
                    {(
                      [
                        ["parchment", "#FDFBF7", "#1F2937"],
                        ["paper", "#FFFFFF", "#111827"],
                        ["sepia", "#F3E7D3", "#3E2C1C"],
                        ["nocturnal", "#0E1017", "#FAF7F2"],
                      ] as const
                    ).map(([sid, bg, fg]) => (
                      <button
                        key={sid}
                        type="button"
                        onClick={() => handleUpdateReaderSurface(sid)}
                        className={`h-8 w-8 rounded-full text-[11px] font-bold flex items-center justify-center cursor-pointer transition-transform hover:scale-105 ${
                          readerSurface === sid
                            ? "ring-2 ring-[var(--signal-coral)] ring-offset-2 ring-offset-[var(--surface-card)]"
                            : "border border-border-subtle"
                        }`}
                        style={{ backgroundColor: bg, color: fg }}
                      >
                        Aa
                      </button>
                    ))}
                  </div>
                </div>
              </div>

              {/* Storage & Cache */}
              <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                <div>
                  <div className="font-bold text-sm flex items-center gap-2">
                    <span>{t("settingsV2CacheTitle", "Storage & Cache")}</span>
                    {cacheKb > 0 && (
                      <span className="folio-badge folio-mono text-[10px]">
                        {cacheKb >= 1024
                          ? `${(cacheKb / 1024).toFixed(1)} MB`
                          : `${cacheKb} KB`}
                      </span>
                    )}
                  </div>
                  <div className="text-xs text-ink-secondary">
                    {t(
                      "settingsV2CacheSubtitle",
                      "Clear cached images and temporary files"
                    )}
                  </div>
                </div>
                <button
                  type="button"
                  disabled={clearingCache}
                  onClick={handleClearLocalCache}
                  className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                >
                  {clearingCache
                    ? t("loading", "Loading...")
                    : t("settingsV2CacheClearBtn", "Clear Cache")}
                </button>
              </div>
            </div>
          )}

          {/* TAB 6: MONETIZATION & CREATOR (NO DUPLICATE CARDS + REAL ELIGIBILITY) */}
          {activeTab === "income" && (
            <div className="space-y-3.5">
              <Link
                prefetch={false}
                href="/wallet"
                className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-4"
              >
                <div className="flex items-center gap-3.5">
                  <Wallet className="h-5 w-5 text-coral shrink-0" />
                  <div>
                    <div className="font-bold text-sm">
                      {t(
                        "webWriterWalletCoinsStore",
                        "Writer Wallet & Coin Store"
                      )}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      {t(
                        "webWalletSummaryDesc",
                        "Coin balance, earnings, bank withdrawal requests, and packages"
                      )}
                    </div>
                  </div>
                </div>
                <span className="folio-badge">
                  {t("webOpenBadgeArrow", "OPEN →")}
                </span>
              </Link>

              {user && (
                <Link
                  prefetch={false}
                  href="/studio"
                  className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-4"
                >
                  <div className="flex items-center gap-3.5">
                    <DollarSign className="h-5 w-5 text-petrol shrink-0" />
                    <div>
                      <div className="font-bold text-sm">
                        {t("storyPricingSettings", "Story Pricing Settings")}
                      </div>
                      <div className="text-xs text-ink-secondary">
                        {t(
                          "pricingSettingsSubtitle",
                          "Per-chapter pricing ({min}–{max} Codex Coins cap · 1 Coin = {coinPrice}) & bulk discounts",
                          {
                            min: economy.minChapterPrice,
                            max: economy.maxChapterPrice,
                            coinPrice:
                              locale === "tr"
                                ? `${economy.baseCoinPriceTL.toFixed(0)} ₺`
                                : `$${economy.baseCoinPriceUSD.toFixed(2)}`,
                          }
                        )}
                      </div>
                    </div>
                  </div>
                  <span className="folio-badge">
                    {t("webOpenBadgeArrow", "OPEN →")}
                  </span>
                </Link>
              )}

              {user && profile?.isSubscribedAuthor && (
                <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                  <div className="flex items-center gap-3.5">
                    <Users className="h-5 w-5 text-coral shrink-0" />
                    <div>
                      <div className="font-bold text-sm">
                        {t("mySubscribers", "My Subscribers")}
                      </div>
                      <div className="text-xs text-ink-secondary">
                        {t(
                          "webMySubscribersDesc",
                          "View readers subscribed to you monthly."
                        )}
                      </div>
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={openSubscribersModal}
                    className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                  >
                    {t("webViewSubscribersBtn", "View Subscribers")}
                  </button>
                </div>
              )}

              {user && profile?.isSubscribedAuthor && (
                <form
                  onSubmit={handleSaveSubPrice}
                  className="folio-bento p-5 space-y-4"
                >
                  <div className="flex flex-wrap items-center justify-between gap-4">
                    <div className="flex items-center gap-3.5">
                      <DollarSign className="h-5 w-5 text-petrol" />
                      <div>
                        <div className="font-bold text-sm">
                          {t(
                            "webMonthlyWriterSubFeeLabel",
                            "Monthly Writer Subscription Fee (Coin)"
                          )}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {t(
                            "subSafetyCapRange",
                            "{min}–{max} Codex Coins (max {maxCurrency} safety cap · exceeding not allowed)",
                            {
                              min: subBounds.minCoins,
                              max: subBounds.maxCoins,
                              maxCurrency:
                                locale === "tr"
                                  ? `${subBounds.maxTL.toFixed(0)} ₺`
                                  : `$${subBounds.maxUSD.toFixed(2)}`,
                            }
                          )}
                        </div>
                      </div>
                    </div>
                    <div className="flex items-center gap-2">
                      <input
                        type="number"
                        min={subBounds.minCoins}
                        max={subBounds.maxCoins}
                        value={subPriceInput}
                        onChange={(e) => {
                          const raw = e.target.value;
                          const parsed = Number.parseInt(raw, 10);
                          if (
                            Number.isFinite(parsed) &&
                            parsed > subBounds.maxCoins
                          ) {
                            setSubPriceOverride(String(subBounds.maxCoins));
                          } else {
                            setSubPriceOverride(raw);
                          }
                        }}
                        className="h-9 w-24 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-sm font-mono"
                      />
                      <button
                        type="submit"
                        disabled={savingSubPrice}
                        className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
                      >
                        {savingSubPrice ? "..." : t("save", "Save")}
                      </button>
                    </div>
                  </div>
                  {(() => {
                    const isTrCurrency = locale === "tr";
                    const previewCoins = clampWriterSubPrice(
                      Number.parseInt(subPriceInput, 10),
                      economy
                    );
                    const isFounding = profile?.isFoundingAuthor === true;
                    const authorRates = getAuthorNetPerPaidCoin(economy, isFounding);
                    const earnedCoins =
                      Math.round(previewCoins * authorRates.share * 100) / 100;
                    const netTL =
                      previewCoins *
                      authorRates.tl *
                      (1 - economy.withdrawalTaxRate);
                    const netUSD =
                      previewCoins *
                      authorRates.usd *
                      (1 - economy.withdrawalTaxRate);
                    return (
                      <div className="space-y-2">
                        <input
                          type="range"
                          min={subBounds.minCoins}
                          max={subBounds.maxCoins}
                          value={previewCoins}
                          onChange={(e) => setSubPriceOverride(e.target.value)}
                          className="w-full accent-[var(--signal-coral)]"
                        />
                        <div className="rounded-[10px] border border-emerald-500/25 bg-emerald-500/5 px-3 py-2 text-xs flex flex-wrap items-center justify-between gap-2">
                          <span className="text-ink-secondary">
                            {t(
                              "subNetPayoutWithCoins",
                              "Net writer payout per subscriber ({share}% · {coins} Coins):",
                              {
                                share: authorRates.sharePct,
                                coins: previewCoins,
                              }
                            )}
                          </span>
                          <span className="folio-mono font-bold text-emerald-600 dark:text-emerald-400">
                            {t(
                              "pricingEarnedCoinsAmount",
                              "{earned} Earned Coins • {netCurrency}",
                              {
                                earned: earnedCoins.toFixed(2),
                                netCurrency: isTrCurrency
                                  ? `${netTL.toFixed(2)} ₺ (Global: $${netUSD.toFixed(2)})`
                                  : `$${netUSD.toFixed(2)} (TR: ${netTL.toFixed(2)} ₺)`,
                              }
                            )}
                          </span>
                        </div>
                      </div>
                    );
                  })()}
                  <div className="space-y-1.5">
                    <label className="block text-xs font-semibold text-ink-secondary">
                      {t("premiumBenefits", "Premium Benefits")}
                    </label>
                    <textarea
                      rows={2}
                      value={subBenefitsInput}
                      onChange={(e) => setSubBenefitsOverride(e.target.value)}
                      placeholder={t(
                        "subscribeBenefit",
                        "Access exclusive content and support your author."
                      )}
                      className="w-full rounded-[10px] border border-border-subtle bg-canvas p-2.5 text-xs"
                    />
                  </div>
                </form>
              )}

              {/* Verified Writer Badge with Mobile-Parity Eligibility Checklist */}
              <div className="folio-bento p-5 space-y-3.5">
                <div className="flex flex-wrap items-center justify-between gap-4">
                  <div className="flex items-center gap-3.5">
                    <BadgeCheck className="h-5 w-5 text-coral shrink-0" />
                    <div>
                      <div className="font-bold text-sm">
                        {profile?.isVerified
                          ? t(
                              "verificationActive",
                              "Verified Writer Badge Active"
                            )
                          : t(
                              "webVerifiedBadgeApplicationTitle",
                              "Verified Writer Badge Application"
                            )}
                      </div>
                      <div className="text-xs text-ink-secondary">
                        {t(
                          "webVerifiedBadgeApplyDesc",
                          "Display a verified writer badge on your profile."
                        )}
                      </div>
                    </div>
                  </div>
                  {user &&
                    !profile?.isVerified &&
                    (profile?.verificationRequested ? (
                      <span className="folio-badge inline-flex items-center gap-1 text-amber-600">
                        <Clock className="h-3.5 w-3.5" />{" "}
                        {t("webUnderReviewBadge", "Under Review")}
                      </span>
                    ) : (
                      <button
                        type="button"
                        disabled={
                          submittingVerif ||
                          !eligibility.loaded ||
                          !isEligibleForVerification
                        }
                        onClick={handleRequestVerification}
                        className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs disabled:opacity-45 disabled:cursor-not-allowed"
                      >
                        {submittingVerif
                          ? "..."
                          : t("webApplyBtn", "Apply")}
                      </button>
                    ))}
                </div>

                {user && !profile?.isVerified && !profile?.verificationRequested && (
                  <div className="grid grid-cols-1 sm:grid-cols-3 gap-2 pt-1">
                    {[
                      {
                        label: t("storyRequirement", "Published Stories"),
                        val: eligibility.works,
                        target: 1,
                        met: eligibility.works >= 1,
                      },
                      {
                        label: t("viewsRequirement", "Total Views"),
                        val: eligibility.views,
                        target: 10000,
                        met: eligibility.views >= 10000,
                      },
                      {
                        label: t("followersRequirement", "Followers"),
                        val: eligibility.followers,
                        target: 1000,
                        met: eligibility.followers >= 1000,
                      },
                    ].map((req) => (
                      <div
                        key={req.label}
                        className={`rounded-[12px] border p-2.5 text-xs ${
                          req.met
                            ? "border-emerald-500/35 bg-emerald-500/5"
                            : "border-border-subtle bg-elevated/60"
                        }`}
                      >
                        <div className="flex items-center justify-between gap-2 font-semibold">
                          <span className="truncate">{req.label}</span>
                          {req.met && (
                            <Check className="h-3.5 w-3.5 text-emerald-500 shrink-0" />
                          )}
                        </div>
                        <div className="folio-mono text-[11px] text-ink-muted mt-1">
                          {req.val.toLocaleString()} /{" "}
                          {req.target.toLocaleString()}
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              {/* Writer Subscription System Application */}
              <div className="folio-bento p-5 space-y-3">
                <div className="flex flex-wrap items-center justify-between gap-4">
                  <div className="flex items-center gap-3.5">
                    <Sparkles className="h-5 w-5 text-petrol shrink-0" />
                    <div>
                      <div className="font-bold text-sm">
                        {t(
                          "webWriterSubSystemApplyTitle",
                          "Writer Subscription System Application"
                        )}
                      </div>
                      <div className="text-xs text-ink-secondary">
                        {t(
                          "webWriterSubSystemApplyDesc",
                          "Offer exclusive monthly subscription perks to your readers."
                        )}
                      </div>
                    </div>
                  </div>
                  {user &&
                    (profile?.isSubscribedAuthor ? (
                      <span className="folio-badge inline-flex items-center gap-1 text-emerald-600 border-emerald-500/40 bg-emerald-500/10">
                        <Check className="h-3.5 w-3.5" />{" "}
                        {t("subscriptionActive", "Subscription Active")}
                      </span>
                    ) : profile?.subscriptionRequested ? (
                      <span className="folio-badge inline-flex items-center gap-1 text-amber-600">
                        <Clock className="h-3.5 w-3.5" />{" "}
                        {t("webApplicationSentBadge", "Application Sent")}
                      </span>
                    ) : (
                      <button
                        type="button"
                        disabled={
                          submittingSubReq ||
                          !eligibility.loaded ||
                          !isEligibleForSubscription
                        }
                        onClick={handleRequestSubscription}
                        className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs disabled:opacity-45 disabled:cursor-not-allowed"
                      >
                        {submittingSubReq
                          ? "..."
                          : t("webApplyBtn", "Apply")}
                      </button>
                    ))}
                </div>
                {user &&
                  !profile?.isSubscribedAuthor &&
                  !profile?.subscriptionRequested && (
                    <div className="text-xs text-ink-muted folio-mono">
                      {t("storyRequirement", "Published Stories")}:{" "}
                      {eligibility.works} / 1
                    </div>
                  )}
              </div>
            </div>
          )}

          {/* TAB 7: COMMUNITY FEATURES */}
          {activeTab === "features" && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
              {[
                {
                  href: "/clubs",
                  title: t("bookClubsTitle", "Book Clubs"),
                  desc: t(
                    "webBookClubsCardDesc",
                    "Vote for the book of the week, join clubs, and discuss."
                  ),
                  icon: BookOpen,
                },
                {
                  href: "/challenges",
                  title: t(
                    "webChallengesTitle",
                    "Reading Goals & Writing Streak"
                  ),
                  desc: t(
                    "webChallengesCardDesc",
                    "Track your daily writing streak, marathons, and annual reading goal."
                  ),
                  icon: Flame,
                },
                {
                  href: "/wrapped",
                  title: t("webWrappedCardTitle", "Codex Summary (Wrapped)"),
                  desc: t(
                    "webWrappedCardDesc",
                    "View your reading/writing stats and achievements recap."
                  ),
                  icon: Award,
                },
                {
                  href: "/leaderboard",
                  title: t("leaderboard", "Leaderboard"),
                  desc: t(
                    "webLeaderboardCardDesc",
                    "Discover the most active readers, writers, and top-read stories."
                  ),
                  icon: Trophy,
                },
              ].map((item) => {
                const Icon = item.icon;
                return (
                  <Link
                    prefetch={false}
                    key={item.href}
                    href={item.href}
                    className="folio-bento folio-bento-interactive p-5 space-y-2"
                  >
                    <Icon className="h-5 w-5 text-coral" />
                    <div className="folio-display text-base font-bold">
                      {item.title}
                    </div>
                    <p className="text-xs text-ink-secondary">{item.desc}</p>
                  </Link>
                );
              })}
            </div>
          )}

          {/* TAB 8: SUPPORT, FAQ & LEGAL */}
          {activeTab === "support" && (
            <div className="space-y-5">
              {/* Live Support Center Bridge */}
              <div className="rounded-[20px] border border-[#F97316]/35 bg-gradient-to-br from-[#0E1017] via-[#151822] to-[#231510] p-6 text-[#FAF7F2] flex flex-wrap items-center justify-between gap-4">
                <div className="space-y-1 max-w-xl">
                  <span className="inline-flex items-center gap-1.5 rounded-full border border-[#F97316]/40 bg-[#F97316]/15 px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase text-[#F97316]">
                    {t("helpCenterLiveBadge", "LIVE SUPPORT")}
                  </span>
                  <h2 className="folio-display text-lg font-bold">
                    {t("helpCenterHeroTitle", "Codex Help & Live Support Center")}
                  </h2>
                  <p className="text-xs text-[#FAF7F2]/75">
                    {t(
                      "helpCenterHeroSubtitle",
                      "Connect directly with specialist support agents by category and track your tickets in real time."
                    )}
                  </p>
                </div>
                <Link
                  prefetch={false}
                  href="/help"
                  className="folio-btn folio-btn-coral !py-2.5 !px-5 !text-xs shrink-0"
                >
                  {t("helpCenterStartLiveBtn", "Start Live Support")}
                </Link>
              </div>

              {/* In-App Support Ticket Form (writes to user_feedback) */}
              {user && (
                <form
                  onSubmit={handleSendSupportTicket}
                  className="folio-bento p-6 space-y-4"
                >
                  <div className="flex flex-wrap items-center justify-between gap-3">
                    <div className="flex items-center gap-2.5">
                      <Send className="h-4.5 w-4.5 text-coral" />
                      <h2 className="folio-display text-lg font-bold">
                        {t(
                          "settingsV2SupportFormTitle",
                          "Send Support Request or Bug Report"
                        )}
                      </h2>
                    </div>
                    <button
                      type="button"
                      onClick={() => {
                        navigator.clipboard
                          ?.writeText("hello@codexstories.com")
                          .then(() =>
                            setFeedbackBanner({
                              type: "ok",
                              text: `${t("copied", "Copied")}: hello@codexstories.com`,
                            })
                          )
                          .catch(() => {});
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs inline-flex items-center gap-1.5"
                    >
                      <Copy className="h-3.5 w-3.5" />
                      <span>
                        {t("settingsV2CopyEmailBtn", "Copy Email")}
                      </span>
                    </button>
                  </div>

                  <input
                    type="text"
                    maxLength={200}
                    value={supportSubject}
                    onChange={(e) => setSupportSubject(e.target.value)}
                    placeholder={t(
                      "settingsV2SupportSubjectHint",
                      "Subject (e.g. Audio playback, Account)"
                    )}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3.5 text-sm"
                  />
                  <textarea
                    rows={3}
                    required
                    minLength={3}
                    maxLength={5000}
                    value={supportMessage}
                    onChange={(e) => setSupportMessage(e.target.value)}
                    placeholder={t(
                      "settingsV2SupportMessageHint",
                      "Describe your issue or suggestion in detail..."
                    )}
                    className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3.5 text-sm"
                  />
                  <div className="flex justify-end">
                    <button
                      type="submit"
                      disabled={sendingSupport || supportMessage.trim().length < 3}
                      className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs inline-flex items-center gap-1.5 disabled:opacity-50"
                    >
                      <Send className="h-3.5 w-3.5" />
                      <span>
                        {sendingSupport
                          ? t("loading", "Loading...")
                          : t("send", "Send")}
                      </span>
                    </button>
                  </div>
                </form>
              )}

              {/* Quick Searchable FAQ */}
              <div className="folio-bento p-6 space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h3 className="folio-display text-base font-bold">
                    {t("helpSupport", "Help & Support")}
                  </h3>
                  <Link
                    prefetch={false}
                    href="/help"
                    className="folio-mono text-xs text-coral hover:underline"
                  >
                    {t("webOpenBadgeArrow", "OPEN →")}
                  </Link>
                </div>
                <div className="relative">
                  <Search className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-muted" />
                  <input
                    type="search"
                    value={faqQuery}
                    onChange={(e) => setFaqQuery(e.target.value)}
                    placeholder={t(
                      "settingsV2FaqSearchHint",
                      "Search frequently asked questions..."
                    )}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm"
                  />
                </div>
                <div className="space-y-2">
                  {supportFaqs.map((faq) => (
                    <details
                      key={faq.q}
                      className="rounded-[12px] border border-border-subtle bg-elevated/50 px-4 py-3"
                    >
                      <summary className="text-sm font-semibold cursor-pointer">
                        {faq.q}
                      </summary>
                      <p className="mt-2 text-xs text-ink-secondary leading-relaxed">
                        {faq.a}
                      </p>
                    </details>
                  ))}
                </div>
              </div>

              {/* Legal Links */}
              <div className="space-y-2.5">
                {[
                  { href: "/about", title: t("about", "About") },
                  { href: "/rules", title: t("communityRules", "Community Rules") },
                  { href: "/privacy", title: t("privacyPolicy", "Privacy Policy") },
                  {
                    href: "/terms",
                    title: t(
                      "webTermsLegalLinkTitle",
                      "Terms of Service & Legal Notice"
                    ),
                  },
                  { href: "/contact", title: t("webContact", "Contact & Support") },
                ].map((item) => (
                  <Link
                    prefetch={false}
                    key={item.href}
                    href={item.href}
                    className="folio-bento folio-bento-interactive p-4 flex items-center justify-between"
                  >
                    <span className="font-bold text-sm flex items-center gap-2.5">
                      <Gavel className="h-4 w-4 text-ink-muted" />
                      {item.title}
                    </span>
                    <span className="folio-mono text-xs text-coral">
                      {t("webOpenBadgeArrow", "OPEN →")}
                    </span>
                  </Link>
                ))}
                <button
                  type="button"
                  onClick={() => setLegalModalOpen(true)}
                  className="w-full folio-bento folio-bento-interactive p-4 flex items-center justify-between cursor-pointer text-left"
                >
                  <span className="font-bold text-sm flex items-center gap-2.5">
                    <Gavel className="h-4 w-4 text-coral" />
                    {t(
                      "legalDisclosure",
                      "Legal Disclosure & Copyright / DMCA"
                    )}
                  </span>
                  <span className="folio-mono text-xs text-coral">
                    {t("webReadBadgeArrow", "READ →")}
                  </span>
                </button>
              </div>
            </div>
          )}

          {/* TAB 9: ADMIN */}
          {activeTab === "admin" && isStaff && (
            <div className="folio-bento p-8 space-y-4">
              <span className="folio-badge folio-badge-coral">
                {t("webAdminConsoleBadge", "ADMIN CONSOLE")}
              </span>
              <h2 className="folio-display text-2xl font-bold">
                {t("adminPanel", "Codex Admin Panel")}
              </h2>
              <p className="text-sm text-ink-secondary">
                {t(
                  "webAdminConsoleSummary",
                  "Manage user moderation, financial reports, withdrawal approvals, badges, featured stories, announcements, daily quotes, and notifications."
                )}
              </p>
              <Link
                prefetch={false}
                href="/admin"
                className="folio-btn folio-btn-coral"
              >
                <ShieldAlert className="h-4 w-4" />
                <span>{t("webOpenAdminPanel", "Open Admin Panel")}</span>
              </Link>
            </div>
          )}
        </section>
      </div>

      {/* Edit Profile Modal */}
      {editOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleSaveProfile}
            className="folio-bento w-full max-w-2xl max-h-[88vh] flex flex-col overflow-hidden"
          >
            <div className="px-6 py-4 border-b border-border-subtle flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("editProfileTitle", "Edit Profile")}
              </h3>
              <button
                type="button"
                onClick={() => setEditOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="p-6 space-y-5 overflow-y-auto flex-1">
              <div className="space-y-2">
                <label className="text-xs font-semibold text-ink-secondary">
                  {t("coverPhotoLabel", "Cover Photo")}
                </label>
                <div className="relative h-32 rounded-[14px] border border-border-subtle bg-elevated overflow-hidden flex items-center justify-center">
                  {editCoverPic ? (
                    <SafeImg
                      src={editCoverPic}
                      alt={t("coverPhotoLabel", "Cover")}
                      className="h-full w-full object-cover"
                    />
                  ) : (
                    <span className="text-xs text-ink-muted">
                      {t("webNoCoverSelected", "No cover image selected")}
                    </span>
                  )}
                  <label className="absolute bottom-2 right-2 folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer">
                    <ImagePlus className="h-3.5 w-3.5" />
                    <span>
                      {uploadingCover
                        ? t("loading", "Uploading...")
                        : t("webSelectCover", "Choose Cover")}
                    </span>
                    <input
                      type="file"
                      accept="image/*"
                      onChange={handleCoverUpload}
                      className="sr-only"
                    />
                  </label>
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("webNameLabel", "Name")}
                  </label>
                  <input
                    type="text"
                    required
                    value={editName}
                    onChange={(e) => setEditName(e.target.value)}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("usernameLabel", "Username")}
                  </label>
                  <input
                    type="text"
                    value={editUsername}
                    onChange={(e) => setEditUsername(e.target.value)}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("webProfileTitleFieldLabel", "Title / Headline")}
                  </label>
                  <input
                    type="text"
                    value={editTitle}
                    onChange={(e) => setEditTitle(e.target.value)}
                    placeholder={t(
                      "webProfileTitlePlaceholder",
                      "e.g., Fantasy Fiction Writer"
                    )}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("webLocationFieldLabel", "Location / City")}
                  </label>
                  <input
                    type="text"
                    value={editLocation}
                    onChange={(e) => setEditLocation(e.target.value)}
                    placeholder={t(
                      "webLocationPlaceholder",
                      "e.g., Istanbul, Turkey"
                    )}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("webWritingStyleFieldLabel", "Writing Style")}
                  </label>
                  <input
                    type="text"
                    value={editWritingStyle}
                    onChange={(e) => setEditWritingStyle(e.target.value)}
                    placeholder={t(
                      "webWritingStylePlaceholder",
                      "e.g., Epic, Fluent, Descriptive"
                    )}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("webBirthDateLabel", "Date of Birth")}
                  </label>
                  <input
                    type="date"
                    value={editBirthDate}
                    onChange={(e) => setEditBirthDate(e.target.value)}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
              </div>

              <div>
                <label className="text-xs font-semibold text-ink-secondary">
                  {t("bioLabel", "Biography")}
                </label>
                <textarea
                  rows={3}
                  value={editBio}
                  onChange={(e) => setEditBio(e.target.value)}
                  className="mt-1 w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
                />
              </div>

              <div className="space-y-2">
                <label className="text-xs font-semibold text-ink-secondary">
                  {t("webFavoriteGenresLabel", "Favorite Genres")} (
                  {editGenres.length})
                </label>
                <div className="flex flex-wrap gap-1.5">
                  {ALL_CATEGORIES.map((genre) => {
                    const selected = editGenres.includes(genre);
                    return (
                      <button
                        key={genre}
                        type="button"
                        onClick={() =>
                          setEditGenres((prev) =>
                            prev.includes(genre)
                              ? prev.filter((g) => g !== genre)
                              : [...prev, genre]
                          )
                        }
                        className={`rounded-full border px-3 py-1 text-xs font-semibold transition-colors cursor-pointer ${
                          selected
                            ? "border-coral bg-[var(--signal-coral)] text-white"
                            : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral"
                        }`}
                      >
                        {getTranslatedCategory(genre, t)}
                      </button>
                    );
                  })}
                </div>
              </div>

              <div className="space-y-3 pt-1">
                <div className="text-xs font-bold uppercase tracking-wider text-ink-muted">
                  {t("webSocialMediaLinksTitle", "Social Media & Links")}
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                  <input
                    type="text"
                    value={editInstagram}
                    onChange={(e) => setEditInstagram(e.target.value)}
                    placeholder={t(
                      "webInstagramPlaceholder",
                      "Instagram (@username)"
                    )}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editTwitter}
                    onChange={(e) => setEditTwitter(e.target.value)}
                    placeholder={t(
                      "webTwitterPlaceholder",
                      "X / Twitter (@username)"
                    )}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editTiktok}
                    onChange={(e) => setEditTiktok(e.target.value)}
                    placeholder={t(
                      "webTiktokPlaceholder",
                      "TikTok (@username)"
                    )}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <input
                    type="text"
                    value={editCustomUrlTitle}
                    onChange={(e) => setEditCustomUrlTitle(e.target.value)}
                    placeholder={t(
                      "webCustomLinkTitlePlaceholder",
                      "Custom Link Title (e.g., Personal Blog)"
                    )}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editCustomUrl}
                    onChange={(e) => setEditCustomUrl(e.target.value)}
                    placeholder={t(
                      "webCustomWebUrlPlaceholder",
                      "Custom Web URL (https://...)"
                    )}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
              </div>
            </div>

            <div className="px-6 py-4 border-t border-border-subtle flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setEditOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={savingProfile || uploadingCover}
                className="folio-btn folio-btn-coral"
              >
                {savingProfile
                  ? t("saving", "Saving...")
                  : t("save", "Save")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Subscribers List Modal */}
      {subscribersOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4 max-h-[75vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("mySubscribers", "My Subscribers")}
              </h3>
              <button
                type="button"
                onClick={() => setSubscribersOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {subscribersLoading ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t("loading", "Loading...")}
                </p>
              ) : subscribersList.length === 0 ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t(
                    "webNoActiveSubscribersYet",
                    "You have no active subscribers yet."
                  )}
                </p>
              ) : (
                subscribersList.map((sub) => (
                  <Link
                    prefetch={false}
                    key={sub.id}
                    href={`/user/${sub.id}`}
                    onClick={() => setSubscribersOpen(false)}
                    className="flex items-center gap-3 py-2.5 hover:text-coral"
                  >
                    <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0">
                      <SafeImg
                        src={sub.profilePic}
                        alt={
                          sub.name ||
                          t("webCodexSubscriberDefault", "Codex Subscriber")
                        }
                        className="h-full w-full object-cover"
                      />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-bold truncate">
                        {sub.name ||
                          t("webCodexSubscriberDefault", "Codex Subscriber")}
                      </div>
                      {sub.username && (
                        <div className="text-[11px] text-ink-muted truncate">
                          {sub.username}
                        </div>
                      )}
                    </div>
                  </Link>
                ))
              )}
            </div>
          </div>
        </div>
      )}

      {/* Legal Disclosure Modal (9-Section Interactive TOC — Parity with Mobile LegalDisclosureScreen) */}
      {legalModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-2xl p-6 space-y-4 max-h-[85vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("legalDisclosureTitle", "Legal Information and Disclaimer")}
              </h3>
              <button
                type="button"
                onClick={() => setLegalModalOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            {(() => {
              const legalSections = [
                { id: "leg-1", num: "01", title: t("legalEarningMechTitle", "Earning Mechanism"), body: t("legalEarningMechContent", "") },
                { id: "leg-2", num: "02", title: t("legalGiftSystemTitle", "Gift & Tipping"), body: t("legalGiftSystemContent", "") },
                { id: "leg-3", num: "03", title: t("legalLockedContentTitle", "Locked Content"), body: t("legalLockedContentContent", "") },
                { id: "leg-4", num: "04", title: t("legalSubscriptionTitle", "Subscriptions & Coins"), body: t("legalSubscriptionContent", "") },
                { id: "leg-5", num: "05", title: t("legalCommissionTitle", "Platform Commission"), body: t("legalCommissionContent", "") },
                { id: "leg-6", num: "06", title: t("legalDisclaimerTitle", "Disclaimer"), body: t("legalDisclaimerContent", "") },
                { id: "leg-7", num: "07", title: t("legalTaxTitle", "Tax Responsibility"), body: t("legalTaxContent", "") },
                { id: "leg-8", num: "08", title: t("legalRefundTitle", "Refund Policy"), body: t("legalRefundContent", "") },
                { id: "leg-9", num: "09", title: t("legalUserRightsTitle", "User Rights"), body: t("legalUserRightsContent", "") },
              ];
              return (
                <div className="overflow-y-auto space-y-4 pr-1 text-sm text-ink-secondary leading-relaxed">
                  <div className="rounded-[14px] border border-border-subtle bg-elevated/60 p-3 flex flex-wrap gap-1.5">
                    {legalSections.map((s) => (
                      <a
                        key={s.id}
                        href={`#${s.id}`}
                        className="rounded-lg border border-border-subtle bg-canvas px-2.5 py-1 text-[11px] font-semibold hover:border-coral hover:text-coral transition-colors"
                      >
                        <span className="folio-mono text-coral mr-1">{s.num}</span>
                        {s.title}
                      </a>
                    ))}
                  </div>
                  {legalSections.map((s) => (
                    <section
                      key={s.id}
                      id={s.id}
                      className="rounded-[14px] border border-border-subtle bg-canvas/70 p-4 space-y-1.5"
                    >
                      <h4 className="folio-display text-sm font-bold text-ink-primary">
                        <span className="folio-mono text-coral mr-2">{s.num}</span>
                        {s.title}
                      </h4>
                      <p className="text-xs whitespace-pre-line leading-relaxed">
                        {s.body}
                      </p>
                    </section>
                  ))}
                </div>
              );
            })()}
            <div className="flex justify-end">
              <button
                type="button"
                onClick={() => setLegalModalOpen(false)}
                className="folio-btn folio-btn-coral"
              >
                {t("webUnderstoodBtn", "Got It")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Change / Add Password Modal */}
      {pwdOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm"
          onClick={(e) => {
            if (e.target === e.currentTarget) setPwdOpen(false);
          }}
        >
          <form
            onSubmit={handleChangePassword}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <h3 className="folio-display text-lg font-bold">
              {isPasswordAccount
                ? t("changePassword", "Change Password")
                : t("settingsAddPasswordTitle", "Create a Login Password")}
            </h3>
            {isPasswordAccount && (
              <div className="relative">
                <input
                  type={showCurPwd ? "text" : "password"}
                  required
                  value={curPwd}
                  onChange={(e) => setCurPwd(e.target.value)}
                  placeholder={t(
                    "webCurrentPasswordPlaceholder",
                    "Current Password"
                  )}
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-3 pr-10 text-sm"
                />
                <button
                  type="button"
                  onClick={() => setShowCurPwd((v) => !v)}
                  className="absolute right-3 top-2.5 text-ink-muted hover:text-ink-primary cursor-pointer"
                >
                  {showCurPwd ? (
                    <EyeOff className="h-4 w-4" />
                  ) : (
                    <Eye className="h-4 w-4" />
                  )}
                </button>
              </div>
            )}
            <div className="relative">
              <input
                type={showNewPwd ? "text" : "password"}
                required
                minLength={6}
                value={newPwd}
                onChange={(e) => setNewPwd(e.target.value)}
                placeholder={t(
                  "webNewPasswordPlaceholder",
                  "New Password (min 6 chars)"
                )}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-3 pr-10 text-sm"
              />
              <button
                type="button"
                onClick={() => setShowNewPwd((v) => !v)}
                className="absolute right-3 top-2.5 text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                {showNewPwd ? (
                  <EyeOff className="h-4 w-4" />
                ) : (
                  <Eye className="h-4 w-4" />
                )}
              </button>
            </div>
            <input
              type={showNewPwd ? "text" : "password"}
              required
              minLength={6}
              value={confirmPwd}
              onChange={(e) => setConfirmPwd(e.target.value)}
              placeholder={t("confirmPassword", "Confirm New Password")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setPwdOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={savingPwd}
                className="folio-btn folio-btn-coral"
              >
                {t("update", "Update")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Delete Account Confirmation Modal */}
      {deleteOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4">
            <h3 className="folio-display text-lg font-bold text-[var(--status-danger)]">
              {t("webDeleteAccountPermanently", "Permanently Delete Account")}
            </h3>
            <p className="text-sm text-ink-secondary">
              {t(
                "webDeleteAccountConfirmDesc",
                "This action cannot be undone. If you have an active App Store or Google Play subscription, it must be cancelled separately from store settings."
              )}
            </p>
            {isPasswordAccount && (
              <input
                type="password"
                value={deletePwd}
                onChange={(e) => setDeletePwd(e.target.value)}
                placeholder={t(
                  "webEnterPasswordToConfirm",
                  "Enter your password to confirm"
                )}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            )}
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setDeleteOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={deletingAcc}
                onClick={handleDeleteAccount}
                className="folio-btn !bg-[var(--status-danger)] !text-white"
              >
                {deletingAcc
                  ? t("webDeletingBtn", "Deleting...")
                  : t(
                      "webDeleteAccountPermanently",
                      "Permanently Delete Account"
                    )}
              </button>
            </div>
          </div>
        </div>
      )}

      <div className="flex justify-center pt-4">
        <AppVersionBadge />
      </div>
    </div>
  );
}

function SettingsLoadingFallback() {
  const { t } = useI18n();
  return (
    <div className="mx-auto max-w-[1320px] px-4 py-12 text-center text-sm text-ink-muted">
      {t("loading", "Loading...")}
      <div className="flex justify-center pt-6">
        <AppVersionBadge />
      </div>
    </div>
  );
}

export default function SettingsPage() {
  return (
    <Suspense fallback={<SettingsLoadingFallback />}>
      <SettingsContent />
    </Suspense>
  );
}
