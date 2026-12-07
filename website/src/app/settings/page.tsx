"use client";

import React, { Suspense, useEffect, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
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
  BookOpen,
  Check,
  Clock,
  DollarSign,
  Edit3,
  Eye,
  Flame,
  Gavel,
  Globe,
  ImagePlus,
  KeyRound,
  LogOut,
  MailCheck,
  Monitor,
  Palette,
  Search,
  Shield,
  ShieldAlert,
  Sparkles,
  Trash2,
  Trophy,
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
  | "language"
  | "appearance"
  | "income"
  | "features"
  | "legal"
  | "admin";

interface BlockedEntry {
  id: string;
  userName: string;
  profilePic?: string;
}

function SettingsContent() {
  const router = useRouter();
  const searchParams = useSearchParams();
  const initialTabParam = (searchParams.get("tab") || "account") as SettingsTab;

  const { user, profile, isAdmin, loading, signOutUser } = useAuth();
  const { locale, setLocale, t } = useI18n();
  const { preference, setTheme } = useFolioTheme();

  const [activeTab, setActiveTab] = useState<SettingsTab>(
    ["account", "language", "appearance", "income", "features", "legal", "admin"].includes(
      initialTabParam
    )
      ? initialTabParam
      : "account"
  );
  const [langSearch, setLangSearch] = useState("");
  const [feedbackBanner, setFeedbackBanner] = useState<{
    type: "ok" | "err";
    text: string;
  } | null>(null);

  // Profile Edit State (Mobildeki EditProfileScreen tam karşılığı)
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

  // Mobile parity: Content preferences, Writer subscription & Legal disclosure
  const [contentLangOverride, setContentLangOverride] = useState<string | null>(null);
  const [adultModeOverride, setAdultModeOverride] = useState<boolean | null>(null);
  const [subPriceOverride, setSubPriceOverride] = useState<string | null>(null);
  const [subBenefitsOverride, setSubBenefitsOverride] = useState<string | null>(null);
  const [savingSubPrice, setSavingSubPrice] = useState(false);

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

  const adultMode =
    adultModeOverride ??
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
        : false);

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
  const rawSubPrice = profile?.subscriptionPriceCoins ?? profile?.subscriptionPrice;
  const subPriceInput =
    subPriceOverride ??
    String(clampWriterSubPrice(rawSubPrice, economy));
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
  const [savingPwd, setSavingPwd] = useState(false);

  // Blocked Users State
  const [blockedOpen, setBlockedOpen] = useState(false);
  const [blockedList, setBlockedList] = useState<BlockedEntry[]>([]);

  // Delete Account Modal
  const [deleteOpen, setDeleteOpen] = useState(false);
  const [deletePwd, setDeletePwd] = useState("");
  const [deletingAcc, setDeletingAcc] = useState(false);

  const selectTab = (tab: SettingsTab) => {
    setActiveTab(tab);
    setFeedbackBanner(null);
    router.replace(`/settings?tab=${tab}`, { scroll: false });
  };

  useEffect(() => {
    if (!blockedOpen || !user) return;
    getDocs(collection(db, "users", user.uid, "blocked_users"))
      .then((snap) => {
        setBlockedList(
          snap.docs.map((d) => ({
            id: d.id,
            userName: String(d.data().userName || ""),
            profilePic: String(d.data().profilePic || ""),
          }))
        );
      })
      .catch(() => {});
  }, [blockedOpen, user]);

  const openSubscribersModal = async () => {
    if (!user) return;
    setSubscribersOpen(true);
    setSubscribersLoading(true);
    try {
      const snap = await getDocs(collection(db, "users", user.uid, "subscribers"));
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
              d.data().name || d.data().readerName || d.data().subscriberName || ""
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
    setContentLangOverride(nextLang);
    try {
      localStorage.setItem("codex_content_language", nextLang);
    } catch {}
    if (!user) return;
    await updateDoc(doc(db, "users", user.uid), {
      contentLanguage: nextLang,
    }).catch(() => {});
    setFeedbackBanner({
      type: "ok",
      text: t("webContentLanguageSaved", "Your story content language preference has been saved."),
    });
  };

  const handleToggleAdultMode = async () => {
    const next = !adultMode;
    setAdultModeOverride(next);
    try {
      localStorage.setItem("codex_adult_mode", next ? "1" : "0");
    } catch {}
    if (!user) return;
    await updateDoc(doc(db, "users", user.uid), { isAdultMode: next }).catch(() => {});
    setFeedbackBanner({
      type: "ok",
      text: next
        ? t("webAdultContentEnabledMsg", "+18 adult content will be shown.")
        : t("webAdultFilterEnabledMsg", "+18 content filter enabled."),
    });
  };

  const handleSaveSubPrice = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || savingSubPrice || !profile?.isSubscribedAuthor) return;
    const price = clampWriterSubPrice(Number.parseInt(subPriceInput, 10), economy);
    const benefitsList = parseSubscriptionBenefits(subBenefitsInput);
    setSavingSubPrice(true);
    try {
      const fn = httpsCallable<
        { coinPrice: number; benefits: string[]; locale?: string },
        { success: boolean; coinPrice: number; benefits: string[] }
      >(functions, "updateWriterSubscriptionSettings");
      const res = await fn({ coinPrice: price, benefits: benefitsList, locale });
      const savedPrice = res.data?.coinPrice ?? price;
      const savedBenefits = Array.isArray(res.data?.benefits)
        ? res.data.benefits
        : benefitsList;
      setSubPriceOverride(String(savedPrice));
      setSubBenefitsOverride(savedBenefits.join("\n"));
      setFeedbackBanner({
        type: "ok",
        text: t("webSubPriceUpdated", "Monthly subscription fee updated to {price} Coins.", {
          price: savedPrice,
        }),
      });
    } catch (err) {
      const errText =
        err instanceof Error && err.message
          ? err.message
          : t("webSubPriceSaveFailed", "Subscription fee could not be saved.");
      setFeedbackBanner({
        type: "err",
        text: errText,
      });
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
    setEditBirthDate(profile?.birthDate ? String(profile.birthDate).slice(0, 10) : "");
    setEditGenres(Array.isArray(profile?.genres) ? profile.genres : []);
    setEditInstagram(profile?.instagram || "");
    setEditTwitter(profile?.twitter || "");
    setEditTiktok(profile?.tiktok || "");
    setEditCustomUrl(profile?.customUrl || "");
    setEditCustomUrlTitle(profile?.customUrlTitle || "");
    setEditOpen(true);

    // Load authoritative birthDate from private/account subdocument
    if (user) {
      getDoc(doc(db, "users", user.uid, "private", "account"))
        .then((privSnap) => {
          const privBirth = privSnap.exists()
            ? String(privSnap.data()?.birthDate || "").trim()
            : "";
          if (privBirth) {
            setEditBirthDate(privBirth.slice(0, 10));
          }
        })
        .catch(() => {});
    }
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
      setFeedbackBanner({ type: "err", text: t("webCoverUploadFailed", "Cover image could not be uploaded.") });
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

      // 1. If username changed, claim it atomically (enforces uniqueness + reserved list + 14-day cooldown)
      let finalSlug = currentSlug;
      if (requestedSlug && requestedSlug !== currentSlug) {
        const claimRes = await claimUniqueUsername(user.uid, requestedSlug);
        if (!claimRes.ok) {
          const errText =
            claimRes.reason === "taken"
              ? t("usernameTaken", "This username is already taken.")
              : claimRes.reason === "reserved"
                ? t("usernameReserved", "This username is reserved and cannot be used.")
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

      // 2. Write non-PII public profile fields to users/{uid} (NEVER write birthDate here!)
      const extraFields = {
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
      await updateDoc(doc(db, "users", user.uid), extraFields);
      await updateProfile(user, { displayName: cleanName }).catch(() => {});

      // 3. Persist birthDate safely in private/account (matches firestore.rules)
      if (editBirthDate.trim()) {
        await setDoc(
          doc(db, "users", user.uid, "private", "account"),
          { birthDate: editBirthDate.trim(), updatedAt: serverTimestamp() },
          { merge: true }
        ).catch(() => {});
      }

      // 4. Mirror public stats doc cleanly (canonical slug without @)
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
      setFeedbackBanner({ type: "ok", text: t("profileUpdated", "Profile updated!") });
    } catch {
      setFeedbackBanner({ type: "err", text: t("webProfileUpdateFailed", "Profile could not be updated.") });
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
        text: t("webAvatarUploadedSuccess", "Profile photo compressed and uploaded!"),
      });
    } catch {
      setFeedbackBanner({ type: "err", text: t("webPhotoUploadFailed", "Photo could not be uploaded.") });
    }
  };

  const handleChangePassword = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !user.email || savingPwd) return;
    setSavingPwd(true);
    try {
      if (isPasswordAccount) {
        const cred = EmailAuthProvider.credential(user.email, curPwd);
        await reauthenticateWithCredential(user, cred);
        await updatePassword(user, newPwd);
        setFeedbackBanner({
          type: "ok",
          text: t("webPasswordUpdatedSuccess", "Your password has been updated."),
        });
      } else {
        const cred = EmailAuthProvider.credential(user.email, newPwd);
        await linkWithCredential(user, cred);
        setFeedbackBanner({
          type: "ok",
          text: t("settingsAddPasswordSuccess", "Password linked to your account."),
        });
      }
      setPwdOpen(false);
      setCurPwd("");
      setNewPwd("");
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t(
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
    } catch {}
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
      await deleteDoc(doc(db, "users", uid, "private", "account")).catch(() => {});
      await updateDoc(doc(db, "users", uid), {
        isDeleted: true,
        deletedAt: serverTimestamp(),
        name: "Silinmiş Kullanıcı",
        username: "@deleted",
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

  const handleRequestVerification = async () => {
    if (!user) return;
    try {
      await updateDoc(doc(db, "users", user.uid), { verificationRequested: true });
      setFeedbackBanner({
        type: "ok",
        text: t("verificationPending", "Your verified writer badge request has been received."),
      });
    } catch {
      setFeedbackBanner({ type: "err", text: t("webRequestSendFailed", "Request could not be sent.") });
    }
  };

  const handleRequestSubscription = async () => {
    if (!user) return;
    try {
      await updateDoc(doc(db, "users", user.uid), { subscriptionRequested: true });
      setFeedbackBanner({
        type: "ok",
        text: t("subscriptionPending", "Writer subscription application submitted."),
      });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: t("webApplicationSendFailed", "Application could not be submitted."),
      });
    }
  };

  const filteredLanguages = SUPPORTED_LANGUAGE_CODES.filter((code) => {
    const q = langSearch.toLowerCase().trim();
    if (!q) return true;
    return code.toLowerCase().includes(q) || LANGUAGE_NAMES[code].toLowerCase().includes(q);
  });

  const tabs: Array<{ id: SettingsTab; label: string; icon: React.ComponentType<{ className?: string }> }> = [
    { id: "account", label: t("account", "Hesap"), icon: Shield },
    { id: "language", label: t("webSelectLanguage", "Language & Region"), icon: Globe },
    { id: "appearance", label: t("appearance", "Appearance"), icon: Palette },
    { id: "income", label: t("incomeSection", "Yazar & Gelir"), icon: DollarSign },
    { id: "features", label: t("featuresSection", "FEATURES"), icon: Sparkles },
    { id: "legal", label: t("legalSection", "Yasal & Destek"), icon: Gavel },
    ...(isAdmin ? [{ id: "admin" as const, label: t("adminPanel", "ADMIN PANEL"), icon: ShieldAlert }] : []),
  ];

  const isPasswordAccount =
    !!user?.providerData.some((p) => p.providerId === "password");

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Header Banner */}
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">
            {t("webPreferencesBadge", "PREFERENCES")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("settings", "Ayarlar")}
          </h1>
        </div>

        {user && (
          <div className="flex items-center gap-3">
            <span className="folio-mono text-xs text-ink-secondary">
              {profile?.name || user.displayName || user.email}
            </span>
            <button
              type="button"
              onClick={() => {
                signOutUser();
                router.push("/");
              }}
              className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs text-[var(--status-danger)]"
            >
              <LogOut className="h-3.5 w-3.5" />
              <span>{t("logout", "LOGOUT")}</span>
            </button>
          </div>
        )}
      </div>

      {feedbackBanner && (
        <div
          className={`folio-bento p-4 text-sm font-semibold ${
            feedbackBanner.type === "ok"
              ? "border-[var(--status-success)] text-[var(--status-success)]"
              : "border-[var(--status-danger)] text-[var(--status-danger)]"
          }`}
        >
          {feedbackBanner.text}
        </div>
      )}

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12 items-start">
        {/* Sidebar Tabs */}
        <aside className="lg:col-span-3 folio-bento p-3 space-y-1">
          {tabs.map((tab) => {
            const Icon = tab.icon;
            const active = activeTab === tab.id;
            return (
              <button
                key={tab.id}
                type="button"
                onClick={() => selectTab(tab.id)}
                className={`w-full flex items-center gap-3 rounded-[12px] px-3.5 py-2.5 text-sm font-semibold transition-colors cursor-pointer text-left ${
                  active
                    ? "bg-[var(--signal-coral)]/12 text-coral border border-[var(--signal-coral)]/30"
                    : "text-ink-secondary hover:bg-elevated hover:text-ink-primary border border-transparent"
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="truncate">{tab.label}</span>
              </button>
            );
          })}
        </aside>

        {/* Main Panel Content */}
        <section className="lg:col-span-9 space-y-5">
          {/* TAB 1: ACCOUNT */}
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
                  <Link href="/login?next=%2Fsettings" className="folio-btn folio-btn-coral">
                    {t("login", "Login")}
                  </Link>
                </div>
              ) : (
                <>
                  <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
                    <div className="flex items-center gap-4">
                      <label className="relative h-16 w-16 rounded-full border-2 border-coral overflow-hidden bg-elevated flex items-center justify-center cursor-pointer group">
                        <SafeImg
                          src={profile?.profilePic || user?.photoURL || ""}
                          alt={t("webAvatarAlt", "Avatar")}
                          loading="eager"
                          className="h-full w-full object-cover"
                          fallback={<UserIcon className="h-7 w-7 text-ink-secondary" />}
                        />
                        <input
                          type="file"
                          accept="image/*"
                          onChange={handleAvatarUpload}
                          className="sr-only"
                        />
                        <span className="absolute inset-0 bg-black/50 opacity-0 group-hover:opacity-100 text-[10px] font-bold text-white flex items-center justify-center transition-opacity">
                          {t("webChange", "Change")}
                        </span>
                      </label>
                      <div>
                        <h2 className="folio-display text-xl font-bold">
                          {profile?.name || user?.displayName || t("okur", "Reader")}
                        </h2>
                        <p className="folio-mono text-xs text-ink-muted">
                          {profile?.username || "@okur"} · {user?.email || ""}
                        </p>
                      </div>
                    </div>

                    <button
                      type="button"
                      onClick={openEditProfile}
                      className="folio-btn folio-btn-outline"
                    >
                      <Edit3 className="h-4 w-4 text-coral" />
                      <span>{t("editProfile", "EDIT PROFILE")}</span>
                    </button>
                  </div>

                  {user && !user.emailVerified && isPasswordAccount && (
                    <div className="folio-bento p-4 flex flex-wrap items-center justify-between gap-3 border-coral/50">
                      <div className="flex items-center gap-2 text-sm">
                        <MailCheck className="h-4 w-4 text-coral" />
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
                                text: t("webVerificationEmailSent", "Verification email sent."),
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

                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                    <Link
                      href="/wallet?tab=subscriptions"
                      className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5"
                    >
                      <Sparkles className="h-5 w-5 text-coral shrink-0" />
                      <div>
                        <div className="font-bold text-sm">
                          {t("mySubscriptionsTitle", "Aboneliklerim")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {t(
                            "webMySubscriptionsDesc",
                            "Writers you subscribe to and your subscriptions"
                          )}
                        </div>
                      </div>
                    </Link>

                    {(isPasswordAccount || (user?.email && !user.email.toLowerCase().endsWith("@privaterelay.appleid.com"))) && (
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
                              : t("settingsAddPasswordTitle", "Create a Login Password")}
                          </div>
                          <div className="text-xs text-ink-secondary">
                            {isPasswordAccount
                              ? t("webChangePasswordDesc", "Securely update your account password")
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
                      onClick={() => setBlockedOpen((prev) => !prev)}
                      className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5 text-left cursor-pointer"
                    >
                      <UserX className="h-5 w-5 text-coral shrink-0" />
                      <div>
                        <div className="font-bold text-sm">
                          {t("webBlockedUsersTitle", "Blocked Users")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          {t("webBlockedUsersDesc", "View and unblock users on your block list")}
                        </div>
                      </div>
                    </button>

                    <button
                      type="button"
                      onClick={() => setDeleteOpen(true)}
                      className="folio-bento p-5 flex items-center gap-3.5 text-left border-[var(--status-danger)]/40 hover:border-[var(--status-danger)] cursor-pointer"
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

                  {blockedOpen && (
                    <div className="folio-bento p-5 space-y-3">
                      <h3 className="folio-display text-base font-bold">
                        {t("webBlockedUsersTitle", "Blocked Users")} ({blockedList.length})
                      </h3>
                      {blockedList.length === 0 ? (
                        <p className="text-xs text-ink-muted">
                          {t("noBlockedUsers", "You have not blocked any users.")}
                        </p>
                      ) : (
                        <div className="divide-y divide-border-subtle">
                          {blockedList.map((b) => (
                            <div
                              key={b.id}
                              className="py-2.5 flex items-center justify-between"
                            >
                              <span className="text-sm font-semibold">
                                {b.userName || t("webUserDefault", "User")}
                              </span>
                              <button
                                type="button"
                                onClick={() => handleUnblock(b.id)}
                                className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                              >
                                {t("unblock", "Unblock")}
                              </button>
                            </div>
                          ))}
                        </div>
                      )}
                    </div>
                  )}
                </>
              )}
            </div>
          )}

          {/* TAB 2: 60 LANGUAGES */}
          {activeTab === "language" && (
            <div className="folio-bento p-6 space-y-5">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <div>
                  <h2 className="folio-display text-xl font-bold">
                    {t("webSelectLanguage", "Language & Region")}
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
                  {t("webBrowserLanguageAuto", "Browser Language (Auto)")}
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
          )}

          {/* TAB 3: APPEARANCE & READING PREFERENCES */}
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
                      preference === "light" ? "!border-coral bg-[#F2F2EE] text-[#111110]" : ""
                    }`}
                  >
                    <span className="folio-badge folio-badge-coral">
                      {t("webLightBadge", "LIGHT")}
                    </span>
                    <div className="folio-display text-base font-bold">
                      {t("themeLight", "Gallery Limestone")}
                    </div>
                    <p className="text-xs opacity-75">
                      {t("webLightThemeDesc", "Warm paper surface with high readability.")}
                    </p>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTheme("dark")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "dark" ? "!border-coral bg-[#141619] text-[#F5F5F0]" : ""
                    }`}
                  >
                    <span className="folio-badge folio-badge-petrol">
                      {t("webDarkBadge", "DARK")}
                    </span>
                    <div className="folio-display text-base font-bold">
                      {t("themeDark", "Obsidian Block")}
                    </div>
                    <p className="text-xs opacity-75">
                      {t("webDarkThemeDesc", "Low-glare dark mode for night reading.")}
                    </p>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTheme("system")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "system" ? "!border-coral bg-[var(--signal-coral)]/10" : ""
                    }`}
                  >
                    <span className="folio-badge inline-flex items-center gap-1">
                      <Monitor className="h-3 w-3" /> {t("webSystemBadge", "SYSTEM")}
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

              {/* Content Language & +18 Filter */}
              <div className="folio-bento p-6 space-y-4">
                <h3 className="folio-display text-lg font-bold">
                  {t("webReadingContentPrefsTitle", "Reading & Content Preferences")}
                </h3>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div className="space-y-1.5">
                    <label className="text-xs font-semibold text-ink-secondary">
                      {t("webStoryContentLangPrefLabel", "Story Content Language Preference")}
                    </label>
                    <select
                      value={contentLang}
                      onChange={(e) => handleSaveContentLang(e.target.value)}
                      className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    >
                      <option value="all">{t("webAllLanguagesOption", "All Languages")}</option>
                      <option value="tr">{LANGUAGE_NAMES.tr}</option>
                      <option value="en">{LANGUAGE_NAMES.en}</option>
                      <option value="de">{LANGUAGE_NAMES.de}</option>
                      <option value="fr">{LANGUAGE_NAMES.fr}</option>
                      <option value="es">{LANGUAGE_NAMES.es}</option>
                      <option value="ar">{LANGUAGE_NAMES.ar}</option>
                      <option value="ru">{LANGUAGE_NAMES.ru}</option>
                    </select>
                  </div>

                  <div className="folio-bento-elevated p-4 flex items-center justify-between gap-3">
                    <div>
                      <div className="text-sm font-bold flex items-center gap-1.5">
                        <Eye className="h-4 w-4 text-coral" />
                        <span>{t("webShowAdultContentToggle", "Show +18 Adult Content")}</span>
                      </div>
                      <p className="text-xs text-ink-muted mt-0.5">
                        {t(
                          "webShowAdultContentDesc",
                          "Include mature-rated works in Discover and search"
                        )}
                      </p>
                    </div>
                    <button
                      type="button"
                      onClick={handleToggleAdultMode}
                      className={`h-7 w-12 rounded-full transition-colors p-1 cursor-pointer shrink-0 ${
                        adultMode ? "bg-[var(--signal-coral)]" : "bg-border-subtle"
                      }`}
                      aria-label={t("webShowAdultContentToggle", "Show +18 Adult Content")}
                    >
                      <span
                        className={`block h-5 w-5 rounded-full bg-white transition-transform ${
                          adultMode ? "translate-x-5" : "translate-x-0"
                        }`}
                      />
                    </button>
                  </div>
                </div>
              </div>
            </div>
          )}

          {/* TAB 4: MONETIZATION & CREATOR */}
          {activeTab === "income" && (
            <div className="space-y-3">
              <Link
                href="/wallet"
                className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-4"
              >
                <div className="flex items-center gap-3.5">
                  <Wallet className="h-5 w-5 text-coral" />
                  <div>
                    <div className="font-bold text-sm">
                      {t("webWriterWalletCoinsStore", "Writer Wallet & Coin Store")}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      {t(
                        "webWalletSummaryDesc",
                        "Coin balance, earnings, bank withdrawal requests, and packages"
                      )}
                    </div>
                  </div>
                </div>
                <span className="folio-badge">{t("webOpenBadgeArrow", "OPEN →")}</span>
              </Link>

              <Link
                href="/studio"
                className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-4"
              >
                <div className="flex items-center gap-3.5">
                  <BookOpen className="h-5 w-5 text-petrol" />
                  <div>
                    <div className="font-bold text-sm">
                      {t("webPricingAndWritingTitle", "Story Pricing & Writing")}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      {t(
                        "webPricingAndWritingDesc",
                        "Manage chapter prices and free chapter count for your stories"
                      )}
                    </div>
                  </div>
                </div>
                <span className="folio-badge">{t("webOpenBadgeArrow", "OPEN →")}</span>
              </Link>

              {/* My Subscribers (Only for approved writers) */}
              {user && profile?.isSubscribedAuthor && (
                <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                  <div className="flex items-center gap-3.5">
                    <Users className="h-5 w-5 text-coral" />
                    <div>
                      <div className="font-bold text-sm">{t("mySubscribers", "My Subscribers")}</div>
                      <div className="text-xs text-ink-secondary">
                        {t("webMySubscribersDesc", "View readers subscribed to you monthly.")}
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

              {/* Story Pricing Quick Access (Mobile parity with StoryPricingSettingsScreen) */}
              {user && (
                <Link
                  href="/studio"
                  className="folio-bento p-5 flex items-center justify-between gap-4 hover:border-coral/50 transition-colors"
                >
                  <div className="flex items-center gap-3.5">
                    <DollarSign className="h-5 w-5 text-coral" />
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
                  <span className="folio-badge">{t("webOpenBadgeArrow", "OPEN →")}</span>
                </Link>
              )}

              {/* Monthly Subscription Price & Perks (Only for approved writers; capped at 150 TL / 75 Coins) */}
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
                          {t("webMonthlyWriterSubFeeLabel", "Monthly Writer Subscription Fee (Coin)")}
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
                          if (Number.isFinite(parsed) && parsed > subBounds.maxCoins) {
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
                    const earnedCoins =
                      Math.round(previewCoins * economy.authorShare * 100) / 100;
                    const netTL =
                      earnedCoins * economy.coinPayoutTL * (1 - economy.withdrawalTaxRate);
                    const netUSD =
                      earnedCoins * economy.coinPayoutUSD * (1 - economy.withdrawalTaxRate);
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
                                share: Math.round(economy.authorShare * 100),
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
                                  ? `${netTL.toFixed(2)} ₺`
                                  : `$${netUSD.toFixed(3)}`,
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
                      placeholder={t("subscribeBenefit", "Access exclusive content and support your author.")}
                      className="w-full rounded-[10px] border border-border-subtle bg-canvas p-2.5 text-xs"
                    />
                  </div>
                </form>
              )}

              <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                <div className="flex items-center gap-3.5">
                  <BadgeCheck className="h-5 w-5 text-coral" />
                  <div>
                    <div className="font-bold text-sm">
                      {profile?.isVerified
                        ? t("verificationActive", "Verified Writer Badge Active")
                        : t("webVerifiedBadgeApplicationTitle", "Verified Writer Badge Application")}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      {t("webVerifiedBadgeApplyDesc", "Display a verified writer badge on your profile.")}
                    </div>
                  </div>
                </div>
                {user && !profile?.isVerified && (
                  profile?.verificationRequested ? (
                    <span className="folio-badge inline-flex items-center gap-1 text-amber-600">
                      <Clock className="h-3.5 w-3.5" /> {t("webUnderReviewBadge", "Under Review")}
                    </span>
                  ) : (
                    <button
                      type="button"
                      onClick={handleRequestVerification}
                      className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                    >
                      {t("webApplyBtn", "Apply")}
                    </button>
                  )
                )}
              </div>

              <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                <div className="flex items-center gap-3.5">
                  <Sparkles className="h-5 w-5 text-petrol" />
                  <div>
                    <div className="font-bold text-sm">
                      {t("webWriterSubSystemApplyTitle", "Writer Subscription System Application")}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      {t("webWriterSubSystemApplyDesc", "Offer exclusive monthly subscription perks to your readers.")}
                    </div>
                  </div>
                </div>
                {user && (
                  profile?.isSubscribedAuthor ? (
                    <span className="folio-badge inline-flex items-center gap-1 text-emerald-600 border-emerald-500/40 bg-emerald-500/10">
                      <Check className="h-3.5 w-3.5" /> {t("subscriptionActive", "Subscription Active")}
                    </span>
                  ) : profile?.subscriptionRequested ? (
                    <span className="folio-badge inline-flex items-center gap-1 text-amber-600">
                      <Clock className="h-3.5 w-3.5" /> {t("webApplicationSentBadge", "Application Sent")}
                    </span>
                  ) : (
                    <button
                      type="button"
                      onClick={handleRequestSubscription}
                      className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                    >
                      {t("webApplyBtn", "Apply")}
                    </button>
                  )
                )}
              </div>
            </div>
          )}

          {/* TAB 5: COMMUNITY FEATURES */}
          {activeTab === "features" && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
              {[
                {
                  href: "/clubs",
                  title: t("bookClubsTitle", "Book Clubs"),
                  desc: t("webBookClubsCardDesc", "Vote for the book of the week, join clubs, and discuss."),
                  icon: BookOpen,
                },
                {
                  href: "/challenges",
                  title: t("webChallengesTitle", "Reading Goals & Writing Streak"),
                  desc: t("webChallengesCardDesc", "Track your daily writing streak, marathons, and annual reading goal."),
                  icon: Flame,
                },
                {
                  href: "/wrapped",
                  title: t("webWrappedCardTitle", "Codex Summary (Wrapped)"),
                  desc: t("webWrappedCardDesc", "View your reading/writing stats and achievements recap."),
                  icon: Award,
                },
                {
                  href: "/leaderboard",
                  title: t("leaderboard", "Leaderboard"),
                  desc: t("webLeaderboardCardDesc", "Discover the most active readers, writers, and top-read stories."),
                  icon: Trophy,
                },
              ].map((item) => {
                const Icon = item.icon;
                return (
                  <Link
                    key={item.href}
                    href={item.href}
                    className="folio-bento folio-bento-interactive p-5 space-y-2"
                  >
                    <Icon className="h-5 w-5 text-coral" />
                    <div className="folio-display text-base font-bold">{item.title}</div>
                    <p className="text-xs text-ink-secondary">{item.desc}</p>
                  </Link>
                );
              })}
            </div>
          )}

          {/* TAB 6: LEGAL & SUPPORT */}
          {activeTab === "legal" && (
            <div className="space-y-3">
              {[
                { href: "/about", title: t("about", "About") },
                { href: "/help", title: t("helpSupport", "Help & Support") },
                { href: "/rules", title: t("communityRules", "Community Rules") },
                { href: "/privacy", title: t("privacyPolicy", "Privacy Policy") },
                { href: "/terms", title: t("webTermsLegalLinkTitle", "Terms of Service & Legal Notice") },
                { href: "/contact", title: t("webContact", "Contact & Support") },
              ].map((item) => (
                <Link
                  key={item.href}
                  href={item.href}
                  className="folio-bento folio-bento-interactive p-5 flex items-center justify-between"
                >
                  <span className="font-bold text-sm">{item.title}</span>
                  <span className="folio-mono text-xs text-coral">{t("webOpenBadgeArrow", "OPEN →")}</span>
                </Link>
              ))}
              <button
                type="button"
                onClick={() => setLegalModalOpen(true)}
                className="w-full folio-bento folio-bento-interactive p-5 flex items-center justify-between cursor-pointer text-left"
              >
                <span className="font-bold text-sm">
                  {t("legalDisclosure", "Legal Disclosure & Copyright / DMCA")}
                </span>
                <span className="folio-mono text-xs text-coral">{t("webReadBadgeArrow", "READ →")}</span>
              </button>
            </div>
          )}

          {/* TAB 7: ADMIN */}
          {activeTab === "admin" && isAdmin && (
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
              <Link href="/admin" className="folio-btn folio-btn-coral">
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
              <button type="button" onClick={() => setEditOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="p-6 space-y-5 overflow-y-auto flex-1">
              {/* Cover Image */}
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
                      {uploadingCover ? t("loading", "Uploading...") : t("webSelectCover", "Choose Cover")}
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
                    placeholder={t("webProfileTitlePlaceholder", "e.g., Fantasy Fiction Writer")}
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
                    placeholder={t("webLocationPlaceholder", "e.g., Istanbul, Turkey")}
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
                    placeholder={t("webWritingStylePlaceholder", "e.g., Epic, Fluent, Descriptive")}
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

              {/* Favorite Genres */}
              <div className="space-y-2">
                <label className="text-xs font-semibold text-ink-secondary">
                  {t("webFavoriteGenresLabel", "Favorite Genres")} ({editGenres.length})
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

              {/* Social Links */}
              <div className="space-y-3 pt-1">
                <div className="text-xs font-bold uppercase tracking-wider text-ink-muted">
                  {t("webSocialMediaLinksTitle", "Social Media & Links")}
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                  <input
                    type="text"
                    value={editInstagram}
                    onChange={(e) => setEditInstagram(e.target.value)}
                    placeholder={t("webInstagramPlaceholder", "Instagram (@username)")}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editTwitter}
                    onChange={(e) => setEditTwitter(e.target.value)}
                    placeholder={t("webTwitterPlaceholder", "X / Twitter (@username)")}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editTiktok}
                    onChange={(e) => setEditTiktok(e.target.value)}
                    placeholder={t("webTiktokPlaceholder", "TikTok (@username)")}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <input
                    type="text"
                    value={editCustomUrlTitle}
                    onChange={(e) => setEditCustomUrlTitle(e.target.value)}
                    placeholder={t("webCustomLinkTitlePlaceholder", "Custom Link Title (e.g., Personal Blog)")}
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editCustomUrl}
                    onChange={(e) => setEditCustomUrl(e.target.value)}
                    placeholder={t("webCustomWebUrlPlaceholder", "Custom Web URL (https://...)")}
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
                disabled={savingPwd || savingProfile || uploadingCover}
                className="folio-btn folio-btn-coral"
              >
                {savingProfile ? t("saving", "Saving...") : t("save", "Save")}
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
              <h3 className="folio-display text-lg font-bold">{t("mySubscribers", "My Subscribers")}</h3>
              <button type="button" onClick={() => setSubscribersOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {subscribersLoading ? (
                <p className="py-6 text-center text-xs text-ink-muted">{t("loading", "Loading...")}</p>
              ) : subscribersList.length === 0 ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t("webNoActiveSubscribersYet", "You have no active subscribers yet.")}
                </p>
              ) : (
                subscribersList.map((sub) => (
                  <Link
                    key={sub.id}
                    href={`/user/${sub.id}`}
                    onClick={() => setSubscribersOpen(false)}
                    className="flex items-center gap-3 py-2.5 hover:text-coral"
                  >
                    <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0">
                      <SafeImg
                        src={sub.profilePic}
                        alt={sub.name || t("webCodexSubscriberDefault", "Codex Subscriber")}
                        className="h-full w-full object-cover"
                      />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-bold truncate">
                        {sub.name || t("webCodexSubscriberDefault", "Codex Subscriber")}
                      </div>
                      {sub.username && <div className="text-[11px] text-ink-muted truncate">{sub.username}</div>}
                    </div>
                  </Link>
                ))
              )}
            </div>
          </div>
        </div>
      )}

      {/* Legal Disclosure Modal */}
      {legalModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-lg p-6 space-y-4 max-h-[80vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("legalDisclosure", "Legal Notice & Copyright")}
              </h3>
              <button type="button" onClick={() => setLegalModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="overflow-y-auto space-y-3 text-sm text-ink-secondary leading-relaxed">
              <p>{t("webLegalModalPara1", "Codex is a hosting and publishing platform for user-generated (UGC) literary works, chapters, and discussions. Unless stated otherwise, intellectual property rights of all stories belong to their respective authors.")}</p>
              <p>
                {t("webLegalModalPara2BeforeEmail", "For copyright infringement or DMCA takedown notices, you can contact")}{" "}
                <a href="mailto:hello@codexstories.com" className="text-coral underline">
                  hello@codexstories.com
                </a>{" "}
                {t("webLegalModalPara2AfterEmail", "with [DMCA Notice] in the subject line.")}
              </p>
              <p>
                {t(
                  "webLegalModalPara3",
                  "In-app purchases and coin balances are subject to the terms of the respective digital store. Account deletion requests are executed permanently and irreversibly from the Settings tab."
                )}
              </p>
            </div>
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
          <form onSubmit={handleChangePassword} className="folio-bento w-full max-w-md p-6 space-y-4">
            <h3 className="folio-display text-lg font-bold">
              {isPasswordAccount
                ? t("changePassword", "Change Password")
                : t("settingsAddPasswordTitle", "Create a Login Password")}
            </h3>
            {isPasswordAccount && (
              <input
                type="password"
                required
                value={curPwd}
                onChange={(e) => setCurPwd(e.target.value)}
                placeholder={t("webCurrentPasswordPlaceholder", "Current Password")}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            )}
            <input
              type="password"
              required
              minLength={6}
              value={newPwd}
              onChange={(e) => setNewPwd(e.target.value)}
              placeholder={t("webNewPasswordPlaceholder", "New Password (min 6 chars)")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setPwdOpen(false)} className="folio-btn folio-btn-outline">
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={savingPwd} className="folio-btn folio-btn-coral">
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
                placeholder={t("webEnterPasswordToConfirm", "Enter your password to confirm")}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            )}
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setDeleteOpen(false)} className="folio-btn folio-btn-outline">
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
                  : t("webDeleteAccountPermanently", "Permanently Delete Account")}
              </button>
            </div>
          </div>
        </div>
      )}
      <div className="flex justify-center pt-6">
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
