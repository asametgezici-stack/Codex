"use client";

import React, { useState } from "react";
import Link from "next/link";
import { addDoc, collection, serverTimestamp } from "firebase/firestore";
import { Mail, MessageSquareHeart, Send } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { db } from "@/lib/firebase-client";

export default function ContactPage() {
  const { user, profile } = useAuth();
  const { t } = useI18n();
  const [subject, setSubject] = useState("Genel Destek");
  const [message, setMessage] = useState("");
  const [sending, setSending] = useState(false);
  const [done, setDone] = useState(false);
  const [error, setError] = useState("");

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
        userRead: true,
      });
      setDone(true);
      setMessage("");
    } catch {
      setError(t("feedbackError", "Feedback could not be sent. Please try again later."));
    } finally {
      setSending(false);
    }
  };

  return (
    <div className="mx-auto max-w-[780px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-7 sm:p-8 space-y-6">
        <div className="space-y-2">
          <span className="folio-badge folio-badge-coral">
            {t("helpSupport", "Help & Support")}
          </span>
          <h1 className="folio-display text-3xl font-bold">
            {t("contact", "Contact & Support")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "contactCodexTeamDesc",
              "Share your feedback, feature ideas, or technical issues with us."
            )}
          </p>
        </div>

        <div className="folio-bento-elevated p-4 flex items-center gap-3 text-sm">
          <Mail className="h-5 w-5 text-coral shrink-0" />
          <span>
            {t("webContactOfficialEmailLabel", "Official support email:")}{" "}
            <a
              href="mailto:hello@codexstories.com"
              className="font-bold text-ink-primary hover:text-coral"
            >
              hello@codexstories.com
            </a>
          </span>
        </div>

        {done ? (
          <div className="folio-bento-elevated p-6 text-center space-y-3">
            <MessageSquareHeart className="h-8 w-8 text-[var(--status-success)] mx-auto" />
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
              <label className="block text-xs font-semibold text-ink-secondary mb-1">
                {t("feedbackTypeLabel", "Subject")}
              </label>
              <select
                value={subject}
                onChange={(e) => setSubject(e.target.value)}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              >
                <option value="Genel Destek">
                  {t("webContactGeneralSupport", "General Support")}
                </option>
                <option value="Hata Bildirimi">
                  {t("webContactBugReport", "Bug Report")}
                </option>
                <option value="Öneri & Geri Bildirim">
                  {t("generalFeedback", "Suggestion & Feedback")}
                </option>
                <option value="Telif / İçerik Şikayeti">
                  {t("webContactCopyrightReport", "Copyright / Content Report")}
                </option>
              </select>
            </div>
            <div>
              <label className="block text-xs font-semibold text-ink-secondary mb-1">
                {t("webYourMessage", "Your Message")}
              </label>
              <textarea
                required
                rows={5}
                value={message}
                onChange={(e) => setMessage(e.target.value)}
                placeholder={t("feedbackHint", "Write your details here...")}
                className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
              />
            </div>
            {error && <p className="text-xs text-[var(--status-danger)]">{error}</p>}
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
          <div className="folio-bento-elevated p-5 flex items-center justify-between gap-4">
            <span className="text-sm text-ink-secondary">
              {t("webContactLoginRequired", "Log in to send a direct support ticket.")}
            </span>
            <Link href="/login?next=%2Fcontact" className="folio-btn folio-btn-coral">
              {t("login", "Log In")}
            </Link>
          </div>
        )}
      </div>
    </div>
  );
}
