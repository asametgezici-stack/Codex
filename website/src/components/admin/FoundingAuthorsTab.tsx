"use client";

import React, { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import {
  AlertTriangle,
  Award,
  Check,
  Clock,
  ExternalLink,
  Feather,
  Globe,
  Loader2,
  RefreshCw,
  ShieldOff,
  User as UserIcon,
  X,
  XCircle,
} from "lucide-react";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import {
  AdminFoundingAuthorItem,
  callAdminListFoundingAuthorApplications,
  callAdminReviewFoundingAuthorApplication,
  toClickableExternalHref,
} from "@/lib/founding-author";
import { formatLocaleDateTime } from "@/lib/i18n/helpers";

type FilterStatus = "pending" | "approved" | "rejected";

interface ModalState {
  action: "approve" | "reject" | "revoke";
  item: AdminFoundingAuthorItem;
}

export function FoundingAuthorsTab({
  onStatus,
}: {
  onStatus: (msg: string) => void;
}) {
  const { locale, t } = useI18n();
  const [statusFilter, setStatusFilter] = useState<FilterStatus>("pending");
  const [items, setItems] = useState<AdminFoundingAuthorItem[]>([]);
  const [quota, setQuota] = useState<{
    maxSlots: number;
    approvedCount: number;
    remainingSlots: number;
    isOpen: boolean;
  }>({
    maxSlots: 100,
    approvedCount: 0,
    remainingSlots: 100,
    isOpen: true,
  });
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [modal, setModal] = useState<ModalState | null>(null);
  const [reasonDraft, setReasonDraft] = useState("");

  const loadList = useCallback(
    async (targetStatus: FilterStatus) => {
      setLoading(true);
      try {
        const res = await callAdminListFoundingAuthorApplications({
          status: targetStatus,
          limit: 100,
        });
        setQuota(res.quota);
        setItems(res.items || []);
      } catch (err) {
        onStatus(err instanceof Error ? err.message : String(err));
      } finally {
        setLoading(false);
      }
    },
    [onStatus]
  );

  useEffect(() => {
    let active = true;
    callAdminListFoundingAuthorApplications({
      status: statusFilter,
      limit: 100,
    })
      .then((res) => {
        if (!active) return;
        setQuota(res.quota);
        setItems(res.items || []);
      })
      .catch((err: unknown) => {
        if (!active) return;
        onStatus(err instanceof Error ? err.message : String(err));
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [statusFilter, onStatus]);

  const handleConfirmAction = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!modal || busy) return;
    setBusy(true);
    try {
      const res = await callAdminReviewFoundingAuthorApplication({
        targetUid: modal.item.uid,
        action: modal.action,
        rejectionReason: reasonDraft.trim() || undefined,
      });

      if (typeof res.approvedCount === "number") {
        setQuota((prev) => ({
          ...prev,
          approvedCount: res.approvedCount ?? prev.approvedCount,
          remainingSlots:
            typeof res.remainingSlots === "number"
              ? res.remainingSlots
              : Math.max(0, prev.maxSlots - (res.approvedCount ?? prev.approvedCount)),
          isOpen: (res.approvedCount ?? prev.approvedCount) < prev.maxSlots,
        }));
      }

      setItems((prev) => prev.filter((x) => x.uid !== modal.item.uid));
      setModal(null);
      setReasonDraft("");

      if (modal.action === "approve") {
        onStatus(
          res.foundingNumber
            ? t("foundingAuthorBadgeNum", "Founding Author #{num}", {
                num: res.foundingNumber,
              }) +
                " — " +
                t("webAdminApplicationApproved", "Application approved, user notified & audited.")
            : t("webAdminApplicationApproved", "Application approved, user notified & audited.")
        );
      } else {
        onStatus(
          t("webAdminApplicationRejected", "Application rejected, user notified & audited.")
        );
      }
    } catch (err) {
      onStatus(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const fillPct = Math.min(
    100,
    Math.max(0, Math.round((quota.approvedCount / Math.max(1, quota.maxSlots)) * 100))
  );

  return (
    <div className="space-y-5">
      {/* Header & Live X / 100 Quota Bar */}
      <div className="rounded-[22px] border border-[#F59E0B]/35 bg-[#0E1017] text-[#FAF7F2] p-5 sm:p-6 space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-3">
            <div className="flex h-11 w-11 items-center justify-center rounded-[14px] bg-gradient-to-br from-[#FCD34D] to-[#F59E0B] text-[#0E1017] shrink-0">
              <Feather className="h-5 w-5" />
            </div>
            <div>
              <h2 className="folio-display text-xl font-bold text-[#FAF7F2]">
                {t("foundingAuthorAdminTabTitle", "Founding Authors")}
              </h2>
              <p className="folio-mono text-xs text-[#FCD34D]">
                {t("foundingAuthorSlotsFilled", "{approved} / {max} Verified", {
                  approved: quota.approvedCount,
                  max: quota.maxSlots,
                })}{" "}
                ·{" "}
                {t("foundingAuthorSlotsLeft", "{remaining} of {max} slots left", {
                  remaining: quota.remainingSlots,
                  max: quota.maxSlots,
                })}
              </p>
            </div>
          </div>

          <button
            type="button"
            disabled={loading}
            onClick={() => void loadList(statusFilter)}
            className="folio-btn !py-1.5 !px-3 !text-xs border border-white/15 bg-white/8 text-[#FAF7F2] hover:bg-white/15 cursor-pointer"
          >
            <RefreshCw className={`h-3.5 w-3.5 ${loading ? "animate-spin" : ""}`} />
            <span>{t("refresh", "Refresh")}</span>
          </button>
        </div>

        <div className="space-y-1.5">
          <div className="h-2.5 w-full overflow-hidden rounded-full bg-white/10">
            <div
              className="h-full rounded-full bg-gradient-to-r from-[#F59E0B] via-[#F97316] to-[#FCD34D] transition-all duration-500"
              style={{ width: `${fillPct}%` }}
            />
          </div>
          <div className="flex items-center justify-between folio-mono text-[10.5px] text-[#FAF7F2]/70">
            <span>0</span>
            <span>
              {quota.approvedCount} / {quota.maxSlots} ({fillPct}%)
            </span>
            <span>{quota.maxSlots}</span>
          </div>
        </div>
      </div>

      {/* Filter Tabs: Pending / Approved / Rejected */}
      <div className="folio-bento p-5 sm:p-6 space-y-5">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap gap-2">
            {(
              [
                { id: "pending" as const, label: t("webStatusPending", "Pending"), icon: Clock },
                {
                  id: "approved" as const,
                  label: t("foundingAuthorBadge", "Verified Founding Author"),
                  icon: Award,
                },
                { id: "rejected" as const, label: t("webStatusRejected", "Rejected"), icon: XCircle },
              ] as const
            ).map((f) => {
              const Icon = f.icon;
              const active = statusFilter === f.id;
              return (
                <button
                  key={f.id}
                  type="button"
                  onClick={() => {
                    if (statusFilter !== f.id) {
                      setLoading(true);
                      setStatusFilter(f.id);
                    }
                  }}
                  className={`folio-btn !py-2 !px-3.5 !text-xs cursor-pointer ${
                    active ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <Icon className="h-3.5 w-3.5" />
                  <span>{f.label}</span>
                </button>
              );
            })}
          </div>
          <span className="folio-mono text-xs text-ink-muted">
            {t("webRecordsCount", "{count} records", { count: items.length })}
          </span>
        </div>

        {loading ? (
          <div className="py-10 flex items-center justify-center gap-2.5 text-sm text-ink-muted">
            <Loader2 className="h-4 w-4 animate-spin text-coral" />
            <span>{t("loading", "Loading...")}</span>
          </div>
        ) : items.length === 0 ? (
          <div className="py-10 text-center text-sm text-ink-muted">
            {t("foundingAuthorAdminEmpty", "No Founding Author applications in this filter.")}
          </div>
        ) : (
          <div className="space-y-4">
            {items.map((item) => {
              const createdLabel = item.createdAtMs
                ? formatLocaleDateTime(item.createdAtMs, locale, {
                    day: "numeric",
                    month: "short",
                    year: "numeric",
                    hour: "2-digit",
                    minute: "2-digit",
                  })
                : "";
              const cleanHandle = item.userUsername
                ? item.userUsername.startsWith("@")
                  ? item.userUsername
                  : `@${item.userUsername}`
                : "";

              return (
                <div
                  key={item.uid}
                  className="folio-bento-elevated p-4 sm:p-5 space-y-4"
                >
                  {/* Top Row: Applicant Identity + Actions */}
                  <div className="flex flex-wrap items-start justify-between gap-3">
                    <div className="flex items-center gap-3 min-w-0">
                      <div className="h-11 w-11 rounded-full overflow-hidden border border-border-subtle bg-card flex items-center justify-center shrink-0">
                        {item.userPic ? (
                          <SafeImg
                            src={item.userPic}
                            alt={item.userName || item.uid}
                            className="h-full w-full object-cover"
                            fallback={<UserIcon className="h-5 w-5 text-ink-muted" />}
                          />
                        ) : (
                          <UserIcon className="h-5 w-5 text-ink-muted" />
                        )}
                      </div>
                      <div className="min-w-0">
                        <div className="flex flex-wrap items-center gap-2">
                          <Link
                            prefetch={false}
                            href={`/user/${item.uid}`}
                            className="folio-display text-base font-bold text-ink-primary hover:text-coral truncate"
                          >
                            {item.userName || item.uid}
                          </Link>
                          {item.foundingNumber && (
                            <span className="inline-flex items-center gap-1 rounded-full border border-[#F59E0B]/55 bg-[#0E1017] px-2.5 py-0.5 folio-mono text-[10.5px] font-bold text-[#FCD34D]">
                              <Award className="h-3 w-3 text-[#F59E0B]" />
                              {t("foundingAuthorBadgeNum", "Founding Author #{num}", {
                                num: item.foundingNumber,
                              })}
                            </span>
                          )}
                          <span className="folio-badge !text-[10px]">
                            {t("foundingAuthorAdminAppliedFrom", "Source: {source}", {
                              source: item.appliedFrom || "web",
                            })}
                          </span>
                        </div>
                        <div className="folio-mono text-[11px] text-ink-muted truncate mt-0.5">
                          {[cleanHandle, item.userEmail, createdLabel]
                            .filter(Boolean)
                            .join(" · ")}
                        </div>
                      </div>
                    </div>

                    {/* Action Buttons */}
                    <div className="flex flex-wrap items-center gap-2 shrink-0">
                      {(statusFilter === "pending" || statusFilter === "rejected") && (
                        <button
                          type="button"
                          disabled={busy || quota.remainingSlots <= 0}
                          onClick={() => {
                            setReasonDraft("");
                            setModal({ action: "approve", item });
                          }}
                          className="folio-btn !py-1.5 !px-3.5 !text-xs bg-emerald-600 hover:bg-emerald-700 text-white cursor-pointer disabled:opacity-50"
                        >
                          <Check className="h-3.5 w-3.5" />
                          <span>{t("foundingAuthorAdminApprove", "Verify & Approve")}</span>
                        </button>
                      )}
                      {statusFilter === "pending" && (
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => {
                            setReasonDraft("");
                            setModal({ action: "reject", item });
                          }}
                          className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs !border-[var(--status-danger)]/45 !text-[var(--status-danger)] cursor-pointer"
                        >
                          <X className="h-3.5 w-3.5" />
                          <span>{t("foundingAuthorAdminReject", "Reject")}</span>
                        </button>
                      )}
                      {statusFilter === "approved" && (
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => {
                            setReasonDraft("");
                            setModal({ action: "revoke", item });
                          }}
                          className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs !border-[var(--status-danger)]/45 !text-[var(--status-danger)] cursor-pointer"
                        >
                          <ShieldOff className="h-3.5 w-3.5" />
                          <span>{t("foundingAuthorAdminRevoke", "Revoke Status")}</span>
                        </button>
                      )}
                    </div>
                  </div>

                  {/* Verification Evidence Grid */}
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-xs">
                    <div className="rounded-[12px] border border-border-subtle bg-card p-3 space-y-1">
                      <div className="folio-mono text-[10px] uppercase tracking-wider text-ink-muted">
                        {t("foundingAuthorFieldBooksLabel", "Previously Written Book(s) / Stories *")}
                      </div>
                      <p className="text-ink-primary whitespace-pre-line leading-relaxed">
                        {item.previousBooks || "—"}
                      </p>
                    </div>

                    <div className="rounded-[12px] border border-border-subtle bg-card p-3 space-y-2">
                      <div>
                        <div className="folio-mono text-[10px] uppercase tracking-wider text-ink-muted mb-1">
                          {t(
                            "foundingAuthorFieldPlatformsLabel",
                            "Platforms Where Your Books Are Published *"
                          )}
                        </div>
                        <div className="flex flex-wrap gap-1.5">
                          {item.publishedPlatforms.map((plat) => (
                            <span
                              key={plat}
                              className="rounded-full border border-border-subtle bg-elevated px-2 py-0.5 text-[11px] font-semibold text-ink-primary"
                            >
                              {plat}
                            </span>
                          ))}
                        </div>
                      </div>

                      <div>
                        <div className="folio-mono text-[10px] uppercase tracking-wider text-ink-muted mb-1">
                          {t("foundingAuthorFieldSocialsLabel", "Social Media Accounts *")}
                        </div>
                        <div className="flex flex-wrap gap-1.5">
                          {item.socialLinks.map((link) => {
                            const href = toClickableExternalHref(link);
                            return href ? (
                              <a
                                key={link}
                                href={href}
                                target="_blank"
                                rel="noopener noreferrer"
                                className="inline-flex items-center gap-1 rounded-md border border-coral/35 bg-[var(--signal-coral)]/8 px-2 py-0.5 text-[11px] font-semibold text-coral hover:underline"
                              >
                                <Globe className="h-3 w-3 shrink-0" />
                                <span className="truncate max-w-[200px]">{link}</span>
                                <ExternalLink className="h-2.5 w-2.5 shrink-0" />
                              </a>
                            ) : (
                              <span
                                key={link}
                                className="inline-flex items-center rounded-md border border-border-subtle bg-elevated px-2 py-0.5 text-[11px] font-medium text-ink-primary"
                              >
                                {link}
                              </span>
                            );
                          })}
                        </div>
                      </div>
                    </div>
                  </div>

                  {/* Print Book Sales URL & Author Note */}
                  {(item.printBookSalesUrl || item.authorNote || item.rejectionReason) && (
                    <div className="rounded-[12px] border border-border-subtle bg-card p-3 space-y-2 text-xs">
                      {item.printBookSalesUrl && (
                        <div className="flex flex-wrap items-center gap-1.5">
                          <span className="folio-mono text-[10px] uppercase tracking-wider text-ink-muted">
                            {t(
                              "foundingAuthorFieldPrintUrlLabel",
                              "Printed Book Sales Link (if published in print)"
                            )}
                            :
                          </span>
                          <a
                            href={item.printBookSalesUrl}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="inline-flex items-center gap-1 font-semibold text-coral hover:underline break-all"
                          >
                            <span>{item.printBookSalesUrl}</span>
                            <ExternalLink className="h-3 w-3 shrink-0" />
                          </a>
                        </div>
                      )}
                      {item.authorNote && (
                        <p className="text-ink-secondary whitespace-pre-line">
                          {item.authorNote}
                        </p>
                      )}
                      {item.rejectionReason && (
                        <p className="text-[var(--status-danger)] font-medium">
                          {item.rejectionReason}
                        </p>
                      )}
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        )}
      </div>

      {/* Inline Review Confirmation Modal */}
      {modal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleConfirmAction}
            className="folio-bento w-full max-w-md bg-card p-6 space-y-4"
          >
            <div className="flex items-start justify-between gap-3">
              <div className="flex items-center gap-2.5">
                {modal.action === "approve" ? (
                  <Award className="h-5 w-5 text-[#F59E0B] shrink-0" />
                ) : (
                  <AlertTriangle className="h-5 w-5 text-[var(--status-danger)] shrink-0" />
                )}
                <h3 className="folio-display text-lg font-bold text-ink-primary">
                  {modal.action === "approve"
                    ? t("foundingAuthorAdminApprove", "Verify & Approve")
                    : modal.action === "reject"
                      ? t("foundingAuthorAdminReject", "Reject")
                      : t("foundingAuthorAdminRevoke", "Revoke Status")}
                </h3>
              </div>
              <button
                type="button"
                onClick={() => setModal(null)}
                className="text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed">
              {modal.action === "approve"
                ? t(
                    "foundingAuthorAdminConfirmApprove",
                    "Approve this author as a Verified Founding Author? They will receive a permanent slot (out of 100), 0% Codex platform commission, and ad-free access."
                  )
                : modal.action === "revoke"
                  ? t(
                      "foundingAuthorAdminConfirmRevoke",
                      "Revoke Founding Author status from this user and free their slot?"
                    )
                  : modal.item.userName || modal.item.uid}
            </p>

            {(modal.action === "reject" || modal.action === "revoke") && (
              <textarea
                rows={3}
                maxLength={500}
                value={reasonDraft}
                onChange={(e) => setReasonDraft(e.target.value)}
                placeholder={t(
                  "foundingAuthorAdminRejectHint",
                  "Optional reason shown to the applicant..."
                )}
                className="w-full rounded-[12px] border border-border-subtle bg-canvas px-3 py-2.5 text-xs sm:text-sm text-ink-primary focus:border-coral focus:outline-none"
              />
            )}

            <div className="flex justify-end gap-2 pt-1">
              <button
                type="button"
                disabled={busy}
                onClick={() => setModal(null)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={busy}
                className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
                  modal.action === "approve"
                    ? "bg-emerald-600 hover:bg-emerald-700 text-white"
                    : "bg-[var(--status-danger)] hover:opacity-90 text-white"
                }`}
              >
                {busy ? (
                  <Loader2 className="h-3.5 w-3.5 animate-spin" />
                ) : modal.action === "approve" ? (
                  t("foundingAuthorAdminApprove", "Verify & Approve")
                ) : modal.action === "reject" ? (
                  t("foundingAuthorAdminReject", "Reject")
                ) : (
                  t("foundingAuthorAdminRevoke", "Revoke Status")
                )}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
