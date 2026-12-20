"use client";

import React, { useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  Bookmark,
  BookOpen,
  CheckCircle2,
  Eye,
  GitBranch,
  Headphones,
  Heart,
  Star,
  Users,
} from "lucide-react";
import {
  deleteDoc,
  deleteField,
  doc,
  getDoc,
  increment,
  serverTimestamp,
  setDoc,
  updateDoc,
} from "firebase/firestore";
import { db } from "@/lib/firebase-client";
import { useAuth } from "./AuthProvider";
import { SafeImg } from "./SafeImg";
import { useI18n } from "./LocaleProvider";
import { getStoryAuthorsRoster } from "@/lib/co-author";
import {
  getAuthorNameDisplay,
  getStoryTitleDisplay,
  getTranslatedCategory,
} from "@/lib/i18n/helpers";
import { formatCompactNumber, getStoryHref } from "@/lib/content-parser";
import { Story } from "@/lib/types";

interface StoryCardProps {
  story: Story;
  rank?: number;
  dark?: boolean;
}

export function StoryCard({ story, rank, dark = false }: StoryCardProps) {
  const { t } = useI18n();
  const { user, savedStoryIds, setSavedStoryLocal } = useAuth();
  const router = useRouter();
  const saved = Boolean(user?.uid && savedStoryIds.has(story.id));
  const [saving, setSaving] = useState(false);

  const rankStr =
    typeof rank === "number" ? String(rank).padStart(2, "0") : null;
  const mainCategory = story.categories[0] || story.category;
  const displayTitle = getStoryTitleDisplay(story.title, t);
  const displayAuthor = getAuthorNameDisplay(story.authorName, t);
  const displayCategory = getTranslatedCategory(mainCategory, t);
  const isCoAuthored = Boolean(
    story.isDuet || (Array.isArray(story.coAuthorIds) && story.coAuthorIds.length > 0)
  );
  const isInteractive = story.storyFormat === "interactive";
  const coAuthors = isCoAuthored
    ? getStoryAuthorsRoster(story).filter((a) => !a.isPrimary)
    : [];
  const chaptersCount = Number(story.stats.chapters || 0);
  const ratingVal =
    typeof story.stats.rating === "number" && story.stats.rating > 0
      ? story.stats.rating
      : 0;

  const handleToggleSave = async (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    e.stopPropagation();
    if (!user?.uid) {
      router.push("/login");
      return;
    }
    if (saving) return;
    setSaving(true);
    const ref = doc(db, "users", user.uid, "library", story.id);
    const nextState = !saved;
    setSavedStoryLocal(story.id, nextState);
    try {
      if (nextState) {
        await setDoc(
          ref,
          {
            storyId: story.id,
            title: story.title,
            coverUrl: story.coverUrl || "",
            authorName: story.authorName || "",
            storyFormat: story.storyFormat || "standard",
            totalChapters: Math.max(1, Number(story.stats?.chapters || 1)),
            isSaved: true,
            addedAt: serverTimestamp(),
          },
          { merge: true }
        );
      } else {
        const snap = await getDoc(ref);
        const cur = snap.exists() ? (snap.data() as Record<string, unknown>) : null;
        const hasHistory = Boolean(
          cur &&
            (cur.lastChapterId ||
              cur.lastReadAt ||
              (Array.isArray(cur.readChapters) && cur.readChapters.length > 0))
        );
        if (hasHistory) {
          await updateDoc(ref, { isSaved: false, addedAt: deleteField() });
        } else {
          await deleteDoc(ref);
        }
      }
      updateDoc(doc(db, "users", user.uid), {
        "stats.library_count": increment(nextState ? 1 : -1),
      }).catch(() => {});
    } catch {
      setSavedStoryLocal(story.id, !nextState);
    } finally {
      setSaving(false);
    }
  };

  return (
    <article
      className={`flex flex-col p-3 group rounded-[22px] border transition-all duration-200 hover:-translate-y-1 ${
        dark
          ? "bg-white/[0.06] border-white/12 hover:border-[#3FA7B8]/70 hover:bg-white/[0.09] shadow-lg"
          : "folio-bento folio-bento-interactive hover:shadow-[0_14px_30px_-18px_rgba(17,17,16,0.35)]"
      }`}
    >
      {/* Book Cover Link */}
      <Link
        prefetch={false}
        href={getStoryHref(story)}
        className="folio-cover-wrap relative aspect-[2/3] w-full block !border-black/10"
      >
        <SafeImg
          src={story.coverUrl}
          alt={displayTitle}
          loading="lazy"
          className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.05]"
          fallback={
            <div className="flex h-full w-full flex-col justify-between bg-gradient-to-br from-[#1C2028] to-[#0D0F14] p-4 text-[#F5F5F0]">
              <span className="folio-badge !w-fit !bg-white/10 !text-white !border-white/15">
                CODEX
              </span>
              <div>
                <BookOpen className="mb-2 h-6 w-6 text-[#FF623D]" />
                <div className="folio-display text-sm font-bold line-clamp-3">
                  {displayTitle}
                </div>
              </div>
            </div>
          }
        />

        {/* Subtle bottom depth scrim */}
        <div className="pointer-events-none absolute inset-x-0 bottom-0 h-2/5 bg-gradient-to-t from-black/85 via-black/35 to-transparent" />

        {/* Hover quick synopsis preview */}
        {story.summary && (
          <div className="pointer-events-none absolute inset-0 flex flex-col justify-end bg-gradient-to-t from-black/95 via-black/75 to-black/25 p-3 opacity-0 transition-opacity duration-200 group-hover:opacity-100">
            <p className="text-[11px] leading-relaxed text-white/90 line-clamp-4 mb-7">
              {story.summary}
            </p>
          </div>
        )}

        {/* Top-Left Corner Badges */}
        {rankStr ? (
          <span className="folio-badge absolute left-2 top-2 !bg-[#111110]/90 !text-white !border-white/15 shadow-sm backdrop-blur-sm">
            {rankStr}
          </span>
        ) : story.bestTagRank &&
          story.bestTagRank.rank > 0 &&
          story.bestTagRank.rank <= 25 ? (
          <span className="folio-badge absolute left-2 top-2 !bg-[var(--signal-coral)] !text-white !border-transparent shadow-sm !text-[9.5px]">
            #{story.bestTagRank.rank} #{story.bestTagRank.label}
          </span>
        ) : story.isCompleted ? (
          <span className="inline-flex items-center gap-1 rounded-[6px] bg-emerald-600/95 px-1.5 py-0.5 text-[9.5px] font-bold text-white shadow-sm backdrop-blur-sm absolute left-2 top-2 folio-mono uppercase">
            <CheckCircle2 className="h-2.5 w-2.5" />
            {t("completed", "COMPLETED")}
          </span>
        ) : null}

        {/* Top-Right Format Badges */}
        <div className="absolute right-2 top-2 flex flex-col items-end gap-1">
          {story.isOriginal && (
            <span className="folio-badge !bg-[var(--signal-coral)] !text-white !border-transparent !text-[9.5px] !px-1.5 !py-0.5 shadow-sm">
              {t("badgeOriginal", "ORIGINAL")}
            </span>
          )}
          {story.hasAudio && (
            <span className="folio-badge !bg-[#0E4D64]/95 !text-white !border-[#3FA7B8]/40 !text-[9.5px] !px-1.5 !py-0.5 shadow-sm backdrop-blur-sm">
              <Headphones className="h-2.5 w-2.5" />
              {t("webAudioBadge", "AUDIO")}
            </span>
          )}
          {isInteractive && (
            <span className="folio-badge !bg-violet-600/95 !text-white !border-white/20 !text-[9.5px] !px-1.5 !py-0.5 shadow-sm backdrop-blur-sm">
              <GitBranch className="h-2.5 w-2.5" />
              {t("badgeInteractive", "INTERACTIVE")}
            </span>
          )}
          {isCoAuthored && (
            <span
              className="folio-badge !bg-[#2563EB] !text-white !border-transparent !text-[9.5px] !px-1.5 !py-0.5 shadow-sm"
              title={t("coAuthorStoryBadge", "Co-Authored Story")}
            >
              <Users className="h-2.5 w-2.5" />
              {t("coAuthorBadgeUpper", "CO-AUTHORED")}
            </span>
          )}
        </div>

        {/* Bottom Cover Micro-Pills + 1-Click Quick Bookmark */}
        <div className="absolute inset-x-2 bottom-2 z-10 flex items-center justify-between gap-1.5">
          <div className="flex items-center gap-1 min-w-0">
            {chaptersCount > 0 && (
              <span className="inline-flex items-center gap-1 rounded-[6px] bg-black/70 px-1.5 py-0.5 text-[10px] font-bold text-white backdrop-blur-sm folio-mono">
                <BookOpen className="h-2.5 w-2.5 text-[#FF623D]" />
                {t("homeChaptersShort", "{count} ch", { count: chaptersCount })}
              </span>
            )}
            {ratingVal > 0 && (
              <span className="inline-flex items-center gap-0.5 rounded-[6px] bg-black/70 px-1.5 py-0.5 text-[10px] font-bold text-amber-300 backdrop-blur-sm folio-mono">
                <Star className="h-2.5 w-2.5 fill-amber-300" />
                {ratingVal.toFixed(1)}
              </span>
            )}
          </div>

          <button
            type="button"
            onClick={handleToggleSave}
            aria-label={
              saved
                ? t("homeSavedToLibrary", "Saved")
                : t("homeQuickSave", "Save")
            }
            title={
              saved
                ? t("homeSavedToLibrary", "Saved")
                : t("homeQuickSave", "Save")
            }
            className={`h-7 w-7 rounded-lg flex items-center justify-center backdrop-blur-md transition-all cursor-pointer shrink-0 ${
              saved
                ? "bg-[var(--signal-coral)] text-white shadow-md"
                : "bg-black/65 text-white/90 hover:bg-[var(--signal-coral)] hover:text-white border border-white/15"
            }`}
          >
            <Bookmark className={`h-3.5 w-3.5 ${saved ? "fill-current" : ""}`} />
          </button>
        </div>
      </Link>

      {/* Text & Metadata */}
      <div className="mt-3 flex flex-1 flex-col justify-between gap-2 px-0.5">
        <div className="space-y-1.5">
          {mainCategory && (
            <Link
              prefetch={false}
              href={`/explore?category=${encodeURIComponent(mainCategory)}`}
              className={`inline-flex items-center rounded-[6px] px-2 py-0.5 text-[10px] font-bold uppercase tracking-wider folio-mono border transition-colors ${
                dark
                  ? "bg-white/10 border-white/15 text-[#7FD3E2] hover:border-[#3FA7B8]"
                  : "folio-badge !text-[10px] hover:border-coral"
              }`}
            >
              {displayCategory}
            </Link>
          )}
          <h3
            className={`folio-display text-[15px] font-bold leading-snug line-clamp-2 ${
              dark ? "text-white" : "text-ink-primary"
            }`}
          >
            <Link
              prefetch={false}
              href={getStoryHref(story)}
              className="hover:text-coral transition-colors"
            >
              {displayTitle}
            </Link>
          </h3>
          {story.authorId ? (
            <div
              className={`flex items-center gap-1 truncate text-xs font-medium ${
                dark ? "text-white/70" : "text-ink-secondary"
              }`}
            >
              <Link
                prefetch={false}
                href={`/user/${story.authorId}`}
                className={`truncate transition-colors ${
                  dark ? "hover:text-white" : "hover:text-ink-primary"
                }`}
              >
                {displayAuthor}
              </Link>
              {coAuthors.length > 0 && (
                <span className="truncate text-[#60A5FA] font-semibold">
                  &amp; {coAuthors[0].name}
                  {coAuthors.length > 1 ? ` +${coAuthors.length - 1}` : ""}
                </span>
              )}
            </div>
          ) : (
            <span
              className={`block truncate text-xs font-medium ${
                dark ? "text-white/70" : "text-ink-secondary"
              }`}
            >
              {displayAuthor}
            </span>
          )}
        </div>

        {/* Hairline Stats Footer */}
        <div
          className={`mt-1 flex items-center justify-between border-t pt-2 text-[11px] folio-mono ${
            dark
              ? "border-white/10 text-white/65"
              : "border-border-subtle text-ink-muted"
          }`}
        >
          <span className="inline-flex items-center gap-1">
            <Eye className="h-3.5 w-3.5" />
            {formatCompactNumber(story.stats.views)}
          </span>
          <span className="inline-flex items-center gap-1">
            <Heart className="h-3.5 w-3.5 text-coral" />
            {formatCompactNumber(story.stats.likes)}
          </span>
        </div>
      </div>
    </article>
  );
}
