"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  doc,
  getDocs,
  increment,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
} from "firebase/firestore";
import {
  ChevronDown,
  ChevronUp,
  CornerDownRight,
  Heart,
  MessageSquare,
  Send,
  Trash2,
  User as UserIcon,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { DiscussionPostActions } from "./DiscussionPostActions";
import { SafeImg } from "./SafeImg";
import { WriterSubscriberBadge } from "./WriterSubscriberBadge";
import { formatRelativeTr } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { DiscussionComment } from "@/lib/types";

interface ReplyItem {
  id: string;
  authorId: string;
  authorName: string;
  authorImage: string;
  content: string;
  timestamp: string;
  likes: string[];
}

interface DiscussionDetailClientProps {
  postId: string;
  postTitle: string;
  postAuthorId?: string;
  postAuthorName?: string;
  postAuthorImage?: string;
  postContent?: string;
  postImageUrl?: string;
  category?: string;
  initialLikes: string[];
  initialReposts?: string[];
  views?: number;
  initialComments: DiscussionComment[];
}

export function DiscussionDetailClient({
  postId,
  postTitle,
  postAuthorId = "",
  postAuthorName = "Okur",
  postAuthorImage = "",
  postContent = "",
  postImageUrl = "",
  category = "Genel",
  initialLikes,
  initialReposts = [],
  views = 0,
  initialComments,
}: DiscussionDetailClientProps) {
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();
  const [comments, setComments] = useState<DiscussionComment[]>(initialComments);
  const [draft, setDraft] = useState("");
  const [submitting, setSubmitting] = useState(false);

  // Nested reply state (matching mobile DiscussionDetailScreen)
  const [replyTarget, setReplyTarget] = useState<{
    commentId: string;
    authorName: string;
  } | null>(null);
  const [expandedReplies, setExpandedReplies] = useState<Record<string, boolean>>({});
  const [repliesMap, setRepliesMap] = useState<Record<string, ReplyItem[]>>({});
  const [confirmState, setConfirmState] = useState<{
    message: string;
    onConfirm: () => Promise<void>;
  } | null>(null);
  const [confirmBusy, setConfirmBusy] = useState(false);
  const [toastMsg, setToastMsg] = useState<{ type: "ok" | "err"; text: string } | null>(null);

  // Auto increment view count once per 6h per signed-in human reader (rules require isSignedIn())
  useEffect(() => {
    if (!user) return;
    if (typeof navigator !== "undefined" && navigator.webdriver) return;
    try {
      const k = `viewed_disc_ts_${postId}`;
      const lastTs = Number(localStorage.getItem(k) || 0);
      const now = Date.now();
      if (lastTs > 0 && now - lastTs < 6 * 60 * 60 * 1000) return;
      localStorage.setItem(k, String(now));
      updateDoc(doc(db, "discussions", postId), { views: increment(1) }).catch(() => {});
    } catch {}
  }, [postId, user]);

  const canModeratePost = Boolean(
    user &&
      (postAuthorId === user.uid ||
        profile?.role === "admin" ||
        profile?.isAdmin === true)
  );

  const loadRepliesFor = async (commentId: string) => {
    const snap = await getDocs(
      query(
        collection(db, "discussions", postId, "comments", commentId, "replies"),
        orderBy("timestamp", "asc"),
        limit(30)
      )
    ).catch(() => null);
    if (!snap) return;
    setRepliesMap((prev) => ({
      ...prev,
      [commentId]: snap.docs.map((d) => {
        const rd = d.data();
        const tsVal = rd.timestamp?.toDate?.()
          ? rd.timestamp.toDate().toISOString()
          : "";
        return {
          id: d.id,
          authorId: String(rd.authorId || ""),
          authorName: String(rd.authorName || "Okur"),
          authorImage: String(rd.authorImage || ""),
          content: String(rd.content || ""),
          timestamp: tsVal,
          likes: Array.isArray(rd.likes) ? rd.likes.map(String) : [],
        };
      }),
    }));
  };

  const toggleReplies = async (commentId: string) => {
    const nextOpen = !expandedReplies[commentId];
    setExpandedReplies((p) => ({ ...p, [commentId]: nextOpen }));
    if (nextOpen && !repliesMap[commentId]) {
      await loadRepliesFor(commentId);
    }
  };

  const handleSubmitCommentOrReply = async (e: React.FormEvent) => {
    e.preventDefault();
    const text = draft.trim();
    if (!text || !user || submitting) return;
    setSubmitting(true);
    try {
      const authorName =
        profile?.name ||
        user.displayName ||
        user.email?.split("@")[0] ||
        "Okur";
      const authorImage = profile?.profilePic || user.photoURL || "";

      if (replyTarget) {
        const ref = await addDoc(
          collection(db, "discussions", postId, "comments", replyTarget.commentId, "replies"),
          {
            authorId: user.uid,
            authorName,
            authorImage,
            content: text,
            timestamp: serverTimestamp(),
            likes: [],
          }
        );
        await updateDoc(
          doc(db, "discussions", postId, "comments", replyTarget.commentId),
          { replyCount: increment(1) }
        ).catch(() => {});
        await updateDoc(doc(db, "discussions", postId), {
          popularityScore: increment(1),
        }).catch(() => {});

        const newReply: ReplyItem = {
          id: ref.id,
          authorId: user.uid,
          authorName,
          authorImage,
          content: text,
          timestamp: new Date().toISOString(),
          likes: [],
        };
        setRepliesMap((p) => ({
          ...p,
          [replyTarget.commentId]: [...(p[replyTarget.commentId] || []), newReply],
        }));
        setComments((p) =>
          p.map((c) =>
            c.id === replyTarget.commentId
              ? { ...c, replyCount: (c.replyCount || 0) + 1 }
              : c
          )
        );
        setExpandedReplies((p) => ({ ...p, [replyTarget.commentId]: true }));
        setReplyTarget(null);
        setDraft("");
      } else {
        const ref = await addDoc(collection(db, "discussions", postId, "comments"), {
          authorId: user.uid,
          authorName,
          authorImage,
          content: text,
          timestamp: serverTimestamp(),
          likes: [],
          replyCount: 0,
        });

        await updateDoc(doc(db, "discussions", postId), {
          commentCount: increment(1),
          popularityScore: increment(2),
        }).catch(() => {});

        setComments((prev) => [
          {
            id: ref.id,
            authorId: user.uid,
            authorName,
            authorImage,
            content: text,
            timestamp: new Date().toISOString(),
            likes: [],
            replyCount: 0,
          },
          ...prev,
        ]);
        setDraft("");
      }
    } finally {
      setSubmitting(false);
    }
  };

  const handleToggleCommentLike = async (c: DiscussionComment) => {
    if (!user) return;
    const liked = c.likes.includes(user.uid);
    setComments((prev) =>
      prev.map((item) =>
        item.id === c.id
          ? {
              ...item,
              likes: liked
                ? item.likes.filter((x) => x !== user.uid)
                : [...item.likes, user.uid],
            }
          : item
      )
    );
    await updateDoc(doc(db, "discussions", postId, "comments", c.id), {
      likes: liked ? arrayRemove(user.uid) : arrayUnion(user.uid),
    }).catch(() => {});
  };

  const handleToggleReplyLike = async (commentId: string, r: ReplyItem) => {
    if (!user) return;
    const liked = r.likes.includes(user.uid);
    setRepliesMap((prev) => ({
      ...prev,
      [commentId]: (prev[commentId] || []).map((item) =>
        item.id === r.id
          ? {
              ...item,
              likes: liked
                ? item.likes.filter((x) => x !== user.uid)
                : [...item.likes, user.uid],
            }
          : item
      ),
    }));
    await updateDoc(
      doc(db, "discussions", postId, "comments", commentId, "replies", r.id),
      { likes: liked ? arrayRemove(user.uid) : arrayUnion(user.uid) }
    ).catch(() => {});
  };

  const handleDeleteDiscussion = () => {
    if (!canModeratePost) return;
    setConfirmState({
      message: t(
        "webConfirmDeleteDiscussion",
        "Do you want to permanently delete this discussion and all its comments?"
      ),
      onConfirm: async () => {
        try {
          await deleteDoc(doc(db, "discussions", postId));
          router.push("/discussions");
        } catch {
          setToastMsg({
            type: "err",
            text: t("webDeleteDiscussionError", "Discussion could not be deleted."),
          });
        }
      },
    });
  };

  const handleDeleteComment = (commentId: string) => {
    if (!user) return;
    setConfirmState({
      message: t("confirmDeleteComment", "Do you want to delete this comment?"),
      onConfirm: async () => {
        try {
          await deleteDoc(doc(db, "discussions", postId, "comments", commentId));
          await updateDoc(doc(db, "discussions", postId), {
            commentCount: increment(-1),
          }).catch(() => {});
          setComments((prev) => prev.filter((item) => item.id !== commentId));
        } catch {
          setToastMsg({
            type: "err",
            text: t("webCommentDeleteError", "Comment could not be deleted."),
          });
        }
      },
    });
  };

  const handleDeleteReply = (commentId: string, replyId: string) => {
    if (!user) return;
    setConfirmState({
      message: t("webConfirmDeleteReply", "Do you want to delete this reply?"),
      onConfirm: async () => {
        try {
          await deleteDoc(
            doc(db, "discussions", postId, "comments", commentId, "replies", replyId)
          );
          setRepliesMap((prev) => ({
            ...prev,
            [commentId]: (prev[commentId] || []).filter((x) => x.id !== replyId),
          }));
          await updateDoc(doc(db, "discussions", postId, "comments", commentId), {
            replyCount: increment(-1),
          }).catch(() => {});
        } catch {
          setToastMsg({
            type: "err",
            text: t("webCommentDeleteError", "Comment could not be deleted."),
          });
        }
      },
    });
  };

  return (
    <div className="space-y-6">
      <div className="folio-bento p-4 sm:p-5 flex flex-wrap items-center justify-between gap-3">
        <div className="flex-1 min-w-[260px]">
          <DiscussionPostActions
            postId={postId}
            postTitle={postTitle}
            postAuthorId={postAuthorId}
            postAuthorName={postAuthorName}
            postAuthorImage={postAuthorImage}
            postContent={postContent}
            postImageUrl={postImageUrl}
            category={category}
            initialLikes={initialLikes}
            initialReposts={initialReposts}
            commentCount={comments.length}
            views={views}
          />
        </div>
        {canModeratePost && (
          <button
            type="button"
            onClick={handleDeleteDiscussion}
            className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs !text-[var(--status-danger)] !border-[var(--status-danger)]/40"
          >
            <Trash2 className="h-3.5 w-3.5" />
            <span>{t("webDeleteDiscussionBtn", "Delete Discussion")}</span>
          </button>
        )}
      </div>

      <section id="comments" className="folio-bento p-6 space-y-5">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <MessageSquare className="h-4 w-4 text-coral" />
            <h2 className="folio-display text-lg font-bold">
              {t("webRepliesAndComments", "Replies & Comments")}
            </h2>
          </div>
          <span className="folio-badge">{comments.length}</span>
        </div>

        {user ? (
          <form onSubmit={handleSubmitCommentOrReply} className="space-y-3">
            {replyTarget && (
              <div className="flex items-center justify-between rounded-[10px] border border-coral/40 bg-[var(--signal-coral)]/8 px-3 py-2 text-xs">
                <span className="font-semibold text-coral inline-flex items-center gap-1.5">
                  <CornerDownRight className="h-3.5 w-3.5" />
                  {t("webReplyingToAuthor", "Replying to {name}", {
                    name: replyTarget.authorName,
                  })}
                </span>
                <button
                  type="button"
                  onClick={() => setReplyTarget(null)}
                  className="text-ink-muted hover:text-ink-primary cursor-pointer"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>
            )}
            <textarea
              value={draft}
              onChange={(e) => setDraft(e.target.value)}
              rows={3}
              placeholder={
                replyTarget
                  ? t("webWriteReplyFor", "Write your reply for {name}...", {
                      name: replyTarget.authorName,
                    })
                  : t("webAddDiscussionOpinion", "Add your thoughts to the discussion...")
              }
              className="w-full rounded-[14px] border border-border-subtle bg-canvas p-3 text-sm focus:border-coral focus:outline-none"
            />
            <div className="flex justify-end">
              <button
                type="submit"
                disabled={!draft.trim() || submitting}
                className="folio-btn folio-btn-coral disabled:opacity-50"
              >
                <Send className="h-4 w-4" />
                <span>
                  {submitting
                    ? t("webSending", "Sending...")
                    : replyTarget
                      ? t("webSendReply", "Send Reply")
                      : t("webPostComment", "Post Comment")}
                </span>
              </button>
            </div>
          </form>
        ) : (
          <div className="folio-bento-elevated p-4 flex flex-wrap items-center justify-between gap-3">
            <span className="text-sm text-ink-secondary">
              {t("webLoginToReplyDiscussion", "Log in to reply to this discussion.")}
            </span>
            <Link
              prefetch={false}
              href={`/login?next=${encodeURIComponent(`/discussion/${postId}`)}`}
              className="folio-btn folio-btn-coral !py-2 !px-4"
            >
              {t("login", "Log In")}
            </Link>
          </div>
        )}

        <div className="divide-y divide-border-subtle">
          {comments.map((c) => {
            const cLiked = !!(user && c.likes.includes(user.uid));
            const replies = repliesMap[c.id] || [];
            const showReplies = expandedReplies[c.id] === true;
            return (
              <div key={c.id} className="py-4 first:pt-0 last:pb-0 space-y-3">
                <div className="flex gap-3">
                  <div className="h-9 w-9 rounded-full border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                    <SafeImg
                      src={c.authorImage}
                      alt={c.authorName}
                      className="h-full w-full object-cover"
                      fallback={<UserIcon className="h-4 w-4 text-ink-secondary" />}
                    />
                  </div>
                  <div className="flex-1 min-w-0 space-y-1.5">
                    <div className="flex items-center justify-between gap-2">
                      <div className="flex items-center gap-1.5 min-w-0">
                        {c.authorId ? (
                          <Link
                            prefetch={false}
                            href={`/user/${c.authorId}`}
                            className="text-sm font-bold text-ink-primary hover:text-coral truncate"
                          >
                            {c.authorName}
                          </Link>
                        ) : (
                          <span className="text-sm font-bold">{c.authorName}</span>
                        )}
                        <WriterSubscriberBadge targetUserId={c.authorId} size="xs" />
                      </div>
                      <div className="flex items-center gap-2 shrink-0">
                        <span className="folio-mono text-[11px] text-ink-muted">
                          {formatRelativeTr(c.timestamp, t, locale)}
                        </span>
                        {user && (c.authorId === user.uid || canModeratePost) && (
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
                      {c.content}
                    </p>
                    <div className="flex flex-wrap items-center gap-4 text-xs text-ink-muted pt-1">
                      <button
                        type="button"
                        onClick={() => handleToggleCommentLike(c)}
                        className={`inline-flex items-center gap-1 cursor-pointer ${
                          cLiked ? "text-coral font-bold" : "hover:text-coral"
                        }`}
                      >
                        <Heart className={`h-3.5 w-3.5 ${cLiked ? "fill-current" : ""}`} />
                        <span>{c.likes.length}</span>
                      </button>
                      {user && (
                        <button
                          type="button"
                          onClick={() =>
                            setReplyTarget({ commentId: c.id, authorName: c.authorName })
                          }
                          className="inline-flex items-center gap-1 hover:text-ink-primary cursor-pointer"
                        >
                          <CornerDownRight className="h-3.5 w-3.5" />
                          <span>{t("webReplyAction", "Reply")}</span>
                        </button>
                      )}
                      {c.replyCount > 0 && (
                        <button
                          type="button"
                          onClick={() => toggleReplies(c.id)}
                          className="inline-flex items-center gap-1 text-coral font-semibold cursor-pointer"
                        >
                          {showReplies ? (
                            <ChevronUp className="h-3.5 w-3.5" />
                          ) : (
                            <ChevronDown className="h-3.5 w-3.5" />
                          )}
                          <span>
                            {showReplies
                              ? t("webHideReplies", "Hide Replies")
                              : t("webViewRepliesCount", "View {count} Replies", {
                                  count: c.replyCount,
                                })}
                          </span>
                        </button>
                      )}
                    </div>
                  </div>
                </div>

                {showReplies && replies.length > 0 && (
                  <div className="ml-8 pl-4 border-l-2 border-border-subtle space-y-3">
                    {replies.map((r) => {
                      const rLiked = !!(user && r.likes.includes(user.uid));
                      return (
                        <div key={r.id} className="flex gap-2.5 text-sm">
                          <div className="h-7 w-7 rounded-full bg-elevated overflow-hidden shrink-0">
                            <SafeImg
                              src={r.authorImage}
                              alt={r.authorName}
                              className="h-full w-full object-cover"
                            />
                          </div>
                          <div className="flex-1 min-w-0 space-y-0.5">
                            <div className="flex items-center justify-between gap-2">
                              <div className="flex items-center gap-1.5 min-w-0">
                                <Link
                                  prefetch={false}
                                  href={`/user/${r.authorId}`}
                                  className="text-xs font-bold hover:text-coral truncate"
                                >
                                  {r.authorName}
                                </Link>
                                <WriterSubscriberBadge targetUserId={r.authorId} size="xs" />
                              </div>
                              <div className="flex items-center gap-2 shrink-0">
                                <span className="folio-mono text-[10px] text-ink-muted">
                                  {formatRelativeTr(r.timestamp, t, locale)}
                                </span>
                                {user && (r.authorId === user.uid || canModeratePost) && (
                                  <button
                                    type="button"
                                    onClick={() => handleDeleteReply(c.id, r.id)}
                                    className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                                  >
                                    <Trash2 className="h-3 w-3" />
                                  </button>
                                )}
                              </div>
                            </div>
                            <p className="text-xs text-ink-secondary whitespace-pre-wrap">
                              {r.content}
                            </p>
                            <button
                              type="button"
                              onClick={() => handleToggleReplyLike(c.id, r)}
                              className={`inline-flex items-center gap-1 text-[11px] cursor-pointer pt-0.5 ${
                                rLiked ? "text-coral font-bold" : "text-ink-muted hover:text-coral"
                              }`}
                            >
                              <Heart className={`h-3 w-3 ${rLiked ? "fill-current" : ""}`} />
                              <span>{r.likes.length}</span>
                            </button>
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* Inline Nocturnal Folio Toast Banner */}
      {toastMsg && (
        <div className="fixed bottom-6 right-6 z-50 flex items-center gap-3 rounded-[14px] border border-[var(--status-danger)]/40 bg-[var(--contrast-block)] px-4 py-3 text-xs font-semibold text-[var(--contrast-ink)] shadow-xl">
          <span>{toastMsg.text}</span>
          <button
            type="button"
            onClick={() => setToastMsg(null)}
            className="opacity-70 hover:opacity-100 cursor-pointer"
          >
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      {/* Nocturnal Folio Confirmation Modal (replaces browser confirm/alert) */}
      {confirmState && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between gap-2">
              <h3 className="folio-display text-lg font-bold">
                {t("delete", "Delete")}
              </h3>
              <button
                type="button"
                onClick={() => !confirmBusy && setConfirmState(null)}
                className="text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-sm text-ink-secondary">{confirmState.message}</p>
            <div className="flex items-center justify-end gap-2 pt-1">
              <button
                type="button"
                disabled={confirmBusy}
                onClick={() => setConfirmState(null)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={confirmBusy}
                onClick={async () => {
                  setConfirmBusy(true);
                  try {
                    await confirmState.onConfirm();
                  } finally {
                    setConfirmBusy(false);
                    setConfirmState(null);
                  }
                }}
                className="folio-btn !bg-[var(--status-danger)] !text-white !py-2 !px-4 !text-xs disabled:opacity-50"
              >
                {t("delete", "Delete")}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
