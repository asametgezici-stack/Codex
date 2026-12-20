"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import {
  arrayRemove,
  arrayUnion,
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  query,
  updateDoc,
  where,
} from "firebase/firestore";
import { Globe, Lock, Plus, Search, Trash2, X } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { db } from "@/lib/firebase-client";

interface LiteStory {
  id: string;
  title: string;
  authorName: string;
  coverUrl: string;
}

interface PlaylistOwnerClientProps {
  listId: string;
  mode: "private_loader" | "owner_toolbar";
  creatorId?: string;
  initialIsPublic?: boolean;
  initialStoryIds?: string[];
}

export function PlaylistOwnerClient({
  listId,
  mode,
  creatorId,
  initialIsPublic = true,
  initialStoryIds = [],
}: PlaylistOwnerClientProps) {
  const { user, loading: authLoading } = useAuth();
  const { t } = useI18n();

  const [loadingPrivate, setLoadingPrivate] = useState(mode === "private_loader");
  const [notFoundOrDenied, setNotFoundOrDenied] = useState(false);
  const [listTitle, setListTitle] = useState("");
  const [listDesc, setListDesc] = useState("");
  const [isPublic, setIsPublic] = useState(initialIsPublic);
  const [storyIds, setStoryIds] = useState<string[]>(initialStoryIds);
  const [stories, setStories] = useState<LiteStory[]>([]);
  const [ownerUid, setOwnerUid] = useState(creatorId || "");

  const [pickerOpen, setPickerOpen] = useState(false);
  const [searchQ, setSearchQ] = useState("");
  const [pool, setPool] = useState<LiteStory[]>([]);
  const [loadingPool, setLoadingPool] = useState(false);
  const [busyId, setBusyId] = useState<string | null>(null);

  const isOwner = Boolean(user && ownerUid && user.uid === ownerUid);

  useEffect(() => {
    if (mode !== "private_loader") return;
    if (authLoading) return;
    if (!user) {
      setNotFoundOrDenied(true);
      setLoadingPrivate(false);
      return;
    }
    let cancelled = false;
    getDoc(doc(db, "reading_lists", listId))
      .then(async (snap) => {
        if (cancelled) return;
        if (!snap.exists()) {
          setNotFoundOrDenied(true);
          return;
        }
        const d = snap.data();
        const cid = String(d.creatorId || "");
        if (d.isPublic === false && cid !== user.uid) {
          setNotFoundOrDenied(true);
          return;
        }
        setOwnerUid(cid);
        setListTitle(String(d.name || d.title || t("webReadingList", "Reading List")));
        setListDesc(String(d.description || ""));
        setIsPublic(d.isPublic !== false);
        const ids = Array.isArray(d.storyIds)
          ? (d.storyIds as unknown[]).map(String).filter(Boolean).slice(0, 40)
          : [];
        setStoryIds(ids);

        const loaded = await Promise.all(
          ids.map(async (sid) => {
            const sSnap = await getDoc(doc(db, "stories", sid)).catch(() => null);
            if (!sSnap || !sSnap.exists()) return null;
            const sd = sSnap.data();
            return {
              id: sSnap.id,
              title: String(sd.title || "Untitled"),
              authorName: String(sd.authorName || ""),
              coverUrl: String(sd.coverUrl || ""),
            };
          })
        );
        if (!cancelled) {
          setStories(loaded.filter((x): x is LiteStory => x !== null));
        }
      })
      .catch(() => {
        if (!cancelled) setNotFoundOrDenied(true);
      })
      .finally(() => {
        if (!cancelled) setLoadingPrivate(false);
      });
    return () => {
      cancelled = true;
    };
  }, [mode, listId, user, authLoading, t]);

  const openPicker = async () => {
    setPickerOpen(true);
    if (pool.length > 0) return;
    setLoadingPool(true);
    try {
      const snap = await getDocs(
        query(collection(db, "stories"), where("isPublished", "==", true), limit(40))
      );
      setPool(
        snap.docs.map((d) => ({
          id: d.id,
          title: String(d.data().title || "Untitled"),
          authorName: String(d.data().authorName || ""),
          coverUrl: String(d.data().coverUrl || ""),
        }))
      );
    } catch {
      // ignore cleanly
    } finally {
      setLoadingPool(false);
    }
  };

  const toggleVisibility = async () => {
    if (!isOwner) return;
    const next = !isPublic;
    setIsPublic(next);
    await updateDoc(doc(db, "reading_lists", listId), { isPublic: next }).catch(() => {
      setIsPublic(!next);
    });
  };

  const addStory = async (st: LiteStory) => {
    if (!isOwner || busyId) return;
    setBusyId(st.id);
    try {
      await updateDoc(doc(db, "reading_lists", listId), {
        storyIds: arrayUnion(st.id),
      });
      setStoryIds((prev) => (prev.includes(st.id) ? prev : [...prev, st.id]));
      setStories((prev) => (prev.some((x) => x.id === st.id) ? prev : [...prev, st]));
    } finally {
      setBusyId(null);
    }
  };

  const removeStory = async (sid: string) => {
    if (!isOwner || busyId) return;
    setBusyId(sid);
    try {
      await updateDoc(doc(db, "reading_lists", listId), {
        storyIds: arrayRemove(sid),
      });
      setStoryIds((prev) => prev.filter((x) => x !== sid));
      setStories((prev) => prev.filter((x) => x.id !== sid));
    } finally {
      setBusyId(null);
    }
  };

  const filteredPool = pool.filter((s) => {
    if (storyIds.includes(s.id)) return false;
    const q = searchQ.trim().toLowerCase();
    if (!q) return true;
    return (
      s.title.toLowerCase().includes(q) || s.authorName.toLowerCase().includes(q)
    );
  });

  const ownerControls = isOwner ? (
    <div className="flex flex-wrap items-center gap-2 pt-2">
      <button
        type="button"
        onClick={openPicker}
        className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
      >
        <Plus className="h-3.5 w-3.5" />
        <span>{t("addToList", "Add Story")}</span>
      </button>
      <button
        type="button"
        onClick={toggleVisibility}
        className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs cursor-pointer"
      >
        {isPublic ? <Globe className="h-3.5 w-3.5" /> : <Lock className="h-3.5 w-3.5" />}
        <span>
          {isPublic
            ? t("publicList", "Public")
            : t("privateList", "Private List")}
        </span>
      </button>
    </div>
  ) : null;

  const pickerModal = pickerOpen ? (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm">
      <div className="folio-bento w-full max-w-md max-h-[80vh] flex flex-col p-5 space-y-3">
        <div className="flex items-center justify-between">
          <h3 className="folio-display text-base font-bold">
            {t("addToList", "Add Story to List")}
          </h3>
          <button
            type="button"
            onClick={() => setPickerOpen(false)}
            className="text-ink-muted hover:text-ink-primary cursor-pointer"
          >
            <X className="h-5 w-5" />
          </button>
        </div>
        <div className="relative">
          <Search className="h-4 w-4 text-ink-muted absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={searchQ}
            onChange={(e) => setSearchQ(e.target.value)}
            placeholder={t("searchInStories", "Search stories...")}
            className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-xs"
          />
        </div>
        <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
          {loadingPool ? (
            <p className="py-6 text-center text-xs text-ink-muted">
              {t("loading", "Loading...")}
            </p>
          ) : filteredPool.length === 0 ? (
            <p className="py-6 text-center text-xs text-ink-muted">
              {t("noStoriesFound", "No stories found.")}
            </p>
          ) : (
            filteredPool.map((st) => (
              <div
                key={st.id}
                className="flex items-center justify-between gap-3 py-2.5"
              >
                <div className="min-w-0">
                  <div className="text-xs font-bold truncate">{st.title}</div>
                  <div className="text-[11px] text-ink-muted truncate">
                    {st.authorName}
                  </div>
                </div>
                <button
                  type="button"
                  disabled={busyId === st.id}
                  onClick={() => addStory(st)}
                  className="folio-btn folio-btn-coral !py-1 !px-3 !text-[11px] shrink-0 cursor-pointer"
                >
                  + {t("add", "Add")}
                </button>
              </div>
            ))
          )}
        </div>
      </div>
    </div>
  ) : null;

  if (mode === "owner_toolbar") {
    return (
      <>
        {ownerControls}
        {pickerModal}
      </>
    );
  }

  if (loadingPrivate) {
    return (
      <div className="mx-auto max-w-[1100px] px-4 py-16 text-center text-sm text-ink-muted">
        {t("loading", "Loading...")}
      </div>
    );
  }

  if (notFoundOrDenied) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <Lock className="h-9 w-9 text-ink-muted mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("webListNotFound", "List Not Found")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webPrivateListNotice",
              "This reading list is private or no longer available. Log in as the owner to view private lists."
            )}
          </p>
          <div className="flex justify-center gap-3 pt-2">
            <Link prefetch={false} href="/library?tab=lists" className="folio-btn folio-btn-coral">
              {t("library", "Library")}
            </Link>
            <Link prefetch={false} href="/explore" className="folio-btn folio-btn-outline">
              {t("discover", "Explore")}
            </Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 space-y-3">
        <div className="flex flex-wrap items-center gap-2">
          <span className="folio-badge folio-badge-coral">
            {isPublic
              ? t("publicList", "Public")
              : t("privateList", "Private List")}
          </span>
          <span className="folio-mono text-xs text-ink-muted">
            {stories.length} {t("stories", "Stories")}
          </span>
        </div>
        <h1 className="folio-display text-3xl font-bold">{listTitle}</h1>
        {listDesc && <p className="text-sm text-ink-secondary">{listDesc}</p>}
        {ownerControls}
      </div>

      {stories.length === 0 ? (
        <div className="folio-bento p-10 text-center text-sm text-ink-muted">
          {t("noStoriesFound", "No stories in this list yet.")}
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {stories.map((st) => (
            <div
              key={st.id}
              className="folio-bento p-4 flex items-center justify-between gap-3"
            >
              <Link
                prefetch={false}
                href={`/story/${st.id}`}
                className="min-w-0 flex-1 hover:text-coral"
              >
                <div className="folio-display text-sm font-bold truncate">
                  {st.title}
                </div>
                <div className="text-xs text-ink-muted truncate">
                  {st.authorName}
                </div>
              </Link>
              {isOwner && (
                <button
                  type="button"
                  disabled={busyId === st.id}
                  onClick={() => removeStory(st.id)}
                  className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1.5"
                  title={t("remove", "Remove")}
                >
                  <Trash2 className="h-4 w-4" />
                </button>
              )}
            </div>
          ))}
        </div>
      )}
      {pickerModal}
    </div>
  );
}
