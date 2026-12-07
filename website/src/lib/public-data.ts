import { isActivePremiumUser, isPioneerMember } from "./auth-helpers";
import {
  parseCoAuthorIds,
  parseCoAuthorNamesMap,
  resolveCoAuthorColorMap,
} from "./co-author";
import { normalizeUsernameSlug, sanitizeCoverUrl } from "./content-parser";
import {
  computeStoryDiscoveryQuality,
  diversifyStoriesByAuthor,
  formatTagLabel,
  MOOD_KEYS,
  normalizeTagSlug,
  resolveMoodKey,
  scoreStoryForMood,
  scoreStoryForQuery,
  scoreStoryForTag,
} from "./discovery-taxonomy";
import { getFirestoreDoc, runFirestoreQuery } from "./firestore-rest";
import {
  ALL_CATEGORIES,
  Chapter,
  Discussion,
  DiscussionComment,
  PublicProfileBundle,
  Story,
  StoryComment,
} from "./types";

function toIsoString(val: unknown): string {
  if (!val) return "";
  if (typeof val === "number") {
    return new Date(val).toISOString();
  }
  const str = String(val).trim();
  if (/^\d+$/.test(str)) {
    return new Date(Number(str)).toISOString();
  }
  return str;
}

export function normalizeStory(id: string, raw: Record<string, unknown>): Story {
  const statsRaw = (raw.stats as Record<string, unknown>) || {};
  const cats = Array.isArray(raw.categories)
    ? raw.categories.map((c) => String(c || "").trim()).filter(Boolean)
    : [];
  const mainCategory = String(raw.category || cats[0] || "").trim();
  const categories = cats.length > 0 ? cats : mainCategory ? [mainCategory] : [];

  const podcastRaw = (raw.podcast as Record<string, unknown>) || {};
  const hasAudio =
    raw.hasAudio === true ||
    raw.isAudio === true ||
    podcastRaw.isEnabled === true;

  const views = Number(statsRaw.views ?? raw.views ?? 0) || 0;
  const likes = Number(statsRaw.likes ?? raw.likes ?? 0) || 0;
  const totalComments =
    Number(statsRaw.totalComments ?? statsRaw.comments ?? raw.commentCount ?? 0) ||
    0;
  const chaptersCount =
    Number(statsRaw.chapters ?? raw.chapterCount ?? 0) || 0;
  const totalWords = Number(statsRaw.totalWords ?? raw.totalWords ?? 0) || 0;

  return {
    id,
    title: String(raw.title || "Untitled Story").trim(),
    summary: String(raw.summary || raw.blurb || "").trim(),
    coverUrl: sanitizeCoverUrl(raw.coverUrl || raw.img || raw.imageUrl),
    authorId: String(raw.authorId || "").trim(),
    authorName: String(raw.authorName || raw.author || "Codex Author").trim(),
    authorUsername: normalizeUsernameSlug(raw.authorUsername || raw.username),
    authorImage: sanitizeCoverUrl(raw.authorImage || raw.authorPic || raw.userPic),
    categories,
    category: mainCategory,
    tags: Array.isArray(raw.tags)
      ? raw.tags.map((t) => String(t || "").trim()).filter(Boolean)
      : [],
    normalizedTags: Array.isArray(raw.normalizedTags)
      ? raw.normalizedTags.map((t) => String(t || "").trim()).filter(Boolean)
      : undefined,
    moods: Array.isArray(raw.moods)
      ? raw.moods.map((m) => String(m || "").trim()).filter(Boolean)
      : undefined,
    moodScores:
      raw.moodScores && typeof raw.moodScores === "object"
        ? Object.fromEntries(
            Object.entries(raw.moodScores as Record<string, unknown>)
              .filter(([, v]) => typeof v === "number" && Number.isFinite(v))
              .map(([k, v]) => [k, Number(v)])
          )
        : undefined,
    bestTagRank:
      raw.bestTagRank &&
      typeof raw.bestTagRank === "object" &&
      typeof (raw.bestTagRank as Record<string, unknown>).rank === "number"
        ? {
            tag: String((raw.bestTagRank as Record<string, unknown>).tag || ""),
            label: String(
              (raw.bestTagRank as Record<string, unknown>).label ||
                (raw.bestTagRank as Record<string, unknown>).tag ||
                ""
            ),
            rank: Number((raw.bestTagRank as Record<string, unknown>).rank || 0),
            total: Number((raw.bestTagRank as Record<string, unknown>).total || 0),
          }
        : undefined,
    language: String(raw.language || "tr").trim(),
    isPublished: raw.isPublished === true,
    isOriginal: raw.isOriginal === true,
    isFeatured: raw.isFeatured === true,
    isCompleted: raw.isCompleted === true,
    isMature: raw.isMature === true,
    hasAudio,
    storyFormat: raw.storyFormat ? String(raw.storyFormat) : undefined,
    freeChapters: Number.isFinite(Number(raw.freeChapters ?? 3))
      ? Math.max(0, Math.floor(Number(raw.freeChapters ?? 3)))
      : 3,
    chapterPrice:
      Number.isFinite(Number(raw.customChapterPrice ?? raw.chapterPrice ?? 5)) &&
      Number(raw.customChapterPrice ?? raw.chapterPrice ?? 5) > 0
        ? Math.floor(Number(raw.customChapterPrice ?? raw.chapterPrice ?? 5))
        : 5,
    buyAllDiscount: Number.isFinite(Number(raw.buyAllDiscount ?? 20))
      ? Math.min(90, Math.max(0, Math.floor(Number(raw.buyAllDiscount ?? 20))))
      : 20,
    worldMapUrl: raw.worldMapUrl ? String(raw.worldMapUrl) : undefined,
    ...(() => {
      const coIds = parseCoAuthorIds(raw.coAuthorIds);
      const coNames = parseCoAuthorNamesMap(
        raw.coAuthorNames,
        coIds,
        raw.coAuthorList
      );
      const coColors = resolveCoAuthorColorMap({
        authorId: String(raw.authorId || ""),
        coAuthorIds: coIds,
        coAuthorColors:
          raw.coAuthorColors && typeof raw.coAuthorColors === "object"
            ? (raw.coAuthorColors as Record<string, string>)
            : undefined,
      });
      const coList = Array.isArray(raw.coAuthorList)
        ? raw.coAuthorList
            .filter((x): x is Record<string, unknown> => Boolean(x && typeof x === "object"))
            .map((x) => ({
              uid: String(x.uid || ""),
              name: String(x.name || ""),
              photoUrl: sanitizeCoverUrl(x.photoUrl) || undefined,
              color: typeof x.color === "string" ? x.color : undefined,
            }))
            .filter((x) => Boolean(x.uid))
        : undefined;
      return {
        coAuthorIds: coIds,
        coAuthorNames: coNames,
        coAuthorColors: coColors,
        coAuthorList: coList,
        isDuet: coIds.length > 0 || raw.isDuet === true,
      };
    })(),
    copyright: String(raw.copyright || "allRightsReserved").trim(),
    targetAudience: String(raw.targetAudience || "Genel").trim(),
    mainCharacters: Array.isArray(raw.mainCharacters)
      ? raw.mainCharacters.map((c) => String(c || "").trim()).filter(Boolean)
      : [],
    publishedDate: toIsoString(raw.publishedDate || raw.createdAt),
    createdAt: toIsoString(raw.createdAt),
    updatedAt: toIsoString(raw.updatedAt || raw.publishedDate || raw.createdAt),
    stats: {
      views,
      likes,
      comments: Number(statsRaw.comments ?? totalComments) || 0,
      totalComments,
      chapters: chaptersCount,
      totalWords,
      rating:
        typeof raw.rating === "number"
          ? raw.rating
          : typeof statsRaw.rating === "number"
            ? statsRaw.rating
            : 5.0,
      ratingCount:
        Number(raw.ratingCount ?? statsRaw.ratingCount ?? 0) || 0,
    },
  };
}

export function normalizeChapter(
  id: string,
  storyId: string,
  raw: Record<string, unknown>,
  fallbackIndex: number
): Chapter {
  const options = Array.isArray(raw.options)
    ? raw.options
        .map((opt, idx) => {
          const o = (opt as Record<string, unknown>) || {};
          const text = String(o.text || "").trim();
          const targetNodeId = String(o.targetNodeId || o.targetId || "").trim();
          if (!text) return null;
          return {
            id: String(o.id || `opt_${idx}`),
            text,
            targetNodeId,
          };
        })
        .filter((x): x is NonNullable<typeof x> => x !== null)
    : [];

  return {
    id,
    storyId,
    title: String(raw.title || `Chapter ${fallbackIndex + 1}`).trim(),
    content: String(raw.content || ""),
    wordCount: Number(raw.wordCount || 0) || 0,
    index: Number(raw.index ?? fallbackIndex) || 0,
    isPublished: raw.isPublished !== false,
    hasPrivateContent: raw.hasPrivateContent === true,
    isPaidLocked: raw.isPaidLocked === true,
    isPremiumOnly: raw.isPremiumOnly === true,
    authorNoteAudioUrl: raw.authorNoteAudioUrl
      ? String(raw.authorNoteAudioUrl)
      : undefined,
    isEndNode: raw.isEndNode === true,
    options,
    views: Number(raw.views || 0) || 0,
    likes: Number(raw.likes || 0) || 0,
    publishedDate: toIsoString(raw.publishedDate || raw.createdAt),
  };
}

export function normalizeDiscussion(
  id: string,
  raw: Record<string, unknown>
): Discussion {
  const attachedStory = (raw.storyData as Record<string, unknown>) || {};
  const origRaw = (raw.originalPostData as Record<string, unknown>) || {};
  return {
    id,
    authorId: String(raw.authorId || "").trim(),
    authorName: String(raw.authorName || raw.userName || "Okur").trim(),
    authorUsername: String(raw.authorUsername || "").trim(),
    authorImage: sanitizeCoverUrl(
      raw.authorImage || raw.authorPic || raw.userPic
    ),
    isVerified: raw.isVerified === true,
    isFounder: isPioneerMember({ isFounder: raw.isFounder, joinIndex: raw.joinIndex }),
    isPremium: isActivePremiumUser(raw),
    joinIndex: typeof raw.joinIndex === "number" && raw.joinIndex > 0 ? raw.joinIndex : undefined,
    title: String(raw.title || "").trim(),
    content: String(raw.content || "").trim(),
    category: String(raw.category || "Genel").trim(),
    tags: Array.isArray(raw.tags)
      ? raw.tags.map((t) => String(t || "").trim()).filter(Boolean)
      : [],
    imageUrl: sanitizeCoverUrl(raw.imageUrl),
    linkUrl: String(raw.linkUrl || "").trim(),
    storyId: String(raw.attachedStoryId || raw.storyId || attachedStory.id || "").trim(),
    storyTitle: String(
      raw.attachedStoryTitle || raw.storyTitle || attachedStory.title || ""
    ).trim(),
    storyCover: sanitizeCoverUrl(
      raw.attachedStoryCover || raw.storyCover || attachedStory.coverUrl
    ),
    storyAuthor: String(raw.storyAuthor || attachedStory.author || "").trim(),
    isQuote: raw.isQuote === true,
    originalPostId: raw.originalPostId ? String(raw.originalPostId) : undefined,
    originalPostData: raw.originalPostData
      ? {
          authorId: String(origRaw.authorId || ""),
          authorName: String(origRaw.authorName || ""),
          authorImage: sanitizeCoverUrl(origRaw.authorImage),
          content: String(origRaw.content || ""),
          imageUrl: sanitizeCoverUrl(origRaw.imageUrl),
        }
      : undefined,
    language: String(raw.language || "tr").trim(),
    timestamp: toIsoString(raw.timestamp || raw.createdAt),
    likes: Array.isArray(raw.likes) ? raw.likes.map(String) : [],
    reposts: Array.isArray(raw.reposts) ? raw.reposts.map(String) : [],
    commentCount: Number(raw.commentCount || 0) || 0,
    views: Number(raw.views || raw.viewsCount || 0) || 0,
    popularityScore: Number(raw.popularityScore || 0) || 0,
    isDeleted: raw.isDeleted === true,
  };
}

function mapAggregatedList(arr: unknown): Story[] {
  if (!Array.isArray(arr)) return [];
  return arr
    .filter((item): item is Record<string, unknown> => !!item && typeof item === "object")
    .map((item) => normalizeStory(String(item.id || ""), item))
    .filter((s) => s.id && s.title && s.isPublished !== false);
}

export async function getHomeFeedData() {
  const [feedDocTr, featuredDoc, recentStoriesRows, popularStoriesRows, discussionsRows] =
    await Promise.all([
      getFirestoreDoc("app_config/home_feed_tr", 30),
      getFirestoreDoc("app_config/featured", 60),
      runFirestoreQuery({
        collectionId: "stories",
        wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
        orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
        limit: 24,
        revalidateSeconds: 30,
      }),
      runFirestoreQuery({
        collectionId: "stories",
        wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
        orderBy: [{ field: "stats.views", direction: "DESCENDING" }],
        limit: 16,
        revalidateSeconds: 60,
      }),
      runFirestoreQuery({
        collectionId: "discussions",
        orderBy: [{ field: "timestamp", direction: "DESCENDING" }],
        limit: 12,
        revalidateSeconds: 60,
      }),
    ]);

  const feedData = feedDocTr?.data || {};
  const popularAgg = mapAggregatedList(feedData.popular);
  const originalsAgg = mapAggregatedList(feedData.originals);
  const likedAgg = mapAggregatedList(feedData.liked);
  const recentStories = recentStoriesRows.map((d) => normalizeStory(d.id, d.data));
  const popularQueryStories = popularStoriesRows.map((d) => normalizeStory(d.id, d.data));

  const popular = popularAgg.length > 0 ? popularAgg : popularQueryStories;
  const originals =
    originalsAgg.length > 0
      ? originalsAgg
      : recentStories.filter((s) => s.isOriginal);
  const audioStories = [...recentStories, ...popular].filter(
    (s, idx, arr) => s.hasAudio && arr.findIndex((x) => x.id === s.id) === idx
  );

  // Featured hero stories from app_config/featured.tr
  let featured: Story[] = [];
  const featuredIds = Array.isArray(featuredDoc?.data?.tr)
    ? (featuredDoc!.data.tr as unknown[]).map(String).filter(Boolean).slice(0, 6)
    : [];
  if (featuredIds.length > 0) {
    const docs = await Promise.all(
      featuredIds.map((id) => getFirestoreDoc(`stories/${id}`, 300))
    );
    featured = docs
      .filter((d): d is NonNullable<typeof d> => d !== null)
      .map((d) => normalizeStory(d.id, d.data))
      .filter((s) => s.isPublished);
  }
  if (featured.length === 0) {
    featured = popular.slice(0, 4);
  }

  const topDiscussions = discussionsRows
    .map((d) => normalizeDiscussion(d.id, d.data))
    .filter((d) => !d.isDeleted && (d.title || d.content))
    .slice(0, 6);

  return {
    featured,
    popular,
    originals,
    liked: likedAgg.length > 0 ? likedAgg : popular,
    recent: recentStories.slice(0, 12),
    audioStories: audioStories.slice(0, 10),
    discussions: topDiscussions,
  };
}

function foldSearchText(raw: string): string {
  return String(raw || "")
    .replace(/İ/g, "i")
    .replace(/I/g, "ı")
    .toLowerCase()
    .replace(/\u0307/g, "")
    .replace(/ı/g, "i")
    .replace(/ş/g, "s")
    .replace(/ğ/g, "g")
    .replace(/ü/g, "u")
    .replace(/ö/g, "o")
    .replace(/ç/g, "c");
}

export interface AuthorSearchResult {
  uid: string;
  name: string;
  username: string;
  profilePic: string;
  isVerified: boolean;
  isFounder?: boolean;
  isPremium?: boolean;
  joinIndex?: number;
  followersCount: number;
  totalViews: number;
}

function scoreAuthorMatch(
  author: AuthorSearchResult,
  qFolded: string,
): number {
  if (!qFolded) return 1;
  const nameFold = foldSearchText(author.name);
  const userFold = foldSearchText(author.username.replace(/^@+/, ""));
  if (!nameFold && !userFold) return 0;

  let score = 0;
  if (userFold && userFold === qFolded) {
    score = 140;
  } else if (nameFold && nameFold === qFolded) {
    score = 130;
  } else if (userFold && userFold.startsWith(qFolded)) {
    score = 95;
  } else if (nameFold && nameFold.startsWith(qFolded)) {
    score = 85;
  } else if (
    nameFold
      .split(/[\s._-]+/)
      .some((w) => w.startsWith(qFolded))
  ) {
    score = 60;
  } else if (userFold && userFold.includes(qFolded)) {
    score = 45;
  } else if (nameFold && nameFold.includes(qFolded)) {
    score = 40;
  }

  if (score === 0) return 0;
  if (author.isVerified) score += 8;
  if (author.isFounder) score += 4;
  if (author.totalViews > 0) {
    score += Math.min(6, Math.floor(Math.log10(author.totalViews + 1)));
  }
  return score;
}

export async function searchExploreAuthors(q: string): Promise<AuthorSearchResult[]> {
  const cleanQ = q.trim().replace(/^@+/, "");
  const qFolded = foldSearchText(cleanQ);

  const [topStatsRows, allStatsRows, storyRows] = await Promise.all([
    runFirestoreQuery({
      collectionId: "user_stats",
      orderBy: [{ field: "totalViews", direction: "DESCENDING" }],
      limit: 120,
      revalidateSeconds: 120,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "user_stats",
      limit: 250,
      revalidateSeconds: 120,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      limit: 120,
      revalidateSeconds: 180,
    }).catch(() => []),
  ]);

  const byUid = new Map<string, AuthorSearchResult>();

  const ingestStatsRow = (id: string, d: Record<string, unknown>) => {
    if (!id || d.isDeleted === true || d.deleted === true) return;
    const name = String(d.name || d.displayName || "").trim();
    const username = String(d.username || "").trim().replace(/^@+/, "");
    if (!name && !username) return;
    if (!username && (name.toLowerCase() === "user" || name.startsWith("User_"))) {
      return;
    }
    const existing = byUid.get(id);
    const totalViews = Math.max(
      existing?.totalViews || 0,
      Number(d.totalViews || 0) || 0,
    );
    const followersCount = Math.max(
      existing?.followersCount || 0,
      Number(d.followers || d.followerCount || 0) || 0,
    );
    byUid.set(id, {
      uid: id,
      name: name || existing?.name || username,
      username: username || existing?.username || "",
      profilePic:
        sanitizeCoverUrl(d.profilePic || d.photoURL) ||
        existing?.profilePic ||
        "",
      isVerified: Boolean(d.isVerified) || Boolean(existing?.isVerified),
      isFounder: isPioneerMember(d) || Boolean(existing?.isFounder),
      isPremium: isActivePremiumUser(d) || Boolean(existing?.isPremium),
      joinIndex:
        typeof d.joinIndex === "number" && d.joinIndex > 0
          ? d.joinIndex
          : existing?.joinIndex,
      followersCount,
      totalViews,
    });
  };

  for (const r of topStatsRows) ingestStatsRow(r.id, r.data);
  for (const r of allStatsRows) ingestStatsRow(r.id, r.data);

  // Backfill published authors whose user_stats doc hasn't been synced yet
  for (const sr of storyRows) {
    const d = sr.data;
    const aid = String(d.authorId || "").trim();
    if (!aid) continue;
    const name = String(d.authorName || "").trim();
    const username = String(d.authorUsername || "").trim().replace(/^@+/, "");
    if (!name && !username) continue;
    const stats =
      d.stats && typeof d.stats === "object"
        ? (d.stats as Record<string, unknown>)
        : {};
    const existing = byUid.get(aid);
    if (!existing) {
      byUid.set(aid, {
        uid: aid,
        name: name || username,
        username,
        profilePic: sanitizeCoverUrl(d.authorImage),
        isVerified: false,
        isFounder: false,
        isPremium: false,
        followersCount: 0,
        totalViews: Number(stats.views || 0) || 0,
      });
    } else if (!existing.username && username) {
      existing.username = username;
    }
  }

  const allAuthors = Array.from(byUid.values());
  if (!qFolded) {
    allAuthors.sort((a, b) => b.totalViews - a.totalViews);
    return allAuthors.slice(0, 48);
  }

  return allAuthors
    .map((a) => ({ author: a, score: scoreAuthorMatch(a, qFolded) }))
    .filter((x) => x.score > 0)
    .sort(
      (a, b) =>
        b.score - a.score || b.author.totalViews - a.author.totalViews,
    )
    .slice(0, 48)
    .map((x) => x.author);
}

export interface ExploreIndexData {
  trendingTags: Array<{ slug: string; label: string; count: number }>;
  moodCounts: Record<string, number>;
}

export async function getExploreIndex(locale?: string): Promise<ExploreIndexData> {
  const cleanLang = (locale || "").trim().toLowerCase().split(/[-_]/)[0];

  // Always live-aggregate real user-added tags from published stories + hashtags collection
  // so newly added or reused tags appear immediately and raw category names never clutter tags.
  const [recentRows, popularRows, hashtagRows, indexDoc] = await Promise.all([
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
      limit: 140,
      revalidateSeconds: 30,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      orderBy: [{ field: "stats.views", direction: "DESCENDING" }],
      limit: 140,
      revalidateSeconds: 60,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "hashtags",
      orderBy: [{ field: "count", direction: "DESCENDING" }],
      limit: 30,
      revalidateSeconds: 45,
    }).catch(() => []),
    (cleanLang
      ? getFirestoreDoc(`app_config/explore_index_${cleanLang}`, 120).catch(() => null)
      : Promise.resolve(null)
    ).then((doc) => doc || getFirestoreDoc("app_config/explore_index", 120).catch(() => null)),
  ]);

  const byId = new Map<string, Story>();
  for (const r of [...recentRows, ...popularRows]) {
    if (!byId.has(r.id)) {
      const s = normalizeStory(r.id, r.data);
      if (!s.isMature) byId.set(r.id, s);
    }
  }
  const stories = Array.from(byId.values());

  // Excluded system/concatenated category slugs that shouldn't impersonate user tags
  const categorySlugSet = new Set(
    ALL_CATEGORIES.map((c) => normalizeTagSlug(c)).filter(Boolean)
  );
  const blockedSlugs = new Set(["novella", "interactive", "audio", "genel"]);

  const tagCounts = new Map<string, number>();
  const tagLabelVotes = new Map<string, Map<string, number>>();
  const moodCounts: Record<string, number> = {};
  for (const m of MOOD_KEYS) moodCounts[m] = 0;

  for (const s of stories) {
    const seenForStory = new Set<string>();
    for (const rawTag of s.tags) {
      if (!rawTag || rawTag.startsWith("__")) continue;
      const slug = normalizeTagSlug(rawTag);
      if (slug.length < 2 || slug.length > 28 || seenForStory.has(slug)) continue;
      if (blockedSlugs.has(slug)) continue;
      seenForStory.add(slug);
      tagCounts.set(slug, (tagCounts.get(slug) || 0) + 1);
      const lbl = formatTagLabel(rawTag) || slug;
      if (!tagLabelVotes.has(slug)) tagLabelVotes.set(slug, new Map());
      const votes = tagLabelVotes.get(slug)!;
      votes.set(lbl, (votes.get(lbl) || 0) + 1);
    }
    for (const m of MOOD_KEYS) {
      if (scoreStoryForMood(s, m) >= 24) {
        moodCounts[m] = (moodCounts[m] || 0) + 1;
      }
    }
  }

  // Merge community hashtags collection counts when higher (covers newly tagged books beyond top 140)
  for (const hr of hashtagRows) {
    const rawName = String(hr.data.name || hr.data.tag || hr.id || "").trim();
    const hCount = Number(hr.data.count || 0) || 0;
    if (!rawName || rawName.startsWith("__") || hCount <= 0) continue;
    const slug = normalizeTagSlug(rawName);
    if (slug.length < 2 || slug.length > 28 || blockedSlugs.has(slug) || categorySlugSet.has(slug)) {
      continue;
    }
    const current = tagCounts.get(slug) || 0;
    if (hCount > current) {
      tagCounts.set(slug, hCount);
    }
    if (!tagLabelVotes.has(slug)) {
      tagLabelVotes.set(slug, new Map([[formatTagLabel(rawName) || slug, 1]]));
    }
  }

  // Prefer multi-use tags (>=2) once catalog has enough popular tags; always cap cleanly at Top 12
  const allTagEntries = Array.from(tagCounts.entries()).sort((a, b) => b[1] - a[1]);
  const multiUse = allTagEntries.filter(([, cnt]) => cnt >= 2);
  const chosenEntries = (multiUse.length >= 6 ? multiUse : allTagEntries).slice(0, 12);

  const trendingTags = chosenEntries.map(([slug, count]) => {
    let bestLabel = slug;
    let bestVotes = -1;
    const votes = tagLabelVotes.get(slug);
    if (votes) {
      for (const [lbl, v] of votes.entries()) {
        if (v > bestVotes) {
          bestVotes = v;
          bestLabel = lbl;
        }
      }
    }
    return { slug, label: bestLabel, count };
  });

  // Merge server moodCounts if live pool was empty
  if (stories.length === 0 && indexDoc?.data?.moodCounts && typeof indexDoc.data.moodCounts === "object") {
    for (const [k, v] of Object.entries(indexDoc.data.moodCounts as Record<string, unknown>)) {
      if (typeof v === "number" && Number.isFinite(v)) moodCounts[k] = v;
    }
  }

  return { trendingTags, moodCounts };
}

export async function searchExploreStories(params: {
  q?: string;
  tag?: string;
  category?: string;
  sort?: string;
  format?: string;
  status?: string;
  mood?: string;
  collection?: string;
  limit?: number;
}): Promise<Story[]> {
  const rawQ = (params.q || "").trim();
  const rawTagParam = (params.tag || "").trim();
  const qIsHashtag = rawQ.startsWith("#") && !rawTagParam;
  const effectiveTagSlug = normalizeTagSlug(
    rawTagParam || (qIsHashtag ? rawQ.slice(1) : "")
  );
  const qFolded = qIsHashtag ? "" : foldSearchText(rawQ);
  const category = (params.category || "").trim();
  const sort = (params.sort || (rawQ ? "newest" : "popular")).trim();
  const format = (params.format || "all").trim().toLowerCase();
  const status = (params.status || "all").trim().toLowerCase();
  const resolvedMood = resolveMoodKey(params.mood || "");
  const collectionFilter = (params.collection || "").trim().toLowerCase();
  const limit = params.limit || 48;

  const orderField =
    sort === "newest"
      ? "publishedDate"
      : sort === "likes"
        ? "stats.likes"
        : "stats.views";

  const wheres: Array<{ field: string; op: "EQUAL" | "ARRAY_CONTAINS"; value: unknown }> = [
    { field: "isPublished", op: "EQUAL", value: true },
  ];

  const isSpecial =
    category === "filter:original" ||
    category === "filter:audio" ||
    !category ||
    category === "Tümü";

  if (!isSpecial) {
    wheres.push({ field: "categories", op: "ARRAY_CONTAINS", value: category });
  }

  const needsWidePool = Boolean(
    qFolded ||
      effectiveTagSlug ||
      resolvedMood ||
      format !== "all" ||
      status !== "all" ||
      collectionFilter
  );

  let rows = await runFirestoreQuery({
    collectionId: "stories",
    wheres,
    orderBy: [{ field: orderField, direction: "DESCENDING" }],
    limit: needsWidePool ? 220 : category.startsWith("filter:") ? 120 : limit,
    revalidateSeconds: qFolded || sort === "newest" ? 5 : 45,
  });

  if (qFolded || effectiveTagSlug || resolvedMood) {
    const [recentRows, popularRows] = await Promise.all([
      runFirestoreQuery({
        collectionId: "stories",
        wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
        orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
        limit: 200,
        revalidateSeconds: 15,
      }),
      runFirestoreQuery({
        collectionId: "stories",
        wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
        orderBy: [{ field: "stats.views", direction: "DESCENDING" }],
        limit: 200,
        revalidateSeconds: 30,
      }),
    ]);
    const byId = new Map<string, (typeof rows)[number]>();
    for (const r of [...rows, ...recentRows, ...popularRows]) {
      if (!byId.has(r.id)) byId.set(r.id, r);
    }
    rows = Array.from(byId.values());
  } else if (rows.length === 0 && !isSpecial) {
    rows = await runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      orderBy: [{ field: orderField, direction: "DESCENDING" }],
      limit: 120,
      revalidateSeconds: 45,
    });
  }

  let stories = rows.map((r) => normalizeStory(r.id, r.data));

  if (!isSpecial) {
    stories = stories.filter(
      (s) => s.categories.includes(category) || s.category === category
    );
  }
  if (category === "filter:original") {
    stories = stories.filter((s) => s.isOriginal);
  } else if (category === "filter:audio") {
    stories = stories.filter((s) => s.hasAudio);
  }

  if (format === "interactive") {
    stories = stories.filter((s) => s.storyFormat === "interactive");
  } else if (format === "text") {
    stories = stories.filter((s) => s.storyFormat !== "interactive");
  }
  if (status === "completed") {
    stories = stories.filter((s) => s.isCompleted);
  }

  if (collectionFilter === "editors_choice") {
    stories = stories.filter((s) => s.isFeatured || s.isOriginal);
  } else if (collectionFilter === "hidden_gems") {
    stories = stories.filter((s) => s.stats.views < 2500);
  } else if (collectionFilter === "short_stories") {
    stories = stories.filter(
      (s) =>
        (s.stats.totalWords > 0 && s.stats.totalWords < 12000) ||
        (s.stats.chapters > 0 && s.stats.chapters <= 10)
    );
  } else if (collectionFilter === "weekly_best") {
    stories = [...stories].sort(
      (a, b) => computeStoryDiscoveryQuality(b) - computeStoryDiscoveryQuality(a)
    );
  }

  // Wattpad-grade Mood + Tag + Query Relevance Scoring & Author Diversification
  if (resolvedMood || effectiveTagSlug || qFolded) {
    const scored: Array<{ story: Story; rankScore: number }> = [];
    for (const s of stories) {
      let relevance = 0;

      if (resolvedMood) {
        const mScore = scoreStoryForMood(s, resolvedMood);
        if (mScore < 20) continue;
        relevance += mScore * 1.5;
      }

      if (effectiveTagSlug) {
        const tScore = scoreStoryForTag(s, effectiveTagSlug);
        if (tScore < 18) continue;
        relevance += tScore * 1.5;
      }

      if (qFolded) {
        const qScore = scoreStoryForQuery(s, rawQ);
        if (qScore < 14) continue;
        relevance += qScore * 1.8;
      }

      const quality = computeStoryDiscoveryQuality(s);
      const sortBonus =
        sort === "newest"
          ? (s.publishedDate ? Date.parse(s.publishedDate) / 1e11 : 0)
          : sort === "likes"
            ? Math.log1p(s.stats.likes) * 14
            : quality * 0.85;

      scored.push({ story: s, rankScore: relevance + sortBonus });
    }

    scored.sort((a, b) => b.rankScore - a.rankScore);
    return diversifyStoriesByAuthor(
      scored.map((x) => x.story),
      2,
      limit
    );
  }

  // Default smart discovery ranking on Explore ("popular" blends engagement, freshness & diversity)
  if (sort === "popular") {
    const ranked = [...stories].sort(
      (a, b) => computeStoryDiscoveryQuality(b) - computeStoryDiscoveryQuality(a)
    );
    return diversifyStoriesByAuthor(ranked, 2, limit);
  }

  return stories.slice(0, limit);
}

export async function getStoryBundle(storyId: string): Promise<{
  story: Story;
  chapters: Chapter[];
  comments: StoryComment[];
} | null> {
  const doc = await getFirestoreDoc(`stories/${encodeURIComponent(storyId)}`, 120);
  if (!doc) return null;
  const story = normalizeStory(doc.id, doc.data);
  if (!story.isPublished) return null;

  const [authorStatsDoc, chaptersRows, commentsRows] = await Promise.all([
    story.authorId
      ? getFirestoreDoc(`user_stats/${encodeURIComponent(story.authorId)}`, 300).catch(() => null)
      : Promise.resolve(null),
    runFirestoreQuery({
      parentPath: `stories/${encodeURIComponent(storyId)}`,
      collectionId: "chapters",
      orderBy: [{ field: "publishedDate", direction: "ASCENDING" }],
      limit: 500,
      revalidateSeconds: 120,
    }),
    runFirestoreQuery({
      parentPath: `stories/${encodeURIComponent(storyId)}`,
      collectionId: "comments",
      orderBy: [{ field: "createdAt", direction: "DESCENDING" }],
      limit: 30,
      revalidateSeconds: 60,
    }),
  ]);

  if (authorStatsDoc?.data) {
    const aData = authorStatsDoc.data;
    if (!story.authorUsername) {
      const uname = normalizeUsernameSlug(aData.username);
      if (uname) story.authorUsername = uname;
    }
    const rawJoin = Number(aData.joinIndex);
    const joinIdx = Number.isFinite(rawJoin) && rawJoin > 0 ? rawJoin : undefined;
    story.authorIsVerified = aData.isVerified === true;
    story.authorIsFounder = isPioneerMember({ isFounder: aData.isFounder, joinIndex: joinIdx });
    story.authorIsPremium = isActivePremiumUser(aData);
    story.authorJoinIndex = joinIdx;
  }

  // Fallback sort by index if publishedDate query returned empty
  let finalChapterRows = chaptersRows;
  if (finalChapterRows.length === 0) {
    finalChapterRows = await runFirestoreQuery({
      parentPath: `stories/${encodeURIComponent(storyId)}`,
      collectionId: "chapters",
      orderBy: [{ field: "index", direction: "ASCENDING" }],
      limit: 500,
      revalidateSeconds: 120,
    });
  }

  const publishedInOrder = finalChapterRows
    .map((r, idx) => normalizeChapter(r.id, story.id, r.data, idx))
    .filter((c) => c.isPublished);

  const pubRankById = new Map<string, number>();
  publishedInOrder.forEach((c, idx) => pubRankById.set(c.id, idx));

  const chapters = [...publishedInOrder]
    .sort((a, b) => a.index - b.index)
    .map((ch, sortIdx) => {
      const pubRank = pubRankById.get(ch.id) ?? sortIdx;
      const lockedByTier =
        story.isOriginal &&
        (sortIdx >= story.freeChapters || pubRank >= story.freeChapters);
      const isPaidLocked =
        lockedByTier ||
        (story.isOriginal && (ch.hasPrivateContent || ch.isPaidLocked)) ||
        (!story.isOriginal && ch.isPaidLocked);

      if (isPaidLocked) {
        return {
          ...ch,
          isPaidLocked: true,
          content: "",
          options: [],
        };
      }
      if (ch.hasPrivateContent) {
        return {
          ...ch,
          isPaidLocked: false,
          content: "",
        };
      }
      return ch;
    });

  const comments: StoryComment[] = commentsRows.map((r) => ({
    id: r.id,
    userId: String(r.data.userId || ""),
    userName: String(r.data.userName || "Reader"),
    userPic: sanitizeCoverUrl(r.data.userPic || r.data.senderImg),
    text: String(r.data.text || ""),
    createdAt: toIsoString(r.data.createdAt),
  }));

  return { story, chapters, comments };
}

export async function getChapterBundle(storyId: string, chapterId: string) {
  const bundle = await getStoryBundle(storyId);
  if (!bundle) return null;

  let currentIndex = bundle.chapters.findIndex((c) => c.id === chapterId);
  let chapter = currentIndex >= 0 ? bundle.chapters[currentIndex] : null;

  if (!chapter) {
    const directChapter = await getFirestoreDoc(
      `stories/${encodeURIComponent(storyId)}/chapters/${encodeURIComponent(chapterId)}`,
      120
    );
    if (!directChapter) return null;
    const candidate = normalizeChapter(
      directChapter.id,
      storyId,
      directChapter.data,
      bundle.chapters.length
    );
    if (!candidate.isPublished) return null;
    const lockedOutsideWindow =
      bundle.story.isOriginal || candidate.isPaidLocked || candidate.hasPrivateContent;
    chapter = lockedOutsideWindow
      ? {
          ...candidate,
          isPaidLocked: bundle.story.isOriginal || candidate.isPaidLocked,
          content: "",
          options: bundle.story.isOriginal ? [] : candidate.options,
        }
      : candidate;
    currentIndex = candidate.index;
  }

  const prevChapter =
    currentIndex > 0 && currentIndex <= bundle.chapters.length
      ? bundle.chapters[currentIndex - 1]
      : null;
  const nextChapter =
    currentIndex >= 0 && currentIndex < bundle.chapters.length - 1
      ? bundle.chapters[currentIndex + 1]
      : null;

  const chCommentsRows = await runFirestoreQuery({
    parentPath: `stories/${encodeURIComponent(storyId)}/chapters/${encodeURIComponent(chapter.id)}`,
    collectionId: "comments",
    orderBy: [{ field: "createdAt", direction: "DESCENDING" }],
    limit: 40,
    revalidateSeconds: 60,
  });

  const chapterComments: StoryComment[] = chCommentsRows.map((r) => ({
    id: r.id,
    userId: String(r.data.userId || ""),
    userName: String(r.data.userName || "Reader"),
    userPic: sanitizeCoverUrl(r.data.userPic || r.data.senderImg),
    text: String(r.data.text || ""),
    createdAt: toIsoString(r.data.createdAt),
  }));

  return {
    story: bundle.story,
    chapters: bundle.chapters,
    chapter,
    currentIndex,
    prevChapter,
    nextChapter,
    chapterComments,
  };
}

export async function getDiscussionsList(params: {
  category?: string;
  sort?: string;
  q?: string;
}): Promise<Discussion[]> {
  const category = (params.category || "all").trim();
  const sort = (params.sort || "newest").trim();
  const q = (params.q || "").trim().toLowerCase();

  const orderField = sort === "popular" ? "popularityScore" : "timestamp";
  const wheres =
    category && category !== "all" && category !== "popular"
      ? [{ field: "category", op: "EQUAL" as const, value: category }]
      : [];

  let rows = await runFirestoreQuery({
    collectionId: "discussions",
    wheres,
    orderBy: [{ field: orderField, direction: "DESCENDING" }],
    limit: 50,
    revalidateSeconds: 60,
  });

  if (rows.length === 0 && wheres.length > 0) {
    rows = await runFirestoreQuery({
      collectionId: "discussions",
      orderBy: [{ field: orderField, direction: "DESCENDING" }],
      limit: 60,
      revalidateSeconds: 60,
    });
  }

  let list = rows
    .map((r) => normalizeDiscussion(r.id, r.data))
    .filter((d) => !d.isDeleted && (d.title || d.content));

  if (wheres.length > 0) {
    list = list.filter((d) => d.category === category);
  }
  if (q) {
    list = list.filter(
      (d) =>
        d.title.toLowerCase().includes(q) ||
        d.content.toLowerCase().includes(q) ||
        d.authorName.toLowerCase().includes(q) ||
        d.tags.some((t) => t.toLowerCase().includes(q))
    );
  }

  return list;
}

export async function getDiscussionBundle(postId: string): Promise<{
  discussion: Discussion;
  comments: DiscussionComment[];
} | null> {
  const doc = await getFirestoreDoc(
    `discussions/${encodeURIComponent(postId)}`,
    60
  );
  if (!doc) return null;
  const discussion = normalizeDiscussion(doc.id, doc.data);
  if (discussion.isDeleted) return null;

  const commentsRows = await runFirestoreQuery({
    parentPath: `discussions/${encodeURIComponent(postId)}`,
    collectionId: "comments",
    orderBy: [{ field: "timestamp", direction: "DESCENDING" }],
    limit: 50,
    revalidateSeconds: 30,
  });

  const comments: DiscussionComment[] = commentsRows.map((r) => ({
    id: r.id,
    authorId: String(r.data.authorId || ""),
    authorName: String(r.data.authorName || "Reader"),
    authorImage: sanitizeCoverUrl(r.data.authorImage),
    content: String(r.data.content || ""),
    timestamp: toIsoString(r.data.timestamp),
    likes: Array.isArray(r.data.likes) ? r.data.likes.map(String) : [],
    replyCount: Number(r.data.replyCount || 0) || 0,
  }));

  return { discussion, comments };
}

export async function getPublicAuthorBundle(
  uid: string
): Promise<PublicProfileBundle | null> {
  const [userStatsDoc, storiesRows, coStoriesRows, discussionsRows] = await Promise.all([
    getFirestoreDoc(`user_stats/${encodeURIComponent(uid)}`, 120),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [
        { field: "authorId", op: "EQUAL", value: uid },
        { field: "isPublished", op: "EQUAL", value: true },
      ],
      orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
      limit: 40,
      revalidateSeconds: 120,
    }),
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "coAuthorIds", op: "ARRAY_CONTAINS", value: uid }],
      limit: 30,
      revalidateSeconds: 120,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "discussions",
      wheres: [{ field: "authorId", op: "EQUAL", value: uid }],
      orderBy: [{ field: "timestamp", direction: "DESCENDING" }],
      limit: 20,
      revalidateSeconds: 120,
    }),
  ]);

  let stories = storiesRows.map((r) => normalizeStory(r.id, r.data));
  if (stories.length === 0) {
    // Retry without orderBy in case composite index is missing for authorId + isPublished + publishedDate
    const fallbackStories = await runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "authorId", op: "EQUAL", value: uid }],
      limit: 40,
      revalidateSeconds: 120,
    });
    stories = fallbackStories
      .map((r) => normalizeStory(r.id, r.data))
      .filter((s) => s.isPublished);
  }
  const seenStoryIds = new Set(stories.map((s) => s.id));
  for (const coRow of coStoriesRows) {
    if (seenStoryIds.has(coRow.id)) continue;
    const normalized = normalizeStory(coRow.id, coRow.data);
    if (normalized.isPublished) {
      stories.push(normalized);
      seenStoryIds.add(coRow.id);
    }
  }

  let discussions = discussionsRows
    .map((r) => normalizeDiscussion(r.id, r.data))
    .filter((d) => !d.isDeleted);
  if (discussions.length === 0) {
    const fallbackDisc = await runFirestoreQuery({
      collectionId: "discussions",
      wheres: [{ field: "authorId", op: "EQUAL", value: uid }],
      limit: 20,
      revalidateSeconds: 120,
    });
    discussions = fallbackDisc
      .map((r) => normalizeDiscussion(r.id, r.data))
      .filter((d) => !d.isDeleted);
  }

  const stats = userStatsDoc?.data || {};
  const firstStory = stories[0];
  const firstDisc = discussions[0];

  const derivedName =
    String(
      stats.name ||
        stats.displayName ||
        firstStory?.authorName ||
        firstDisc?.authorName ||
        ""
    ).trim() || "Codex Author";

  const derivedAvatar =
    sanitizeCoverUrl(stats.profilePic || stats.photoURL) ||
    firstStory?.authorImage ||
    firstDisc?.authorImage ||
    "";

  const totalViews =
    Number(stats.totalViews ?? 0) ||
    stories.reduce((acc, s) => acc + s.stats.views, 0);
  const totalLikes =
    Number(stats.totalLikes ?? 0) ||
    stories.reduce((acc, s) => acc + s.stats.likes, 0);

  if (!userStatsDoc && stories.length === 0 && discussions.length === 0) {
    return null;
  }

  const joinIndexNum = Number(stats.joinIndex || 0) || undefined;
  const nestedStats =
    stats.stats && typeof stats.stats === "object"
      ? (stats.stats as Record<string, unknown>)
      : {};
  return {
    uid,
    name: derivedName,
    username: String(stats.username || firstDisc?.authorUsername || "").trim(),
    bio: String(stats.bio || "").trim(),
    title: String(stats.title || "").trim() || undefined,
    location: String(stats.location || "").trim() || undefined,
    writingStyle: String(stats.writingStyle || "").trim() || undefined,
    genres: Array.isArray(stats.genres)
      ? stats.genres.filter((x): x is string => typeof x === "string" && x.trim().length > 0)
      : undefined,
    instagram: String(stats.instagram || "").trim() || undefined,
    twitter: String(stats.twitter || "").trim() || undefined,
    tiktok: String(stats.tiktok || "").trim() || undefined,
    customUrl: String(stats.customUrl || "").trim() || undefined,
    customUrlTitle: String(stats.customUrlTitle || "").trim() || undefined,
    profilePic: derivedAvatar,
    coverPic: sanitizeCoverUrl(stats.coverPic) || undefined,
    isVerified: stats.isVerified === true || firstDisc?.isVerified === true,
    isFounder: isPioneerMember({
      isFounder: stats.isFounder === true || firstDisc?.isFounder === true,
      joinIndex: joinIndexNum,
    }),
    isPremium: isActivePremiumUser({
      isPremium: stats.isPremium === true || firstDisc?.isPremium === true,
      premiumExpiryDate: stats.premiumExpiryDate,
    }),
    joinIndex: joinIndexNum,
    isSubscribedAuthor: stats.isSubscribedAuthor === true,
    subscriptionPrice: Math.min(
      75,
      Math.max(
        5,
        Math.floor(
          Number(stats.subscriptionPriceCoins ?? stats.subscriptionPrice ?? 50) || 50
        )
      )
    ),
    subscriptionBenefits: Array.isArray(stats.subscriptionBenefits)
      ? stats.subscriptionBenefits
          .filter((x): x is string => typeof x === "string" && x.trim().length > 0)
          .slice(0, 6)
      : typeof (stats.subscriptionBenefits ?? stats.subscriptionBenefitsText) === "string"
        ? String(stats.subscriptionBenefits ?? stats.subscriptionBenefitsText)
            .split(/\r?\n/)
            .map((s) => s.trim())
            .filter(Boolean)
            .slice(0, 6)
        : undefined,
    storiesCount: stories.length,
    followersCount: Number(stats.followers || stats.followerCount || 0) || 0,
    followingCount: Number(nestedStats.following || 0) || 0,
    totalViews,
    totalLikes,
    stats: nestedStats,
    stories,
    discussions,
  };
}
