import type { Metadata } from "next";
import { notFound, permanentRedirect } from "next/navigation";
import { buildStoryMetadata, StoryDetailView } from "@/components/StoryDetailView";
import { getStoryHref } from "@/lib/content-parser";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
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
    const { dict } = await getRequestLocaleAndDict();
    const t = createServerTranslator(dict);
    return {
      title: t("webStoryNotFound", "Story Not Found"),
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

  // Redirect legacy /story/<id> or stale /story/<oldUsername>/<id> cleanly (308) to canonical URL
  const bundle = await getStoryBundle(storyId);
  if (bundle?.story) {
    const canonicalHref = getStoryHref(bundle.story);
    const currentHref =
      slug.length === 2
        ? `/story/${decodeURIComponent(slug[0])}/${decodeURIComponent(slug[1])}`
        : `/story/${decodeURIComponent(slug[0])}`;
    if (canonicalHref !== currentHref && bundle.story.authorUsername) {
      permanentRedirect(canonicalHref);
    }
  }

  return <StoryDetailView storyId={storyId} />;
}
