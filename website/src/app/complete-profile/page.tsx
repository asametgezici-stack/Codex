"use client";

import React, { useEffect, useMemo, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import {
  EmailAuthProvider,
  linkWithCredential,
  updateProfile,
} from "firebase/auth";
import { doc, getDoc, serverTimestamp, setDoc } from "firebase/firestore";
import {
  AlertCircle,
  ArrowRight,
  AtSign,
  Award,
  Calendar,
  Camera,
  Check,
  ChevronDown,
  Eye,
  EyeOff,
  Loader2,
  Lock,
  LogOut,
  MapPin,
  Sparkles,
  User as UserIcon,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { AppVersionBadge } from "@/components/AppVersionBadge";
import { SafeImg } from "@/components/SafeImg";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import {
  calculateAgeFromBirthDate,
  computePasswordStrength,
  formatFirebaseAuthError,
  generateKeywords,
  getMaxBirthDateIsoFor13Plus,
  isAgeAtLeast13,
} from "@/lib/auth-helpers";
import {
  checkUsernameAvailability,
  claimUniqueUsername,
  normalizeCanonicalUsernameSlug,
  validateUsernameFormat,
} from "@/lib/username-service";
import {
  callGetFoundingAuthorStatus,
  callSubmitFoundingAuthorApplication,
  FOUNDING_AUTHOR_PLATFORMS,
  FoundingAuthorStatusResponse,
  isValidHttpUrl,
  parseSocialLinksInput,
} from "@/lib/founding-author";

export default function CompleteProfilePage() {
  const router = useRouter();
  const { user, loading: authLoading, signOutUser } = useAuth();
  const { t } = useI18n();

  const [initialLoading, setInitialLoading] = useState(true);
  const [name, setName] = useState("");
  const [username, setUsername] = useState("");
  const [gender, setGender] = useState("Belirtmek İstemiyorum");
  const [birthDate, setBirthDate] = useState("");
  const [location, setLocation] = useState("");
  const [photoUrl, setPhotoUrl] = useState("");

  // Optional password linking for Google / Apple users
  const [canLinkPassword, setCanLinkPassword] = useState(false);
  const [showPasswordAccordion, setShowPasswordAccordion] = useState(false);
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);

  const [uploadingPhoto, setUploadingPhoto] = useState(false);
  const [saving, setSaving] = useState(false);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);
  const [ageTier, setAgeTier] = useState<13 | 18 | null>(null);

  // Optional Founding Author (First 100) application during onboarding
  const [foundingQuota, setFoundingQuota] = useState<FoundingAuthorStatusResponse | null>(null);
  const [applyFoundingAuthor, setApplyFoundingAuthor] = useState(false);
  const [faBooks, setFaBooks] = useState("");
  const [faSocials, setFaSocials] = useState("");
  const [faPlatforms, setFaPlatforms] = useState<string[]>([]);
  const [faOtherPlatform, setFaOtherPlatform] = useState("");
  const [faPrintUrl, setFaPrintUrl] = useState("");
  const [faNote, setFaNote] = useState("");

  // Live username availability
  const [usernameStatus, setUsernameStatus] = useState<
    "idle" | "checking" | "available" | "taken" | "reserved" | "invalid"
  >("idle");
  const [usernameSuggestions, setUsernameSuggestions] = useState<string[]>([]);
  const usernameCheckReqId = useRef(0);
  const hydratedRef = useRef(false);

  const maxBirthDate = useMemo(() => getMaxBirthDateIsoFor13Plus(), []);
  const passwordStrength = useMemo(
    () => computePasswordStrength(password),
    [password]
  );

  // Redirect unauthenticated visitors to /login
  useEffect(() => {
    if (!authLoading && !user) {
      router.replace("/login");
    }
  }, [authLoading, user, router]);

  // Non-blocking background quota check for Founding Author (First 100) onboarding option
  useEffect(() => {
    if (!user) return;
    let active = true;
    callGetFoundingAuthorStatus()
      .then((res) => {
        if (active) setFoundingQuota(res);
      })
      .catch(() => {
        // Non-fatal: onboarding continues cleanly even if quota lookup fails
      });
    return () => {
      active = false;
    };
  }, [user]);

  // Hydrate existing profile fields once before revealing editable form
  useEffect(() => {
    if (!user || hydratedRef.current) return;
    let active = true;

    const hydrate = async () => {
      try {
        const hasPwd = user.providerData.some(
          (p) => p.providerId === "password"
        );
        const hasUsableEmail =
          typeof user.email === "string" &&
          user.email.includes("@") &&
          !user.email.toLowerCase().endsWith("@privaterelay.appleid.com");

        if (active) {
          setCanLinkPassword(!hasPwd && hasUsableEmail);
        }

        const [userSnap, privSnap] = await Promise.all([
          getDoc(doc(db, "users", user.uid)),
          getDoc(doc(db, "users", user.uid, "private", "account")).catch(
            () => null
          ),
        ]);
        if (!active) return;

        const data = userSnap.exists()
          ? (userSnap.data() as Record<string, unknown>)
          : {};
        const priv = privSnap?.exists()
          ? (privSnap.data() as Record<string, unknown>)
          : {};

        const rawName = String(data.name || user.displayName || "").trim();
        if (
          rawName &&
          rawName.toLowerCase() !== "user" &&
          !rawName.toLowerCase().startsWith("user_") &&
          rawName !== "Okur" &&
          rawName !== "Codex Üyesi"
        ) {
          setName(rawName);
        }

        const rawUser = normalizeCanonicalUsernameSlug(
          String(data.username_lowercase || data.username || "")
        );
        if (
          rawUser &&
          rawUser !== "okur" &&
          rawUser !== "new_user" &&
          !rawUser.includes("user_")
        ) {
          setUsername(rawUser);
        }

        const storedGender = String(data.gender || "").trim();
        if (
          storedGender === "Erkek" ||
          storedGender === "Kadın" ||
          storedGender === "Belirtmek İstemiyorum"
        ) {
          setGender(storedGender);
        }

        const storedBirth = String(priv.birthDate || data.birthDate || "").trim();
        if (storedBirth) {
          setBirthDate(storedBirth.slice(0, 10));
        }

        const storedLoc = String(data.location || "").trim();
        if (storedLoc && storedLoc !== "World" && storedLoc !== "Dünya") {
          setLocation(storedLoc);
        }

        const storedPhoto = String(data.profilePic || user.photoURL || "").trim();
        if (storedPhoto) setPhotoUrl(storedPhoto);
      } catch (err) {
        console.warn("[Step2] Profile hydrate warning:", err);
      } finally {
        if (active) {
          hydratedRef.current = true;
          setInitialLoading(false);
        }
      }
    };

    hydrate();
    return () => {
      active = false;
    };
  }, [user]);

  // Live debounced username availability check
  useEffect(() => {
    if (!user || initialLoading) return;
    const raw = username.trim();
    const reqId = ++usernameCheckReqId.current;

    if (!raw) {
      const clearTimer = window.setTimeout(() => {
        if (usernameCheckReqId.current !== reqId) return;
        setUsernameStatus("idle");
        setUsernameSuggestions([]);
      }, 0);
      return () => window.clearTimeout(clearTimer);
    }

    const format = validateUsernameFormat(raw);
    if (!format.valid && format.reason !== "reserved") {
      const invalidTimer = window.setTimeout(() => {
        if (usernameCheckReqId.current !== reqId) return;
        setUsernameStatus("invalid");
        setUsernameSuggestions([]);
      }, 0);
      return () => window.clearTimeout(invalidTimer);
    }

    const timer = window.setTimeout(async () => {
      if (usernameCheckReqId.current !== reqId) return;
      setUsernameStatus("checking");
      const res = await checkUsernameAvailability(raw, user.uid);
      if (usernameCheckReqId.current !== reqId) return;
      if (res.available) {
        setUsernameStatus("available");
        setUsernameSuggestions([]);
      } else if (res.reason === "reserved") {
        setUsernameStatus("reserved");
        setUsernameSuggestions(res.suggestions || []);
      } else if (res.reason === "taken") {
        setUsernameStatus("taken");
        setUsernameSuggestions(res.suggestions || []);
      } else {
        setUsernameStatus("invalid");
        setUsernameSuggestions([]);
      }
    }, 320);

    return () => window.clearTimeout(timer);
  }, [username, user, initialLoading]);

  const handleAvatarUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    setUploadingPhoto(true);
    setErrorMsg(null);
    try {
      const storagePath = `user_profiles/${user.uid}_${Date.now()}.jpg`;
      const url = await uploadCompressedWebImage({
        file,
        storagePath,
        preset: "avatar",
      });
      setPhotoUrl(url);
    } catch {
      setErrorMsg(
        t("webPhotoUploadFailed", "Profile photo could not be uploaded.")
      );
    } finally {
      setUploadingPhoto(false);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || saving) return;
    setErrorMsg(null);

    const cleanName = name.trim();
    if (cleanName.length < 2) {
      setErrorMsg(t("authNameMinError", "Please enter your full name (min 2 characters)."));
      return;
    }

    const uCheck = validateUsernameFormat(username);
    if (!uCheck.valid) {
      setErrorMsg(
        uCheck.reason === "reserved"
          ? t("usernameReserved", "This username is reserved and cannot be used.")
          : t(
              "usernameFormatHint",
              "4–24 characters: lowercase letters (a-z), numbers, dots, or underscores."
            )
      );
      return;
    }

    if (ageTier === null && !birthDate) {
      setErrorMsg(
        t(
          "ageDeclarationIntro",
          "Please select your age group (13–17 Safe Mode or 18+)."
        )
      );
      return;
    }
    if (birthDate && !isAgeAtLeast13(birthDate)) {
      setErrorMsg(
        t(
          "ageRestrictionError",
          "You must be at least 13 years old to register on Codex."
        )
      );
      return;
    }

    // Optional password check (only validate if user opted to enter one)
    const wantsPassword =
      canLinkPassword &&
      (password.trim().length > 0 || confirmPassword.trim().length > 0);
    if (wantsPassword) {
      if (password.length < 6) {
        setErrorMsg(
          t("passwordLengthError", "Password must be at least 6 characters.")
        );
        return;
      }
      if (password !== confirmPassword) {
        setErrorMsg(t("passwordsDoNotMatch", "Passwords do not match."));
        return;
      }
    }

    // Optional Founding Author (First 100) validation if toggled ON
    let faPayload: {
      previousBooks: string;
      socialLinks: string[];
      publishedPlatforms: string[];
      printBookSalesUrl: string;
      authorNote: string;
    } | null = null;
    if (applyFoundingAuthor && foundingQuota?.isOpen && foundingQuota.remainingSlots > 0) {
      const cleanBooks = faBooks.trim();
      if (cleanBooks.length < 3) {
        setErrorMsg(
          t("foundingAuthorValidationBooks", "Please enter at least one book or story title.")
        );
        return;
      }
      const parsedSocials = parseSocialLinksInput(faSocials);
      if (parsedSocials.length === 0) {
        setErrorMsg(
          t("foundingAuthorValidationSocials", "Please enter at least one social media account.")
        );
        return;
      }
      const extraPlats = faOtherPlatform
        .split(/[\r\n,]+/)
        .map((s) => s.trim())
        .filter((s) => s.length >= 2);
      const mergedPlatforms = Array.from(new Set([...faPlatforms, ...extraPlats])).slice(0, 12);
      if (mergedPlatforms.length === 0) {
        setErrorMsg(
          t(
            "foundingAuthorValidationPlatforms",
            "Please select or enter at least one publishing platform."
          )
        );
        return;
      }
      const cleanPrint = faPrintUrl.trim();
      if (cleanPrint && !isValidHttpUrl(cleanPrint)) {
        setErrorMsg(
          t(
            "foundingAuthorValidationUrl",
            "Sales link must start with https:// or http://"
          )
        );
        return;
      }
      faPayload = {
        previousBooks: cleanBooks,
        socialLinks: parsedSocials,
        publishedPlatforms: mergedPlatforms,
        printBookSalesUrl: cleanPrint,
        authorNote: faNote.trim(),
      };
    }

    setSaving(true);
    try {
      // 1. Optional password link (safe, never crashes if user skipped or lacks email)
      if (wantsPassword && user.email) {
        try {
          const cred = EmailAuthProvider.credential(user.email, password);
          await linkWithCredential(user, cred);
        } catch (linkErr: unknown) {
          const code = (linkErr as { code?: string })?.code || "";
          if (code !== "auth/provider-already-linked") {
            const host =
              typeof window !== "undefined" ? window.location.hostname : "";
            setErrorMsg(formatFirebaseAuthError(linkErr, "email", host, t));
            setSaving(false);
            return;
          }
        }
      }

      // 2. Atomically claim globally unique username (`usernames/{slug}` + `users/{uid}` + `user_stats/{uid}`)
      const claimRes = await claimUniqueUsername(user.uid, uCheck.slug);
      if (!claimRes.ok) {
        if (claimRes.reason === "taken") {
          setUsernameStatus("taken");
          setErrorMsg(t("usernameTaken", "This username is already taken."));
        } else if (claimRes.reason === "reserved") {
          setUsernameStatus("reserved");
          setErrorMsg(
            t("usernameReserved", "This username is reserved and cannot be used.")
          );
        } else {
          setErrorMsg(
            t(
              "usernameFormatHint",
              "4–24 characters: lowercase letters (a-z), numbers, dots, or underscores."
            )
          );
        }
        setSaving(false);
        return;
      }

      const computedAge = birthDate ? calculateAgeFromBirthDate(birthDate) : null;
      const effectiveAgeMin: 13 | 18 =
        computedAge !== null && computedAge < 18
          ? 13
          : ageTier ?? (computedAge !== null && computedAge >= 18 ? 18 : 13);
      const isMinorAccount = effectiveAgeMin === 13;

      // 3. Persist private/account (`ageDeclaration*`, optional `birthDate`, `email`) BEFORE marking setup done
      await setDoc(
        doc(db, "users", user.uid, "private", "account"),
        {
          ...(birthDate ? { birthDate } : {}),
          ...(user.email ? { email: user.email.trim() } : {}),
          ageDeclarationAccepted: true,
          ageDeclarationVersion: 2,
          ageDeclarationMinimum: effectiveAgeMin,
          ageDeclarationLevel: effectiveAgeMin === 18 ? "18_plus" : "13_plus",
          updatedAt: serverTimestamp(),
        },
        { merge: true }
      );

      // 4. Parse optional location cleanly ("City, Country" -> city + country; never hardcode Türkiye)
      const locTrimmed = location.trim();
      let city = "";
      let country = "";
      if (locTrimmed.includes(",")) {
        const parts = locTrimmed
          .split(",")
          .map((s) => s.trim())
          .filter(Boolean);
        city = parts[0] || "";
        country = parts[parts.length - 1] || "";
      } else {
        city = locTrimmed;
      }

      // 5. Update Auth displayName & Firestore profile + mark `isProfileSetupDone: true`
      await updateProfile(user, {
        displayName: cleanName,
        ...(photoUrl ? { photoURL: photoUrl } : {}),
      }).catch(() => {});

      await setDoc(
        doc(db, "users", user.uid),
        {
          name: cleanName,
          name_lowercase: cleanName.toLowerCase(),
          keywords: generateKeywords(cleanName),
          ...(gender && gender !== "Belirtmek İstemiyorum" ? { gender } : {}),
          location: locTrimmed,
          ...(city ? { city } : {}),
          ...(country ? { country } : {}),
          ...(photoUrl ? { profilePic: photoUrl } : {}),
          hideFollowLists: isMinorAccount,
          isProfileSetupDone: true,
          updatedAt: serverTimestamp(),
        },
        { merge: true }
      );

      // 6. Mirror public profile onto user_stats/{uid}
      await setDoc(
        doc(db, "user_stats", user.uid),
        {
          name: cleanName,
          name_lowercase: cleanName.toLowerCase(),
          username: claimRes.slug,
          username_lowercase: claimRes.slug,
          location: locTrimmed,
          hideFollowLists: isMinorAccount,
          ...(photoUrl ? { profilePic: photoUrl } : {}),
          updatedAt: serverTimestamp(),
        },
        { merge: true }
      ).catch(() => {});

      // 7. Submit optional Founding Author (First 100) application immediately after saving profile
      if (faPayload) {
        await callSubmitFoundingAuthorApplication({
          ...faPayload,
          appliedFrom: "onboarding",
        }).catch(() => {
          // Non-fatal if slots filled concurrently; profile completion succeeds
        });
      }

      router.replace("/");
    } catch (err: unknown) {
      const host =
        typeof window !== "undefined" ? window.location.hostname : "";
      setErrorMsg(formatFirebaseAuthError(err, "email", host, t));
    } finally {
      setSaving(false);
    }
  };

  if (authLoading || initialLoading || !user) {
    return (
      <div className="min-h-[65vh] flex items-center justify-center px-4 py-12">
        <div className="w-full max-w-lg folio-card p-8 space-y-5 animate-pulse">
          <div className="h-5 w-28 rounded-full bg-elevated mx-auto" />
          <div className="h-8 w-56 rounded-lg bg-elevated mx-auto" />
          <div className="h-24 w-24 rounded-full bg-elevated mx-auto" />
          <div className="h-11 rounded-xl bg-elevated" />
          <div className="h-11 rounded-xl bg-elevated" />
          <div className="h-12 rounded-xl bg-elevated" />
        </div>
      </div>
    );
  }

  const calculatedAge = calculateAgeFromBirthDate(birthDate);
  const initials = (name.trim() || user.email || "C")
    .slice(0, 2)
    .toUpperCase();

  const genderOptions = [
    { value: "Erkek", label: t("male", "Male") },
    { value: "Kadın", label: t("female", "Female") },
    {
      value: "Belirtmek İstemiyorum",
      label: t("preferNotToSay", "Prefer Not to Say"),
    },
  ];

  const strengthColors = [
    "bg-border-subtle",
    "bg-[var(--status-danger)]",
    "bg-amber-500",
    "bg-[var(--petrol-teal)]",
    "bg-[var(--status-success)]",
  ];
  const strengthLabels = [
    "",
    t("authPasswordStrengthWeak", "Weak"),
    t("authPasswordStrengthFair", "Fair"),
    t("authPasswordStrengthGood", "Good"),
    t("authPasswordStrengthStrong", "Strong"),
  ];

  return (
    <div className="mx-auto max-w-xl px-4 py-8 sm:py-12">
      <div className="folio-card overflow-hidden shadow-[0_24px_60px_-24px_rgba(18,16,14,0.18)]">
        {/* Top Editorial Progress Header */}
        <div className="relative bg-[#141312] text-white px-6 py-6 sm:px-8 overflow-hidden">
          <div className="pointer-events-none absolute -top-16 -right-12 h-44 w-44 rounded-full bg-[var(--signal-coral)]/25 blur-3xl" />
          <div className="relative z-10 flex items-center justify-between gap-3 mb-4">
            <span className="inline-flex items-center gap-1.5 rounded-full bg-[var(--signal-coral)]/20 border border-[var(--signal-coral)]/40 px-3 py-1 folio-mono text-[10px] font-bold tracking-widest text-[#FF8C66]">
              <Sparkles className="h-3 w-3" />
              {t("step2ProgressBadge", "STEP 2 OF 2")}
            </span>

            <button
              type="button"
              onClick={async () => {
                await signOutUser();
                router.replace("/login");
              }}
              className="inline-flex items-center gap-1.5 rounded-full border border-white/15 bg-white/8 hover:bg-white/15 px-3 py-1 text-[11px] font-semibold text-white/85 transition-colors cursor-pointer"
            >
              <LogOut className="h-3 w-3" />
              <span>{t("step2SwitchAccountBtn", "Switch Account")}</span>
            </button>
          </div>

          {/* Slim 2-step progress indicator */}
          <div className="relative z-10 grid grid-cols-2 gap-2 mb-4">
            <div className="h-1 rounded-full bg-[var(--signal-coral)]" />
            <div className="h-1 rounded-full bg-gradient-to-r from-[var(--signal-coral)] to-[var(--petrol-teal)]" />
          </div>

          <div className="relative z-10 space-y-1">
            <h1 className="folio-display text-2xl font-extrabold text-white">
              {t("step2HeroTitle", "Complete Your Profile")}
            </h1>
            <p className="text-xs sm:text-sm text-white/70">
              {t(
                "step2HeroSubtitle",
                "Choose your unique handle and personalize your Codex identity."
              )}
            </p>
          </div>
        </div>

        {/* Form Body */}
        <form onSubmit={handleSubmit} className="p-6 sm:p-8 space-y-5">
          {errorMsg && (
            <div className="flex items-start gap-2.5 rounded-[14px] border border-[var(--status-danger)]/35 bg-[var(--status-danger)]/10 px-4 py-3 text-xs font-medium text-[var(--status-danger)]">
              <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
              <span>{errorMsg}</span>
            </div>
          )}

          {/* Touch-Friendly Avatar Picker */}
          <div className="flex flex-col items-center gap-2">
            <label className="relative group cursor-pointer">
              <div className="h-24 w-24 rounded-full overflow-hidden border-2 border-coral/40 bg-elevated flex items-center justify-center shadow-md">
                {photoUrl ? (
                  <SafeImg
                    src={photoUrl}
                    alt={name || "Codex"}
                    className="h-full w-full object-cover"
                  />
                ) : (
                  <span className="folio-display text-2xl font-extrabold text-coral">
                    {initials}
                  </span>
                )}
              </div>
              <span className="absolute bottom-0 right-0 h-8 w-8 rounded-full bg-[var(--signal-coral)] text-white border-2 border-card flex items-center justify-center shadow-sm group-hover:scale-105 transition-transform">
                {uploadingPhoto ? (
                  <Loader2 className="h-3.5 w-3.5 animate-spin" />
                ) : (
                  <Camera className="h-3.5 w-3.5" />
                )}
              </span>
              <input
                type="file"
                accept="image/*"
                onChange={handleAvatarUpload}
                disabled={uploadingPhoto}
                className="hidden"
              />
            </label>
          </div>

          {/* Name & Unique Username */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div className="space-y-1.5">
              <label className="text-xs font-bold text-ink-secondary">
                {t("fullName", "Full Name")} *
              </label>
              <div className="relative">
                <UserIcon className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
                <input
                  type="text"
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                  required
                  maxLength={48}
                  placeholder={t("fullName", "Full Name")}
                  className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-3.5 py-2.5 text-sm text-ink-primary focus:border-coral focus:outline-none"
                />
              </div>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-bold text-ink-secondary">
                {t("usernameLabel", "Username")} *
              </label>
              <div className="relative">
                <AtSign className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
                <input
                  type="text"
                  value={username}
                  onChange={(e) =>
                    setUsername(
                      e.target.value
                        .toLowerCase()
                        .replace(/^@+/, "")
                        .replace(/\s+/g, "")
                    )
                  }
                  required
                  maxLength={24}
                  autoCapitalize="none"
                  autoCorrect="off"
                  placeholder="codex_reader"
                  className={`w-full rounded-[12px] border bg-elevated pl-10 pr-9 py-2.5 text-sm text-ink-primary focus:outline-none ${
                    usernameStatus === "available"
                      ? "border-[var(--status-success)]"
                      : usernameStatus === "taken" ||
                          usernameStatus === "reserved" ||
                          usernameStatus === "invalid"
                        ? "border-[var(--status-danger)]"
                        : "border-border-subtle focus:border-coral"
                  }`}
                />
                <div className="absolute right-3 top-1/2 -translate-y-1/2">
                  {usernameStatus === "checking" && (
                    <Loader2 className="h-4 w-4 animate-spin text-ink-muted" />
                  )}
                  {usernameStatus === "available" && (
                    <Check className="h-4 w-4 text-[var(--status-success)]" />
                  )}
                  {(usernameStatus === "taken" ||
                    usernameStatus === "reserved" ||
                    usernameStatus === "invalid") && (
                    <X className="h-4 w-4 text-[var(--status-danger)]" />
                  )}
                </div>
              </div>
            </div>
          </div>

          {username.trim().length > 0 && (
            <div className="-mt-2 space-y-1.5">
              <p
                className={`text-[11px] font-semibold ${
                  usernameStatus === "available"
                    ? "text-[var(--status-success)]"
                    : usernameStatus === "checking"
                      ? "text-ink-muted"
                      : "text-[var(--status-danger)]"
                }`}
              >
                {usernameStatus === "checking" &&
                  t("usernameChecking", "Checking availability...")}
                {usernameStatus === "available" &&
                  t("usernameAvailable", "Username is available")}
                {usernameStatus === "taken" &&
                  t("usernameTaken", "This username is already taken.")}
                {usernameStatus === "reserved" &&
                  t(
                    "usernameReserved",
                    "This username is reserved and cannot be used."
                  )}
                {usernameStatus === "invalid" &&
                  t(
                    "usernameFormatHint",
                    "4–24 characters: lowercase letters (a-z), numbers, dots, or underscores."
                  )}
              </p>

              {usernameSuggestions.length > 0 && (
                <div className="flex flex-wrap items-center gap-1.5">
                  <span className="text-[11px] text-ink-muted">
                    {t("usernameSuggestionsLabel", "Try one of these:")}
                  </span>
                  {usernameSuggestions.map((sug) => (
                    <button
                      key={sug}
                      type="button"
                      onClick={() => setUsername(sug)}
                      className="rounded-full border border-coral/35 bg-[var(--signal-coral)]/10 px-2.5 py-0.5 text-[11px] font-bold text-coral hover:bg-[var(--signal-coral)]/20 transition-colors cursor-pointer"
                    >
                      @{sug}
                    </button>
                  ))}
                </div>
              )}
            </div>
          )}

          {/* Age Eligibility Declaration (13-17 Safe Mode vs 18+) */}
          <div className="space-y-1.5">
            <label className="text-xs font-bold text-ink-secondary">
              {t("ageDeclarationTitle", "Age Eligibility")} *
            </label>
            <div className="grid grid-cols-2 gap-2">
              <button
                type="button"
                onClick={() => setAgeTier(13)}
                className={`rounded-[12px] border px-3 py-2.5 text-left transition-all cursor-pointer ${
                  ageTier === 13
                    ? "border-coral bg-[var(--signal-coral)]/12 text-coral"
                    : "border-border-subtle bg-elevated text-ink-secondary hover:text-ink-primary"
                }`}
              >
                <div className="text-xs font-extrabold">13–17</div>
                <div className="text-[10.5px] opacity-80 leading-snug mt-0.5">
                  {t("minorFollowListProtectedTitle", "Safe Mode")}
                </div>
              </button>
              <button
                type="button"
                onClick={() => setAgeTier(18)}
                className={`rounded-[12px] border px-3 py-2.5 text-left transition-all cursor-pointer ${
                  ageTier === 18
                    ? "border-coral bg-[var(--signal-coral)]/12 text-coral"
                    : "border-border-subtle bg-elevated text-ink-secondary hover:text-ink-primary"
                }`}
              >
                <div className="text-xs font-extrabold">18+</div>
                <div className="text-[10.5px] opacity-80 leading-snug mt-0.5">
                  {t("adultContentLabel", "Full Access")}
                </div>
              </button>
            </div>
          </div>

          {/* Birth Date (Optional — Apple 5.1.1(v) compliant) */}
          <div className="space-y-1.5">
            <div className="flex items-center justify-between">
              <label className="text-xs font-bold text-ink-secondary">
                {t("birthDateLabel", "Birth Date")} ({t("optional", "Optional")})
              </label>
              {calculatedAge !== null && (
                <span
                  className={`folio-mono text-[10px] font-bold px-2 py-0.5 rounded-full ${
                    calculatedAge >= 13
                      ? "bg-[var(--status-success)]/12 text-[var(--status-success)]"
                      : "bg-[var(--status-danger)]/12 text-[var(--status-danger)]"
                  }`}
                >
                  {calculatedAge}
                </span>
              )}
            </div>
            <div className="relative">
              <Calendar className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted pointer-events-none" />
              <input
                type="date"
                value={birthDate}
                min="1900-01-01"
                max={maxBirthDate}
                onChange={(e) => setBirthDate(e.target.value)}
                className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-3.5 py-2.5 text-sm text-ink-primary focus:border-coral focus:outline-none"
              />
            </div>
          </div>

          {/* Gender Selector Pills (Optional) */}
          <div className="space-y-1.5">
            <label className="text-xs font-bold text-ink-secondary">
              {t("gender", "Gender")} ({t("optional", "Optional")})
            </label>
            <div className="grid grid-cols-3 gap-2">
              {genderOptions.map((opt) => {
                const active = gender === opt.value;
                return (
                  <button
                    key={opt.value}
                    type="button"
                    onClick={() => setGender(opt.value)}
                    className={`rounded-[11px] border px-2.5 py-2.5 text-xs font-bold transition-all cursor-pointer truncate ${
                      active
                        ? "border-coral bg-[var(--signal-coral)]/12 text-coral"
                        : "border-border-subtle bg-elevated text-ink-secondary hover:text-ink-primary"
                    }`}
                  >
                    {opt.label}
                  </button>
                );
              })}
            </div>
          </div>

          {/* Optional Location */}
          <div className="space-y-1.5">
            <label className="text-xs font-bold text-ink-secondary">
              {t("step2LocationOptionalHint", "City, Country (Optional)")}
            </label>
            <div className="relative">
              <MapPin className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
              <input
                type="text"
                value={location}
                onChange={(e) => setLocation(e.target.value)}
                maxLength={60}
                placeholder={t(
                  "step2LocationOptionalHint",
                  "City, Country (Optional)"
                )}
                className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-3.5 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none"
              />
            </div>
          </div>

          {/* Optional Email Password Accordion for Google / Apple Users */}
          {canLinkPassword && (
            <div className="rounded-[16px] border border-border-subtle bg-elevated/60 overflow-hidden">
              <button
                type="button"
                onClick={() => setShowPasswordAccordion((v) => !v)}
                className="w-full flex items-center justify-between gap-3 px-4 py-3.5 text-left cursor-pointer hover:bg-elevated transition-colors"
              >
                <div className="flex items-center gap-2.5 min-w-0">
                  <div className="h-8 w-8 rounded-[10px] bg-[var(--petrol-teal)]/12 text-petrol flex items-center justify-center shrink-0">
                    <Lock className="h-4 w-4" />
                  </div>
                  <div className="min-w-0">
                    <div className="text-xs font-bold text-ink-primary truncate">
                      {t(
                        "step2OptionalPasswordTitle",
                        "Set an Email Password (Optional)"
                      )}
                    </div>
                    <div className="text-[11px] text-ink-muted truncate">
                      {t(
                        "step2OptionalPasswordDesc",
                        "Add a password if you also want to sign in with your email address later. You can skip this step."
                      )}
                    </div>
                  </div>
                </div>
                <ChevronDown
                  className={`h-4 w-4 text-ink-muted shrink-0 transition-transform ${
                    showPasswordAccordion ? "rotate-180" : ""
                  }`}
                />
              </button>

              {showPasswordAccordion && (
                <div className="px-4 pb-4 pt-1 space-y-3 border-t border-border-subtle">
                  <div className="space-y-1.5">
                    <label className="text-xs font-bold text-ink-secondary">
                      {t("password", "Password")}
                    </label>
                    <div className="relative">
                      <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
                      <input
                        type={showPassword ? "text" : "password"}
                        value={password}
                        onChange={(e) => setPassword(e.target.value)}
                        autoComplete="new-password"
                        placeholder="••••••••"
                        className="w-full rounded-[12px] border border-border-subtle bg-card pl-10 pr-10 py-2.5 text-sm text-ink-primary focus:border-coral focus:outline-none"
                      />
                      <button
                        type="button"
                        onClick={() => setShowPassword((v) => !v)}
                        className="absolute right-3 top-1/2 -translate-y-1/2 text-ink-muted hover:text-ink-primary cursor-pointer"
                      >
                        {showPassword ? (
                          <EyeOff className="h-4 w-4" />
                        ) : (
                          <Eye className="h-4 w-4" />
                        )}
                      </button>
                    </div>
                    {password.length > 0 && (
                      <div className="space-y-1">
                        <div className="grid grid-cols-4 gap-1">
                          {[1, 2, 3, 4].map((s) => (
                            <div
                              key={s}
                              className={`h-1.5 rounded-full ${
                                passwordStrength >= s
                                  ? strengthColors[passwordStrength]
                                  : "bg-border-subtle"
                              }`}
                            />
                          ))}
                        </div>
                        <span className="text-[11px] font-semibold text-ink-muted">
                          {strengthLabels[passwordStrength]}
                        </span>
                      </div>
                    )}
                  </div>

                  <div className="space-y-1.5">
                    <label className="text-xs font-bold text-ink-secondary">
                      {t("authConfirmPasswordLabel", "Confirm Password")}
                    </label>
                    <div className="relative">
                      <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
                      <input
                        type={showConfirmPassword ? "text" : "password"}
                        value={confirmPassword}
                        onChange={(e) => setConfirmPassword(e.target.value)}
                        autoComplete="new-password"
                        placeholder="••••••••"
                        className="w-full rounded-[12px] border border-border-subtle bg-card pl-10 pr-10 py-2.5 text-sm text-ink-primary focus:border-coral focus:outline-none"
                      />
                      <button
                        type="button"
                        onClick={() => setShowConfirmPassword((v) => !v)}
                        className="absolute right-3 top-1/2 -translate-y-1/2 text-ink-muted hover:text-ink-primary cursor-pointer"
                      >
                        {showConfirmPassword ? (
                          <EyeOff className="h-4 w-4" />
                        ) : (
                          <Eye className="h-4 w-4" />
                        )}
                      </button>
                    </div>
                  </div>
                </div>
              )}
            </div>
          )}

          {/* Optional Founding Author (First 100) Application Toggle Card */}
          {foundingQuota &&
            foundingQuota.isOpen &&
            foundingQuota.remainingSlots > 0 &&
            !foundingQuota.isFoundingAuthor &&
            foundingQuota.foundingAuthorStatus !== "pending" && (
              <div className="rounded-[18px] border border-[#F59E0B]/45 bg-gradient-to-br from-[#0E1017]/[0.03] via-amber-500/[0.06] to-[#F97316]/[0.05] dark:from-[#1B160C] dark:to-[#131520] overflow-hidden">
                <label className="flex items-start gap-3 px-4 py-3.5 cursor-pointer select-none">
                  <input
                    type="checkbox"
                    checked={applyFoundingAuthor}
                    onChange={(e) => setApplyFoundingAuthor(e.target.checked)}
                    className="mt-1 h-4 w-4 accent-[#F59E0B] cursor-pointer shrink-0"
                  />
                  <div className="min-w-0 flex-1 space-y-1">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="inline-flex items-center gap-1.5 text-xs sm:text-sm font-extrabold text-ink-primary">
                        <Award className="h-4 w-4 text-[#F59E0B] shrink-0" />
                        <span>
                          {t(
                            "foundingAuthorStepToggleTitle",
                            "Apply to Become a Founding Author (First 100)"
                          )}
                        </span>
                      </span>
                      <span className="folio-mono text-[10px] font-bold rounded-full border border-[#F59E0B]/45 bg-[#0E1017] text-[#FCD34D] px-2 py-0.5">
                        {t("foundingAuthorSlotsLeft", "{remaining} of {max} slots left", {
                          remaining: foundingQuota.remainingSlots,
                          max: foundingQuota.maxSlots,
                        })}
                      </span>
                    </div>
                    <p className="text-[11px] text-ink-secondary leading-snug">
                      {t(
                        "foundingAuthorStepToggleSub",
                        "0% platform commission after store/taxes, ad-free experience & verified Founding Author badge."
                      )}
                    </p>
                  </div>
                </label>

                {applyFoundingAuthor && (
                  <div className="px-4 pb-4 pt-2 space-y-3.5 border-t border-[#F59E0B]/25">
                    <div className="space-y-1">
                      <label className="text-xs font-bold text-ink-secondary">
                        {t(
                          "foundingAuthorFieldBooksLabel",
                          "Previously Written Book(s) / Stories *"
                        )}
                      </label>
                      <textarea
                        rows={2}
                        maxLength={2000}
                        value={faBooks}
                        onChange={(e) => setFaBooks(e.target.value)}
                        placeholder={t(
                          "foundingAuthorFieldBooksHint",
                          "List titles of your published or ongoing books/novels..."
                        )}
                        className="w-full rounded-[12px] border border-border-subtle bg-card px-3 py-2 text-xs sm:text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F59E0B] focus:outline-none"
                      />
                    </div>

                    <div className="space-y-1">
                      <label className="text-xs font-bold text-ink-secondary">
                        {t("foundingAuthorFieldSocialsLabel", "Social Media Accounts *")}
                      </label>
                      <textarea
                        rows={2}
                        maxLength={1500}
                        value={faSocials}
                        onChange={(e) => setFaSocials(e.target.value)}
                        placeholder={t(
                          "foundingAuthorFieldSocialsHint",
                          "Instagram, X, TikTok, YouTube or website links (one per line or comma-separated)"
                        )}
                        className="w-full rounded-[12px] border border-border-subtle bg-card px-3 py-2 text-xs sm:text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F59E0B] focus:outline-none"
                      />
                    </div>

                    <div className="space-y-1.5">
                      <label className="text-xs font-bold text-ink-secondary">
                        {t(
                          "foundingAuthorFieldPlatformsLabel",
                          "Platforms Where Your Books Are Published *"
                        )}
                      </label>
                      <div className="flex flex-wrap gap-1.5">
                        {FOUNDING_AUTHOR_PLATFORMS.map((plat) => {
                          const active = faPlatforms.includes(plat);
                          return (
                            <button
                              key={plat}
                              type="button"
                              onClick={() =>
                                setFaPlatforms((prev) =>
                                  prev.includes(plat)
                                    ? prev.filter((p) => p !== plat)
                                    : [...prev, plat]
                                )
                              }
                              className={`rounded-full border px-2.5 py-1 text-[11px] font-bold transition-colors cursor-pointer ${
                                active
                                  ? "border-[#F59E0B] bg-[#0E1017] text-[#FCD34D]"
                                  : "border-border-subtle bg-card text-ink-secondary hover:border-[#F59E0B]/50"
                              }`}
                            >
                              {plat}
                            </button>
                          );
                        })}
                      </div>
                      <input
                        type="text"
                        maxLength={200}
                        value={faOtherPlatform}
                        onChange={(e) => setFaOtherPlatform(e.target.value)}
                        placeholder={t(
                          "foundingAuthorFieldPlatformsOtherHint",
                          "Other platform or publisher name (optional)"
                        )}
                        className="w-full rounded-[12px] border border-border-subtle bg-card px-3 py-2 text-xs sm:text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F59E0B] focus:outline-none"
                      />
                    </div>

                    <div className="space-y-1">
                      <label className="text-xs font-bold text-ink-secondary">
                        {t(
                          "foundingAuthorFieldPrintUrlLabel",
                          "Printed Book Sales Link (if published in print)"
                        )}
                      </label>
                      <input
                        type="url"
                        maxLength={500}
                        value={faPrintUrl}
                        onChange={(e) => setFaPrintUrl(e.target.value)}
                        placeholder={t(
                          "foundingAuthorFieldPrintUrlHint",
                          "https://... (Amazon, Kitapyurdu, D&R, Barnes & Noble, etc.)"
                        )}
                        className="w-full rounded-[12px] border border-border-subtle bg-card px-3 py-2 text-xs sm:text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F59E0B] focus:outline-none"
                      />
                    </div>

                    <div className="space-y-1">
                      <label className="text-xs font-bold text-ink-secondary">
                        {t("foundingAuthorFieldNoteLabel", "Short Author Bio / Note (Optional)")}
                      </label>
                      <textarea
                        rows={2}
                        maxLength={1000}
                        value={faNote}
                        onChange={(e) => setFaNote(e.target.value)}
                        placeholder={t(
                          "foundingAuthorFieldNoteHint",
                          "Tell the editorial team briefly about your writing journey..."
                        )}
                        className="w-full rounded-[12px] border border-border-subtle bg-card px-3 py-2 text-xs sm:text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F59E0B] focus:outline-none"
                      />
                    </div>
                  </div>
                )}
              </div>
            )}

          <button
            type="submit"
            disabled={
              saving ||
              usernameStatus === "taken" ||
              usernameStatus === "reserved" ||
              usernameStatus === "checking"
            }
            className="w-full folio-btn folio-btn-coral !py-3.5 !text-sm !rounded-[13px] cursor-pointer disabled:opacity-60"
          >
            {saving ? (
              <>
                <Loader2 className="h-4 w-4 animate-spin" />
                <span>{t("saving", "Saving...")}</span>
              </>
            ) : (
              <>
                <span>
                  {t("step2FinishBtn", "Start Exploring Codex")}
                </span>
                <ArrowRight className="h-4 w-4" />
              </>
            )}
          </button>

          <div className="flex justify-center pt-1">
            <AppVersionBadge />
          </div>
        </form>
      </div>
    </div>
  );
}
