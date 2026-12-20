"use client";

import React, { useCallback, useEffect, useState } from "react";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { Bell, Edit3, Eye, EyeOff, Newspaper, Pin, Trash2, X } from "lucide-react";
import { db, functions } from "@/lib/firebase-client";
import { useI18n } from "@/components/LocaleProvider";

const ALL_60_LANGS = [
  "af", "am", "ar", "az", "bg", "bn", "bs", "cs", "da", "de",
  "el", "en", "es", "fa", "fi", "fil", "fr", "gu", "ha", "he",
  "hi", "hr", "hu", "id", "it", "ja", "ka", "kk", "km", "kn",
  "ko", "ky", "ml", "mr", "ms", "my", "nb", "nl", "pa", "pl",
  "pt", "ro", "ru", "sk", "sl", "sq", "sr", "sv", "sw", "ta",
  "te", "th", "tk", "tr", "uk", "ur", "uz", "vi", "yo", "zh",
];

type NewsRow = Record<string, unknown> & { id: string };

export function WebAdminNewsSection() {
  const { t } = useI18n();
  const [items, setItems] = useState<NewsRow[]>([]);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [title, setTitle] = useState("");
  const [body, setBody] = useState("");
  const [category, setCategory] = useState<"update" | "feature" | "news" | "maintenance">("update");
  const [sourceLang, setSourceLang] = useState("tr");
  const [versionTag, setVersionTag] = useState("");
  const [imageUrl, setImageUrl] = useState("");
  const [actionUrl, setActionUrl] = useState("");
  const [actionLabel, setActionLabel] = useState("");
  const [isPublished, setIsPublished] = useState(true);
  const [isPinned, setIsPinned] = useState(false);
  const [sendPush, setSendPush] = useState(true);
  const [publishing, setPublishing] = useState(false);
  const [pushingId, setPushingId] = useState<string | null>(null);
  const [progress, setProgress] = useState("");
  const [statusMsg, setStatusMsg] = useState("");

  const loadItems = useCallback(async () => {
    const snap = await getDocs(
      query(
        collection(db, "platform_announcements"),
        orderBy("createdAt", "desc"),
        limit(40)
      )
    );
    setItems(snap.docs.map((d) => ({ id: d.id, ...d.data() })));
  }, []);

  useEffect(() => {
    loadItems().catch(() => {});
  }, [loadItems]);

  const resetForm = () => {
    setEditingId(null);
    setTitle("");
    setBody("");
    setCategory("update");
    setSourceLang("tr");
    setVersionTag("");
    setImageUrl("");
    setActionUrl("");
    setActionLabel("");
    setIsPublished(true);
    setIsPinned(false);
    setSendPush(true);
  };

  const startEdit = (item: NewsRow) => {
    setEditingId(item.id);
    setTitle(String(item.title || ""));
    setBody(String(item.body || ""));
    const rawCat = String(item.category || "update");
    setCategory(
      (["update", "feature", "news", "maintenance"].includes(rawCat)
        ? rawCat
        : "update") as typeof category
    );
    setSourceLang(String(item.sourceLang || "tr"));
    setVersionTag(String(item.versionTag || ""));
    setImageUrl(String(item.imageUrl || ""));
    setActionUrl(String(item.actionUrl || ""));
    setActionLabel(String(item.actionLabel || ""));
    setIsPublished(item.isPublished !== false);
    setIsPinned(item.isPinned === true);
    setSendPush(false);
    setStatusMsg("");
  };

  const triggerPush = async (announcementId: string) => {
    setPushingId(announcementId);
    setStatusMsg("");
    try {
      const fn = httpsCallable<
        { announcementId: string },
        { success?: boolean; sentTopics?: number }
      >(functions, "broadcastPlatformAnnouncement");
      const res = await fn({ announcementId });
      setStatusMsg(
        res.data?.success
          ? `${t("updatesPushSentLabel", "Push sent")} (${res.data.sentTopics || 0} lang)`
          : t("error", "Error")
      );
      await loadItems();
    } catch (err) {
      setStatusMsg(String(err));
    } finally {
      setPushingId(null);
    }
  };

  const handleSave = async () => {
    if (!title.trim() || !body.trim() || publishing) return;
    setPublishing(true);
    setStatusMsg("");
    try {
      const titles: Record<string, string> = { [sourceLang]: title.trim() };
      const bodies: Record<string, string> = { [sourceLang]: body.trim() };
      const actionLabels: Record<string, string> = {};
      if (actionLabel.trim()) actionLabels[sourceLang] = actionLabel.trim();

      const targets = ALL_60_LANGS.filter((l) => l !== sourceLang);
      const translateBatchFn = httpsCallable<
        { sourceLang: string; targetLanguages: string[]; fields: Record<string, string> },
        { success?: boolean; translations?: Record<string, Record<string, string>> }
      >(functions, "adminTranslateBatch");
      setProgress(`0/${targets.length}`);
      for (let i = 0; i < targets.length; i += 20) {
        const chunk = targets.slice(i, i + 20);
        try {
          const res = await translateBatchFn({
            sourceLang,
            targetLanguages: chunk,
            fields: {
              title: title.trim(),
              body: body.trim(),
              ...(actionLabel.trim() ? { actionLabel: actionLabel.trim() } : {}),
            },
          });
          const trMap = res.data?.translations || {};
          for (const lang of chunk) {
            titles[lang] = trMap.title?.[lang] || title.trim();
            bodies[lang] = trMap.body?.[lang] || body.trim();
            if (actionLabel.trim()) {
              actionLabels[lang] = trMap.actionLabel?.[lang] || actionLabel.trim();
            }
          }
        } catch {
          for (const lang of chunk) {
            titles[lang] = title.trim();
            bodies[lang] = body.trim();
            if (actionLabel.trim()) actionLabels[lang] = actionLabel.trim();
          }
        }
        setProgress(`${Math.min(i + chunk.length, targets.length)}/${targets.length}`);
      }

      const payload = {
        title: title.trim(),
        body: body.trim(),
        sourceLang,
        category,
        versionTag: versionTag.trim() || null,
        imageUrl: imageUrl.trim() || null,
        actionUrl: actionUrl.trim() || null,
        actionLabel: actionLabel.trim() || null,
        titles,
        bodies,
        actionLabels,
        isPublished,
        isPinned,
        sendPush,
        updatedAt: serverTimestamp(),
      };

      let docId = editingId;
      if (editingId) {
        await updateDoc(doc(db, "platform_announcements", editingId), payload);
      } else {
        const ref = await addDoc(collection(db, "platform_announcements"), {
          ...payload,
          authorName: "Codex Admin",
          createdAt: serverTimestamp(),
        });
        docId = ref.id;
      }

      if (sendPush && isPublished && docId) {
        const fn = httpsCallable<
          { announcementId: string },
          { success?: boolean; sentTopics?: number }
        >(functions, "broadcastPlatformAnnouncement");
        const res = await fn({ announcementId: docId }).catch(() => null);
        setStatusMsg(
          res?.data?.success
            ? `${t("success", "Success")} • ${t("updatesPushSentLabel", "Push sent")} (${res.data.sentTopics || 0} lang)`
            : t("success", "Success")
        );
      } else {
        setStatusMsg(t("success", "Success"));
      }

      resetForm();
      await loadItems();
    } catch (err) {
      setStatusMsg(String(err));
    } finally {
      setPublishing(false);
      setProgress("");
    }
  };

  return (
    <div className="folio-bento p-6 space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-2.5">
          <Newspaper className="h-5 w-5 text-coral" />
          <h2 className="folio-display text-xl font-bold">
            {t("updatesAndNews", "Updates & News")} (60 Lang)
          </h2>
        </div>
        {editingId && (
          <button
            type="button"
            onClick={resetForm}
            className="rounded-lg border border-border-subtle px-2.5 py-1 text-xs inline-flex items-center gap-1 hover:bg-elevated cursor-pointer"
          >
            <X className="h-3.5 w-3.5" />
            {t("cancel", "Cancel")}
          </button>
        )}
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-2.5">
        <input
          type="text"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          placeholder={t("webFieldTitle", "Title")}
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs sm:col-span-2"
        />
        <div className="flex gap-2">
          <select
            value={category}
            onChange={(e) => setCategory(e.target.value as typeof category)}
            className="h-10 flex-1 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
          >
            <option value="update">{t("updatesCategoryUpdate", "Update")}</option>
            <option value="feature">{t("updatesCategoryFeature", "New Feature")}</option>
            <option value="news">{t("updatesCategoryNews", "News")}</option>
            <option value="maintenance">{t("updatesCategoryMaintenance", "Notice")}</option>
          </select>
          <select
            value={sourceLang}
            onChange={(e) => setSourceLang(e.target.value)}
            className="h-10 w-20 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
          >
            <option value="tr">TR</option>
            <option value="en">EN</option>
            <option value="de">DE</option>
            <option value="fr">FR</option>
            <option value="es">ES</option>
            <option value="ar">AR</option>
            <option value="ru">RU</option>
          </select>
        </div>
      </div>

      <textarea
        rows={3}
        value={body}
        onChange={(e) => setBody(e.target.value)}
        placeholder={t("webAdminPopupMessagePlaceholder", "Announcement message")}
        className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-xs"
      />

      <div className="grid grid-cols-1 sm:grid-cols-4 gap-2.5">
        <input
          type="text"
          value={versionTag}
          onChange={(e) => setVersionTag(e.target.value)}
          placeholder={t("updatesVersionTagHint", "Version tag (e.g. v3.2.11)")}
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="text"
          value={imageUrl}
          onChange={(e) => setImageUrl(e.target.value)}
          placeholder="Cover Image URL (optional)"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="text"
          value={actionUrl}
          onChange={(e) => setActionUrl(e.target.value)}
          placeholder="Action URL (optional)"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="text"
          value={actionLabel}
          onChange={(e) => setActionLabel(e.target.value)}
          placeholder="Action Button Text (optional)"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
      </div>

      <div className="flex flex-wrap items-center gap-4 text-xs">
        <label className="inline-flex items-center gap-1.5 cursor-pointer font-semibold">
          <input
            type="checkbox"
            checked={isPublished}
            onChange={(e) => setIsPublished(e.target.checked)}
          />
          {t("webPublishedLabel", "Published")}
        </label>
        <label className="inline-flex items-center gap-1.5 cursor-pointer font-semibold">
          <input
            type="checkbox"
            checked={isPinned}
            onChange={(e) => setIsPinned(e.target.checked)}
          />
          {t("updatesPinToggle", "Pin to top")}
        </label>
        <label className="inline-flex items-center gap-1.5 cursor-pointer font-semibold text-coral">
          <input
            type="checkbox"
            checked={sendPush}
            onChange={(e) => setSendPush(e.target.checked)}
          />
          <Bell className="h-3.5 w-3.5" />
          {t("updatesSendPushToggleTitle", "Send push notification to all users")}
        </label>
      </div>

      <div className="flex flex-wrap items-center gap-3">
        <button
          type="button"
          disabled={publishing}
          onClick={handleSave}
          className="folio-btn folio-btn-coral h-10 !text-xs disabled:opacity-60"
        >
          {publishing
            ? `${t("updatesTranslatingProgress", "Translating...")} (${progress})`
            : editingId
              ? `${t("edit", "Edit")} & 60 Lang`
              : t("updatesPublishButton", "Publish & Translate (60 Languages)")}
        </button>
        {statusMsg && (
          <span className="text-xs font-semibold text-petrol">{statusMsg}</span>
        )}
      </div>

      <div className="divide-y divide-border-subtle pt-2">
        {items.map((item) => {
          const langCount =
            item.titles && typeof item.titles === "object"
              ? Object.keys(item.titles as Record<string, unknown>).length
              : 0;
          const published = item.isPublished !== false;
          return (
            <div
              key={item.id}
              className="py-3 flex flex-wrap items-center justify-between gap-3 text-xs"
            >
              <div className="min-w-0 flex-1">
                <div className="font-bold text-ink-primary flex flex-wrap items-center gap-1.5">
                  <span>{String(item.title || "")}</span>
                  <span className="folio-mono text-[10px] text-petrol">
                    ({langCount}/60 lang)
                  </span>
                  {!published && (
                    <span className="rounded bg-amber-500/20 px-1.5 py-0.5 text-[10px] text-amber-500">
                      DRAFT
                    </span>
                  )}
                  {Boolean(item.pushSentAt) && (
                    <span className="rounded bg-emerald-500/15 px-1.5 py-0.5 text-[10px] text-emerald-500">
                      {t("updatesPushSentLabel", "Push sent")}
                    </span>
                  )}
                </div>
                <div className="text-ink-secondary line-clamp-1">
                  {String(item.body || "")}
                </div>
              </div>
              <div className="flex flex-wrap items-center gap-1.5">
                <button
                  type="button"
                  onClick={() => startEdit(item)}
                  className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1"
                >
                  <Edit3 className="h-3 w-3" />
                  {t("edit", "Edit")}
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    await updateDoc(doc(db, "platform_announcements", item.id), {
                      isPublished: !published,
                    });
                    await loadItems();
                  }}
                  className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1"
                >
                  {published ? <Eye className="h-3 w-3" /> : <EyeOff className="h-3 w-3" />}
                  {published ? "Live" : "Draft"}
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    await updateDoc(doc(db, "platform_announcements", item.id), {
                      isPinned: !(item.isPinned === true),
                    });
                    await loadItems();
                  }}
                  className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1"
                >
                  <Pin className="h-3 w-3" />
                  {item.isPinned === true ? "Unpin" : "Pin"}
                </button>
                <button
                  type="button"
                  disabled={pushingId === item.id || !published}
                  onClick={() => triggerPush(item.id)}
                  className="rounded-lg border border-coral/40 px-2.5 py-1 text-coral hover:bg-coral/10 disabled:opacity-50 cursor-pointer inline-flex items-center gap-1"
                >
                  <Bell className="h-3 w-3" />
                  {pushingId === item.id ? "..." : "Push"}
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    await deleteDoc(doc(db, "platform_announcements", item.id));
                    await loadItems();
                  }}
                  className="rounded-lg border border-red-500/30 px-2.5 py-1 text-red-500 hover:bg-red-500/10 cursor-pointer inline-flex items-center gap-1"
                >
                  <Trash2 className="h-3 w-3" />
                </button>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
