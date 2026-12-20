"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import {
  addDoc,
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { getDownloadURL, getStorage, ref as storageRef, uploadBytes } from "firebase/storage";
import {
  ArrowDown,
  ArrowUp,
  Bell,
  Download,
  Globe,
  Plus,
  RefreshCw,
  Search,
  Send,
  Smartphone,
  Sparkles,
  Trash2,
  Trophy,
  Upload,
} from "lucide-react";
import { db, firebaseApp, functions } from "@/lib/firebase-client";
import { useI18n } from "@/components/LocaleProvider";
import {
  LANGUAGE_NAMES,
  SUPPORTED_LANGUAGE_CODES,
  type SupportedLocale,
} from "@/lib/i18n/languages";

/** Shared 60-language selector backed by SUPPORTED_LANGUAGE_CODES */
export function WebAdminLanguageSelect({
  value,
  onChange,
  includeAll = false,
  allLabel = "ALL (All 60 Languages)",
  className = "h-10 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs",
  ariaLabel = "Language",
}: {
  value: string;
  onChange: (code: string) => void;
  includeAll?: boolean;
  allLabel?: string;
  className?: string;
  ariaLabel?: string;
}) {
  return (
    <select
      value={value}
      onChange={(e) => onChange(e.target.value)}
      aria-label={ariaLabel}
      className={className}
    >
      {includeAll && <option value="all">{allLabel}</option>}
      {SUPPORTED_LANGUAGE_CODES.map((code) => (
        <option key={code} value={code}>
          {code.toUpperCase()} — {LANGUAGE_NAMES[code as SupportedLocale] || code}
        </option>
      ))}
    </select>
  );
}

/** 1. Dashboard Extras: Notification Retry Queue Summary (0 extra mount reads) + Manual Leaderboard Rebuild */
export function WebAdminDashboardExtras({
  initialRetryCount = 0,
}: {
  initialRetryCount?: number;
}) {
  const { t } = useI18n();
  const [checkedQueue, setCheckedQueue] = useState(false);
  const [pendingRetry, setPendingRetry] = useState(0);
  const [failedRetry, setFailedRetry] = useState(0);
  const [loadingQueue, setLoadingQueue] = useState(false);
  const [rebuildingLb, setRebuildingLb] = useState(false);
  const [msg, setMsg] = useState("");

  const loadQueue = useCallback(async () => {
    setLoadingQueue(true);
    try {
      const snap = await getDocs(
        query(collection(db, "notification_retry_queue"), limit(40))
      ).catch(() => null);
      if (!snap) return;
      let p = 0;
      let f = 0;
      for (const d of snap.docs) {
        const st = String(d.data()?.status || "");
        if (st === "pending") p++;
        else if (st === "failed") f++;
      }
      setPendingRetry(p);
      setFailedRetry(f);
      setCheckedQueue(true);
    } finally {
      setLoadingQueue(false);
    }
  }, []);

  const handleRebuildLeaderboards = async () => {
    setRebuildingLb(true);
    setMsg("");
    try {
      const fn = httpsCallable(functions, "rebuildLeaderboardsNow");
      await fn({});
      setMsg(t("adminLeaderboardRebuilt", "Leaderboards rebuilt successfully."));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setRebuildingLb(false);
    }
  };

  return (
    <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
      <div className="flex flex-wrap items-center gap-3 text-xs">
        <div className="flex items-center gap-2 flex-wrap">
          <Bell className="h-4 w-4 text-coral" />
          <span className="font-bold">
            {t("webAdminPushRetryQueueLabel", "Push Retry Queue")}:
          </span>
          {checkedQueue ? (
            <>
              <span className="rounded-full bg-amber-500/15 px-2 py-0.5 folio-mono text-amber-600 dark:text-amber-400 font-bold">
                Pending: {pendingRetry}
              </span>
              <span className="rounded-full bg-red-500/15 px-2 py-0.5 folio-mono text-red-500 font-bold">
                Failed: {failedRetry}
              </span>
            </>
          ) : (
            <span className="rounded-full bg-amber-500/15 px-2.5 py-0.5 folio-mono text-amber-600 dark:text-amber-400 font-bold">
              {t("webTotalLabel", "Total")}: {initialRetryCount}
            </span>
          )}
        </div>
        {msg && <span className="font-semibold text-petrol">{msg}</span>}
      </div>

      <div className="flex items-center gap-2">
        <button
          type="button"
          disabled={loadingQueue}
          onClick={() => loadQueue()}
          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs inline-flex items-center gap-1 cursor-pointer"
        >
          <RefreshCw className={`h-3.5 w-3.5 ${loadingQueue ? "animate-spin" : ""}`} />
          {t("webAdminInspectQueueBtn", "Inspect Queue")}
        </button>
        <button
          type="button"
          disabled={rebuildingLb}
          onClick={handleRebuildLeaderboards}
          className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs inline-flex items-center gap-1.5 disabled:opacity-60 cursor-pointer"
        >
          <Trophy className="h-3.5 w-3.5" />
          {rebuildingLb
            ? "..."
            : t("adminRebuildLeaderboardsBtn", "Rebuild Leaderboards")}
        </button>
      </div>
    </div>
  );
}

/** 2. Users Tab Extras: Send Direct Notification to Single User (no destructive client-side full scans) */
export function WebAdminUsersExtras({ onDone }: { onDone?: () => void }) {
  const { t } = useI18n();
  const [targetUid, setTargetUid] = useState("");
  const [notifTitle, setNotifTitle] = useState("");
  const [notifBody, setNotifBody] = useState("");
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState("");

  const sendDirectNotif = async () => {
    const uid = targetUid.trim();
    if (!uid || !notifTitle.trim() || !notifBody.trim()) return;
    setBusy(true);
    setMsg("");
    try {
      await addDoc(collection(db, "users", uid, "notifications"), {
        type: "system",
        title: notifTitle.trim(),
        body: notifBody.trim(),
        message: notifBody.trim(),
        isRead: false,
        needsUnreadIncrement: true,
        senderName: "Codex Admin",
        createdAt: serverTimestamp(),
        timestamp: serverTimestamp(),
      });
      setMsg(t("success", "Notification sent!"));
      setNotifTitle("");
      setNotifBody("");
      onDone?.();
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="folio-bento p-5 space-y-3">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-2 text-sm font-bold">
          <Send className="h-4 w-4 text-coral" />
          {t("adminSendDirectNotifTitle", "Direct User Notification")}
        </div>
      </div>
      <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
        <input
          type="text"
          value={targetUid}
          onChange={(e) => setTargetUid(e.target.value)}
          placeholder="User UID"
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="text"
          value={notifTitle}
          onChange={(e) => setNotifTitle(e.target.value)}
          placeholder={t("webFieldTitle", "Title")}
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <input
          type="text"
          value={notifBody}
          onChange={(e) => setNotifBody(e.target.value)}
          placeholder={t("webAdminPopupMessagePlaceholder", "Message")}
          className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
        />
        <button
          type="button"
          disabled={busy}
          onClick={sendDirectNotif}
          className="folio-btn folio-btn-coral h-9 !text-xs cursor-pointer"
        >
          {t("send", "Send")}
        </button>
      </div>
      {msg && <p className="text-xs font-semibold text-petrol">{msg}</p>}
    </div>
  );
}

/** 3. Featured Tab Extra: Cleanup Invalid / Deleted Featured Story IDs (scoped to active language or capped) */
export function WebAdminFeaturedCleanup({
  activeLang,
  onCleaned,
}: {
  activeLang?: string;
  onCleaned?: (updated?: Record<string, string[]>) => void;
}) {
  const { t } = useI18n();
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState("");

  const runCleanup = async () => {
    setBusy(true);
    setMsg("");
    try {
      const fRef = doc(db, "app_config", "featured");
      const snap = await getDoc(fRef);
      if (!snap.exists()) {
        setMsg("No featured config found.");
        return;
      }
      const data = snap.data() || {};
      const updates: Record<string, string[]> = {};
      const nextAll: Record<string, string[]> = {};
      let removed = 0;

      for (const [lang, rawIds] of Object.entries(data)) {
        if (!Array.isArray(rawIds)) continue;
        nextAll[lang] = rawIds.map(String);
        if (activeLang && lang !== activeLang) continue;
        const kept: string[] = [];
        for (const rawId of rawIds.slice(0, 60)) {
          const id = String(rawId || "").trim();
          if (!id) continue;
          const sSnap = await getDoc(doc(db, "stories", id)).catch(() => null);
          if (sSnap && sSnap.exists() && sSnap.data()?.isPublished === true) {
            kept.push(id);
          } else {
            removed++;
          }
        }
        if (kept.length !== rawIds.length) {
          updates[lang] = kept;
          nextAll[lang] = kept;
        }
      }

      if (Object.keys(updates).length > 0) {
        await updateDoc(fRef, updates);
      }
      setMsg(
        `${t("adminFeaturedCleanupDone", "Featured cleanup complete")}: ${removed} invalid IDs removed.`
      );
      onCleaned?.(nextAll);
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="flex flex-wrap items-center gap-3">
      <button
        type="button"
        disabled={busy}
        onClick={runCleanup}
        className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs inline-flex items-center gap-1.5 cursor-pointer"
      >
        <Trash2 className="h-3.5 w-3.5 text-coral" />
        {busy
          ? "..."
          : `${t("adminCleanupInvalidFeaturedBtn", "Clean Invalid Featured IDs")}${
              activeLang ? ` (${activeLang.toUpperCase()})` : ""
            }`}
      </button>
      {msg && <span className="text-xs font-semibold text-petrol">{msg}</span>}
    </div>
  );
}

/**
 * 4. Editor Picks Extras:
 * - `app_config/home.showEditorPicks` toggle
 * - Full Per-Language Editor Picks CRUD (add / remove / reorder story IDs across all 60 languages in `app_config/featured`)
 * - Server-backed story lookup via `adminSearchDirectory`
 * - Import from User Reading Lists into `featured_playlists`
 */
export function WebAdminEditorPicksExtras({
  onImported,
}: {
  onImported?: (newPlaylist?: Record<string, unknown> & { id: string }) => void;
}) {
  const { t } = useI18n();
  const [showEditorPicks, setShowEditorPicks] = useState(false);
  const [lists, setLists] = useState<Array<Record<string, unknown> & { id: string }>>([]);
  const [listsLoaded, setListsLoaded] = useState(false);

  // Per-language Editor Picks CRUD stored in `app_config/featured` (`editorPicks.{lang}` & `featured.{lang}` compatible)
  const [pickLang, setPickLang] = useState<string>("tr");
  const [editorPicksMap, setEditorPicksMap] = useState<Record<string, string[]>>({});
  const [storyMetaMap, setStoryMetaMap] = useState<
    Record<string, { title: string; authorName: string; language?: string }>
  >({});
  const [manualStoryId, setManualStoryId] = useState("");
  const [storyQuery, setStoryQuery] = useState("");
  const [storySearchResults, setStorySearchResults] = useState<
    Array<Record<string, unknown> & { id: string }>
  >([]);
  const [searchingStories, setSearchingStories] = useState(false);
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState("");

  const loadEditorPicksConfig = useCallback(async () => {
    const [homeSnap, featSnap] = await Promise.all([
      getDoc(doc(db, "app_config", "home")).catch(() => null),
      getDoc(doc(db, "app_config", "featured")).catch(() => null),
    ]);
    if (homeSnap?.exists()) {
      setShowEditorPicks(homeSnap.data()?.showEditorPicks === true);
    }
    const rawFeat = (featSnap?.data() || {}) as Record<string, unknown>;
    const rawMap =
      rawFeat.editorPicks && typeof rawFeat.editorPicks === "object"
        ? (rawFeat.editorPicks as Record<string, unknown>)
        : {};
    const parsed: Record<string, string[]> = {};
    for (const [lang, arr] of Object.entries(rawMap)) {
      if (Array.isArray(arr)) {
        parsed[lang] = arr.map((x) => String(x || "").trim()).filter(Boolean);
      }
    }
    setEditorPicksMap(parsed);
  }, []);

  useEffect(() => {
    void loadEditorPicksConfig();
  }, [loadEditorPicksConfig]);

  // Lazily resolve story titles for currently selected language's editor picks
  const fetchedMetaIdsRef = useRef<Set<string>>(new Set());
  const currentPickIds = useMemo(
    () => editorPicksMap[pickLang] || [],
    [editorPicksMap, pickLang]
  );
  useEffect(() => {
    const missing = currentPickIds
      .filter((id) => !fetchedMetaIdsRef.current.has(id))
      .slice(0, 20);
    if (missing.length === 0) return;
    for (const id of missing) fetchedMetaIdsRef.current.add(id);
    let active = true;
    Promise.all(
      missing.map((id) =>
        getDoc(doc(db, "stories", id))
          .then((s) =>
            s.exists()
              ? {
                  id,
                  title: String(s.data()?.title || id),
                  authorName: String(s.data()?.authorName || ""),
                  language: String(s.data()?.language || ""),
                }
              : { id, title: id, authorName: "Not found" }
          )
          .catch(() => ({ id, title: id, authorName: "" }))
      )
    ).then((rows) => {
      if (!active) return;
      setStoryMetaMap((prev) => {
        const next = { ...prev };
        for (const r of rows) next[r.id] = r;
        return next;
      });
    });
    return () => {
      active = false;
    };
  }, [currentPickIds]);

  const persistEditorPicks = async (lang: string, nextIds: string[], successLabel: string) => {
    setBusy(true);
    setMsg("");
    const deduped = Array.from(new Set(nextIds.map((x) => x.trim()).filter(Boolean)));
    try {
      await setDoc(
        doc(db, "app_config", "featured"),
        {
          editorPicks: {
            [lang]: deduped,
          },
          updatedAt: serverTimestamp(),
        },
        { merge: true }
      );
      setEditorPicksMap((prev) => ({ ...prev, [lang]: deduped }));
      setMsg(successLabel);
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleAddStoryId = async (sidRaw: string, meta?: { title: string; authorName: string }) => {
    const sid = sidRaw.trim();
    if (!sid) return;
    if (currentPickIds.includes(sid)) {
      setMsg(t("webAdminAlreadyInEditorPicks", "Story is already in this language's Editor Picks."));
      return;
    }
    if (meta) {
      setStoryMetaMap((prev) => ({ ...prev, [sid]: meta }));
    }
    await persistEditorPicks(
      pickLang,
      [...currentPickIds, sid],
      t("webAdminEditorPickAdded", "Story added to Editor Picks.")
    );
    setManualStoryId("");
  };

  const handleRemoveStoryId = async (sid: string) => {
    await persistEditorPicks(
      pickLang,
      currentPickIds.filter((x) => x !== sid),
      t("webAdminEditorPickRemoved", "Story removed from Editor Picks.")
    );
  };

  const handleMoveStory = async (index: number, delta: -1 | 1) => {
    const targetIdx = index + delta;
    if (targetIdx < 0 || targetIdx >= currentPickIds.length) return;
    const copy = [...currentPickIds];
    const [moved] = copy.splice(index, 1);
    copy.splice(targetIdx, 0, moved);
    await persistEditorPicks(
      pickLang,
      copy,
      t("webAdminEditorPickReordered", "Editor Picks order saved.")
    );
  };

  const searchStoriesServer = async (e: React.FormEvent) => {
    e.preventDefault();
    setSearchingStories(true);
    setMsg("");
    try {
      const fn = httpsCallable<
        { target: "stories"; query: string; limit: number },
        { items?: Array<Record<string, unknown> & { id: string }> }
      >(functions, "adminSearchDirectory");
      const res = await fn({ target: "stories", query: storyQuery.trim(), limit: 12 });
      setStorySearchResults(Array.isArray(res.data?.items) ? res.data.items : []);
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setSearchingStories(false);
    }
  };

  const loadReadingLists = async () => {
    setBusy(true);
    try {
      const listSnap = await getDocs(
        query(collection(db, "reading_lists"), orderBy("createdAt", "desc"), limit(15))
      ).catch(() => getDocs(query(collection(db, "reading_lists"), limit(15))));
      setLists(listSnap.docs.map((d) => ({ id: d.id, ...d.data() })));
      setListsLoaded(true);
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const toggleShow = async (next: boolean) => {
    setShowEditorPicks(next);
    try {
      await setDoc(doc(db, "app_config", "home"), { showEditorPicks: next }, { merge: true });
      setMsg(t("success", "Saved"));
    } catch (err) {
      setShowEditorPicks(!next);
      setMsg(err instanceof Error ? err.message : String(err));
    }
  };

  const importList = async (item: Record<string, unknown> & { id: string }) => {
    setBusy(true);
    setMsg("");
    try {
      const newPayload = {
        title: String(item.title || item.name || "Reading List"),
        description: String(item.description || ""),
        coverUrl: String(item.coverUrl || ""),
        storyIds: Array.isArray(item.storyIds) ? item.storyIds : [],
        sourceReadingListId: item.id,
        isActive: true,
        priority: 0,
      };
      const ref = await addDoc(collection(db, "featured_playlists"), {
        ...newPayload,
        createdAt: serverTimestamp(),
      });
      setMsg(t("success", "Imported into Editor's Picks!"));
      onImported?.({ id: ref.id, ...newPayload });
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="folio-bento p-5 space-y-5">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <label className="inline-flex items-center gap-2 text-xs font-bold cursor-pointer">
          <input
            type="checkbox"
            checked={showEditorPicks}
            onChange={(e) => toggleShow(e.target.checked)}
            className="h-4 w-4 accent-[var(--signal-coral)]"
          />
          <Sparkles className="h-4 w-4 text-coral" />
          {t("adminShowEditorPicksToggle", "Show Editor's Picks section on Home")}
        </label>
        {msg && <span className="text-xs font-semibold text-petrol">{msg}</span>}
      </div>

      {/* Per-Language Editor Picks CRUD (60 languages, add/remove/reorder in app_config/featured) */}
      <div className="rounded-[16px] border border-border-subtle bg-elevated/40 p-4 space-y-3.5">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2 text-sm font-bold">
            <Globe className="h-4 w-4 text-coral" />
            <span>
              {t("webAdminEditorPicksPerLangTitle", "Per-Language Editor Picks")} (
              {pickLang.toUpperCase()} · {currentPickIds.length})
            </span>
          </div>
          <WebAdminLanguageSelect
            value={pickLang}
            onChange={setPickLang}
            ariaLabel="Editor Picks Language"
            className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
          />
        </div>

        {/* Add by Story ID directly */}
        <div className="flex flex-wrap gap-2">
          <input
            type="text"
            value={manualStoryId}
            onChange={(e) => setManualStoryId(e.target.value)}
            placeholder={t("webAdminPasteStoryIdPlaceholder", "Paste Story ID to add...")}
            className="h-9 flex-1 min-w-[200px] rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs folio-mono"
          />
          <button
            type="button"
            disabled={busy || !manualStoryId.trim()}
            onClick={() => handleAddStoryId(manualStoryId)}
            className="folio-btn folio-btn-coral h-9 !px-3.5 !text-xs inline-flex items-center gap-1 cursor-pointer disabled:opacity-50"
          >
            <Plus className="h-3.5 w-3.5" />
            {t("add", "Add Story ID")}
          </button>
        </div>

        {/* Server-side story search to add by title */}
        <form onSubmit={searchStoriesServer} className="flex flex-wrap gap-2">
          <div className="relative flex-1 min-w-[200px]">
            <Search className="pointer-events-none absolute left-2.5 top-2.5 h-3.5 w-3.5 text-ink-muted" />
            <input
              type="search"
              value={storyQuery}
              onChange={(e) => setStoryQuery(e.target.value)}
              placeholder={t(
                "webAdminSearchStoryDirectoryPlaceholder",
                "Search stories on server by title or ID..."
              )}
              className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-8 pr-3 text-xs"
            />
          </div>
          <button
            type="submit"
            disabled={searchingStories}
            className="folio-btn folio-btn-outline h-9 !px-3 !text-xs cursor-pointer"
          >
            {searchingStories ? "..." : t("search", "Search")}
          </button>
        </form>

        {storySearchResults.length > 0 && (
          <div className="rounded-[12px] border border-border-subtle bg-canvas divide-y divide-border-subtle max-h-48 overflow-y-auto">
            {storySearchResults.map((s) => {
              const already = currentPickIds.includes(s.id);
              return (
                <div
                  key={s.id}
                  className="px-3 py-2 flex items-center justify-between gap-2 text-xs"
                >
                  <div className="min-w-0">
                    <div className="font-semibold truncate">{String(s.title || s.id)}</div>
                    <div className="folio-mono text-[10px] text-ink-muted">
                      {String(s.authorName || "")} · {String(s.language || "").toUpperCase()} ·{" "}
                      {s.id}
                    </div>
                  </div>
                  <button
                    type="button"
                    disabled={busy || already}
                    onClick={() =>
                      handleAddStoryId(s.id, {
                        title: String(s.title || s.id),
                        authorName: String(s.authorName || ""),
                      })
                    }
                    className={`folio-btn !py-1 !px-2.5 !text-[11px] shrink-0 cursor-pointer ${
                      already ? "folio-btn-outline opacity-50" : "folio-btn-coral"
                    }`}
                  >
                    {already ? t("webAddedLabel", "Added") : t("add", "Add")}
                  </button>
                </div>
              );
            })}
          </div>
        )}

        {/* Ordered Current Picks for Selected Language */}
        {currentPickIds.length === 0 ? (
          <p className="text-xs text-ink-muted py-2">
            {t(
              "webAdminNoEditorPicksForLang",
              "No Editor Pick story IDs configured for this language yet."
            )}
          </p>
        ) : (
          <div className="divide-y divide-border-subtle rounded-[12px] border border-border-subtle bg-canvas">
            {currentPickIds.map((sid, idx) => {
              const meta = storyMetaMap[sid];
              return (
                <div
                  key={sid}
                  className="px-3 py-2 flex items-center justify-between gap-2 text-xs"
                >
                  <div className="min-w-0 flex items-center gap-2">
                    <span className="folio-mono text-[10px] font-bold text-coral w-5">
                      #{idx + 1}
                    </span>
                    <div className="min-w-0">
                      <div className="font-semibold truncate">{meta?.title || sid}</div>
                      <div className="folio-mono text-[10px] text-ink-muted truncate">
                        {meta?.authorName ? `${meta.authorName} · ` : ""}
                        {sid}
                      </div>
                    </div>
                  </div>
                  <div className="flex items-center gap-1 shrink-0">
                    <button
                      type="button"
                      disabled={busy || idx === 0}
                      onClick={() => handleMoveStory(idx, -1)}
                      className="rounded-lg border border-border-subtle p-1 hover:bg-elevated cursor-pointer disabled:opacity-35"
                      title="Move Up"
                    >
                      <ArrowUp className="h-3.5 w-3.5" />
                    </button>
                    <button
                      type="button"
                      disabled={busy || idx === currentPickIds.length - 1}
                      onClick={() => handleMoveStory(idx, 1)}
                      className="rounded-lg border border-border-subtle p-1 hover:bg-elevated cursor-pointer disabled:opacity-35"
                      title="Move Down"
                    >
                      <ArrowDown className="h-3.5 w-3.5" />
                    </button>
                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => handleRemoveStoryId(sid)}
                      className="rounded-lg border border-red-500/30 p-1 text-red-500 hover:bg-red-500/10 cursor-pointer"
                      title={t("remove", "Remove")}
                    >
                      <Trash2 className="h-3.5 w-3.5" />
                    </button>
                  </div>
                </div>
              );
            })}
          </div>
        )}
      </div>

      {/* Lazy-Loaded User Reading Lists Importer */}
      <div className="space-y-2">
        <div className="flex items-center justify-between gap-2">
          <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted">
            {t("adminImportReadingListsTitle", "Import from User Reading Lists")}
          </div>
          <button
            type="button"
            disabled={busy}
            onClick={loadReadingLists}
            className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px] cursor-pointer"
          >
            {listsLoaded
              ? t("refresh", "Refresh Lists")
              : t("webAdminLoadReadingListsBtn", "Load Reading Lists")}
          </button>
        </div>
        {lists.length > 0 && (
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
            {lists.slice(0, 8).map((rl) => (
              <div
                key={rl.id}
                className="flex items-center justify-between gap-2 rounded-[10px] border border-border-subtle bg-elevated/60 px-3 py-2 text-xs"
              >
                <span className="truncate font-semibold">
                  {String(rl.title || rl.name || rl.id)} (
                  {Array.isArray(rl.storyIds) ? rl.storyIds.length : 0})
                </span>
                <button
                  type="button"
                  disabled={busy}
                  onClick={() => importList(rl)}
                  className="rounded-lg border border-coral/40 px-2 py-0.5 text-coral hover:bg-coral/10 cursor-pointer inline-flex items-center gap-1 shrink-0"
                >
                  <Download className="h-3 w-3" />
                  Import
                </button>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}

/** 5. Config Tab Extras: App Version, mustUpdate Toggle, Store URLs & Brand Logo Upload/Reset */
export function WebAdminConfigExtras() {
  const { t } = useI18n();
  const [latestVersion, setLatestVersion] = useState("");
  const [mustUpdate, setMustUpdate] = useState(false);
  const [androidStoreUrl, setAndroidStoreUrl] = useState("");
  const [iosStoreUrl, setIosStoreUrl] = useState("");
  const [logoUrl, setLogoUrl] = useState("");
  const [saving, setSaving] = useState(false);
  const [msg, setMsg] = useState("");

  useEffect(() => {
    getDoc(doc(db, "app_config", "general"))
      .then((snap) => {
        const d = snap.data() || {};
        setLatestVersion(String(d.latestVersion || ""));
        setMustUpdate(d.mustUpdate === true);
        setAndroidStoreUrl(
          String(d.androidUpdateUrl || d.androidStoreUrl || d.playStoreUrl || "")
        );
        setIosStoreUrl(String(d.iosUpdateUrl || d.iosStoreUrl || d.appStoreUrl || ""));
        setLogoUrl(String(d.logoUrl || ""));
      })
      .catch(() => {});
  }, []);

  const saveAll = async () => {
    setSaving(true);
    setMsg("");
    try {
      const cleanVer = latestVersion.trim();
      const buildNum = cleanVer.includes("+") ? cleanVer.split("+").pop()?.trim() || "" : "";
      const versionPayload = {
        latestVersion: cleanVer,
        latestBuildNumber: buildNum,
        mustUpdate,
        androidUpdateUrl: androidStoreUrl.trim(),
        iosUpdateUrl: iosStoreUrl.trim(),
        updatedAt: serverTimestamp(),
      };
      await Promise.all([
        setDoc(
          doc(db, "app_config", "general"),
          {
            ...versionPayload,
            logoUrl: logoUrl.trim(),
          },
          { merge: true }
        ),
        setDoc(doc(db, "app_config", "versions"), versionPayload, { merge: true }).catch(
          () => {}
        ),
      ]);
      setMsg(t("success", "Saved"));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setSaving(false);
    }
  };

  const uploadLogoFile = async (file: File) => {
    setSaving(true);
    setMsg("");
    try {
      const storage = getStorage(firebaseApp);
      const ref = storageRef(storage, `app_assets/logo_${Date.now()}.png`);
      await uploadBytes(ref, file);
      const url = await getDownloadURL(ref);
      setLogoUrl(url);
      await setDoc(doc(db, "app_config", "general"), { logoUrl: url }, { merge: true });
      setMsg(t("success", "Logo uploaded!"));
    } catch (err) {
      setMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="folio-bento p-6 space-y-5">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-2">
          <Smartphone className="h-5 w-5 text-coral" />
          <h3 className="folio-display text-lg font-bold">
            {t("adminVersionBrandingTitle", "App Version, Store Links & Branding")}
          </h3>
        </div>
        <label className="inline-flex items-center gap-2 rounded-full border border-border-subtle bg-elevated/70 px-3 py-1.5 text-xs font-semibold cursor-pointer">
          <input
            type="checkbox"
            checked={mustUpdate}
            onChange={(e) => setMustUpdate(e.target.checked)}
            className="accent-[var(--signal-coral)]"
          />
          <span className={mustUpdate ? "text-red-500 font-bold" : "text-ink-secondary"}>
            {t("webAdminForceUpdateToggle", "Force Update (mustUpdate)")}
          </span>
        </label>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-3 text-xs">
        <input
          type="text"
          value={latestVersion}
          onChange={(e) => setLatestVersion(e.target.value)}
          placeholder="latestVersion (e.g. 3.2.11+79)"
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3"
        />
        <input
          type="text"
          value={androidStoreUrl}
          onChange={(e) => setAndroidStoreUrl(e.target.value)}
          placeholder="Google Play Store URL"
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3"
        />
        <input
          type="text"
          value={iosStoreUrl}
          onChange={(e) => setIosStoreUrl(e.target.value)}
          placeholder="Apple App Store URL"
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3"
        />
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-3 items-center text-xs">
        <input
          type="text"
          value={logoUrl}
          onChange={(e) => setLogoUrl(e.target.value)}
          placeholder="Custom Logo URL"
          className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 sm:col-span-2"
        />
        <div className="flex items-center gap-2">
          <label className="folio-btn folio-btn-outline h-10 !text-xs inline-flex items-center gap-1.5 cursor-pointer flex-1 justify-center">
            <Upload className="h-3.5 w-3.5" />
            Upload Logo
            <input
              type="file"
              accept="image/*"
              className="hidden"
              onChange={(e) => {
                const f = e.target.files?.[0];
                if (f) uploadLogoFile(f);
              }}
            />
          </label>
          <button
            type="button"
            onClick={async () => {
              setLogoUrl("");
              await setDoc(doc(db, "app_config", "general"), { logoUrl: "" }, { merge: true });
              setMsg("Logo reset.");
            }}
            className="rounded-lg border border-border-subtle px-2.5 h-10 hover:bg-elevated cursor-pointer"
          >
            Reset
          </button>
        </div>
      </div>

      <div className="flex flex-wrap items-center justify-end gap-4 text-xs">
        <button
          type="button"
          disabled={saving}
          onClick={saveAll}
          className="folio-btn folio-btn-coral h-9 !text-xs cursor-pointer"
        >
          {saving ? "..." : t("save", "Save")}
        </button>
      </div>
      {msg && <p className="text-xs font-semibold text-petrol">{msg}</p>}
    </div>
  );
}
