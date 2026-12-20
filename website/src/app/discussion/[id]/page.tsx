import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, BookOpen, Eye, Link2, User as UserIcon } from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { DiscussionDetailClient } from "@/components/DiscussionDetailClient";
import { SafeImg } from "@/components/SafeImg";
import { formatRelativeTr } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getDiscussionBundle } from "@/lib/public-data";
import {
  buildBreadcrumbJsonLd,
  buildOpenGraph,
  buildTwitterCard,
  safeJsonLd,
} from "@/lib/seo";

export const revalidate = 600;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const [{ id }, { locale, dict }] = await Promise.all([
    params,
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);
  const bundle = await getDiscussionBundle(id);
  if (!bundle) {
    return {
      title: t("webDiscussionNotFound", "Discussion Not Found"),
      robots: { index: false, follow: false },
    };
  }

  const { discussion } = bundle;
  const heading =
    discussion.title || discussion.content.slice(0, 70) || t("webCodexDiscussion", "Codex Discussion");
  const desc = discussion.content.slice(0, 160);
  const canonical = `${SITE_URL}/discussion/${discussion.id}`;

  return {
    title: `${heading} — ${t("tartisma", "Discussion")}`,
    description: desc,
    alternates: { canonical },
    openGraph: buildOpenGraph({
      type: "article",
      title: heading,
      description: desc,
      url: canonical,
      image: discussion.imageUrl,
      imageAlt: heading,
      locale,
    }),
    twitter: buildTwitterCard({
      title: heading,
      description: desc,
      image: discussion.imageUrl,
    }),
  };
}

export default async function DiscussionDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const [{ id }, { dict, locale }] = await Promise.all([params, getRequestLocaleAndDict()]);
  const t = createServerTranslator(dict);
  const bundle = await getDiscussionBundle(id);
  if (!bundle) {
    notFound();
  }

  const { discussion, comments } = bundle;
  const titleText =
    discussion.title || `${discussion.authorName} — ${t("tartisma", "Discussion")}`;

  const postingJsonLd = {
    "@context": "https://schema.org",
    "@type": "DiscussionForumPosting",
    headline: titleText,
    text: discussion.content,
    ...(discussion.category ? { articleSection: discussion.category } : {}),
    ...(discussion.imageUrl ? { image: discussion.imageUrl } : {}),
    commentCount: comments.length,
    author: {
      "@type": "Person",
      name: discussion.authorName,
      ...(discussion.authorId
        ? { url: `${SITE_URL}/user/${discussion.authorId}` }
        : {}),
    },
    publisher: {
      "@type": "Organization",
      "@id": `${SITE_URL}/#organization`,
      name: "Codex",
    },
    datePublished: discussion.timestamp || undefined,
    url: `${SITE_URL}/discussion/${discussion.id}`,
  };

  const breadcrumbJsonLd = buildBreadcrumbJsonLd([
    { name: t("home", "Home"), url: "/" },
    { name: t("discussions", "Discussions"), url: "/discussions" },
    { name: titleText, url: `/discussion/${discussion.id}` },
  ]);

  return (
    <div className="mx-auto max-w-[920px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: safeJsonLd([postingJsonLd, breadcrumbJsonLd]),
        }}
      />

      <div className="flex items-center justify-between">
        <Link
          prefetch={false}
          href="/discussions"
          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
        >
          <ArrowLeft className="h-3.5 w-3.5" />
          <span>{t("webBackToAllDiscussions", "Back to All Discussions")}</span>
        </Link>
        <span className="folio-badge folio-badge-petrol">
          {getTranslatedCategory(discussion.category || "Genel", t)}
        </span>
      </div>

      <article className="folio-bento p-6 sm:p-8 space-y-5">
        <div className="flex items-center justify-between gap-4">
          <div className="flex items-center gap-3">
            {discussion.authorId ? (
              <Link
                prefetch={false}
                href={`/user/${discussion.authorId}`}
                className="h-11 w-11 rounded-full border border-border-subtle bg-elevated overflow-hidden flex items-center justify-center"
              >
                <SafeImg
                  src={discussion.authorImage}
                  alt={discussion.authorName}
                  className="h-full w-full object-cover"
                  fallback={<UserIcon className="h-5 w-5 text-ink-secondary" />}
                />
              </Link>
            ) : (
              <div className="h-11 w-11 rounded-full border border-border-subtle bg-elevated flex items-center justify-center">
                <UserIcon className="h-5 w-5 text-ink-secondary" />
              </div>
            )}
            <div>
              {discussion.authorId ? (
                <Link
                  prefetch={false}
                  href={`/user/${discussion.authorId}`}
                  className="text-base font-bold text-ink-primary hover:text-coral"
                >
                  {discussion.authorName}
                </Link>
              ) : (
                <span className="text-base font-bold">{discussion.authorName}</span>
              )}
              <div className="folio-mono text-xs text-ink-muted flex items-center gap-2">
                {discussion.authorUsername && <span>{discussion.authorUsername}</span>}
                <span>·</span>
                <span>{formatRelativeTr(discussion.timestamp, t, locale)}</span>
              </div>
            </div>
          </div>

          <span className="folio-mono text-xs text-ink-muted inline-flex items-center gap-1">
            <Eye className="h-3.5 w-3.5" />
            {discussion.views} {t("views", "views")}
          </span>
        </div>

        {discussion.title && (
          <h1 className="folio-display text-2xl sm:text-3xl font-bold leading-snug text-ink-primary">
            {discussion.title}
          </h1>
        )}

        <p className="text-base leading-relaxed text-ink-primary whitespace-pre-line">
          {discussion.content}
        </p>

        {discussion.imageUrl && (
          <div className="overflow-hidden rounded-[16px] border border-border-subtle">
            <SafeImg
              src={discussion.imageUrl}
              alt={titleText}
              className="w-full max-h-[520px] object-cover"
            />
          </div>
        )}

        {discussion.linkUrl && (
          <a
            href={discussion.linkUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="flex items-center gap-2 rounded-[12px] border border-border-subtle bg-canvas px-4 py-2.5 text-xs font-semibold text-petrol hover:border-coral truncate"
          >
            <Link2 className="h-4 w-4 shrink-0" />
            <span className="truncate">{discussion.linkUrl}</span>
          </a>
        )}

        {discussion.isQuote && discussion.originalPostId && (
          <Link
            prefetch={false}
            href={`/discussion/${discussion.originalPostId}`}
            className="block rounded-[14px] border border-border-subtle bg-canvas p-4 space-y-2 hover:border-coral transition-colors"
          >
            <div className="flex items-center gap-2 text-xs">
              <div className="h-6 w-6 rounded-full bg-elevated overflow-hidden shrink-0">
                <SafeImg
                  src={discussion.originalPostData?.authorImage}
                  alt={discussion.originalPostData?.authorName || t("quote", "Quote")}
                  className="h-full w-full object-cover"
                />
              </div>
              <span className="font-bold">
                {discussion.originalPostData?.authorName ||
                  t("webQuotedDiscussion", "Quoted Discussion")}
              </span>
            </div>
            {discussion.originalPostData?.content && (
              <p className="text-sm text-ink-secondary line-clamp-4">
                {discussion.originalPostData.content}
              </p>
            )}
          </Link>
        )}

        {discussion.storyId && discussion.storyTitle && (
          <Link
            prefetch={false}
            href={`/story/${discussion.storyId}`}
            className="flex items-center gap-4 rounded-[14px] border border-border-subtle bg-canvas p-4 hover:border-coral transition-colors"
          >
            <div className="h-16 w-11 rounded-[8px] border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
              <SafeImg
                src={discussion.storyCover}
                alt={discussion.storyTitle}
                className="h-full w-full object-cover"
                fallback={<BookOpen className="h-5 w-5 text-coral" />}
              />
            </div>
            <div>
              <span className="folio-badge folio-badge-coral !text-[10px]">
                {t("webLinkedStoryUpper", "LINKED STORY")}
              </span>
              <div className="mt-1 folio-display text-base font-bold">
                {discussion.storyTitle}
              </div>
            </div>
          </Link>
        )}
      </article>

      <AdSenseSlot variant="banner" />

      <DiscussionDetailClient
        postId={discussion.id}
        postTitle={titleText}
        postAuthorId={discussion.authorId}
        postAuthorName={discussion.authorName}
        postAuthorImage={discussion.authorImage}
        postContent={discussion.content}
        postImageUrl={discussion.imageUrl}
        category={discussion.category}
        initialLikes={discussion.likes}
        initialReposts={discussion.reposts}
        views={discussion.views}
        initialComments={comments}
      />
    </div>
  );
}
