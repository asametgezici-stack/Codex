"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  deleteDoc,
  deleteField,
  doc,
  getDoc,
  increment,
  runTransaction,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  ArrowRight,
  Bookmark,
  Check,
  Heart,
  MessageSquare,
  Send,
  Share2,
  Sparkles,
  Star,
  Trash2,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { db, functions } from "@/lib/firebase-client";
import { formatRelativeTr } from "@/lib/content-parser";
import { StoryComment } from "@/lib/types";

interface StoryActionsBarProps {
  storyId: string;
  storyTitle: string;
  storyCover?: string;
  authorName?: string;
  totalChapters?: number;
  storyFormat?: string;
  storyHref?: string;
  firstChapterId?: string;
  initialLikesCount: number;
  isOriginal?: boolean;
  buyAllDiscount?: number;
  initialRating?: number;
  initialRatingCount?: number;
}

export function StoryActionsBar({
  storyId,
  storyTitle,
  storyCover = "",
  authorName = "",
  totalChapters = 1,
  storyFormat = "standard",
  storyHref,
  firstChapterId,
  initialLikesCount,
  isOriginal = false,
  buyAllDiscount = 20,
  initialRating = 5.0,
  initialRatingCount = 0,
}: StoryActionsBarProps) {
  const router = useRouter();
  const { user, profile, setSavedStoryLocal } = useAuth();
  const { t } = useI18n();
  const [inLibrary, setInLibrary] = useState(false);
  const [isLiked, setIsLiked] = useState(false);
  const [likesCount, setLikesCount] = useState(initialLikesCount);
  const [continueChapterId, setContinueChapterId] = useState<string | undefined>(
    firstChapterId
  );
  const [copied, setCopied] = useState(false);
  const [avgRating, setAvgRating] = useState(initialRating);
  const [ratingCount, setRatingCount] = useState(initialRatingCount);
  const [myRating, setMyRating] = useState<number>(0);
  const [ratingBusy, setRatingBusy] = useState(false);
  const [buyingAll, setBuyingAll] = useState(false);
  const [bundleUnlocked, setBundleUnlocked] = useState(false);
  const [actionNotice, setActionNotice] = useState("");

  const effectiveInLibrary = !!user && inLibrary;
  const effectiveIsLiked = !!user && isLiked;
  const effectiveChapterId = user ? continueChapterId || firstChapterId : firstChapterId;

  useEffect(() => {
    if (!user) return;

    let cancelled = false;
    Promise.all([
      getDoc(doc(db, "users", user.uid, "library", storyId)),
      getDoc(doc(db, "stories", storyId, "likes", user.uid)),
      getDoc(doc(db, "stories", storyId, "ratings", user.uid)),
    ])
      .then(([libSnap, likeSnap, ratingSnap]) => {
        if (cancelled) return;
        const libData = libSnap.exists()
          ? (libSnap.data() as Record<string, unknown>)
          : null;
        setInLibrary(
          Boolean(
            libData &&
              (libData.isSaved === true ||
                (libData.isSaved !== false && Boolean(libData.addedAt)))
          )
        );
        const savedChapter = libData?.lastChapterId;
        if (typeof savedChapter === "string" && savedChapter.trim()) {
          setContinueChapterId(savedChapter);
        }
        setIsLiked(likeSnap.exists());
        if (ratingSnap.exists()) {
          setMyRating(Number(ratingSnap.data()?.rating || 0));
        }
      })
      .catch(() => {});

    return () => {
      cancelled = true;
    };
  }, [user, storyId]);

  const handleToggleLibrary = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/story/${storyId}`)}`);
      return;
    }
    const ref = doc(db, "users", user.uid, "library", storyId);
    const next = !effectiveInLibrary;
    setInLibrary(next);
    setSavedStoryLocal(storyId, next);
    try {
      if (next) {
        await setDoc(
          ref,
          {
            storyId,
            title: storyTitle,
            ...(storyCover ? { coverUrl: storyCover } : {}),
            ...(authorName ? { authorName } : {}),
            storyFormat,
            totalChapters: Math.max(1, totalChapters),
            isSaved: true,
            addedAt: serverTimestamp(),
          },
          { merge: true }
        );
      } else {
        const curSnap = await getDoc(ref);
        const curData = curSnap.exists()
          ? (curSnap.data() as Record<string, unknown>)
          : null;
        const hasHistory = Boolean(
          curData &&
            (curData.lastChapterId ||
              curData.lastReadAt ||
              (Array.isArray(curData.readChapters) && curData.readChapters.length > 0))
        );
        if (hasHistory) {
          await updateDoc(ref, { isSaved: false, addedAt: deleteField() });
        } else {
          await deleteDoc(ref);
        }
      }
      updateDoc(doc(db, "users", user.uid), {
        "stats.library_count": increment(next ? 1 : -1),
      }).catch(() => {});
    } catch {
      setInLibrary(!next);
      setSavedStoryLocal(storyId, !next);
    }
  };

  const handleToggleLike = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/story/${storyId}`)}`);
      return;
    }
    const likeRef = doc(db, "stories", storyId, "likes", user.uid);
    const storyRef = doc(db, "stories", storyId);
    const next = !effectiveIsLiked;
    setIsLiked(next);
    setLikesCount((prev) => Math.max(0, prev + (next ? 1 : -1)));
    try {
      if (next) {
        await setDoc(likeRef, { likedAt: serverTimestamp() });
        await updateDoc(storyRef, { "stats.likes": increment(1) });
      } else {
        await deleteDoc(likeRef);
        await updateDoc(storyRef, { "stats.likes": increment(-1) });
      }
    } catch {
      setIsLiked(!next);
      setLikesCount((prev) => Math.max(0, prev + (next ? -1 : 1)));
    }
  };

  const handleShare = async () => {
    const shareUrl = `https://codexstories.com${storyHref || `/story/${storyId}`}`;
    const recordShare = () => {
      if (user) {
        updateDoc(doc(db, "users", user.uid), {
          "stats.shares_count": increment(1),
        }).catch(() => {});
      }
    };
    try {
      if (navigator.share) {
        await navigator.share({ title: storyTitle, url: shareUrl });
        recordShare();
        return;
      }
    } catch {
      // Fallback to clipboard copy
    }
    try {
      await navigator.clipboard.writeText(shareUrl);
      setCopied(true);
      recordShare();
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Ignore clipboard failure
    }
  };

  const handleRateStory = async (stars: number) => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/story/${storyId}`)}`);
      return;
    }
    if (ratingBusy || stars < 1 || stars > 5) return;
    setRatingBusy(true);
    try {
      const ratingRef = doc(db, "stories", storyId, "ratings", user.uid);
      const storyRef = doc(db, "stories", storyId);
      const prevSnap = await getDoc(ratingRef);
      const oldRating = prevSnap.exists() ? Number(prevSnap.data()?.rating || 0) : 0;

      await setDoc(ratingRef, {
        rating: stars,
        updatedAt: serverTimestamp(),
      });

      await runTransaction(db, async (tx) => {
        const snap = await tx.get(storyRef);
        if (!snap.exists()) return;
        const d = snap.data() as Record<string, unknown>;
        const sStats = (d.stats as Record<string, unknown>) || {};
        const curCount = Number(sStats.ratingCount ?? d.ratingCount ?? 0) || 0;
        const curAvg = Number(sStats.rating ?? d.rating ?? 5.0) || 5.0;

        const nextCount = oldRating > 0 ? Math.max(1, curCount) : curCount + 1;
        const nextAvg =
          oldRating > 0 && curCount > 0
            ? (curAvg * curCount - oldRating + stars) / curCount
            : (curAvg * curCount + stars) / nextCount;

        tx.update(storyRef, {
          "stats.rating": nextAvg,
          "stats.ratingCount": nextCount,
        });
        setAvgRating(nextAvg);
        setRatingCount(nextCount);
      });
      setMyRating(stars);
    } catch {
      // Non-fatal
    } finally {
      setRatingBusy(false);
    }
  };

  const handlePurchaseBundle = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/story/${storyId}`)}`);
      return;
    }
    if (buyingAll || bundleUnlocked) return;
    setBuyingAll(true);
    setActionNotice("");
    try {
      const fn = httpsCallable<{ storyId: string }, { success?: boolean; error?: string }>(
        functions,
        "purchaseStory"
      );
      const res = await fn({ storyId });
      if (res.data?.success) {
        setBundleUnlocked(true);
        setActionNotice(t("purchaseAllSuccess", "Full book unlocked! All chapters are now available."));
      } else if (res.data?.error === "INSUFFICIENT_FUNDS") {
        setActionNotice(t("yetersizBakiyeHata", "Insufficient Coin balance. Top up in Coin Store."));
      } else {
        setActionNotice(t("webPurchaseError", "Could not unlock book bundle."));
      }
    } catch {
      setActionNotice(t("webPurchaseError", "Could not unlock book bundle."));
    } finally {
      setBuyingAll(false);
    }
  };

  const unlockedChaptersMap = (profile?.unlockedChapters || {}) as Record<string, unknown>;
  const hasFullPurchase = bundleUnlocked || Boolean(unlockedChaptersMap[`story_${storyId}`]);

  const readHref = effectiveChapterId
    ? `/read/${storyId}/${effectiveChapterId}`
    : null;

  return (
    <div className="space-y-3 pt-2">
      <div className="flex flex-wrap items-center gap-3">
        {readHref ? (
          <Link prefetch={false} href={readHref} className="folio-btn folio-btn-coral">
            <span>
              {effectiveChapterId && effectiveChapterId !== firstChapterId
                ? t("startReading", "Okumaya Devam Et")
                : t("startReading", "Start Reading")}
            </span>
            <ArrowRight className="h-4 w-4" />
          </Link>
        ) : (
          <button type="button" disabled className="folio-btn folio-btn-outline opacity-60">
            {t("noOptions", "No Options")}
          </button>
        )}

        <button
          type="button"
          onClick={handleToggleLibrary}
          className={`folio-btn ${
            effectiveInLibrary ? "folio-btn-contrast" : "folio-btn-outline"
          }`}
        >
          <Bookmark className={`h-4 w-4 ${effectiveInLibrary ? "fill-current" : ""}`} />
          <span>
            {effectiveInLibrary
              ? t("readingList", "READING LIST")
              : t("readingList", "READING LIST")}
          </span>
        </button>

        <button
          type="button"
          onClick={handleToggleLike}
          className={`folio-btn ${
            effectiveIsLiked ? "folio-btn-coral" : "folio-btn-outline"
          }`}
        >
          <Heart className={`h-4 w-4 ${effectiveIsLiked ? "fill-current" : ""}`} />
          <span className="folio-mono">{likesCount}</span>
        </button>

        {isOriginal && !hasFullPurchase && (
          <button
            type="button"
            disabled={buyingAll}
            onClick={handlePurchaseBundle}
            className="folio-btn folio-btn-outline !border-coral/40 cursor-pointer"
          >
            <Sparkles className="h-4 w-4 text-coral" />
            <span>
              {buyingAll
                ? t("webProcessing", "Processing...")
                : t("webUnlockAllChaptersDiscount", "Unlock Book ({discount}% Off)", {
                    discount: buyAllDiscount,
                  })}
            </span>
          </button>
        )}

        <button
          type="button"
          onClick={handleShare}
          className="folio-btn folio-btn-outline"
        >
          {copied ? (
            <>
              <Check className="h-4 w-4 text-[var(--status-success)]" />
              <span>{t("webLinkCopied", "Link Copied")}</span>
            </>
          ) : (
            <>
              <Share2 className="h-4 w-4" />
              <span>{t("share", "Share")}</span>
            </>
          )}
        </button>
      </div>

      {/* 5-Star Story Rating Strip */}
      <div className="flex flex-wrap items-center gap-3 text-xs">
        <div className="inline-flex items-center gap-1 rounded-[10px] border border-border-subtle bg-canvas px-2.5 py-1.5">
          {[1, 2, 3, 4, 5].map((star) => {
            const active = star <= (myRating || Math.round(avgRating));
            return (
              <button
                key={star}
                type="button"
                disabled={ratingBusy}
                onClick={() => handleRateStory(star)}
                aria-label={t("ratingStarsAria", "{stars} stars", { stars: star })}
                className="p-0.5 cursor-pointer hover:scale-110 transition-transform"
              >
                <Star
                  className={`h-4 w-4 ${
                    active ? "fill-amber-400 text-amber-400" : "text-ink-muted"
                  }`}
                />
              </button>
            );
          })}
          <span className="ml-1.5 folio-mono font-bold text-ink-primary">
            {avgRating.toFixed(1)}
          </span>
          {ratingCount > 0 && (
            <span className="text-ink-muted folio-mono">({ratingCount})</span>
          )}
        </div>
        {myRating > 0 && (
          <span className="text-[11px] font-semibold text-coral">
            {t("webYourRatingLabel", "Your Rating: {stars}★", { stars: myRating })}
          </span>
        )}
      </div>

      {actionNotice && (
        <p className="text-xs font-semibold text-coral">{actionNotice}</p>
      )}
    </div>
  );
}

interface StoryCommentsPanelProps {
  storyId: string;
  authorId?: string;
  initialComments: StoryComment[];
}

export function StoryCommentsPanel({
  storyId,
  authorId,
  initialComments,
}: StoryCommentsPanelProps) {
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();
  const [comments, setComments] = useState<StoryComment[]>(initialComments);
  const [draft, setDraft] = useState("");
  const [submitting, setSubmitting] = useState(false);
  const [errorMsg, setErrorMsg] = useState("");

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    const text = draft.trim();
    if (!text || !user || submitting) return;

    setSubmitting(true);
    setErrorMsg("");
    try {
      const userName =
        profile?.name ||
        user.displayName ||
        user.email?.split("@")[0] ||
        t("okur", "Reader");
      const userPic = profile?.profilePic || user.photoURL || "";
      const ref = await addDoc(
        collection(db, "stories", storyId, "comments"),
        {
          userId: user.uid,
          userName,
          userPic,
          text,
          createdAt: serverTimestamp(),
        }
      );

      setComments((prev) => [
        {
          id: ref.id,
          userId: user.uid,
          userName,
          userPic,
          text,
          createdAt: new Date().toISOString(),
        },
        ...prev,
      ]);
      setDraft("");
    } catch {
      setErrorMsg(t("webCommentSendError", "Comment could not be sent. Please try again."));
    } finally {
      setSubmitting(false);
    }
  };

  const handleDeleteComment = async (commentId: string) => {
    if (!user || !confirm(t("confirmDeleteComment", "Permanently delete this comment?"))) return;
    try {
      await deleteDoc(doc(db, "stories", storyId, "comments", commentId));
      setComments((prev) => prev.filter((item) => item.id !== commentId));
    } catch {
      setErrorMsg(t("webCommentDeleteError", "Comment could not be deleted."));
    }
  };

  return (
    <section className="folio-bento p-6 space-y-5">
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-2">
          <MessageSquare className="h-4 w-4 text-coral" />
          <h2 className="folio-display text-lg font-bold text-ink-primary">
            {t("webReaderComments", "Reader Comments")}
          </h2>
        </div>
        <span className="folio-badge">{comments.length}</span>
      </div>

      {user ? (
        <form onSubmit={handleSubmit} className="space-y-2.5">
          <textarea
            value={draft}
            onChange={(e) => setDraft(e.target.value)}
            placeholder={t("webCommentStoryHint", "Share your thoughts about the story...")}
            rows={3}
            className="w-full rounded-[14px] border border-border-subtle bg-canvas p-3 text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none"
          />
          {errorMsg && <p className="text-xs text-[var(--status-danger)]">{errorMsg}</p>}
          <div className="flex justify-end">
            <button
              type="submit"
              disabled={!draft.trim() || submitting}
              className="folio-btn folio-btn-coral disabled:opacity-50"
            >
              <Send className="h-4 w-4" />
              <span>
                {submitting ? t("webSending", "Sending...") : t("webPostComment", "Post Comment")}
              </span>
            </button>
          </div>
        </form>
      ) : (
        <div className="folio-bento-elevated p-4 flex flex-wrap items-center justify-between gap-3">
          <p className="text-sm text-ink-secondary">
            {t("webLoginToComment", "Sign in to your account to post a comment.")}
          </p>
          <Link
            prefetch={false}
            href={`/login?next=${encodeURIComponent(`/story/${storyId}`)}`}
            className="folio-btn folio-btn-coral !py-2 !px-4"
          >
            {t("login", "Log In")}
          </Link>
        </div>
      )}

      {comments.length > 0 ? (
        <div className="divide-y divide-border-subtle">
          {comments.map((c) => (
            <div key={c.id} className="py-3.5 first:pt-0 last:pb-0 flex gap-3">
              <div className="h-9 w-9 rounded-full border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center text-xs font-bold text-ink-secondary">
                <SafeImg
                  src={c.userPic}
                  alt={c.userName}
                  className="h-full w-full object-cover"
                  fallback={c.userName.slice(0, 1).toUpperCase()}
                />
              </div>
              <div className="flex-1 min-w-0 space-y-1">
                <div className="flex items-center justify-between gap-2">
                  {c.userId ? (
                    <Link
                      prefetch={false}
                      href={`/user/${c.userId}`}
                      className="text-sm font-semibold text-ink-primary hover:text-coral truncate"
                    >
                      {c.userName}
                    </Link>
                  ) : (
                    <span className="text-sm font-semibold text-ink-primary">
                      {c.userName}
                    </span>
                  )}
                  <div className="flex items-center gap-2 shrink-0">
                    <span className="folio-mono text-[11px] text-ink-muted">
                      {formatRelativeTr(c.createdAt, t, locale)}
                    </span>
                    {user &&
                      (c.userId === user.uid ||
                        authorId === user.uid ||
                        profile?.role === "admin" ||
                        profile?.isAdmin === true) && (
                        <button
                          type="button"
                          onClick={() => handleDeleteComment(c.id)}
                          title={t("webDeleteComment", "Delete Comment")}
                          className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      )}
                  </div>
                </div>
                <p className="text-sm leading-relaxed text-ink-secondary whitespace-pre-wrap">
                  {c.text}
                </p>
              </div>
            </div>
          ))}
        </div>
      ) : (
        <p className="text-sm text-ink-muted">
          {t("webNoStoryCommentsYet", "No comments yet. Be the first to write one!")}
        </p>
      )}
    </section>
  );
}
