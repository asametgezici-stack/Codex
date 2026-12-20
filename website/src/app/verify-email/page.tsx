"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { sendEmailVerification } from "firebase/auth";
import {
  CheckCircle2,
  Info,
  LogOut,
  MailCheck,
  RefreshCw,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { auth } from "@/lib/firebase-client";

export default function VerifyEmailPage() {
  const router = useRouter();
  const { user, loading, reloadAuthUser, signOutUser, needsProfileCompletion } =
    useAuth();
  const { t, locale } = useI18n();

  const [checking, setChecking] = useState(false);
  const [resending, setResending] = useState(false);
  const [cooldown, setCooldown] = useState(0);
  const [statusMsg, setStatusMsg] = useState("");
  const [errorMsg, setErrorMsg] = useState("");

  useEffect(() => {
    if (cooldown <= 0) return;
    const id = setTimeout(() => setCooldown((c) => Math.max(0, c - 1)), 1000);
    return () => clearTimeout(id);
  }, [cooldown]);

  // Auto-check email verification when user returns from their inbox tab
  useEffect(() => {
    if (!user || loading) return;
    const onFocus = async () => {
      try {
        const refreshed = await reloadAuthUser();
        if (refreshed?.emailVerified) {
          router.replace(needsProfileCompletion ? "/complete-profile" : "/");
        }
      } catch {}
    };
    window.addEventListener("focus", onFocus);
    return () => window.removeEventListener("focus", onFocus);
  }, [user, loading, reloadAuthUser, router, needsProfileCompletion]);

  if (loading) {
    return (
      <div className="mx-auto max-w-[540px] px-4 py-14">
        <div className="folio-bento p-8 space-y-4 animate-pulse">
          <div className="h-14 w-14 rounded-2xl bg-elevated mx-auto" />
          <div className="h-7 w-48 rounded-lg bg-elevated mx-auto" />
          <div className="h-4 w-64 rounded bg-elevated mx-auto" />
          <div className="h-11 rounded-xl bg-elevated" />
        </div>
      </div>
    );
  }

  if (!user) {
    return (
      <div className="mx-auto max-w-[540px] px-4 py-14">
        <div className="folio-bento p-8 text-center space-y-4">
          <MailCheck className="h-10 w-10 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("loginRequired", "Please login")}
          </h1>
          <Link prefetch={false} href="/login" className="folio-btn folio-btn-coral inline-flex">
            {t("login", "Login")}
          </Link>
        </div>
      </div>
    );
  }

  const handleCheckVerified = async () => {
    if (checking) return;
    setChecking(true);
    setErrorMsg("");
    setStatusMsg("");
    try {
      const refreshed = await reloadAuthUser();
      if (refreshed?.emailVerified) {
        setStatusMsg(t("webVerifySuccess", "Your email address has been verified!"));
        router.replace(needsProfileCompletion ? "/complete-profile" : "/");
      } else {
        setErrorMsg(
          t(
            "webVerifyNotYet",
            "Email does not appear verified yet. Please click the link in your inbox and try again."
          )
        );
      }
    } catch {
      setErrorMsg(t("webVerifyCheckFailed", "Could not check verification status."));
    } finally {
      setChecking(false);
    }
  };

  const handleResend = async () => {
    if (!user || resending || cooldown > 0) return;
    setResending(true);
    setErrorMsg("");
    setStatusMsg("");
    try {
      auth.languageCode = locale || "tr";
      await sendEmailVerification(user);
      setCooldown(60);
      setStatusMsg(t("webVerifyResent", "Verification email has been resent."));
    } catch {
      setErrorMsg(
        t(
          "webVerifyResendFailed",
          "Could not send verification email. Please wait a moment and try again."
        )
      );
    } finally {
      setResending(false);
    }
  };

  const handleSignOut = async () => {
    await signOutUser();
    router.replace("/login");
  };

  return (
    <div className="mx-auto max-w-[580px] px-4 py-12">
      <div className="folio-bento p-7 sm:p-9 space-y-6">
        <div className="flex items-center justify-between gap-3">
          <span className="folio-badge folio-badge-coral">
            {t("webVerificationBadge", "VERIFICATION")}
          </span>
          <button
            type="button"
            onClick={handleSignOut}
            className="text-xs font-semibold text-[var(--status-danger)] inline-flex items-center gap-1.5 hover:underline cursor-pointer"
          >
            <LogOut className="h-3.5 w-3.5" />
            <span>{t("farkliHesaplaGirisYap", "Sign In / Out With Different Account")}</span>
          </button>
        </div>

        <div className="text-center space-y-3">
          <div className="mx-auto flex h-16 w-16 items-center justify-center rounded-[18px] bg-[var(--petrol-teal)]/12 text-petrol border border-[var(--petrol-teal)]/30">
            <MailCheck className="h-8 w-8" />
          </div>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("webVerifyTitle", "Verify Your Email")}
          </h1>
          <p className="text-sm text-ink-secondary leading-relaxed">
            {t(
              "webVerifyDesc",
              "We sent a verification link to {email}. Check your inbox and click the link.",
              { email: user?.email || "" }
            )}
          </p>
        </div>

        <div className="rounded-[14px] border border-coral/25 bg-[var(--signal-coral)]/8 p-4 flex items-start gap-3 text-xs text-ink-secondary leading-relaxed">
          <Info className="h-4 w-4 text-coral shrink-0 mt-0.5" />
          <span>
            {t(
              "webVerifySpamHint",
              "If you don't see the email in your inbox, please check your Junk / Spam folder."
            )}
          </span>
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

        <div className="space-y-3 pt-1">
          <button
            type="button"
            onClick={handleCheckVerified}
            disabled={checking}
            className="folio-btn folio-btn-coral w-full h-11"
          >
            <CheckCircle2 className="h-4 w-4" />
            <span>
              {checking
                ? t("loading", "Loading...")
                : t("webVerifyCheckBtn", "I Verified My Email")}
            </span>
          </button>

          <button
            type="button"
            onClick={handleResend}
            disabled={resending || cooldown > 0}
            className="folio-btn folio-btn-outline w-full h-11"
          >
            <RefreshCw className="h-4 w-4" />
            <span>
              {cooldown > 0
                ? t("webVerifyResendSec", "Resend ({seconds}s)", { seconds: cooldown })
                : t("webVerifyResendBtn", "Resend Verification Email")}
            </span>
          </button>
        </div>
      </div>
    </div>
  );
}
