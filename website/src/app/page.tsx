import Link from "next/link";
import { ArrowRight, BookOpen } from "lucide-react";
import { SectionHeader } from "@/components/SectionHeader";
import { StoryCard } from "@/components/StoryCard";
import {
  AdminBannerAdSlot,
  CommunityActivityTicker,
  ContinueReadingClient,
  DailyQuoteInteractive,
  HeroCarouselSlider,
  HomeGenreChipsBar,
  ReadingStreakClient,
} from "@/components/home/HomeClientBlocks";
import { HomeExploreGrid } from "@/components/home/HomeExploreGrid";
import {
  BookOfTheWeekSpotlight,
  CodysReelsStrip,
  CompactFreshAuthorsList,
  EditorialSynopsisShelf,
  FeaturedPlaylistsShelf,
  FolioDispatchGrid,
  HorizontalStoryShelf,
  InteractiveSpotlightSection,
  MoodDiscoverySection,
  NumberedRankingShelf,
  StaggeredDuoShowcase,
  WritersOfTheDaySection,
} from "@/components/home/HomeSections";
import { ALL_CATEGORIES } from "@/lib/types";
import { getExtendedHomeFeed } from "@/lib/home-feed";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import {
  createServerTranslator,
  getRequestLocaleAndDict,
} from "@/lib/i18n/server";

export const revalidate = 600;

export default async function HomePage() {
  const { dict, locale } = await getRequestLocaleAndDict();
  const feed = await getExtendedHomeFeed(locale);
  const t = createServerTranslator(dict);
  const seeAllLabel = t("seeAll", "See All");

  const isSecVisible = (key: string) => feed.homeSections[key] !== false;
  const visibleCategories = ALL_CATEGORIES.filter((c) => c !== "Yetişkin");
  const topCatalogCategories = [
    ...feed.categoryShelves.map((s) => s.category),
    ...visibleCategories.filter(
      (c) =>
        (feed.categoryCounts[c] || 0) > 0 &&
        !feed.categoryShelves.some((s) => s.category === c)
    ),
  ].slice(0, 8);

  return (
    <div className="mx-auto max-w-[1400px] px-4 py-6 sm:px-6 lg:px-8 space-y-10 sm:space-y-12">
      {/* 1. Above-the-Fold Cinematic Layered Hero Stage + Live Community Pulse */}
      {isSecVisible("hero_slider") && (
        <HeroCarouselSlider
          featured={feed.featured}
          discussions={feed.discussions}
          teasers={feed.teasers}
        />
      )}

      {/* 2. Quick Genre Navigation + Live Activity Ticker */}
      <div className="space-y-3">
        {isSecVisible("genre_chips") && <HomeGenreChipsBar />}
        <CommunityActivityTicker
          teasers={feed.teasers}
          discussions={feed.discussions}
        />
      </div>

      {/* 3. Continue Reading Client Shelf (Signed-in Users) */}
      {isSecVisible("continue_reading") && <ContinueReadingClient />}

      {/* 4. Dark Cinematic Top 10 Stage */}
      {isSecVisible("numbered_ranking") && (
        <NumberedRankingShelf
          title={t("popularTrend", "POPULAR & TRENDING")}
          stories={feed.popular}
          actionHref="/explore?sort=popular"
          t={t}
        />
      )}

      {/* 5. Discover by Mood — 6 Atmospheric Visual Gradient Cards */}
      <MoodDiscoverySection t={t} />

      {/* 6. Freshly Updated / Newly Published Horizontal Shelf */}
      <HorizontalStoryShelf
        title={t("homeFreshlyUpdated", "Freshly Updated")}
        subtitle={t("homeFreshlyUpdatedSub", "New chapters just dropped")}
        stories={feed.latest}
        actionHref="/explore?sort=newest"
        accent="petrol"
        t={t}
      />

      {/* Banner Ad 1 — Between Freshly Updated & Book of the Week */}
      {isSecVisible("banner_ad_1") && <AdminBannerAdSlot key="home-banner-ad-1" />}

      {/* 7. Book of the Week — Full-Width Editorial Magazine Spotlight */}
      <BookOfTheWeekSpotlight story={feed.bookOfTheWeek} t={t} />

      {/* 8. Writers of the Day */}
      {isSecVisible("writers_of_the_day") && (
        <WritersOfTheDaySection writers={feed.writers} t={t} />
      )}

      {/* 9. Codex Picks (Editorial Synopsis Dossier Shelf) */}
      {isSecVisible("codex_picks") && (
        <EditorialSynopsisShelf
          title={t("codexPicks", "CODEX PICKS")}
          stories={
            feed.trendingNow.length > 0 ? feed.trendingNow : feed.featured
          }
          actionHref="/explore?sort=popular"
          accent="coral"
          t={t}
        />
      )}

      {/* 10. Live Cody's 9:16 Visual Quote Mini-Reels Strip */}
      {isSecVisible("cody_button") && (
        <CodysReelsStrip teasers={feed.teasers} t={t} />
      )}

      {/* 11. Audio Stories Studio — Dark Petrol Contrast Band */}
      {isSecVisible("interactive_duet") && feed.audioStories.length > 0 && (
        <HorizontalStoryShelf
          title={t("homeAudioStudioTitle", "Audio Stories Studio")}
          subtitle={t(
            "homeAudioStudioSub",
            "Put on your headphones and listen"
          )}
          stories={feed.audioStories}
          actionHref="/explore?category=filter%3Aaudio"
          variant="petrol"
          t={t}
        />
      )}

      {/* 12. Choose Your Path — Interactive Stories Shelf (or Format Spotlight fallback) */}
      {isSecVisible("interactive_duet") &&
        (feed.interactiveStories.length > 0 ? (
          <HorizontalStoryShelf
            title={t("homeInteractiveShelfTitle", "Choose Your Path")}
            subtitle={t(
              "homeInteractiveShelfSub",
              "Interactive branching stories where every choice counts"
            )}
            stories={feed.interactiveStories}
            actionHref="/explore?format=interactive"
            accent="coral"
            t={t}
          />
        ) : (
          <InteractiveSpotlightSection
            interactiveStories={feed.interactiveStories}
            audioStories={feed.audioStories}
            t={t}
          />
        ))}

      {/* 13. Quote of the Day & Banner Ad 2 */}
      {isSecVisible("daily_quote") && feed.dailyQuote && (
        <DailyQuoteInteractive quote={feed.dailyQuote} />
      )}
      {isSecVisible("banner_ad_2") && <AdminBannerAdSlot key="home-banner-ad-2" />}

      {/* 14. Featured Curated Playlists */}
      {feed.showEditorPicks && isSecVisible("featured_playlists") && (
        <FeaturedPlaylistsShelf playlists={feed.playlists} t={t} />
      )}

      {/* 15. Stories of the Day (Editorial Synopsis Dossier Shelf) */}
      {isSecVisible("stories_of_the_day") && (
        <EditorialSynopsisShelf
          title={t("storiesOfTheDay", "STORIES OF THE DAY")}
          stories={feed.liked.length > 0 ? feed.liked : feed.latest}
          actionHref="/explore?sort=likes"
          accent="petrol"
          t={t}
        />
      )}

      {/* 16. Quick Reads — Finish in One Sitting */}
      {feed.shortReads.length > 0 && (
        <HorizontalStoryShelf
          title={t("homeQuickReadsTitle", "Quick Reads")}
          subtitle={t("homeQuickReadsSub", "Finish in one sitting")}
          stories={feed.shortReads}
          actionHref="/explore?collection=short_stories"
          accent="coral"
          t={t}
        />
      )}

      {/* 17. Codex Originals — Staggered 1+2 Bento Duo Showcase */}
      {isSecVisible("staggered_duo") && (
        <StaggeredDuoShowcase
          title={t("codexOriginals1", "Codex Originals")}
          stories={
            feed.originals.length > 0 ? feed.originals : feed.hiddenGems
          }
          actionHref="/explore?category=filter%3Aoriginal"
          t={t}
        />
      )}

      {/* 18. Auto-Generated Top Populated Genre Shelves */}
      {feed.categoryShelves.map((shelf, idx) => (
        <HorizontalStoryShelf
          key={shelf.category}
          title={t("homeMoreInGenre", "Best in {genre}", {
            genre: getTranslatedCategory(shelf.category, t),
          })}
          stories={shelf.stories}
          actionHref={`/explore?category=${encodeURIComponent(shelf.category)}`}
          accent={idx % 2 === 0 ? "coral" : "petrol"}
          variant={idx === 2 ? "dark" : "light"}
          t={t}
        />
      ))}

      {/* 19. Reading Streak Monolith & Banner Ad 3 */}
      {isSecVisible("reading_streak") && <ReadingStreakClient />}
      {isSecVisible("banner_ad_3") && <AdminBannerAdSlot key="home-banner-ad-3" />}

      {/* 20. Completed Stories Expanded Dual-Deck Magazine Grid (12 cards) */}
      {isSecVisible("completed_stories") && (
        <FolioDispatchGrid
          title={t("completedStories", "COMPLETED")}
          stories={feed.completed}
          actionHref="/explore?status=completed"
          t={t}
        />
      )}

      {/* 21. Fresh Authors Expanded 01-08 Compact Track List */}
      {isSecVisible("fresh_authors") && (
        <CompactFreshAuthorsList
          title={t("freshAuthors", "FRESH AUTHORS")}
          stories={
            feed.freshAuthors.length > 0 ? feed.freshAuthors : feed.latest
          }
          actionHref="/explore?sort=newest"
          t={t}
        />
      )}

      {/* 22. Rising Stars & Hidden Gems Bento Grid (15 cards) */}
      {(feed.risingStars.length > 0 || feed.hiddenGems.length > 0) && (
        <section className="space-y-4">
          <SectionHeader
            title={t("waitingToBeDiscovered", "WAITING TO BE DISCOVERED")}
            actionHref="/explore"
            actionLabel={seeAllLabel}
            accent="petrol"
          />
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
            {(feed.risingStars.length > 0 ? feed.risingStars : feed.hiddenGems)
              .slice(0, 15)
              .map((story) => (
                <StoryCard key={story.id} story={story} />
              ))}
          </div>
        </section>
      )}

      {/* Banner Ad 4 — Between Waiting to Be Discovered & Full Catalog Explorer */}
      {isSecVisible("banner_ad_4") && <AdminBannerAdSlot key="home-banner-ad-4" />}

      {/* 23. Interactive Full Catalog Explorer Grid with Genre/Sort Tabs & Load More */}
      <HomeExploreGrid
        initialStories={feed.catalogPool}
        topCategories={topCatalogCategories}
      />

      {/* 24. Full Category Index Strip */}
      <section className="folio-bento p-5 sm:p-6 space-y-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2.5">
            <BookOpen className="h-5 w-5 text-coral" />
            <h2 className="folio-display text-lg font-bold text-ink-primary">
              {t("categories", "Categories")}
            </h2>
          </div>
          <Link
            prefetch={false}
            href="/explore"
            className="inline-flex items-center gap-1 text-xs font-semibold text-coral hover:underline"
          >
            <span>{seeAllLabel}</span>
            <ArrowRight className="h-3.5 w-3.5" />
          </Link>
        </div>
        <div className="flex flex-wrap gap-2">
          {visibleCategories.map((cat) => {
            const count = feed.categoryCounts[cat];
            return (
              <Link
                prefetch={false}
                key={cat}
                href={`/explore?category=${encodeURIComponent(cat)}`}
                className="folio-badge hover:border-coral hover:text-coral transition-colors inline-flex items-center gap-1.5"
              >
                <span>{getTranslatedCategory(cat, t)}</span>
                {typeof count === "number" && count > 0 && (
                  <span className="opacity-60 folio-mono text-[10px]">
                    {count}
                  </span>
                )}
              </Link>
            );
          })}
        </div>
      </section>
    </div>
  );
}
