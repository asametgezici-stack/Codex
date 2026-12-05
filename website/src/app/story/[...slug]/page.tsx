import type { Metadata } from "next";
import { notFound, permanentRedirect } from "next/navigation";
import { buildStoryMetadata, StoryDetailView } from "@/components/StoryDetailView";
import { getStoryHref } from "@/lib/content-parser";
import { getStoryBundle } from "@/lib/public-data";

export const revalidate = 120;

function extractStoryId(slug: string[]): string | null {
  if (!Array.isArray(slug) || slug.length === 0 || slug.length > 2) {
    return null;
  }
  const raw = slug.length === 2 ? slug[1] : slug[0];
  return raw ? decodeURIComponent(raw).trim() : null;
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string[] }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const storyId = extractStoryId(slug);
  if (!storyId) {
    return {
      title: "Hikaye Bulunamadı",
      robots: { index: false, follow: false },
    };
  }
  return buildStoryMetadata(storyId);
}

export default async function StoryCatchAllPage({
  params,
}: {
  params: Promise<{ slug: string[] }>;
}) {
  const { slug } = await params;
  const storyId = extractStoryId(slug);
  if (!storyId) {
    notFound();
  }

  // Redirect legacy /story/<storyId> cleanly to /story/<username>/<storyId>
  if (slug.length === 1) {
    const bundle = await getStoryBundle(storyId);
    if (bundle?.story?.authorUsername) {
      permanentRedirect(getStoryHref(bundle.story));
    }
  }

  return <StoryDetailView storyId={storyId} />;
}
