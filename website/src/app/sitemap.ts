import type { MetadataRoute } from "next";
import { getStoryHref, sanitizeCoverUrl } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { runFirestoreQuery } from "@/lib/firestore-rest";

export const revalidate = 1800;

function parseFirestoreDate(raw: unknown, fallback: Date): Date {
  if (!raw) return fallback;
  if (raw instanceof Date && !Number.isNaN(raw.getTime())) return raw;
  if (typeof raw === "number") {
    const d = new Date(raw);
    if (!Number.isNaN(d.getTime())) return d;
  }
  if (typeof raw === "string") {
    const d = new Date(raw);
    if (!Number.isNaN(d.getTime())) return d;
  }
  return fallback;
}

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const staticFallbackDate = new Date("2026-01-01T00:00:00Z");

  const [stories, discussions, clubs, playlists] = await Promise.all([
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
      limit: 2000,
      revalidateSeconds: 1800,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "discussions",
      orderBy: [{ field: "timestamp", direction: "DESCENDING" }],
      limit: 1000,
      revalidateSeconds: 1800,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "book_clubs",
      limit: 200,
      revalidateSeconds: 3600,
    }).catch(() => []),
    runFirestoreQuery({
      collectionId: "featured_playlists",
      limit: 100,
      revalidateSeconds: 3600,
    }).catch(() => []),
  ]);

  // Compute freshest real content timestamp for hub pages (no fabricated new Date())
  let latestStoryDate = staticFallbackDate;
  for (const s of stories) {
    const d = parseFirestoreDate(
      s.data.updatedAt || s.data.publishedDate || s.data.createdAt,
      staticFallbackDate
    );
    if (d.getTime() > latestStoryDate.getTime()) latestStoryDate = d;
  }

  let latestDiscussionDate = staticFallbackDate;
  for (const disc of discussions) {
    if (disc.data.isDeleted === true) continue;
    const d = parseFirestoreDate(
      disc.data.updatedAt || disc.data.timestamp || disc.data.createdAt,
      staticFallbackDate
    );
    if (d.getTime() > latestDiscussionDate.getTime()) latestDiscussionDate = d;
  }

  const entries: MetadataRoute.Sitemap = [
    { url: `${SITE_URL}`, lastModified: latestStoryDate, changeFrequency: "daily", priority: 1.0 },
    { url: `${SITE_URL}/explore`, lastModified: latestStoryDate, changeFrequency: "daily", priority: 0.95 },
    { url: `${SITE_URL}/discussions`, lastModified: latestDiscussionDate, changeFrequency: "hourly", priority: 0.9 },
    { url: `${SITE_URL}/codys`, lastModified: latestStoryDate, changeFrequency: "daily", priority: 0.8 },
    { url: `${SITE_URL}/clubs`, lastModified: latestStoryDate, changeFrequency: "daily", priority: 0.8 },
    { url: `${SITE_URL}/leaderboard`, lastModified: latestStoryDate, changeFrequency: "daily", priority: 0.75 },
    { url: `${SITE_URL}/challenges`, lastModified: latestStoryDate, changeFrequency: "weekly", priority: 0.7 },
    { url: `${SITE_URL}/about`, lastModified: staticFallbackDate, changeFrequency: "monthly", priority: 0.6 },
    { url: `${SITE_URL}/help`, lastModified: staticFallbackDate, changeFrequency: "monthly", priority: 0.6 },
    { url: `${SITE_URL}/contact`, lastModified: staticFallbackDate, changeFrequency: "monthly", priority: 0.5 },
    { url: `${SITE_URL}/rules`, lastModified: staticFallbackDate, changeFrequency: "yearly", priority: 0.4 },
    { url: `${SITE_URL}/privacy`, lastModified: staticFallbackDate, changeFrequency: "yearly", priority: 0.4 },
    { url: `${SITE_URL}/terms`, lastModified: staticFallbackDate, changeFrequency: "yearly", priority: 0.4 },
  ];

  // Stories (excluding mature/deleted) + Image sitemap + deduplicated authors
  const seenAuthors = new Map<string, Date>();
  for (const s of stories) {
    if (!s.data.title || s.data.isMature === true || s.data.isDeleted === true) {
      continue;
    }
    const lastMod = parseFirestoreDate(
      s.data.updatedAt || s.data.publishedDate || s.data.createdAt,
      staticFallbackDate
    );
    const cover = sanitizeCoverUrl(String(s.data.coverUrl || ""));
    entries.push({
      url: `${SITE_URL}${getStoryHref({
        id: s.id,
        authorUsername: String(s.data.authorUsername || ""),
      })}`,
      lastModified: lastMod,
      changeFrequency: "weekly",
      priority: 0.85,
      ...(cover ? { images: [cover] } : {}),
    });

    const authorId = String(s.data.authorId || "").trim();
    if (authorId) {
      const prev = seenAuthors.get(authorId);
      if (!prev || lastMod.getTime() > prev.getTime()) {
        seenAuthors.set(authorId, lastMod);
      }
    }
  }

  for (const [authorId, authorLastMod] of seenAuthors.entries()) {
    entries.push({
      url: `${SITE_URL}/user/${encodeURIComponent(authorId)}`,
      lastModified: authorLastMod,
      changeFrequency: "weekly",
      priority: 0.65,
    });
  }

  // Discussions
  for (const d of discussions) {
    if (d.data.isDeleted === true) continue;
    const lastMod = parseFirestoreDate(
      d.data.updatedAt || d.data.timestamp || d.data.createdAt,
      staticFallbackDate
    );
    entries.push({
      url: `${SITE_URL}/discussion/${encodeURIComponent(d.id)}`,
      lastModified: lastMod,
      changeFrequency: "daily",
      priority: 0.7,
    });
  }

  // Public Book Clubs
  for (const c of clubs) {
    if (c.data.isPrivate === true || c.data.isDeleted === true) continue;
    const lastMod = parseFirestoreDate(
      c.data.updatedAt || c.data.createdAt,
      staticFallbackDate
    );
    entries.push({
      url: `${SITE_URL}/clubs/${encodeURIComponent(c.id)}`,
      lastModified: lastMod,
      changeFrequency: "weekly",
      priority: 0.6,
    });
  }

  // Editorial Playlists
  for (const pl of playlists) {
    if (pl.data.isActive === false) continue;
    const lastMod = parseFirestoreDate(
      pl.data.updatedAt || pl.data.createdAt,
      staticFallbackDate
    );
    entries.push({
      url: `${SITE_URL}/playlist/${encodeURIComponent(pl.id)}`,
      lastModified: lastMod,
      changeFrequency: "weekly",
      priority: 0.65,
    });
  }

  return entries;
}
