import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import {
  BookOpen,
  Clock,
  Eye,
  FileText,
  Headphones,
  Heart,
  Lock,
  Mic,
  User as UserIcon,
  Users,
} from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { SafeImg } from "@/components/SafeImg";
import { UserBadges } from "@/components/UserBadges";
import { StoryExtrasPanel } from "@/components/StoryExtrasPanel";
import {
  StoryWorldBadgeTrigger,
  StoryWorldLauncher,
} from "@/components/StoryWorldLauncher";
import {
  StoryActionsBar,
  StoryCommentsPanel,
} from "@/components/StoryInteractivePanel";
import { getStoryAuthorsRoster, hexToRgba } from "@/lib/co-author";
import {
  estimateReadingMinutes,
  formatCompactNumber,
  formatRelativeTr,
  getStoryHref,
} from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import {
  getAuthorNameDisplay,
  getChapterTitleDisplay,
  getStoryTitleDisplay,
  getTranslatedCategory,
  getTranslatedCopyright,
} from "@/lib/i18n/helpers";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getStoryBundle } from "@/lib/public-data";
import {
  buildBreadcrumbJsonLd,
  buildHreflangAlternates,
  buildOpenGraph,
  buildTwitterCard,
  safeJsonLd,
} from "@/lib/seo";

export async function buildStoryMetadata(storyId: string): Promise<Metadata> {
  const [bundle, { locale, dict }] = await Promise.all([
    getStoryBundle(storyId),
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);
  if (!bundle) {
    return {
      title: t("webStoryNotFound", "Story Not Found"),
      robots: { index: false, follow: false },
    };
  }

  const { story } = bundle;
  const sTitle = getStoryTitleDisplay(story.title, t);
  const aName = getAuthorNameDisplay(story.authorName, t);
  const desc = (
    story.summary ||
    t("webStoryPublishedMeta", "{title} — published on Codex by {author}.", {
      title: sTitle,
      author: aName,
    })
  ).slice(0, 160);
  const canonicalPath = getStoryHref(story);
  const url = `${SITE_URL}${canonicalPath}`;
  const fullTitle = `${sTitle} — ${aName}`;

  return {
    title: fullTitle,
    description: desc,
    keywords: [sTitle, aName, ...story.categories, ...story.tags],
    alternates: buildHreflangAlternates(canonicalPath, true),
    robots:
      story.isPublished && !story.isMature
        ? { index: true, follow: true }
        : { index: false, follow: false },
    openGraph: buildOpenGraph({
      type: "book",
      title: fullTitle,
      description: desc,
      url,
      image: story.coverUrl,
      imageAlt: sTitle,
      locale,
    }),
    twitter: buildTwitterCard({
      title: fullTitle,
      description: desc,
      image: story.coverUrl,
    }),
  };
}

export async function StoryDetailView({ storyId }: { storyId: string }) {
  const [bundle, { dict, locale }] = await Promise.all([
    getStoryBundle(storyId),
    getRequestLocaleAndDict(),
  ]);
  if (!bundle) {
    notFound();
  }
  const t = createServerTranslator(dict);

  const { story, chapters, comments } = bundle;
  const displayTitle = getStoryTitleDisplay(story.title, t);
  const displayAuthor = getAuthorNameDisplay(story.authorName, t);
  const totalWords =
    story.stats.totalWords ||
    chapters.reduce((sum, ch) => sum + (ch.wordCount || 0), 0);
  const firstChapter =
    (story.storyFormat === "interactive"
      ? chapters.find((ch) => ch.isRoot)
      : undefined) || chapters[0];
  const canonicalPath = getStoryHref(story);

  const storyUrl = `${SITE_URL}${canonicalPath}`;
  const bookJsonLd = {
    "@context": "https://schema.org",
    "@type": "Book",
    "@id": `${storyUrl}#book`,
    name: displayTitle,
    description: story.summary || `${displayTitle} - ${displayAuthor}`,
    bookFormat: "https://schema.org/EBook",
    isAccessibleForFree: !(story.isOriginal && story.isPaid !== false),
    author: {
      "@type": "Person",
      name: displayAuthor,
      ...(story.authorId ? { url: `${SITE_URL}/user/${story.authorId}` } : {}),
    },
    publisher: {
      "@type": "Organization",
      "@id": `${SITE_URL}/#organization`,
      name: "Codex",
    },
    genre: story.categories.length > 0 ? story.categories : [story.category || "Literature"],
    ...(story.tags.length > 0 ? { keywords: story.tags.join(", ") } : {}),
    inLanguage: story.language || "tr",
    ...(story.publishedDate ? { datePublished: story.publishedDate } : {}),
    ...(totalWords > 0 ? { wordCount: totalWords } : {}),
    ...(chapters.length > 0 ? { numberOfPages: chapters.length } : {}),
    image: story.coverUrl || `${SITE_URL}/opengraph-image`,
    url: storyUrl,
    interactionStatistic: [
      {
        "@type": "InteractionCounter",
        interactionType: "https://schema.org/ReadAction",
        userInteractionCount: story.stats.views || 0,
      },
      {
        "@type": "InteractionCounter",
        interactionType: "https://schema.org/LikeAction",
        userInteractionCount: story.stats.likes || 0,
      },
      {
        "@type": "InteractionCounter",
        interactionType: "https://schema.org/CommentAction",
        userInteractionCount: story.stats.comments || comments.length,
      },
    ],
  };

  const breadcrumbJsonLd = buildBreadcrumbJsonLd([
    { name: t("home", "Home"), url: "/" },
    { name: t("explore", "Explore"), url: "/explore" },
    ...(story.categories[0]
      ? [
          {
            name: getTranslatedCategory(story.categories[0], t),
            url: `/explore?category=${encodeURIComponent(story.categories[0])}`,
          },
        ]
      : []),
    { name: displayTitle, url: canonicalPath },
  ]);

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: safeJsonLd([bookJsonLd, breadcrumbJsonLd]),
        }}
      />

      {/* Breadcrumb */}
      <nav aria-label="Breadcrumb" className="flex items-center gap-2 text-xs text-ink-muted folio-mono uppercase">
        <Link prefetch={false} href="/" className="hover:text-coral">
          {t("home", "Home")}
        </Link>
        <span>/</span>
        <Link prefetch={false} href="/explore" className="hover:text-coral">
          {t("explore", "Explore")}
        </Link>
        {story.categories[0] && (
          <>
            <span>/</span>
            <Link
              prefetch={false}
              href={`/explore?category=${encodeURIComponent(story.categories[0])}`}
              className="hover:text-coral"
            >
              {getTranslatedCategory(story.categories[0], t)}
            </Link>
          </>
        )}
      </nav>

      {/* Hero Bento Card */}
      <section className="folio-bento p-6 sm:p-8">
        <div className="flex flex-col md:flex-row gap-8 items-start">
          {/* Book Cover */}
          <div className="folio-cover-wrap w-48 sm:w-56 aspect-[2/3] shrink-0 mx-auto md:mx-0">
            <SafeImg
              src={story.coverUrl}
              alt={story.title}
              loading="eager"
              className="h-full w-full object-cover"
              fallback={
                <div className="flex h-full w-full items-center justify-center bg-elevated">
                  <BookOpen className="h-12 w-12 text-coral" />
                </div>
              }
            />
          </div>

          {/* Info & CTAs */}
          <div className="flex-1 space-y-5 min-w-0">
            <div className="flex flex-wrap items-center gap-2">
              {story.isOriginal && (
                <span className="folio-badge folio-badge-coral">CODEX ORIGINAL</span>
              )}
              {story.hasAudio && (
                <span className="folio-badge folio-badge-petrol">
                  <Headphones className="h-3 w-3" />
                  {t("audioStory", "Audio Story")}
                </span>
              )}
              {(story.isDuet || (story.coAuthorIds && story.coAuthorIds.length > 0)) && (
                <span className="folio-badge !bg-[#2563EB] !text-white !border-transparent">
                  <Users className="h-3 w-3" />
                  {t("coAuthorBadgeUpper", "CO-AUTHORED")}
                </span>
              )}
              <span className="folio-badge">
                {story.isCompleted
                  ? t("completed", "TAMAMLANDI")
                  : t("ongoing", "Ongoing")}
              </span>
              {story.isMature && (
                <span className="folio-badge !text-[var(--status-danger)]">+18</span>
              )}
              <StoryWorldBadgeTrigger />
            </div>

            <h1 className="folio-display text-3xl sm:text-4xl lg:text-[42px] font-bold leading-[1.1] text-ink-primary">
              {displayTitle}
            </h1>

            {(() => {
              const authorsRoster = getStoryAuthorsRoster(story);
              const isMultiAuthor = authorsRoster.length > 1;
              return (
                <div className="flex flex-wrap items-center gap-2.5">
                  {story.authorId ? (
                    <Link
                      prefetch={false}
                      href={`/user/${story.authorId}`}
                      style={
                        isMultiAuthor
                          ? {
                              borderColor: hexToRgba(authorsRoster[0].color, 0.45),
                              backgroundColor: hexToRgba(authorsRoster[0].color, 0.08),
                            }
                          : undefined
                      }
                      className="inline-flex items-center gap-2.5 rounded-[12px] border border-border-subtle bg-canvas px-3 py-1.5 hover:border-coral transition-colors"
                    >
                      <div className="h-7 w-7 rounded-full bg-elevated overflow-hidden flex items-center justify-center">
                        <SafeImg
                          src={story.authorImage}
                          alt={displayAuthor}
                          className="h-full w-full object-cover"
                          fallback={<UserIcon className="h-4 w-4 text-ink-secondary" />}
                        />
                      </div>
                      {isMultiAuthor && (
                        <span
                          className="h-2.5 w-2.5 rounded-full shrink-0"
                          style={{ backgroundColor: authorsRoster[0].color }}
                        />
                      )}
                      <span className="text-sm font-semibold text-ink-primary">
                        {displayAuthor}
                      </span>
                      <UserBadges
                        isVerified={story.authorIsVerified}
                        isFounder={story.authorIsFounder}
                        isFoundingAuthor={story.authorIsFoundingAuthor}
                        foundingAuthorNumber={story.authorFoundingNumber}
                        joinIndex={story.authorJoinIndex}
                        isPremium={story.authorIsPremium}
                        size="xs"
                        t={t}
                      />
                    </Link>
                  ) : (
                    <span className="text-sm font-semibold text-ink-primary">
                      {displayAuthor}
                    </span>
                  )}

                  {authorsRoster.slice(1).map((co) => (
                    <Link
                      prefetch={false}
                      key={co.uid}
                      href={`/user/${co.uid}`}
                      style={{
                        borderColor: hexToRgba(co.color, 0.45),
                        backgroundColor: hexToRgba(co.color, 0.1),
                      }}
                      className="inline-flex items-center gap-2 rounded-[12px] border px-3 py-1.5 hover:opacity-85 transition-opacity"
                    >
                      <span
                        className="h-2.5 w-2.5 rounded-full shrink-0"
                        style={{ backgroundColor: co.color }}
                      />
                      <span className="text-sm font-semibold text-ink-primary">
                        {co.name}
                      </span>
                      <span
                        className="folio-mono text-[9.5px] font-bold uppercase"
                        style={{ color: co.color }}
                      >
                        {t("coAuthorShortTag", "CO")}
                      </span>
                    </Link>
                  ))}

                  {story.categories.map((cat) => (
                    <Link
                      prefetch={false}
                      key={cat}
                      href={`/explore?category=${encodeURIComponent(cat)}`}
                      className="folio-badge hover:border-coral hover:text-coral transition-colors"
                    >
                      {getTranslatedCategory(cat, t)}
                    </Link>
                  ))}
                </div>
              );
            })()}

            {story.summary && (
              <p className="text-sm sm:text-base leading-relaxed text-ink-secondary whitespace-pre-line">
                {story.summary}
              </p>
            )}

            <StoryActionsBar
              storyId={story.id}
              storyTitle={story.title}
              storyCover={story.coverUrl}
              authorName={story.authorName}
              totalChapters={Math.max(1, chapters.length || story.stats.chapters || 1)}
              storyFormat={story.storyFormat}
              storyHref={canonicalPath}
              firstChapterId={firstChapter?.id}
              initialLikesCount={story.stats.likes}
              isOriginal={story.isOriginal}
              buyAllDiscount={story.buyAllDiscount ?? 20}
              initialRating={story.stats.rating ?? 5.0}
              initialRatingCount={story.stats.ratingCount ?? 0}
            />
          </div>
        </div>
      </section>

      {/* Bento Stats Strip */}
      <section className="grid grid-cols-2 sm:grid-cols-5 gap-3">
        <div className="folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <Eye className="h-3.5 w-3.5 text-petrol" /> {t("views", "OKUNMA")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {formatCompactNumber(story.stats.views)}
          </div>
        </div>
        <div className="folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <Heart className="h-3.5 w-3.5 text-coral" /> {t("likes", "Likes")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {formatCompactNumber(story.stats.likes)}
          </div>
        </div>
        <div className="folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <BookOpen className="h-3.5 w-3.5 text-petrol" /> {t("chapter", "Chapter")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {chapters.length || story.stats.chapters}
          </div>
        </div>
        <div className="folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <FileText className="h-3.5 w-3.5 text-coral" /> {t("words", "WORDS")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {formatCompactNumber(totalWords)}
          </div>
        </div>
        <div className="col-span-2 sm:col-span-1 folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <Clock className="h-3.5 w-3.5" /> {t("readDuration", "READ DURATION")}
          </div>
          <div className="folio-display text-xl font-bold">
            {estimateReadingMinutes(totalWords, t)}
          </div>
        </div>
      </section>

      {/* Main Two-Column Content */}
      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12">
        {/* Left: Chapter Index & Comments */}
        <div className="lg:col-span-8 space-y-6">
          <section className="folio-bento p-6 space-y-4">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <span className="folio-badge folio-badge-coral">
                  {t("chapters", "Chapters")}
                </span>
                <h2 className="folio-display text-xl font-bold">
                  {t("chapters", "Chapters")}
                </h2>
              </div>
              <span className="folio-mono text-xs text-ink-muted uppercase">
                {chapters.length} {t("chapter", "Chapter")}
              </span>
            </div>

            {chapters.length > 0 ? (
              <ol className="divide-y divide-border-subtle">
                {chapters.map((ch, idx) => {
                  const storyIsPaid = (story as { isPaid?: boolean }).isPaid !== false;
                  const locked =
                    story.isOriginal &&
                    storyIsPaid &&
                    (ch.hasPrivateContent || ch.isPaidLocked || idx >= story.freeChapters);
                  return (
                    <li key={ch.id}>
                      <Link
                        prefetch={false}
                        href={`/read/${story.id}/${ch.id}`}
                        className="flex items-center justify-between gap-4 py-3.5 px-2 -mx-2 rounded-[12px] hover:bg-elevated/60 transition-colors group"
                      >
                        <div className="flex items-center gap-3.5 min-w-0">
                          <span className="folio-badge !w-9 justify-center shrink-0 group-hover:border-coral group-hover:text-coral">
                            {String(idx + 1).padStart(2, "0")}
                          </span>
                          <div className="min-w-0">
                            <div className="text-sm sm:text-base font-semibold text-ink-primary truncate group-hover:text-coral transition-colors">
                              {getChapterTitleDisplay(ch.title, idx, t)}
                            </div>
                            <div className="folio-mono text-[11px] text-ink-muted flex flex-wrap items-center gap-2.5">
                              {ch.wordCount > 0 && (
                                <span>
                                  {ch.wordCount} {t("metricWord", "words")}
                                </span>
                              )}
                              {ch.publishedDate && (
                                <span>{formatRelativeTr(ch.publishedDate, t, locale)}</span>
                              )}
                            </div>
                          </div>
                        </div>

                        <div className="flex items-center gap-2 shrink-0">
                          {ch.authorNoteAudioUrl && (
                            <span
                              className="folio-badge !border-coral/35 !bg-[var(--signal-coral)]/10 !text-[var(--signal-coral)] !text-[9px]"
                              title={t("webAuthorVoiceNoteTitle", "Author's Voice Note")}
                            >
                              <Mic className="h-3 w-3" />
                              {t("webAuthorVoiceNoteTitle", "Author's Voice Note")}
                            </span>
                          )}
                          {ch.isPremiumOnly && (
                            <span className="folio-badge folio-badge-petrol !text-[9px]">
                              PRO
                            </span>
                          )}
                          {locked ? (
                            <span className="folio-badge folio-badge-coral">
                              <Lock className="h-3 w-3" />
                              {story.chapterPrice} COIN
                            </span>
                          ) : (
                            <span className="text-xs font-semibold text-ink-secondary group-hover:text-coral">
                              {t("readNow", "Oku")} →
                            </span>
                          )}
                        </div>
                      </Link>
                    </li>
                  );
                })}
              </ol>
            ) : (
              <div className="folio-bento-elevated p-8 text-center text-sm text-ink-muted">
                {t("webNoPublishedChapters", "No published chapters in this story yet.")}
              </div>
            )}
          </section>

          <StoryExtrasPanel
            storyId={story.id}
            storyTitle={story.title}
            authorId={story.authorId}
            authorName={story.authorName}
            storySummary={story.summary}
          />

          <AdSenseSlot variant="inline" />

          <StoryCommentsPanel
            storyId={story.id}
            authorId={story.authorId}
            initialComments={comments}
          />
        </div>

        {/* Right: Tags, Characters & Metadata */}
        <aside className="lg:col-span-4 space-y-6">
          {story.tags.length > 0 && (
            <div className="folio-bento p-5 space-y-3">
              <span className="folio-badge uppercase">
                {t("webTagsUpper", "TAGS")}
              </span>
              <div className="flex flex-wrap gap-1.5">
                {story.tags.map((tag) => (
                  <Link
                    prefetch={false}
                    key={tag}
                    href={`/explore?q=${encodeURIComponent(tag)}`}
                    className="folio-badge hover:border-coral hover:text-coral transition-colors"
                  >
                    #{tag}
                  </Link>
                ))}
              </div>
            </div>
          )}

          <StoryWorldLauncher
            storyId={story.id}
            storyTitle={story.title}
            authorId={story.authorId}
            coAuthorIds={story.coAuthorIds ?? []}
            mainCharacters={story.mainCharacters}
            initialWorldMapUrl={story.worldMapUrl || ""}
          />

          {story.mainCharacters.length > 0 && (
            <div className="folio-bento p-5 space-y-3">
              <span className="folio-badge folio-badge-petrol uppercase">
                {t("webCharactersUpper", "CHARACTERS")}
              </span>
              <div className="flex flex-wrap gap-1.5">
                {story.mainCharacters.map((char) => (
                  <span key={char} className="folio-badge">
                    {char}
                  </span>
                ))}
              </div>
            </div>
          )}

          <div className="folio-bento p-5 space-y-3">
            <span className="folio-badge uppercase">
              {t("webStoryInfoUpper", "STORY INFO")}
            </span>
            <dl className="divide-y divide-border-subtle text-sm">
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("webStatusLabel", "Status")}</dt>
                <dd className="font-semibold">
                  {story.isCompleted
                    ? t("completed", "Completed")
                    : t("ongoing", "Ongoing")}
                </dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("languageLabel", "Language")}</dt>
                <dd className="font-semibold uppercase folio-mono">{story.language}</dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("targetAudienceLabel", "Target Audience")}</dt>
                <dd className="font-semibold">
                  {getTranslatedCategory(story.targetAudience, t)}
                </dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("copyrightLabel", "Copyright")}</dt>
                <dd className="font-semibold text-right">
                  {getTranslatedCopyright(story.copyright, t)}
                </dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("webPublishedDate", "Published Date")}</dt>
                <dd className="font-semibold">
                  {formatRelativeTr(story.publishedDate || story.createdAt, t, locale) || "—"}
                </dd>
              </div>
            </dl>
          </div>

          <AdSenseSlot variant="sidebar" />
        </aside>
      </div>
    </div>
  );
}
