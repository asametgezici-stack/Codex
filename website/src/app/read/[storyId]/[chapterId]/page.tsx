import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { ChapterReaderClient } from "@/components/ChapterReaderClient";
import type { UnifiedChapterComment } from "@/components/WebChapterCommentsDrawer";
import { sanitizeCoverUrl, type ContentBlock } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { runFirestoreQuery } from "@/lib/firestore-rest";
import { getAuthorNameDisplay, getChapterTitleDisplay, getStoryTitleDisplay } from "@/lib/i18n/helpers";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getChapterBundle } from "@/lib/public-data";
import { buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export const revalidate = 900;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ storyId: string; chapterId: string }>;
}): Promise<Metadata> {
  const [{ storyId, chapterId }, { locale, dict }] = await Promise.all([
    params,
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);
  const bundle = await getChapterBundle(storyId, chapterId);
  if (!bundle) {
    return {
      title: t("webChapterNotFound", "Chapter Not Found"),
      robots: { index: false, follow: false },
    };
  }

  const { story, chapter, currentIndex } = bundle;
  const sTitle = getStoryTitleDisplay(story.title, t);
  const cTitle = getChapterTitleDisplay(chapter.title, currentIndex, t);
  const aName = getAuthorNameDisplay(story.authorName, t);
  const title = `${cTitle} — ${sTitle}`;
  const description =
    story.summary ||
    t("webReadOnCodexMeta", "{title} · {author} — Read on Codex.", {
      title: sTitle,
      author: aName,
    });
  const canonical = `${SITE_URL}/read/${story.id}/${chapter.id}`;
  const cleanDesc = description.slice(0, 160);

  return {
    title,
    description: cleanDesc,
    alternates: { canonical },
    // Auth-walled reader route: prevent indexing and crawler traversal of chapter links
    robots: { index: false, follow: false },
    openGraph: buildOpenGraph({
      type: "article",
      title,
      description: cleanDesc,
      url: canonical,
      image: story.coverUrl,
      imageAlt: title,
      locale,
    }),
    twitter: buildTwitterCard({
      title,
      description: cleanDesc,
      image: story.coverUrl,
    }),
  };
}

export default async function ReadChapterPage({
  params,
}: {
  params: Promise<{ storyId: string; chapterId: string }>;
}) {
  const { storyId, chapterId } = await params;
  const bundle = await getChapterBundle(storyId, chapterId);
  if (!bundle) {
    notFound();
  }

  const {
    story,
    chapters,
    chapter,
    currentIndex,
    prevChapter,
    nextChapter,
    chapterComments,
  } = bundle;

  const requiresPaywall =
    story.isOriginal &&
    (chapter.isPaidLocked ||
      chapter.hasPrivateContent ||
      currentIndex < 0 ||
      currentIndex >= story.freeChapters);
  // Require sign-in before revealing any story chapter body on Web SSR
  const initialBlocks: ContentBlock[] = [];

  // SSR preload unified chapter comments & paragraph badge counts (reuses cached REST query + guest fallback)
  const chapterParentPath = `stories/${encodeURIComponent(storyId)}/chapters/${encodeURIComponent(chapter.id)}`;
  const [rawMainComments, rawLegacyInline, rawStoryMirror] = await Promise.all([
    runFirestoreQuery({
      parentPath: chapterParentPath,
      collectionId: "comments",
      orderBy: [{ field: "createdAt", direction: "DESCENDING" }],
      limit: 40,
      revalidateSeconds: 300,
    }).catch(() => []),
    runFirestoreQuery({
      parentPath: chapterParentPath,
      collectionId: "inline_comments",
      limit: 30,
      revalidateSeconds: 300,
    }).catch(() => []),
    runFirestoreQuery({
      parentPath: `stories/${encodeURIComponent(storyId)}`,
      collectionId: "comments",
      wheres: [{ field: "chapterId", op: "EQUAL", value: chapter.id }],
      limit: 40,
      revalidateSeconds: 300,
    }).catch(() => []),
  ]);

  const toUnified = (
    id: string,
    d: Record<string, unknown>,
    isLegacyInline: boolean
  ): UnifiedChapterComment => {
    const rawLikes = Array.isArray(d.likes) ? d.likes.map((x) => String(x)) : [];
    const likesCount =
      typeof d.likesCount === "number" ? Math.max(0, d.likesCount) : rawLikes.length;
    const repliesCount =
      typeof d.repliesCount === "number" ? Math.max(0, d.repliesCount) : 0;
    const createdRaw = String(d.createdAt || d.timestamp || "");
    const parsedMs = createdRaw ? Date.parse(createdRaw) : NaN;
    const createdAtMs = Number.isFinite(parsedMs) ? parsedMs : 0;
    const createdAt = createdRaw || (createdAtMs > 0 ? new Date(createdAtMs).toISOString() : "");
    const pRaw = d.paragraphIndex;
    return {
      id,
      userId: String(d.userId || ""),
      userName: String(d.userName || "Okur"),
      userPic: sanitizeCoverUrl(d.userPic || d.userAvatar || d.senderImg),
      text: String(d.text || d.comment || d.content || "").trim(),
      quote: String(d.quote || d.selection || "").trim(),
      paragraphIndex: typeof pRaw === "number" && Number.isFinite(pRaw) ? pRaw : null,
      createdAt,
      createdAtMs,
      isEdited: d.isEdited === true,
      isLegacyInline,
      likes: rawLikes,
      likesCount,
      repliesCount,
      replyToName: d.replyToName ? String(d.replyToName) : undefined,
    };
  };

  const primaryRows = rawMainComments.length > 0 ? rawMainComments : rawStoryMirror;
  const seenKeys = new Set<string>();
  const initialUnifiedComments: UnifiedChapterComment[] = [];
  for (const r of primaryRows) {
    const k = `M_${r.id}`;
    if (seenKeys.has(k)) continue;
    seenKeys.add(k);
    initialUnifiedComments.push(toUnified(r.id, r.data, false));
  }
  for (const r of rawLegacyInline) {
    const k = `L_${r.id}`;
    if (seenKeys.has(k)) continue;
    seenKeys.add(k);
    initialUnifiedComments.push(toUnified(r.id, r.data, true));
  }
  initialUnifiedComments.sort((a, b) => b.createdAtMs - a.createdAtMs);

  const initialParagraphCounts: Record<number, number> = {};
  for (const c of initialUnifiedComments) {
    if (c.paragraphIndex !== null && c.paragraphIndex >= 0) {
      initialParagraphCounts[c.paragraphIndex] =
        (initialParagraphCounts[c.paragraphIndex] || 0) + 1;
    }
  }

  return (
    <ChapterReaderClient
      key={chapter.id}
      storyId={story.id}
      storyTitle={story.title}
      storyCover={story.coverUrl}
      storySummary={story.summary}
      authorId={story.authorId}
      authorName={story.authorName}
      storyFormat={story.storyFormat}
      hasAudio={story.hasAudio}
      coAuthorIds={story.coAuthorIds ?? []}
      coAuthorNames={story.coAuthorNames}
      coAuthorColors={story.coAuthorColors}
      coAuthorList={story.coAuthorList}
      isOriginal={story.isOriginal}
      freeChapters={story.freeChapters}
      chapterPrice={story.chapterPrice}
      buyAllDiscount={story.buyAllDiscount ?? 20}
      requiresPaywall={requiresPaywall}
      chapterId={chapter.id}
      chapterTitle={chapter.title}
      chapterIndex={currentIndex >= 0 ? currentIndex : chapter.index}
      initialBlocks={initialBlocks}
      hasPrivateContent={chapter.hasPrivateContent}
      isPaidLocked={requiresPaywall || chapter.isPaidLocked}
      isPremiumOnly={chapter.isPremiumOnly === true}
      authorNoteAudioUrl={chapter.authorNoteAudioUrl}
      isEndNode={chapter.isEndNode === true}
      endingType={chapter.endingType}
      rootChapterId={
        (story.storyFormat === "interactive"
          ? chapters.find((c) => c.isRoot)?.id
          : undefined) || chapters[0]?.id
      }
      totalEndingsCount={
        story.storyFormat === "interactive"
          ? chapters.filter((c) => c.isEndNode === true).length
          : 0
      }
      options={requiresPaywall ? [] : chapter.options || []}
      chaptersList={chapters.map((c) => ({
        id: c.id,
        title: c.title,
        index: c.index,
        isPaidLocked: c.isPaidLocked,
        isPremiumOnly: c.isPremiumOnly === true,
      }))}
      storyCategories={story.categories}
      prevChapter={prevChapter ? { id: prevChapter.id, title: prevChapter.title } : null}
      nextChapter={nextChapter ? { id: nextChapter.id, title: nextChapter.title } : null}
      initialLikes={chapter.likes}
      initialComments={chapterComments}
      initialUnifiedComments={initialUnifiedComments}
      initialParagraphCounts={initialParagraphCounts}
    />
  );
}
