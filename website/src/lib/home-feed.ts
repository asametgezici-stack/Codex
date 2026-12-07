import { isActivePremiumUser, isPioneerMember } from "./auth-helpers";
import {
  parseCoAuthorIds,
  parseCoAuthorNamesMap,
  resolveCoAuthorColorMap,
} from "./co-author";
import { sanitizeCoverUrl } from "./content-parser";
import { getFirestoreDoc, runFirestoreQuery } from "./firestore-rest";
import { Discussion, Story } from "./types";

export interface WriterHighlight {
  uid: string;
  name: string;
  username: string;
  profilePic: string;
  isVerified: boolean;
  isFounder: boolean;
  isPremium: boolean;
  joinIndex?: number;
  followersCount: number;
  totalViews: number;
}

export interface FeaturedPlaylistItem {
  id: string;
  title: string;
  description: string;
  coverUrl: string;
  storyIds: string[];
  tag: string;
}

export interface DailyQuoteItem {
  quote: string;
  author: string;
  storyTitle?: string;
  storyId?: string;
  coverUrl?: string;
}

export interface StoryTeaserSummary {
  id: string;
  storyId: string;
  storyTitle: string;
  authorName: string;
  coverUrl: string;
  quoteText: string;
  likesCount: number;
}

export interface CategoryShelf {
  category: string;
  count: number;
  stories: Story[];
}

export interface ExtendedHomeFeed {
  homeSections: Record<string, boolean>;
  featured: Story[];
  popular: Story[];
  liked: Story[];
  trendingNow: Story[];
  risingStars: Story[];
  freshAuthors: Story[];
  latest: Story[];
  originals: Story[];
  completed: Story[];
  hiddenGems: Story[];
  shortReads: Story[];
  audioStories: Story[];
  interactiveStories: Story[];
  bookOfTheWeek: Story | null;
  categoryShelves: CategoryShelf[];
  catalogPool: Story[];
  writers: WriterHighlight[];
  playlists: FeaturedPlaylistItem[];
  showEditorPicks: boolean;
  dailyQuote: DailyQuoteItem | null;
  teasers: StoryTeaserSummary[];
  discussions: Discussion[];
  categoryCounts: Record<string, number>;
}

const DEFAULT_QUOTES_BY_LANG: Record<string, DailyQuoteItem> = {
  tr: {
    quote: "Bir kitap, içimizdeki donmuş denize inen baltadır.",
    author: "Franz Kafka",
    storyTitle: "Mektuplar",
  },
  en: {
    quote: "A room without books is like a body without a soul.",
    author: "Marcus Tullius Cicero",
    storyTitle: "Classical Letters",
  },
  de: {
    quote: "Ein Buch muss die Axt sein für das gefrorene Meer in uns.",
    author: "Franz Kafka",
    storyTitle: "Briefe",
  },
  fr: {
    quote: "La lecture est une amitié.",
    author: "Marcel Proust",
    storyTitle: "Sur la lecture",
  },
  es: {
    quote: "El que lee mucho y anda mucho, ve mucho y sabe mucho.",
    author: "Miguel de Cervantes",
    storyTitle: "Don Quijote",
  },
};

function toIso(value: unknown): string {
  if (!value) return "";
  if (typeof value === "string") return value;
  if (typeof value === "number") {
    const d = new Date(value);
    return Number.isNaN(d.getTime()) ? "" : d.toISOString();
  }
  return "";
}

function mapRawStory(id: string, raw: Record<string, unknown>): Story {
  const stats =
    raw.stats && typeof raw.stats === "object"
      ? (raw.stats as Record<string, unknown>)
      : {};
  const categories = Array.isArray(raw.categories)
    ? raw.categories.map((x) => String(x)).filter(Boolean)
    : raw.category
      ? [String(raw.category)]
      : [];
  const tags = Array.isArray(raw.tags)
    ? raw.tags.map((x) => String(x)).filter(Boolean)
    : [];
  const rawFormat = String(raw.storyFormat || "").toLowerCase();
  if (rawFormat === "interactive" && !tags.includes("__interactive")) {
    tags.push("__interactive");
  }

  return {
    id,
    title: String(raw.title || "Untitled Story").trim(),
    summary: String(raw.summary || raw.synopsis || "").trim(),
    coverUrl: sanitizeCoverUrl(raw.coverUrl || raw.imageUrl),
    authorId: String(raw.authorId || "").trim(),
    authorName: String(raw.authorName || raw.author || "Codex Author").trim(),
    authorUsername: raw.authorUsername ? String(raw.authorUsername).trim() : undefined,
    authorImage: sanitizeCoverUrl(raw.authorImage) || undefined,
    categories,
    category: categories[0] || String(raw.category || ""),
    tags,
    language: String(raw.language || "tr").toLowerCase(),
    isPublished: raw.isPublished !== false,
    isOriginal: Boolean(raw.isOriginal),
    isFeatured: Boolean(raw.isFeatured),
    isCompleted: Boolean(raw.isCompleted),
    isMature: Boolean(raw.isMature) || categories.includes("Yetişkin"),
    hasAudio: Boolean(raw.hasAudio),
    storyFormat: rawFormat || undefined,
    ...(() => {
      const coIds = parseCoAuthorIds(raw.coAuthorIds);
      const coNames = parseCoAuthorNamesMap(raw.coAuthorNames, coIds, raw.coAuthorList);
      const coColors = resolveCoAuthorColorMap({
        authorId: String(raw.authorId || ""),
        coAuthorIds: coIds,
        coAuthorColors:
          raw.coAuthorColors && typeof raw.coAuthorColors === "object"
            ? (raw.coAuthorColors as Record<string, string>)
            : undefined,
      });
      return {
        coAuthorIds: coIds,
        coAuthorNames: coNames,
        coAuthorColors: coColors,
        isDuet: coIds.length > 0 || raw.isDuet === true,
      };
    })(),
    freeChapters: Number(raw.freeChapters ?? 3) || 3,
    chapterPrice: Number(raw.chapterPrice ?? 15) || 15,
    buyAllDiscount: Number(raw.buyAllDiscount ?? 0) || 0,
    copyright: String(raw.copyright || "allRightsReserved"),
    targetAudience: String(raw.targetAudience || ""),
    mainCharacters: Array.isArray(raw.mainCharacters)
      ? raw.mainCharacters.map((c) => String(c))
      : [],
    publishedDate: toIso(raw.publishedDate || raw.lastChapterAt),
    createdAt: toIso(raw.createdAt),
    updatedAt: toIso(raw.updatedAt),
    stats: {
      views: Number(stats.views ?? 0) || 0,
      likes: Number(stats.likes ?? 0) || 0,
      comments: Number(stats.comments ?? 0) || 0,
      totalComments: Number(stats.totalComments ?? stats.comments ?? 0) || 0,
      chapters: Number(stats.chapters ?? raw.chapterCount ?? 0) || 0,
      totalWords: Number(stats.totalWords ?? raw.totalWords ?? 0) || 0,
      rating: typeof stats.rating === "number" ? stats.rating : undefined,
    },
  };
}

function mapFeedArray(arr: unknown): Story[] {
  if (!Array.isArray(arr)) return [];
  return arr
    .filter((x): x is Record<string, unknown> => Boolean(x && typeof x === "object"))
    .map((item) => mapRawStory(String(item.id || item._id || ""), item))
    .filter((s) => Boolean(s.id) && !s.isMature);
}

function dedupeStoriesList(stories: Story[]): Story[] {
  const seen = new Set<string>();
  const out: Story[] = [];
  for (const s of stories) {
    if (!s.id || s.isMature || seen.has(s.id)) continue;
    seen.add(s.id);
    out.push(s);
  }
  return out;
}

/**
 * Prioritizes stories not yet shown on earlier shelves so the home feed feels
 * rich and varied rather than repeating the same top 5 books across every row.
 * Falls back to previously shown stories only if too few fresh items remain.
 */
function prioritizeFreshStories(
  candidates: Story[],
  shownIds: Set<string>,
  targetCount: number,
  minFreshFallback = 4,
): Story[] {
  const unique = dedupeStoriesList(candidates);
  const fresh = unique.filter((s) => !shownIds.has(s.id));
  const seen = unique.filter((s) => shownIds.has(s.id));
  const picked =
    fresh.length >= minFreshFallback
      ? [...fresh, ...seen].slice(0, targetCount)
      : [...fresh, ...seen].slice(0, targetCount);
  for (const s of picked.slice(0, Math.min(8, picked.length))) {
    shownIds.add(s.id);
  }
  return picked;
}

function mapDiscussionRow(id: string, raw: Record<string, unknown>): Discussion {
  const likes = Array.isArray(raw.likes) ? raw.likes.map(String) : [];
  const reposts = Array.isArray(raw.reposts) ? raw.reposts.map(String) : [];
  return {
    id,
    authorId: String(raw.authorId || ""),
    authorName: String(raw.authorName || "Reader"),
    authorUsername: String(raw.authorUsername || ""),
    authorImage: sanitizeCoverUrl(raw.authorImage),
    isVerified: Boolean(raw.isVerified),
    isFounder: Boolean(raw.isFounder),
    isPremium: Boolean(raw.isPremium),
    title: String(raw.title || "").trim(),
    content: String(raw.content || "").trim(),
    category: String(raw.category || ""),
    tags: Array.isArray(raw.tags) ? raw.tags.map(String) : [],
    imageUrl: sanitizeCoverUrl(raw.imageUrl),
    linkUrl: String(raw.linkUrl || ""),
    storyId: String(raw.storyId || ""),
    storyTitle: String(raw.storyTitle || ""),
    storyCover: sanitizeCoverUrl(raw.storyCover),
    language: String(raw.language || "tr"),
    timestamp: toIso(raw.timestamp),
    likes,
    reposts,
    commentCount: Number(raw.commentCount ?? 0) || 0,
    views: Number(raw.views ?? 0) || 0,
    popularityScore: Number(raw.popularityScore ?? 0) || 0,
    isDeleted: Boolean(raw.isDeleted),
  };
}

function pickDayIndex(length: number): number {
  if (length <= 0) return 0;
  const now = new Date();
  const epoch = Date.UTC(2025, 0, 1);
  const today = Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate());
  const days = Math.abs(Math.floor((today - epoch) / 86400000));
  return days % length;
}

export async function getExtendedHomeFeed(rawLocale = "tr"): Promise<ExtendedHomeFeed> {
  const locale = (rawLocale || "tr").toLowerCase().split(/[-_]/)[0];

  const [
    localeFeedDoc,
    trFeedDoc,
    sectionsDoc,
    homeCfgDoc,
    featuredDoc,
    dailyQuoteCfgDoc,
    dailyQuotesRows,
    playlistsRows,
    writersRows,
    teasersRows,
    discussionRows,
    audioRows,
    interactiveRows,
    catCountsDoc,
    catalogViewsRows,
    catalogRecentRows,
  ] = await Promise.all([
    getFirestoreDoc(`app_config/home_feed_${locale}`, 120),
    locale === "tr" ? Promise.resolve(null) : getFirestoreDoc("app_config/home_feed_tr", 120),
    getFirestoreDoc("app_config/home_sections", 90),
    getFirestoreDoc("app_config/home", 90),
    getFirestoreDoc("app_config/featured", 120),
    getFirestoreDoc("app_config/daily_quote", 120),
    runFirestoreQuery({
      collectionId: "daily_quotes",
      limit: 40,
      revalidateSeconds: 180,
    }),
    runFirestoreQuery({
      collectionId: "featured_playlists",
      limit: 12,
      revalidateSeconds: 180,
    }),
    runFirestoreQuery({
      collectionId: "user_stats",
      orderBy: [{ field: "totalViews", direction: "DESCENDING" }],
      limit: 24,
      revalidateSeconds: 180,
    }),
    runFirestoreQuery({
      collectionId: "story_teasers",
      orderBy: [{ field: "createdAt", direction: "DESCENDING" }],
      limit: 16,
      revalidateSeconds: 90,
    }),
    runFirestoreQuery({
      collectionId: "discussions",
      orderBy: [{ field: "timestamp", direction: "DESCENDING" }],
      limit: 10,
      revalidateSeconds: 90,
    }),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [
        { field: "isPublished", op: "EQUAL", value: true },
        { field: "hasAudio", op: "EQUAL", value: true },
      ],
      limit: 20,
      revalidateSeconds: 120,
    }),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [
        { field: "isPublished", op: "EQUAL", value: true },
        { field: "storyFormat", op: "EQUAL", value: "interactive" },
      ],
      limit: 20,
      revalidateSeconds: 120,
    }),
    getFirestoreDoc("app_config/category_counts", 180),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      orderBy: [{ field: "stats.views", direction: "DESCENDING" }],
      limit: 60,
      revalidateSeconds: 120,
    }),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
      limit: 36,
      revalidateSeconds: 120,
    }),
  ]);

  const feedData = (localeFeedDoc?.data || trFeedDoc?.data || {}) as Record<string, unknown>;
  const homeSections: Record<string, boolean> = {};
  if (sectionsDoc?.data) {
    for (const [k, v] of Object.entries(sectionsDoc.data)) {
      if (typeof v === "boolean") homeSections[k] = v;
    }
  }

  const liveViewsStories = dedupeStoriesList(
    catalogViewsRows.map((r) => mapRawStory(r.id, r.data))
  );
  const liveRecentStories = dedupeStoriesList(
    catalogRecentRows.map((r) => mapRawStory(r.id, r.data))
  );
  const combinedLivePool = dedupeStoriesList([
    ...liveViewsStories,
    ...liveRecentStories,
  ]);

  let popularRaw = mapFeedArray(feedData.popular);
  let likedRaw = mapFeedArray(feedData.liked);
  let trendingNowRaw = mapFeedArray(feedData.trendingNow);
  let risingStarsRaw = mapFeedArray(feedData.risingStars);
  let freshAuthorsRaw = mapFeedArray(feedData.freshAuthors);
  let latestRaw = mapFeedArray(feedData.latest);
  let originalsRaw = mapFeedArray(feedData.originals);
  let completedRaw = mapFeedArray(feedData.completed);
  let hiddenGemsRaw = mapFeedArray(feedData.hiddenGems);
  let shortReadsRaw = mapFeedArray(feedData.shortReads);
  const feedAudioRaw = mapFeedArray(feedData.audioStories);
  const feedInteractiveRaw = mapFeedArray(feedData.interactiveStories);

  // Backfill any sparse/empty aggregated shelves from live published catalog
  if (popularRaw.length < 10) {
    popularRaw = dedupeStoriesList([...popularRaw, ...liveViewsStories]);
  }
  if (latestRaw.length < 10) {
    latestRaw = dedupeStoriesList([...latestRaw, ...liveRecentStories]);
  }
  if (likedRaw.length < 10) {
    const byLikes = [...combinedLivePool].sort(
      (a, b) => (b.stats.likes || 0) - (a.stats.likes || 0)
    );
    likedRaw = dedupeStoriesList([...likedRaw, ...byLikes]);
  }
  if (trendingNowRaw.length < 10) {
    trendingNowRaw = dedupeStoriesList([...trendingNowRaw, ...popularRaw]);
  }
  if (originalsRaw.length < 6) {
    originalsRaw = dedupeStoriesList([
      ...originalsRaw,
      ...combinedLivePool.filter((s) => s.isOriginal),
    ]);
  }
  if (completedRaw.length < 6) {
    completedRaw = dedupeStoriesList([
      ...completedRaw,
      ...combinedLivePool.filter((s) => s.isCompleted),
    ]);
  }
  if (shortReadsRaw.length < 6) {
    shortReadsRaw = dedupeStoriesList([
      ...shortReadsRaw,
      ...combinedLivePool.filter(
        (s) =>
          (s.stats.totalWords > 0 && s.stats.totalWords < 12000) ||
          (s.stats.chapters > 0 && s.stats.chapters <= 10)
      ),
    ]);
  }
  if (risingStarsRaw.length < 8) {
    risingStarsRaw = dedupeStoriesList([...risingStarsRaw, ...liveRecentStories]);
  }
  if (freshAuthorsRaw.length < 8) {
    freshAuthorsRaw = dedupeStoriesList([...freshAuthorsRaw, ...liveRecentStories]);
  }
  if (hiddenGemsRaw.length < 8) {
    const gems = [...combinedLivePool].filter((s) => (s.stats.views || 0) < 2500);
    hiddenGemsRaw = dedupeStoriesList([...hiddenGemsRaw, ...gems, ...liveRecentStories]);
  }

  const audioStories = dedupeStoriesList([
    ...feedAudioRaw,
    ...audioRows.map((r) => mapRawStory(r.id, r.data)),
    ...combinedLivePool.filter((s) => s.hasAudio || s.storyFormat === "audio"),
  ]).slice(0, 18);

  const interactiveStories = dedupeStoriesList([
    ...feedInteractiveRaw,
    ...interactiveRows.map((r) => mapRawStory(r.id, r.data)),
    ...combinedLivePool.filter((s) => s.storyFormat === "interactive"),
  ]).slice(0, 18);

  const catalogPool = dedupeStoriesList([
    ...popularRaw,
    ...trendingNowRaw,
    ...latestRaw,
    ...likedRaw,
    ...completedRaw,
    ...originalsRaw,
    ...combinedLivePool,
  ]).slice(0, 60);

  // Featured carousel resolution by locale -> en -> tr -> popular
  const fMap = (featuredDoc?.data || {}) as Record<string, unknown>;
  const rawFeaturedIds =
    (Array.isArray(fMap[locale]) && fMap[locale].length > 0 ? fMap[locale] : null) ||
    (Array.isArray(fMap.en) && fMap.en.length > 0 ? fMap.en : null) ||
    (Array.isArray(fMap.tr) && fMap.tr.length > 0 ? fMap.tr : null) ||
    [];
  const featuredIds = rawFeaturedIds.map(String).filter(Boolean).slice(0, 6);
  const byId = new Map<string, Story>();
  for (const s of catalogPool) {
    if (!byId.has(s.id)) byId.set(s.id, s);
  }
  const missingIds = featuredIds.filter((id) => !byId.has(id));
  if (missingIds.length > 0) {
    const fetchedDocs = await Promise.all(
      missingIds.map((id) => getFirestoreDoc(`stories/${encodeURIComponent(id)}`, 120))
    );
    for (const d of fetchedDocs) {
      if (d) byId.set(d.id, mapRawStory(d.id, d.data));
    }
  }
  let featured = featuredIds
    .map((id) => byId.get(id))
    .filter((s): s is Story => Boolean(s && !s.isMature));
  if (featured.length === 0) {
    featured = (trendingNowRaw.length > 0 ? trendingNowRaw : popularRaw).slice(0, 6);
  }

  // Cross-shelf deduplication so every scroll band surfaces fresh books
  const shownIds = new Set<string>(featured.slice(0, 3).map((s) => s.id));
  const popular = popularRaw.slice(0, 20);
  const latest = prioritizeFreshStories(latestRaw, shownIds, 18);
  const trendingNow = prioritizeFreshStories(trendingNowRaw, shownIds, 16);
  const liked = prioritizeFreshStories(likedRaw, shownIds, 16);
  const originals = prioritizeFreshStories(originalsRaw, shownIds, 16, 3);
  const shortReads = prioritizeFreshStories(shortReadsRaw, shownIds, 16, 3);
  const completed = prioritizeFreshStories(completedRaw, shownIds, 16, 4);
  const freshAuthors = prioritizeFreshStories(freshAuthorsRaw, shownIds, 14, 4);
  const risingStars = prioritizeFreshStories(risingStarsRaw, shownIds, 18, 4);
  const hiddenGems = prioritizeFreshStories(hiddenGemsRaw, shownIds, 18, 4);

  // Book of the Week (prefer server pick, else deterministic weekly standout distinct from Hero #1)
  let bookOfTheWeek: Story | null = null;
  if (feedData.bookOfTheWeek && typeof feedData.bookOfTheWeek === "object") {
    const rawBow = feedData.bookOfTheWeek as Record<string, unknown>;
    const bowId = String(rawBow.id || rawBow._id || "");
    if (bowId) {
      const mapped = mapRawStory(bowId, rawBow);
      if (!mapped.isMature) bookOfTheWeek = mapped;
    }
  }
  if (!bookOfTheWeek) {
    const heroFirstId = featured[0]?.id;
    const bowCandidates = catalogPool.filter(
      (s) => s.id !== heroFirstId && Boolean(s.coverUrl) && s.summary.length >= 25
    );
    const poolForBow = bowCandidates.length > 0 ? bowCandidates : catalogPool;
    if (poolForBow.length > 0) {
      const weekIdx = Math.floor(pickDayIndex(poolForBow.length * 7) / 7);
      bookOfTheWeek = poolForBow[weekIdx % poolForBow.length] || poolForBow[0];
    }
  }

  // Dynamic Top 4 Populated Category Shelves
  let categoryShelves: CategoryShelf[] = [];
  if (Array.isArray(feedData.categoryShelves) && feedData.categoryShelves.length > 0) {
    for (const rawShelf of feedData.categoryShelves) {
      if (!rawShelf || typeof rawShelf !== "object") continue;
      const obj = rawShelf as Record<string, unknown>;
      const cat = String(obj.category || "").trim();
      if (!cat || cat === "Yetişkin") continue;
      const stories = mapFeedArray(obj.stories).slice(0, 14);
      if (stories.length >= 3) {
        categoryShelves.push({
          category: cat,
          count: Number(obj.count || stories.length) || stories.length,
          stories,
        });
      }
    }
  }
  if (categoryShelves.length < 3) {
    const existingCats = new Set(categoryShelves.map((c) => c.category));
    const catMap = new Map<string, Story[]>();
    for (const s of catalogPool) {
      const cat = (s.categories[0] || s.category || "").trim();
      if (!cat || cat === "Yetişkin" || existingCats.has(cat)) continue;
      const arr = catMap.get(cat) || [];
      arr.push(s);
      catMap.set(cat, arr);
    }
    const derived = Array.from(catMap.entries())
      .filter(([, arr]) => arr.length >= 3)
      .sort((a, b) => b[1].length - a[1].length)
      .slice(0, 4 - categoryShelves.length)
      .map(([category, stories]) => ({
        category,
        count: stories.length,
        stories: stories.slice(0, 14),
      }));
    categoryShelves = [...categoryShelves, ...derived];
  }
  categoryShelves = categoryShelves.slice(0, 4);

  // Daily quote resolution (supports Mobile Admin `languages[locale]` + legacy root format)
  const dqData = (dailyQuoteCfgDoc?.data || {}) as Record<string, unknown>;
  const dqLanguages =
    dqData.languages && typeof dqData.languages === "object"
      ? (dqData.languages as Record<string, unknown>)
      : null;
  const langOverride =
    dqLanguages && dqLanguages[locale] && typeof dqLanguages[locale] === "object"
      ? (dqLanguages[locale] as Record<string, unknown>)
      : dqData[locale] && typeof dqData[locale] === "object"
        ? (dqData[locale] as Record<string, unknown>)
        : locale === "tr" && typeof dqData.quote === "string"
          ? dqData
          : null;
  const isQuoteDisabled =
    langOverride?.isActive === false ||
    (!langOverride && dqData.isActive === false);
  const todayStr = new Date().toISOString().slice(0, 10);
  let dailyQuote: DailyQuoteItem | null = null;
  if (
    !isQuoteDisabled &&
    langOverride &&
    typeof langOverride.quote === "string" &&
    langOverride.quote.trim() &&
    (langOverride.isPermanentPin === true || langOverride.overrideDate === todayStr)
  ) {
    dailyQuote = {
      quote: langOverride.quote.trim(),
      author: String(langOverride.author || "Codex").trim(),
      storyTitle: langOverride.storyTitle ? String(langOverride.storyTitle).trim() : undefined,
      storyId: langOverride.storyId ? String(langOverride.storyId) : undefined,
      coverUrl: sanitizeCoverUrl(langOverride.coverUrl) || undefined,
    };
  }
  if (!isQuoteDisabled && !dailyQuote && dailyQuotesRows.length > 0) {
    const matchingLocale = dailyQuotesRows.filter(
      (r) => String(r.data.language || "tr").toLowerCase() === locale && String(r.data.quote || "").trim()
    );
    const pool = matchingLocale.length > 0
      ? matchingLocale
      : dailyQuotesRows.filter((r) => String(r.data.quote || "").trim());
    if (pool.length > 0) {
      const picked = pool[pickDayIndex(pool.length)].data;
      dailyQuote = {
        quote: String(picked.quote || "").trim(),
        author: String(picked.author || "Codex").trim(),
        storyTitle: picked.storyTitle ? String(picked.storyTitle).trim() : undefined,
        storyId: picked.storyId ? String(picked.storyId) : undefined,
        coverUrl: sanitizeCoverUrl(picked.coverUrl) || undefined,
      };
    }
  }
  if (!isQuoteDisabled && !dailyQuote) {
    dailyQuote = DEFAULT_QUOTES_BY_LANG[locale] || DEFAULT_QUOTES_BY_LANG.en;
  }

  // Writers of the Day: prefers server-computed risingWriters blend (50% top + 50% rising/new authors)
  const writers: WriterHighlight[] = [];
  const seenWriterIds = new Set<string>();
  if (Array.isArray(feedData.risingWriters)) {
    for (const rawW of feedData.risingWriters) {
      if (!rawW || typeof rawW !== "object") continue;
      const d = rawW as Record<string, unknown>;
      const uid = String(d.uid || "").trim();
      const name = String(d.name || "").trim();
      if (!uid || !name || seenWriterIds.has(uid)) continue;
      seenWriterIds.add(uid);
      const rawJoinIdx = Number(d.joinIndex);
      const joinIndex =
        Number.isFinite(rawJoinIdx) && rawJoinIdx > 0 ? rawJoinIdx : undefined;
      writers.push({
        uid,
        name,
        username: String(d.username || "").trim(),
        profilePic: sanitizeCoverUrl(d.profilePic),
        isVerified: Boolean(d.isVerified),
        isFounder: isPioneerMember({ isFounder: d.isFounder, joinIndex }),
        isPremium: isActivePremiumUser(d),
        joinIndex,
        followersCount: Number(d.followersCount || 0) || 0,
        totalViews: Number(d.totalViews || 0) || 0,
      });
    }
  }
  for (const r of writersRows) {
    if (writers.length >= 12) break;
    if (seenWriterIds.has(r.id)) continue;
    const d = r.data;
    const name = String(d.name || d.displayName || "").trim();
    if (!name || name.toLowerCase() === "user" || name.startsWith("User_")) continue;
    seenWriterIds.add(r.id);
    const rawJoinIdx = Number(d.joinIndex);
    const joinIndex = Number.isFinite(rawJoinIdx) && rawJoinIdx > 0 ? rawJoinIdx : undefined;
    writers.push({
      uid: r.id,
      name,
      username: String(d.username || "").trim(),
      profilePic: sanitizeCoverUrl(d.profilePic || d.photoURL),
      isVerified: Boolean(d.isVerified),
      isFounder: isPioneerMember({ isFounder: d.isFounder, joinIndex }),
      isPremium: isActivePremiumUser(d),
      joinIndex,
      followersCount: Number(d.followers || d.followerCount || 0) || 0,
      totalViews: Number(d.totalViews || 0) || 0,
    });
  }
  for (const s of [...popular, ...trendingNow, ...latest]) {
    if (writers.length >= 12) break;
    if (!s.authorId || seenWriterIds.has(s.authorId)) continue;
    seenWriterIds.add(s.authorId);
    writers.push({
      uid: s.authorId,
      name: s.authorName,
      username: s.authorUsername || "",
      profilePic: s.authorImage || "",
      isVerified: false,
      isFounder: false,
      isPremium: false,
      followersCount: 0,
      totalViews: s.stats.views,
    });
  }

  const showEditorPicks = homeCfgDoc?.data?.showEditorPicks !== false;
  const playlists: FeaturedPlaylistItem[] = playlistsRows
    .filter((r) => String(r.data.title || "").trim().length > 0)
    .map((r) => ({
      id: r.id,
      title: String(r.data.title || "").trim(),
      description: String(r.data.description || "").trim(),
      coverUrl: sanitizeCoverUrl(r.data.coverUrl || r.data.imageUrl),
      storyIds: Array.isArray(r.data.storyIds) ? r.data.storyIds.map(String) : [],
      tag: String(r.data.tag || r.data.badge || "CURATED").trim(),
    }));

  const teasers: StoryTeaserSummary[] = teasersRows
    .filter((r) => String(r.data.quoteText || r.data.text || "").trim().length > 0)
    .slice(0, 12)
    .map((r) => ({
      id: r.id,
      storyId: String(r.data.storyId || ""),
      storyTitle: String(r.data.storyTitle || ""),
      authorName: String(r.data.authorName || ""),
      coverUrl: sanitizeCoverUrl(r.data.coverUrl),
      quoteText: String(r.data.quoteText || r.data.text || "").trim(),
      likesCount: Number(r.data.likesCount || 0) || 0,
    }));

  const categoryCounts: Record<string, number> = {};
  if (catCountsDoc?.data?.counts && typeof catCountsDoc.data.counts === "object") {
    for (const [k, v] of Object.entries(catCountsDoc.data.counts as Record<string, unknown>)) {
      categoryCounts[k] = Number(v || 0) || 0;
    }
  }

  return {
    homeSections,
    featured,
    popular,
    liked,
    trendingNow,
    risingStars,
    freshAuthors,
    latest,
    originals,
    completed,
    hiddenGems,
    shortReads,
    audioStories,
    interactiveStories,
    bookOfTheWeek,
    categoryShelves,
    catalogPool,
    writers: writers.slice(0, 14),
    playlists,
    showEditorPicks,
    dailyQuote,
    teasers,
    discussions: discussionRows
      .map((r) => mapDiscussionRow(r.id, r.data))
      .filter((d) => !d.isDeleted && (d.title || d.content)),
    categoryCounts,
  };
}
