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

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[540px] px-4 py-14">
        <div className="folio-bento p-8 text-center space-y-4">
          <MailCheck className="h-10 w-10 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("loginRequired", "Lütfen Giriş Yapın")}
          </h1>
          <Link href="/login" className="folio-btn folio-btn-coral inline-flex">
            {t("login", "Giriş Yap")}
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
        setStatusMsg("E-posta adresin başarıyla doğrulandı!");
        router.replace(needsProfileCompletion ? "/complete-profile" : "/");
      } else {
        setErrorMsg(
          "E-posta henüz doğrulanmamış görünüyor. Lütfen gelen kutundaki bağlantıya tıklayıp tekrar dene."
        );
      }
    } catch {
      setErrorMsg("Doğrulama durumu kontrol edilemedi.");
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
      setStatusMsg("Doğrulama e-postası tekrar gönderildi.");
    } catch {
      setErrorMsg("Doğrulama e-postası gönderilemedi. Biraz bekleyip tekrar dene.");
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
          <span className="folio-badge folio-badge-coral">DOĞRULAMA</span>
          <button
            type="button"
            onClick={handleSignOut}
            className="text-xs font-semibold text-[var(--status-danger)] inline-flex items-center gap-1.5 hover:underline cursor-pointer"
          >
            <LogOut className="h-3.5 w-3.5" />
            <span>Farklı Hesapla Giriş Yap</span>
          </button>
        </div>

        <div className="text-center space-y-3">
          <div className="mx-auto flex h-16 w-16 items-center justify-center rounded-[18px] bg-[var(--petrol-teal)]/12 text-petrol border border-[var(--petrol-teal)]/30">
            <MailCheck className="h-8 w-8" />
          </div>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            E-postanızı Doğrulayın
          </h1>
          <p className="text-sm text-ink-secondary leading-relaxed">
            <strong className="text-ink-primary">{user?.email || ""}</strong> adresine bir
            doğrulama bağlantısı gönderdik. Gelen kutunu kontrol ederek bağlantıya tıkla.
          </p>
        </div>

        <div className="rounded-[14px] border border-coral/25 bg-[var(--signal-coral)]/8 p-4 flex items-start gap-3 text-xs text-ink-secondary leading-relaxed">
          <Info className="h-4 w-4 text-coral shrink-0 mt-0.5" />
          <span>
            E-postayı gelen kutunda göremiyorsan lütfen <strong>Gereksiz / Spam</strong>{" "}
            klasörünü kontrol et.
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
            <span>{checking ? t("loading", "Kontrol ediliyor...") : "E-postamı Doğruladım"}</span>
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
                ? `Tekrar Gönder (${cooldown}sn)`
                : "Doğrulama E-postasını Tekrar Gönder"}
            </span>
          </button>
        </div>
      </div>
    </div>
  );
}
