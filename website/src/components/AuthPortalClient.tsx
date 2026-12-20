"use client";

import React, { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import {
  createUserWithEmailAndPassword,
  deleteUser,
  sendEmailVerification,
  sendPasswordResetEmail,
  signInWithEmailAndPassword,
  updateProfile,
} from "firebase/auth";
import {
  AlertCircle,
  ArrowRight,
  AtSign,
  BookOpen,
  Calendar,
  Check,
  CheckCircle2,
  Eye,
  EyeOff,
  Headphones,
  Loader2,
  Lock,
  Mail,
  Quote,
  Sparkles,
  User as UserIcon,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { AppVersionBadge } from "@/components/AppVersionBadge";
import { SafeImg } from "@/components/SafeImg";
import { auth } from "@/lib/firebase-client";
import {
  calculateAgeFromBirthDate,
  computePasswordStrength,
  formatFirebaseAuthError,
  getMaxBirthDateIsoFor13Plus,
  isAgeAtLeast13,
} from "@/lib/auth-helpers";
import {
  checkUsernameAvailability,
  normalizeCanonicalUsernameSlug,
  validateUsernameFormat,
} from "@/lib/username-service";

interface AuthPortalClientProps {
  initialMode?: "login" | "register";
}

function GoogleIcon() {
  return (
    <svg className="h-4 w-4 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
      <path
        fill="#4285F4"
        d="M23.49 12.27c0-.79-.07-1.54-.19-2.27H12v4.51h6.47a5.54 5.54 0 0 1-2.4 3.63v3h3.88c2.27-2.09 3.54-5.18 3.54-8.87Z"
      />
      <path
        fill="#34A853"
        d="M12 24c3.24 0 5.95-1.08 7.93-2.91l-3.88-3c-1.08.72-2.46 1.15-4.05 1.15-3.12 0-5.76-2.11-6.7-4.95H1.3v3.09A12 12 0 0 0 12 24Z"
      />
      <path
        fill="#FBBC05"
        d="M5.3 14.29A7.22 7.22 0 0 1 4.92 12c0-.8.14-1.57.38-2.29V6.62H1.3A12 12 0 0 0 0 12c0 1.94.46 3.77 1.3 5.38l4-3.09Z"
      />
      <path
        fill="#EA4335"
        d="M12 4.76c1.76 0 3.34.61 4.59 1.8l3.44-3.44C17.95 1.19 15.24 0 12 0 7.31 0 3.26 2.69 1.3 6.62l4 3.09c.94-2.84 3.58-4.95 6.7-4.95Z"
      />
    </svg>
  );
}

function AppleIcon() {
  return (
    <svg className="h-4 w-4 shrink-0 fill-current" viewBox="0 0 24 24" aria-hidden="true">
      <path d="M16.365 1.43c0 1.14-.493 2.27-1.177 3.08-.744.9-1.99 1.57-2.987 1.57-.12 0-.23-.02-.3-.03-.01-.06-.04-.22-.04-.39 0-1.15.572-2.27 1.206-2.98.804-.94 2.142-1.64 3.248-1.68.03.13.05.28.05.43Zm4.565 15.71c-.03.07-.463 1.58-1.518 3.12-.945 1.34-1.94 2.71-3.43 2.71-1.517 0-1.9-.88-3.63-.88-1.698 0-2.302.91-3.67.91-1.377 0-2.332-1.26-3.428-2.8-1.287-1.82-2.323-4.63-2.323-7.28 0-4.28 2.797-6.55 5.552-6.55 1.448 0 2.675.95 3.6.95.865 0 2.222-1.01 3.902-1.01.613 0 2.886.06 4.374 2.19-.13.09-2.383 1.37-2.383 4.19 0 3.26 2.854 4.42 2.955 4.45Z" />
    </svg>
  );
}

export function AuthPortalClient({ initialMode = "login" }: AuthPortalClientProps) {
  const router = useRouter();
  const searchParams = useSearchParams();
  const rawNext = searchParams.get("next") || "/";
  const safeNextPath =
    rawNext.startsWith("/") && !rawNext.startsWith("//") ? rawNext : "/";
  const queryMode = searchParams.get("mode");

  const {
    signInWithGoogle,
    signInWithApple,
    ensureUserProfile,
    authRedirectError,
    authRedirectProvider,
    clearRedirectError,
  } = useAuth();
  const { t, locale } = useI18n();

  const [mode, setMode] = useState<"login" | "register">(
    queryMode === "register" ? "register" : initialMode
  );
  const [name, setName] = useState("");
  const [username, setUsername] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [birthDate, setBirthDate] = useState("");
  const [gender, setGender] = useState("Belirtmek İstemiyorum");
  const [ageTier, setAgeTier] = useState<13 | 18 | null>(null);
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);
  const [busy, setBusy] = useState(false);
  const [socialBusy, setSocialBusy] = useState<"google" | "apple" | null>(null);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);
  const [infoMsg, setInfoMsg] = useState<string | null>(null);

  // Live username availability state
  const [usernameStatus, setUsernameStatus] = useState<
    "idle" | "checking" | "available" | "taken" | "reserved" | "invalid"
  >("idle");
  const [usernameSuggestions, setUsernameSuggestions] = useState<string[]>([]);
  const usernameCheckReqId = useRef(0);

  // Forgot password modal state (errors kept INSIDE modal)
  const [forgotOpen, setForgotOpen] = useState(false);
  const [forgotEmail, setForgotEmail] = useState("");
  const [forgotBusy, setForgotBusy] = useState(false);
  const [forgotError, setForgotError] = useState<string | null>(null);
  const [forgotSuccess, setForgotSuccess] = useState<string | null>(null);

  const maxBirthDate = useMemo(() => getMaxBirthDateIsoFor13Plus(), []);
  const passwordStrength = useMemo(
    () => computePasswordStrength(password),
    [password]
  );

  // Live debounced username availability check in Register mode
  useEffect(() => {
    if (mode !== "register") return;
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
      const res = await checkUsernameAvailability(raw);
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
  }, [username, mode]);

  // Close forgot modal on Escape key
  useEffect(() => {
    if (!forgotOpen) return;
    const onKeyDown = (ev: KeyboardEvent) => {
      if (ev.key === "Escape") setForgotOpen(false);
    };
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [forgotOpen]);

  const currentHost =
    typeof window !== "undefined" ? window.location.hostname : "codexstories.com";

  const redirectErrText = authRedirectError
    ? formatFirebaseAuthError(
        authRedirectError,
        authRedirectProvider,
        currentHost,
        t
      )
    : null;
  const activeError = errorMsg || redirectErrText;

  const isLoadingAny = busy || socialBusy !== null;

  const navigateAfterAuth = () => {
    router.push(safeNextPath);
  };

  const handleEmailSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (isLoadingAny) return;
    setErrorMsg(null);
    setInfoMsg(null);
    clearRedirectError();

    const cleanEmail = email.trim();
    if (!cleanEmail || !cleanEmail.includes("@")) {
      setErrorMsg(t("invalidEmail", "You entered an invalid email address."));
      return;
    }
    if (password.length < 6) {
      setErrorMsg(t("passwordLengthError", "Password must be at least 6 characters."));
      return;
    }

    if (mode === "register") {
      if (name.trim().length < 2) {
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
      if (password !== confirmPassword) {
        setErrorMsg(t("passwordsDoNotMatch", "Passwords do not match."));
        return;
      }
      if (ageTier === null) {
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
    }

    setBusy(true);
    try {
      auth.languageCode = locale || "tr";
      if (mode === "login") {
        const cred = await signInWithEmailAndPassword(auth, cleanEmail, password);
        if (cred.user) {
          await ensureUserProfile(cred.user);
        }
        navigateAfterAuth();
      } else {
        // Double-check username availability BEFORE creating Firebase Auth account
        const avail = await checkUsernameAvailability(username);
        if (!avail.available) {
          setUsernameStatus(avail.reason === "reserved" ? "reserved" : "taken");
          setUsernameSuggestions(avail.suggestions || []);
          setErrorMsg(
            avail.reason === "reserved"
              ? t("usernameReserved", "This username is reserved and cannot be used.")
              : t("usernameTaken", "This username is already taken.")
          );
          return;
        }

        const cred = await createUserWithEmailAndPassword(
          auth,
          cleanEmail,
          password
        );
        const cleanName = name.trim();
        const slug = normalizeCanonicalUsernameSlug(username);

        try {
          if (cleanName) {
            await updateProfile(cred.user, { displayName: cleanName });
          }
          const effectiveAgeMin: 13 | 18 =
            calculatedAge !== null && calculatedAge < 18
              ? 13
              : (ageTier ?? 13);
          await ensureUserProfile(cred.user, {
            name: cleanName,
            username: `@${slug}`,
            gender: gender && gender !== "Belirtmek İstemiyorum" ? gender : undefined,
            birthDate: birthDate || undefined,
            ageDeclarationMinimum: effectiveAgeMin,
            markSetupDone: true,
          });
        } catch (profileErr) {
          // Roll back orphaned Auth user if atomic username claim raced & failed
          await deleteUser(cred.user).catch(() => {});
          if (
            profileErr instanceof Error &&
            profileErr.message === "username-taken"
          ) {
            setUsernameStatus("taken");
            setErrorMsg(t("usernameTaken", "This username is already taken."));
            return;
          }
          if (
            profileErr instanceof Error &&
            profileErr.message === "username-reserved"
          ) {
            setUsernameStatus("reserved");
            setErrorMsg(
              t("usernameReserved", "This username is reserved and cannot be used.")
            );
            return;
          }
          throw profileErr;
        }

        try {
          await sendEmailVerification(cred.user);
        } catch (verifyErr) {
          console.warn("[AuthPortal] Initial verification email warning:", verifyErr);
        }
        router.replace("/verify-email");
      }
    } catch (err: unknown) {
      setErrorMsg(formatFirebaseAuthError(err, "email", currentHost, t));
    } finally {
      setBusy(false);
    }
  };

  const handleGoogle = async () => {
    if (isLoadingAny) return;
    setErrorMsg(null);
    setInfoMsg(null);
    clearRedirectError();
    setSocialBusy("google");
    try {
      const outcome = await signInWithGoogle();
      if (outcome === "signed-in") {
        // AuthGateGuard routes brand-new OAuth users directly to /complete-profile
        navigateAfterAuth();
      }
    } catch (err: unknown) {
      const msg = formatFirebaseAuthError(err, "google", currentHost, t);
      if (msg) setErrorMsg(msg);
    } finally {
      setSocialBusy(null);
    }
  };

  const handleApple = async () => {
    if (isLoadingAny) return;
    setErrorMsg(null);
    setInfoMsg(null);
    clearRedirectError();
    setSocialBusy("apple");
    try {
      const outcome = await signInWithApple();
      if (outcome === "signed-in") {
        navigateAfterAuth();
      }
    } catch (err: unknown) {
      const msg = formatFirebaseAuthError(err, "apple", currentHost, t);
      if (msg) setErrorMsg(msg);
    } finally {
      setSocialBusy(null);
    }
  };

  const handleResetPassword = async (e: React.FormEvent) => {
    e.preventDefault();
    const target = forgotEmail.trim();
    setForgotError(null);
    setForgotSuccess(null);
    if (!target || !target.includes("@")) {
      setForgotError(t("invalidEmail", "You entered an invalid email address."));
      return;
    }
    setForgotBusy(true);
    try {
      auth.languageCode = locale || "tr";
      await sendPasswordResetEmail(auth, target);
      setForgotSuccess(
        t(
          "authResetPasswordSent",
          "Password reset link sent to your email address."
        )
      );
    } catch (err: unknown) {
      setForgotError(formatFirebaseAuthError(err, "email", currentHost, t));
    } finally {
      setForgotBusy(false);
    }
  };

  const calculatedAge = calculateAgeFromBirthDate(birthDate);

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

  const genderOptions = [
    { value: "Erkek", label: t("male", "Male") },
    { value: "Kadın", label: t("female", "Female") },
    {
      value: "Belirtmek İstemiyorum",
      label: t("preferNotToSay", "Prefer Not to Say"),
    },
  ];

  return (
    <div className="mx-auto max-w-[1160px] px-4 py-6 sm:py-10">
      <div className="grid grid-cols-1 lg:grid-cols-12 rounded-[28px] overflow-hidden border border-border-subtle bg-card shadow-[0_24px_70px_-24px_rgba(18,16,14,0.18)]">
        {/* LEFT SHOWCASE PANEL — Atmospheric Editorial Sanctuary */}
        <div className="relative lg:col-span-5 bg-[#121110] text-[#FBF9F5] p-7 sm:p-10 flex flex-col justify-between overflow-hidden">
          {/* Ambient radial lighting */}
          <div className="pointer-events-none absolute -top-24 -right-24 h-72 w-72 rounded-full bg-[var(--signal-coral)]/25 blur-3xl" />
          <div className="pointer-events-none absolute -bottom-28 -left-24 h-72 w-72 rounded-full bg-[var(--petrol-teal)]/25 blur-3xl" />

          <div className="relative z-10 space-y-6">
            <Link prefetch={false} href="/" className="inline-flex items-center gap-3 group">
              <div className="h-11 w-11 rounded-[14px] bg-white/10 border border-white/15 backdrop-blur-sm flex items-center justify-center group-hover:border-[var(--signal-coral)]/60 transition-colors">
                <SafeImg
                  src="/logo.png"
                  alt="Codex"
                  className="h-7 w-7 object-contain"
                />
              </div>
              <div>
                <div className="folio-display text-xl font-extrabold tracking-tight text-white">
                  CODEX
                </div>
                <div className="folio-mono text-[9.5px] uppercase tracking-[0.2em] text-[#FF7A4D]">
                  {t("authEditorialBadge", "CODEX LITERARY STUDIO")}
                </div>
              </div>
            </Link>

            <div className="space-y-2.5 pt-2">
              <h1 className="folio-display text-2xl sm:text-3xl font-extrabold leading-tight text-white">
                {mode === "login"
                  ? t("authWelcomeBackTitle", "Welcome back to Codex")
                  : t("authCreateAccountTitle", "Begin your Codex story")}
              </h1>
              <p className="text-sm text-white/70 leading-relaxed">
                {mode === "login"
                  ? t(
                      "authWelcomeBackSub",
                      "Sign in to continue reading, writing, and exploring worlds."
                    )
                  : t(
                      "authCreateAccountSub",
                      "Create a free account to publish stories, follow authors, and build your library."
                    )}
              </p>
            </div>

            {/* Curated Editorial Quote Card */}
            <div className="hidden lg:block rounded-[20px] border border-white/12 bg-white/[0.05] backdrop-blur-md p-5 space-y-3">
              <div className="flex items-center gap-2 text-[#FF7A4D]">
                <Quote className="h-4 w-4" />
                <span className="folio-mono text-[10px] font-bold uppercase tracking-widest">
                  CODEX
                </span>
              </div>
              <p className="folio-display text-[15px] italic leading-relaxed text-white/90">
                “{t(
                  "authShowcaseQuote",
                  "Every unforgettable universe begins with a single sentence."
                )}”
              </p>
              <div className="flex flex-wrap gap-2 pt-1">
                <span className="inline-flex items-center gap-1.5 rounded-full bg-white/8 border border-white/10 px-2.5 py-1 text-[11px] text-white/80">
                  <BookOpen className="h-3 w-3 text-[#FF7A4D]" />
                  {t("studioFormatTextStories", "Written Stories")}
                </span>
                <span className="inline-flex items-center gap-1.5 rounded-full bg-white/8 border border-white/10 px-2.5 py-1 text-[11px] text-white/80">
                  <Sparkles className="h-3 w-3 text-teal-300" />
                  {t("studioFormatInteractiveStories", "Interactive Stories")}
                </span>
                <span className="inline-flex items-center gap-1.5 rounded-full bg-white/8 border border-white/10 px-2.5 py-1 text-[11px] text-white/80">
                  <Headphones className="h-3 w-3 text-amber-300" />
                  {t("studioFormatAudioStories", "Audio Stories")}
                </span>
              </div>
            </div>
          </div>

          <div className="relative z-10 hidden lg:flex items-center justify-between pt-8 border-t border-white/10 mt-8">
            <div className="space-y-0.5">
              <div className="folio-mono text-[11px] font-bold tracking-wider text-[#FF8C66]">
                codexstories.com
              </div>
              <div className="text-[11px] text-white/55">
                {t(
                  "authShowcaseStats",
                  "60 languages · Written, Interactive & Audio Stories"
                )}
              </div>
            </div>
            <AppVersionBadge className="!text-white/45 hover:!text-white/80" />
          </div>
        </div>

        {/* RIGHT FORM PANEL */}
        <div className="lg:col-span-7 p-6 sm:p-10 flex flex-col justify-center">
          {/* Segmented Mode Switcher */}
          <div className="grid grid-cols-2 rounded-[14px] border border-border-subtle bg-elevated p-1 mb-6">
            <button
              type="button"
              onClick={() => {
                setMode("login");
                setErrorMsg(null);
                setInfoMsg(null);
              }}
              className={`py-2.5 rounded-[10px] text-xs font-extrabold uppercase tracking-wider transition-all cursor-pointer ${
                mode === "login"
                  ? "bg-card text-ink-primary shadow-sm border border-border-subtle"
                  : "text-ink-muted hover:text-ink-primary"
              }`}
            >
              {t("login", "Sign In")}
            </button>
            <button
              type="button"
              onClick={() => {
                setMode("register");
                setErrorMsg(null);
                setInfoMsg(null);
              }}
              className={`py-2.5 rounded-[10px] text-xs font-extrabold uppercase tracking-wider transition-all cursor-pointer ${
                mode === "register"
                  ? "bg-card text-ink-primary shadow-sm border border-border-subtle"
                  : "text-ink-muted hover:text-ink-primary"
              }`}
            >
              {t("signup", "Create Account")}
            </button>
          </div>

          {/* Alerts */}
          {activeError && (
            <div className="mb-4 flex items-start gap-2.5 rounded-[14px] border border-[var(--status-danger)]/35 bg-[var(--status-danger)]/10 px-4 py-3 text-xs font-medium text-[var(--status-danger)]">
              <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
              <span className="leading-relaxed">{activeError}</span>
            </div>
          )}

          {infoMsg && (
            <div className="mb-4 flex items-start gap-2.5 rounded-[14px] border border-[var(--status-success)]/35 bg-[var(--status-success)]/10 px-4 py-3 text-xs font-medium text-[var(--status-success)]">
              <CheckCircle2 className="h-4 w-4 shrink-0 mt-0.5" />
              <span className="leading-relaxed">{infoMsg}</span>
            </div>
          )}

          {/* Social OAuth Buttons (Google + Apple Sign-In always available on Web) */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5 mb-5">
            <button
              type="button"
              onClick={handleGoogle}
              disabled={isLoadingAny}
              className="flex items-center justify-center gap-2.5 rounded-[13px] border border-border-subtle bg-canvas hover:bg-elevated hover:border-coral/45 px-4 py-3 text-xs font-bold text-ink-primary transition-all cursor-pointer disabled:opacity-60"
            >
              {socialBusy === "google" ? (
                <Loader2 className="h-4 w-4 animate-spin text-coral" />
              ) : (
                <GoogleIcon />
              )}
              <span>{t("authContinueWithGoogle", "Continue with Google")}</span>
            </button>

            <button
              type="button"
              onClick={handleApple}
              disabled={isLoadingAny}
              className="flex items-center justify-center gap-2.5 rounded-[13px] border border-border-subtle bg-[var(--contrast-block)] text-[var(--contrast-ink)] hover:opacity-92 px-4 py-3 text-xs font-bold transition-all cursor-pointer disabled:opacity-60"
            >
              {socialBusy === "apple" ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <AppleIcon />
              )}
              <span>{t("authContinueWithApple", "Continue with Apple")}</span>
            </button>
          </div>

          {/* Divider */}
          <div className="relative flex items-center justify-center my-4">
            <div className="w-full border-t border-border-subtle" />
            <span className="bg-card px-3 text-[11px] font-medium text-ink-muted whitespace-nowrap">
              {t("authOrContinueWithEmail", "or continue with email")}
            </span>
            <div className="w-full border-t border-border-subtle" />
          </div>

          {/* Email Form */}
          <form onSubmit={handleEmailSubmit} className="space-y-4">
            {mode === "register" && (
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                {/* Full Name */}
                <div className="space-y-1.5">
                  <label className="text-xs font-bold text-ink-secondary">
                    {t("fullName", "Full Name")}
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
                      className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-3.5 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none transition-colors"
                    />
                  </div>
                </div>

                {/* Unique Username with Live Availability */}
                <div className="space-y-1.5">
                  <label className="text-xs font-bold text-ink-secondary">
                    {t("usernameLabel", "Username")}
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
                      className={`w-full rounded-[12px] border bg-elevated pl-10 pr-9 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:outline-none transition-colors ${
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
            )}

            {/* Live Username Status & Suggestions */}
            {mode === "register" && username.trim().length > 0 && (
              <div className="-mt-1.5 space-y-1.5">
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

            {/* Email */}
            <div className="space-y-1.5">
              <label className="text-xs font-bold text-ink-secondary">
                {t("email", "Email")}
              </label>
              <div className="relative">
                <Mail className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
                <input
                  type="email"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                  autoComplete="email"
                  placeholder="name@example.com"
                  className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-3.5 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none transition-colors"
                />
              </div>
            </div>

            {/* Password */}
            <div className="space-y-1.5">
              <div className="flex items-center justify-between">
                <label className="text-xs font-bold text-ink-secondary">
                  {t("password", "Password")}
                </label>
                {mode === "login" && (
                  <button
                    type="button"
                    onClick={() => {
                      setForgotEmail(email);
                      setForgotError(null);
                      setForgotSuccess(null);
                      setForgotOpen(true);
                    }}
                    className="text-[11px] font-bold text-coral hover:underline cursor-pointer"
                  >
                    {t("webForgotPasswordTitle", "Forgot Password?")}
                  </button>
                )}
              </div>
              <div className="relative">
                <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-ink-muted" />
                <input
                  type={showPassword ? "text" : "password"}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  required
                  minLength={6}
                  autoComplete={
                    mode === "login" ? "current-password" : "new-password"
                  }
                  placeholder="••••••••"
                  className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-10 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none transition-colors"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((v) => !v)}
                  aria-label="Toggle password visibility"
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-ink-muted hover:text-ink-primary cursor-pointer"
                >
                  {showPassword ? (
                    <EyeOff className="h-4 w-4" />
                  ) : (
                    <Eye className="h-4 w-4" />
                  )}
                </button>
              </div>

              {/* 4-tier password strength meter (Register only) */}
              {mode === "register" && password.length > 0 && (
                <div className="space-y-1 pt-0.5">
                  <div className="grid grid-cols-4 gap-1.5">
                    {[1, 2, 3, 4].map((step) => (
                      <div
                        key={step}
                        className={`h-1.5 rounded-full transition-colors ${
                          passwordStrength >= step
                            ? strengthColors[passwordStrength]
                            : "bg-border-subtle"
                        }`}
                      />
                    ))}
                  </div>
                  <div className="text-[11px] font-semibold text-ink-muted">
                    {strengthLabels[passwordStrength]}
                  </div>
                </div>
              )}
            </div>

            {mode === "register" && (
              <>
                {/* Confirm Password */}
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
                      required
                      minLength={6}
                      autoComplete="new-password"
                      placeholder="••••••••"
                      className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-10 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none transition-colors"
                    />
                    <button
                      type="button"
                      onClick={() => setShowConfirmPassword((v) => !v)}
                      aria-label="Toggle confirm password visibility"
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

                {/* Age Tier Declaration (Required: 13-17 Safe Mode vs 18+) */}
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

                {/* Optional Birth Date (Apple 5.1.1(v) compliant) */}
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
                      className="w-full rounded-[12px] border border-border-subtle bg-elevated pl-10 pr-3.5 py-2.5 text-sm text-ink-primary focus:border-coral focus:outline-none transition-colors"
                    />
                  </div>
                </div>

                {/* Optional Gender Selector Pills */}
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
                          className={`rounded-[11px] border px-2.5 py-2 text-xs font-bold transition-all cursor-pointer truncate ${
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
              </>
            )}

            <button
              type="submit"
              disabled={
                isLoadingAny ||
                (mode === "register" &&
                  (usernameStatus === "taken" ||
                    usernameStatus === "reserved" ||
                    usernameStatus === "checking"))
              }
              className="w-full folio-btn folio-btn-coral !py-3.5 !text-sm !rounded-[13px] cursor-pointer disabled:opacity-60"
            >
              {busy ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <>
                  <span>
                    {mode === "login"
                      ? t("login", "Sign In")
                      : t("signup", "Create Account")}
                  </span>
                  <ArrowRight className="h-4 w-4" />
                </>
              )}
            </button>

            <p className="text-[11px] text-center text-ink-muted leading-relaxed pt-1">
              {t(
                "authAgreeLegalNotice",
                "By continuing, you agree to our Terms of Service and Privacy Policy."
              )}{" "}
              <Link prefetch={false} href="/terms" className="text-ink-secondary underline hover:text-coral">
                {t("webTerms", "Terms")}
              </Link>{" "}
              ·{" "}
              <Link prefetch={false} href="/privacy" className="text-ink-secondary underline hover:text-coral">
                {t("webPrivacy", "Privacy")}
              </Link>
            </p>
          </form>

          {/* Mobile subtle version footer */}
          <div className="flex lg:hidden justify-center pt-5 mt-5 border-t border-border-subtle">
            <AppVersionBadge />
          </div>
        </div>
      </div>

      {/* Forgot Password Modal (errors stay INSIDE modal, closes on backdrop/ESC) */}
      {forgotOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/55 backdrop-blur-sm p-4"
          onClick={(e) => {
            if (e.target === e.currentTarget) setForgotOpen(false);
          }}
        >
          <div className="w-full max-w-md folio-card p-6 sm:p-7 space-y-4">
            <div className="flex items-center justify-between">
              <h2 className="folio-display text-lg font-extrabold text-ink-primary">
                {t("webForgotPasswordTitle", "Forgot Password?")}
              </h2>
              <button
                type="button"
                onClick={() => setForgotOpen(false)}
                aria-label={t("close", "Close")}
                className="h-8 w-8 rounded-full flex items-center justify-center text-ink-muted hover:bg-elevated hover:text-ink-primary cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary leading-relaxed">
              {t(
                "authResetPasswordDesc",
                "Enter your email address and we will send you a password reset link."
              )}
            </p>

            {forgotError && (
              <div className="flex items-start gap-2 rounded-[12px] border border-[var(--status-danger)]/35 bg-[var(--status-danger)]/10 px-3.5 py-2.5 text-xs font-medium text-[var(--status-danger)]">
                <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
                <span>{forgotError}</span>
              </div>
            )}

            {forgotSuccess && (
              <div className="flex items-start gap-2 rounded-[12px] border border-[var(--status-success)]/35 bg-[var(--status-success)]/10 px-3.5 py-2.5 text-xs font-medium text-[var(--status-success)]">
                <CheckCircle2 className="h-4 w-4 shrink-0 mt-0.5" />
                <span>{forgotSuccess}</span>
              </div>
            )}

            <form onSubmit={handleResetPassword} className="space-y-4">
              <input
                type="email"
                value={forgotEmail}
                onChange={(e) => setForgotEmail(e.target.value)}
                required
                placeholder="name@example.com"
                className="w-full rounded-[12px] border border-border-subtle bg-elevated px-4 py-2.5 text-sm text-ink-primary focus:border-coral focus:outline-none"
              />
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  onClick={() => setForgotOpen(false)}
                  className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
                >
                  {t("cancel", "Cancel")}
                </button>
                <button
                  type="submit"
                  disabled={forgotBusy}
                  className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs cursor-pointer disabled:opacity-60"
                >
                  {forgotBusy ? (
                    <Loader2 className="h-3.5 w-3.5 animate-spin" />
                  ) : (
                    t("authSendResetLink", "Send Reset Link")
                  )}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
