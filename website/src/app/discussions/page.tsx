import type { Metadata } from "next";
import Link from "next/link";
import { BookOpen, Link2, Search, User as UserIcon } from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { DiscussionComposerClient } from "@/components/DiscussionComposerClient";
import { DiscussionPostActions } from "@/components/DiscussionPostActions";
import { SafeImg } from "@/components/SafeImg";
import { formatRelativeTr } from "@/lib/content-parser";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getDiscussionsList } from "@/lib/public-data";
import { DISCUSSION_CATEGORIES } from "@/lib/types";

export const revalidate = 60;

export const metadata: Metadata = {
  title: "Topluluk Tartışmaları ve Kitap Kulübü",
  description:
    "Codex okurları ve yazarlarıyla kitap analizleri, evren tasarımları ve yazarlık sohbetleri.",
};

function buildDiscUrl(params: { category?: string; sort?: string; q?: string }) {
  const sp = new URLSearchParams();
  if (params.category && params.category !== "all") sp.set("category", params.category);
  if (params.sort && params.sort !== "newest") sp.set("sort", params.sort);
  if (params.q) sp.set("q", params.q);
  const qs = sp.toString();
  return qs ? `/discussions?${qs}` : "/discussions";
}

export default async function DiscussionsPage({
  searchParams,
}: {
  searchParams: Promise<{ category?: string; sort?: string; q?: string }>;
}) {
  const sp = await searchParams;
  const category = (sp.category || "all").trim();
  const sort = (sp.sort || "newest").trim();
  const q = (sp.q || "").trim();

  const [posts, { dict }] = await Promise.all([
    getDiscussionsList({ category, sort, q }),
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);

  return (
    <div className="mx-auto max-w-[1400px] px-4 py-8 sm:px-6 lg:px-8">
      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12 items-start">
        {/* Left Sidebar */}
        <aside className="lg:col-span-3 space-y-5">
          <div className="folio-bento p-5 space-y-4">
            <div className="space-y-1">
              <span className="folio-badge folio-badge-coral">
                {t("tutorialHomeForumTitle", "FORUM")}
              </span>
              <h1 className="folio-display text-2xl font-bold">
                {t("discussionTitle", "Tartışmalar")}
              </h1>
              <p className="text-xs text-ink-secondary">
                {t("tutorialDiscussionDesc", "Toplulukla etkileşime geçebileceğiniz tartışmalar.")}
              </p>
            </div>
            <DiscussionComposerClient defaultCategory={category} />
          </div>

          <div className="folio-bento p-4 space-y-2">
            <div className="folio-mono px-2 pb-1 text-[11px] font-bold text-ink-muted">
              KATEGORİLER
            </div>
            <Link
              href={buildDiscUrl({ category: "all", sort, q })}
              className={`block rounded-[10px] px-3 py-2 text-sm font-semibold transition-colors ${
                category === "all"
                  ? "bg-[var(--signal-coral)]/12 text-coral"
                  : "text-ink-secondary hover:bg-elevated hover:text-ink-primary"
              }`}
            >
              {t("all", "Tüm Tartışmalar")}
            </Link>
            {DISCUSSION_CATEGORIES.map((cat) => (
              <Link
                key={cat}
                href={buildDiscUrl({ category: cat, sort, q })}
                className={`block rounded-[10px] px-3 py-2 text-sm font-semibold transition-colors ${
                  category === cat
                    ? "bg-[var(--signal-coral)]/12 text-coral"
                    : "text-ink-secondary hover:bg-elevated hover:text-ink-primary"
                }`}
              >
                {cat}
              </Link>
            ))}
          </div>

          <AdSenseSlot variant="sidebar" />
        </aside>

        {/* Main Thread Stream */}
        <div className="lg:col-span-9 space-y-5">
          {/* Search & Sort Bar */}
          <div className="folio-bento p-4 flex flex-wrap items-center justify-between gap-3">
            <form action="/discussions" method="GET" className="relative flex-1 min-w-[220px]">
              {category !== "all" && (
                <input type="hidden" name="category" value={category} />
              )}
              {sort !== "newest" && <input type="hidden" name="sort" value={sort} />}
              <Search className="pointer-events-none absolute left-3 top-3 h-4 w-4 text-ink-muted" />
              <input
                type="search"
                name="q"
                defaultValue={q}
                placeholder={t("discussionSearchHint", "Tartışma konusu, etiket veya yazar ara...")}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm focus:border-coral focus:outline-none"
              />
            </form>

            <div className="flex items-center gap-2">
              <Link
                href={buildDiscUrl({ category, sort: "newest", q })}
                className={`rounded-[10px] border px-3 py-2 text-xs font-semibold ${
                  sort === "newest"
                    ? "border-coral text-coral bg-[var(--signal-coral)]/10"
                    : "border-border-subtle text-ink-secondary"
                }`}
              >
                {t("freshAuthors", "En Yeni")}
              </Link>
              <Link
                href={buildDiscUrl({ category, sort: "popular", q })}
                className={`rounded-[10px] border px-3 py-2 text-xs font-semibold ${
                  sort === "popular"
                    ? "border-coral text-coral bg-[var(--signal-coral)]/10"
                    : "border-border-subtle text-ink-secondary"
                }`}
              >
                {t("popularTrend", "Popüler & Trend")}
              </Link>
            </div>
          </div>

          {/* Posts List */}
          {posts.length > 0 ? (
            <div className="space-y-4">
              {posts.map((post, idx) => (
                <div key={post.id} className="space-y-4">
                  <article className="folio-bento folio-bento-interactive p-5 sm:p-6 space-y-4">
                  <div className="flex items-start justify-between gap-3">
                    <div className="flex items-center gap-3 min-w-0">
                      {post.authorId ? (
                        <Link
                          href={`/user/${post.authorId}`}
                          className="h-10 w-10 rounded-full border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center"
                        >
                          <SafeImg
                            src={post.authorImage}
                            alt={post.authorName}
                            className="h-full w-full object-cover"
                            fallback={<UserIcon className="h-5 w-5 text-ink-secondary" />}
                          />
                        </Link>
                      ) : (
                        <div className="h-10 w-10 rounded-full border border-border-subtle bg-elevated flex items-center justify-center">
                          <UserIcon className="h-5 w-5 text-ink-secondary" />
                        </div>
                      )}
                      <div className="min-w-0">
                        {post.authorId ? (
                          <Link
                            href={`/user/${post.authorId}`}
                            className="text-sm font-bold text-ink-primary hover:text-coral truncate block"
                          >
                            {post.authorName}
                          </Link>
                        ) : (
                          <span className="text-sm font-bold">{post.authorName}</span>
                        )}
                        <div className="folio-mono text-[11px] text-ink-muted flex items-center gap-2">
                          {post.authorUsername && <span>{post.authorUsername}</span>}
                          <span>·</span>
                          <span>{formatRelativeTr(post.timestamp)}</span>
                        </div>
                      </div>
                    </div>

                    <Link
                      href={buildDiscUrl({ category: post.category, sort, q })}
                      className="folio-badge folio-badge-petrol shrink-0"
                    >
                      {post.category || "Genel"}
                    </Link>
                  </div>

                  <Link href={`/discussion/${post.id}`} className="block space-y-2 group">
                    {post.title && (
                      <h2 className="folio-display text-lg sm:text-xl font-bold text-ink-primary group-hover:text-coral transition-colors">
                        {post.title}
                      </h2>
                    )}
                    <p className="text-sm sm:text-[15px] leading-relaxed text-ink-secondary line-clamp-4 whitespace-pre-line">
                      {post.content}
                    </p>
                  </Link>

                  {post.imageUrl && (
                    <Link
                      href={`/discussion/${post.id}`}
                      className="block max-h-80 overflow-hidden rounded-[14px] border border-border-subtle"
                    >
                      <SafeImg
                        src={post.imageUrl}
                        alt={post.title || "Tartışma görseli"}
                        className="h-full w-full object-cover"
                      />
                    </Link>
                  )}

                  {post.linkUrl && (
                    <a
                      href={post.linkUrl}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="flex items-center gap-2 rounded-[12px] border border-border-subtle bg-canvas px-3 py-2 text-xs text-petrol hover:border-coral truncate"
                    >
                      <Link2 className="h-3.5 w-3.5 shrink-0" />
                      <span className="truncate">{post.linkUrl}</span>
                    </a>
                  )}

                  {post.isQuote && post.originalPostId && (
                    <Link
                      href={`/discussion/${post.originalPostId}`}
                      className="block rounded-[14px] border border-border-subtle bg-canvas p-3.5 space-y-1.5 hover:border-coral transition-colors"
                    >
                      <div className="flex items-center gap-2 text-xs">
                        <div className="h-5 w-5 rounded-full bg-elevated overflow-hidden shrink-0">
                          <SafeImg
                            src={post.originalPostData?.authorImage}
                            alt={post.originalPostData?.authorName || "Alıntı"}
                            className="h-full w-full object-cover"
                          />
                        </div>
                        <span className="font-bold text-ink-primary">
                          {post.originalPostData?.authorName || "Alıntılanan Tartışma"}
                        </span>
                      </div>
                      {post.originalPostData?.content && (
                        <p className="text-xs text-ink-secondary line-clamp-2">
                          {post.originalPostData.content}
                        </p>
                      )}
                    </Link>
                  )}

                  {post.storyId && post.storyTitle && (
                    <Link
                      href={`/story/${post.storyId}`}
                      className="flex items-center gap-3 rounded-[14px] border border-border-subtle bg-canvas p-3 hover:border-coral transition-colors"
                    >
                      <div className="h-12 w-8 rounded-[6px] border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                        <SafeImg
                          src={post.storyCover}
                          alt={post.storyTitle}
                          className="h-full w-full object-cover"
                          fallback={<BookOpen className="h-4 w-4 text-coral" />}
                        />
                      </div>
                      <div className="min-w-0">
                        <div className="folio-mono text-[10px] text-coral">
                          BAĞLANTILI HİKAYE
                        </div>
                        <div className="truncate text-sm font-bold text-ink-primary">
                          {post.storyTitle}
                        </div>
                      </div>
                    </Link>
                  )}

                  <DiscussionPostActions
                    postId={post.id}
                    postTitle={post.title}
                    postAuthorId={post.authorId}
                    postAuthorName={post.authorName}
                    postAuthorImage={post.authorImage}
                    postContent={post.content}
                    postImageUrl={post.imageUrl}
                    category={post.category}
                    initialLikes={post.likes}
                    initialReposts={post.reposts}
                    commentCount={post.commentCount}
                    views={post.views}
                    detailHref={`/discussion/${post.id}`}
                  />
                </article>
                  {(idx + 1) % 5 === 0 && idx < posts.length - 1 && (
                    <AdSenseSlot variant="inline" />
                  )}
                </div>
              ))}
            </div>
          ) : (
            <div className="folio-bento p-12 text-center text-sm text-ink-muted">
              {t("noDiscussionFound", "Bu filtrede henüz tartışma bulunamadı.")}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
