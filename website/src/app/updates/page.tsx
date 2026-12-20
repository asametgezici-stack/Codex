import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { runFirestoreQuery } from "@/lib/firestore-rest";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import {
  buildHreflangAlternates,
  buildOpenGraph,
  buildTwitterCard,
} from "@/lib/seo";
import {
  UpdatesFeedClient,
  type WebPlatformAnnouncement,
} from "@/components/UpdatesFeedClient";

export const revalidate = 600;

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("updatesTitle", "Updates & News");
  const description = t(
    "updatesSubtitle",
    "Official Codex platform updates, new features, release notes, and community announcements in 60 languages."
  );
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/updates", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/updates`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

function toStringMap(raw: unknown): Record<string, string> {
  const out: Record<string, string> = {};
  if (raw && typeof raw === "object" && !Array.isArray(raw)) {
    for (const [k, v] of Object.entries(raw as Record<string, unknown>)) {
      if (typeof v === "string" && v.trim()) {
        out[k.toLowerCase()] = v;
      }
    }
  }
  return out;
}

function toMillis(raw: unknown): number {
  if (typeof raw === "number" && Number.isFinite(raw)) return raw;
  if (typeof raw === "string") {
    const parsed = Date.parse(raw);
    if (!Number.isNaN(parsed)) return parsed;
  }
  if (raw instanceof Date) return raw.getTime();
  return Date.now();
}

export default async function UpdatesPage() {
  const rows = await runFirestoreQuery({
    collectionId: "platform_announcements",
    wheres: [{ field: "isPublished", op: "EQUAL", value: true }],
    orderBy: [{ field: "createdAt", direction: "DESCENDING" }],
    limit: 25,
    revalidateSeconds: 600,
  }).catch(() => []);

  const items: WebPlatformAnnouncement[] = rows
    .map((r) => {
      const d = r.data || {};
      const rawCat = String(d.category || "update").toLowerCase();
      const category = (
        ["update", "feature", "news", "maintenance"].includes(rawCat)
          ? rawCat
          : "update"
      ) as WebPlatformAnnouncement["category"];
      return {
        id: r.id,
        title: String(d.title || ""),
        body: String(d.body || ""),
        sourceLang: String(d.sourceLang || "tr").toLowerCase(),
        category,
        versionTag:
          typeof d.versionTag === "string" && d.versionTag.trim()
            ? d.versionTag.trim()
            : undefined,
        imageUrl:
          typeof d.imageUrl === "string" && d.imageUrl.trim()
            ? d.imageUrl.trim()
            : undefined,
        actionUrl:
          typeof d.actionUrl === "string" && d.actionUrl.trim()
            ? d.actionUrl.trim()
            : undefined,
        actionLabel:
          typeof d.actionLabel === "string" && d.actionLabel.trim()
            ? d.actionLabel.trim()
            : undefined,
        titles: toStringMap(d.titles),
        bodies: toStringMap(d.bodies),
        actionLabels: toStringMap(d.actionLabels),
        isPinned: d.isPinned === true,
        createdAtMs: toMillis(d.createdAt),
      };
    })
    .sort((a, b) => {
      if (a.isPinned !== b.isPinned) return a.isPinned ? -1 : 1;
      return b.createdAtMs - a.createdAtMs;
    });

  return <UpdatesFeedClient items={items} />;
}
