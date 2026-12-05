import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { StoryCard } from "@/components/StoryCard";
import { getFirestoreDoc } from "@/lib/firestore-rest";
import { normalizeStory } from "@/lib/public-data";
import { Story } from "@/lib/types";

export const revalidate = 120;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const { id } = await params;
  const doc =
    (await getFirestoreDoc(`featured_playlists/${encodeURIComponent(id)}`)) ||
    (await getFirestoreDoc(`reading_lists/${encodeURIComponent(id)}`));
  if (!doc || doc.data.isPublic === false) return { title: "Liste Bulunamadı" };
  return {
    title: String(doc.data.title || doc.data.name || "Okuma Listesi"),
    description: String(doc.data.description || "Codex küratörlü hikaye listesi"),
  };
}

export default async function PlaylistDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  const doc =
    (await getFirestoreDoc(`featured_playlists/${encodeURIComponent(id)}`)) ||
    (await getFirestoreDoc(`reading_lists/${encodeURIComponent(id)}`));
  if (!doc || doc.data.isPublic === false) {
    notFound();
  }

  const title = String(doc.data.title || doc.data.name || "Okuma Listesi");
  const description = String(doc.data.description || "");
  const curator = String(doc.data.curator || doc.data.creatorName || "Codex Editörü");
  const storyIds = Array.isArray(doc.data.storyIds)
    ? (doc.data.storyIds as unknown[]).map(String).filter(Boolean).slice(0, 40)
    : [];

  const storyDocs = await Promise.all(
    storyIds.map((sid) => getFirestoreDoc(`stories/${encodeURIComponent(sid)}`, 180))
  );
  const stories: Story[] = storyDocs
    .filter((d): d is NonNullable<typeof d> => d !== null)
    .map((d) => normalizeStory(d.id, d.data))
    .filter((s) => s.isPublished);

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-6 sm:p-8 space-y-3">
        <span className="folio-badge folio-badge-petrol">KOLEKSİYON / LİSTE</span>
        <h1 className="folio-display text-3xl font-bold">{title}</h1>
        {description && <p className="text-sm text-ink-secondary max-w-2xl">{description}</p>}
        <p className="folio-mono text-xs text-ink-muted">
          KÜRATÖR: {curator} · {stories.length} HİKAYE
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
          <p className="text-sm text-ink-muted">Bu listede henüz yayınlanmış hikaye yok.</p>
          <Link href="/explore" className="folio-btn folio-btn-coral">
            Keşfet&apos;e Dön
          </Link>
        </div>
      )}
    </div>
  );
}
