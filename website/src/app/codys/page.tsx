"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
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
  setDoc,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  Bookmark,
  BookOpen,
  ChevronDown,
  ChevronUp,
  Flame,
  Heart,
  Image as ImageIcon,
  LayoutGrid,
  MessageCircle,
  Play,
  Plus,
  Send,
  Trash2,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { formatRelativeTr, sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";

interface Teaser {
  id: string;
  storyId: string;
  authorId: string;
  authorName: string;
  authorPic: string;
  storyTitle: string;
  teaserText: string;
  description: string;
  backgroundImageUrl: string;
  gradientColors: string[];
  likesCount: number;
  createdAt: string;
}

interface TeaserComment {
  id: string;
  userId?: string;
  userName: string;
  text: string;
  createdAt: string;
}

const GRADIENT_PRESETS: string[][] = [
  ["#1A1B26", "#E84A27"],
  ["#0E4D64", "#111110"],
  ["#2B1D0F", "#B45309"],
  ["#3B0764", "#9D174D"],
];

export default function CodysPage() {
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t } = useI18n();

  const [tab, setTab] = useState<"feed" | "saved">("feed");
  const [viewMode, setViewMode] = useState<"grid" | "reel">("grid");
  const [reelIdx, setReelIdx] = useState(0);
  const [teasers, setTeasers] = useState<Teaser[]>([]);
  const [savedIds, setSavedIds] = useState<Set<string>>(new Set());
  const [likedIds, setLikedIds] = useState<Set<string>>(new Set());
  const [loading, setLoading] = useState(true);

  // Comments Drawer
  const [activeCommentId, setActiveCommentId] = useState<string | null>(null);
  const [comments, setComments] = useState<TeaserComment[]>([]);
  const [commentDraft, setCommentDraft] = useState("");

  // Create Modal
  const [createOpen, setCreateOpen] = useState(false);
  const [myStories, setMyStories] = useState<Array<{ id: string; title: string }>>([]);
  const [selectedStoryId, setSelectedStoryId] = useState("");
  const [quoteText, setQuoteText] = useState("");
  const [gradientIdx, setGradientIdx] = useState(0);
  const [bgFile, setBgFile] = useState<File | null>(null);
  const [creating, setCreating] = useState(false);

  const loadTeasers = async () => {
    try {
      const snap = await getDocs(
        query(collection(db, "story_teasers"), orderBy("createdAt", "desc"), limit(30))
      );
      setTeasers(
        snap.docs.map((d) => {
          const data = d.data();
          const ts = data.createdAt?.toDate?.()
            ? data.createdAt.toDate().toISOString()
            : "";
          return {
            id: d.id,
            storyId: String(data.storyId || ""),
            authorId: String(data.authorId || ""),
            authorName: String(data.authorName || data.storyAuthorName || "Yazar"),
            authorPic: String(data.authorPic || ""),
            storyTitle: String(data.storyTitle || ""),
            teaserText: String(data.teaserText || ""),
            description: String(data.description || ""),
            backgroundImageUrl: sanitizeCoverUrl(data.backgroundImageUrl),
            gradientColors: Array.isArray(data.gradientColors)
              ? data.gradientColors.map(String)
              : ["#141619", "#E84A27"],
            likesCount: Number(data.likesCount || 0),
            createdAt: ts,
          };
        })
      );
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    const id = setTimeout(() => {
      void loadTeasers();
    }, 0);
    return () => clearTimeout(id);
  }, []);

  useEffect(() => {
    if (!user) return;
    getDocs(collection(db, "users", user.uid, "saved_teasers"))
      .then((snap) => setSavedIds(new Set(snap.docs.map((d) => d.id))))
      .catch(() => {});

    getDocs(
      query(
        collection(db, "stories"),
        where("authorId", "==", user.uid),
        where("isPublished", "==", true)
      )
    )
      .then((snap) =>
        setMyStories(
          snap.docs.map((d) => ({ id: d.id, title: String(d.data().title || "") }))
        )
      )
      .catch(() => {});
  }, [user]);

  const toggleLike = async (item: Teaser) => {
    if (!user) {
      router.push("/login?next=%2Fcodys");
      return;
    }
    const nextLiked = !likedIds.has(item.id);
    setLikedIds((prev) => {
      const copy = new Set(prev);
      if (nextLiked) copy.add(item.id);
      else copy.delete(item.id);
      return copy;
    });
    setTeasers((prev) =>
      prev.map((x) =>
        x.id === item.id
          ? { ...x, likesCount: Math.max(0, x.likesCount + (nextLiked ? 1 : -1)) }
          : x
      )
    );

    const likeRef = doc(db, "story_teasers", item.id, "likes", user.uid);
    const tRef = doc(db, "story_teasers", item.id);
    if (nextLiked) {
      await setDoc(likeRef, { createdAt: serverTimestamp() }).catch(() => {});
      await updateDoc(tRef, { likesCount: increment(1) }).catch(() => {});
    } else {
      await deleteDoc(likeRef).catch(() => {});
      await updateDoc(tRef, { likesCount: increment(-1) }).catch(() => {});
    }
  };

  const toggleSave = async (item: Teaser) => {
    if (!user) {
      router.push("/login?next=%2Fcodys");
      return;
    }
    const nextSaved = !savedIds.has(item.id);
    setSavedIds((prev) => {
      const copy = new Set(prev);
      if (nextSaved) copy.add(item.id);
      else copy.delete(item.id);
      return copy;
    });

    const saveRef = doc(db, "users", user.uid, "saved_teasers", item.id);
    if (nextSaved) {
      await setDoc(saveRef, {
        teaserId: item.id,
        teaserText: item.teaserText,
        storyTitle: item.storyTitle,
        authorName: item.authorName,
        savedAt: serverTimestamp(),
      }).catch(() => {});
    } else {
      await deleteDoc(saveRef).catch(() => {});
    }
  };

  const openComments = async (id: string) => {
    setActiveCommentId(id);
    const snap = await getDocs(
      query(
        collection(db, "story_teasers", id, "comments"),
        orderBy("createdAt", "desc"),
        limit(30)
      )
    ).catch(() => null);
    if (snap) {
      setComments(
        snap.docs.map((d) => ({
          id: d.id,
          userId: d.data().userId ? String(d.data().userId) : undefined,
          userName: String(d.data().userName || "Okur"),
          text: String(d.data().text || ""),
          createdAt: d.data().createdAt?.toDate?.()
            ? d.data().createdAt.toDate().toISOString()
            : "",
        }))
      );
    }
  };

  const submitComment = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !activeCommentId || !commentDraft.trim()) return;
    const text = commentDraft.trim();
    const userName = profile?.name || user.displayName || "Okur";
    const ref = await addDoc(
      collection(db, "story_teasers", activeCommentId, "comments"),
      {
        userId: user.uid,
        userName,
        userPic: profile?.profilePic || user.photoURL || "",
        text,
        createdAt: serverTimestamp(),
      }
    );
    setComments((prev) => [
      { id: ref.id, userId: user.uid, userName, text, createdAt: new Date().toISOString() },
      ...prev,
    ]);
    setCommentDraft("");
  };

  const handleDeleteTeaser = async (teaser: Teaser) => {
    if (!user) return;
    const isAdminUser = profile?.role === "admin" || profile?.isAdmin === true;
    if (teaser.authorId !== user.uid && !isAdminUser) return;
    if (!confirm(t("webConfirmDeleteCody", "Do you want to permanently delete this Cody?"))) return;
    await deleteDoc(doc(db, "story_teasers", teaser.id)).catch(() => {});
    setTeasers((prev) => prev.filter((x) => x.id !== teaser.id));
  };

  const handleDeleteTeaserComment = async (commentId: string) => {
    if (!user || !activeCommentId) return;
    if (!confirm(t("confirmDeleteComment", "Do you want to delete this comment?"))) return;
    await deleteDoc(
      doc(db, "story_teasers", activeCommentId, "comments", commentId)
    ).catch(() => {});
    setComments((prev) => prev.filter((c) => c.id !== commentId));
  };

  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !quoteText.trim() || creating) return;
    setCreating(true);
    try {
      let bgUrl = "";
      if (bgFile) {
        const folder = selectedStoryId || "independent";
        bgUrl = await uploadCompressedWebImage({
          file: bgFile,
          storagePath: `story_teasers_media/${folder}/${user.uid}_${Date.now()}.jpg`,
          preset: "post",
        });
      }
      const chosenStory = myStories.find((s) => s.id === selectedStoryId);
      await addDoc(collection(db, "story_teasers"), {
        storyId: selectedStoryId || "",
        authorId: user.uid,
        authorName: profile?.name || user.displayName || "Codex Author",
        authorPic: profile?.profilePic || user.photoURL || "",
        storyTitle: chosenStory?.title || "",
        storyAuthorName: profile?.name || user.displayName || "Codex Author",
        teaserText: quoteText.trim(),
        description: "",
        backgroundImageUrl: bgUrl,
        gradientColors: GRADIENT_PRESETS[gradientIdx],
        likesCount: 0,
        viewsCount: 0,
        createdAt: serverTimestamp(),
      });
      setQuoteText("");
      setBgFile(null);
      setCreateOpen(false);
      await loadTeasers();
    } finally {
      setCreating(false);
    }
  };

  const visibleList =
    tab === "saved" ? teasers.filter((x) => savedIds.has(x.id)) : teasers;

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="folio-badge folio-badge-coral">
            <Flame className="h-3.5 w-3.5" /> {t("webCodysBadge", "QUOTES & TEASER FEED")}
          </span>
          <h1 className="folio-display text-3xl font-bold">
            {t("codyTitle", "Cody's")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webCodysSubtitle",
              "Striking quotes from stories, short teasers and visual cards."
            )}
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => setTab("feed")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "feed" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t("webExploreFeed", "Discover Feed")}
          </button>
          <button
            type="button"
            onClick={() => setTab("saved")}
            className={`folio-btn !py-2 !px-4 !text-xs ${
              tab === "saved" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t("saved", "Kaydedilenler")} ({savedIds.size})
          </button>
          <button
            type="button"
            onClick={() => {
              setViewMode((m) => (m === "grid" ? "reel" : "grid"));
              setReelIdx(0);
            }}
            className={`folio-btn !py-2 !px-3.5 !text-xs cursor-pointer ${
              viewMode === "reel" ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {viewMode === "reel" ? <LayoutGrid className="h-3.5 w-3.5" /> : <Play className="h-3.5 w-3.5" />}
            <span>{viewMode === "reel" ? t("webGridView", "Grid") : t("webReelView", "Reels")}</span>
          </button>
          <button
            type="button"
            onClick={() => {
              if (!user) {
                router.push("/login?next=%2Fcodys");
                return;
              }
              setCreateOpen(true);
            }}
            className="folio-btn folio-btn-contrast !py-2 !px-4 !text-xs"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>{t("createCody", "Create Cody")}</span>
          </button>
        </div>
      </div>

      {loading ? (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-80 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : visibleList.length === 0 ? (
        <div className="folio-bento p-12 text-center text-sm text-ink-muted">
          {tab === "saved" ? t("noSavedTeasers", "Kaydedilen Cody yok.") : t("codyEmpty", "No Codys yet.")}
        </div>
      ) : viewMode === "reel" ? (
        (() => {
          const idx = Math.min(reelIdx, Math.max(0, visibleList.length - 1));
          const item = visibleList[idx];
          const c1 = item.gradientColors[0] || "#141619";
          const c2 = item.gradientColors[1] || "#E84A27";
          const liked = likedIds.has(item.id);
          const saved = savedIds.has(item.id);
          return (
            <div className="mx-auto max-w-md space-y-4">
              <div
                style={{ background: `linear-gradient(155deg, ${c1}, ${c2})` }}
                className="relative h-[74vh] min-h-[500px] rounded-[28px] overflow-hidden border border-white/15 shadow-2xl flex flex-col justify-between p-6 text-white"
              >
                {item.backgroundImageUrl && (
                  <>
                    <SafeImg
                      src={item.backgroundImageUrl}
                      alt={item.storyTitle || item.authorName}
                      className="absolute inset-0 h-full w-full object-cover"
                    />
                    <div
                      className="absolute inset-0"
                      style={{
                        background:
                          "linear-gradient(to top, rgba(10,11,13,0.92), rgba(10,11,13,0.3) 55%, rgba(10,11,13,0.65))",
                      }}
                    />
                  </>
                )}

                <div className="relative z-10 flex items-center justify-between text-xs">
                  <Link href={`/user/${item.authorId}`} className="font-bold hover:underline">
                    {item.authorName}
                  </Link>
                  <span className="folio-mono text-[11px] bg-black/40 px-2.5 py-1 rounded-full">
                    {idx + 1} / {visibleList.length}
                  </span>
                </div>

                <div className="relative z-10 my-auto pr-14">
                  <p className="font-serif italic text-2xl sm:text-3xl leading-snug">
                    “{item.teaserText}”
                  </p>
                </div>

                {/* Vertical TikTok/Reels Right Action Rail */}
                <div className="absolute right-4 bottom-24 z-10 flex flex-col items-center gap-3">
                  <button
                    type="button"
                    onClick={() => toggleLike(item)}
                    className="h-11 w-11 rounded-full bg-black/45 backdrop-blur-md border border-white/20 flex flex-col items-center justify-center cursor-pointer"
                  >
                    <Heart className={`h-5 w-5 ${liked ? "fill-coral text-coral" : "text-white"}`} />
                    <span className="folio-mono text-[9px]">{item.likesCount}</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => openComments(item.id)}
                    className="h-11 w-11 rounded-full bg-black/45 backdrop-blur-md border border-white/20 flex items-center justify-center cursor-pointer"
                  >
                    <MessageCircle className="h-5 w-5" />
                  </button>
                  <button
                    type="button"
                    onClick={() => toggleSave(item)}
                    className="h-11 w-11 rounded-full bg-black/45 backdrop-blur-md border border-white/20 flex items-center justify-center cursor-pointer"
                  >
                    <Bookmark className={`h-5 w-5 ${saved ? "fill-coral text-coral" : "text-white"}`} />
                  </button>
                </div>

                <div className="relative z-10 flex items-center justify-between gap-3">
                  {item.storyId && item.storyTitle ? (
                    <Link
                      href={`/story/${item.storyId}`}
                      className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs flex-1 justify-center truncate"
                    >
                      <BookOpen className="h-3.5 w-3.5" />
                      <span className="truncate">{item.storyTitle}</span>
                    </Link>
                  ) : (
                    <div />
                  )}
                  <div className="flex items-center gap-1.5">
                    <button
                      type="button"
                      disabled={idx === 0}
                      onClick={() => setReelIdx((r) => Math.max(0, r - 1))}
                      className="h-10 w-10 rounded-full bg-white/15 flex items-center justify-center disabled:opacity-40 cursor-pointer"
                    >
                      <ChevronUp className="h-5 w-5" />
                    </button>
                    <button
                      type="button"
                      disabled={idx >= visibleList.length - 1}
                      onClick={() => setReelIdx((r) => Math.min(visibleList.length - 1, r + 1))}
                      className="h-10 w-10 rounded-full bg-[var(--signal-coral)] text-white flex items-center justify-center disabled:opacity-40 cursor-pointer"
                    >
                      <ChevronDown className="h-5 w-5" />
                    </button>
                  </div>
                </div>
              </div>
            </div>
          );
        })()
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {visibleList.map((item) => {
            const c1 = item.gradientColors[0] || "#141619";
            const c2 = item.gradientColors[1] || "#E84A27";
            const liked = likedIds.has(item.id);
            const saved = savedIds.has(item.id);
            return (
              <article key={item.id} className="folio-bento overflow-hidden flex flex-col">
                <div
                  style={{
                    background: `linear-gradient(135deg, ${c1}, ${c2})`,
                  }}
                  className="relative p-6 min-h-[260px] flex flex-col justify-between text-white overflow-hidden"
                >
                  {item.backgroundImageUrl && (
                    <>
                      <SafeImg
                        src={item.backgroundImageUrl}
                        alt={item.storyTitle || item.authorName}
                        className="absolute inset-0 h-full w-full object-cover"
                      />
                      <div
                        className="absolute inset-0"
                        style={{
                          background:
                            "linear-gradient(to top, rgba(10,11,13,0.88), rgba(10,11,13,0.4))",
                        }}
                      />
                    </>
                  )}
                  <div className="relative z-10 flex items-center justify-between text-xs opacity-85">
                    <Link href={`/user/${item.authorId}`} className="font-bold hover:underline">
                      {item.authorName}
                    </Link>
                    <span className="folio-mono text-[10px]">
                      {formatRelativeTr(item.createdAt, t)}
                    </span>
                  </div>

                  <p className="relative z-10 font-serif text-lg sm:text-xl leading-relaxed my-4">
                    “{item.teaserText}”
                  </p>

                  {item.storyId && item.storyTitle && (
                    <Link
                      href={`/story/${item.storyId}`}
                      className="relative z-10 inline-flex items-center gap-1.5 rounded-[8px] bg-white/15 px-3 py-1.5 text-xs font-bold backdrop-blur-sm hover:bg-white/25 w-fit"
                    >
                      <BookOpen className="h-3.5 w-3.5" />
                      <span className="truncate max-w-[220px]">{item.storyTitle}</span>
                    </Link>
                  )}
                </div>

                <div className="p-3.5 flex items-center justify-between bg-card border-t border-border-subtle">
                  <div className="flex items-center gap-2">
                    <button
                      type="button"
                      onClick={() => toggleLike(item)}
                      className={`folio-btn !py-1.5 !px-3 !text-xs ${
                        liked ? "folio-btn-coral" : "folio-btn-outline"
                      }`}
                    >
                      <Heart className={`h-3.5 w-3.5 ${liked ? "fill-current" : ""}`} />
                      <span className="folio-mono">{item.likesCount}</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => openComments(item.id)}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                    >
                      <MessageCircle className="h-3.5 w-3.5" />
                      <span>{t("comments", "Comment")}</span>
                    </button>
                  </div>

                  <button
                    type="button"
                    onClick={() => toggleSave(item)}
                    className={`folio-btn !py-1.5 !px-3 !text-xs ${
                      saved ? "folio-btn-contrast" : "folio-btn-outline"
                    }`}
                  >
                    <Bookmark className={`h-3.5 w-3.5 ${saved ? "fill-current" : ""}`} />
                  </button>
                  {user &&
                    (item.authorId === user.uid ||
                      profile?.role === "admin" ||
                      profile?.isAdmin === true) && (
                      <button
                        type="button"
                        onClick={() => handleDeleteTeaser(item)}
                        title={t("webDeleteCody", "Delete Cody")}
                        className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs hover:!text-[var(--status-danger)]"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
                    )}
                </div>
              </article>
            );
          })}
        </div>
      )}

      {/* Create Modal */}
      {createOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleCreate} className="folio-bento w-full max-w-lg p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h2 className="folio-display text-xl font-bold">
                {t("createCody", "Create Cody")}
              </h2>
              <button type="button" onClick={() => setCreateOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>

            <div>
              <label className="block text-xs font-semibold text-ink-secondary mb-1">
                {t("selectStoryOptional", "1. Select Story (Optional)")}
              </label>
              <select
                value={selectedStoryId}
                onChange={(e) => setSelectedStoryId(e.target.value)}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              >
                <option value="">{t("independentPost", "Independent Post")}</option>
                {myStories.map((s) => (
                  <option key={s.id} value={s.id}>
                    {s.title}
                  </option>
                ))}
              </select>
            </div>

            <div>
              <label className="block text-xs font-semibold text-ink-secondary mb-1">
                {t("webQuoteText", "Quote Text")}
              </label>
              <textarea
                required
                rows={4}
                value={quoteText}
                onChange={(e) => setQuoteText(e.target.value)}
                placeholder={t("quoteHint", "Write a striking quote here...")}
                className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
              />
            </div>

            <div className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2">
                {GRADIENT_PRESETS.map((g, idx) => (
                  <button
                    key={idx}
                    type="button"
                    onClick={() => setGradientIdx(idx)}
                    style={{ background: `linear-gradient(135deg, ${g[0]}, ${g[1]})` }}
                    className={`h-8 w-8 rounded-full border-2 cursor-pointer ${
                      gradientIdx === idx ? "border-coral scale-110" : "border-transparent"
                    }`}
                  />
                ))}
              </div>

              <label className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
                <ImageIcon className="h-3.5 w-3.5" />
                <span>
                  {bgFile
                    ? t("webImageSelected", "Image Selected")
                    : t("webBackgroundImage", "Background Image")}
                </span>
                <input
                  type="file"
                  accept="image/*"
                  onChange={(e) => setBgFile(e.target.files?.[0] || null)}
                  className="sr-only"
                />
              </label>
            </div>

            <div className="flex justify-end gap-2 pt-2">
              <button type="button" onClick={() => setCreateOpen(false)} className="folio-btn folio-btn-outline">
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={creating} className="folio-btn folio-btn-coral">
                {creating ? t("publishing", "Publishing...") : t("publish", "Publish")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Comments Drawer */}
      {activeCommentId && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4 max-h-[80vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("webCodyComments", "Cody Comments")}
              </h3>
              <button type="button" onClick={() => setActiveCommentId(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {comments.length === 0 ? (
                <p className="text-xs text-ink-muted py-6 text-center">
                  {t("noComments", "No comments yet.")}
                </p>
              ) : (
                comments.map((c) => (
                  <div key={c.id} className="py-2.5 flex items-start justify-between gap-2">
                    <div>
                      <div className="text-xs font-bold">{c.userName}</div>
                      <p className="text-sm text-ink-secondary">{c.text}</p>
                    </div>
                    {user &&
                      (c.userId === user.uid ||
                        profile?.role === "admin" ||
                        profile?.isAdmin === true) && (
                        <button
                          type="button"
                          onClick={() => handleDeleteTeaserComment(c.id)}
                          title={t("webDeleteComment", "Delete Comment")}
                          className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer shrink-0"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      )}
                  </div>
                ))
              )}
            </div>
            {user && (
              <form onSubmit={submitComment} className="flex gap-2">
                <input
                  type="text"
                  value={commentDraft}
                  onChange={(e) => setCommentDraft(e.target.value)}
                  placeholder={t("webAddCommentHint", "Add comment...")}
                  className="h-10 flex-1 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                />
                <button type="submit" className="folio-btn folio-btn-coral !px-3">
                  <Send className="h-4 w-4" />
                </button>
              </form>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
