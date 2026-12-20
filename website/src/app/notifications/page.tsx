"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  doc,
  limit,
  onSnapshot,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
  where,
  writeBatch,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  Bell,
  BookOpen,
  Check,
  CheckCheck,
  Crown,
  Diamond,
  Heart,
  MessageCircle,
  Send,
  Sparkles,
  UserPlus,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { formatRelativeTr } from "@/lib/content-parser";
import { db, functions } from "@/lib/firebase-client";

interface NotifItem {
  id: string;
  type: string;
  title: string;
  body: string;
  isRead: boolean;
  timestamp: string;
  senderId?: string;
  storyId?: string;
  chapterId?: string;
  postId?: string;
  relatedId?: string;
}

function resolveNotificationHref(n: NotifItem): string {
  if (n.type === "live_support_request") {
    return n.relatedId ? `/admin?tab=support&ticket=${encodeURIComponent(n.relatedId)}` : "/admin?tab=support";
  }
  if (n.type === "live_support_reply") {
    return n.relatedId ? `/help?tab=tickets&ticket=${encodeURIComponent(n.relatedId)}` : "/help?tab=tickets";
  }
  if (
    ["platform_announcement", "announcement", "news", "update", "broadcast"].includes(
      n.type
    )
  ) {
    return "/updates";
  }
  if (n.type === "security_login") {
    return "/settings";
  }
  if (["book_club", "club_message", "club_invite"].includes(n.type)) {
    return "/clubs";
  }
  if (n.type === "subscription_expiring" || n.type === "subscription_expired") {
    return "/wallet?tab=store&focus=premium";
  }
  if (
    n.type === "writer_subscription_expiring" ||
    n.type === "writer_subscription_expired"
  ) {
    const targetWriter = n.relatedId || n.senderId;
    return targetWriter ? `/user/${targetWriter}` : "/wallet";
  }
  if ((n.type === "follow" || n.type === "new_follower") && n.senderId) {
    return `/user/${n.senderId}`;
  }
  if (["chat", "message", "direct_message"].includes(n.type)) return "/messages";
  if (n.storyId && n.chapterId) return `/read/${n.storyId}/${n.chapterId}`;
  if (n.storyId) return `/story/${n.storyId}`;
  if (n.postId) return `/discussion/${n.postId}`;
  if (
    n.relatedId &&
    [
      "post",
      "discussion",
      "discussion_like",
      "discussion_comment",
      "discussion_reply",
      "discussion_repost",
      "reply",
      "repost",
      "social_interaction",
      "social_reply",
      "quote",
    ].includes(n.type)
  ) {
    return `/discussion/${n.relatedId}`;
  }
  if (n.relatedId && n.type !== "gift") return `/story/${n.relatedId}`;
  if (n.senderId) return `/user/${n.senderId}`;
  return "/notifications";
}

export default function NotificationsPage() {
  const router = useRouter();
  const { user, profile, loading } = useAuth();
  const { locale, t } = useI18n();
  const [tab, setTab] = useState<"notifs" | "feedback">("notifs");
  const [items, setItems] = useState<NotifItem[]>([]);
  const [pendingInvites, setPendingInvites] = useState<
    Array<{ id: string; storyId: string; storyTitle: string; inviterName: string }>
  >([]);
  const [respondingId, setRespondingId] = useState<string | null>(null);
  const [fbMsg, setFbMsg] = useState("");
  const [sendingFb, setSendingFb] = useState(false);
  const [fbSuccess, setFbSuccess] = useState(false);

  useEffect(() => {
    if (!user) return;
    const unsubInvites = onSnapshot(
      query(
        collection(db, "coauthor_invites"),
        where("inviteeId", "==", user.uid)
      ),
      (snap) => {
        setPendingInvites(
          snap.docs
            .map((d) => {
              const data = d.data() as Record<string, unknown>;
              if (data.status !== "pending") return null;
              return {
                id: d.id,
                storyId: String(data.storyId || ""),
                storyTitle: String(data.storyTitle || "Hikaye"),
                inviterName: String(data.inviterName || "Yazar"),
              };
            })
            .filter((x): x is NonNullable<typeof x> => x !== null)
        );
      },
      () => {}
    );
    return () => unsubInvites();
  }, [user]);

  const handleRespondCoAuthorInvite = async (
    inviteId: string,
    storyId: string,
    accept: boolean
  ) => {
    if (respondingId) return;
    setRespondingId(inviteId);
    try {
      const fn = httpsCallable<
        { inviteId: string; accept: boolean },
        { success: boolean }
      >(functions, "respondToCoAuthorInvite");
      await fn({ inviteId, accept });
      if (accept && storyId) {
        router.push(`/studio/${storyId}`);
      }
    } finally {
      setRespondingId(null);
    }
  };

  useEffect(() => {
    if (!user) return;
    const q = query(
      collection(db, "users", user.uid, "notifications"),
      orderBy("timestamp", "desc"),
      limit(60)
    );
    const unsub = onSnapshot(q, (snap) => {
      setItems(
        snap.docs.map((d) => {
          const data = d.data();
          const tsVal = data.timestamp?.toDate?.()
            ? data.timestamp.toDate().toISOString()
            : "";
          return {
            id: d.id,
            type: String(data.type || "info"),
            title: String(data.title || ""),
            body: String(data.body || data.message || ""),
            isRead: data.isRead === true,
            timestamp: tsVal,
            senderId: data.senderId ? String(data.senderId) : undefined,
            storyId: data.storyId ? String(data.storyId) : undefined,
            chapterId: data.chapterId ? String(data.chapterId) : undefined,
            postId: data.postId ? String(data.postId) : undefined,
            relatedId: data.relatedId ? String(data.relatedId) : undefined,
          };
        })
      );
    });
    return () => unsub();
  }, [user]);

  const markAllRead = async () => {
    if (!user) return;
    const unread = items.filter((n) => !n.isRead);
    if (unread.length === 0) return;
    const batch = writeBatch(db);
    for (const n of unread) {
      batch.update(doc(db, "users", user.uid, "notifications", n.id), {
        isRead: true,
      });
    }
    batch.update(doc(db, "users", user.uid), { unreadCount: 0 });
    await batch.commit().catch(() => {});
  };

  const markSingleRead = async (id: string) => {
    if (!user) return;
    await updateDoc(doc(db, "users", user.uid, "notifications", id), {
      isRead: true,
    }).catch(() => {});
  };

  const handleSendFeedback = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !fbMsg.trim() || sendingFb) return;
    setSendingFb(true);
    try {
      await addDoc(collection(db, "user_feedback"), {
        userId: user.uid,
        userName: profile?.name || user.displayName || "Okur",
        userProfilePic: profile?.profilePic || user.photoURL || "",
        message: fbMsg.trim(),
        isRead: false,
        userRead: true,
        createdAt: serverTimestamp(),
      });
      setFbMsg("");
      setFbSuccess(true);
    } finally {
      setSendingFb(false);
    }
  };

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <Bell className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("notifications", "Bildirimler")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webNotificationsLoginPrompt",
              "Sign in to your account to view your notifications and support replies."
            )}
          </p>
          <Link prefetch={false} href="/login?next=%2Fnotifications" className="folio-btn folio-btn-coral">
            {t("login", "Login")}
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1040px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">
            {t("webActivityBadge", "ACTIVITY")}
          </span>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {t("notifications", "Bildirimler")}
          </h1>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => setTab("notifs")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "notifs" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t("notifications", "Bildirimler")} ({items.length})
          </button>
          <button
            type="button"
            onClick={() => setTab("feedback")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "feedback" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t("supportAndFeedback", "Destek & Geri Bildirim")}
          </button>
          {tab === "notifs" && items.some((i) => !i.isRead) && (
            <button
              type="button"
              onClick={markAllRead}
              className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs"
            >
              <CheckCheck className="h-3.5 w-3.5 text-[var(--status-success)]" />
              <span>{t("markAllRead", "Mark all as read")}</span>
            </button>
          )}
        </div>
      </div>

      {tab === "notifs" ? (
        <div className="space-y-4">
          {pendingInvites.length > 0 && (
            <div className="folio-bento border-[#2563EB]/40 bg-[#2563EB]/5 p-4 space-y-2.5">
              <div className="folio-mono text-[11px] font-bold uppercase text-[#2563EB] dark:text-blue-400">
                {t("coAuthorPendingInvitesTitle", "Pending Co-Author Invites ({count})", {
                  count: pendingInvites.length,
                })}
              </div>
              {pendingInvites.map((inv) => (
                <div
                  key={inv.id}
                  className="rounded-[12px] border border-border-subtle bg-card p-3 flex flex-wrap items-center justify-between gap-2"
                >
                  <div className="text-sm">
                    {t(
                      "coAuthorInvitedToStoryLine",
                      '{sender} invited you to co-author "{title}".',
                      { sender: inv.inviterName, title: inv.storyTitle }
                    )}
                  </div>
                  <div className="flex items-center gap-1.5">
                    <button
                      type="button"
                      disabled={respondingId === inv.id}
                      onClick={() =>
                        handleRespondCoAuthorInvite(inv.id, inv.storyId, true)
                      }
                      className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                    >
                      <Check className="h-3.5 w-3.5" />
                      <span>{t("coAuthorAcceptBtn", "Accept")}</span>
                    </button>
                    <button
                      type="button"
                      disabled={respondingId === inv.id}
                      onClick={() =>
                        handleRespondCoAuthorInvite(inv.id, inv.storyId, false)
                      }
                      className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                    >
                      <X className="h-3.5 w-3.5" />
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}
        <div className="folio-bento p-4 sm:p-6">
          {items.length === 0 ? (
            <div className="py-12 text-center text-sm text-ink-muted">
              {t("noNotificationsYet", "No notifications yet.")}
            </div>
          ) : (
            <div className="divide-y divide-border-subtle">
              {items.map((n) => {
                const href = resolveNotificationHref(n);
                const Icon =
                  n.type === "subscription_expiring" ||
                  n.type === "subscription_expired" ||
                  n.type === "writer_subscription_expiring" ||
                  n.type === "writer_subscription_expired"
                    ? Crown
                    : n.type === "smart_discovery"
                      ? Sparkles
                      : n.type === "like" || n.type === "story_like" || n.type === "social_interaction"
                    ? Heart
                    : n.type === "follow" || n.type === "co_author_invite"
                      ? UserPlus
                      : [
                          "chapter",
                          "story",
                          "new_story",
                          "new_chapter",
                          "library_add",
                        ].includes(n.type)
                        ? BookOpen
                        : [
                            "coin",
                            "gift",
                            "gift_chapter",
                            "patron",
                            "tip",
                            "purchase",
                          ].includes(n.type)
                          ? Diamond
                          : MessageCircle;
                return (
                  <Link
                    prefetch={false}
                    key={n.id}
                    href={href}
                    onClick={() => {
                      if (!n.isRead) markSingleRead(n.id);
                    }}
                    className={`flex items-start gap-3.5 py-3.5 px-2 -mx-2 rounded-[12px] hover:bg-elevated/60 transition-colors ${
                      !n.isRead ? "bg-[var(--signal-coral)]/5" : ""
                    }`}
                  >
                    <div className="h-10 w-10 rounded-full bg-elevated border border-border-subtle flex items-center justify-center shrink-0">
                      <Icon className="h-4 w-4 text-coral" />
                    </div>
                    <div className="flex-1 min-w-0">
                      <div className="flex items-center justify-between gap-2">
                        <span
                          className={`text-sm ${
                            n.isRead ? "font-medium" : "font-bold text-ink-primary"
                          }`}
                        >
                          {n.title || n.body}
                        </span>
                        <span className="folio-mono text-[11px] text-ink-muted shrink-0">
                          {formatRelativeTr(n.timestamp, t, locale)}
                        </span>
                      </div>
                      {n.title && n.body && (
                        <p className="text-xs text-ink-secondary mt-0.5 line-clamp-2">
                          {n.body}
                        </p>
                      )}
                    </div>
                    {!n.isRead && (
                      <span className="h-2.5 w-2.5 rounded-full bg-coral mt-2 shrink-0" />
                    )}
                  </Link>
                );
              })}
            </div>
          )}
        </div>
        </div>
      ) : (
        <div className="folio-bento p-6 space-y-4">
          <h2 className="folio-display text-lg font-bold">
            {t("webSendFeedbackTitle", "Send Feedback or Bug Report to the Team")}
          </h2>
          {fbSuccess && (
            <div className="folio-bento-elevated p-3 text-sm text-[var(--status-success)] font-semibold">
              {t("feedbackSentSuccess", "Your feedback has been submitted. Thank you!")}
            </div>
          )}
          <form onSubmit={handleSendFeedback} className="space-y-3">
            <textarea
              required
              rows={4}
              value={fbMsg}
              onChange={(e) => {
                setFbMsg(e.target.value);
                setFbSuccess(false);
              }}
              placeholder={t("feedbackHint", "Describe the issue or suggestion you encountered...")}
              className="w-full rounded-[14px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <button
              type="submit"
              disabled={!fbMsg.trim() || sendingFb}
              className="folio-btn folio-btn-coral disabled:opacity-50"
            >
              <Send className="h-4 w-4" />
              <span>{sendingFb ? t("sending", "Sending...") : t("send", "Send")}</span>
            </button>
          </form>
        </div>
      )}
    </div>
  );
}
