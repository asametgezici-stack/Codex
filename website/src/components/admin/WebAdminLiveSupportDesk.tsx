"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  limitToLast,
  onSnapshot,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  ArrowRightLeft,
  CheckCircle2,
  Headphones,
  Loader2,
  RefreshCw,
  Send,
  ShieldCheck,
  UserCheck,
  UserSearch,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { db, functions } from "@/lib/firebase-client";
import {
  ACTIVE_TICKET_STATUSES,
  getSupportCategoryLabel,
  getSupportStatusLabel,
  StaffAccess,
  SupportCategory,
  VALID_SUPPORT_CATEGORIES,
} from "@/lib/admin-rbac";

interface TicketSummary {
  id: string;
  userId: string;
  userName: string;
  userUsername: string;
  category: string;
  subject: string;
  status: string;
  assignedAdminId: string | null;
  assignedAdminName: string | null;
  lastMessageText: string;
  platform: string;
  unreadByAdmin: boolean;
}

interface TicketMsg {
  id: string;
  senderId: string;
  senderRole: string;
  senderName: string;
  text: string;
}

export function WebAdminLiveSupportDesk({
  staffAccess,
  initialTicketId = "",
}: {
  staffAccess: StaffAccess;
  initialTicketId?: string;
}) {
  const { user } = useAuth();
  const { t } = useI18n();

  const [queueFilter, setQueueFilter] = useState<"waiting" | "mine" | "closed">(
    "waiting"
  );
  const [catFilter, setCatFilter] = useState<string>("all");
  const [tickets, setTickets] = useState<TicketSummary[]>([]);
  const [loadingList, setLoadingList] = useState(true);

  const [selectedId, setSelectedId] = useState<string>(initialTicketId);
  const [selectedLive, setSelectedLive] = useState<TicketSummary | null>(null);
  const [messages, setMessages] = useState<TicketMsg[]>([]);
  const [replyText, setReplyText] = useState("");
  const [sending, setSending] = useState(false);
  const [actionBusy, setActionBusy] = useState(false);
  const [transferOpen, setTransferOpen] = useState(false);
  const [notice, setNotice] = useState<{ type: "ok" | "err"; text: string } | null>(
    null
  );

  // Scoped Requester Diagnostics state (from audited `getSupportTicketContext`)
  const [contextData, setContextData] = useState<Record<string, unknown> | null>(
    null
  );
  const [loadingContext, setLoadingContext] = useState(false);

  const msgEndRef = useRef<HTMLDivElement | null>(null);

  const allowedCats = staffAccess.effectiveSupportCategories;

  const loadQueue = useCallback(async () => {
    if (!user) return;
    setLoadingList(true);
    try {
      const col = collection(db, "support_tickets");
      let q;
      if (staffAccess.isSuperAdmin) {
        if (queueFilter === "waiting") {
          q = query(
            col,
            where("status", "in", ["waiting", "in_progress", "waiting_user"]),
            orderBy("updatedAt", "desc"),
            limit(50)
          );
        } else if (queueFilter === "mine") {
          q = query(
            col,
            where("assignedAdminId", "==", user.uid),
            where("status", "in", ["in_progress", "waiting_user"]),
            orderBy("updatedAt", "desc"),
            limit(40)
          );
        } else {
          q = query(
            col,
            where("status", "in", ["resolved", "closed"]),
            orderBy("updatedAt", "desc"),
            limit(40)
          );
        }
      } else {
        // Non-super-admin MUST filter by their authorized categories (enforced by Firestore Rules!)
        const targetCats =
          catFilter !== "all" && allowedCats.includes(catFilter as SupportCategory)
            ? [catFilter]
            : allowedCats.slice(0, 10);
        if (targetCats.length === 0) {
          setTickets([]);
          setLoadingList(false);
          return;
        }
        if (queueFilter === "mine") {
          q = query(
            col,
            where("category", "in", targetCats),
            where("assignedAdminId", "==", user.uid),
            limit(40)
          );
        } else {
          q = query(
            col,
            where("category", "in", targetCats),
            orderBy("updatedAt", "desc"),
            limit(60)
          );
        }
      }

      const snap = await getDocs(q);
      const parsed: TicketSummary[] = snap.docs.map((d) => {
        const data = d.data();
        return {
          id: d.id,
          userId: String(data.userId || ""),
          userName: String(data.userName || "Codex User"),
          userUsername: String(data.userUsername || ""),
          category: String(data.category || "general"),
          subject: String(data.subject || ""),
          status: String(data.status || "waiting"),
          assignedAdminId: data.assignedAdminId
            ? String(data.assignedAdminId)
            : null,
          assignedAdminName: data.assignedAdminName
            ? String(data.assignedAdminName)
            : null,
          lastMessageText: String(data.lastMessageText || ""),
          platform: String(data.platform || "web"),
          unreadByAdmin: data.unreadByAdmin === true,
        };
      });

      const filtered = parsed.filter((tk) => {
        if (catFilter !== "all" && tk.category !== catFilter) return false;
        if (queueFilter === "waiting") {
          return (ACTIVE_TICKET_STATUSES as readonly string[]).includes(tk.status);
        }
        if (queueFilter === "mine") {
          return (
            tk.assignedAdminId === user.uid &&
            (ACTIVE_TICKET_STATUSES as readonly string[]).includes(tk.status)
          );
        }
        return tk.status === "resolved" || tk.status === "closed";
      });
      setTickets(filtered);
    } catch (err) {
      setNotice({
        type: "err",
        text: err instanceof Error ? err.message : "Could not load support queue.",
      });
    } finally {
      setLoadingList(false);
    }
  }, [user, staffAccess.isSuperAdmin, allowedCats, queueFilter, catFilter]);

  useEffect(() => {
    loadQueue();
  }, [loadQueue]);

  // Listen ONLY to an active selected ticket; closed tickets use zero-listener one-shot getDocs
  const [internalNotes, setInternalNotes] = useState<
    Array<{ id: string; senderName: string; text: string }>
  >([]);
  const [noteMode, setNoteMode] = useState(false);

  useEffect(() => {
    setContextData(null);
    setInternalNotes([]);
    setNoteMode(false);
    if (!selectedId) {
      setSelectedLive(null);
      setMessages([]);
      return;
    }

    let cancelled = false;
    let unsubT: (() => void) | null = null;
    let unsubM: (() => void) | null = null;

    const loadInternalNotes = () => {
      getDocs(
        query(
          collection(db, "support_tickets", selectedId, "internal_notes"),
          orderBy("createdAt", "asc"),
          limitToLast(30)
        )
      )
        .then((nSnap) => {
          if (cancelled) return;
          setInternalNotes(
            nSnap.docs.map((d) => ({
              id: d.id,
              senderName: String(d.data().senderName || "Staff"),
              text: String(d.data().text || ""),
            }))
          );
        })
        .catch(() => {});
    };
    loadInternalNotes();

    const summary = tickets.find((tk) => tk.id === selectedId);
    const isAlreadyClosed =
      summary && !(ACTIVE_TICKET_STATUSES as readonly string[]).includes(summary.status);

    if (isAlreadyClosed) {
      Promise.all([
        getDoc(doc(db, "support_tickets", selectedId)),
        getDocs(
          query(
            collection(db, "support_tickets", selectedId, "messages"),
            orderBy("createdAt", "asc"),
            limitToLast(80)
          )
        ),
      ])
        .then(([tSnap, mSnap]) => {
          if (cancelled) return;
          if (tSnap.exists()) {
            const data = tSnap.data();
            setSelectedLive({
              id: tSnap.id,
              userId: String(data.userId || ""),
              userName: String(data.userName || "Codex User"),
              userUsername: String(data.userUsername || ""),
              category: String(data.category || "general"),
              subject: String(data.subject || ""),
              status: String(data.status || "closed"),
              assignedAdminId: data.assignedAdminId ? String(data.assignedAdminId) : null,
              assignedAdminName: data.assignedAdminName ? String(data.assignedAdminName) : null,
              lastMessageText: String(data.lastMessageText || ""),
              platform: String(data.platform || "web"),
              unreadByAdmin: data.unreadByAdmin === true,
            });
          }
          setMessages(
            mSnap.docs.map((d) => {
              const m = d.data();
              return {
                id: d.id,
                senderId: String(m.senderId || ""),
                senderRole: String(m.senderRole || "user"),
                senderName: String(m.senderName || ""),
                text: String(m.text || ""),
              };
            })
          );
        })
        .catch(() => {});
      return () => {
        cancelled = true;
      };
    }

    unsubT = onSnapshot(
      doc(db, "support_tickets", selectedId),
      (snap) => {
        if (!snap.exists()) return;
        const data = snap.data();
        const st = String(data.status || "waiting");
        setSelectedLive({
          id: snap.id,
          userId: String(data.userId || ""),
          userName: String(data.userName || "Codex User"),
          userUsername: String(data.userUsername || ""),
          category: String(data.category || "general"),
          subject: String(data.subject || ""),
          status: st,
          assignedAdminId: data.assignedAdminId ? String(data.assignedAdminId) : null,
          assignedAdminName: data.assignedAdminName ? String(data.assignedAdminName) : null,
          lastMessageText: String(data.lastMessageText || ""),
          platform: String(data.platform || "web"),
          unreadByAdmin: data.unreadByAdmin === true,
        });
        if (!(ACTIVE_TICKET_STATUSES as readonly string[]).includes(st)) {
          unsubM?.();
          unsubM = null;
          unsubT?.();
          unsubT = null;
        }
      },
      () => {}
    );
    unsubM = onSnapshot(
      query(
        collection(db, "support_tickets", selectedId, "messages"),
        orderBy("createdAt", "asc"),
        limitToLast(80)
      ),
      (snap) => {
        setMessages(
          snap.docs.map((d) => {
            const m = d.data();
            return {
              id: d.id,
              senderId: String(m.senderId || ""),
              senderRole: String(m.senderRole || "user"),
              senderName: String(m.senderName || ""),
              text: String(m.text || ""),
            };
          })
        );
        setTimeout(() => msgEndRef.current?.scrollIntoView({ behavior: "smooth" }), 60);
      },
      () => {}
    );
    return () => {
      cancelled = true;
      unsubT?.();
      unsubM?.();
    };
  }, [selectedId, tickets]);

  const handleClaim = async () => {
    if (!selectedId || actionBusy) return;
    setActionBusy(true);
    try {
      const fn = httpsCallable(functions, "claimSupportTicket");
      await fn({ ticketId: selectedId });
      setNotice({ type: "ok", text: t("adminV2ClaimTicket", "Ticket claimed!") });
      await loadQueue();
    } catch (err) {
      setNotice({
        type: "err",
        text: err instanceof Error ? err.message : "Failed to claim ticket.",
      });
    } finally {
      setActionBusy(false);
    }
  };

  const handleSend = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!selectedId || !replyText.trim() || sending) return;
    setSending(true);
    try {
      const fn = httpsCallable(functions, "sendSupportMessage");
      await fn({
        ticketId: selectedId,
        text: replyText.trim(),
        isInternalNote: noteMode,
      });
      if (noteMode) {
        setInternalNotes((prev) => [
          ...prev,
          { id: String(Date.now()), senderName: "Staff", text: replyText.trim() },
        ]);
      }
      setReplyText("");
    } catch (err) {
      setNotice({
        type: "err",
        text: err instanceof Error ? err.message : "Failed to send message.",
      });
    } finally {
      setSending(false);
    }
  };

  const handleResolve = async () => {
    if (!selectedId || actionBusy) return;
    setActionBusy(true);
    try {
      const fn = httpsCallable(functions, "closeSupportTicket");
      await fn({ ticketId: selectedId });
      setContextData(null);
      setNotice({ type: "ok", text: t("liveSupportStatusResolved", "Resolved") });
      await loadQueue();
    } catch (err) {
      setNotice({
        type: "err",
        text: err instanceof Error ? err.message : "Failed to resolve.",
      });
    } finally {
      setActionBusy(false);
    }
  };

  const handleTransfer = async (targetCategory: string) => {
    if (!selectedId || actionBusy) return;
    setActionBusy(true);
    try {
      const fn = httpsCallable(functions, "transferSupportTicket");
      await fn({ ticketId: selectedId, targetCategory });
      setTransferOpen(false);
      setContextData(null);
      setNotice({ type: "ok", text: `Transferred to ${targetCategory}` });
      await loadQueue();
    } catch (err) {
      setNotice({
        type: "err",
        text: err instanceof Error ? err.message : "Transfer failed.",
      });
    } finally {
      setActionBusy(false);
    }
  };

  const handleInspectRequester = async () => {
    if (!selectedId || loadingContext) return;
    setLoadingContext(true);
    setNotice(null);
    try {
      const fn = httpsCallable<
        { ticketId: string },
        { success: boolean; context: Record<string, unknown> }
      >(functions, "getSupportTicketContext");
      const res = await fn({ ticketId: selectedId });
      setContextData(res.data.context || null);
    } catch (err) {
      setNotice({
        type: "err",
        text:
          err instanceof Error
            ? err.message
            : "Claim this active ticket first to inspect requester diagnostics.",
      });
    } finally {
      setLoadingContext(false);
    }
  };

  const selectedIsActive = useMemo(
    () =>
      Boolean(
        selectedLive &&
          (ACTIVE_TICKET_STATUSES as readonly string[]).includes(
            selectedLive.status
          )
      ),
    [selectedLive]
  );

  return (
    <div className="space-y-4">
      {/* Queue Toolbar */}
      <div className="folio-bento p-4 flex flex-wrap items-center justify-between gap-3">
        <div className="flex flex-wrap items-center gap-2">
          {(
            [
              ["waiting", t("adminV2WaitingQueue", "Waiting Queue")],
              ["mine", t("adminV2MyActiveTickets", "My Active")],
              ["closed", t("adminV2ClosedTickets", "Resolved / Closed")],
            ] as const
          ).map(([id, label]) => (
            <button
              key={id}
              type="button"
              onClick={() => setQueueFilter(id)}
              className={`rounded-[10px] px-3.5 py-2 text-xs font-bold cursor-pointer transition-colors ${
                queueFilter === id
                  ? "bg-[var(--signal-coral)] text-white"
                  : "bg-elevated text-ink-secondary hover:text-ink-primary"
              }`}
            >
              {label}
            </button>
          ))}
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <select
            value={catFilter}
            onChange={(e) => setCatFilter(e.target.value)}
            className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs font-semibold"
          >
            <option value="all">{t("helpV2CatAll", "All Authorized Categories")}</option>
            {allowedCats.map((c) => (
              <option key={c} value={c}>
                {getSupportCategoryLabel(c, t)}
              </option>
            ))}
          </select>
          <button
            type="button"
            onClick={loadQueue}
            className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs inline-flex items-center gap-1"
          >
            <RefreshCw className="h-3.5 w-3.5" />
          </button>
        </div>
      </div>

      {notice && (
        <div
          className={`folio-bento p-3.5 text-xs font-semibold flex items-center justify-between ${
            notice.type === "ok"
              ? "border-emerald-500/40 text-emerald-600 dark:text-emerald-400"
              : "border-[var(--status-danger)] text-[var(--status-danger)]"
          }`}
        >
          <span>{notice.text}</span>
          <button type="button" onClick={() => setNotice(null)} className="cursor-pointer">
            <X className="h-3.5 w-3.5" />
          </button>
        </div>
      )}

      {/* 3-Column Live Support Workspace */}
      <div className="grid grid-cols-1 xl:grid-cols-12 gap-4 items-start">
        {/* Left: Ticket Queue */}
        <div className="xl:col-span-4 folio-bento p-3 space-y-2 max-h-[640px] overflow-y-auto">
          {loadingList ? (
            <div className="py-10 text-center text-xs text-ink-muted">
              <Loader2 className="h-5 w-5 animate-spin mx-auto mb-2 text-coral" />
              {t("loading", "Loading...")}
            </div>
          ) : tickets.length === 0 ? (
            <div className="py-10 text-center text-xs text-ink-muted">
              <Headphones className="h-8 w-8 mx-auto mb-2 opacity-40" />
              {t("liveSupportEmptyTickets", "No tickets in this queue.")}
            </div>
          ) : (
            tickets.map((tk) => {
              const active = selectedId === tk.id;
              return (
                <button
                  key={tk.id}
                  type="button"
                  onClick={() => setSelectedId(tk.id)}
                  className={`w-full text-left rounded-[14px] border p-3.5 transition-colors cursor-pointer ${
                    active
                      ? "border-coral bg-[var(--signal-coral)]/12"
                      : "border-border-subtle bg-elevated/50 hover:border-coral/40"
                  }`}
                >
                  <div className="flex items-center justify-between gap-2">
                    <span className="font-bold text-sm truncate">
                      {tk.userName}
                    </span>
                    <span
                      className={`rounded-full px-2 py-0.5 folio-mono text-[9px] font-bold ${
                        tk.status === "waiting"
                          ? "bg-amber-500/20 text-amber-500"
                          : tk.status === "in_progress"
                            ? "bg-emerald-500/20 text-emerald-500"
                            : "bg-elevated text-ink-muted"
                      }`}
                    >
                      {tk.status.toUpperCase()}
                    </span>
                  </div>
                  <div className="text-xs font-semibold truncate mt-0.5">
                    {tk.subject}
                  </div>
                  <div className="folio-mono text-[10px] text-coral mt-1">
                    {getSupportCategoryLabel(tk.category, t)} · {tk.platform}
                  </div>
                  <p className="text-[11px] text-ink-muted truncate mt-1">
                    {tk.lastMessageText}
                  </p>
                </button>
              );
            })
          )}
        </div>

        {/* Center: Live Chat Stream */}
        <div className="xl:col-span-5 folio-bento overflow-hidden flex flex-col min-h-[580px] max-h-[780px]">
          {!selectedLive ? (
            <div className="flex-1 flex flex-col items-center justify-center p-8 text-center text-xs text-ink-muted">
              <Headphones className="h-10 w-10 opacity-35 mb-2" />
              {t("liveSupportSubtitle", "Select a ticket from the queue.")}
            </div>
          ) : (
            <>
              <div className="px-4 py-3.5 border-b border-border-subtle bg-[#0E1017] text-[#FAF7F2] space-y-2">
                <div className="flex items-center justify-between gap-2">
                  <div className="min-w-0">
                    <div className="font-bold text-sm truncate">
                      {selectedLive.userName} · {selectedLive.subject}
                    </div>
                    <div className="folio-mono text-[10px] text-[#F97316]">
                      {getSupportCategoryLabel(selectedLive.category, t)} ·{" "}
                      {getSupportStatusLabel(selectedLive.status, t)}
                    </div>
                  </div>
                </div>
                {selectedIsActive && (
                  <div className="flex flex-wrap gap-2">
                    {selectedLive.assignedAdminId !== user?.uid && (
                      <button
                        type="button"
                        disabled={actionBusy}
                        onClick={handleClaim}
                        className="inline-flex items-center gap-1 rounded-lg bg-[#F97316] px-3 py-1.5 text-[11px] font-bold text-white cursor-pointer"
                      >
                        <UserCheck className="h-3.5 w-3.5" />
                        <span>{t("adminV2ClaimTicket", "Claim Ticket")}</span>
                      </button>
                    )}
                    <button
                      type="button"
                      disabled={loadingContext}
                      onClick={handleInspectRequester}
                      className="inline-flex items-center gap-1 rounded-lg bg-[#0E4D64] px-3 py-1.5 text-[11px] font-bold text-white cursor-pointer"
                    >
                      <UserSearch className="h-3.5 w-3.5" />
                      <span>
                        {t("adminV2InspectRequester", "Requester Diagnostics")}
                      </span>
                    </button>
                    <button
                      type="button"
                      onClick={() => setTransferOpen((v) => !v)}
                      className="inline-flex items-center gap-1 rounded-lg bg-white/10 px-2.5 py-1.5 text-[11px] font-bold text-white cursor-pointer"
                    >
                      <ArrowRightLeft className="h-3.5 w-3.5" />
                      <span>{t("adminV2TransferTicket", "Transfer")}</span>
                    </button>
                    <button
                      type="button"
                      disabled={actionBusy}
                      onClick={handleResolve}
                      className="inline-flex items-center gap-1 rounded-lg bg-emerald-600 px-2.5 py-1.5 text-[11px] font-bold text-white cursor-pointer"
                    >
                      <CheckCircle2 className="h-3.5 w-3.5" />
                      <span>{t("adminV2ResolveTicket", "Resolve")}</span>
                    </button>
                  </div>
                )}
                {transferOpen && (
                  <div className="pt-2 flex flex-wrap gap-1.5">
                    {VALID_SUPPORT_CATEGORIES.filter(
                      (c) => c !== selectedLive.category
                    ).map((cat) => (
                      <button
                        key={cat}
                        type="button"
                        onClick={() => handleTransfer(cat)}
                        className="rounded-full border border-white/20 bg-white/10 px-2.5 py-1 text-[10px] font-semibold hover:bg-[#F97316] cursor-pointer"
                      >
                        → {getSupportCategoryLabel(cat, t)}
                      </button>
                    ))}
                  </div>
                )}
              </div>

              <div className="flex-1 overflow-y-auto p-4 space-y-2.5">
                {messages.map((m) => {
                  if (m.senderRole === "system") {
                    return (
                      <div key={m.id} className="text-center">
                        <span className="inline-block rounded-full bg-elevated px-3 py-1 folio-mono text-[10px] text-ink-muted">
                          {m.text}
                        </span>
                      </div>
                    );
                  }
                  const isStaff = m.senderRole === "admin";
                  return (
                    <div
                      key={m.id}
                      className={`flex ${isStaff ? "justify-end" : "justify-start"}`}
                    >
                      <div
                        className={`max-w-[82%] rounded-[14px] px-3.5 py-2 text-xs leading-relaxed ${
                          isStaff
                            ? "bg-[var(--signal-coral)] text-white"
                            : "bg-elevated text-ink-primary border border-border-subtle"
                        }`}
                      >
                        <div className="folio-mono text-[9.5px] opacity-75 mb-0.5">
                          {m.senderName}
                        </div>
                        <div className="whitespace-pre-wrap break-words">{m.text}</div>
                      </div>
                    </div>
                  );
                })}
                <div ref={msgEndRef} />
              </div>

              {internalNotes.length > 0 && (
                <div className="mx-4 mb-2 rounded-[12px] border border-amber-500/35 bg-amber-500/10 p-2.5 space-y-1.5">
                  <div className="folio-mono text-[9.5px] font-bold uppercase text-amber-500">
                    Internal Staff Notes ({internalNotes.length})
                  </div>
                  {internalNotes.map((n) => (
                    <div key={n.id} className="text-[11px] text-ink-primary">
                      <span className="font-bold">{n.senderName}:</span> {n.text}
                    </div>
                  ))}
                </div>
              )}

              {selectedIsActive && (
                <div className="border-t border-border-subtle p-3 space-y-2">
                  {/* Canned Response Templates + Internal Note Mode Toggle */}
                  <div className="flex flex-wrap items-center gap-1.5">
                    {[
                      t("adminV2CannedChecking", "We are reviewing your account details now."),
                      t("adminV2CannedNeedInfo", "Could you share a screenshot or exact step to reproduce?"),
                      t("adminV2CannedResolved", "This has been fixed on our end — please refresh and verify."),
                    ].map((tpl) => (
                      <button
                        key={tpl}
                        type="button"
                        onClick={() => setReplyText(tpl)}
                        className="rounded-full border border-border-subtle bg-elevated px-2.5 py-0.5 text-[10px] text-ink-secondary hover:border-coral hover:text-coral cursor-pointer truncate max-w-[190px]"
                      >
                        {tpl}
                      </button>
                    ))}
                    <button
                      type="button"
                      onClick={() => setNoteMode((p) => !p)}
                      className={`ml-auto rounded-full border px-2.5 py-0.5 folio-mono text-[10px] font-bold cursor-pointer ${
                        noteMode
                          ? "border-amber-500 bg-amber-500/20 text-amber-500"
                          : "border-border-subtle bg-canvas text-ink-muted"
                      }`}
                    >
                      {noteMode ? "🔒 Internal Note" : "💬 Public Reply"}
                    </button>
                  </div>
                  <form onSubmit={handleSend} className="space-y-1.5">
                    <div className="flex items-end gap-2">
                      <textarea
                        rows={3}
                        maxLength={15000}
                        value={replyText}
                        onChange={(e) => setReplyText(e.target.value)}
                        onKeyDown={(e) => {
                          if (e.key === "Enter" && !e.shiftKey && !e.nativeEvent.isComposing) {
                            e.preventDefault();
                            if (selectedId && replyText.trim() && !sending) {
                              handleSend(e as unknown as React.FormEvent);
                            }
                          }
                        }}
                        placeholder={
                          noteMode
                            ? "Private internal staff note (hidden from user)..."
                            : t("liveSupportMessageHint", "Reply to user...")
                        }
                        className={`min-h-[68px] max-h-[240px] flex-1 resize-y overflow-y-auto rounded-[10px] border px-3 py-2 text-xs leading-relaxed focus:border-coral focus:outline-none ${
                          noteMode
                            ? "border-amber-500/50 bg-amber-500/5"
                            : "border-border-subtle bg-canvas"
                        }`}
                      />
                      <button
                        type="submit"
                        disabled={sending || !replyText.trim()}
                        className="folio-btn folio-btn-coral !py-2.5 !px-3.5 shrink-0"
                      >
                        <Send className="h-3.5 w-3.5" />
                      </button>
                    </div>
                    <div className="flex items-center justify-between text-[10px] folio-mono text-ink-muted px-0.5">
                      <span>Shift+Enter ↵ · Enter ⏎</span>
                      <span className={replyText.length > 14000 ? "text-coral font-bold" : ""}>
                        {replyText.length.toLocaleString()} / 15,000
                      </span>
                    </div>
                  </form>
                </div>
              )}
            </>
          )}
        </div>

        {/* Right: Zero-Trust Scoped Requester Diagnostics */}
        <div className="xl:col-span-3 folio-bento p-4 space-y-3 max-h-[640px] overflow-y-auto">
          <div className="flex items-center gap-2">
            <ShieldCheck className="h-4.5 w-4.5 text-coral" />
            <h3 className="folio-display text-sm font-bold">
              {t("adminV2InspectRequester", "Requester Diagnostics")}
            </h3>
          </div>
          <div className="rounded-[12px] border border-amber-500/30 bg-amber-500/10 p-2.5 text-[11px] text-ink-secondary">
            {t(
              "adminV2ScopedPrivacyNote",
              "Scoped Access: Only visible while you handle this active ticket. Every view is logged."
            )}
          </div>

          {!contextData ? (
            <div className="py-8 text-center text-xs text-ink-muted">
              {selectedLive
                ? t("adminV2InspectRequester", "Click Requester Diagnostics to load scoped data.")
                : "—"}
            </div>
          ) : (
            <div className="space-y-3 text-xs">
              {Object.entries(contextData).map(([sectionKey, sectionVal]) => {
                if (!sectionVal || typeof sectionVal !== "object") {
                  return (
                    <div key={sectionKey} className="flex justify-between gap-2">
                      <span className="folio-mono text-[10px] text-ink-muted">
                        {sectionKey}
                      </span>
                      <span className="font-semibold truncate">
                        {String(sectionVal)}
                      </span>
                    </div>
                  );
                }
                return (
                  <div
                    key={sectionKey}
                    className="rounded-[12px] border border-border-subtle bg-elevated/50 p-3 space-y-1.5"
                  >
                    <div className="folio-mono text-[10px] font-bold uppercase text-coral">
                      {sectionKey}
                    </div>
                    {Object.entries(sectionVal as Record<string, unknown>).map(
                      ([k, v]) => {
                        if (Array.isArray(v)) {
                          return (
                            <div key={k} className="pt-1.5 space-y-1">
                              <div className="flex justify-between text-[10.5px]">
                                <span className="text-ink-muted font-semibold">{k}</span>
                                <span className="folio-mono text-[10px] text-coral">
                                  {v.length}
                                </span>
                              </div>
                              {v.length === 0 ? (
                                <div className="text-[10.5px] text-ink-muted">—</div>
                              ) : (
                                <div className="space-y-1 max-h-40 overflow-y-auto pr-0.5">
                                  {v.slice(0, 10).map((item, idx) => (
                                    <div
                                      key={idx}
                                      className="rounded-lg border border-border-subtle bg-canvas px-2 py-1 text-[10.5px] font-mono break-words"
                                    >
                                      {item && typeof item === "object"
                                        ? Object.entries(item as Record<string, unknown>)
                                            .filter(([, iv]) => iv !== null && iv !== undefined && iv !== "")
                                            .map(([ik, iv]) => `${ik}: ${String(iv)}`)
                                            .join(" · ")
                                        : String(item)}
                                    </div>
                                  ))}
                                </div>
                              )}
                            </div>
                          );
                        }
                        return (
                          <div key={k} className="flex justify-between gap-2 text-[11px]">
                            <span className="text-ink-muted shrink-0">{k}</span>
                            <span className="font-mono text-right break-all">
                              {String(v ?? "—")}
                            </span>
                          </div>
                        );
                      }
                    )}
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
