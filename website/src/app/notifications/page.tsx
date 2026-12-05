"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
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
  writeBatch,
} from "firebase/firestore";
import {
  Bell,
  BookOpen,
  CheckCheck,
  Diamond,
  Heart,
  MessageCircle,
  Send,
  UserPlus,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { formatRelativeTr } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";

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
  if (n.type === "follow" && n.senderId) return `/user/${n.senderId}`;
  if (n.type === "chat") return "/messages";
  if (n.storyId && n.chapterId) return `/read/${n.storyId}/${n.chapterId}`;
  if (n.storyId) return `/story/${n.storyId}`;
  if (n.postId) return `/discussion/${n.postId}`;
  if (
    n.relatedId &&
    ["post", "social_interaction", "social_reply", "quote", "discussion_comment", "discussion_reply"].includes(n.type)
  ) {
    return `/discussion/${n.relatedId}`;
  }
  if (n.relatedId && n.type !== "gift") return `/story/${n.relatedId}`;
  if (n.senderId) return `/user/${n.senderId}`;
  return "/notifications";
}

export default function NotificationsPage() {
  const { user, profile, loading } = useAuth();
  const { t } = useI18n();
  const [tab, setTab] = useState<"notifs" | "feedback">("notifs");
  const [items, setItems] = useState<NotifItem[]>([]);
  const [fbMsg, setFbMsg] = useState("");
  const [sendingFb, setSendingFb] = useState(false);
  const [fbSuccess, setFbSuccess] = useState(false);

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
            Bildirimlerini ve destek yanıtlarını görmek için hesabına giriş yap.
          </p>
          <Link href="/login?next=%2Fnotifications" className="folio-btn folio-btn-coral">
            {t("login", "Giriş Yap")}
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1040px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">ETKİNLİK</span>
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
              <span>{t("markAllRead", "Tümünü Okundu İşaretle")}</span>
            </button>
          )}
        </div>
      </div>

      {tab === "notifs" ? (
        <div className="folio-bento p-4 sm:p-6">
          {items.length === 0 ? (
            <div className="py-12 text-center text-sm text-ink-muted">
              {t("noNotificationsYet", "Henüz bir bildirimin yok.")}
            </div>
          ) : (
            <div className="divide-y divide-border-subtle">
              {items.map((n) => {
                const href = resolveNotificationHref(n);
                const Icon =
                  n.type === "like" || n.type === "story_like" || n.type === "social_interaction"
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
                          {formatRelativeTr(n.timestamp)}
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
      ) : (
        <div className="folio-bento p-6 space-y-4">
          <h2 className="folio-display text-lg font-bold">
            Ekibe Geri Bildirim veya Hata Raporu Gönder
          </h2>
          {fbSuccess && (
            <div className="folio-bento-elevated p-3 text-sm text-[var(--status-success)] font-semibold">
              Geri bildirimin iletildi. Teşekkürler!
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
              placeholder="Karşılaştığın sorunu veya önerini detaylandır..."
              className="w-full rounded-[14px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <button
              type="submit"
              disabled={!fbMsg.trim() || sendingFb}
              className="folio-btn folio-btn-coral disabled:opacity-50"
            >
              <Send className="h-4 w-4" />
              <span>{sendingFb ? "Gönderiliyor..." : "Gönder"}</span>
            </button>
          </form>
        </div>
      )}
    </div>
  );
}
