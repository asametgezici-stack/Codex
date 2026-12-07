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
  updateDoc,
} from "firebase/firestore";
import {
  Check,
  Eye,
  Flag,
  Heart,
  MessageSquare,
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
  const { t } = useI18n();
  const [likes, setLikes] = useState<string[]>(initialLikes);
  const [reposts, setReposts] = useState<string[]>(initialReposts);
  const [copied, setCopied] = useState(false);
  const [repostMenuOpen, setRepostMenuOpen] = useState(false);
  const [quoteModalOpen, setQuoteModalOpen] = useState(false);
  const [quoteDraft, setQuoteDraft] = useState("");
  const [quoting, setQuoting] = useState(false);
  const [reported, setReported] = useState(false);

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
        language: "tr",
        isQuote: true,
        originalPostId: postId,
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

  const handleReport = async () => {
    if (!requireAuth() || !user || reported) return;
    const reason = prompt(
      t("webReportReasonPrompt", "Briefly state your reason for reporting:"),
      t("webReportInappropriateDefault", "Inappropriate content")
    );
    if (!reason || !reason.trim()) return;
    await addDoc(collection(db, "reports"), {
      reporterId: user.uid,
      targetType: "discussion",
      targetId: postId,
      reportedUserId: postAuthorId,
      reason: reason.trim(),
      status: "pending",
      createdAt: serverTimestamp(),
    }).catch(() => {});
    setReported(true);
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

          {user && user.uid !== postAuthorId && (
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
          )}
        </div>

        {detailHref && (
          <Link
            href={detailHref}
            className="font-sans font-semibold text-ink-primary hover:text-coral"
          >
            {t("webGoToTopic", "Open Thread →")}
          </Link>
        )}
      </div>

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
    </>
  );
}
