import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { ChapterReaderClient } from "@/components/ChapterReaderClient";
import type { ContentBlock } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { getAuthorNameDisplay, getChapterTitleDisplay, getStoryTitleDisplay } from "@/lib/i18n/helpers";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getChapterBundle } from "@/lib/public-data";
import { buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export const revalidate = 120;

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
    // Auth-walled reader route: prevent thin-content indexing while keeping follow + rich social cards
    robots: { index: false, follow: true },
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

  return (
    <ChapterReaderClient
      key={chapter.id}
      storyId={story.id}
      storyTitle={story.title}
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
    />
  );
}
