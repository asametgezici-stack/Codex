"use client";

import React, { useCallback, useEffect, useState } from "react";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  serverTimestamp,
  Timestamp,
  updateDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { Edit3, Megaphone, RefreshCw, Trash2, X } from "lucide-react";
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

type PopupRow = Record<string, unknown> & { id: string };

export function WebAdminPopupsManager() {
  const { t } = useI18n();
  const [popups, setPopups] = useState<PopupRow[]>([]);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [title, setTitle] = useState("");
  const [message, setMessage] = useState("");
  const [buttonText, setButtonText] = useState("");
  const [announcementType, setAnnouncementType] = useState<"info" | "update">("info");
  const [sourceLang, setSourceLang] = useState("tr");
  const [targetPlatform, setTargetPlatform] = useState<"all" | "mobile" | "web" | "android" | "ios">("all");
  const [activeDays, setActiveDays] = useState(7);
  const [updateVersion, setUpdateVersion] = useState("");
  const [androidUrl, setAndroidUrl] = useState("");
  const [iosUrl, setIosUrl] = useState("");
  const [actionUrl, setActionUrl] = useState("");
  const [isForceUpdate, setIsForceUpdate] = useState(false);
  const [reBroadcast, setReBroadcast] = useState(false);
  const [autoTranslate60, setAutoTranslate60] = useState(true);
  const [saving, setSaving] = useState(false);
  const [progress, setProgress] = useState("");
  const [statusMsg, setStatusMsg] = useState("");

  const loadPopups = useCallback(async () => {
    const snap = await getDocs(
      query(collection(db, "app_popups"), orderBy("createdAt", "desc"), limit(40))
    );
    setPopups(snap.docs.map((d) => ({ id: d.id, ...d.data() })));
  }, []);

  useEffect(() => {
    loadPopups().catch(() => {});
  }, [loadPopups]);

  const resetForm = () => {
    setEditingId(null);
    setTitle("");
    setMessage("");
    setButtonText("");
    setAnnouncementType("info");
    setSourceLang("tr");
    setTargetPlatform("all");
    setActiveDays(7);
    setUpdateVersion("");
    setAndroidUrl("");
    setIosUrl("");
    setActionUrl("");
    setIsForceUpdate(false);
    setReBroadcast(false);
    setAutoTranslate60(true);
  };

  const startEdit = (p: PopupRow) => {
    setEditingId(p.id);
    setTitle(String(p.title || ""));
    setMessage(String(p.message || ""));
    setButtonText(String(p.actionButtonText || ""));
    setAnnouncementType(p.announcementType === "update" ? "update" : "info");
    const plat = String(p.targetPlatform || "all");
    setTargetPlatform(
      (["all", "mobile", "web", "android", "ios"].includes(plat) ? plat : "all") as typeof targetPlatform
    );
    setActiveDays(Number(p.activeDays ?? 7) || 7);
    setUpdateVersion(String(p.updateVersion || ""));
    setAndroidUrl(String(p.androidUrl || ""));
    setIosUrl(String(p.iosUrl || ""));
    setActionUrl(String(p.actionUrl || ""));
    setIsForceUpdate(p.isForceUpdate === true);
    setReBroadcast(false);
    setAutoTranslate60(false);
  };

  const handleSave = async () => {
    if (!title.trim() || !message.trim() || saving) return;
    setSaving(true);
    setStatusMsg("");
    try {
      const titles: Record<string, string> = { [sourceLang]: title.trim() };
      const messages: Record<string, string> = { [sourceLang]: message.trim() };
      const actionButtonTexts: Record<string, string> = {};
      if (buttonText.trim()) actionButtonTexts[sourceLang] = buttonText.trim();

      if (autoTranslate60) {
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
                message: message.trim(),
                ...(buttonText.trim() ? { buttonText: buttonText.trim() } : {}),
              },
            });
            const trMap = res.data?.translations || {};
            for (const lang of chunk) {
              titles[lang] = trMap.title?.[lang] || title.trim();
              messages[lang] = trMap.message?.[lang] || message.trim();
              if (buttonText.trim()) {
                actionButtonTexts[lang] = trMap.buttonText?.[lang] || buttonText.trim();
              }
            }
          } catch {
            for (const lang of chunk) {
              titles[lang] = title.trim();
              messages[lang] = message.trim();
              if (buttonText.trim()) actionButtonTexts[lang] = buttonText.trim();
            }
          }
          setProgress(`${Math.min(i + chunk.length, targets.length)}/${targets.length}`);
        }
      }

      const expiresAt =
        activeDays > 0
          ? Timestamp.fromMillis(Date.now() + activeDays * 24 * 60 * 60 * 1000)
          : null;

      const basePayload: Record<string, unknown> = {
        title: title.trim(),
        message: message.trim(),
        actionButtonText: buttonText.trim() || null,
        actionUrl: actionUrl.trim() || null,
        announcementType,
        updateVersion: updateVersion.trim() || null,
        androidUrl: androidUrl.trim() || null,
        iosUrl: iosUrl.trim() || null,
        isForceUpdate,
        activeDays,
        expiresAt,
        targetLanguage: "all",
        targetPlatform,
        ...(autoTranslate60 ? { titles, messages, actionButtonTexts } : {}),
        updatedAt: serverTimestamp(),
      };

      if (editingId) {
        if (reBroadcast) basePayload.revision = increment(1);
        await updateDoc(doc(db, "app_popups", editingId), basePayload);
      } else {
        await addDoc(collection(db, "app_popups"), {
          ...basePayload,
          titles,
          messages,
          actionButtonTexts,
          isActive: true,
          revision: 1,
          viewCount: 0,
          clickCount: 0,
          createdAt: serverTimestamp(),
        });
      }

      setStatusMsg(t("success", "Success"));
      resetForm();
      await loadPopups();
    } catch (err) {
      setStatusMsg(String(err));
    } finally {
      setSaving(false);
      setProgress("");
    }
  };

  return (
    <div className="folio-bento p-6 space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-2">
          <Megaphone className="h-5 w-5 text-petrol" />
          <h2 className="folio-display text-xl font-bold">
            {t("webAdminPopupsHeading", "Pop-up Banners & App Updates")} (60 Lang)
          </h2>
        </div>
        {editingId && (
          <button
            type="button"
            onClick={resetForm}
            className="rounded-lg border border-border-subtle px-2.5 py-1 text-xs inline-flex items-center gap-1 cursor-pointer"
          >
            <X className="h-3.5 w-3.5" />
            {t("cancel", "Cancel")}
          </button>
        )}
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
        <input
          type="text"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          placeholder={t("webFieldTitle", "Title")}
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs sm:col-span-2"
        />
        <select
          value={announcementType}
          onChange={(e) => setAnnouncementType(e.target.value as "info" | "update")}
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
        >
          <option value="info">{t("webTypeInfo", "Info Popup")}</option>
          <option value="update">{t("updatesCategoryUpdate", "App Update")}</option>
        </select>
        <select
          value={targetPlatform}
          onChange={(e) => setTargetPlatform(e.target.value as typeof targetPlatform)}
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
        >
          <option value="all">Platform: All</option>
          <option value="mobile">Mobile</option>
          <option value="android">Android</option>
          <option value="ios">iOS</option>
          <option value="web">Web</option>
        </select>
      </div>

      <textarea
        rows={2}
        value={message}
        onChange={(e) => setMessage(e.target.value)}
        placeholder={t("webAdminPopupMessagePlaceholder", "Popup message")}
        className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-xs"
      />

      <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
        <input
          type="text"
          value={buttonText}
          onChange={(e) => setButtonText(e.target.value)}
          placeholder="Button Text"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="text"
          value={actionUrl}
          onChange={(e) => setActionUrl(e.target.value)}
          placeholder="Web / Action URL"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="number"
          min={0}
          value={activeDays}
          onChange={(e) => setActiveDays(Number(e.target.value) || 0)}
          placeholder="Active days (0=∞)"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <select
          value={sourceLang}
          onChange={(e) => setSourceLang(e.target.value)}
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
        >
          <option value="tr">Source: TR</option>
          <option value="en">Source: EN</option>
        </select>
      </div>

      {announcementType === "update" && (
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
          <input
            type="text"
            value={updateVersion}
            onChange={(e) => setUpdateVersion(e.target.value)}
            placeholder="Target Version (e.g. 3.2.11)"
            className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
          />
          <input
            type="text"
            value={androidUrl}
            onChange={(e) => setAndroidUrl(e.target.value)}
            placeholder="Google Play URL"
            className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
          />
          <input
            type="text"
            value={iosUrl}
            onChange={(e) => setIosUrl(e.target.value)}
            placeholder="App Store URL"
            className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
          />
        </div>
      )}

      <div className="flex flex-wrap items-center gap-4 text-xs">
        <label className="inline-flex items-center gap-1.5 cursor-pointer font-semibold">
          <input
            type="checkbox"
            checked={autoTranslate60}
            onChange={(e) => setAutoTranslate60(e.target.checked)}
          />
          60-Lang Auto-Translate
        </label>
        {announcementType === "update" && (
          <label className="inline-flex items-center gap-1.5 cursor-pointer font-semibold text-red-500">
            <input
              type="checkbox"
              checked={isForceUpdate}
              onChange={(e) => setIsForceUpdate(e.target.checked)}
            />
            Force Update
          </label>
        )}
        {editingId && (
          <label className="inline-flex items-center gap-1.5 cursor-pointer font-semibold text-coral">
            <input
              type="checkbox"
              checked={reBroadcast}
              onChange={(e) => setReBroadcast(e.target.checked)}
            />
            Re-broadcast (show again to all users)
          </label>
        )}
      </div>

      <div className="flex flex-wrap items-center gap-3">
        <button
          type="button"
          disabled={saving}
          onClick={handleSave}
          className="folio-btn folio-btn-coral h-10 !text-xs disabled:opacity-60"
        >
          {saving
            ? `${t("updatesTranslatingProgress", "Translating...")} (${progress})`
            : editingId
              ? t("save", "Save Changes")
              : t("webAdminPublishAnnouncementBtn", "Publish Popup")}
        </button>
        {statusMsg && <span className="text-xs font-semibold text-petrol">{statusMsg}</span>}
      </div>

      <div className="divide-y divide-border-subtle pt-2">
        {popups.map((p) => {
          const active = p.isActive !== false;
          const views = Number(p.viewCount || 0);
          const clicks = Number(p.clickCount || 0);
          const ctr = views > 0 ? ((clicks / views) * 100).toFixed(1) : "0.0";
          const langCount =
            p.titles && typeof p.titles === "object"
              ? Object.keys(p.titles as Record<string, unknown>).length
              : 1;
          return (
            <div key={p.id} className="py-3 flex flex-wrap justify-between items-center gap-3 text-xs">
              <div className="min-w-0 flex-1">
                <div className="font-bold text-ink-primary flex flex-wrap items-center gap-1.5">
                  <span>{String(p.title || "")}</span>
                  <span className="folio-mono text-[10px] text-petrol">({langCount} lang)</span>
                  {p.announcementType === "update" && (
                    <span className="rounded bg-coral/15 px-1.5 py-0.5 text-[10px] text-coral">
                      UPDATE {String(p.updateVersion || "")}
                    </span>
                  )}
                  {p.isForceUpdate === true && (
                    <span className="rounded bg-red-500/20 px-1.5 py-0.5 text-[10px] text-red-500">
                      FORCE
                    </span>
                  )}
                </div>
                <div className="text-ink-secondary line-clamp-1">{String(p.message || "")}</div>
                <div className="folio-mono text-[10px] text-ink-muted mt-0.5">
                  Platform: {String(p.targetPlatform || "all")} • Views: {views} • Clicks: {clicks} ({ctr}% CTR) • Rev: {Number(p.revision || 1)}
                </div>
              </div>
              <div className="flex flex-wrap items-center gap-1.5">
                <button
                  type="button"
                  onClick={() => startEdit(p)}
                  className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1"
                >
                  <Edit3 className="h-3 w-3" />
                  {t("edit", "Edit")}
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    await updateDoc(doc(db, "app_popups", p.id), { revision: increment(1) });
                    await loadPopups();
                  }}
                  title="Re-broadcast to all users"
                  className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer inline-flex items-center gap-1"
                >
                  <RefreshCw className="h-3 w-3" />
                  Reshow
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    await updateDoc(doc(db, "app_popups", p.id), { isActive: !active });
                    await loadPopups();
                  }}
                  className="rounded-lg border border-border-subtle px-2.5 py-1 hover:bg-elevated cursor-pointer"
                >
                  {active ? t("webAdminDeactivateBtn", "Deactivate") : t("webAdminActivateBtn", "Activate")}
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    await deleteDoc(doc(db, "app_popups", p.id));
                    await loadPopups();
                  }}
                  className="rounded-lg border border-red-500/30 px-2 py-1 text-red-500 hover:bg-red-500/10 cursor-pointer"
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
