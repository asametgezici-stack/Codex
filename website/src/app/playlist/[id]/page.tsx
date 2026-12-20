import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { cache } from "react";
import { StoryCard } from "@/components/StoryCard";
import { PlaylistOwnerClient } from "./PlaylistOwnerClient";
import { getFirestoreDoc } from "@/lib/firestore-rest";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { normalizeStory } from "@/lib/public-data";
import { SITE_URL } from "@/lib/firebase-config";
import { buildOpenGraph, buildTwitterCard } from "@/lib/seo";
import { Story } from "@/lib/types";

export const revalidate = 600;

const getPlaylistDoc = cache(async (id: string) => {
  return (
    (await getFirestoreDoc(`featured_playlists/${encodeURIComponent(id)}`, 600)) ||
    (await getFirestoreDoc(`reading_lists/${encodeURIComponent(id)}`, 600))
  );
});

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const [{ id }, { locale, dict }] = await Promise.all([
    params,
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);
  const doc = await getPlaylistDoc(id);
  if (!doc || doc.data.isPublic === false) {
    return {
      title: t("webListNotFound", "List Not Found"),
      robots: { index: false, follow: false },
    };
  }
  const title = String(
    doc.data.title || doc.data.name || t("webReadingList", "Reading List")
  );
  const description = String(
    doc.data.description ||
      t("webCuratedStoryList", "Curated story list on Codex")
  ).slice(0, 160);
  const canonical = `${SITE_URL}/playlist/${encodeURIComponent(id)}`;
  const cover = String(doc.data.coverUrl || "").trim() || null;

  return {
    title,
    description,
    alternates: { canonical },
    openGraph: buildOpenGraph({
      title,
      description,
      url: canonical,
      image: cover,
      locale,
    }),
    twitter: buildTwitterCard({ title, description, image: cover }),
  };
}

export default async function PlaylistDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const [{ id }, { dict }] = await Promise.all([params, getRequestLocaleAndDict()]);
  const t = createServerTranslator(dict);
  const doc = await getPlaylistDoc(id);
  if (!doc || doc.data.isPublic === false) {
    // Allow signed-in owners to view & edit their own private reading lists cleanly instead of hard 404
    return <PlaylistOwnerClient listId={id} mode="private_loader" />;
  }

  const title = String(doc.data.title || doc.data.name || t("webReadingList", "Reading List"));
  const description = String(doc.data.description || "");
  const curator = String(
    doc.data.curator || doc.data.creatorName || t("editorPicksDefaultCurator", "Codex Editors")
  );
  const storyIds = Array.isArray(doc.data.storyIds)
    ? (doc.data.storyIds as unknown[]).map(String).filter(Boolean).slice(0, 40)
    : [];

  const storyDocs = await Promise.all(
    storyIds.map((sid) => getFirestoreDoc(`stories/${encodeURIComponent(sid)}`, 600))
  );
  const stories: Story[] = storyDocs
    .filter((d): d is NonNullable<typeof d> => d !== null)
    .map((d) => normalizeStory(d.id, d.data))
    .filter((s) => s.isPublished);

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 space-y-3">
        <span className="folio-badge folio-badge-petrol">
          {t("webCollectionListBadge", "COLLECTION / LIST")}
        </span>
        <h1 className="folio-display text-3xl font-bold">{title}</h1>
        <PlaylistOwnerClient
          listId={id}
          mode="owner_toolbar"
          creatorId={String(doc.data.creatorId || "")}
          initialIsPublic={doc.data.isPublic !== false}
          initialStoryIds={storyIds}
        />
        {description && <p className="text-sm text-ink-secondary max-w-2xl">{description}</p>}
        <p className="folio-mono text-xs text-ink-muted uppercase">
          {t("webCuratorStoriesCount", "CURATOR: {curator} · {count} STORIES", {
            curator,
            count: stories.length,
          })}
        </p>
      </div>

      {stories.length > 0 ? (
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
          {stories.map((s) => (
            <StoryCard key={s.id} story={s} />
          ))}
        </div>
      ) : (
        <div className="folio-bento p-10 text-center space-y-3">
          <p className="text-sm text-ink-muted">
            {t("webNoPublishedStoriesInList", "No published stories in this list yet.")}
          </p>
          <Link prefetch={false} href="/explore" className="folio-btn folio-btn-coral">
            {t("webBackToExplore", "Back to Explore")}
          </Link>
        </div>
      )}
    </div>
  );
}
