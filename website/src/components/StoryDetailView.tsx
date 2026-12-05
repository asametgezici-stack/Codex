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
  User as UserIcon,
} from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { SafeImg } from "@/components/SafeImg";
import { StoryExtrasPanel } from "@/components/StoryExtrasPanel";
import {
  StoryActionsBar,
  StoryCommentsPanel,
} from "@/components/StoryInteractivePanel";
import {
  estimateReadingMinutes,
  formatCompactNumber,
  formatRelativeTr,
  getStoryHref,
} from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getStoryBundle } from "@/lib/public-data";

export async function buildStoryMetadata(storyId: string): Promise<Metadata> {
  const bundle = await getStoryBundle(storyId);
  if (!bundle) {
    return {
      title: "Hikaye Bulunamadı",
      robots: { index: false, follow: false },
    };
  }

  const { story } = bundle;
  const desc = (
    story.summary || `${story.title} — ${story.authorName} tarafından Codex'te yayınlandı.`
  ).slice(0, 160);
  const url = `${SITE_URL}${getStoryHref(story)}`;

  return {
    title: `${story.title} — ${story.authorName}`,
    description: desc,
    keywords: [story.title, story.authorName, ...story.categories, ...story.tags],
    alternates: { canonical: url },
    robots: story.isPublished
      ? { index: true, follow: true }
      : { index: false, follow: false },
    openGraph: {
      type: "book",
      title: `${story.title} — ${story.authorName}`,
      description: desc,
      url,
      images: story.coverUrl ? [{ url: story.coverUrl, alt: story.title }] : undefined,
    },
    twitter: {
      card: "summary_large_image",
      title: `${story.title} — ${story.authorName}`,
      description: desc,
      images: story.coverUrl ? [story.coverUrl] : undefined,
    },
  };
}

export async function StoryDetailView({ storyId }: { storyId: string }) {
  const [bundle, { dict }] = await Promise.all([
    getStoryBundle(storyId),
    getRequestLocaleAndDict(),
  ]);
  if (!bundle) {
    notFound();
  }
  const t = createServerTranslator(dict);

  const { story, chapters, comments } = bundle;
  const totalWords =
    story.stats.totalWords ||
    chapters.reduce((sum, ch) => sum + (ch.wordCount || 0), 0);
  const firstChapter = chapters[0];
  const canonicalPath = getStoryHref(story);

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "Book",
    name: story.title,
    description: story.summary || `${story.title} - ${story.authorName}`,
    author: {
      "@type": "Person",
      name: story.authorName,
      ...(story.authorId ? { url: `${SITE_URL}/user/${story.authorId}` } : {}),
    },
    genre: story.category || "Literature",
    inLanguage: story.language || "tr",
    image: story.coverUrl || `${SITE_URL}/logo.png`,
    url: `${SITE_URL}${canonicalPath}`,
  };

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
      />

      {/* Breadcrumb */}
      <nav aria-label="Breadcrumb" className="flex items-center gap-2 text-xs text-ink-muted folio-mono">
        <Link href="/" className="hover:text-coral">
          ANA SAYFA
        </Link>
        <span>/</span>
        <Link href="/explore" className="hover:text-coral">
          KEŞFET
        </Link>
        {story.categories[0] && (
          <>
            <span>/</span>
            <Link
              href={`/explore?category=${encodeURIComponent(story.categories[0])}`}
              className="hover:text-coral"
            >
              {story.categories[0].toUpperCase()}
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
                  {t("audioStory", "SESLİ")}
                </span>
              )}
              <span className="folio-badge">
                {story.isCompleted
                  ? t("completed", "TAMAMLANDI")
                  : t("ongoing", "DEVAM EDİYOR")}
              </span>
              {story.isMature && (
                <span className="folio-badge !text-[var(--status-danger)]">+18</span>
              )}
            </div>

            <h1 className="folio-display text-3xl sm:text-4xl lg:text-[42px] font-bold leading-[1.1] text-ink-primary">
              {story.title}
            </h1>

            <div className="flex flex-wrap items-center gap-3">
              {story.authorId ? (
                <Link
                  href={`/user/${story.authorId}`}
                  className="inline-flex items-center gap-2.5 rounded-[12px] border border-border-subtle bg-canvas px-3 py-1.5 hover:border-coral transition-colors"
                >
                  <div className="h-7 w-7 rounded-full bg-elevated overflow-hidden flex items-center justify-center">
                    <SafeImg
                      src={story.authorImage}
                      alt={story.authorName}
                      className="h-full w-full object-cover"
                      fallback={<UserIcon className="h-4 w-4 text-ink-secondary" />}
                    />
                  </div>
                  <span className="text-sm font-semibold text-ink-primary">
                    {story.authorName}
                  </span>
                </Link>
              ) : (
                <span className="text-sm font-semibold text-ink-primary">
                  {story.authorName}
                </span>
              )}

              {story.categories.map((cat) => (
                <Link
                  key={cat}
                  href={`/explore?category=${encodeURIComponent(cat)}`}
                  className="folio-badge hover:border-coral hover:text-coral transition-colors"
                >
                  {cat}
                </Link>
              ))}
            </div>

            {story.summary && (
              <p className="text-sm sm:text-base leading-relaxed text-ink-secondary whitespace-pre-line">
                {story.summary}
              </p>
            )}

            <StoryActionsBar
              storyId={story.id}
              storyTitle={story.title}
              storyHref={canonicalPath}
              firstChapterId={firstChapter?.id}
              initialLikesCount={story.stats.likes}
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
            <Heart className="h-3.5 w-3.5 text-coral" /> {t("likes", "BEĞENİ")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {formatCompactNumber(story.stats.likes)}
          </div>
        </div>
        <div className="folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <BookOpen className="h-3.5 w-3.5 text-petrol" /> {t("chapter", "BÖLÜM")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {chapters.length || story.stats.chapters}
          </div>
        </div>
        <div className="folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <FileText className="h-3.5 w-3.5 text-coral" /> {t("words", "KELİME")}
          </div>
          <div className="folio-display text-2xl font-bold">
            {formatCompactNumber(totalWords)}
          </div>
        </div>
        <div className="col-span-2 sm:col-span-1 folio-bento p-4 text-center space-y-1">
          <div className="folio-mono text-[11px] text-ink-muted inline-flex items-center gap-1 uppercase">
            <Clock className="h-3.5 w-3.5" /> {t("readDuration", "SÜRE")}
          </div>
          <div className="folio-display text-xl font-bold">
            {estimateReadingMinutes(totalWords)}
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
                  {t("chapters", "BÖLÜMLER")}
                </span>
                <h2 className="folio-display text-xl font-bold">
                  {t("chapters", "Bölümler")}
                </h2>
              </div>
              <span className="folio-mono text-xs text-ink-muted uppercase">
                {chapters.length} {t("chapter", "BÖLÜM")}
              </span>
            </div>

            {chapters.length > 0 ? (
              <ol className="divide-y divide-border-subtle">
                {chapters.map((ch, idx) => {
                  const locked =
                    story.isOriginal &&
                    (ch.hasPrivateContent || ch.isPaidLocked || idx >= story.freeChapters);
                  return (
                    <li key={ch.id}>
                      <Link
                        href={`/read/${story.id}/${ch.id}`}
                        className="flex items-center justify-between gap-4 py-3.5 px-2 -mx-2 rounded-[12px] hover:bg-elevated/60 transition-colors group"
                      >
                        <div className="flex items-center gap-3.5 min-w-0">
                          <span className="folio-badge !w-9 justify-center shrink-0 group-hover:border-coral group-hover:text-coral">
                            {String(idx + 1).padStart(2, "0")}
                          </span>
                          <div className="min-w-0">
                            <div className="text-sm sm:text-base font-semibold text-ink-primary truncate group-hover:text-coral transition-colors">
                              {ch.title}
                            </div>
                            <div className="folio-mono text-[11px] text-ink-muted flex flex-wrap items-center gap-2.5">
                              {ch.wordCount > 0 && (
                                <span>
                                  {ch.wordCount} {t("metricWord", "kelime")}
                                </span>
                              )}
                              {ch.publishedDate && (
                                <span>{formatRelativeTr(ch.publishedDate)}</span>
                              )}
                            </div>
                          </div>
                        </div>

                        <div className="flex items-center gap-2 shrink-0">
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
                Bu hikayede henüz yayınlanmış bölüm bulunmuyor.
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
              <span className="folio-badge">ETİKETLER</span>
              <div className="flex flex-wrap gap-1.5">
                {story.tags.map((tag) => (
                  <Link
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

          {story.mainCharacters.length > 0 && (
            <div className="folio-bento p-5 space-y-3">
              <span className="folio-badge folio-badge-petrol">KARAKTERLER</span>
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
            <span className="folio-badge">ESER BİLGİLERİ</span>
            <dl className="divide-y divide-border-subtle text-sm">
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("completed", "Durum")}</dt>
                <dd className="font-semibold">
                  {story.isCompleted
                    ? t("completed", "Tamamlandı")
                    : t("ongoing", "Devam Ediyor")}
                </dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("languageLabel", "Dil")}</dt>
                <dd className="font-semibold uppercase folio-mono">{story.language}</dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("targetAudienceLabel", "Hedef Kitle")}</dt>
                <dd className="font-semibold">{story.targetAudience}</dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">{t("copyrightLabel", "Telif")}</dt>
                <dd className="font-semibold text-right">{story.copyright}</dd>
              </div>
              <div className="flex justify-between py-2.5">
                <dt className="text-ink-muted">Yayın Tarihi</dt>
                <dd className="font-semibold">
                  {formatRelativeTr(story.publishedDate || story.createdAt) || "—"}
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
