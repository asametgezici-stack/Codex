"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  collection,
  deleteDoc,
  doc,
  getDocs,
  limit,
  orderBy,
  query,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  AlertTriangle,
  Archive,
  Ban,
  Check,
  ExternalLink,
  EyeOff,
  RefreshCw,
  RotateCcw,
  ShieldAlert,
  Tag,
  Trash2,
  X,
} from "lucide-react";
import { db, functions } from "@/lib/firebase-client";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";

type Row = Record<string, unknown> & { id: string };

type ModerateAction =
  | "hide"
  | "restore"
  | "resolve"
  | "dismiss"
  | "delete_report"
  | "warn_user";

type ReportLabelTag = "" | "dmca" | "ban_appeal" | "spam" | "harassment";

const MODERATABLE_CONTENT_TYPES = new Set([
  "story",
  "discussion",
  "discussion_post",
  "post",
  "teaser",
  "story_teaser",
  "book_club",
  "club",
  "channel",
  "chapter",
  "comment",
  "message",
]);

function normalizeTargetType(row: Row): string {
  return String(row.targetType || row.type || "story")
    .trim()
    .toLowerCase();
}

function isModeratableContent(row: Row): boolean {
  const rawType = normalizeTargetType(row);
  if (!MODERATABLE_CONTENT_TYPES.has(rawType)) return false;
  const targetId = String(row.targetId || row.storyId || row.postId || "").trim();
  if (!targetId) return false;
  if (rawType === "chapter") return Boolean(String(row.storyId || "").trim());
  if (rawType === "comment") {
    return Boolean(
      (String(row.storyId || "").trim() && String(row.chapterId || "").trim()) ||
        String(row.discussionId || "").trim()
    );
  }
  if (rawType === "message") return Boolean(String(row.channelId || "").trim());
  return true;
}

function resolveReportedUserId(row: Row): string {
  const direct = String(
    row.reportedUserId || row.targetUserId || row.authorId || ""
  ).trim();
  if (direct) return direct;
  const rawType = normalizeTargetType(row);
  if (rawType === "user" || rawType === "profile") {
    return String(row.targetId || "").trim();
  }
  return "";
}

function resolveTargetHref(row: Row): string | null {
  const rawType = normalizeTargetType(row);
  const targetId = String(row.targetId || row.storyId || row.postId || "").trim();
  const storyId = String(row.storyId || "").trim();
  const discussionId = String(row.discussionId || "").trim();
  const channelId = String(row.channelId || "").trim();

  if (rawType === "story" && targetId) return `/story/${targetId}`;
  if (rawType === "chapter" && storyId) return `/story/${storyId}`;
  if (
    (rawType === "discussion" || rawType === "discussion_post" || rawType === "post") &&
    targetId
  ) {
    return `/discussion/${targetId}`;
  }
  if (rawType === "comment" && discussionId) return `/discussion/${discussionId}`;
  if (rawType === "comment" && storyId) return `/story/${storyId}`;
  if ((rawType === "channel" || rawType === "book_club" || rawType === "club") && targetId) {
    return `/clubs/${targetId}`;
  }
  if (rawType === "message" && channelId) return `/clubs/${channelId}`;
  if ((rawType === "user" || rawType === "profile") && targetId) return `/user/${targetId}`;
  return null;
}

export function WebAdminReportsModerationPanel({
  onMutated,
}: {
  onMutated?: () => void;
}) {
  const { user } = useAuth();
  const { t } = useI18n();
  const [view, setView] = useState<"reports" | "archives">("reports");
  const [filter, setFilter] = useState<
    "pending" | "urgent" | "dmca" | "ban_appeal" | "resolved" | "dismissed" | "all"
  >("pending");
  const [reports, setReports] = useState<Row[]>([]);
  const [archives, setArchives] = useState<Row[]>([]);
  const [loadingReports, setLoadingReports] = useState(true);
  const [loadingArchives, setLoadingArchives] = useState(false);
  const archivesLoadedRef = useRef(false);
  const [busyId, setBusyId] = useState<string | null>(null);
  const [feedback, setFeedback] = useState("");
  const [labelDrafts, setLabelDrafts] = useState<Record<string, ReportLabelTag>>({});
  const [noteDrafts, setNoteDrafts] = useState<Record<string, string>>({});

  // Inline Folio Modals (Warn / Ban / Delete)
  const [banModalReport, setBanModalReport] = useState<Row | null>(null);
  const [banDays, setBanDays] = useState(7);
  const [banReason, setBanReason] = useState("");
  const [deleteConfirm, setDeleteConfirm] = useState<{
    kind: "report" | "archive";
    id: string;
    label: string;
  } | null>(null);

  const loadReports = useCallback(async () => {
    setLoadingReports(true);
    try {
      const repSnap = await getDocs(
        query(collection(db, "reports"), orderBy("createdAt", "desc"), limit(80))
      ).catch(() => getDocs(query(collection(db, "reports"), limit(80))));
      setReports(repSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : String(err));
    } finally {
      setLoadingReports(false);
    }
  }, []);

  const loadArchives = useCallback(async () => {
    setLoadingArchives(true);
    try {
      const arcSnap = await getDocs(
        query(collection(db, "moderation_archives"), orderBy("archivedAt", "desc"), limit(60))
      ).catch(() => getDocs(query(collection(db, "moderation_archives"), limit(60))));
      setArchives(arcSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      archivesLoadedRef.current = true;
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : String(err));
    } finally {
      setLoadingArchives(false);
    }
  }, []);

  useEffect(() => {
    void loadReports();
  }, [loadReports]);

  useEffect(() => {
    if (view === "archives" && !archivesLoadedRef.current) {
      void loadArchives();
    }
  }, [view, loadArchives]);

  const sortedReports = useMemo(() => {
    return [...reports]
      .filter((r) => {
        const st = String(r.status || "pending").toLowerCase();
        const urgent = r.autoQuarantined === true || r.priority === "urgent";
        const tag = String(r.labelTag || "").toLowerCase();
        if (filter === "urgent") return urgent;
        if (filter === "dmca") return tag === "dmca";
        if (filter === "ban_appeal") return tag === "ban_appeal";
        if (filter === "all") return true;
        return st === filter;
      })
      .sort((a, b) => {
        const ua = a.autoQuarantined === true || a.priority === "urgent" ? 1 : 0;
        const ub = b.autoQuarantined === true || b.priority === "urgent" ? 1 : 0;
        return ub - ua;
      });
  }, [reports, filter]);

  const urgentCount = useMemo(
    () => reports.filter((r) => r.autoQuarantined === true || r.priority === "urgent").length,
    [reports]
  );

  const callModerateReport = async (
    rep: Row,
    action: ModerateAction,
    overrides?: { note?: string; labelTag?: string }
  ) => {
    setBusyId(rep.id);
    setFeedback("");
    const note = (overrides?.note ?? noteDrafts[rep.id] ?? "").trim();
    const labelTag = (
      overrides?.labelTag ??
      labelDrafts[rep.id] ??
      String(rep.labelTag || "")
    ).trim();

    try {
      const fn = httpsCallable<
        { reportId: string; action: ModerateAction; note?: string; labelTag?: string },
        { success: boolean; action: string; targetId?: string }
      >(functions, "adminModerateReport");

      await fn({
        reportId: rep.id,
        action,
        ...(note ? { note } : {}),
        ...(labelTag ? { labelTag } : {}),
      });

      // Optimistic local state update (no full reload leak)
      if (action === "delete_report") {
        setReports((prev) => prev.filter((x) => x.id !== rep.id));
        setFeedback(t("success", "Report deleted & audited."));
      } else {
        const nextStatus = action === "dismiss" ? "dismissed" : "resolved";
        const nextModAction =
          action === "hide"
            ? "hidden"
            : action === "restore"
              ? "restored"
              : action === "warn_user"
                ? "warned"
                : String(rep.moderationAction || "");

        setReports((prev) =>
          prev.map((x) =>
            x.id === rep.id
              ? {
                  ...x,
                  status: nextStatus,
                  moderationAction: nextModAction || x.moderationAction,
                  autoQuarantined: action === "restore" ? false : x.autoQuarantined,
                  ...(labelTag ? { labelTag } : {}),
                  ...(note ? { moderationNote: note } : {}),
                }
              : x
          )
        );

        if (action === "hide") {
          setFeedback(t("adminContentHiddenArchived", "Content hidden, archived & audited."));
          archivesLoadedRef.current = false;
        } else if (action === "restore") {
          setFeedback(
            t("adminContentRestored", "Content restored from quarantine with previous state.")
          );
          archivesLoadedRef.current = false;
        } else if (action === "warn_user") {
          setFeedback(t("webAdminUserWarnedMsg", "Warning sent to user & logged."));
        } else if (action === "dismiss") {
          setFeedback(t("dismissed", "Report dismissed & audited."));
        } else {
          setFeedback(t("resolved", "Report resolved & audited."));
        }
      }

      onMutated?.();
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : String(err));
    } finally {
      setBusyId(null);
    }
  };

  const handleBanFromReport = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!banModalReport) return;
    const targetUid = resolveReportedUserId(banModalReport);
    if (!targetUid) {
      setFeedback(t("webAdminNoTargetUserErr", "No target user UID found on this report."));
      return;
    }
    if (user?.uid && targetUid === user.uid) {
      setFeedback(t("webAdminSelfActionBlocked", "You cannot ban your own account."));
      return;
    }

    setBusyId(banModalReport.id);
    setFeedback("");
    const finalReason =
      banReason.trim() ||
      noteDrafts[banModalReport.id]?.trim() ||
      String(banModalReport.reason || "Moderation report violation");
    const labelTag = (
      labelDrafts[banModalReport.id] ?? String(banModalReport.labelTag || "")
    ).trim();

    try {
      const banFn = httpsCallable<
        { targetUid: string; isBanned: boolean; suspendDays: number; reason: string },
        { success: boolean }
      >(functions, "adminSetUserBanStatus");
      await banFn({
        targetUid,
        isBanned: true,
        suspendDays: banDays,
        reason: finalReason,
      });

      // Resolve & audit the associated report server-side as well
      const modFn = httpsCallable(functions, "adminModerateReport");
      await modFn({
        reportId: banModalReport.id,
        action: "resolve",
        note: `${banDays > 0 ? `Suspended ${banDays}d` : "Banned permanently"}: ${finalReason}`,
        ...(labelTag ? { labelTag } : {}),
      });

      setReports((prev) =>
        prev.map((x) =>
          x.id === banModalReport.id
            ? {
                ...x,
                status: "resolved",
                moderationAction: "banned",
                ...(labelTag ? { labelTag } : {}),
                moderationNote: finalReason,
              }
            : x
        )
      );

      setFeedback(
        banDays > 0
          ? t("webAdminUserSuspendedMsg", "Account suspended & Auth revoked.")
          : t("webAdminUserBannedMsg", "User permanently banned & report resolved.")
      );
      setBanModalReport(null);
      setBanReason("");
      onMutated?.();
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : String(err));
    } finally {
      setBusyId(null);
    }
  };

  const restoreArchiveEntry = async (arc: Row) => {
    const reportId = String(arc.reportId || "").trim();
    if (!reportId) {
      setFeedback(
        t(
          "webAdminArchiveMissingReportId",
          "This legacy archive entry has no linked reportId for server restore."
        )
      );
      return;
    }
    setBusyId(arc.id);
    setFeedback("");
    try {
      const fn = httpsCallable<
        { reportId: string; action: "restore" },
        { success: boolean }
      >(functions, "adminModerateReport");
      await fn({ reportId, action: "restore" });
      setArchives((prev) => prev.filter((x) => x.id !== arc.id));
      setReports((prev) =>
        prev.map((r) =>
          r.id === reportId
            ? { ...r, status: "resolved", moderationAction: "restored", autoQuarantined: false }
            : r
        )
      );
      setFeedback(
        t("adminContentRestored", "Content restored from archive with previous state.")
      );
      onMutated?.();
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : String(err));
    } finally {
      setBusyId(null);
    }
  };

  const confirmDelete = async () => {
    if (!deleteConfirm) return;
    setBusyId(deleteConfirm.id);
    setFeedback("");
    try {
      if (deleteConfirm.kind === "report") {
        const fn = httpsCallable(functions, "adminModerateReport");
        await fn({ reportId: deleteConfirm.id, action: "delete_report" });
        setReports((prev) => prev.filter((x) => x.id !== deleteConfirm.id));
        setFeedback(t("success", "Report deleted & audited."));
      } else {
        await deleteDoc(doc(db, "moderation_archives", deleteConfirm.id));
        setArchives((prev) => prev.filter((x) => x.id !== deleteConfirm.id));
        setFeedback(t("success", "Archive entry deleted."));
      }
      setDeleteConfirm(null);
      onMutated?.();
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : String(err));
    } finally {
      setBusyId(null);
    }
  };

  return (
    <div className="folio-bento p-6 space-y-5">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-2">
          <ShieldAlert className="h-5 w-5 text-coral" />
          <h2 className="folio-display text-xl font-bold">
            {t("report", "Report")} & {t("adminModerationArchiveTitle", "Moderation Archive")}
          </h2>
        </div>

        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={() => setView("reports")}
            className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer ${
              view === "reports" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t("report", "Reports")} ({reports.length})
          </button>
          <button
            type="button"
            onClick={() => setView("archives")}
            className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer inline-flex items-center gap-1.5 ${
              view === "archives" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            <Archive className="h-3.5 w-3.5" />
            {t("adminModerationArchiveTitle", "Archive")}
            {archivesLoadedRef.current ? ` (${archives.length})` : ""}
          </button>
          <button
            type="button"
            onClick={() => (view === "reports" ? loadReports() : loadArchives())}
            className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
            title={t("refresh", "Refresh")}
          >
            <RefreshCw
              className={`h-3.5 w-3.5 ${
                loadingReports || loadingArchives ? "animate-spin" : ""
              }`}
            />
          </button>
        </div>
      </div>

      {feedback && (
        <div className="rounded-[12px] border border-petrol/40 bg-petrol/10 px-3.5 py-2 text-xs font-semibold text-petrol flex items-center justify-between gap-2">
          <span>{feedback}</span>
          <button type="button" onClick={() => setFeedback("")} className="cursor-pointer">
            <X className="h-3.5 w-3.5" />
          </button>
        </div>
      )}

      {view === "reports" ? (
        <>
          <div className="flex flex-wrap gap-2">
            {(
              [
                ["pending", t("pending", "Pending")],
                [
                  "urgent",
                  `${t("adminAutoQuarantineBadge", "URGENT / QUARANTINE")} (${urgentCount})`,
                ],
                ["dmca", "DMCA"],
                ["ban_appeal", t("webAdminBanAppealTag", "Ban Appeal")],
                ["resolved", t("resolved", "Resolved")],
                ["dismissed", t("dismissed", "Dismissed")],
                ["all", t("all", "All")],
              ] as const
            ).map(([key, label]) => (
              <button
                key={key}
                type="button"
                onClick={() => setFilter(key)}
                className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer ${
                  filter === key
                    ? "bg-ink-primary text-canvas border-ink-primary"
                    : "border-border-subtle bg-elevated text-ink-secondary"
                }`}
              >
                {label}
              </button>
            ))}
          </div>

          {loadingReports ? (
            <div className="space-y-2 py-4">
              {[1, 2, 3].map((n) => (
                <div key={n} className="h-20 rounded-[14px] bg-elevated animate-pulse" />
              ))}
            </div>
          ) : (
            <div className="divide-y divide-border-subtle">
              {sortedReports.length === 0 ? (
                <p className="py-8 text-center text-xs text-ink-muted">
                  {t("noResults", "No results")}
                </p>
              ) : (
                sortedReports.map((rep) => {
                  const isUrgent = rep.autoQuarantined === true || rep.priority === "urgent";
                  const rawType = normalizeTargetType(rep);
                  const targetId = String(
                    rep.targetId || rep.storyId || rep.postId || ""
                  ).trim();
                  const canHideRestore = isModeratableContent(rep);
                  const reportedUid = resolveReportedUserId(rep);
                  const href = resolveTargetHref(rep);
                  const isBusy = busyId === rep.id;
                  const currentTag = (
                    labelDrafts[rep.id] ?? String(rep.labelTag || "")
                  ) as ReportLabelTag;
                  const currentNote = noteDrafts[rep.id] ?? "";
                  const isHiddenAction =
                    rep.moderationAction === "hidden" || isUrgent;

                  return (
                    <div key={rep.id} className="py-4 space-y-2.5 text-xs">
                      <div className="flex flex-wrap items-center gap-2">
                        {isUrgent && (
                          <span className="inline-flex items-center gap-1 rounded-full bg-red-500 px-2.5 py-0.5 folio-mono text-[10px] font-extrabold text-white">
                            <AlertTriangle className="h-3 w-3" />
                            {t("adminAutoQuarantineBadge", "AUTO-QUARANTINED")}
                            {typeof rep.uniqueReporterCount === "number"
                              ? ` (${rep.uniqueReporterCount})`
                              : ""}
                          </span>
                        )}
                        <span className="rounded bg-elevated px-2 py-0.5 folio-mono text-[10px] uppercase font-bold">
                          {rawType}
                        </span>
                        {Boolean(rep.labelTag) && (
                          <span className="inline-flex items-center gap-1 rounded-full bg-coral/15 px-2 py-0.5 folio-mono text-[10px] font-bold uppercase text-coral">
                            <Tag className="h-2.5 w-2.5" />
                            {String(rep.labelTag)}
                          </span>
                        )}
                        <span className="font-bold text-ink-primary">
                          {String(rep.targetName || targetId || rep.id)}
                        </span>
                        <span className="ms-auto folio-mono text-[10px] text-ink-muted uppercase">
                          {String(rep.status || "pending")}
                          {rep.moderationAction ? ` · ${String(rep.moderationAction)}` : ""}
                        </span>
                      </div>

                      <p className="text-ink-secondary">
                        <strong>{String(rep.reason || "Report")}:</strong>{" "}
                        {String(rep.details || rep.description || rep.text || "")}
                      </p>

                      {(rep.storyId || rep.chapterId || rep.discussionId || rep.channelId) ? (
                        <div className="folio-mono text-[10px] text-ink-muted flex flex-wrap gap-2">
                          {Boolean(rep.storyId) && <span>story: {String(rep.storyId)}</span>}
                          {Boolean(rep.chapterId) && <span>chapter: {String(rep.chapterId)}</span>}
                          {Boolean(rep.discussionId) && (
                            <span>discussion: {String(rep.discussionId)}</span>
                          )}
                          {Boolean(rep.channelId) && <span>channel: {String(rep.channelId)}</span>}
                          {reportedUid && <span>user: {reportedUid}</span>}
                        </div>
                      ) : null}

                      {typeof rep.moderationNote === "string" && rep.moderationNote.trim() && (
                        <div className="rounded-lg bg-elevated/70 px-2.5 py-1.5 text-[11px] text-ink-secondary">
                          <strong>{t("webAdminModerationNote", "Note")}:</strong>{" "}
                          {rep.moderationNote}
                        </div>
                      )}

                      {/* Label Tag + Moderation Note Inputs */}
                      <div className="flex flex-wrap items-center gap-2">
                        <select
                          value={currentTag}
                          onChange={(e) =>
                            setLabelDrafts((prev) => ({
                              ...prev,
                              [rep.id]: e.target.value as ReportLabelTag,
                            }))
                          }
                          aria-label="Report Label Tag"
                          className="h-8 rounded-lg border border-border-subtle bg-canvas px-2 text-[11px] folio-mono"
                        >
                          <option value="">No Tag</option>
                          <option value="dmca">DMCA / Copyright</option>
                          <option value="ban_appeal">Ban Appeal</option>
                          <option value="spam">Spam</option>
                          <option value="harassment">Harassment</option>
                        </select>
                        <input
                          type="text"
                          value={currentNote}
                          onChange={(e) =>
                            setNoteDrafts((prev) => ({ ...prev, [rep.id]: e.target.value }))
                          }
                          placeholder={t(
                            "webAdminModerationNotePlaceholder",
                            "Optional moderation note / warning reason..."
                          )}
                          className="h-8 flex-1 min-w-[180px] rounded-lg border border-border-subtle bg-canvas px-2.5 text-[11px]"
                        />
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        {href && (
                          <Link
                            prefetch={false}
                            href={href}
                            target="_blank"
                            className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated inline-flex items-center gap-1 font-semibold"
                          >
                            <ExternalLink className="h-3 w-3" />
                            {t("popupInspectNow", "Inspect")}
                          </Link>
                        )}
                        {canHideRestore && (
                          <>
                            <button
                              type="button"
                              disabled={isBusy}
                              onClick={() => callModerateReport(rep, "hide")}
                              className="rounded-lg border border-red-500/40 bg-red-500/10 px-2.5 py-1 text-red-500 font-semibold hover:bg-red-500/20 cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                            >
                              <EyeOff className="h-3 w-3" />
                              {t("adminHideAndArchiveBtn", "Hide & Archive")}
                            </button>
                            {isHiddenAction && (
                              <button
                                type="button"
                                disabled={isBusy}
                                onClick={() => callModerateReport(rep, "restore")}
                                className="rounded-lg border border-emerald-500/40 bg-emerald-500/10 px-2.5 py-1 text-emerald-600 dark:text-emerald-400 font-semibold hover:bg-emerald-500/20 cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                              >
                                <RotateCcw className="h-3 w-3" />
                                {t("adminRestoreQuarantineBtn", "Restore Content")}
                              </button>
                            )}
                          </>
                        )}
                        {reportedUid && (
                          <>
                            <button
                              type="button"
                              disabled={isBusy}
                              onClick={() => callModerateReport(rep, "warn_user")}
                              className="rounded-lg border border-amber-500/40 bg-amber-500/10 px-2.5 py-1 text-amber-600 dark:text-amber-400 font-semibold hover:bg-amber-500/20 cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                            >
                              <AlertTriangle className="h-3 w-3" />
                              {t("webAdminWarnUserBtn", "Warn User")}
                            </button>
                            <button
                              type="button"
                              disabled={isBusy}
                              onClick={() => {
                                setBanModalReport(rep);
                                setBanDays(7);
                                setBanReason(
                                  currentNote || String(rep.reason || "Community guidelines violation")
                                );
                              }}
                              className="rounded-lg border border-red-600/50 bg-red-600/10 px-2.5 py-1 text-red-600 dark:text-red-400 font-semibold hover:bg-red-600/20 cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                            >
                              <Ban className="h-3 w-3" />
                              {t("webAdminBanUserBtn", "Ban User")}
                            </button>
                          </>
                        )}
                        <button
                          type="button"
                          disabled={isBusy}
                          onClick={() => callModerateReport(rep, "resolve")}
                          className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                        >
                          <Check className="h-3 w-3 text-emerald-500" />
                          {t("resolved", "Resolve")}
                        </button>
                        <button
                          type="button"
                          disabled={isBusy}
                          onClick={() => callModerateReport(rep, "dismiss")}
                          className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                        >
                          <X className="h-3 w-3" />
                          {t("dismissed", "Dismiss")}
                        </button>
                        <button
                          type="button"
                          disabled={isBusy}
                          onClick={() =>
                            setDeleteConfirm({
                              kind: "report",
                              id: rep.id,
                              label: String(rep.targetName || targetId || rep.id),
                            })
                          }
                          className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 hover:bg-red-500/10 cursor-pointer disabled:opacity-50"
                          title={t("delete", "Delete")}
                        >
                          <Trash2 className="h-3 w-3" />
                        </button>
                      </div>
                    </div>
                  );
                })
              )}
            </div>
          )}
        </>
      ) : loadingArchives ? (
        <div className="space-y-2 py-4">
          {[1, 2].map((n) => (
            <div key={n} className="h-16 rounded-[14px] bg-elevated animate-pulse" />
          ))}
        </div>
      ) : (
        <div className="divide-y divide-border-subtle">
          {archives.length === 0 ? (
            <p className="py-8 text-center text-xs text-ink-muted">
              {t("noResults", "No archived items")}
            </p>
          ) : (
            archives.map((arc) => {
              const rawType = String(arc.targetType || "story");
              const targetId = String(arc.targetId || "");
              const restored = arc.restored === true;
              const hasReportId = Boolean(String(arc.reportId || "").trim());
              return (
                <div
                  key={arc.id}
                  className="py-3.5 flex flex-wrap items-center justify-between gap-3 text-xs"
                >
                  <div className="min-w-0 flex-1 space-y-0.5">
                    <div className="font-bold text-ink-primary flex flex-wrap items-center gap-2">
                      <span className="rounded bg-elevated px-2 py-0.5 folio-mono text-[10px] uppercase">
                        {rawType}
                      </span>
                      {Boolean(arc.labelTag) && (
                        <span className="rounded-full bg-coral/15 px-2 py-0.5 folio-mono text-[10px] uppercase text-coral">
                          {String(arc.labelTag)}
                        </span>
                      )}
                      <span className="truncate">
                        {String(arc.title || targetId || arc.id)}
                      </span>
                      {restored && (
                        <span className="rounded bg-emerald-500/15 px-1.5 py-0.5 text-[10px] text-emerald-500">
                          RESTORED
                        </span>
                      )}
                    </div>
                    <div className="text-ink-secondary">{String(arc.reason || "")}</div>
                    {Boolean(arc.targetPath) && (
                      <div className="folio-mono text-[10px] text-ink-muted">
                        {String(arc.targetPath)}
                      </div>
                    )}
                  </div>
                  <div className="flex items-center gap-2">
                    {!restored && hasReportId && (
                      <button
                        type="button"
                        disabled={busyId === arc.id}
                        onClick={() => restoreArchiveEntry(arc)}
                        className="rounded-lg border border-emerald-500/40 bg-emerald-500/10 px-2.5 py-1 text-emerald-600 dark:text-emerald-400 font-semibold cursor-pointer inline-flex items-center gap-1 disabled:opacity-50"
                      >
                        <RotateCcw className="h-3 w-3" />
                        {t("adminRestoreQuarantineBtn", "Restore")}
                      </button>
                    )}
                    <button
                      type="button"
                      disabled={busyId === arc.id}
                      onClick={() =>
                        setDeleteConfirm({
                          kind: "archive",
                          id: arc.id,
                          label: String(arc.title || targetId || arc.id),
                        })
                      }
                      className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 hover:bg-red-500/10 cursor-pointer"
                    >
                      <Trash2 className="h-3 w-3" />
                    </button>
                  </div>
                </div>
              );
            })
          )}
        </div>
      )}

      {/* Inline Folio Ban User Modal */}
      {banModalReport && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleBanFromReport} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2 text-red-500">
                <Ban className="h-5 w-5" />
                <h3 className="folio-display text-lg font-bold">
                  {t("webAdminBanUserTitle", "Ban / Suspend Reported User")}
                </h3>
              </div>
              <button
                type="button"
                onClick={() => setBanModalReport(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="folio-mono text-xs text-ink-muted">
              UID: {resolveReportedUserId(banModalReport)}
            </div>
            <div className="space-y-2 text-xs">
              <label className="block font-semibold text-ink-secondary">
                {t("webAdminSuspendDuration", "Suspension Duration")}
              </label>
              <select
                value={banDays}
                onChange={(e) => setBanDays(Number(e.target.value))}
                className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3"
              >
                <option value={3}>3 Days</option>
                <option value={7}>7 Days</option>
                <option value={30}>30 Days</option>
                <option value={0}>Permanent Ban (Auth Disabled)</option>
              </select>
              <label className="block font-semibold text-ink-secondary pt-1">
                {t("reason", "Reason")}
              </label>
              <textarea
                rows={2}
                required
                value={banReason}
                onChange={(e) => setBanReason(e.target.value)}
                className="w-full rounded-[10px] border border-border-subtle bg-canvas p-2.5"
              />
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setBanModalReport(null)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={busyId === banModalReport.id}
                className="folio-btn !bg-red-600 !text-white hover:!bg-red-700 !py-2 !px-4 !text-xs cursor-pointer"
              >
                {busyId === banModalReport.id ? "..." : t("webAdminBanUserBtn", "Apply Ban")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Inline Folio Delete Confirmation Modal */}
      {deleteConfirm && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between gap-2">
              <h3 className="folio-display text-lg font-bold text-[var(--status-danger)]">
                {t("delete", "Confirm Deletion")}
              </h3>
              <button
                type="button"
                onClick={() => setDeleteConfirm(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {deleteConfirm.kind === "report"
                ? t(
                    "webAdminConfirmDeleteReport",
                    "Permanently delete this report (audited server-side)?"
                  )
                : t(
                    "webAdminConfirmDeleteArchive",
                    "Delete this moderation archive record?"
                  )}
            </p>
            <div className="rounded-[10px] border border-border-subtle bg-elevated/60 p-2.5 folio-mono text-xs truncate">
              {deleteConfirm.label}
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setDeleteConfirm(null)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={busyId === deleteConfirm.id}
                onClick={confirmDelete}
                className="folio-btn !bg-red-600 !text-white hover:!bg-red-700 !py-2 !px-4 !text-xs cursor-pointer"
              >
                {busyId === deleteConfirm.id ? "..." : t("delete", "Delete")}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
