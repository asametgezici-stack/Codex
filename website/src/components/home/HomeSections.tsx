import Link from "next/link";
import {
  ArrowRight,
  BookOpen,
  CheckCircle2,
  Compass,
  Crown,
  Eye,
  Flame,
  GitBranch,
  Headphones,
  Heart,
  Layers,
  Moon,
  Quote,
  Sparkles,
  Star,
  Timer,
  User as UserIcon,
  Wand2,
  Zap,
} from "lucide-react";
import { SafeImg } from "../SafeImg";
import { SectionHeader } from "../SectionHeader";
import { StoryCard } from "../StoryCard";
import { UserBadges } from "../UserBadges";
import { Story } from "@/lib/types";
import {
  FeaturedPlaylistItem,
  StoryTeaserSummary,
  WriterHighlight,
} from "@/lib/home-feed";
import {
  formatCompactNumber,
  getStoryHref,
} from "@/lib/content-parser";
import {
  getAuthorNameDisplay,
  getStoryTitleDisplay,
  getTranslatedCategory,
  TranslateFn,
} from "@/lib/i18n/helpers";

/* ─── Writers of the Day Ring Avatar Shelf ─── */
export function WritersOfTheDaySection({
  writers,
  t,
}: {
  writers: WriterHighlight[];
  t: TranslateFn;
}) {
  if (writers.length === 0) return null;

  return (
    <section className="space-y-3.5">
      <SectionHeader
        title={t("writersOfTheDay", "Writers of the Day")}
        actionHref="/leaderboard"
        actionLabel={t("seeAll", "See All")}
        accent="petrol"
      />
      <div className="flex gap-3.5 overflow-x-auto folio-scroll pb-2">
        {writers.map((w, idx) => (
          <Link
            prefetch={false}
            key={w.uid}
            href={`/user/${w.uid}`}
            className="folio-bento folio-bento-interactive w-[132px] shrink-0 p-3 flex flex-col items-center text-center gap-2 group"
          >
            <div
              className={`h-16 w-16 rounded-full p-0.5 border-2 ${
                idx < 3
                  ? "border-[var(--signal-coral)]"
                  : "border-[var(--petrol-teal)]"
              }`}
            >
              <div className="h-full w-full rounded-full overflow-hidden bg-elevated flex items-center justify-center">
                <SafeImg
                  src={w.profilePic}
                  alt={getAuthorNameDisplay(w.name, t)}
                  className="h-full w-full object-cover group-hover:scale-105 transition-transform"
                  fallback={<UserIcon className="h-6 w-6 text-ink-muted" />}
                />
              </div>
            </div>
            <div className="w-full min-w-0">
              <div className="flex items-center justify-center gap-1 flex-wrap">
                <span className="truncate text-xs font-bold text-ink-primary group-hover:text-coral transition-colors">
                  {getAuthorNameDisplay(w.name, t)}
                </span>
                <UserBadges
                  isVerified={w.isVerified}
                  isFounder={w.isFounder}
                  joinIndex={w.joinIndex}
                  isPremium={w.isPremium}
                  size="xs"
                  t={t}
                />
              </div>
              <div className="folio-mono text-[10px] text-ink-muted truncate">
                {formatCompactNumber(w.totalViews)} {t("views", "views")}
              </div>
            </div>
          </Link>
        ))}
      </div>
    </section>
  );
}

/* ─── Cody's Short Reels High-Contrast Entrance Banner ─── */
export function CodyEntranceBanner({
  t,
}: {
  t: TranslateFn;
}) {
  return (
    <section>
      <Link
        prefetch={false}
        href="/codys"
        className="block rounded-[22px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] border border-coral/35 p-5 sm:p-6 hover:border-coral transition-colors group"
      >
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <div className="flex items-center gap-4">
            <div className="h-12 w-12 rounded-[14px] bg-[var(--signal-coral)] text-white flex items-center justify-center shrink-0 shadow-md">
              <Flame className="h-6 w-6" />
            </div>
            <div className="space-y-1">
              <div className="flex items-center gap-2">
                <span className="folio-badge folio-badge-coral !text-[10px] uppercase">
                  {t("webReelView", "Reels")}
                </span>
                <h2 className="folio-display text-lg sm:text-xl font-extrabold">
                  {t("codyTitle", "Cody's")}
                </h2>
              </div>
              <p className="text-xs sm:text-sm opacity-75 max-w-xl">
                {t(
                  "webCodyBannerDesc",
                  "Swipe through quick atmospheric story moments, quotes & voice clips from authors."
                )}
              </p>
            </div>
          </div>
          <span className="folio-btn folio-btn-coral !py-2.5 !px-5 !text-xs shrink-0 self-start sm:self-center">
            <span>{t("explore", "Explore")}</span>
            <ArrowRight className="h-4 w-4 group-hover:translate-x-0.5 transition-transform" />
          </span>
        </div>
      </Link>
    </section>
  );
}

/* ─── Interactive & Format Spotlight Grid (Matches InteractiveDuetSpotlight) ─── */
export function InteractiveSpotlightSection({
  interactiveStories,
  audioStories,
  t,
}: {
  interactiveStories: Story[];
  audioStories: Story[];
  t: TranslateFn;
}) {
  const cards = [
    {
      href: "/explore?format=interactive",
      badge: t("badgeInteractive", "INTERACTIVE"),
      title: t("formatInteractive", "Interactive Story"),
      subtitle: t(
        "webInteractiveSpotlightDesc",
        "Shape the plot with branching reader choices and multiple endings."
      ),
      count: interactiveStories.length,
      sample: interactiveStories[0],
      accent: "coral" as const,
      icon: Compass,
    },
    {
      href: "/explore?category=filter%3Aaudio",
      badge: t("webAudioBadge", "AUDIO"),
      title: t("audioStory", "Audio Story"),
      subtitle: t(
        "webAudioSpotlightDesc",
        "Listen to voice-acted chapters and author audio narrations."
      ),
      count: audioStories.length,
      sample: audioStories[0],
      accent: "petrol" as const,
      icon: Headphones,
    },
  ];

  return (
    <section className="grid grid-cols-1 md:grid-cols-2 gap-4">
      {cards.map((card) => {
        const Icon = card.icon;
        return (
          <Link
            prefetch={false}
            key={card.href}
            href={card.href}
            className="folio-bento folio-bento-interactive p-5 flex items-center justify-between gap-4 group"
          >
            <div className="min-w-0 flex-1 space-y-2">
              <div className="flex items-center gap-2">
                <span
                  className={`folio-badge ${
                    card.accent === "coral"
                      ? "folio-badge-coral"
                      : "folio-badge-petrol"
                  }`}
                >
                  <Icon className="h-3 w-3" />
                  {card.badge}
                </span>
                {card.count > 0 && (
                  <span className="folio-mono text-[10px] text-ink-muted">
                    {card.count}+
                  </span>
                )}
              </div>
              <h3 className="folio-display text-lg font-bold text-ink-primary group-hover:text-coral transition-colors">
                {card.title}
              </h3>
              <p className="text-xs text-ink-secondary line-clamp-2">
                {card.subtitle}
              </p>
            </div>
            {card.sample ? (
              <div className="folio-cover-wrap h-24 w-16 shrink-0 rounded-[9px]">
                <SafeImg
                  src={card.sample.coverUrl}
                  alt={getStoryTitleDisplay(card.sample.title, t)}
                  className="h-full w-full object-cover"
                />
              </div>
            ) : (
              <div className="h-14 w-14 rounded-2xl bg-elevated flex items-center justify-center shrink-0">
                <Icon className="h-6 w-6 text-coral" />
              </div>
            )}
          </Link>
        );
      })}
    </section>
  );
}

/* ─── Dark Cinematic Top 10 Oversized Numerals Stage ─── */
export function NumberedRankingShelf({
  title,
  stories,
  actionHref,
  t,
}: {
  title: string;
  stories: Story[];
  actionHref: string;
  t: TranslateFn;
}) {
  if (stories.length === 0) return null;

  return (
    <section className="folio-dark-stage p-5 sm:p-7 space-y-5">
      <div
        aria-hidden="true"
        className="pointer-events-none absolute -top-24 right-12 h-60 w-60 rounded-full bg-[#FF623D]/18 blur-3xl"
      />
      <div
        aria-hidden="true"
        className="pointer-events-none absolute -bottom-24 left-12 h-56 w-56 rounded-full bg-[#3FA7B8]/16 blur-3xl"
      />

      <div className="relative z-10 flex flex-wrap items-end justify-between gap-3">
        <div className="space-y-1">
          <div className="flex items-center gap-2.5">
            <span className="h-5 w-1.5 rounded-full bg-[#FF623D]" />
            <h2 className="folio-display text-xl sm:text-2xl font-extrabold text-white tracking-tight">
              {title}
            </h2>
          </div>
          <p className="text-xs sm:text-sm text-white/65 pl-4">
            {t("homeTopTenStageSub", "Most read across Codex right now")}
          </p>
        </div>
        <Link
          prefetch={false}
          href={actionHref}
          className="inline-flex items-center gap-1.5 rounded-[10px] border border-white/15 bg-white/10 px-3.5 py-1.5 text-xs font-semibold text-white hover:border-[#FF623D] hover:bg-[#FF623D]/20 transition-colors"
        >
          <span>{t("seeAll", "See All")}</span>
          <ArrowRight className="h-3.5 w-3.5 text-[#FF623D]" />
        </Link>
      </div>

      <div className="relative z-10 flex gap-4 sm:gap-5 overflow-x-auto folio-scroll pb-2">
        {stories.slice(0, 10).map((story, idx) => {
          const isTop3 = idx < 3;
          return (
            <Link
              prefetch={false}
              key={story.id}
              href={getStoryHref(story)}
              className="w-[178px] sm:w-[196px] shrink-0 group flex flex-col gap-2.5"
            >
              <div className="relative flex items-end pl-6">
                <span
                  className={`folio-display absolute left-0 bottom-0 z-10 text-6xl sm:text-7xl font-black leading-[0.8] tracking-tighter select-none drop-shadow-[0_6px_12px_rgba(0,0,0,0.9)] ${
                    isTop3
                      ? "bg-gradient-to-b from-[#FF8B6B] via-[#FF623D] to-[#C93616] bg-clip-text text-transparent"
                      : "text-white/90"
                  }`}
                >
                  {idx + 1}
                </span>
                <div className="folio-cover-wrap folio-book-3d !border-white/15 aspect-[2/3] w-full rounded-[14px]">
                  <SafeImg
                    src={story.coverUrl}
                    alt={getStoryTitleDisplay(story.title, t)}
                    className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-[1.05]"
                    fallback={
                      <div className="h-full w-full flex items-center justify-center bg-[#1C2029] p-3">
                        <BookOpen className="h-7 w-7 text-[#FF623D]" />
                      </div>
                    }
                  />
                  <div className="pointer-events-none absolute inset-x-0 bottom-0 h-1/3 bg-gradient-to-t from-black/85 to-transparent" />
                  <div className="absolute right-2 bottom-2 flex items-center gap-1 rounded-[6px] bg-black/70 px-1.5 py-0.5 folio-mono text-[10px] font-bold text-white backdrop-blur-sm">
                    <Eye className="h-2.5 w-2.5 text-[#FF623D]" />
                    {formatCompactNumber(story.stats.views)}
                  </div>
                </div>
              </div>
              <div className="pl-6 space-y-0.5">
                <div className="folio-display text-xs sm:text-sm font-bold text-white line-clamp-1 group-hover:text-[#FF7E5F] transition-colors">
                  {getStoryTitleDisplay(story.title, t)}
                </div>
                <div className="text-[11px] text-white/60 truncate">
                  {getAuthorNameDisplay(story.authorName, t)}
                </div>
              </div>
            </Link>
          );
        })}
      </div>
    </section>
  );
}

/* ─── Discover by Mood — 6 Atmospheric Visual Gradient Cards ─── */
export function MoodDiscoverySection({ t }: { t: TranslateFn }) {
  const moods = [
    {
      id: "action",
      href: "/explore?mood=action",
      title: t("homeMoodActionTitle", "Breathless Action"),
      sub: t("homeMoodActionSub", "High-stakes battles & non-stop thrills"),
      gradient: "from-[#9A1B1B] via-[#C93616] to-[#E84A27]",
      icon: Zap,
    },
    {
      id: "mystery",
      href: "/explore?mood=mystery",
      title: t("homeMoodMysteryTitle", "Midnight Mystery"),
      sub: t("homeMoodMysterySub", "Dark twists, secrets & detective trails"),
      gradient: "from-[#121629] via-[#1E2547] to-[#312E81]",
      icon: Moon,
    },
    {
      id: "romance",
      href: "/explore?mood=romance",
      title: t("homeMoodRomanceTitle", "Heartfelt Romance"),
      sub: t("homeMoodRomanceSub", "Unforgettable bonds & emotional journeys"),
      gradient: "from-[#7A1845] via-[#B4235A] to-[#E11D48]",
      icon: Heart,
    },
    {
      id: "fantasy",
      href: `/explore?category=${encodeURIComponent("Fantastik")}`,
      title: t("homeMoodFantasyTitle", "Epic Worlds"),
      sub: t("homeMoodFantasySub", "Magic realms, kingdoms & grand lore"),
      gradient: "from-[#0B3B3C] via-[#0F5B5E] to-[#1D7A74]",
      icon: Wand2,
    },
    {
      id: "quick",
      href: "/explore?collection=short_stories",
      title: t("homeMoodQuickTitle", "Quick & Punchy"),
      sub: t("homeMoodQuickSub", "Short reads you can finish tonight"),
      gradient: "from-[#7C3E07] via-[#B45309] to-[#D97706]",
      icon: Timer,
    },
    {
      id: "audio",
      href: "/explore?category=filter%3Aaudio",
      title: t("homeMoodAudioTitle", "Listen on the Go"),
      sub: t("homeMoodAudioSub", "Immersive narrated audio stories"),
      gradient: "from-[#082430] via-[#0E4D64] to-[#237B91]",
      icon: Headphones,
    },
  ];

  return (
    <section className="space-y-4">
      <SectionHeader
        title={t("homeDiscoverByMood", "Discover by Mood")}
        subtitle={t(
          "homeDiscoverByMoodSub",
          "Pick your vibe and dive right in"
        )}
        accent="coral"
      />
      <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-3.5">
        {moods.map((m) => {
          const Icon = m.icon;
          return (
            <Link
              prefetch={false}
              key={m.id}
              href={m.href}
              className={`relative overflow-hidden rounded-[20px] bg-gradient-to-br ${m.gradient} p-4 text-white flex flex-col justify-between min-h-[136px] border border-white/15 shadow-md transition-all duration-200 hover:-translate-y-1 hover:shadow-xl group`}
            >
              <div
                aria-hidden="true"
                className="pointer-events-none absolute -right-4 -top-4 h-20 w-20 rounded-full bg-white/15 blur-xl transition-transform duration-300 group-hover:scale-125"
              />
              <div className="relative z-10 flex items-center justify-between">
                <span className="h-9 w-9 rounded-[11px] bg-white/20 backdrop-blur-sm flex items-center justify-center border border-white/20">
                  <Icon className="h-4.5 w-4.5 text-white" />
                </span>
                <ArrowRight className="h-4 w-4 text-white/75 group-hover:translate-x-0.5 group-hover:text-white transition-all" />
              </div>
              <div className="relative z-10 space-y-1 pt-3">
                <h3 className="folio-display text-sm sm:text-[15px] font-extrabold leading-tight">
                  {m.title}
                </h3>
                <p className="text-[11px] text-white/80 line-clamp-2 leading-snug">
                  {m.sub}
                </p>
              </div>
            </Link>
          );
        })}
      </div>
    </section>
  );
}

/* ─── Book of the Week — Full-Width Editorial Magazine Spotlight ─── */
export function BookOfTheWeekSpotlight({
  story,
  t,
}: {
  story: Story | null;
  t: TranslateFn;
}) {
  if (!story) return null;
  const cat = story.categories[0] || story.category;

  return (
    <section className="folio-dark-stage p-6 sm:p-8 lg:p-10">
      {story.coverUrl && (
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-0 overflow-hidden"
        >
          <SafeImg
            src={story.coverUrl}
            alt=""
            className="h-full w-full object-cover scale-125 blur-3xl opacity-30 saturate-150"
          />
          <div className="absolute inset-0 bg-gradient-to-r from-[#0C0E13]/95 via-[#10141E]/88 to-[#171216]/92" />
        </div>
      )}

      <div className="relative z-10 flex flex-col md:flex-row items-center md:items-stretch gap-6 sm:gap-9">
        {/* Large 3D Bookplate Cover */}
        <Link
          prefetch={false}
          href={getStoryHref(story)}
          className="folio-cover-wrap folio-book-3d !border-white/20 w-44 sm:w-52 lg:w-56 aspect-[2/3] shrink-0 block group transition-transform duration-300 hover:-translate-y-1"
        >
          <SafeImg
            src={story.coverUrl}
            alt={getStoryTitleDisplay(story.title, t)}
            className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.04]"
            fallback={
              <div className="h-full w-full flex items-center justify-center bg-[#1C2029]">
                <BookOpen className="h-10 w-10 text-[#FF623D]" />
              </div>
            }
          />
        </Link>

        {/* Editorial Feature Content */}
        <div className="flex-1 min-w-0 flex flex-col justify-between text-center md:text-left space-y-4">
          <div className="space-y-3">
            <div className="flex flex-wrap items-center justify-center md:justify-start gap-2">
              <span className="inline-flex items-center gap-1.5 rounded-[7px] bg-gradient-to-r from-amber-400 to-[#FF623D] px-2.5 py-1 folio-mono text-[10px] font-black uppercase tracking-wider text-[#111110]">
                <Crown className="h-3.5 w-3.5" />
                {t("homeBookOfTheWeek", "Book of the Week")}
              </span>
              <span className="inline-flex items-center rounded-[7px] bg-white/10 border border-white/15 px-2.5 py-1 folio-mono text-[10px] font-bold uppercase text-white/85">
                {t("homeBookOfTheWeekBadge", "EDITOR'S SPOTLIGHT")}
              </span>
              {cat && (
                <Link
                  prefetch={false}
                  href={`/explore?category=${encodeURIComponent(cat)}`}
                  className="inline-flex items-center rounded-[7px] bg-[#3FA7B8]/20 border border-[#3FA7B8]/35 px-2.5 py-1 folio-mono text-[10px] font-bold uppercase text-[#8EE4F2] hover:bg-[#3FA7B8]/30"
                >
                  {getTranslatedCategory(cat, t)}
                </Link>
              )}
            </div>

            <h2 className="folio-display text-2xl sm:text-3xl lg:text-4xl font-extrabold text-white leading-tight">
              <Link
                prefetch={false}
                href={getStoryHref(story)}
                className="hover:text-[#FF7E5F] transition-colors"
              >
                {getStoryTitleDisplay(story.title, t)}
              </Link>
            </h2>

            <div className="flex flex-wrap items-center justify-center md:justify-start gap-4 text-xs sm:text-sm text-white/75">
              <span>
                {t("author", "Author")}:{" "}
                <strong className="text-white">
                  {getAuthorNameDisplay(story.authorName, t)}
                </strong>
              </span>
              <span className="folio-mono inline-flex items-center gap-1">
                <Eye className="h-3.5 w-3.5 text-white/60" />
                {formatCompactNumber(story.stats.views)}
              </span>
              <span className="folio-mono inline-flex items-center gap-1">
                <Heart className="h-3.5 w-3.5 text-[#FF623D]" />
                {formatCompactNumber(story.stats.likes)}
              </span>
              {story.stats.chapters > 0 && (
                <span className="folio-mono inline-flex items-center gap-1">
                  <BookOpen className="h-3.5 w-3.5 text-[#3FA7B8]" />
                  {t("homeChaptersShort", "{count} ch", {
                    count: story.stats.chapters,
                  })}
                </span>
              )}
              {typeof story.stats.rating === "number" &&
                story.stats.rating > 0 && (
                  <span className="folio-mono inline-flex items-center gap-1 text-amber-300 font-bold">
                    <Star className="h-3.5 w-3.5 fill-amber-300" />
                    {story.stats.rating.toFixed(1)}
                  </span>
                )}
            </div>

            {story.summary && (
              <p className="text-sm sm:text-[15px] leading-relaxed text-white/80 line-clamp-4 max-w-3xl">
                {story.summary}
              </p>
            )}
          </div>

          <div className="flex flex-wrap items-center justify-center md:justify-start gap-3 pt-2">
            <Link
              prefetch={false}
              href={getStoryHref(story)}
              className="folio-btn !bg-[#FF623D] !text-white hover:brightness-110 !px-6 !py-3 shadow-lg shadow-[#FF623D]/25"
            >
              <span>{t("startReading", "Start Reading")}</span>
              <ArrowRight className="h-4 w-4" />
            </Link>
            {story.hasAudio && (
              <span className="inline-flex items-center gap-1.5 rounded-[12px] border border-[#3FA7B8]/40 bg-[#0E4D64]/50 px-3.5 py-2.5 text-xs font-semibold text-[#9BE8F5]">
                <Headphones className="h-4 w-4" />
                {t("audioStory", "Audio Story")}
              </span>
            )}
            {story.storyFormat === "interactive" && (
              <span className="inline-flex items-center gap-1.5 rounded-[12px] border border-violet-400/40 bg-violet-500/20 px-3.5 py-2.5 text-xs font-semibold text-violet-200">
                <GitBranch className="h-4 w-4" />
                {t("formatInteractive", "Interactive Story")}
              </span>
            )}
          </div>
        </div>
      </div>
    </section>
  );
}

/* ─── Live Cody's 9:16 Visual Quote Mini-Reels Strip ─── */
export function CodysReelsStrip({
  teasers,
  t,
}: {
  teasers: StoryTeaserSummary[];
  t: TranslateFn;
}) {
  if (teasers.length === 0) {
    return <CodyEntranceBanner t={t} />;
  }

  return (
    <section className="space-y-4">
      <SectionHeader
        title={t("homeCodysReelsTitle", "Cody's Visual Quotes")}
        subtitle={t(
          "homeCodysReelsSub",
          "Swipeable story moments from the community"
        )}
        actionHref="/codys"
        actionLabel={t("explore", "Explore")}
        accent="coral"
      />
      <div className="flex gap-3.5 overflow-x-auto folio-scroll pb-2">
        {teasers.slice(0, 10).map((ts) => (
          <Link
            prefetch={false}
            key={ts.id}
            href={ts.storyId ? `/story/${ts.storyId}` : "/codys"}
            className="relative w-[200px] sm:w-[220px] aspect-[9/14] shrink-0 overflow-hidden rounded-[20px] border border-white/15 bg-[#111319] text-white p-4 flex flex-col justify-between shadow-lg group hover:-translate-y-1 transition-all duration-200"
          >
            {ts.coverUrl && (
              <SafeImg
                src={ts.coverUrl}
                alt={ts.storyTitle || t("codyTitle", "Cody's")}
                className="absolute inset-0 h-full w-full object-cover scale-105 opacity-45 group-hover:scale-110 transition-transform duration-500"
              />
            )}
            <div className="pointer-events-none absolute inset-0 bg-gradient-to-b from-black/65 via-black/55 to-black/92" />

            <div className="relative z-10 flex items-center justify-between gap-2">
              <span className="inline-flex items-center gap-1 rounded-[6px] bg-[#FF623D]/90 px-2 py-0.5 folio-mono text-[9.5px] font-extrabold uppercase text-white">
                <Flame className="h-2.5 w-2.5" />
                {t("codyTitle", "Cody's")}
              </span>
              {ts.likesCount > 0 && (
                <span className="inline-flex items-center gap-1 rounded-[6px] bg-black/55 px-1.5 py-0.5 folio-mono text-[10px] font-bold text-white/90 backdrop-blur-sm">
                  <Heart className="h-2.5 w-2.5 text-[#FF623D] fill-[#FF623D]" />
                  {formatCompactNumber(ts.likesCount)}
                </span>
              )}
            </div>

            <div className="relative z-10 space-y-2 my-auto py-2">
              <Quote className="h-5 w-5 text-[#FF623D]/90" />
              <p className="font-serif text-[13px] sm:text-sm italic leading-relaxed text-white line-clamp-5">
                &ldquo;{ts.quoteText}&rdquo;
              </p>
            </div>

            <div className="relative z-10 pt-2.5 border-t border-white/15 space-y-0.5">
              <div className="folio-display text-xs font-bold text-white truncate group-hover:text-[#FF7E5F] transition-colors">
                {ts.storyTitle
                  ? getStoryTitleDisplay(ts.storyTitle, t)
                  : t("codyTitle", "Cody's")}
              </div>
              {ts.authorName && (
                <div className="text-[10.5px] text-white/65 truncate">
                  {getAuthorNameDisplay(ts.authorName, t)}
                </div>
              )}
            </div>
          </Link>
        ))}

        {/* End Reel CTA Card */}
        <Link
          prefetch={false}
          href="/codys"
          className="w-[180px] aspect-[9/14] shrink-0 rounded-[20px] bg-gradient-to-br from-[#FF623D] to-[#B83214] p-5 text-white flex flex-col items-center justify-center text-center gap-3 shadow-lg hover:brightness-110 transition-all group"
        >
          <span className="h-12 w-12 rounded-2xl bg-white/20 flex items-center justify-center">
            <Flame className="h-6 w-6 text-white" />
          </span>
          <div className="folio-display text-base font-extrabold">
            {t("codyTitle", "Cody's")}
          </div>
          <span className="inline-flex items-center gap-1 rounded-full bg-black/25 px-3 py-1 text-xs font-bold">
            <span>{t("seeAll", "See All")}</span>
            <ArrowRight className="h-3.5 w-3.5 group-hover:translate-x-0.5 transition-transform" />
          </span>
        </Link>
      </div>
    </section>
  );
}

/* ─── Reusable Horizontal Story Shelf (Light, Dark Obsidian, or Petrol Audio Studio) ─── */
export function HorizontalStoryShelf({
  title,
  subtitle,
  stories,
  actionHref,
  accent = "coral",
  variant = "light",
  t,
}: {
  title: string;
  subtitle?: string;
  stories: Story[];
  actionHref?: string;
  accent?: "coral" | "petrol";
  variant?: "light" | "dark" | "petrol";
  t: TranslateFn;
}) {
  if (stories.length === 0) return null;

  const isDark = variant === "dark" || variant === "petrol";
  const wrapperClass =
    variant === "petrol"
      ? "folio-petrol-stage p-5 sm:p-7 space-y-5"
      : variant === "dark"
        ? "folio-dark-stage p-5 sm:p-7 space-y-5"
        : "space-y-4";

  return (
    <section className={wrapperClass}>
      {isDark ? (
        <div className="relative z-10 flex flex-wrap items-end justify-between gap-3">
          <div className="space-y-1">
            <div className="flex items-center gap-2.5">
              <span
                className={`h-5 w-1.5 rounded-full ${
                  variant === "petrol" ? "bg-[#3FA7B8]" : "bg-[#FF623D]"
                }`}
              />
              <h2 className="folio-display text-xl sm:text-2xl font-extrabold text-white">
                {title}
              </h2>
            </div>
            {subtitle && (
              <p className="text-xs sm:text-sm text-white/70 pl-4">{subtitle}</p>
            )}
          </div>
          {actionHref && (
            <Link
              prefetch={false}
              href={actionHref}
              className="inline-flex items-center gap-1.5 rounded-[10px] border border-white/15 bg-white/10 px-3.5 py-1.5 text-xs font-semibold text-white hover:border-[#3FA7B8] hover:bg-white/15 transition-colors"
            >
              <span>{t("seeAll", "See All")}</span>
              <ArrowRight className="h-3.5 w-3.5 text-[#3FA7B8]" />
            </Link>
          )}
        </div>
      ) : (
        <SectionHeader
          title={title}
          subtitle={subtitle}
          actionHref={actionHref}
          actionLabel={actionHref ? t("seeAll", "See All") : undefined}
          accent={accent}
        />
      )}

      <div className="relative z-10 flex gap-4 overflow-x-auto folio-scroll pb-2">
        {stories.slice(0, 16).map((story) => (
          <div key={story.id} className="w-[186px] sm:w-[205px] shrink-0">
            <StoryCard story={story} dark={isDark} />
          </div>
        ))}
      </div>
    </section>
  );
}

/* ─── Panoramic Editorial Synopsis Dossier Shelf (Matches EditorialSynopsisShelf) ─── */
export function EditorialSynopsisShelf({
  title,
  stories,
  actionHref,
  accent = "petrol",
  t,
}: {
  title: string;
  stories: Story[];
  actionHref?: string;
  accent?: "coral" | "petrol";
  t: TranslateFn;
}) {
  if (stories.length === 0) return null;

  return (
    <section className="space-y-4">
      <SectionHeader
        title={title}
        actionHref={actionHref}
        actionLabel={actionHref ? t("seeAll", "See All") : undefined}
        accent={accent}
      />
      <div className="flex gap-4 overflow-x-auto folio-scroll pb-2">
        {stories.slice(0, 14).map((story) => {
          const cat = story.categories[0] || story.category;
          return (
            <Link
              prefetch={false}
              key={story.id}
              href={getStoryHref(story)}
              className="folio-bento folio-bento-interactive w-[320px] sm:w-[360px] shrink-0 p-3.5 flex gap-3.5 group relative overflow-hidden"
            >
              {/* Colored Book-Spine Left Rib */}
              <span
                className={`absolute left-0 top-3 bottom-3 w-1 rounded-r-full ${
                  accent === "coral"
                    ? "bg-[var(--signal-coral)]"
                    : "bg-[var(--petrol-teal)]"
                }`}
              />
              <div className="folio-cover-wrap h-32 w-22 shrink-0 rounded-[10px] ml-1.5">
                <SafeImg
                  src={story.coverUrl}
                  alt={getStoryTitleDisplay(story.title, t)}
                  className="h-full w-full object-cover"
                  fallback={
                    <div className="h-full w-full flex items-center justify-center bg-elevated">
                      <BookOpen className="h-5 w-5 text-coral" />
                    </div>
                  }
                />
              </div>
              <div className="min-w-0 flex-1 flex flex-col justify-between py-0.5">
                <div className="space-y-1">
                  {cat && (
                    <span className="folio-mono text-[10px] font-bold uppercase text-coral truncate block">
                      {getTranslatedCategory(cat, t)}
                    </span>
                  )}
                  <h3 className="folio-display text-sm font-bold text-ink-primary line-clamp-1 group-hover:text-coral transition-colors">
                    {getStoryTitleDisplay(story.title, t)}
                  </h3>
                  <p className="text-xs text-ink-secondary line-clamp-2 leading-relaxed">
                    {story.summary || getAuthorNameDisplay(story.authorName, t)}
                  </p>
                </div>
                <div className="flex items-center justify-between text-[11px] folio-mono text-ink-muted pt-1.5 border-t border-border-subtle">
                  <span className="truncate max-w-[115px] font-semibold text-ink-secondary">
                    {getAuthorNameDisplay(story.authorName, t)}
                  </span>
                  <span className="inline-flex items-center gap-2">
                    <span className="inline-flex items-center gap-0.5">
                      <Eye className="h-3 w-3" />
                      {formatCompactNumber(story.stats.views)}
                    </span>
                    <span className="inline-flex items-center gap-0.5">
                      <Heart className="h-3 w-3 text-coral" />
                      {formatCompactNumber(story.stats.likes)}
                    </span>
                  </span>
                </div>
              </div>
            </Link>
          );
        })}
      </div>
    </section>
  );
}

/* ─── Featured Editor Playlists Showcase ─── */
export function FeaturedPlaylistsShelf({
  playlists,
  t,
}: {
  playlists: FeaturedPlaylistItem[];
  t: TranslateFn;
}) {
  if (playlists.length === 0) return null;

  return (
    <section className="space-y-4">
      <SectionHeader
        title={t("webAdminTabEditorPicks", "Curated Playlists")}
        accent="coral"
      />
      <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-4">
        {playlists.slice(0, 6).map((pl) => (
          <Link
            prefetch={false}
            key={pl.id}
            href={`/playlist/${encodeURIComponent(pl.id)}`}
            className="folio-bento folio-bento-interactive p-4 flex items-center gap-4 group"
          >
            <div className="h-20 w-20 shrink-0 rounded-[12px] overflow-hidden border border-border-subtle bg-elevated flex items-center justify-center">
              <SafeImg
                src={pl.coverUrl}
                alt={pl.title}
                className="h-full w-full object-cover group-hover:scale-105 transition-transform"
                fallback={<Layers className="h-7 w-7 text-coral" />}
              />
            </div>
            <div className="min-w-0 flex-1 space-y-1">
              <span className="folio-badge folio-badge-petrol !text-[9px]">
                <Sparkles className="h-2.5 w-2.5" />
                {pl.tag}
              </span>
              <h3 className="folio-display text-sm sm:text-base font-bold text-ink-primary truncate group-hover:text-coral">
                {pl.title}
              </h3>
              {pl.description && (
                <p className="text-xs text-ink-secondary line-clamp-2">
                  {pl.description}
                </p>
              )}
            </div>
          </Link>
        ))}
      </div>
    </section>
  );
}

/* ─── Asymmetric 1 + 2 Bento Duo Grid (Matches StaggeredDuoSection) ─── */
export function StaggeredDuoShowcase({
  title,
  stories,
  actionHref,
  t,
}: {
  title: string;
  stories: Story[];
  actionHref: string;
  t: TranslateFn;
}) {
  if (stories.length === 0) return null;
  if (stories.length < 3) {
    return (
      <HorizontalStoryShelf
        title={title}
        stories={stories}
        actionHref={actionHref}
        accent="petrol"
        t={t}
      />
    );
  }
  const groups: Array<[Story, Story, Story]> = [];
  for (let i = 0; i + 2 < stories.length && groups.length < 4; i += 3) {
    groups.push([stories[i], stories[i + 1], stories[i + 2]]);
  }

  return (
    <section className="space-y-4">
      <SectionHeader
        title={title}
        actionHref={actionHref}
        actionLabel={t("seeAll", "See All")}
        accent="petrol"
      />
      <div className="flex gap-4 overflow-x-auto folio-scroll pb-2">
        {groups.map(([big, s1, s2]) => (
          <div
            key={big.id}
            className="w-[330px] sm:w-[400px] shrink-0 grid grid-cols-12 gap-3"
          >
            {/* Large Left Card */}
            <Link
              prefetch={false}
              href={getStoryHref(big)}
              className="col-span-6 folio-bento folio-bento-interactive p-3 flex flex-col gap-2.5 group"
            >
              <div className="folio-cover-wrap aspect-[2/3] w-full rounded-[11px]">
                <SafeImg
                  src={big.coverUrl}
                  alt={getStoryTitleDisplay(big.title, t)}
                  className="h-full w-full object-cover"
                />
              </div>
              <div className="min-w-0">
                <div className="folio-display text-xs sm:text-sm font-bold text-ink-primary line-clamp-1 group-hover:text-coral">
                  {getStoryTitleDisplay(big.title, t)}
                </div>
                <div className="text-[11px] text-ink-muted truncate">
                  {getAuthorNameDisplay(big.authorName, t)}
                </div>
              </div>
            </Link>

            {/* Right Two Stacked Compact Bookplates */}
            <div className="col-span-6 flex flex-col gap-3">
              {[s1, s2].map((sm) => (
                <Link
                  prefetch={false}
                  key={sm.id}
                  href={getStoryHref(sm)}
                  className="flex-1 folio-bento folio-bento-interactive p-2.5 flex items-center gap-2.5 group"
                >
                  <div className="folio-cover-wrap h-20 w-14 shrink-0 rounded-[8px]">
                    <SafeImg
                      src={sm.coverUrl}
                      alt={getStoryTitleDisplay(sm.title, t)}
                      className="h-full w-full object-cover"
                    />
                  </div>
                  <div className="min-w-0 flex-1 space-y-1">
                    <div className="folio-display text-xs font-bold text-ink-primary line-clamp-2 group-hover:text-coral">
                      {getStoryTitleDisplay(sm.title, t)}
                    </div>
                    <div className="text-[10px] text-ink-muted truncate">
                      {getAuthorNameDisplay(sm.authorName, t)}
                    </div>
                  </div>
                </Link>
              ))}
            </div>
          </div>
        ))}
      </div>
    </section>
  );
}

/* ─── Dual-Deck Folio Dispatch Grid (Matches FolioDispatchGrid for Completed) ─── */
export function FolioDispatchGrid({
  title,
  stories,
  actionHref,
  t,
}: {
  title: string;
  stories: Story[];
  actionHref: string;
  t: TranslateFn;
}) {
  if (stories.length === 0) return null;

  return (
    <section className="space-y-4">
      <SectionHeader
        title={title}
        actionHref={actionHref}
        actionLabel={t("seeAll", "See All")}
        accent="petrol"
      />
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3.5">
        {stories.slice(0, 12).map((story, idx) => {
          const isContrast = idx % 2 === 1;
          return (
            <Link
              prefetch={false}
              key={story.id}
              href={getStoryHref(story)}
              className={`rounded-[18px] p-3.5 flex items-center gap-3.5 border transition-colors group ${
                isContrast
                  ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)] border-white/15 hover:border-coral"
                  : "folio-bento folio-bento-interactive"
              }`}
            >
              <div className="folio-cover-wrap h-20 w-14 shrink-0 rounded-[8px]">
                <SafeImg
                  src={story.coverUrl}
                  alt={getStoryTitleDisplay(story.title, t)}
                  className="h-full w-full object-cover"
                />
              </div>
              <div className="min-w-0 flex-1 space-y-1">
                <span className="inline-flex items-center gap-1 folio-mono text-[10px] font-bold text-emerald-500">
                  <CheckCircle2 className="h-3 w-3" />
                  {t("completed", "COMPLETED")}
                </span>
                <h3
                  className={`folio-display text-sm font-bold truncate group-hover:text-coral ${
                    isContrast ? "text-[var(--contrast-ink)]" : "text-ink-primary"
                  }`}
                >
                  {getStoryTitleDisplay(story.title, t)}
                </h3>
                <div
                  className={`text-[11px] truncate ${
                    isContrast ? "opacity-75" : "text-ink-secondary"
                  }`}
                >
                  {getAuthorNameDisplay(story.authorName, t)}
                </div>
              </div>
            </Link>
          );
        })}
      </div>
    </section>
  );
}

/* ─── Compact 01/02/03 Fresh Authors Track Container (Matches CompactStoryList) ─── */
export function CompactFreshAuthorsList({
  title,
  stories,
  actionHref,
  t,
}: {
  title: string;
  stories: Story[];
  actionHref: string;
  t: TranslateFn;
}) {
  if (stories.length === 0) return null;

  return (
    <section className="space-y-4">
      <SectionHeader
        title={title}
        actionHref={actionHref}
        actionLabel={t("seeAll", "See All")}
      />
      <div className="folio-bento divide-y divide-border-subtle overflow-hidden">
        {stories.slice(0, 8).map((story, idx) => (
          <Link
            prefetch={false}
            key={story.id}
            href={getStoryHref(story)}
            className="flex items-center gap-4 p-3.5 sm:px-5 hover:bg-elevated/60 transition-colors group"
          >
            <span className="folio-mono text-base sm:text-lg font-extrabold text-coral w-7 shrink-0">
              {String(idx + 1).padStart(2, "0")}
            </span>
            <div className="folio-cover-wrap h-14 w-10 shrink-0 rounded-[7px]">
              <SafeImg
                src={story.coverUrl}
                alt={getStoryTitleDisplay(story.title, t)}
                className="h-full w-full object-cover"
              />
            </div>
            <div className="min-w-0 flex-1">
              <h3 className="folio-display text-sm font-bold text-ink-primary truncate group-hover:text-coral">
                {getStoryTitleDisplay(story.title, t)}
              </h3>
              <div className="text-xs text-ink-secondary truncate">
                {getAuthorNameDisplay(story.authorName, t)}
                {story.categories[0]
                  ? ` · ${getTranslatedCategory(story.categories[0], t)}`
                  : ""}
              </div>
            </div>
            <div className="hidden sm:flex items-center gap-3 folio-mono text-xs text-ink-muted shrink-0">
              <span className="inline-flex items-center gap-1">
                <Eye className="h-3.5 w-3.5" />
                {formatCompactNumber(story.stats.views)}
              </span>
              <ArrowRight className="h-4 w-4 text-coral" />
            </div>
          </Link>
        ))}
      </div>
    </section>
  );
}
