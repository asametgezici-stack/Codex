"use client";

import React, { useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  doc,
  increment,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
import {
  Ban,
  Check,
  Eye,
  Flag,
  Heart,
  MessageSquare,
  Pencil,
  Repeat2,
  Send,
  Share2,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { db } from "@/lib/firebase-client";

interface Props {
  postId: string;
  postTitle: string;
  postAuthorId: string;
  postAuthorName: string;
  postAuthorImage: string;
  postContent: string;
  postImageUrl?: string;
  category: string;
  initialLikes: string[];
  initialReposts: string[];
  commentCount: number;
  views: number;
  detailHref?: string;
}

export function DiscussionPostActions({
  postId,
  postTitle,
  postAuthorId,
  postAuthorName,
  postAuthorImage,
  postContent,
  postImageUrl = "",
  category,
  initialLikes,
  initialReposts,
  commentCount,
  views,
  detailHref,
}: Props) {
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();
  const [likes, setLikes] = useState<string[]>(initialLikes);
  const [reposts, setReposts] = useState<string[]>(initialReposts);
  const [copied, setCopied] = useState(false);
  const [repostMenuOpen, setRepostMenuOpen] = useState(false);
  const [quoteModalOpen, setQuoteModalOpen] = useState(false);
  const [quoteDraft, setQuoteDraft] = useState("");
  const [quoting, setQuoting] = useState(false);
  const [reported, setReported] = useState(false);
  const [reportModalOpen, setReportModalOpen] = useState(false);
  const [reportReason, setReportReason] = useState("");
  const [reporting, setReporting] = useState(false);
  const [editModalOpen, setEditModalOpen] = useState(false);
  const [editDraft, setEditDraft] = useState(postContent);
  const [savingEdit, setSavingEdit] = useState(false);
  const [blockedAuthor, setBlockedAuthor] = useState(false);
  const [blockModalOpen, setBlockModalOpen] = useState(false);
  const [blocking, setBlocking] = useState(false);

  const isLiked = !!(user && likes.includes(user.uid));
  const isReposted = !!(user && reposts.includes(user.uid));

  const requireAuth = () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(detailHref || `/discussion/${postId}`)}`);
      return false;
    }
    return true;
  };

  const handleLike = async () => {
    if (!requireAuth() || !user) return;
    const next = !isLiked;
    setLikes((p) => (next ? [...p, user.uid] : p.filter((x) => x !== user.uid)));
    try {
      await updateDoc(doc(db, "discussions", postId), {
        likes: next ? arrayUnion(user.uid) : arrayRemove(user.uid),
        popularityScore: increment(next ? 1 : -1),
      });
    } catch {
      setLikes((p) => (next ? p.filter((x) => x !== user.uid) : [...p, user.uid]));
    }
  };

  const handleToggleRepost = async () => {
    if (!requireAuth() || !user) return;
    const next = !isReposted;
    setReposts((p) => (next ? [...p, user.uid] : p.filter((x) => x !== user.uid)));
    setRepostMenuOpen(false);
    try {
      await updateDoc(doc(db, "discussions", postId), {
        reposts: next ? arrayUnion(user.uid) : arrayRemove(user.uid),
        popularityScore: increment(next ? 2 : -2),
      });
    } catch {
      setReposts((p) => (next ? p.filter((x) => x !== user.uid) : [...p, user.uid]));
    }
  };

  const handleSubmitQuote = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!requireAuth() || !user || !quoteDraft.trim() || quoting) return;
    setQuoting(true);
    try {
      const authorName =
        profile?.name || user.displayName || user.email?.split("@")[0] || "Okur";
      const authorUsername =
        profile?.username || (user.email ? `@${user.email.split("@")[0]}` : "@okur");
      const authorImage = profile?.profilePic || user.photoURL || "";

      const ref = await addDoc(collection(db, "discussions"), {
        authorId: user.uid,
        authorName,
        authorUsername,
        authorImage,
        isVerified: profile?.isVerified ?? false,
        isFounder: profile?.isFounder ?? false,
        title: "",
        content: quoteDraft.trim(),
        category: category || "Genel",
        language: locale || "tr",
        isQuote: true,
        originalPostId: postId,
        // Dual flat + nested quote schema for 100% Mobile <-> Web cross-compatibility
        originalAuthorId: postAuthorId,
        originalAuthorName: postAuthorName,
        originalAuthorImage: postAuthorImage,
        originalContent: postContent,
        originalPostData: {
          authorId: postAuthorId,
          authorName: postAuthorName,
          authorImage: postAuthorImage,
          content: postContent,
          imageUrl: postImageUrl,
        },
        likes: [],
        reposts: [],
        commentCount: 0,
        views: 1,
        popularityScore: 2,
        timestamp: serverTimestamp(),
      });
      await updateDoc(doc(db, "discussions", postId), {
        reposts: arrayUnion(user.uid),
        popularityScore: increment(2),
      }).catch(() => {});
      setQuoteModalOpen(false);
      setQuoteDraft("");
      router.push(`/discussion/${ref.id}`);
    } finally {
      setQuoting(false);
    }
  };

  const handleShare = async () => {
    const shareUrl = `https://codexstories.com/discussion/${postId}`;
    try {
      if (navigator.share) {
        await navigator.share({
          title: postTitle || t("webCodexDiscussion", "Codex Discussion"),
          url: shareUrl,
        });
        return;
      }
    } catch {}
    try {
      await navigator.clipboard.writeText(shareUrl);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {}
  };

  const handleReport = () => {
    if (!requireAuth() || !user || reported) return;
    setReportReason(t("webReportInappropriateDefault", "Inappropriate content"));
    setReportModalOpen(true);
  };

  const handleSubmitEdit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || user.uid !== postAuthorId || !editDraft.trim() || savingEdit) return;
    setSavingEdit(true);
    try {
      await updateDoc(doc(db, "discussions", postId), {
        content: editDraft.trim(),
        isEdited: true,
        editedAt: serverTimestamp(),
      });
      setEditModalOpen(false);
      router.refresh();
    } catch {
      // ignore cleanly
    } finally {
      setSavingEdit(false);
    }
  };

  const handleConfirmBlock = async () => {
    if (!user || !postAuthorId || user.uid === postAuthorId || blocking) return;
    setBlocking(true);
    try {
      await setDoc(doc(db, "users", user.uid, "blocked_users", postAuthorId), {
        blockedAt: serverTimestamp(),
        userName: postAuthorName || "",
        profilePic: postAuthorImage || "",
      });
      setBlockedAuthor(true);
      setBlockModalOpen(false);
    } catch {
      // ignore cleanly
    } finally {
      setBlocking(false);
    }
  };

  const handleSubmitReport = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || reporting || !reportReason.trim()) return;
    setReporting(true);
    try {
      await addDoc(collection(db, "reports"), {
        reporterId: user.uid,
        targetType: "discussion",
        targetId: postId,
        reportedUserId: postAuthorId,
        reason: reportReason.trim(),
        status: "pending",
        createdAt: serverTimestamp(),
      });
      setReported(true);
      setReportModalOpen(false);
    } catch {
      // ignore cleanly
    } finally {
      setReporting(false);
    }
  };

  return (
    <>
      <div className="flex flex-wrap items-center justify-between gap-3 border-t border-border-subtle pt-3 text-xs text-ink-muted folio-mono">
        <div className="flex flex-wrap items-center gap-3 sm:gap-4">
          <button
            type="button"
            onClick={handleLike}
            className={`inline-flex items-center gap-1.5 cursor-pointer transition-colors ${
              isLiked ? "text-coral font-bold" : "hover:text-coral"
            }`}
          >
            <Heart className={`h-3.5 w-3.5 ${isLiked ? "fill-current text-coral" : "text-coral"}`} />
            <span>{likes.length}</span>
          </button>

          <Link
            prefetch={false}
            href={`/discussion/${postId}#comments`}
            className="inline-flex items-center gap-1.5 hover:text-ink-primary"
          >
            <MessageSquare className="h-3.5 w-3.5" />
            <span>{commentCount}</span>
          </Link>

          <div className="relative">
            <button
              type="button"
              onClick={() => setRepostMenuOpen((p) => !p)}
              className={`inline-flex items-center gap-1.5 cursor-pointer transition-colors ${
                isReposted ? "text-[var(--status-success)] font-bold" : "hover:text-ink-primary"
              }`}
            >
              <Repeat2 className="h-3.5 w-3.5" />
              <span>{reposts.length}</span>
            </button>
            {repostMenuOpen && (
              <div className="absolute bottom-full left-0 mb-2 w-48 rounded-[12px] border border-border-subtle bg-card p-1.5 shadow-lg z-20 font-sans text-xs">
                <button
                  type="button"
                  onClick={handleToggleRepost}
                  className="w-full text-left px-3 py-2 rounded-[8px] hover:bg-elevated cursor-pointer font-semibold"
                >
                  {isReposted
                    ? t("webRemoveRepost", "Remove Repost")
                    : t("webRepost", "Repost")}
                </button>
                <button
                  type="button"
                  onClick={() => {
                    setRepostMenuOpen(false);
                    if (requireAuth()) setQuoteModalOpen(true);
                  }}
                  className="w-full text-left px-3 py-2 rounded-[8px] hover:bg-elevated cursor-pointer font-semibold"
                >
                  {t("webQuoteRepost", "Quote Post")}
                </button>
              </div>
            )}
          </div>

          <span className="inline-flex items-center gap-1.5">
            <Eye className="h-3.5 w-3.5" />
            <span>{views}</span>
          </span>

          <button
            type="button"
            onClick={handleShare}
            title={t("share", "Share")}
            className="inline-flex items-center gap-1 hover:text-ink-primary cursor-pointer"
          >
            {copied ? <Check className="h-3.5 w-3.5 text-[var(--status-success)]" /> : <Share2 className="h-3.5 w-3.5" />}
          </button>

          {user && user.uid === postAuthorId && (
            <button
              type="button"
              onClick={() => {
                setEditDraft(postContent);
                setEditModalOpen(true);
              }}
              title={t("edit", "Edit")}
              className="inline-flex items-center gap-1 hover:text-coral cursor-pointer"
            >
              <Pencil className="h-3.5 w-3.5" />
            </button>
          )}

          {user && user.uid !== postAuthorId && (
            <>
              <button
                type="button"
                onClick={handleReport}
                title={reported ? t("webReported", "Reported") : t("report", "Report")}
                className={`inline-flex items-center gap-1 cursor-pointer ${
                  reported ? "text-coral" : "hover:text-[var(--status-danger)]"
                }`}
              >
                <Flag className="h-3.5 w-3.5" />
              </button>
              <button
                type="button"
                onClick={() => {
                  if (!blockedAuthor) setBlockModalOpen(true);
                }}
                title={blockedAuthor ? t("userBlocked", "Blocked") : t("blockUser", "Block User")}
                className={`inline-flex items-center gap-1 cursor-pointer ${
                  blockedAuthor ? "text-[var(--status-danger)]" : "hover:text-[var(--status-danger)]"
                }`}
              >
                <Ban className="h-3.5 w-3.5" />
              </button>
            </>
          )}
        </div>

        {detailHref && (
          <Link
            prefetch={false}
            href={detailHref}
            className="font-sans font-semibold text-ink-primary hover:text-coral"
          >
            {t("webGoToTopic", "Open Thread →")}
          </Link>
        )}
      </div>

      {/* Inline Edit Modal */}
      {editModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm font-sans">
          <form onSubmit={handleSubmitEdit} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("edit", "Edit")}
              </h3>
              <button type="button" onClick={() => setEditModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <textarea
              required
              rows={4}
              value={editDraft}
              onChange={(e) => setEditDraft(e.target.value)}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setEditModalOpen(false)} className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs">
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" disabled={savingEdit} className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs">
                {savingEdit ? "..." : t("save", "Save")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* Block User Confirmation Modal */}
      {blockModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm font-sans">
          <div className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("blockUser", "Block User")}
              </h3>
              <button type="button" onClick={() => setBlockModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-sm text-ink-secondary">
              {t("blockUserConfirm", "Block this user and hide their posts?")} ({postAuthorName})
            </p>
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setBlockModalOpen(false)} className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs">
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={blocking}
                onClick={handleConfirmBlock}
                className="folio-btn !py-2 !px-4 !text-xs bg-[var(--status-danger)] text-white"
              >
                {blocking ? "..." : t("block", "Block")}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Quote Modal */}
      {quoteModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm font-sans">
          <form onSubmit={handleSubmitQuote} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("webQuoteDiscussionTitle", "Quote Discussion")}
              </h3>
              <button type="button" onClick={() => setQuoteModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <textarea
              required
              rows={3}
              value={quoteDraft}
              onChange={(e) => setQuoteDraft(e.target.value)}
              placeholder={t("webQuoteThoughtsHint", "Your thoughts on this discussion...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="rounded-[12px] border border-border-subtle bg-canvas p-3 space-y-1.5 text-xs">
              <div className="flex items-center gap-2">
                <div className="h-5 w-5 rounded-full bg-elevated overflow-hidden shrink-0">
                  <SafeImg src={postAuthorImage} alt={postAuthorName} className="h-full w-full object-cover" />
                </div>
                <span className="font-bold">{postAuthorName}</span>
              </div>
              <p className="text-ink-secondary line-clamp-3">{postContent}</p>
            </div>
            <button type="submit" disabled={quoting} className="folio-btn folio-btn-coral w-full">
              <Send className="h-4 w-4" />
              <span>
                {quoting ? t("webSharing", "Sharing...") : t("webShareQuote", "Share Quote")}
              </span>
            </button>
          </form>
        </div>
      )}
      {/* Nocturnal Folio Report Modal (replaces browser prompt) */}
      {reportModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm font-sans">
          <form
            onSubmit={handleSubmitReport}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2">
                <Flag className="h-4 w-4 text-[var(--status-danger)]" />
                <h3 className="folio-display text-lg font-bold">
                  {t("report", "Report")}
                </h3>
              </div>
              <button
                type="button"
                onClick={() => setReportModalOpen(false)}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {t("webReportReasonPrompt", "Briefly state your reason for reporting:")}
            </p>
            <textarea
              required
              rows={3}
              value={reportReason}
              onChange={(e) => setReportReason(e.target.value)}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm focus:border-coral focus:outline-none"
            />
            <div className="flex items-center justify-end gap-2">
              <button
                type="button"
                onClick={() => setReportModalOpen(false)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={reporting || !reportReason.trim()}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs disabled:opacity-50"
              >
                {reporting ? t("webSending", "Sending...") : t("report", "Report")}
              </button>
            </div>
          </form>
        </div>
      )}
    </>
  );
}
