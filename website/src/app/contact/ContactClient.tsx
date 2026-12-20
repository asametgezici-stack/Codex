"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  collection,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  where,
} from "firebase/firestore";
import {
  ArrowRight,
  CheckCircle2,
  Clock,
  Headphones,
  Mail,
  MessageSquareHeart,
  Send,
  ShieldCheck,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { db } from "@/lib/firebase-client";

interface FeedbackItem {
  id: string;
  subject: string;
  message: string;
  status: string;
  adminReply?: string;
}

export function ContactClient() {
  const { user, profile } = useAuth();
  const { t } = useI18n();
  const [subject, setSubject] = useState("general_support");
  const [message, setMessage] = useState("");
  const [sending, setSending] = useState(false);
  const [done, setDone] = useState(false);
  const [error, setError] = useState("");
  const [history, setHistory] = useState<FeedbackItem[]>([]);

  useEffect(() => {
    if (!user) return;
    let cancelled = false;
    getDocs(
      query(
        collection(db, "user_feedback"),
        where("userId", "==", user.uid),
        orderBy("createdAt", "desc"),
        limit(8)
      )
    )
      .then((snap) => {
        if (cancelled) return;
        setHistory(
          snap.docs.map((d) => {
            const data = d.data();
            return {
              id: d.id,
              subject: String(data.subject || ""),
              message: String(data.message || ""),
              status: String(data.status || "open"),
              adminReply: data.adminReply ? String(data.adminReply) : undefined,
            };
          })
        );
      })
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, [user, done]);

  const subjectOptions = [
    {
      value: "general_support",
      label: t("webContactGeneralSupport", "General Support"),
    },
    {
      value: "bug_report",
      label: t("webContactBugReport", "Bug Report"),
    },
    {
      value: "feedback",
      label: t("generalFeedback", "Suggestion & Feedback"),
    },
    {
      value: "copyright_report",
      label: t("webContactCopyrightReport", "Copyright / Content Report"),
    },
  ];

  const resolveSubjectLabel = (raw: string) =>
    subjectOptions.find((o) => o.value === raw)?.label || raw;

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !message.trim() || sending) return;
    setSending(true);
    setError("");
    try {
      await addDoc(collection(db, "user_feedback"), {
        userId: user.uid,
        userName: profile?.name || user.displayName || "User",
        userEmail: user.email || "",
        subject,
        message: message.trim(),
        createdAt: serverTimestamp(),
        status: "open",
        isRead: false,
        userRead: true,
      });
      setDone(true);
      setMessage("");
    } catch {
      setError(
        t("feedbackError", "Feedback could not be sent. Please try again later.")
      );
    } finally {
      setSending(false);
    }
  };

  return (
    <div className="mx-auto max-w-[1040px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Folio Hero Banner */}
      <div className="relative overflow-hidden rounded-[24px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-9 border border-white/10">
        <div className="pointer-events-none absolute -right-12 -top-12 h-44 w-44 rounded-full border-[18px] border-[var(--signal-coral)]/20" />
        <div className="relative flex flex-col md:flex-row md:items-center md:justify-between gap-6">
          <div className="space-y-2.5 max-w-xl">
            <span className="inline-flex items-center gap-1.5 rounded-[8px] border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/20 px-2.5 py-1 folio-mono text-[11px] font-bold text-[var(--signal-coral)]">
              {t("helpSupport", "Help & Support")}
            </span>
            <h1 className="folio-display text-3xl sm:text-4xl font-black tracking-tight">
              {t("contact", "Contact & Support")}
            </h1>
            <p className="text-sm opacity-80 leading-relaxed">
              {t(
                "contactCodexTeamDesc",
                "Share your feedback, feature ideas, or technical issues with us."
              )}
            </p>
          </div>

          {/* Direct Live Support Bridge */}
          <Link
            prefetch={false}
            href="/help"
            className="group flex items-center gap-4 rounded-[18px] border border-[var(--signal-coral)]/45 bg-[var(--signal-coral)]/15 px-5 py-4 transition-all hover:bg-[var(--signal-coral)]/25 shrink-0"
          >
            <div className="flex h-11 w-11 items-center justify-center rounded-xl bg-[var(--signal-coral)] text-white shrink-0">
              <Headphones className="h-5 w-5" />
            </div>
            <div className="min-w-0">
              <div className="folio-display text-sm font-extrabold">
                {t("helpSupport", "Help & Support")}
              </div>
              <div className="folio-mono text-[11px] opacity-80">
                {t("liveSupport", "Live Support Center")}
              </div>
            </div>
            <ArrowRight className="h-4 w-4 text-[var(--signal-coral)] transition-transform group-hover:translate-x-1 shrink-0" />
          </Link>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Left: Message Form */}
        <div className="lg:col-span-7 folio-bento p-6 sm:p-8 space-y-6">
          {done ? (
            <div className="folio-bento-elevated p-6 text-center space-y-3">
              <MessageSquareHeart className="h-9 w-9 text-[var(--status-success)] mx-auto" />
              <h2 className="folio-display text-xl font-bold">
                {t("feedbackSent", "Message sent!")}
              </h2>
              <p className="text-sm text-ink-secondary">
                {t(
                  "feedbackSentSuccess",
                  "Your feedback has been sent successfully. Thank you!"
                )}
              </p>
              <button
                type="button"
                onClick={() => setDone(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("webSendNewMessage", "Send New Message")}
              </button>
            </div>
          ) : user ? (
            <form onSubmit={handleSubmit} className="space-y-4">
              <div>
                <label className="block folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-secondary mb-1.5">
                  {t("feedbackTypeLabel", "Subject")}
                </label>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                  {subjectOptions.map((opt) => (
                    <button
                      key={opt.value}
                      type="button"
                      onClick={() => setSubject(opt.value)}
                      className={`rounded-[12px] border px-3.5 py-2.5 text-left text-xs font-semibold transition-colors cursor-pointer ${
                        subject === opt.value
                          ? "border-coral bg-[var(--signal-coral)]/10 text-coral"
                          : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral/40"
                      }`}
                    >
                      {opt.label}
                    </button>
                  ))}
                </div>
              </div>

              <div>
                <label className="block folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-secondary mb-1.5">
                  {t("webYourMessage", "Your Message")}
                </label>
                <textarea
                  required
                  rows={5}
                  value={message}
                  onChange={(e) => setMessage(e.target.value)}
                  placeholder={t("feedbackHint", "Write your details here...")}
                  className="w-full rounded-[14px] border border-border-subtle bg-canvas p-3.5 text-sm focus:border-coral focus:outline-none"
                />
              </div>

              {error && (
                <p className="text-xs font-semibold text-[var(--status-danger)]">
                  {error}
                </p>
              )}

              <button
                type="submit"
                disabled={!message.trim() || sending}
                className="folio-btn folio-btn-coral disabled:opacity-50"
              >
                <Send className="h-4 w-4" />
                <span>
                  {sending ? t("webSending", "Sending...") : t("send", "Send")}
                </span>
              </button>
            </form>
          ) : (
            <div className="folio-bento-elevated p-6 flex flex-wrap items-center justify-between gap-4">
              <span className="text-sm text-ink-secondary">
                {t(
                  "webContactLoginRequired",
                  "Log in to send a direct support ticket."
                )}
              </span>
              <Link
                prefetch={false}
                href="/login?next=%2Fcontact"
                className="folio-btn folio-btn-coral"
              >
                {t("login", "Log In")}
              </Link>
            </div>
          )}
        </div>

        {/* Right: Channels & Recent Feedback History */}
        <div className="lg:col-span-5 space-y-4">
          <div className="folio-bento p-5 space-y-3">
            <div className="flex items-center gap-3">
              <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-[var(--signal-coral)]/12 text-coral shrink-0">
                <Mail className="h-5 w-5" />
              </div>
              <div className="min-w-0">
                <div className="folio-mono text-[10.5px] uppercase tracking-wider text-ink-muted">
                  {t("webContactOfficialEmailLabel", "Official support email")}
                </div>
                <a
                  href="mailto:hello@codexstories.com"
                  className="text-sm font-bold text-ink-primary hover:text-coral break-all"
                >
                  hello@codexstories.com
                </a>
              </div>
            </div>
            <div className="flex items-center gap-3 pt-2 border-t border-border-subtle text-xs text-ink-secondary">
              <ShieldCheck className="h-4 w-4 text-petrol shrink-0" />
              <span>
                {t(
                  "webPrivacyRightsBody",
                  "Operated by Biyomedit Studio (codexstories.com)."
                )}
              </span>
            </div>
          </div>

          {user && history.length > 0 && (
            <div className="folio-bento p-5 space-y-3">
              <h2 className="folio-display text-base font-bold">
                {t("myFeedback", "Your Recent Messages")}
              </h2>
              <div className="space-y-2.5 max-h-[340px] overflow-y-auto pr-1">
                {history.map((item) => (
                  <div
                    key={item.id}
                    className="rounded-[12px] border border-border-subtle bg-canvas p-3 space-y-1.5"
                  >
                    <div className="flex items-center justify-between gap-2">
                      <span className="folio-mono text-[10.5px] font-bold text-coral truncate">
                        {resolveSubjectLabel(item.subject)}
                      </span>
                      <span className="inline-flex items-center gap-1 folio-mono text-[10px] text-ink-muted shrink-0">
                        {item.adminReply || item.status === "resolved" ? (
                          <CheckCircle2 className="h-3 w-3 text-[var(--status-success)]" />
                        ) : (
                          <Clock className="h-3 w-3" />
                        )}
                        {item.status}
                      </span>
                    </div>
                    <p className="text-xs text-ink-secondary line-clamp-2">
                      {item.message}
                    </p>
                    {item.adminReply && (
                      <div className="rounded-lg bg-[var(--petrol-teal)]/10 border border-[var(--petrol-teal)]/25 p-2 text-xs text-ink-primary">
                        {item.adminReply}
                      </div>
                    )}
                  </div>
                ))}
              </div>
            </div>
          )}

          <div className="folio-bento p-5 flex flex-wrap gap-2">
            <Link
              prefetch={false}
              href="/privacy"
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
            >
              {t("webPrivacy", "Privacy Policy")}
            </Link>
            <Link
              prefetch={false}
              href="/terms"
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
            >
              {t("webTerms", "Terms of Service")}
            </Link>
            <Link
              prefetch={false}
              href="/rules"
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
            >
              {t("webRules", "Community Guidelines")}
            </Link>
          </div>
        </div>
      </div>
    </div>
  );
}
