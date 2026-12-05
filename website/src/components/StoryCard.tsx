import Link from "next/link";
import { BookOpen, Eye, Headphones, Heart } from "lucide-react";
import { SafeImg } from "./SafeImg";
import { formatCompactNumber, getStoryHref } from "@/lib/content-parser";
import { Story } from "@/lib/types";

interface StoryCardProps {
  story: Story;
  rank?: number;
}

export function StoryCard({ story, rank }: StoryCardProps) {
  const rankStr =
    typeof rank === "number" ? String(rank).padStart(2, "0") : null;
  const mainCategory = story.categories[0] || story.category;

  return (
    <article className="folio-bento folio-bento-interactive flex flex-col p-3 group">
      {/* Book Cover Link */}
      <Link
        href={getStoryHref(story)}
        className="folio-cover-wrap relative aspect-[2/3] w-full block"
      >
        <SafeImg
          src={story.coverUrl}
          alt={story.title}
          loading="lazy"
          className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-[1.03]"
          fallback={
            <div className="flex h-full w-full flex-col justify-between bg-gradient-to-br from-[var(--surface-elevated)] to-[var(--border-subtle)] p-4">
              <span className="folio-badge !w-fit">CODEX</span>
              <div>
                <BookOpen className="mb-2 h-6 w-6 text-coral" />
                <div className="folio-display text-sm font-bold text-ink-primary line-clamp-3">
                  {story.title}
                </div>
              </div>
            </div>
          }
        />

        {/* Corner Badges */}
        {rankStr && (
          <span className="folio-badge absolute left-2.5 top-2.5 !bg-[var(--contrast-block)] !text-[var(--contrast-ink)] !border-transparent shadow-sm">
            {rankStr}
          </span>
        )}

        <div className="absolute right-2.5 top-2.5 flex flex-col items-end gap-1">
          {story.isOriginal && (
            <span className="folio-badge !bg-[var(--signal-coral)] !text-[var(--signal-coral-ink)] !border-transparent">
              ORIGINAL
            </span>
          )}
          {story.hasAudio && (
            <span className="folio-badge !bg-[var(--petrol-teal)] !text-white !border-transparent">
              <Headphones className="h-3 w-3" />
              SESLİ
            </span>
          )}
        </div>
      </Link>

      {/* Text & Metadata */}
      <div className="mt-3 flex flex-1 flex-col justify-between gap-2 px-0.5">
        <div className="space-y-1.5">
          {mainCategory && (
            <Link
              href={`/explore?category=${encodeURIComponent(mainCategory)}`}
              className="folio-badge !text-[10px] hover:border-coral transition-colors"
            >
              {mainCategory}
            </Link>
          )}
          <h3 className="folio-display text-[15px] font-bold leading-snug text-ink-primary line-clamp-2">
            <Link
              href={getStoryHref(story)}
              className="hover:text-coral transition-colors"
            >
              {story.title}
            </Link>
          </h3>
          {story.authorId ? (
            <Link
              href={`/user/${story.authorId}`}
              className="block truncate text-xs font-medium text-ink-secondary hover:text-ink-primary transition-colors"
            >
              {story.authorName}
            </Link>
          ) : (
            <span className="block truncate text-xs font-medium text-ink-secondary">
              {story.authorName}
            </span>
          )}
        </div>

        {/* Hairline Stats Footer */}
        <div className="mt-1 flex items-center justify-between border-t border-border-subtle pt-2 text-[11px] text-ink-muted folio-mono">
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
