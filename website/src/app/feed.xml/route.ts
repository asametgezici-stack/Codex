import { getStoryHref, sanitizeCoverUrl } from "@/lib/content-parser";
import { SITE_URL } from "@/lib/firebase-config";
import { runFirestoreQuery } from "@/lib/firestore-rest";

export const revalidate = 900;

function escapeXml(str: string): string {
  return String(str || "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&apos;");
}

export async function GET() {
  const stories = await runFirestoreQuery({
    collectionId: "stories",
    wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
    orderBy: [{ field: "publishedDate", direction: "DESCENDING" }],
    limit: 50,
    revalidateSeconds: 900,
  }).catch(() => []);

  const itemsXml = stories
    .filter((s) => s.data.title && s.data.isMature !== true && s.data.isDeleted !== true)
    .map((s) => {
      const title = escapeXml(String(s.data.title || "Codex Story"));
      const summary = escapeXml(
        String(s.data.summary || "").replace(/\s+/g, " ").trim().slice(0, 320)
      );
      const author = escapeXml(String(s.data.authorName || "Codex Author"));
      const link = `${SITE_URL}${getStoryHref({
        id: s.id,
        authorUsername: String(s.data.authorUsername || ""),
      })}`;
      const rawDate = s.data.publishedDate || s.data.createdAt;
      const pubDate = rawDate ? new Date(String(rawDate)) : new Date();
      const rfcDate = Number.isNaN(pubDate.getTime())
        ? new Date().toUTCString()
        : pubDate.toUTCString();
      const cover = sanitizeCoverUrl(String(s.data.coverUrl || ""));
      const cats = Array.isArray(s.data.categories)
        ? s.data.categories
            .slice(0, 3)
            .map((c) => `<category>${escapeXml(String(c))}</category>`)
            .join("")
        : "";

      return `    <item>
      <title>${title}</title>
      <link>${escapeXml(link)}</link>
      <guid isPermaLink="true">${escapeXml(link)}</guid>
      <description>${summary}</description>
      <author>${author}</author>
      <pubDate>${rfcDate}</pubDate>${cats}${
        cover ? `\n      <enclosure url="${escapeXml(cover)}" type="image/jpeg" />` : ""
      }
    </item>`;
    })
    .join("\n");

  const xml = `<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom">
  <channel>
    <title>Codex — Latest Stories &amp; Novels</title>
    <link>${SITE_URL}</link>
    <description>Discover new stories, novels, interactive fiction, and audio stories on Codex.</description>
    <language>en</language>
    <atom:link href="${SITE_URL}/feed.xml" rel="self" type="application/rss+xml" />
    <lastBuildDate>${new Date().toUTCString()}</lastBuildDate>
${itemsXml}
  </channel>
</rss>`;

  return new Response(xml, {
    headers: {
      "Content-Type": "application/rss+xml; charset=utf-8",
      "Cache-Control": "public, s-maxage=900, stale-while-revalidate=1800",
    },
  });
}
