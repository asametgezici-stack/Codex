"use client";

import React, { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import {
  AlertCircle,
  ArrowRight,
  Award,
  BookOpen,
  CheckCircle2,
  Clock,
  ExternalLink,
  Feather,
  Globe,
  Loader2,
  Lock,
  Percent,
  ShieldCheck,
  Sparkles,
  Wallet as WalletIcon,
  XCircle,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import {
  callGetFoundingAuthorStatus,
  callSubmitFoundingAuthorApplication,
  FOUNDING_AUTHOR_PLATFORMS,
  FoundingAuthorStatusResponse,
  isValidHttpUrl,
  parseSocialLinksInput,
  toClickableExternalHref,
} from "@/lib/founding-author";

export default function FoundingAuthorPage() {
  const { user, profile, loading: authLoading } = useAuth();
  const { t } = useI18n();

  const [statusData, setStatusData] = useState<FoundingAuthorStatusResponse | null>(null);
  const [loadingStatus, setLoadingStatus] = useState(true);
  const [loadError, setLoadError] = useState<string | null>(null);

  // Application Form State
  const [previousBooks, setPreviousBooks] = useState("");
  const [socialLinksRaw, setSocialLinksRaw] = useState("");
  const [selectedPlatforms, setSelectedPlatforms] = useState<string[]>([]);
  const [otherPlatform, setOtherPlatform] = useState("");
  const [printBookSalesUrl, setPrintBookSalesUrl] = useState("");
  const [authorNote, setAuthorNote] = useState("");
  const [formError, setFormError] = useState<string | null>(null);
  const [successMsg, setSuccessMsg] = useState<string | null>(null);
  const [submitting, setSubmitting] = useState(false);

  const applyStatusResponse = useCallback((data: FoundingAuthorStatusResponse) => {
    setStatusData(data);
    if (data.application) {
      const app = data.application;
      setPreviousBooks(app.previousBooks || "");
      setSocialLinksRaw((app.socialLinks || []).join("\n"));
      const knownSet = new Set<string>(FOUNDING_AUTHOR_PLATFORMS);
      const knownSelected = (app.publishedPlatforms || []).filter((p) =>
        knownSet.has(p)
      );
      const extras = (app.publishedPlatforms || []).filter(
        (p) => !knownSet.has(p)
      );
      setSelectedPlatforms(knownSelected);
      setOtherPlatform(extras.join(", "));
      setPrintBookSalesUrl(app.printBookSalesUrl || "");
      setAuthorNote(app.authorNote || "");
    }
  }, []);

  const loadStatus = useCallback(async () => {
    setLoadingStatus(true);
    setLoadError(null);
    try {
      const data = await callGetFoundingAuthorStatus();
      applyStatusResponse(data);
    } catch (err) {
      setLoadError(
        err instanceof Error && err.message
          ? err.message
          : t("webLoadError", "Could not load status. Please try again.")
      );
    } finally {
      setLoadingStatus(false);
    }
  }, [applyStatusResponse, t]);

  useEffect(() => {
    if (authLoading) return;
    let active = true;
    callGetFoundingAuthorStatus()
      .then((data) => {
        if (!active) return;
        setLoadError(null);
        applyStatusResponse(data);
      })
      .catch((err: unknown) => {
        if (!active) return;
        setLoadError(
          err instanceof Error && err.message
            ? err.message
            : t("webLoadError", "Could not load status. Please try again.")
        );
      })
      .finally(() => {
        if (active) setLoadingStatus(false);
      });
    return () => {
      active = false;
    };
  }, [authLoading, user?.uid, applyStatusResponse, t]);

  const togglePlatform = (platform: string) => {
    setSelectedPlatforms((prev) =>
      prev.includes(platform)
        ? prev.filter((p) => p !== platform)
        : [...prev, platform]
    );
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || submitting) return;
    setFormError(null);
    setSuccessMsg(null);

    const cleanBooks = previousBooks.trim();
    if (cleanBooks.length < 3) {
      setFormError(
        t("foundingAuthorValidationBooks", "Please enter at least one book or story title.")
      );
      return;
    }

    const parsedSocials = parseSocialLinksInput(socialLinksRaw);
    if (parsedSocials.length === 0) {
      setFormError(
        t("foundingAuthorValidationSocials", "Please enter at least one social media account.")
      );
      return;
    }

    const otherList = otherPlatform
      .split(/[\r\n,]+/)
      .map((s) => s.trim())
      .filter((s) => s.length >= 2);
    const mergedPlatforms = Array.from(new Set([...selectedPlatforms, ...otherList])).slice(
      0,
      12
    );
    if (mergedPlatforms.length === 0) {
      setFormError(
        t(
          "foundingAuthorValidationPlatforms",
          "Please select or enter at least one publishing platform."
        )
      );
      return;
    }

    const cleanPrintUrl = printBookSalesUrl.trim();
    if (cleanPrintUrl && !isValidHttpUrl(cleanPrintUrl)) {
      setFormError(
        t(
          "foundingAuthorValidationUrl",
          "Sales link must start with https:// or http://"
        )
      );
      return;
    }

    setSubmitting(true);
    try {
      const res = await callSubmitFoundingAuthorApplication({
        previousBooks: cleanBooks,
        socialLinks: parsedSocials,
        publishedPlatforms: mergedPlatforms,
        printBookSalesUrl: cleanPrintUrl,
        authorNote: authorNote.trim(),
        appliedFrom: "web",
      });

      if (!res.success) {
        if (res.error === "SLOTS_FULL") {
          setFormError(
            t("foundingAuthorSlotsFullDesc", "All 100 Founding Author spots have been claimed.")
          );
        } else if (res.error === "ALREADY_PENDING") {
          setSuccessMsg(
            t("foundingAuthorStatusPendingDesc", "Your application is currently under review.")
          );
        } else {
          setFormError(res.error || t("error", "An error occurred."));
        }
        await loadStatus();
        return;
      }

      setSuccessMsg(
        t(
          "foundingAuthorSubmittedSuccess",
          "Your Founding Author application has been received! Our editorial team will review and verify your details."
        )
      );
      await loadStatus();
    } catch (err) {
      setFormError(
        err instanceof Error && err.message
          ? err.message
          : t("error", "An error occurred.")
      );
    } finally {
      setSubmitting(false);
    }
  };

  const maxSlots = statusData?.maxSlots ?? 100;
  const approvedCount = statusData?.approvedCount ?? 0;
  const remainingSlots = statusData?.remainingSlots ?? Math.max(0, maxSlots - approvedCount);
  const isOpen = statusData ? statusData.isOpen : true;
  const fillPct = Math.min(100, Math.max(0, Math.round((approvedCount / Math.max(1, maxSlots)) * 100)));

  const isApproved =
    statusData?.isFoundingAuthor === true || profile?.isFoundingAuthor === true;
  const foundingNumber =
    statusData?.foundingAuthorNumber ??
    statusData?.application?.foundingNumber ??
    profile?.foundingAuthorNumber ??
    null;
  const appStatus = isApproved
    ? "approved"
    : statusData?.foundingAuthorStatus || statusData?.application?.status || "none";
  const isPending = appStatus === "pending";
  const isRejectedOrRevoked = appStatus === "rejected" || appStatus === "revoked";

  return (
    <div className="mx-auto max-w-[1060px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Midnight Charcoal Hero Stage */}
      <section className="relative overflow-hidden rounded-[26px] border border-[#F59E0B]/30 bg-[#0E1017] text-[#FAF7F2] p-6 sm:p-9 shadow-[0_26px_64px_-24px_rgba(14,16,23,0.75)]">
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-24 -right-20 h-72 w-72 rounded-full bg-[#F59E0B]/20 blur-3xl"
        />
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -bottom-28 -left-16 h-64 w-64 rounded-full bg-[#F97316]/16 blur-3xl"
        />

        <div className="relative z-10 space-y-6">
          <div className="flex flex-wrap items-start justify-between gap-4">
            <div className="space-y-3 max-w-2xl">
              <div className="inline-flex items-center gap-2 rounded-full border border-[#F59E0B]/45 bg-[#F59E0B]/12 px-3 py-1">
                <Award className="h-3.5 w-3.5 text-[#F59E0B]" />
                <span className="folio-mono text-[10.5px] font-extrabold tracking-widest uppercase text-[#FCD34D]">
                  {t("foundingAuthorHeroEyebrow", "FIRST 100 AUTHORS PROGRAM")}
                </span>
              </div>
              <h1 className="folio-display text-3xl sm:text-4xl font-extrabold tracking-tight text-[#FAF7F2] leading-[1.12]">
                {t("foundingAuthorHeroTitle", "Become a Verified Founding Author")}
              </h1>
              <p className="text-sm sm:text-base text-[#FAF7F2]/75 leading-relaxed">
                {t(
                  "foundingAuthorHeroDesc",
                  "Join Codex's first 100 verified authors. Keep 100% of post-store & tax net revenue with 0% Codex platform commission, enjoy an ad-free experience, and carry a permanent Founding Author seal on your profile."
                )}
              </p>
            </div>

            {/* Gold Wax Seal Crest */}
            <div className="shrink-0 flex flex-col items-center justify-center rounded-[22px] border border-[#F59E0B]/45 bg-gradient-to-b from-[#1D170C] to-[#12141E] px-5 py-4 text-center shadow-[0_14px_34px_-12px_rgba(245,158,11,0.4)]">
              <div className="flex h-12 w-12 items-center justify-center rounded-full bg-gradient-to-br from-[#FCD34D] via-[#F59E0B] to-[#D97706] text-[#0E1017] shadow-inner">
                <Feather className="h-6 w-6" />
              </div>
              <div className="folio-mono mt-2.5 text-xl font-black text-[#FCD34D] leading-none">
                {approvedCount}/{maxSlots}
              </div>
              <div className="folio-mono mt-1 text-[10px] font-bold uppercase tracking-wider text-[#FAF7F2]/65">
                {t("foundingAuthorSlotsFilled", "{approved} / {max} Verified", {
                  approved: approvedCount,
                  max: maxSlots,
                })}
              </div>
            </div>
          </div>

          {/* Live Quota Progress Bar */}
          <div className="rounded-[18px] border border-white/10 bg-white/[0.04] p-4 space-y-2.5">
            <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
              <span className="folio-mono font-bold text-[#FCD34D]">
                {t("foundingAuthorSlotsFilled", "{approved} / {max} Verified", {
                  approved: approvedCount,
                  max: maxSlots,
                })}
              </span>
              <span className="folio-mono font-bold text-[#FAF7F2]/85">
                {remainingSlots > 0 && isOpen
                  ? t("foundingAuthorSlotsLeft", "{remaining} of {max} slots left", {
                      remaining: remainingSlots,
                      max: maxSlots,
                    })
                  : t("foundingAuthorSlotsFullTitle", "All 100 Founding Author Slots Are Filled")}
              </span>
            </div>
            <div className="h-2.5 w-full overflow-hidden rounded-full bg-white/10">
              <div
                className="h-full rounded-full bg-gradient-to-r from-[#F59E0B] via-[#F97316] to-[#FCD34D] transition-all duration-700"
                style={{ width: `${fillPct}%` }}
              />
            </div>
          </div>
        </div>
      </section>

      {/* 3 Core Founding Author Benefit Cards */}
      <section className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {[
          {
            icon: Percent,
            accent: "bg-emerald-500/12 text-emerald-600 dark:text-emerald-400 border-emerald-500/25",
            title: t("foundingAuthorBenefitZeroFee", "0% Codex Platform Fee"),
            desc: t(
              "foundingAuthorBenefitZeroFeeDesc",
              "After mandatory store (Apple/Google) and statutory taxes, 100% of the remaining net revenue is yours."
            ),
          },
          {
            icon: Sparkles,
            accent: "bg-[#F97316]/12 text-[#EA580C] dark:text-[#FB923C] border-[#F97316]/25",
            title: t("foundingAuthorBenefitAdFree", "Ad-Free Experience"),
            desc: t(
              "foundingAuthorBenefitAdFreeDesc",
              "Read and write across mobile and web completely free of ads."
            ),
          },
          {
            icon: Award,
            accent: "bg-amber-500/12 text-amber-600 dark:text-amber-300 border-amber-500/30",
            title: t("foundingAuthorBenefitBadge", "Verified Founding Seal (#1–#100)"),
            desc: t(
              "foundingAuthorBenefitBadgeDesc",
              "Stand out with a numbered gold Founding Author badge on your profile and stories."
            ),
          },
        ].map((card) => {
          const Icon = card.icon;
          return (
            <div key={card.title} className="folio-bento p-5 space-y-3">
              <div
                className={`inline-flex h-10 w-10 items-center justify-center rounded-[13px] border ${card.accent}`}
              >
                <Icon className="h-5 w-5" />
              </div>
              <h2 className="folio-display text-lg font-bold text-ink-primary">
                {card.title}
              </h2>
              <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed">
                {card.desc}
              </p>
            </div>
          );
        })}
      </section>

      {/* Main State Panel */}
      {loadingStatus || authLoading ? (
        <div className="folio-bento p-8 flex items-center justify-center gap-3 text-sm text-ink-muted">
          <Loader2 className="h-5 w-5 animate-spin text-coral" />
          <span>{t("loading", "Loading...")}</span>
        </div>
      ) : loadError ? (
        <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4 border-[var(--status-danger)]/40">
          <div className="flex items-center gap-2.5 text-sm text-[var(--status-danger)]">
            <AlertCircle className="h-5 w-5 shrink-0" />
            <span>{loadError}</span>
          </div>
          <button
            type="button"
            onClick={() => void loadStatus()}
            className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
          >
            {t("retry", "Retry")}
          </button>
        </div>
      ) : isApproved ? (
        /* STATE 1: APPROVED CERTIFICATE */
        <section className="relative overflow-hidden rounded-[24px] border-2 border-[#F59E0B]/60 bg-gradient-to-br from-[#0E1017] via-[#1B160C] to-[#0E1017] text-[#FAF7F2] p-6 sm:p-8 shadow-xl space-y-6">
          <div className="flex flex-wrap items-center justify-between gap-4">
            <div className="flex items-center gap-4">
              <div className="flex h-16 w-16 items-center justify-center rounded-[20px] bg-gradient-to-br from-[#FCD34D] via-[#F59E0B] to-[#D97706] text-[#0E1017] shadow-lg shrink-0">
                <Award className="h-8 w-8" />
              </div>
              <div className="space-y-1">
                <span className="inline-flex items-center gap-1.5 rounded-full bg-[#F59E0B]/20 border border-[#F59E0B]/50 px-3 py-0.5 folio-mono text-[11px] font-extrabold text-[#FCD34D]">
                  <ShieldCheck className="h-3.5 w-3.5" />
                  {foundingNumber
                    ? t("foundingAuthorBadgeNum", "Founding Author #{num}", {
                        num: foundingNumber,
                      })
                    : t("foundingAuthorBadge", "Verified Founding Author")}
                </span>
                <h2 className="folio-display text-2xl sm:text-3xl font-extrabold text-[#FAF7F2]">
                  {t("foundingAuthorStatusApprovedTitle", "You Are a Verified Founding Author!")}
                </h2>
              </div>
            </div>
          </div>

          <p className="text-sm sm:text-base text-[#FAF7F2]/80 leading-relaxed max-w-2xl">
            {t(
              "foundingAuthorStatusApprovedDesc",
              "Welcome to the Founding 100 (#{num}). Your 0% Codex platform commission, ad-free access, and Founding Author badge are active.",
              { num: foundingNumber ?? "" }
            )}
          </p>

          <div className="flex flex-wrap gap-3 pt-1">
            <Link prefetch={false} href="/wallet" className="folio-btn folio-btn-coral !text-xs">
              <WalletIcon className="h-4 w-4" />
              <span>{t("walletV3Title", "Author Wallet")}</span>
            </Link>
            <Link
              prefetch={false}
              href="/studio"
              className="folio-btn !text-xs border border-white/20 bg-white/8 text-[#FAF7F2] hover:bg-white/14"
            >
              <BookOpen className="h-4 w-4" />
              <span>{t("write", "Write")}</span>
            </Link>
            {user && (
              <Link
                prefetch={false}
                href={`/user/${user.uid}`}
                className="folio-btn !text-xs border border-[#F59E0B]/40 bg-[#F59E0B]/12 text-[#FCD34D] hover:bg-[#F59E0B]/20"
              >
                <Award className="h-4 w-4" />
                <span>{t("profile", "Profile")}</span>
              </Link>
            )}
          </div>
        </section>
      ) : !user ? (
        /* STATE 2: UNAUTHENTICATED */
        <section className="folio-bento p-8 text-center space-y-4">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-[#F59E0B]/15 text-[#D97706] dark:text-[#FCD34D] border border-[#F59E0B]/30">
            <Lock className="h-6 w-6" />
          </div>
          <h2 className="folio-display text-2xl font-bold text-ink-primary">
            {t("foundingAuthorHeroTitle", "Become a Verified Founding Author")}
          </h2>
          <p className="text-sm text-ink-secondary max-w-lg mx-auto">
            {t("foundingAuthorStepToggleSub", "0% platform commission after store/taxes, ad-free experience & verified Founding Author badge.")}
          </p>
          <div className="flex flex-wrap justify-center gap-3 pt-2">
            <Link
              prefetch={false}
              href="/login?next=%2Ffounding-author"
              className="folio-btn folio-btn-coral"
            >
              <span>{t("login", "Sign In")}</span>
              <ArrowRight className="h-4 w-4" />
            </Link>
            <Link
              prefetch={false}
              href="/register?next=%2Ffounding-author"
              className="folio-btn folio-btn-outline"
            >
              <span>{t("register", "Register")}</span>
            </Link>
          </div>
        </section>
      ) : isPending ? (
        /* STATE 3: PENDING REVIEW */
        <section className="folio-bento p-6 sm:p-8 space-y-5">
          {successMsg && (
            <div className="flex items-start gap-2.5 rounded-[14px] border border-[var(--status-success)]/35 bg-[var(--status-success)]/10 p-3.5 text-xs font-semibold text-[var(--status-success)]">
              <CheckCircle2 className="h-4 w-4 shrink-0 mt-0.5" />
              <span>{successMsg}</span>
            </div>
          )}

          <div className="flex items-start gap-3.5">
            <div className="flex h-12 w-12 items-center justify-center rounded-[16px] bg-amber-500/14 border border-amber-500/35 text-amber-600 dark:text-amber-300 shrink-0">
              <Clock className="h-6 w-6" />
            </div>
            <div className="space-y-1">
              <h2 className="folio-display text-2xl font-bold text-ink-primary">
                {t("foundingAuthorStatusPendingTitle", "Application Under Review")}
              </h2>
              <p className="text-sm text-ink-secondary leading-relaxed">
                {t(
                  "foundingAuthorStatusPendingDesc",
                  "Our editorial team is verifying your books, social links, and publishing history. You will be notified once reviewed."
                )}
              </p>
            </div>
          </div>

          {statusData?.application && (
            <div className="folio-bento-elevated p-5 space-y-4 text-xs sm:text-sm">
              <div className="space-y-1">
                <div className="folio-mono text-[10.5px] uppercase tracking-wider text-ink-muted">
                  {t("foundingAuthorFieldBooksLabel", "Previously Written Book(s) / Stories *")}
                </div>
                <p className="text-ink-primary whitespace-pre-line">
                  {statusData.application.previousBooks}
                </p>
              </div>

              {statusData.application.publishedPlatforms.length > 0 && (
                <div className="space-y-1.5">
                  <div className="folio-mono text-[10.5px] uppercase tracking-wider text-ink-muted">
                    {t("foundingAuthorFieldPlatformsLabel", "Platforms Where Your Books Are Published *")}
                  </div>
                  <div className="flex flex-wrap gap-1.5">
                    {statusData.application.publishedPlatforms.map((plat) => (
                      <span
                        key={plat}
                        className="rounded-full border border-border-subtle bg-card px-2.5 py-0.5 text-xs font-semibold text-ink-primary"
                      >
                        {plat}
                      </span>
                    ))}
                  </div>
                </div>
              )}

              {statusData.application.socialLinks.length > 0 && (
                <div className="space-y-1.5">
                  <div className="folio-mono text-[10.5px] uppercase tracking-wider text-ink-muted">
                    {t("foundingAuthorFieldSocialsLabel", "Social Media Accounts *")}
                  </div>
                  <div className="flex flex-wrap gap-2">
                    {statusData.application.socialLinks.map((link) => {
                      const href = toClickableExternalHref(link);
                      return href ? (
                        <a
                          key={link}
                          href={href}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="inline-flex items-center gap-1 rounded-lg border border-border-subtle bg-card px-2.5 py-1 text-xs font-semibold text-coral hover:underline"
                        >
                          <Globe className="h-3.5 w-3.5" />
                          <span className="truncate max-w-[240px]">{link}</span>
                          <ExternalLink className="h-3 w-3" />
                        </a>
                      ) : (
                        <span
                          key={link}
                          className="inline-flex items-center rounded-lg border border-border-subtle bg-card px-2.5 py-1 text-xs font-medium text-ink-primary"
                        >
                          {link}
                        </span>
                      );
                    })}
                  </div>
                </div>
              )}

              {statusData.application.printBookSalesUrl && (
                <div className="space-y-1">
                  <div className="folio-mono text-[10.5px] uppercase tracking-wider text-ink-muted">
                    {t("foundingAuthorFieldPrintUrlLabel", "Printed Book Sales Link (if published in print)")}
                  </div>
                  <a
                    href={statusData.application.printBookSalesUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-flex items-center gap-1.5 text-xs font-semibold text-coral hover:underline break-all"
                  >
                    <span>{statusData.application.printBookSalesUrl}</span>
                    <ExternalLink className="h-3.5 w-3.5 shrink-0" />
                  </a>
                </div>
              )}

              {statusData.application.authorNote && (
                <div className="space-y-1">
                  <div className="folio-mono text-[10.5px] uppercase tracking-wider text-ink-muted">
                    {t("foundingAuthorFieldNoteLabel", "Short Author Bio / Note (Optional)")}
                  </div>
                  <p className="text-ink-secondary whitespace-pre-line">
                    {statusData.application.authorNote}
                  </p>
                </div>
              )}
            </div>
          )}
        </section>
      ) : !isOpen || remainingSlots <= 0 ? (
        /* STATE 4: SLOTS FULL */
        <section className="folio-bento p-8 text-center space-y-3">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-elevated text-ink-muted border border-border-subtle">
            <Award className="h-6 w-6" />
          </div>
          <h2 className="folio-display text-2xl font-bold text-ink-primary">
            {t("foundingAuthorSlotsFullTitle", "All 100 Founding Author Slots Are Filled")}
          </h2>
          <p className="text-sm text-ink-secondary max-w-lg mx-auto">
            {t(
              "foundingAuthorSlotsFullDesc",
              "Thank you for your interest. All 100 Founding Author spots have been claimed."
            )}
          </p>
        </section>
      ) : (
        /* STATE 5 & 6: ELIGIBLE APPLICATION FORM (OR REJECTED RE-APPLY FORM) */
        <section className="folio-bento p-6 sm:p-8 space-y-6">
          {isRejectedOrRevoked && (
            <div className="rounded-[16px] border border-[var(--status-danger)]/40 bg-[var(--status-danger)]/8 p-4 space-y-1.5">
              <div className="flex items-center gap-2 text-sm font-bold text-[var(--status-danger)]">
                <XCircle className="h-4.5 w-4.5 shrink-0" />
                <span>
                  {t("foundingAuthorStatusRejectedTitle", "Application Not Approved")}
                </span>
              </div>
              <p className="text-xs sm:text-sm text-ink-secondary">
                {t(
                  "foundingAuthorStatusRejectedDesc",
                  "You can update your verification links and apply again while slots remain open."
                )}
              </p>
              {statusData?.application?.rejectionReason && (
                <p className="folio-mono text-xs text-[var(--status-danger)] pt-1">
                  {statusData.application.rejectionReason}
                </p>
              )}
            </div>
          )}

          {successMsg && (
            <div className="flex items-start gap-2.5 rounded-[14px] border border-[var(--status-success)]/35 bg-[var(--status-success)]/10 p-3.5 text-xs font-semibold text-[var(--status-success)]">
              <CheckCircle2 className="h-4 w-4 shrink-0 mt-0.5" />
              <span>{successMsg}</span>
            </div>
          )}

          {formError && (
            <div className="flex items-start gap-2.5 rounded-[14px] border border-[var(--status-danger)]/35 bg-[var(--status-danger)]/10 p-3.5 text-xs font-semibold text-[var(--status-danger)]">
              <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
              <span>{formError}</span>
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-5">
            {/* Previously Written Books */}
            <div className="space-y-1.5">
              <label className="block text-xs sm:text-sm font-bold text-ink-primary">
                {t("foundingAuthorFieldBooksLabel", "Previously Written Book(s) / Stories *")}
              </label>
              <textarea
                rows={3}
                required
                maxLength={2000}
                value={previousBooks}
                onChange={(e) => setPreviousBooks(e.target.value)}
                placeholder={t(
                  "foundingAuthorFieldBooksHint",
                  "List titles of your published or ongoing books/novels..."
                )}
                className="w-full rounded-[14px] border border-border-subtle bg-canvas px-4 py-3 text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F97316] focus:outline-none"
              />
            </div>

            {/* Social Media Accounts */}
            <div className="space-y-1.5">
              <label className="block text-xs sm:text-sm font-bold text-ink-primary">
                {t("foundingAuthorFieldSocialsLabel", "Social Media Accounts *")}
              </label>
              <textarea
                rows={3}
                required
                maxLength={1500}
                value={socialLinksRaw}
                onChange={(e) => setSocialLinksRaw(e.target.value)}
                placeholder={t(
                  "foundingAuthorFieldSocialsHint",
                  "Instagram, X, TikTok, YouTube or website links (one per line or comma-separated)"
                )}
                className="w-full rounded-[14px] border border-border-subtle bg-canvas px-4 py-3 text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F97316] focus:outline-none"
              />
            </div>

            {/* Published Platforms Chips + Other Input */}
            <div className="space-y-2.5">
              <label className="block text-xs sm:text-sm font-bold text-ink-primary">
                {t("foundingAuthorFieldPlatformsLabel", "Platforms Where Your Books Are Published *")}
              </label>
              <div className="flex flex-wrap gap-2">
                {FOUNDING_AUTHOR_PLATFORMS.map((plat) => {
                  const active = selectedPlatforms.includes(plat);
                  return (
                    <button
                      key={plat}
                      type="button"
                      onClick={() => togglePlatform(plat)}
                      className={`rounded-full border px-3.5 py-1.5 text-xs font-bold transition-all cursor-pointer ${
                        active
                          ? "border-[#F59E0B] bg-[#0E1017] text-[#FCD34D] shadow-xs"
                          : "border-border-subtle bg-elevated text-ink-secondary hover:border-[#F97316]/60 hover:text-ink-primary"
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
                value={otherPlatform}
                onChange={(e) => setOtherPlatform(e.target.value)}
                placeholder={t(
                  "foundingAuthorFieldPlatformsOtherHint",
                  "Other platform or publisher name (optional)"
                )}
                className="w-full rounded-[14px] border border-border-subtle bg-canvas px-4 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F97316] focus:outline-none"
              />
            </div>

            {/* Print Book Sales URL */}
            <div className="space-y-1.5">
              <label className="block text-xs sm:text-sm font-bold text-ink-primary">
                {t(
                  "foundingAuthorFieldPrintUrlLabel",
                  "Printed Book Sales Link (if published in print)"
                )}
              </label>
              <input
                type="url"
                maxLength={500}
                value={printBookSalesUrl}
                onChange={(e) => setPrintBookSalesUrl(e.target.value)}
                placeholder={t(
                  "foundingAuthorFieldPrintUrlHint",
                  "https://... (Amazon, Kitapyurdu, D&R, Barnes & Noble, etc.)"
                )}
                className="w-full rounded-[14px] border border-border-subtle bg-canvas px-4 py-2.5 text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F97316] focus:outline-none"
              />
            </div>

            {/* Author Note */}
            <div className="space-y-1.5">
              <label className="block text-xs sm:text-sm font-bold text-ink-primary">
                {t("foundingAuthorFieldNoteLabel", "Short Author Bio / Note (Optional)")}
              </label>
              <textarea
                rows={3}
                maxLength={1000}
                value={authorNote}
                onChange={(e) => setAuthorNote(e.target.value)}
                placeholder={t(
                  "foundingAuthorFieldNoteHint",
                  "Tell the editorial team briefly about your writing journey..."
                )}
                className="w-full rounded-[14px] border border-border-subtle bg-canvas px-4 py-3 text-sm text-ink-primary placeholder:text-ink-muted focus:border-[#F97316] focus:outline-none"
              />
            </div>

            <div className="pt-2">
              <button
                type="submit"
                disabled={submitting}
                className="folio-btn folio-btn-coral w-full sm:w-auto !py-3 !px-7 !text-sm cursor-pointer disabled:opacity-60"
              >
                {submitting ? (
                  <>
                    <Loader2 className="h-4 w-4 animate-spin" />
                    <span>{t("saving", "Saving...")}</span>
                  </>
                ) : (
                  <>
                    <Award className="h-4 w-4" />
                    <span>
                      {isRejectedOrRevoked
                        ? t("foundingAuthorReapplyBtn", "Update & Re-Submit Application")
                        : t("foundingAuthorSubmitBtn", "Submit Founding Author Application")}
                    </span>
                  </>
                )}
              </button>
            </div>
          </form>
        </section>
      )}
    </div>
  );
}
