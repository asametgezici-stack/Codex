import type { MetadataRoute } from "next";
import { getStoryHref } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { runFirestoreQuery } from "@/lib/firestore-rest";

export const revalidate = 1800;

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const now = new Date();
  const entries: MetadataRoute.Sitemap = [
    { url: `${SITE_URL}/`, lastModified: now, changeFrequency: "daily", priority: 1.0 },
    { url: `${SITE_URL}/explore`, lastModified: now, changeFrequency: "daily", priority: 0.9 },
    { url: `${SITE_URL}/discussions`, lastModified: now, changeFrequency: "hourly", priority: 0.9 },
  ];

  const [stories, discussions] = await Promise.all([
    runFirestoreQuery({
      collectionId: "stories",
      wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
      limit: 2000,
      revalidateSeconds: 1800,
    }),
    runFirestoreQuery({
      collectionId: "discussions",
      orderBy: [{ field: "timestamp", direction: "DESCENDING" }],
      limit: 1000,
      revalidateSeconds: 1800,
    }),
  ]);

  const seenAuthors = new Set<string>();
  for (const s of stories) {
    if (!s.data.title) continue;
    entries.push({
      url: `${SITE_URL}${getStoryHref({ id: s.id, authorUsername: String(s.data.authorUsername || "") })}`,
      lastModified: now,
      changeFrequency: "weekly",
      priority: 0.85,
    });
    const authorId = String(s.data.authorId || "").trim();
    if (authorId && !seenAuthors.has(authorId)) {
      seenAuthors.add(authorId);
      entries.push({
        url: `${SITE_URL}/user/${encodeURIComponent(authorId)}`,
        lastModified: now,
        changeFrequency: "weekly",
        priority: 0.65,
      });
    }
  }

  for (const d of discussions) {
    if (d.data.isDeleted === true) continue;
    entries.push({
      url: `${SITE_URL}/discussion/${encodeURIComponent(d.id)}`,
      lastModified: now,
      changeFrequency: "daily",
      priority: 0.7,
    });
  }

  return entries;
}
