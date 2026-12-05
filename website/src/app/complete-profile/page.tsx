"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  EmailAuthProvider,
  linkWithCredential,
  updateProfile,
} from "firebase/auth";
import {
  collection,
  deleteField,
  doc,
  getDoc,
  getDocs,
  limit,
  query,
  serverTimestamp,
  setDoc,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  AtSign,
  Calendar,
  CheckCircle2,
  LocateFixed,
  Lock,
  MapPin,
  Sparkles,
  User as UserIcon,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import {
  baseUserStats,
  calculateAgeFromBirthDate,
  formatEmailToName,
  generateKeywords,
  isAgeAtLeast13,
  normalizeUsernameSlug,
} from "@/lib/auth-helpers";
import { db, functions } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";

export default function CompleteProfilePage() {
  const router = useRouter();
  const { user, loading: authLoading } = useAuth();
  const { t, locale } = useI18n();

  const [name, setName] = useState("");
  const [username, setUsername] = useState("");
  const [location, setLocation] = useState("");
  const [gender, setGender] = useState("");
  const [birthDate, setBirthDate] = useState("");
  const [photoUrl, setPhotoUrl] = useState("");
  const [needsPassword, setNeedsPassword] = useState(false);
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");

  const [loadedUid, setLoadedUid] = useState<string | null>(null);
  const [gettingLoc, setGettingLoc] = useState(false);
  const [saving, setSaving] = useState(false);
  const [uploadingPhoto, setUploadingPhoto] = useState(false);
  const [errorMsg, setErrorMsg] = useState("");
  const [statusMsg, setStatusMsg] = useState("");

  useEffect(() => {
    if (!user) return;
    let cancelled = false;

    const hasPasswordProvider = user.providerData.some(
      (p) => p.providerId === "password"
    );
    const isSocial = user.providerData.some(
      (p) => p.providerId === "google.com" || p.providerId === "apple.com"
    );

    Promise.all([
      getDoc(doc(db, "users", user.uid)).catch(() => null),
      getDoc(doc(db, "users", user.uid, "private", "account")).catch(() => null),
    ]).then(([uSnap, pSnap]) => {
      if (cancelled) return;
      const d = (uSnap?.data() as Record<string, unknown>) || {};
      const pd = (pSnap?.data() as Record<string, unknown>) || {};

      // 1. Resolve display name
      let resName = String(d.name || "").trim();
      if (
        !resName ||
        resName.toLowerCase() === "user" ||
        resName.toLowerCase().startsWith("user_") ||
        resName === "Okur"
      ) {
        resName = "";
        const dn = user.displayName?.trim() || "";
        if (dn && dn.toLowerCase() !== "user" && !dn.toLowerCase().startsWith("user_")) {
          resName = dn;
        }
        if (!resName) {
          for (const p of user.providerData) {
            const pn = p.displayName?.trim() || "";
            if (pn && pn.toLowerCase() !== "user" && !pn.toLowerCase().startsWith("user_")) {
              resName = pn;
              break;
            }
          }
        }
        if (!resName && user.email) {
          resName = formatEmailToName(user.email.split("@")[0] || "");
        }
      }

      // 2. Resolve username slug (without @ for prefix field)
      let resUser = String(d.username || "").trim();
      if (
        !resUser ||
        resUser === "@new_user" ||
        resUser === "@okur" ||
        resUser.includes("user_")
      ) {
        if (user.email) {
          resUser = user.email.split("@")[0].toLowerCase();
        } else if (resName) {
          resUser = resName.toLowerCase().replace(/\s+/g, "");
        } else {
          resUser = "";
        }
      } else {
        resUser = resUser.replace(/^@+/, "");
      }

      // 3. Resolve photo
      let resPhoto = String(d.profilePic || "").trim();
      if (!resPhoto || resPhoto.includes("picsum.photos")) {
        resPhoto = user.photoURL || "";
        if (!resPhoto) {
          for (const p of user.providerData) {
            if (p.photoURL) {
              resPhoto = p.photoURL;
              break;
            }
          }
        }
      }

      // 4. Resolve location
      let resLoc = String(d.location || d.city || "").trim();
      if (resLoc === "Dünya" || resLoc === "World" || resLoc === "null") {
        resLoc = "";
      }

      // 5. Resolve gender
      const rawGender = String(d.gender || pd.gender || "");
      const validGenders = ["Kadın", "Erkek", "Belirtmek İstemiyorum"];
      const resGender = validGenders.includes(rawGender) ? rawGender : "";

      // 6. Resolve birthDate
      const rawBd = String(pd.birthDate || d.birthDate || "");
      let resBd = "";
      if (rawBd) {
        const parsed = new Date(rawBd);
        if (!Number.isNaN(parsed.getTime())) {
          resBd = parsed.toISOString().slice(0, 10);
        }
      }

      setNeedsPassword(!hasPasswordProvider && !isSocial);
      setName(resName);
      setUsername(resUser);
      setLocation(resLoc);
      setGender(resGender);
      setBirthDate(resBd);
      setPhotoUrl(resPhoto);
      setLoadedUid(user.uid);
    });

    return () => {
      cancelled = true;
    };
  }, [user]);

  const handleGetLocation = () => {
    if (typeof navigator === "undefined" || !("geolocation" in navigator)) {
      setErrorMsg("Tarayıcı konum servisini desteklemiyor. Lütfen elle yazın.");
      return;
    }
    setGettingLoc(true);
    setErrorMsg("");
    navigator.geolocation.getCurrentPosition(
      async (pos) => {
        try {
          const { latitude, longitude } = pos.coords;
          const res = await fetch(
            `https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=${latitude}&lon=${longitude}&accept-language=${encodeURIComponent(locale || "tr")}`
          );
          if (res.ok) {
            const json = (await res.json()) as {
              address?: {
                town?: string;
                district?: string;
                county?: string;
                city?: string;
                province?: string;
                state?: string;
                country?: string;
              };
            };
            const a = json.address || {};
            const district = a.district || a.town || a.county || "";
            const city = a.city || a.province || a.state || "";
            const country = a.country || "";
            const formatted =
              district && city
                ? `${district}, ${city}`
                : city && country
                  ? `${city}, ${country}`
                  : city || country;
            if (formatted) {
              setLocation(formatted);
            }
          }
        } catch {
          setErrorMsg("Konum adı çözümlenemedi, lütfen şehir ve ülke bilgisini elle yaz.");
        } finally {
          setGettingLoc(false);
        }
      },
      () => {
        setGettingLoc(false);
        setErrorMsg("Konum izni verilmedi. Lütfen Şehir, Ülke bilgisini elle yaz.");
      },
      { enableHighAccuracy: false, timeout: 10000 }
    );
  };

  const handleAvatarUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    setUploadingPhoto(true);
    try {
      const url = await uploadCompressedWebImage({
        file,
        storagePath: `user_images/${user.uid}_avatar_${Date.now()}.webp`,
        preset: "avatar",
      });
      setPhotoUrl(url);
    } finally {
      setUploadingPhoto(false);
    }
  };

  const handleSaveProfile = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || saving) return;
    setErrorMsg("");
    setStatusMsg("");

    const cleanName = name.trim();
    const slug = normalizeUsernameSlug(username);
    const cleanLoc = location.trim();

    if (
      cleanName.length < 2 ||
      cleanName.toLowerCase() === "user" ||
      cleanName.toLowerCase().startsWith("user_")
    ) {
      setErrorMsg(t("fillAllFields", "Lütfen geçerli bir Ad Soyad girin."));
      return;
    }
    if (slug.length < 4 || username.includes(" ")) {
      setErrorMsg(
        t(
          "usernameError",
          "Kullanıcı adı en az 4 karakter olmalı ve boşluk içermemelidir."
        )
      );
      return;
    }
    if (!cleanLoc) {
      setErrorMsg(t("fillAllFields", "Lütfen konum bilgisini girin."));
      return;
    }
    if (!gender || !birthDate) {
      setErrorMsg(t("fillAllFields", "Lütfen tüm alanları doldurun."));
      return;
    }
    if (!isAgeAtLeast13(birthDate)) {
      setErrorMsg(
        t(
          "ageRestrictionError",
          "Uygulamayı kullanabilmek için en az 13 yaşında olmalısınız."
        )
      );
      return;
    }
    if (needsPassword) {
      if (password.length < 6) {
        setErrorMsg(t("passwordLengthError", "Şifre en az 6 karakter olmalı."));
        return;
      }
      if (password !== confirmPassword) {
        setErrorMsg(t("passwordsDoNotMatch", "Şifreler uyuşmuyor."));
        return;
      }
    }

    setSaving(true);
    try {
      const finalUsername = `@${slug}`;

      // Check username uniqueness against other users
      const dupSnap = await getDocs(
        query(
          collection(db, "users"),
          where("username", "==", finalUsername),
          limit(3)
        )
      ).catch(() => null);
      if (dupSnap && dupSnap.docs.some((d) => d.id !== user.uid)) {
        setErrorMsg(
          t(
            "usernameAlreadyExists",
            "Bu kullanıcı adı zaten alınmış, lütfen başka bir tane deneyin."
          )
        );
        setSaving(false);
        return;
      }

      if (needsPassword && user.email) {
        const cred = EmailAuthProvider.credential(user.email, password);
        await linkWithCredential(user, cred);
        await user.reload();
      }

      const ageNum = calculateAgeFromBirthDate(birthDate) ?? 18;
      let city = cleanLoc;
      let country = "Türkiye";
      if (cleanLoc.includes(",")) {
        const parts = cleanLoc.split(",");
        city = parts[0].trim();
        country = parts.slice(1).join(",").trim() || "Türkiye";
      }

      const userRef = doc(db, "users", user.uid);
      const snap = await getDoc(userRef);
      const existing = (snap.data() as Record<string, unknown>) || {};

      const payload: Record<string, unknown> = {
        name: cleanName,
        name_lowercase: cleanName.toLowerCase(),
        keywords: generateKeywords(cleanName),
        username: finalUsername,
        profilePic: photoUrl || "",
        gender,
        age: ageNum,
        location: cleanLoc,
        city,
        country,
        isDeleted: false,
        isProfileSetupDone: true,
        email: deleteField(),
        birthDate: deleteField(),
      };

      if (!existing.bio) {
        payload.bio = t("defaultBioReader", "Merhaba, ben yeni bir okurum!");
      }
      if (existing.coverPic === undefined) payload.coverPic = "";
      if (!existing.role) payload.role = "user";
      if (!existing.joinedAt) payload.joinedAt = serverTimestamp();
      if (!existing.genres) payload.genres = ["Genel"];
      if (existing.followerCount === undefined) payload.followerCount = 0;
      if (!snap.exists()) payload.codexCoins = 0;
      if (!existing.stats) payload.stats = baseUserStats();

      await setDoc(userRef, payload, { merge: true });
      await setDoc(
        doc(db, "users", user.uid, "private", "account"),
        {
          email: user.email || "",
          birthDate: new Date(birthDate).toISOString(),
        },
        { merge: true }
      );

      if (!existing.joinIndex) {
        try {
          const allocateJoinIndex = httpsCallable(functions, "allocateJoinIndex");
          await allocateJoinIndex({});
        } catch {
          // Non-fatal
        }
      }

      await updateProfile(user, {
        displayName: cleanName,
        photoURL: photoUrl && !photoUrl.includes("picsum.photos") ? photoUrl : user.photoURL,
      }).catch(() => {});

      setStatusMsg(t("profilBasariylaTamamlandi", "Profil başarıyla tamamlandı!"));
      router.replace("/");
      router.refresh();
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "";
      setErrorMsg(msg || "Profil kaydedilirken hata oluştu.");
    } finally {
      setSaving(false);
    }
  };

  if (!authLoading && !user) {
    return (
      <div className="mx-auto max-w-[540px] px-4 py-14">
        <div className="folio-bento p-8 text-center space-y-4">
          <Sparkles className="h-10 w-10 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("completeRegistration", "Kaydı Tamamla")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t("loginNeededSubtitle", "Devam etmek için önce giriş yapmalısın.")}
          </p>
          <Link href="/login?next=%2Fcomplete-profile" className="folio-btn folio-btn-coral">
            {t("login", "Giriş Yap")}
          </Link>
        </div>
      </div>
    );
  }

  const calculatedAge = calculateAgeFromBirthDate(birthDate);

  return (
    <div className="mx-auto max-w-[780px] px-4 py-10 space-y-6">
      {/* Contrast Identity Header Card */}
      <section className="rounded-[22px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-8 flex flex-col sm:flex-row items-center gap-6">
        <label className="relative h-24 w-24 rounded-full border-3 border-[var(--signal-coral)] bg-white/10 overflow-hidden flex items-center justify-center shrink-0 cursor-pointer group">
          <SafeImg
            src={photoUrl}
            alt={name || "Profil"}
            loading="eager"
            className="h-full w-full object-cover"
            fallback={<UserIcon className="h-10 w-10 opacity-75" />}
          />
          <input
            type="file"
            accept="image/*"
            onChange={handleAvatarUpload}
            className="sr-only"
          />
          <span className="absolute inset-0 bg-black/55 opacity-0 group-hover:opacity-100 text-[10px] font-bold text-white flex items-center justify-center transition-opacity">
            {uploadingPhoto ? "..." : "Değiştir"}
          </span>
        </label>

        <div className="space-y-2 text-center sm:text-left">
          <span className="inline-flex items-center gap-1.5 rounded-[6px] bg-[var(--signal-coral)] px-2.5 py-0.5 folio-mono text-[10px] font-bold text-white uppercase">
            {t("completeRegistration", "KAYDI TAMAMLA")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("oneLastStep", "Son bir adım kaldı! 🎉")}
          </h1>
          <p className="text-sm opacity-80">
            {t("completeInfoToContinue", "Devam etmek için bilgilerinizi tamamlayın.")}
          </p>
          {user?.email && (
            <span className="inline-block rounded-full border border-white/20 bg-white/10 px-3 py-0.5 folio-mono text-[11px]">
              {user.email}
            </span>
          )}
        </div>
      </section>

      {/* Form Bento Card */}
      <form onSubmit={handleSaveProfile} className="folio-bento p-6 sm:p-8 space-y-5">
        {!loadedUid && user && (
          <div className="text-xs text-ink-muted">Mevcut profil bilgilerin yükleniyor...</div>
        )}

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div className="space-y-1">
            <label className="text-xs font-semibold text-ink-secondary">
              {t("fullName", "Ad Soyad")} *
            </label>
            <div className="relative">
              <UserIcon className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-coral" />
              <input
                type="text"
                required
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="Ahmet Yılmaz"
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
              />
            </div>
          </div>

          <div className="space-y-1">
            <label className="text-xs font-semibold text-ink-secondary">
              {t("chooseUsername", "Kullanıcı Adı Seçin")} *
            </label>
            <div className="relative flex items-center">
              <AtSign className="pointer-events-none absolute left-3.5 h-4 w-4 text-coral" />
              <input
                type="text"
                required
                value={username}
                onChange={(e) => setUsername(e.target.value)}
                placeholder={t("usernameHint", "kitapkurdu")}
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
              />
            </div>
          </div>
        </div>

        <div className="space-y-1">
          <label className="text-xs font-semibold text-ink-secondary">
            {t("location", "Konum")} *
          </label>
          <div className="flex gap-2">
            <div className="relative flex-1">
              <MapPin className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-coral" />
              <input
                type="text"
                required
                value={location}
                onChange={(e) => setLocation(e.target.value)}
                placeholder={t("locationHint", "Şehir, Ülke")}
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
              />
            </div>
            <button
              type="button"
              onClick={handleGetLocation}
              disabled={gettingLoc}
              className="folio-btn folio-btn-outline h-11 shrink-0 !text-xs"
            >
              <LocateFixed className="h-4 w-4 text-coral" />
              <span>{gettingLoc ? "Bulunuyor..." : "Konumumu Bul"}</span>
            </button>
          </div>
        </div>

        {needsPassword && (
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div className="space-y-1">
              <label className="text-xs font-semibold text-ink-secondary">
                {t("password", "Şifre")} *
              </label>
              <div className="relative">
                <Lock className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-coral" />
                <input
                  type="password"
                  required
                  minLength={6}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
                />
              </div>
            </div>
            <div className="space-y-1">
              <label className="text-xs font-semibold text-ink-secondary">
                {t("confirmPassword", "Şifreyi Onayla")} *
              </label>
              <div className="relative">
                <Lock className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-coral" />
                <input
                  type="password"
                  required
                  minLength={6}
                  value={confirmPassword}
                  onChange={(e) => setConfirmPassword(e.target.value)}
                  className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
                />
              </div>
            </div>
          </div>
        )}

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div className="space-y-1">
            <label className="text-xs font-semibold text-ink-secondary">
              {t("gender", "Cinsiyet")} *
            </label>
            <select
              required
              value={gender}
              onChange={(e) => setGender(e.target.value)}
              className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm focus:border-coral focus:outline-none"
            >
              <option value="">{t("select", "Seçiniz...")}</option>
              <option value="Kadın">{t("female", "Kadın")}</option>
              <option value="Erkek">{t("male", "Erkek")}</option>
              <option value="Belirtmek İstemiyorum">
                {t("preferNotToSay", "Belirtmek İstemiyorum")}
              </option>
            </select>
          </div>

          <div className="space-y-1">
            <div className="flex items-center justify-between">
              <label className="text-xs font-semibold text-ink-secondary">
                {t("birthDate", "Doğum Tarihi")} *
              </label>
              {calculatedAge !== null && (
                <span
                  className={`folio-badge !text-[10px] ${
                    calculatedAge >= 13
                      ? "folio-badge-coral"
                      : "!text-[var(--status-danger)]"
                  }`}
                >
                  {calculatedAge} Yaş
                </span>
              )}
            </div>
            <div className="relative">
              <Calendar className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-coral" />
              <input
                type="date"
                required
                value={birthDate}
                onChange={(e) => setBirthDate(e.target.value)}
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
              />
            </div>
          </div>
        </div>

        {errorMsg && (
          <div className="rounded-[12px] border border-[var(--status-danger)]/35 bg-[var(--status-danger)]/10 px-4 py-3 text-xs font-medium text-[var(--status-danger)]">
            {errorMsg}
          </div>
        )}
        {statusMsg && (
          <div className="rounded-[12px] border border-[var(--status-success)]/35 bg-[var(--status-success)]/10 px-4 py-3 text-xs font-medium text-[var(--status-success)] flex items-center gap-2">
            <CheckCircle2 className="h-4 w-4 shrink-0" />
            <span>{statusMsg}</span>
          </div>
        )}

        <button
          type="submit"
          disabled={saving}
          className="folio-btn folio-btn-coral w-full h-11"
        >
          {saving ? "Kaydediliyor..." : t("completeRegistration", "Kaydı Tamamla →")}
        </button>
      </form>
    </div>
  );
}
