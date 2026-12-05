import { normalizeUsernameSlug, sanitizeCoverUrl } from "./content-parser";
import { getFirestoreDoc, runFirestoreQuery } from "./firestore-rest";
import {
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
    title: String(raw.title || "İsimsiz Hikaye").trim(),
    summary: String(raw.summary || raw.blurb || "").trim(),
    coverUrl: sanitizeCoverUrl(raw.coverUrl || raw.img || raw.imageUrl),
    authorId: String(raw.authorId || "").trim(),
    authorName: String(raw.authorName || raw.author || "Codex Yazarı").trim(),
    authorUsername: normalizeUsernameSlug(raw.authorUsername || raw.username),
    authorImage: sanitizeCoverUrl(raw.authorImage || raw.authorPic || raw.userPic),
    categories,
    category: mainCategory,
    tags: Array.isArray(raw.tags)
      ? raw.tags.map((t) => String(t || "").trim()).filter(Boolean)
      : [],
    language: String(raw.language || "tr").trim(),
    isPublished: raw.isPublished === true,
    isOriginal: raw.isOriginal === true,
    isFeatured: raw.isFeatured === true,
    isCompleted: raw.isCompleted === true,
    isMature: raw.isMature === true,
    hasAudio,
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
    coAuthorIds: Array.isArray(raw.coAuthorIds)
      ? (raw.coAuthorIds as unknown[]).map(String).filter(Boolean)
      : [],
    copyright: String(raw.copyright || "Tüm Hakları Saklıdır").trim(),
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
      rating: typeof statsRaw.rating === "number" ? statsRaw.rating : 5.0,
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
    title: String(raw.title || `Bölüm ${fallbackIndex + 1}`).trim(),
    content: String(raw.content || ""),
    wordCount: Number(raw.wordCount || 0) || 0,
    index: Number(raw.index ?? fallbackIndex) || 0,
    isPublished: raw.isPublished !== false,
    hasPrivateContent: raw.hasPrivateContent === true,
    isPaidLocked: raw.isPaidLocked === true,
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
    isFounder: raw.isFounder === true,
    isPremium: raw.isPremium === true,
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

export async function searchExploreStories(params: {
  q?: string;
  category?: string;
  sort?: string;
  limit?: number;
}): Promise<Story[]> {
  const rawQ = (params.q || "").trim();
  const qFolded = foldSearchText(rawQ);
  const category = (params.category || "").trim();
  const sort = (params.sort || (rawQ ? "newest" : "popular")).trim();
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

  let rows = await runFirestoreQuery({
    collectionId: "stories",
    wheres,
    orderBy: [{ field: orderField, direction: "DESCENDING" }],
    limit: qFolded ? 200 : category.startsWith("filter:") ? 100 : limit,
    revalidateSeconds: qFolded || sort === "newest" ? 5 : 45,
  });

  if (qFolded) {
    const [recentRows, popularRows] = await Promise.all([
      runFirestoreQuery({
        collectionId: "stories",
        wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
        orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
        limit: 200,
        revalidateSeconds: 5,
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

  if (qFolded) {
    stories = stories.filter((s) => {
      return (
        foldSearchText(s.title).includes(qFolded) ||
        foldSearchText(s.authorName).includes(qFolded) ||
        foldSearchText(s.authorUsername || "").includes(qFolded) ||
        foldSearchText(s.summary).includes(qFolded) ||
        s.categories.some((c) => foldSearchText(c).includes(qFolded)) ||
        s.tags.some((t) => foldSearchText(t).includes(qFolded))
      );
    });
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

  if (!story.authorUsername && story.authorId) {
    const authorDoc = await getFirestoreDoc(
      `users/${encodeURIComponent(story.authorId)}`,
      300
    ).catch(() => null);
    const uname = normalizeUsernameSlug(authorDoc?.data?.username);
    if (uname) {
      story.authorUsername = uname;
    }
  }

  const [chaptersRows, commentsRows] = await Promise.all([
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
    userName: String(r.data.userName || "Okur"),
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
    userName: String(r.data.userName || "Okur"),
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
    authorName: String(r.data.authorName || "Okur"),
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
  const [userStatsDoc, storiesRows, discussionsRows] = await Promise.all([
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
    ).trim() || "Codex Yazarı";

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
    isFounder:
      stats.isFounder === true ||
      firstDisc?.isFounder === true ||
      (joinIndexNum !== undefined && joinIndexNum > 0 && joinIndexNum <= 1000),
    isPremium: stats.isPremium === true || firstDisc?.isPremium === true,
    joinIndex: joinIndexNum,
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
