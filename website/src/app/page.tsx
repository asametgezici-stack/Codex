import Link from "next/link";
import {
  ArrowRight,
  BookOpen,
  Compass,
  Eye,
  Heart,
  MessageSquare,
  Sparkles,
} from "lucide-react";
import { AdSenseSlot } from "@/components/AdSenseSlot";
import { SafeImg } from "@/components/SafeImg";
import { SectionHeader } from "@/components/SectionHeader";
import { StoryCard } from "@/components/StoryCard";
import { formatCompactNumber, formatRelativeTr, getStoryHref } from "@/lib/content-parser";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getHomeFeedData } from "@/lib/public-data";

export const revalidate = 120;

const QUICK_GENRES = [
  "Fantastik",
  "Bilim Kurgu",
  "Romantik",
  "Gerilim",
  "Gizem & Polisiye",
  "Tarihi Kurgu",
  "Distopya",
  "Edebi Kurgu",
];

export default async function HomePage() {
  const [{ featured, popular, originals, recent, audioStories, discussions }, { dict }] =
    await Promise.all([getHomeFeedData(), getRequestLocaleAndDict()]);
  const t = createServerTranslator(dict);
  const seeAllLabel = t("seeAll", "Tümünü Gör");

  const heroStory = featured[0] || popular[0] || recent[0] || null;
  const secondaryHighlights = (featured.length > 1 ? featured.slice(1, 5) : recent.slice(0, 4)).slice(0, 4);

  return (
    <div className="mx-auto max-w-[1400px] px-4 py-8 sm:px-6 lg:px-8 space-y-14">
      {/* ─── ASYMMETRIC BENTO HERO ─── */}
      <section className="grid grid-cols-1 gap-5 lg:grid-cols-12">
        {/* Main Featured Story Showcase */}
        <div className="lg:col-span-8 folio-bento p-6 sm:p-8 flex flex-col justify-between">
          {heroStory ? (
            <div className="flex flex-col sm:flex-row gap-6 sm:gap-8 items-start">
              <Link
                href={getStoryHref(heroStory)}
                className="folio-cover-wrap w-44 sm:w-52 aspect-[2/3] shrink-0 mx-auto sm:mx-0 block group"
              >
                <SafeImg
                  src={heroStory.coverUrl}
                  alt={heroStory.title}
                  loading="eager"
                  className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-[1.03]"
                  fallback={
                    <div className="flex h-full w-full items-center justify-center bg-elevated p-4">
                      <BookOpen className="h-10 w-10 text-coral" />
                    </div>
                  }
                />
              </Link>

              <div className="flex-1 space-y-4">
                <div className="flex flex-wrap items-center gap-2">
                  <span className="folio-badge folio-badge-coral">
                    <Sparkles className="h-3 w-3" />
                    {t("editorsChoice", "EDİTÖRÜN SEÇİMİ")}
                  </span>
                  {heroStory.categories[0] && (
                    <Link
                      href={`/explore?category=${encodeURIComponent(heroStory.categories[0])}`}
                      className="folio-badge hover:border-coral transition-colors"
                    >
                      {heroStory.categories[0]}
                    </Link>
                  )}
                  {heroStory.isOriginal && (
                    <span className="folio-badge folio-badge-petrol">ORIGINAL</span>
                  )}
                </div>

                <h1 className="folio-display text-2xl sm:text-4xl font-bold leading-[1.12] text-ink-primary">
                  <Link
                    href={getStoryHref(heroStory)}
                    className="hover:text-coral transition-colors"
                  >
                    {heroStory.title}
                  </Link>
                </h1>

                <div className="flex flex-wrap items-center gap-4 text-sm text-ink-secondary">
                  <span>
                    {t("author", "Yazar")}:{" "}
                    {heroStory.authorId ? (
                      <Link
                        href={`/user/${heroStory.authorId}`}
                        className="font-semibold text-ink-primary hover:text-coral transition-colors"
                      >
                        {heroStory.authorName}
                      </Link>
                    ) : (
                      <strong className="text-ink-primary">{heroStory.authorName}</strong>
                    )}
                  </span>
                  <span className="folio-mono text-xs text-ink-muted inline-flex items-center gap-1">
                    <Eye className="h-3.5 w-3.5" />
                    {formatCompactNumber(heroStory.stats.views)} {t("views", "okunma")}
                  </span>
                  <span className="folio-mono text-xs text-ink-muted inline-flex items-center gap-1">
                    <Heart className="h-3.5 w-3.5 text-coral" />
                    {formatCompactNumber(heroStory.stats.likes)} {t("likes", "beğeni")}
                  </span>
                </div>

                {heroStory.summary && (
                  <p className="text-sm sm:text-[15px] leading-relaxed text-ink-secondary line-clamp-4">
                    {heroStory.summary}
                  </p>
                )}

                <div className="flex flex-wrap items-center gap-3 pt-2">
                  <Link
                    href={getStoryHref(heroStory)}
                    className="folio-btn folio-btn-coral"
                  >
                    <span>{t("startReading", "Okumaya Başla")}</span>
                    <ArrowRight className="h-4 w-4" />
                  </Link>
                  <Link
                    href="/explore"
                    className="folio-btn folio-btn-outline"
                  >
                    <Compass className="h-4 w-4 text-coral" />
                    <span>{t("explore", "Keşfet")}</span>
                  </Link>
                </div>
              </div>
            </div>
          ) : (
            <div className="py-12 text-center space-y-4">
              <span className="folio-badge folio-badge-coral">CODEX WEB</span>
              <h1 className="folio-display text-3xl font-bold">
                {t("webTagline", "Edebiyatın Yeni Nesil Okuma Alanı")}
              </h1>
              <Link href="/explore" className="folio-btn folio-btn-coral">
                {t("explore", "Hikayeleri Keşfet")}
              </Link>
            </div>
          )}

          {/* Bottom Micro-Carousel Strip */}
          {secondaryHighlights.length > 0 && (
            <div className="mt-6 pt-5 border-t border-border-subtle grid grid-cols-2 sm:grid-cols-4 gap-3">
              {secondaryHighlights.map((item) => (
                <Link
                  key={item.id}
                  href={getStoryHref(item)}
                  className="flex items-center gap-2.5 rounded-[12px] border border-border-subtle bg-canvas p-2 hover:border-coral transition-colors group"
                >
                  <div className="h-12 w-8 shrink-0 overflow-hidden rounded-[6px] border border-border-subtle bg-elevated flex items-center justify-center">
                    <SafeImg
                      src={item.coverUrl}
                      alt={item.title}
                      className="h-full w-full object-cover"
                      fallback={<BookOpen className="h-3.5 w-3.5 text-coral" />}
                    />
                  </div>
                  <div className="min-w-0">
                    <div className="truncate text-xs font-bold text-ink-primary group-hover:text-coral transition-colors">
                      {item.title}
                    </div>
                    <div className="truncate text-[11px] text-ink-muted">
                      {item.authorName}
                    </div>
                  </div>
                </Link>
              ))}
            </div>
          )}
        </div>

        {/* Right Side Bento Modules */}
        <div className="lg:col-span-4 flex flex-col gap-5">
          {/* Contrast Dark/Light Community Pulse Module */}
          <div className="rounded-[22px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-6 flex-1 flex flex-col justify-between">
            <div className="space-y-4">
              <div className="flex items-center justify-between">
                <span className="inline-flex items-center gap-1.5 rounded-[6px] bg-[var(--signal-coral)] px-2 py-1 folio-mono text-[10px] font-bold text-white uppercase">
                  {t("tutorialHomeForumTitle", "Forum & Tartışma")}
                </span>
                <Link
                  href="/discussions"
                  className="text-xs font-semibold opacity-80 hover:opacity-100 inline-flex items-center gap-1"
                >
                  <span>{t("discussionsTab", "Forum")}</span>
                  <ArrowRight className="h-3.5 w-3.5" />
                </Link>
              </div>

              <h2 className="folio-display text-lg font-bold">
                {t("tutorialDiscussionTitle", "Son Tartışma Başlıkları")}
              </h2>

              <div className="space-y-2.5">
                {discussions.slice(0, 3).map((post) => (
                  <Link
                    key={post.id}
                    href={`/discussion/${post.id}`}
                    className="block rounded-[12px] border border-white/15 bg-white/5 p-3 hover:border-[var(--signal-coral)] transition-colors"
                  >
                    <p className="text-xs sm:text-sm font-medium line-clamp-2 leading-snug">
                      {post.title || post.content}
                    </p>
                    <div className="mt-1.5 flex items-center justify-between text-[11px] opacity-70 folio-mono">
                      <span className="truncate max-w-[140px]">
                        {post.authorName}
                      </span>
                      <span className="inline-flex items-center gap-1">
                        <MessageSquare className="h-3 w-3" />
                        {post.commentCount}
                      </span>
                    </div>
                  </Link>
                ))}
              </div>
            </div>
          </div>

          {/* Genre Quick Links */}
          <div className="folio-bento p-5 space-y-3">
            <div className="flex items-center justify-between">
              <span className="folio-badge folio-badge-petrol">TÜRLER</span>
              <Link
                href="/explore"
                className="text-xs font-semibold text-ink-secondary hover:text-coral transition-colors"
              >
                Tümü (26+)
              </Link>
            </div>
            <div className="flex flex-wrap gap-1.5">
              {QUICK_GENRES.map((genre) => (
                <Link
                  key={genre}
                  href={`/explore?category=${encodeURIComponent(genre)}`}
                  className="folio-badge hover:border-coral hover:text-coral transition-colors"
                >
                  {genre}
                </Link>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* Popular & Top Ranked */}
      {popular.length > 0 && (
        <section className="space-y-5">
          <SectionHeader
            title={t("popularTrend", "Popüler ve En Çok Okunanlar")}
            subtitle={t("editorsChoiceDesc", "Topluluğun en çok okuduğu ve beğendiği hikayeler.")}
            actionHref="/explore?sort=popular"
            actionLabel={seeAllLabel}
          />
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
            {popular.slice(0, 10).map((story, idx) => (
              <StoryCard key={story.id} story={story} rank={idx + 1} />
            ))}
          </div>
        </section>
      )}

      {/* AdSense Leaderboard Banner 1 */}
      <AdSenseSlot variant="banner" />

      {/* Codex Originals */}
      {originals.length > 0 && (
        <section className="space-y-5">
          <SectionHeader
            title="Codex Originals"
            subtitle="Yazarlarımızın platforma özel seçkin özgün eserleri."
            actionHref="/explore?category=filter%3Aoriginal"
            actionLabel={seeAllLabel}
            accent="petrol"
          />
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
            {originals.slice(0, 10).map((story) => (
              <StoryCard key={story.id} story={story} />
            ))}
          </div>
        </section>
      )}

      {/* Recent Releases */}
      {recent.length > 0 && (
        <section className="space-y-5">
          <SectionHeader
            title={t("freshAuthors", "Yeni Yayınlanan Eserler")}
            actionHref="/explore?sort=newest"
            actionLabel={seeAllLabel}
          />
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6">
            {recent.slice(0, 6).map((story) => (
              <StoryCard key={story.id} story={story} />
            ))}
          </div>
        </section>
      )}

      {/* Audio Stories */}
      {audioStories.length > 0 && (
        <section className="space-y-5">
          <SectionHeader
            title={t("audioStory", "Sesli Hikayeler ve Anlatılar")}
            subtitle={t("audioStoryInfo", "Dinleyerek takip edebileceğin seslendirmeli eserler.")}
            actionHref="/explore?category=filter%3Aaudio"
            actionLabel={seeAllLabel}
            accent="petrol"
          />
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
            {audioStories.slice(0, 5).map((story) => (
              <StoryCard key={story.id} story={story} />
            ))}
          </div>
        </section>
      )}

      {/* AdSense Leaderboard Banner 2 */}
      <AdSenseSlot variant="banner" />

      {/* Community Discussions */}
      {discussions.length > 0 && (
        <section className="space-y-5">
          <SectionHeader
            title={t("discussionTitle", "Topluluk Tartışmaları")}
            subtitle={t("tutorialDiscussionDesc", "Kitap analizleri, yazarlık ipuçları ve okur paylaşımları.")}
            actionHref="/discussions"
            actionLabel={seeAllLabel}
          />
          <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-3">
            {discussions.slice(0, 6).map((post) => (
              <Link
                key={post.id}
                href={`/discussion/${post.id}`}
                className="folio-bento folio-bento-interactive p-5 flex flex-col justify-between gap-4"
              >
                <div className="space-y-2.5">
                  <div className="flex items-center justify-between gap-2">
                    <span className="folio-badge folio-badge-petrol">
                      {post.category || "Genel"}
                    </span>
                    <span className="folio-mono text-[11px] text-ink-muted">
                      {formatRelativeTr(post.timestamp)}
                    </span>
                  </div>
                  {post.title && (
                    <h3 className="folio-display text-base font-bold text-ink-primary line-clamp-2">
                      {post.title}
                    </h3>
                  )}
                  <p className="text-sm leading-relaxed text-ink-secondary line-clamp-3">
                    {post.content}
                  </p>
                </div>

                <div className="flex items-center justify-between border-t border-border-subtle pt-3 text-xs text-ink-muted">
                  <span className="font-semibold text-ink-primary truncate max-w-[160px]">
                    {post.authorName}
                  </span>
                  <div className="flex items-center gap-3 folio-mono">
                    <span className="inline-flex items-center gap-1">
                      <Heart className="h-3.5 w-3.5 text-coral" />
                      {post.likes.length}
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
        </section>
      )}
    </div>
  );
}
