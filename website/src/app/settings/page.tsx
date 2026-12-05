"use client";

import React, { Suspense, useEffect, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import {
  EmailAuthProvider,
  GoogleAuthProvider,
  OAuthProvider,
  deleteUser,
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
  getDocs,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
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
import { SafeImg } from "@/components/SafeImg";
import { useFolioTheme } from "@/components/ThemeProvider";
import { db } from "@/lib/firebase-client";
import {
  LANGUAGE_NAMES,
  SUPPORTED_LANGUAGE_CODES,
  SupportedLocale,
} from "@/lib/i18n/languages";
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

  const subPriceInput =
    subPriceOverride ??
    (typeof profile?.subscriptionPrice === "number" && profile.subscriptionPrice > 0
      ? String(profile.subscriptionPrice)
      : "50");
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
            userName: String(d.data().userName || "Kullanıcı"),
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
      setSubscribersList(
        snap.docs.map((d) => ({
          id: d.id,
          name: String(
            d.data().name || d.data().readerName || d.data().subscriberName || "Codex Abonesi"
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
    setFeedbackBanner({ type: "ok", text: "Hikaye içerik dili tercihin kaydedildi." });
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
      text: next ? "+18 yetişkin içerikler gösterilecek." : "+18 içerik filtresi etkinleştirildi.",
    });
  };

  const handleSaveSubPrice = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || savingSubPrice) return;
    const price = Math.max(10, Math.min(5000, Number.parseInt(subPriceInput, 10) || 50));
    setSavingSubPrice(true);
    try {
      await updateDoc(doc(db, "users", user.uid), { subscriptionPrice: price });
      await setDoc(
        doc(db, "user_stats", user.uid),
        { subscriptionPrice: price },
        { merge: true }
      ).catch(() => {});
      setSubPriceOverride(String(price));
      setFeedbackBanner({
        type: "ok",
        text: `Aylık abonelik ücreti ${price} Coin olarak güncellendi.`,
      });
    } catch {
      setFeedbackBanner({ type: "err", text: "Abonelik ücreti kaydedilemedi." });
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
  };

  const handleCoverUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    setUploadingCover(true);
    try {
      const path = `cover_images/${user.uid}_${Date.now()}.jpg`;
      const url = await uploadCompressedWebImage({
        file,
        storagePath: path,
        preset: "banner",
      });
      setEditCoverPic(url);
    } catch {
      setFeedbackBanner({ type: "err", text: "Kapak görseli yüklenemedi." });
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
      const cleanUser = editUsername.trim()
        ? `@${editUsername.trim().replace(/^@+/, "")}`
        : profile?.username || "@okur";
      const extraFields = {
        name: cleanName,
        name_lowercase: cleanName.toLowerCase(),
        username: cleanUser,
        bio: editBio.trim(),
        coverPic: editCoverPic.trim(),
        title: editTitle.trim(),
        location: editLocation.trim(),
        writingStyle: editWritingStyle.trim(),
        birthDate: editBirthDate.trim(),
        genres: editGenres,
        instagram: editInstagram.trim(),
        twitter: editTwitter.trim(),
        tiktok: editTiktok.trim(),
        customUrl: editCustomUrl.trim(),
        customUrlTitle: editCustomUrlTitle.trim(),
      };
      await updateProfile(user, { displayName: cleanName });
      await updateDoc(doc(db, "users", user.uid), extraFields);
      await setDoc(
        doc(db, "user_stats", user.uid),
        {
          name: cleanName,
          username: cleanUser,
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
      setFeedbackBanner({ type: "ok", text: t("profileUpdated", "Profil güncellendi!") });
    } catch {
      setFeedbackBanner({ type: "err", text: "Profil güncellenemedi." });
    } finally {
      setSavingProfile(false);
    }
  };

  const handleAvatarUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    try {
      const path = `profile_images/${user.uid}_${Date.now()}.jpg`;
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
      setFeedbackBanner({ type: "ok", text: "Profil fotoğrafı sıkıştırılarak yüklendi!" });
    } catch {
      setFeedbackBanner({ type: "err", text: "Fotoğraf yüklenemedi." });
    }
  };

  const handleChangePassword = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !user.email || savingPwd) return;
    setSavingPwd(true);
    try {
      const cred = EmailAuthProvider.credential(user.email, curPwd);
      await reauthenticateWithCredential(user, cred);
      await updatePassword(user, newPwd);
      setPwdOpen(false);
      setCurPwd("");
      setNewPwd("");
      setFeedbackBanner({ type: "ok", text: "Şifren başarıyla güncellendi." });
    } catch {
      setFeedbackBanner({
        type: "err",
        text: "Mevcut şifre doğrulanamadı veya yeni şifre geçersiz.",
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
      if (providers.includes("apple.com")) {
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
      await deleteDoc(doc(db, "users", uid, "private", "account")).catch(() => {});
      await updateDoc(doc(db, "users", uid), {
        isDeleted: true,
        deletedAt: serverTimestamp(),
        name: "Silinmiş Kullanıcı",
        username: "@deleted",
      }).catch(() => {});
      await deleteUser(user);
      router.push("/");
    } catch {
      setFeedbackBanner({
        type: "err",
        text: "Hesap silme için kimlik doğrulaması tamamlanamadı.",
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
        text: t("verificationPending", "Doğrulanmış yazar rozeti talebin alındı."),
      });
    } catch {
      setFeedbackBanner({ type: "err", text: "Talep gönderilemedi." });
    }
  };

  const handleRequestSubscription = async () => {
    if (!user) return;
    try {
      await updateDoc(doc(db, "users", user.uid), { subscriptionRequested: true });
      setFeedbackBanner({
        type: "ok",
        text: t("subscriptionPending", "Yazar abonelik başvurusu gönderildi."),
      });
    } catch {
      setFeedbackBanner({ type: "err", text: "Başvuru gönderilemedi." });
    }
  };

  const filteredLanguages = SUPPORTED_LANGUAGE_CODES.filter((code) => {
    const q = langSearch.toLowerCase().trim();
    if (!q) return true;
    return code.toLowerCase().includes(q) || LANGUAGE_NAMES[code].toLowerCase().includes(q);
  });

  const tabs: Array<{ id: SettingsTab; label: string; icon: React.ComponentType<{ className?: string }> }> = [
    { id: "account", label: t("account", "Hesap"), icon: Shield },
    { id: "language", label: t("webSelectLanguage", "Dil ve Bölge"), icon: Globe },
    { id: "appearance", label: t("appearance", "Görünüm"), icon: Palette },
    { id: "income", label: t("incomeSection", "Yazar & Gelir"), icon: DollarSign },
    { id: "features", label: t("featuresSection", "Topluluk & Özellikler"), icon: Sparkles },
    { id: "legal", label: t("legalSection", "Yasal & Destek"), icon: Gavel },
    ...(isAdmin ? [{ id: "admin" as const, label: t("adminPanel", "Yönetici Paneli"), icon: ShieldAlert }] : []),
  ];

  const isPasswordAccount =
    !!user?.providerData.some((p) => p.providerId === "password");

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Header Banner */}
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">TERCİHLER</span>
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
              <span>{t("logout", "Çıkış Yap")}</span>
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
                    Hesap ayarlarını yönetmek, profilini düzenlemek ve aboneliklerine bakmak için
                    giriş yap.
                  </p>
                  <Link href="/login?next=%2Fsettings" className="folio-btn folio-btn-coral">
                    {t("login", "Giriş Yap")}
                  </Link>
                </div>
              ) : (
                <>
                  <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
                    <div className="flex items-center gap-4">
                      <label className="relative h-16 w-16 rounded-full border-2 border-coral overflow-hidden bg-elevated flex items-center justify-center cursor-pointer group">
                        <SafeImg
                          src={profile?.profilePic || user?.photoURL || ""}
                          alt="Avatar"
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
                          Değiştir
                        </span>
                      </label>
                      <div>
                        <h2 className="folio-display text-xl font-bold">
                          {profile?.name || user?.displayName || "Okur"}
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
                      <span>{t("editProfile", "Profili Düzenle")}</span>
                    </button>
                  </div>

                  {user && !user.emailVerified && isPasswordAccount && (
                    <div className="folio-bento p-4 flex flex-wrap items-center justify-between gap-3 border-coral/50">
                      <div className="flex items-center gap-2 text-sm">
                        <MailCheck className="h-4 w-4 text-coral" />
                        <span>E-posta adresin henüz doğrulanmamış.</span>
                      </div>
                      <button
                        type="button"
                        onClick={() =>
                          sendEmailVerification(user)
                            .then(() =>
                              setFeedbackBanner({
                                type: "ok",
                                text: "Doğrulama e-postası gönderildi.",
                              })
                            )
                            .catch(() => {})
                        }
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                      >
                        Doğrulama Gönder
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
                          Abone olduğun yazarlar ve aboneliklerin
                        </div>
                      </div>
                    </Link>

                    {isPasswordAccount && (
                      <button
                        type="button"
                        onClick={() => setPwdOpen(true)}
                        className="folio-bento folio-bento-interactive p-5 flex items-center gap-3.5 text-left cursor-pointer"
                      >
                        <KeyRound className="h-5 w-5 text-petrol shrink-0" />
                        <div>
                          <div className="font-bold text-sm">
                            {t("changePassword", "Şifre Değiştir")}
                          </div>
                          <div className="text-xs text-ink-secondary">
                            Hesap şifreni güvenle güncelle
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
                          {t("blockUser", "Engellenen Kullanıcılar")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          Engelli listeni görüntüle ve kaldır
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
                          {t("deleteAccount", "Hesabı Sil")}
                        </div>
                        <div className="text-xs text-ink-secondary">
                          Hesabını ve tüm verilerini kalıcı olarak sil
                        </div>
                      </div>
                    </button>
                  </div>

                  {blockedOpen && (
                    <div className="folio-bento p-5 space-y-3">
                      <h3 className="folio-display text-base font-bold">
                        Engellenen Kullanıcılar ({blockedList.length})
                      </h3>
                      {blockedList.length === 0 ? (
                        <p className="text-xs text-ink-muted">
                          Engellediğin kullanıcı yok.
                        </p>
                      ) : (
                        <div className="divide-y divide-border-subtle">
                          {blockedList.map((b) => (
                            <div
                              key={b.id}
                              className="py-2.5 flex items-center justify-between"
                            >
                              <span className="text-sm font-semibold">{b.userName}</span>
                              <button
                                type="button"
                                onClick={() => handleUnblock(b.id)}
                                className="folio-btn folio-btn-outline !py-1 !px-3 !text-xs"
                              >
                                Engeli Kaldır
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
                    Dil ve Bölge
                  </h2>
                  <p className="text-sm text-ink-secondary">
                    Web sitesi tarayıcı dilinde açılır; aşağıdan herhangi bir dili seçebilirsin.
                  </p>
                </div>
                <button
                  type="button"
                  onClick={() => setLocale("auto")}
                  className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs"
                >
                  {t("webBrowserLanguageAuto", "Tarayıcı Dili (Otomatik)")}
                </button>
              </div>

              <div className="relative">
                <Search className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-muted" />
                <input
                  type="search"
                  value={langSearch}
                  onChange={(e) => setLangSearch(e.target.value)}
                  placeholder="Dil veya ülke kodu ara (tr, en, de, ja, ar...)"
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
                    {t("appearanceSettings", "Görünüm Ayarları")}
                  </h2>
                  <p className="text-sm text-ink-secondary">
                    Kinetic Folio temasını sistem, aydınlık veya koyu olarak seç.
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
                    <span className="folio-badge folio-badge-coral">AÇIK</span>
                    <div className="folio-display text-base font-bold">
                      {t("themeLight", "Gallery Limestone")}
                    </div>
                    <p className="text-xs opacity-75">Yüksek okunabilirlikli sıcak kağıt yüzeyi.</p>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTheme("dark")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "dark" ? "!border-coral bg-[#141619] text-[#F5F5F0]" : ""
                    }`}
                  >
                    <span className="folio-badge folio-badge-petrol">KOYU</span>
                    <div className="folio-display text-base font-bold">
                      {t("themeDark", "Obsidian Block")}
                    </div>
                    <p className="text-xs opacity-75">Gece okumaları için düşük yansımalı koyu mod.</p>
                  </button>
                  <button
                    type="button"
                    onClick={() => setTheme("system")}
                    className={`folio-bento p-5 text-left space-y-2 cursor-pointer ${
                      preference === "system" ? "!border-coral bg-[var(--signal-coral)]/10" : ""
                    }`}
                  >
                    <span className="folio-badge inline-flex items-center gap-1">
                      <Monitor className="h-3 w-3" /> SİSTEM
                    </span>
                    <div className="folio-display text-base font-bold">
                      {t("themeSystem", "Otomatik (Sistem)")}
                    </div>
                    <p className="text-xs opacity-75">Cihazın aydınlık/koyu ayarına otomatik uyar.</p>
                  </button>
                </div>
              </div>

              {/* İçerik Dili ve +18 Filtresi (Mobildeki SettingsScreen ile aynı) */}
              <div className="folio-bento p-6 space-y-4">
                <h3 className="folio-display text-lg font-bold">Okuma & İçerik Tercihleri</h3>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div className="space-y-1.5">
                    <label className="text-xs font-semibold text-ink-secondary">
                      Hikaye İçerik Dili Tercihi
                    </label>
                    <select
                      value={contentLang}
                      onChange={(e) => handleSaveContentLang(e.target.value)}
                      className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                    >
                      <option value="all">Tüm Diller</option>
                      <option value="tr">Türkçe</option>
                      <option value="en">İngilizce (English)</option>
                      <option value="de">Almanca (Deutsch)</option>
                      <option value="fr">Fransızca (Français)</option>
                      <option value="es">İspanyolca (Español)</option>
                      <option value="ar">Arapça (العربية)</option>
                      <option value="ru">Rusça (Русский)</option>
                    </select>
                  </div>

                  <div className="folio-bento-elevated p-4 flex items-center justify-between gap-3">
                    <div>
                      <div className="text-sm font-bold flex items-center gap-1.5">
                        <Eye className="h-4 w-4 text-coral" />
                        <span>+18 Yetişkin İçerikleri Göster</span>
                      </div>
                      <p className="text-xs text-ink-muted mt-0.5">
                        Keşfet ve aramalarda olgun etiketli eserleri dahil et
                      </p>
                    </div>
                    <button
                      type="button"
                      onClick={handleToggleAdultMode}
                      className={`h-7 w-12 rounded-full transition-colors p-1 cursor-pointer shrink-0 ${
                        adultMode ? "bg-[var(--signal-coral)]" : "bg-border-subtle"
                      }`}
                      aria-label="+18 içerik filtresi"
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
                      {t("writerWallet", "Yazar Cüzdanı & Jeton Mağazası")}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      Coin bakiyesi, kazançlar, banka çekim talepleri ve paketler
                    </div>
                  </div>
                </div>
                <span className="folio-badge">AÇ →</span>
              </Link>

              <Link
                href="/studio"
                className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-4"
              >
                <div className="flex items-center gap-3.5">
                  <BookOpen className="h-5 w-5 text-petrol" />
                  <div>
                    <div className="font-bold text-sm">Eser Ücretlendirme & Yazarlık</div>
                    <div className="text-xs text-ink-secondary">
                      Hikayelerin için bölüm fiyatlarını ve ücretsiz bölüm sayısını yönet
                    </div>
                  </div>
                </div>
                <span className="folio-badge">AÇ →</span>
              </Link>

              {/* Abonelerim */}
              {user && (
                <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                  <div className="flex items-center gap-3.5">
                    <Users className="h-5 w-5 text-coral" />
                    <div>
                      <div className="font-bold text-sm">Abonelerim</div>
                      <div className="text-xs text-ink-secondary">
                        Sana aylık abone olan okurlarını görüntüle.
                      </div>
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={openSubscribersModal}
                    className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                  >
                    Aboneleri Gör
                  </button>
                </div>
              )}

              {/* Abonelik Ücreti Belirleme */}
              {user && (
                <form
                  onSubmit={handleSaveSubPrice}
                  className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4"
                >
                  <div className="flex items-center gap-3.5">
                    <DollarSign className="h-5 w-5 text-petrol" />
                    <div>
                      <div className="font-bold text-sm">Aylık Yazar Abonelik Ücreti (Coin)</div>
                      <div className="text-xs text-ink-secondary">
                        Profilinden sana abone olmak isteyen okurlar için aylık fiyat (min 10 Coin).
                      </div>
                    </div>
                  </div>
                  <div className="flex items-center gap-2">
                    <input
                      type="number"
                      min={10}
                      max={5000}
                      value={subPriceInput}
                      onChange={(e) => setSubPriceOverride(e.target.value)}
                      className="h-9 w-24 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-sm font-mono"
                    />
                    <button
                      type="submit"
                      disabled={savingSubPrice}
                      className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
                    >
                      {savingSubPrice ? "..." : "Kaydet"}
                    </button>
                  </div>
                </form>
              )}

              <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                <div className="flex items-center gap-3.5">
                  <BadgeCheck className="h-5 w-5 text-coral" />
                  <div>
                    <div className="font-bold text-sm">
                      {profile?.isVerified
                        ? t("verificationActive", "Doğrulanmış Yazar Rozeti Aktif")
                        : "Doğrulanmış Yazar Rozeti Başvurusu"}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      Profilinde doğrulanmış yazar rozeti görüntüle.
                    </div>
                  </div>
                </div>
                {user && !profile?.isVerified && (
                  profile?.verificationRequested ? (
                    <span className="folio-badge inline-flex items-center gap-1 text-amber-600">
                      <Clock className="h-3.5 w-3.5" /> İnceleniyor
                    </span>
                  ) : (
                    <button
                      type="button"
                      onClick={handleRequestVerification}
                      className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                    >
                      Başvur
                    </button>
                  )
                )}
              </div>

              <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
                <div className="flex items-center gap-3.5">
                  <Sparkles className="h-5 w-5 text-petrol" />
                  <div>
                    <div className="font-bold text-sm">
                      Yazar Abonelik Sistemi Başvurusu
                    </div>
                    <div className="text-xs text-ink-secondary">
                      Okurlarına özel aylık abonelik avantajları sun.
                    </div>
                  </div>
                </div>
                {user && (
                  profile?.subscriptionRequested ? (
                    <span className="folio-badge inline-flex items-center gap-1 text-amber-600">
                      <Clock className="h-3.5 w-3.5" /> Başvuru Gönderildi
                    </span>
                  ) : (
                    <button
                      type="button"
                      onClick={handleRequestSubscription}
                      className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                    >
                      Başvur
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
                  title: "Kitap Kulüpleri",
                  desc: "Haftanın kitabını seç, kulüplere katıl ve tartış.",
                  icon: BookOpen,
                },
                {
                  href: "/challenges",
                  title: "Okuma Hedefleri & Yazma Serisi",
                  desc: "Günlük yazma serini, maratonları ve yıllık okuma hedefini takip et.",
                  icon: Flame,
                },
                {
                  href: "/wrapped",
                  title: "Codex Özeti (Wrapped)",
                  desc: "Okuma/yazma istatistiklerini ve başarı özetini gör.",
                  icon: Award,
                },
                {
                  href: "/leaderboard",
                  title: t("leaderboard", "Liderler Tablosu"),
                  desc: "En aktif okurları, yazarları ve en çok okunan hikayeleri keşfet.",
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
                { href: "/about", title: "Hakkında" },
                { href: "/rules", title: "Topluluk Kuralları" },
                { href: "/privacy", title: "Gizlilik Politikası" },
                { href: "/terms", title: "Kullanım Koşulları & Yasal Bildirim" },
                { href: "/contact", title: t("helpSupport", "Yardım, Destek & İletişim") },
              ].map((item) => (
                <Link
                  key={item.href}
                  href={item.href}
                  className="folio-bento folio-bento-interactive p-5 flex items-center justify-between"
                >
                  <span className="font-bold text-sm">{item.title}</span>
                  <span className="folio-mono text-xs text-coral">AÇ →</span>
                </Link>
              ))}
              <button
                type="button"
                onClick={() => setLegalModalOpen(true)}
                className="w-full folio-bento folio-bento-interactive p-5 flex items-center justify-between cursor-pointer text-left"
              >
                <span className="font-bold text-sm">
                  {t("legalDisclosure", "Yasal Bilgilendirme & Telif / DMCA")}
                </span>
                <span className="folio-mono text-xs text-coral">OKU →</span>
              </button>
            </div>
          )}

          {/* TAB 7: ADMIN */}
          {activeTab === "admin" && isAdmin && (
            <div className="folio-bento p-8 space-y-4">
              <span className="folio-badge folio-badge-coral">YÖNETİCİ KONSOLU</span>
              <h2 className="folio-display text-2xl font-bold">
                {t("adminPanel", "Codex Yönetici Paneli")}
              </h2>
              <p className="text-sm text-ink-secondary">
                Kullanıcı moderasyonu, finansal raporlar, para çekme onayları, rozetler, öne
                çıkan hikayeler, duyurular, günün alıntısı ve bildirim gönderimini yönet.
              </p>
              <Link href="/admin" className="folio-btn folio-btn-coral">
                <ShieldAlert className="h-4 w-4" />
                <span>Yönetici Panelini Aç</span>
              </Link>
            </div>
          )}
        </section>
      </div>

      {/* Edit Profile Modal (Mobildeki EditProfileScreen tam karşılığı) */}
      {editOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleSaveProfile}
            className="folio-bento w-full max-w-2xl max-h-[88vh] flex flex-col overflow-hidden"
          >
            <div className="px-6 py-4 border-b border-border-subtle flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">Profili Düzenle</h3>
              <button type="button" onClick={() => setEditOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="p-6 space-y-5 overflow-y-auto flex-1">
              {/* Kapak Görseli (coverPic) */}
              <div className="space-y-2">
                <label className="text-xs font-semibold text-ink-secondary">Kapak Görseli</label>
                <div className="relative h-32 rounded-[14px] border border-border-subtle bg-elevated overflow-hidden flex items-center justify-center">
                  {editCoverPic ? (
                    <SafeImg
                      src={editCoverPic}
                      alt="Kapak"
                      className="h-full w-full object-cover"
                    />
                  ) : (
                    <span className="text-xs text-ink-muted">Kapak görseli seçilmemiş</span>
                  )}
                  <label className="absolute bottom-2 right-2 folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer">
                    <ImagePlus className="h-3.5 w-3.5" />
                    <span>{uploadingCover ? "Yükleniyor..." : "Kapak Seç"}</span>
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
                  <label className="text-xs font-semibold text-ink-secondary">İsim</label>
                  <input
                    type="text"
                    required
                    value={editName}
                    onChange={(e) => setEditName(e.target.value)}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">Kullanıcı Adı</label>
                  <input
                    type="text"
                    value={editUsername}
                    onChange={(e) => setEditUsername(e.target.value)}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">Ünvan / Başlık</label>
                  <input
                    type="text"
                    value={editTitle}
                    onChange={(e) => setEditTitle(e.target.value)}
                    placeholder="Örn: Fantastik Kurgu Yazarı"
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">Konum / Şehir</label>
                  <input
                    type="text"
                    value={editLocation}
                    onChange={(e) => setEditLocation(e.target.value)}
                    placeholder="Örn: İstanbul, Türkiye"
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">Yazım Tarzı</label>
                  <input
                    type="text"
                    value={editWritingStyle}
                    onChange={(e) => setEditWritingStyle(e.target.value)}
                    placeholder="Örn: Epik, Akıcı, Betimleyici"
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div>
                  <label className="text-xs font-semibold text-ink-secondary">Doğum Tarihi</label>
                  <input
                    type="date"
                    value={editBirthDate}
                    onChange={(e) => setEditBirthDate(e.target.value)}
                    className="mt-1 h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
              </div>

              <div>
                <label className="text-xs font-semibold text-ink-secondary">Biyografi</label>
                <textarea
                  rows={3}
                  value={editBio}
                  onChange={(e) => setEditBio(e.target.value)}
                  className="mt-1 w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
                />
              </div>

              {/* Favori Türler (Multi-select Genres) */}
              <div className="space-y-2">
                <label className="text-xs font-semibold text-ink-secondary">
                  Favori Türler ({editGenres.length})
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
                        {genre}
                      </button>
                    );
                  })}
                </div>
              </div>

              {/* Sosyal Bağlantılar */}
              <div className="space-y-3 pt-1">
                <div className="text-xs font-bold uppercase tracking-wider text-ink-muted">
                  Sosyal Medya & Bağlantılar
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                  <input
                    type="text"
                    value={editInstagram}
                    onChange={(e) => setEditInstagram(e.target.value)}
                    placeholder="Instagram (@kullanici)"
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editTwitter}
                    onChange={(e) => setEditTwitter(e.target.value)}
                    placeholder="X / Twitter (@kullanici)"
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editTiktok}
                    onChange={(e) => setEditTiktok(e.target.value)}
                    placeholder="TikTok (@kullanici)"
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <input
                    type="text"
                    value={editCustomUrlTitle}
                    onChange={(e) => setEditCustomUrlTitle(e.target.value)}
                    placeholder="Özel Link Başlığı (örn: Kişisel Blog)"
                    className="h-10 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  />
                  <input
                    type="text"
                    value={editCustomUrl}
                    onChange={(e) => setEditCustomUrl(e.target.value)}
                    placeholder="Özel Web URL (https://...)"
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
                İptal
              </button>
              <button
                type="submit"
                disabled={savingPwd || savingProfile || uploadingCover}
                className="folio-btn folio-btn-coral"
              >
                {savingProfile ? "Kaydediliyor..." : "Kaydet"}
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
              <h3 className="folio-display text-lg font-bold">Abonelerim</h3>
              <button type="button" onClick={() => setSubscribersOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {subscribersLoading ? (
                <p className="py-6 text-center text-xs text-ink-muted">Yükleniyor...</p>
              ) : subscribersList.length === 0 ? (
                <p className="py-6 text-center text-xs text-ink-muted">Henüz aktif abonen yok.</p>
              ) : (
                subscribersList.map((sub) => (
                  <Link
                    key={sub.id}
                    href={`/user/${sub.id}`}
                    onClick={() => setSubscribersOpen(false)}
                    className="flex items-center gap-3 py-2.5 hover:text-coral"
                  >
                    <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0">
                      <SafeImg src={sub.profilePic} alt={sub.name} className="h-full w-full object-cover" />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-bold truncate">{sub.name}</div>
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
              <h3 className="folio-display text-lg font-bold">Yasal Bilgilendirme & Telif</h3>
              <button type="button" onClick={() => setLegalModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="overflow-y-auto space-y-3 text-sm text-ink-secondary leading-relaxed">
              <p>
                <strong>Codex</strong> kullanıcılar tarafından üretilen (UGC) edebi eserler, bölümler ve tartışmalar için
                barındırma ve yayıncılık platformudur. Tüm hikayelerin fikri mülkiyet hakları aksi belirtilmedikçe ilgili
                yazarlarına aittir.
              </p>
              <p>
                Telif hakkı ihlali veya DMCA kaldırma bildirimleri için konu başlığında{" "}
                <code>[DMCA Notice]</code> belirterek{" "}
                <a href="mailto:hello@codexstories.com" className="text-coral underline">
                  hello@codexstories.com
                </a>{" "}
                adresine başvurabilirsiniz.
              </p>
              <p>
                Uygulama içi satın almalar ve jeton bakiyeleri ilgili dijital mağaza koşullarına tabidir. Hesap silme
                talepleri Ayarlar sekmesinden kalıcı ve geri döndürülemez biçimde yürütülür.
              </p>
            </div>
            <div className="flex justify-end">
              <button
                type="button"
                onClick={() => setLegalModalOpen(false)}
                className="folio-btn folio-btn-coral"
              >
                Anladım
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Change Password Modal */}
      {pwdOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleChangePassword} className="folio-bento w-full max-w-md p-6 space-y-4">
            <h3 className="folio-display text-lg font-bold">Şifre Değiştir</h3>
            <input
              type="password"
              required
              value={curPwd}
              onChange={(e) => setCurPwd(e.target.value)}
              placeholder="Mevcut Şifre"
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <input
              type="password"
              required
              minLength={6}
              value={newPwd}
              onChange={(e) => setNewPwd(e.target.value)}
              placeholder="Yeni Şifre (min 6 karakter)"
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setPwdOpen(false)} className="folio-btn folio-btn-outline">
                İptal
              </button>
              <button type="submit" disabled={savingPwd} className="folio-btn folio-btn-coral">
                Güncelle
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
              Hesabı Kalıcı Sil
            </h3>
            <p className="text-sm text-ink-secondary">
              Bu işlem geri alınamaz. Aktif bir App Store veya Google Play aboneliğin varsa, mağaza
              ayarlarından ayrıca iptal edilmelidir.
            </p>
            {isPasswordAccount && (
              <input
                type="password"
                value={deletePwd}
                onChange={(e) => setDeletePwd(e.target.value)}
                placeholder="Onay için şifreni gir"
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            )}
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setDeleteOpen(false)} className="folio-btn folio-btn-outline">
                Vazgeç
              </button>
              <button
                type="button"
                disabled={deletingAcc}
                onClick={handleDeleteAccount}
                className="folio-btn !bg-[var(--status-danger)] !text-white"
              >
                {deletingAcc ? "Siliniyor..." : "Hesabı Kalıcı Sil"}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

export default function SettingsPage() {
  return (
    <Suspense
      fallback={
        <div className="mx-auto max-w-[1320px] px-4 py-12 text-center text-sm text-ink-muted">
          Yükleniyor...
        </div>
      }
    >
      <SettingsContent />
    </Suspense>
  );
}
