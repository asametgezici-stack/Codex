"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { collection, getDocs, limit, orderBy, query, where } from "firebase/firestore";
import { Heart, MessageSquare, Sparkles, User as UserIcon, Users } from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { db } from "@/lib/firebase-client";
import { formatRelativeTr, sanitizeCoverUrl } from "@/lib/content-parser";
import { getAuthorNameDisplay, getTranslatedCategory } from "@/lib/i18n/helpers";

interface SimplePost {
  id: string;
  authorId: string;
  authorName: string;
  authorImage: string;
  category: string;
  title: string;
  content: string;
  timestamp: string;
  likesCount: number;
  commentCount: number;
}

export function DiscussionPersonalizedTabs({
  initialAllFeed,
}: {
  initialAllFeed: React.ReactNode;
}) {
  const { user } = useAuth();
  const { t, locale } = useI18n();
  const [feedMode, setFeedMode] = useState<"all" | "following" | "mine">("all");
  const [customPosts, setCustomPosts] = useState<SimplePost[]>([]);
  const [loadingCustom, setLoadingCustom] = useState(false);

  useEffect(() => {
    if (feedMode === "all" || !user) return;
    let cancelled = false;

    const run = async () => {
      await Promise.resolve();
      if (cancelled) return;
      setLoadingCustom(true);
      try {
        if (feedMode === "mine") {
          const snap = await getDocs(
            query(
              collection(db, "discussions"),
              where("authorId", "==", user.uid),
              limit(30)
            )
          );
          if (cancelled) return;
          setCustomPosts(
            snap.docs
              .map((d) => {
                const raw = d.data() as Record<string, unknown>;
                if (raw.isDeleted === true) return null;
                return {
                  id: d.id,
                  authorId: String(raw.authorId || ""),
                  authorName: String(raw.authorName || ""),
                  authorImage: sanitizeCoverUrl(raw.authorImage),
                  category: String(raw.category || ""),
                  title: String(raw.title || ""),
                  content: String(raw.content || ""),
                  timestamp:
                    (raw.timestamp as { toDate?: () => Date } | undefined)
                      ?.toDate?.()
                      ?.toISOString() || "",
                  likesCount: Array.isArray(raw.likes) ? raw.likes.length : 0,
                  commentCount: Number(raw.commentCount || 0),
                };
              })
              .filter((x): x is SimplePost => Boolean(x))
          );
        } else {
          const folSnap = await getDocs(
            query(collection(db, "users", user.uid, "following"), limit(30))
          );
          const folIds = new Set(folSnap.docs.map((f) => f.id));
          if (folIds.size === 0) {
            if (!cancelled) setCustomPosts([]);
            return;
          }
          const discSnap = await getDocs(
            query(
              collection(db, "discussions"),
              orderBy("timestamp", "desc"),
              limit(80)
            )
          );
          if (cancelled) return;
          setCustomPosts(
            discSnap.docs
              .map((d) => {
                const raw = d.data() as Record<string, unknown>;
                if (raw.isDeleted === true) return null;
                const aId = String(raw.authorId || "");
                if (!folIds.has(aId)) return null;
                return {
                  id: d.id,
                  authorId: aId,
                  authorName: String(raw.authorName || ""),
                  authorImage: sanitizeCoverUrl(raw.authorImage),
                  category: String(raw.category || ""),
                  title: String(raw.title || ""),
                  content: String(raw.content || ""),
                  timestamp:
                    (raw.timestamp as { toDate?: () => Date } | undefined)
                      ?.toDate?.()
                      ?.toISOString() || "",
                  likesCount: Array.isArray(raw.likes) ? raw.likes.length : 0,
                  commentCount: Number(raw.commentCount || 0),
                };
              })
              .filter((x): x is SimplePost => Boolean(x))
          );
        }
      } finally {
        if (!cancelled) setLoadingCustom(false);
      }
    };
    run();
    return () => {
      cancelled = true;
    };
  }, [feedMode, user]);

  return (
    <div className="space-y-4">
      {user && (
        <div className="flex flex-wrap items-center gap-2">
          {[
            { id: "all" as const, label: t("all", "All"), icon: Sparkles },
            { id: "following" as const, label: t("followingTab", "Following"), icon: Users },
            { id: "mine" as const, label: t("myPostsTab", "My Posts"), icon: UserIcon },
          ].map((tab) => {
            const Icon = tab.icon;
            const active = feedMode === tab.id;
            return (
              <button
                key={tab.id}
                type="button"
                onClick={() => setFeedMode(tab.id)}
                className={`folio-btn !py-2 !px-4 !text-xs cursor-pointer ${
                  active ? "folio-btn-coral" : "folio-btn-outline"
                }`}
              >
                <Icon className="h-3.5 w-3.5" />
                <span>{tab.label}</span>
              </button>
            );
          })}
        </div>
      )}

      {feedMode === "all" ? (
        initialAllFeed
      ) : loadingCustom ? (
        <div className="space-y-3">
          {[1, 2, 3].map((n) => (
            <div key={n} className="folio-bento h-36 animate-pulse bg-elevated" />
          ))}
        </div>
      ) : customPosts.length === 0 ? (
        <div className="folio-bento p-10 text-center text-sm text-ink-muted">
          {feedMode === "following"
            ? t("webNoFollowingPosts", "No discussions from people you follow yet.")
            : t("webUserNoDiscussions", "You have not shared any discussions yet.")}
        </div>
      ) : (
        <div className="space-y-4">
          {customPosts.map((post) => (
            <Link
              key={post.id}
              href={`/discussion/${post.id}`}
              className="block folio-bento folio-bento-interactive p-5 space-y-3"
            >
              <div className="flex items-center justify-between gap-2 text-xs">
                <div className="flex items-center gap-2 min-w-0">
                  <div className="h-8 w-8 rounded-full overflow-hidden bg-elevated shrink-0">
                    <SafeImg
                      src={post.authorImage}
                      alt={getAuthorNameDisplay(post.authorName, t)}
                      className="h-full w-full object-cover"
                    />
                  </div>
                  <span className="font-bold text-ink-primary truncate">
                    {getAuthorNameDisplay(post.authorName, t)}
                  </span>
                </div>
                <span className="folio-badge">
                  {getTranslatedCategory(post.category, t)}
                </span>
              </div>
              {post.title && (
                <h3 className="folio-display text-base font-bold text-ink-primary">
                  {post.title}
                </h3>
              )}
              <p className="text-sm text-ink-secondary line-clamp-3">{post.content}</p>
              <div className="flex items-center justify-between pt-1 folio-mono text-xs text-ink-muted">
                <span>{formatRelativeTr(post.timestamp, t, locale)}</span>
                <div className="flex items-center gap-4">
                  <span className="inline-flex items-center gap-1">
                    <Heart className="h-3.5 w-3.5 text-coral" />
                    {post.likesCount}
                  </span>
                  <span className="inline-flex items-center gap-1">
                    <MessageSquare className="h-3.5 w-3.5" />
                    {post.commentCount}
                  </span>
                </div>
              </div>
            </Link>
          ))}
        </div>
      )}
    </div>
  );
}
