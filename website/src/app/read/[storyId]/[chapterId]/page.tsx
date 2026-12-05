import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { ChapterReaderClient } from "@/components/ChapterReaderClient";
import type { ContentBlock } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { getChapterBundle } from "@/lib/public-data";

export const revalidate = 120;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ storyId: string; chapterId: string }>;
}): Promise<Metadata> {
  const { storyId, chapterId } = await params;
  const bundle = await getChapterBundle(storyId, chapterId);
  if (!bundle) {
    return {
      title: "Bölüm Bulunamadı",
      robots: { index: false, follow: false },
    };
  }

  const { story, chapter } = bundle;
  const title = `${chapter.title} — ${story.title}`;
  const description =
    story.summary || `${story.title} · ${story.authorName} — Codex üzerinde oku.`;
  const canonical = `${SITE_URL}/read/${story.id}/${chapter.id}`;

  return {
    title,
    description: description.slice(0, 160),
    alternates: { canonical },
    robots: story.isPublished
      ? { index: true, follow: true }
      : { index: false, follow: false },
    openGraph: {
      type: "article",
      title,
      description: description.slice(0, 160),
      url: canonical,
      images: story.coverUrl ? [{ url: story.coverUrl, alt: title }] : undefined,
    },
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
      authorId={story.authorId}
      authorName={story.authorName}
      coAuthorIds={story.coAuthorIds ?? []}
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
      isEndNode={chapter.isEndNode === true}
      options={requiresPaywall ? [] : chapter.options || []}
      chaptersList={chapters.map((c) => ({
        id: c.id,
        title: c.title,
        index: c.index,
        isPaidLocked: c.isPaidLocked,
      }))}
      prevChapter={prevChapter ? { id: prevChapter.id, title: prevChapter.title } : null}
      nextChapter={nextChapter ? { id: nextChapter.id, title: nextChapter.title } : null}
      initialLikes={chapter.likes}
      initialComments={chapterComments}
    />
  );
}
