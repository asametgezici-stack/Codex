"use client";

import React, { useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import {
  createUserWithEmailAndPassword,
  sendEmailVerification,
  sendPasswordResetEmail,
  signInWithEmailAndPassword,
  updateProfile,
} from "firebase/auth";
import {
  ArrowRight,
  AtSign,
  Award,
  Calendar,
  CheckCircle2,
  Eye,
  EyeOff,
  Headphones,
  Lock,
  Mail,
  MessageSquare,
  Palette,
  Sparkles,
  User as UserIcon,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { auth } from "@/lib/firebase-client";
import {
  calculateAgeFromBirthDate,
  formatFirebaseAuthError,
  isAgeAtLeast13,
  normalizeUsernameSlug,
} from "@/lib/auth-helpers";

interface AuthPortalClientProps {
  initialMode?: "login" | "register";
}

export function AuthPortalClient({ initialMode = "login" }: AuthPortalClientProps) {
  const router = useRouter();
  const searchParams = useSearchParams();
  const nextPath = searchParams.get("next") || "/";
  const queryMode = searchParams.get("mode");
  const {
    signInWithGoogle,
    signInWithApple,
    ensureUserProfile,
    authRedirectError,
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
  const [gender, setGender] = useState("");
  const [birthDate, setBirthDate] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);

  const [forgotOpen, setForgotOpen] = useState(false);
  const [forgotEmail, setForgotEmail] = useState("");
  const [submitting, setSubmitting] = useState(false);
  const [statusMsg, setStatusMsg] = useState("");
  const [errorMsg, setErrorMsg] = useState("");

  const host = typeof window !== "undefined" ? window.location.hostname : "localhost";
  const calculatedAge = calculateAgeFromBirthDate(birthDate);

  const redirectErrorText = authRedirectError
    ? formatFirebaseAuthError(authRedirectError, "google", host, t)
    : "";

  const effectiveError = errorMsg || redirectErrorText;

  const navigateAfterAuth = () => {
    router.push(nextPath.startsWith("/") ? nextPath : "/");
    router.refresh();
  };

  const switchMode = (nextMode: "login" | "register") => {
    setMode(nextMode);
    setErrorMsg("");
    setStatusMsg("");
    clearRedirectError();
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (submitting) return;
    setErrorMsg("");
    setStatusMsg("");
    clearRedirectError();

    if (mode === "register") {
      const cleanName = name.trim();
      const slug = normalizeUsernameSlug(username);
      if (cleanName.length < 2) {
        setErrorMsg(t("fillAllFields", "Lütfen tüm alanları doldurun."));
        return;
      }
      if (slug.length < 3 || username.includes(" ")) {
        setErrorMsg(
          t(
            "usernameError",
            "Kullanıcı adı en az 4 karakter olmalı ve boşluk içermemelidir."
          )
        );
        return;
      }
      if (password.length < 6) {
        setErrorMsg(t("passwordLengthError", "Şifre en az 6 karakter olmalı."));
        return;
      }
      if (password !== confirmPassword) {
        setErrorMsg(t("passwordsDoNotMatch", "Şifreler eşleşmiyor."));
        return;
      }
      if (!gender) {
        setErrorMsg(t("fillAllFields", "Lütfen cinsiyet seçin."));
        return;
      }
      if (!birthDate) {
        setErrorMsg(t("fillAllFields", "Lütfen doğum tarihinizi seçin."));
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

      setSubmitting(true);
      try {
        auth.languageCode = locale || "tr";
        const cred = await createUserWithEmailAndPassword(
          auth,
          email.trim(),
          password
        );
        await updateProfile(cred.user, { displayName: cleanName }).catch(() => {});
        await ensureUserProfile(cred.user, {
          name: cleanName,
          username: `@${slug}`,
          gender,
          birthDate: new Date(birthDate).toISOString(),
          bio: t("defaultBioWriter", "Merhaba, ben yeni bir yazarım!"),
          markSetupDone: true,
        });
        await sendEmailVerification(cred.user).catch(() => {});
        router.push("/verify-email");
      } catch (err: unknown) {
        setErrorMsg(formatFirebaseAuthError(err, "email", host, t));
      } finally {
        setSubmitting(false);
      }
      return;
    }

    // Login mode
    setSubmitting(true);
    try {
      const cred = await signInWithEmailAndPassword(
        auth,
        email.trim(),
        password
      );
      if (cred.user) {
        await ensureUserProfile(cred.user);
        if (!cred.user.emailVerified) {
          router.push("/verify-email");
          return;
        }
      }
      navigateAfterAuth();
    } catch (err: unknown) {
      setErrorMsg(formatFirebaseAuthError(err, "email", host, t));
    } finally {
      setSubmitting(false);
    }
  };

  const handleGoogle = async () => {
    setErrorMsg("");
    setStatusMsg("");
    clearRedirectError();
    setSubmitting(true);
    try {
      await signInWithGoogle();
      navigateAfterAuth();
    } catch (err: unknown) {
      setErrorMsg(formatFirebaseAuthError(err, "google", host, t));
    } finally {
      setSubmitting(false);
    }
  };

  const handleApple = async () => {
    setErrorMsg("");
    setStatusMsg("");
    clearRedirectError();
    setSubmitting(true);
    try {
      await signInWithApple();
      navigateAfterAuth();
    } catch (err: unknown) {
      setErrorMsg(formatFirebaseAuthError(err, "apple", host, t));
    } finally {
      setSubmitting(false);
    }
  };

  const handleResetPassword = async (e: React.FormEvent) => {
    e.preventDefault();
    const targetEmail = (forgotEmail || email).trim();
    if (!targetEmail || !targetEmail.includes("@")) {
      setErrorMsg(t("invalidEmail", "Geçerli bir e-posta adresi girin."));
      return;
    }
    setErrorMsg("");
    setSubmitting(true);
    try {
      auth.languageCode = locale || "tr";
      await sendPasswordResetEmail(auth, targetEmail);
      setStatusMsg(
        `Şifre sıfırlama bağlantısı ${targetEmail} adresine gönderildi. Gelen kutunuzu ve gereksiz (spam) klasörünü kontrol edin.`
      );
      setForgotOpen(false);
    } catch (err: unknown) {
      setErrorMsg(formatFirebaseAuthError(err, "email", host, t));
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8">
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-stretch">
        {/* Left Contrast Bento Showcase */}
        <section className="lg:col-span-5 rounded-[24px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-10 flex flex-col justify-between gap-8">
          <div className="space-y-6">
            <div className="flex items-center gap-3">
              <div className="h-12 w-12 rounded-[14px] bg-white/10 border border-white/15 flex items-center justify-center overflow-hidden">
                <SafeImg src="/logo.png" alt="Codex" loading="eager" className="h-8 w-8 object-contain" />
              </div>
              <div>
                <span className="folio-display text-2xl font-bold tracking-tight block">
                  CODEX
                </span>
                <span className="folio-mono text-[10px] opacity-70 uppercase">
                  60 DİL · WEB &amp; MOBİL SENKRON
                </span>
              </div>
            </div>

            <div className="space-y-3">
              <span className="inline-flex items-center gap-1.5 rounded-[6px] bg-[var(--signal-coral)] px-2.5 py-1 folio-mono text-[10px] font-bold text-white uppercase">
                <Sparkles className="h-3 w-3" />
                KINETIC FOLIO AUTH
              </span>
              <h2 className="folio-display text-2xl sm:text-3xl font-bold leading-tight">
                {t(
                  "edebiyatinVeHayalGucunun",
                  "Edebiyatın ve hayal gücünün sınırlarını keşfet."
                )}
              </h2>
              <p className="text-sm opacity-80 leading-relaxed">
                {t(
                  "binlerceOzgunHikayeOku",
                  "Binlerce özgün hikayeyi oku, kendi dünyanı yaz ve mobille birebir senkronize kütüphanenle devam et."
                )}
              </p>
            </div>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-1 gap-2.5 text-xs font-medium">
            <div className="flex items-center gap-2.5 rounded-[12px] border border-white/15 bg-white/5 px-3.5 py-2.5">
              <Headphones className="h-4 w-4 text-[var(--signal-coral)] shrink-0" />
              <span>{t("audioStory", "Sesli Hikayeler ve Anlatılar")}</span>
            </div>
            <div className="flex items-center gap-2.5 rounded-[12px] border border-white/15 bg-white/5 px-3.5 py-2.5">
              <Palette className="h-4 w-4 text-[var(--signal-coral)] shrink-0" />
              <span>Kişiselleştirilebilir Okuma Temaları</span>
            </div>
            <div className="flex items-center gap-2.5 rounded-[12px] border border-white/15 bg-white/5 px-3.5 py-2.5">
              <MessageSquare className="h-4 w-4 text-[var(--signal-coral)] shrink-0" />
              <span>{t("discussionTitle", "Topluluk Tartışmaları ve Kanallar")}</span>
            </div>
            <div className="flex items-center gap-2.5 rounded-[12px] border border-white/15 bg-white/5 px-3.5 py-2.5">
              <Award className="h-4 w-4 text-[var(--signal-coral)] shrink-0" />
              <span>{t("leaderboard", "Liderlik Tablosu & Okuma Hedefleri")}</span>
            </div>
          </div>
        </section>

        {/* Right Form Card */}
        <section className="lg:col-span-7 folio-bento p-6 sm:p-9 space-y-6">
          {/* Segmented Switch (Login / Register) */}
          <div className="grid grid-cols-2 gap-1 rounded-[14px] border border-border-subtle bg-elevated/60 p-1">
            <button
              type="button"
              onClick={() => switchMode("login")}
              className={`rounded-[10px] py-2.5 folio-mono text-xs font-bold tracking-wider uppercase transition-colors cursor-pointer ${
                mode === "login"
                  ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)]"
                  : "text-ink-muted hover:text-ink-primary"
              }`}
            >
              {t("login", "Giriş Yap")}
            </button>
            <button
              type="button"
              onClick={() => switchMode("register")}
              className={`rounded-[10px] py-2.5 folio-mono text-xs font-bold tracking-wider uppercase transition-colors cursor-pointer ${
                mode === "register"
                  ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)]"
                  : "text-ink-muted hover:text-ink-primary"
              }`}
            >
              {t("signup", "Kayıt Ol")}
            </button>
          </div>

          <div className="space-y-1">
            <h1 className="folio-display text-2xl sm:text-3xl font-bold">
              {mode === "login"
                ? t("login", "Giriş Yap")
                : t("signup", "Kayıt Ol")}
            </h1>
            <p className="text-sm text-ink-secondary">
              {t(
                "loginNeededSubtitle",
                "Google, Apple veya e-posta hesabınla mobille eş zamanlı hesabına bağlan."
              )}
            </p>
          </div>

          {/* Google + Apple OAuth Buttons */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            <button
              type="button"
              onClick={handleGoogle}
              disabled={submitting}
              className="folio-btn folio-btn-outline h-11 justify-center font-semibold"
            >
              <svg className="h-4 w-4 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
                <path
                  fill="#4285F4"
                  d="M23.745 12.27c0-.7-.06-1.4-.19-2.07H12v4.51h6.6c-.29 1.52-1.14 2.82-2.4 3.68v3.05h3.88c2.27-2.09 3.665-5.17 3.665-9.17Z"
                />
                <path
                  fill="#34A853"
                  d="M12 24c3.3 0 6.08-1.09 8.105-2.96l-3.88-3.05c-1.1.74-2.51 1.18-4.225 1.18-3.25 0-6-2.19-6.98-5.14H1.01v3.14C3.05 21.21 7.24 24 12 24Z"
                />
                <path
                  fill="#FBBC05"
                  d="M5.02 14.03A7.22 7.22 0 0 1 4.64 12c0-.7.13-1.39.38-2.03V6.83H1.01A11.98 11.98 0 0 0 0 12c0 1.94.46 3.77 1.01 5.17l4.01-3.14Z"
                />
                <path
                  fill="#EA4335"
                  d="M12 4.75c1.8 0 3.41.62 4.68 1.84l3.51-3.51C18.07 1.19 15.3 0 12 0 7.24 0 3.05 2.79 1.01 6.83l4.01 3.14C6 6.94 8.75 4.75 12 4.75Z"
                />
              </svg>
              <span>{t("signInWithGoogle", "Google ile Giriş Yap")}</span>
            </button>

            <button
              type="button"
              onClick={handleApple}
              disabled={submitting}
              className="folio-btn folio-btn-contrast h-11 justify-center font-semibold"
            >
              <svg className="h-4 w-4 shrink-0 fill-current" viewBox="0 0 24 24" aria-hidden="true">
                <path d="M16.365 1.43c0 1.14-.493 2.27-1.177 3.08-.744.9-1.99 1.57-2.987 1.57-.12 0-.23-.02-.3-.03-.01-.06-.04-.22-.04-.39 0-1.15.572-2.27 1.206-2.98.804-.94 2.142-1.64 3.248-1.68.03.13.05.28.05.43Zm4.565 15.71c-.03.07-.463 1.58-1.518 3.12-.945 1.34-1.94 2.71-3.43 2.71-1.517 0-1.9-.88-3.63-.88-1.698 0-2.302.91-3.67.91-1.377 0-2.332-1.26-3.428-2.8-1.287-1.82-2.323-4.63-2.323-7.28 0-4.28 2.797-6.55 5.552-6.55 1.448 0 2.675.95 3.6.95.865 0 2.222-1.01 3.902-1.01.613 0 2.886.06 4.374 2.19-.13.09-2.383 1.37-2.383 4.19 0 3.26 2.854 4.42 2.955 4.45Z" />
              </svg>
              <span>{t("signInWithApple", "Apple ile Giriş Yap")}</span>
            </button>
          </div>

          <div className="relative flex items-center py-0.5">
            <div className="flex-grow border-t border-border-subtle" />
            <span className="folio-mono mx-3 text-[11px] text-ink-muted uppercase">
              {t("or", "VEYA E-POSTA İLE")}
            </span>
            <div className="flex-grow border-t border-border-subtle" />
          </div>

          {/* Auth Form */}
          <form onSubmit={handleSubmit} className="space-y-4">
            {mode === "register" && (
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div className="space-y-1">
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("fullName", "Ad Soyad")} *
                  </label>
                  <div className="relative">
                    <UserIcon className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-ink-muted" />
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
                    {t("username", "Kullanıcı Adı")} *
                  </label>
                  <div className="relative">
                    <AtSign className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-ink-muted" />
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
            )}

            <div className="space-y-1">
              <label className="text-xs font-semibold text-ink-secondary">
                {t("email", "E-posta")} *
              </label>
              <div className="relative">
                <Mail className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-ink-muted" />
                <input
                  type="email"
                  required
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  placeholder="ornek@codexstories.com"
                  className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-3 text-sm focus:border-coral focus:outline-none"
                />
              </div>
            </div>

            <div className={mode === "register" ? "grid grid-cols-1 sm:grid-cols-2 gap-3.5" : ""}>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-ink-secondary">
                  {t("password", "Şifre")} *
                </label>
                <div className="relative">
                  <Lock className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-ink-muted" />
                  <input
                    type={showPassword ? "text" : "password"}
                    required
                    minLength={6}
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    placeholder="••••••"
                    className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-10 text-sm focus:border-coral focus:outline-none"
                  />
                  <button
                    type="button"
                    onClick={() => setShowPassword((v) => !v)}
                    aria-label="Şifreyi göster"
                    className="absolute right-3 top-3 text-ink-muted hover:text-ink-primary cursor-pointer"
                  >
                    {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                  </button>
                </div>
              </div>

              {mode === "register" && (
                <div className="space-y-1">
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("confirmPassword", "Şifreyi Onayla")} *
                  </label>
                  <div className="relative">
                    <Lock className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-ink-muted" />
                    <input
                      type={showConfirmPassword ? "text" : "password"}
                      required
                      minLength={6}
                      value={confirmPassword}
                      onChange={(e) => setConfirmPassword(e.target.value)}
                      placeholder="••••••"
                      className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-10 text-sm focus:border-coral focus:outline-none"
                    />
                    <button
                      type="button"
                      onClick={() => setShowConfirmPassword((v) => !v)}
                      aria-label="Şifreyi göster"
                      className="absolute right-3 top-3 text-ink-muted hover:text-ink-primary cursor-pointer"
                    >
                      {showConfirmPassword ? (
                        <EyeOff className="h-4 w-4" />
                      ) : (
                        <Eye className="h-4 w-4" />
                      )}
                    </button>
                  </div>
                </div>
              )}
            </div>

            {mode === "register" && (
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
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
                    <option value="Erkek">{t("male", "Erkek")}</option>
                    <option value="Kadın">{t("female", "Kadın")}</option>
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
                    <Calendar className="pointer-events-none absolute left-3.5 top-3.5 h-4 w-4 text-ink-muted" />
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
            )}

            {mode === "login" && (
              <div className="flex justify-end">
                <button
                  type="button"
                  onClick={() => {
                    setForgotEmail(email);
                    setForgotOpen(true);
                  }}
                  className="text-xs font-semibold text-coral hover:underline cursor-pointer"
                >
                  Şifremi unuttum?
                </button>
              </div>
            )}

            {effectiveError && (
              <div className="rounded-[12px] border border-[var(--status-danger)]/35 bg-[var(--status-danger)]/10 px-4 py-3 text-xs font-medium text-[var(--status-danger)] leading-relaxed">
                {effectiveError}
              </div>
            )}
            {statusMsg && (
              <div className="rounded-[12px] border border-[var(--status-success)]/35 bg-[var(--status-success)]/10 px-4 py-3 text-xs font-medium text-[var(--status-success)] flex items-start gap-2">
                <CheckCircle2 className="h-4 w-4 shrink-0 mt-0.5" />
                <span>{statusMsg}</span>
              </div>
            )}

            <button
              type="submit"
              disabled={submitting}
              className="folio-btn folio-btn-coral w-full h-11"
            >
              <span>
                {submitting
                  ? t("loading", "Yükleniyor...")
                  : mode === "login"
                    ? t("login", "Giriş Yap")
                    : t("signup", "Kayıt Ol")}
              </span>
              <ArrowRight className="h-4 w-4" />
            </button>
          </form>

          <div className="flex flex-wrap items-center justify-between gap-2 pt-3 border-t border-border-subtle text-xs">
            <button
              type="button"
              onClick={() => switchMode(mode === "login" ? "register" : "login")}
              className="font-semibold text-coral hover:underline cursor-pointer"
            >
              {mode === "login"
                ? t("noAccountSignup", "Hesabın yok mu? Kayıt Ol")
                : t("haveAccountLogin", "Zaten hesabın var mı? Giriş Yap")}
            </button>
            <Link href="/" className="text-ink-muted hover:text-ink-primary">
              ← {t("home", "Ana Sayfa")}
            </Link>
          </div>
        </section>
      </div>

      {/* Forgot Password Modal */}
      {forgotOpen && (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-xs flex items-center justify-center p-4">
          <div className="folio-bento max-w-[440px] w-full p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h2 className="folio-display text-lg font-bold">Şifremi Unuttum</h2>
              <button
                type="button"
                onClick={() => setForgotOpen(false)}
                className="text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              Şifre sıfırlama bağlantısı almak için kayıtlı e-posta adresini gir.
            </p>
            <form onSubmit={handleResetPassword} className="space-y-3">
              <input
                type="email"
                required
                value={forgotEmail}
                onChange={(e) => setForgotEmail(e.target.value)}
                placeholder="E-posta adresin"
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm focus:border-coral focus:outline-none"
              />
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  onClick={() => setForgotOpen(false)}
                  className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
                >
                  {t("cancel", "İptal")}
                </button>
                <button
                  type="submit"
                  disabled={submitting}
                  className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                >
                  {t("sendAction", "Gönder")}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
