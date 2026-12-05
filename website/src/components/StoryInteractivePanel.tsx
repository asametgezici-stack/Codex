"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDoc,
  increment,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
import {
  ArrowRight,
  Bookmark,
  Check,
  Heart,
  MessageSquare,
  Send,
  Share2,
  Trash2,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { db } from "@/lib/firebase-client";
import { formatRelativeTr } from "@/lib/content-parser";
import { StoryComment } from "@/lib/types";

interface StoryActionsBarProps {
  storyId: string;
  storyTitle: string;
  storyHref?: string;
  firstChapterId?: string;
  initialLikesCount: number;
}

export function StoryActionsBar({
  storyId,
  storyTitle,
  storyHref,
  firstChapterId,
  initialLikesCount,
}: StoryActionsBarProps) {
  const router = useRouter();
  const { user } = useAuth();
  const { t } = useI18n();
  const [inLibrary, setInLibrary] = useState(false);
  const [isLiked, setIsLiked] = useState(false);
  const [likesCount, setLikesCount] = useState(initialLikesCount);
  const [continueChapterId, setContinueChapterId] = useState<string | undefined>(
    firstChapterId
  );
  const [copied, setCopied] = useState(false);

  const effectiveInLibrary = !!user && inLibrary;
  const effectiveIsLiked = !!user && isLiked;
  const effectiveChapterId = user ? continueChapterId || firstChapterId : firstChapterId;

  useEffect(() => {
    if (!user) return;

    let cancelled = false;
    Promise.all([
      getDoc(doc(db, "users", user.uid, "library", storyId)),
      getDoc(doc(db, "stories", storyId, "likes", user.uid)),
    ])
      .then(([libSnap, likeSnap]) => {
        if (cancelled) return;
        setInLibrary(libSnap.exists());
        const savedChapter = libSnap.data()?.lastChapterId;
        if (typeof savedChapter === "string" && savedChapter.trim()) {
          setContinueChapterId(savedChapter);
        }
        setIsLiked(likeSnap.exists());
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
    try {
      if (next) {
        await setDoc(
          ref,
          { storyId, addedAt: serverTimestamp() },
          { merge: true }
        );
      } else {
        await deleteDoc(ref);
      }
    } catch {
      setInLibrary(!next);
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
    try {
      if (navigator.share) {
        await navigator.share({ title: storyTitle, url: shareUrl });
        return;
      }
    } catch {
      // Fallback to clipboard copy
    }
    try {
      await navigator.clipboard.writeText(shareUrl);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Ignore clipboard failure
    }
  };

  const readHref = effectiveChapterId
    ? `/read/${storyId}/${effectiveChapterId}`
    : null;

  return (
    <div className="flex flex-wrap items-center gap-3 pt-2">
      {readHref ? (
        <Link href={readHref} className="folio-btn folio-btn-coral">
          <span>
            {effectiveChapterId && effectiveChapterId !== firstChapterId
              ? t("startReading", "Okumaya Devam Et")
              : t("startReading", "Okumaya Başla")}
          </span>
          <ArrowRight className="h-4 w-4" />
        </Link>
      ) : (
        <button type="button" disabled className="folio-btn folio-btn-outline opacity-60">
          {t("noOptions", "Henüz Bölüm Yok")}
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
            ? t("readingList", "Kütüphanende")
            : t("readingList", "Kütüphaneye Ekle")}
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

      <button
        type="button"
        onClick={handleShare}
        className="folio-btn folio-btn-outline"
      >
        {copied ? (
          <>
            <Check className="h-4 w-4 text-[var(--status-success)]" />
            <span>Link Kopyalandı</span>
          </>
        ) : (
          <>
            <Share2 className="h-4 w-4" />
            <span>Paylaş</span>
          </>
        )}
      </button>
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
        "Okur";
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
      setErrorMsg("Yorum gönderilemedi. Lütfen tekrar deneyin.");
    } finally {
      setSubmitting(false);
    }
  };

  const handleDeleteComment = async (commentId: string) => {
    if (!user || !confirm("Bu yorumu kalıcı olarak silmek istiyor musun?")) return;
    try {
      await deleteDoc(doc(db, "stories", storyId, "comments", commentId));
      setComments((prev) => prev.filter((item) => item.id !== commentId));
    } catch {
      setErrorMsg("Yorum silinemedi.");
    }
  };

  return (
    <section className="folio-bento p-6 space-y-5">
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-2">
          <MessageSquare className="h-4 w-4 text-coral" />
          <h2 className="folio-display text-lg font-bold text-ink-primary">
            Okur Yorumları
          </h2>
        </div>
        <span className="folio-badge">{comments.length}</span>
      </div>

      {user ? (
        <form onSubmit={handleSubmit} className="space-y-2.5">
          <textarea
            value={draft}
            onChange={(e) => setDraft(e.target.value)}
            placeholder="Hikaye hakkında düşüncelerini paylaş..."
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
              <span>{submitting ? "Gönderiliyor..." : "Yorum Yap"}</span>
            </button>
          </div>
        </form>
      ) : (
        <div className="folio-bento-elevated p-4 flex flex-wrap items-center justify-between gap-3">
          <p className="text-sm text-ink-secondary">
            Yorum yazmak için hesabına giriş yapabilirsin.
          </p>
          <Link
            href={`/login?next=${encodeURIComponent(`/story/${storyId}`)}`}
            className="folio-btn folio-btn-coral !py-2 !px-4"
          >
            Giriş Yap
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
                      {formatRelativeTr(c.createdAt)}
                    </span>
                    {user &&
                      (c.userId === user.uid ||
                        authorId === user.uid ||
                        profile?.role === "admin" ||
                        profile?.isAdmin === true) && (
                        <button
                          type="button"
                          onClick={() => handleDeleteComment(c.id)}
                          title="Yorumu Sil"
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
        <p className="text-sm text-ink-muted">Henüz yorum yapılmamış. İlk yorumu sen yaz!</p>
      )}
    </section>
  );
}
