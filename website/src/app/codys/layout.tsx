import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("codyTitle", "Cody's — Visual Story Quotes & Moments").trim();
  const description = t("homeCodysReelsSub", "Swipeable story moments and visual quotes from the Codex community.").trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/codys", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/codys`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default function PublicHubLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return children;
}
