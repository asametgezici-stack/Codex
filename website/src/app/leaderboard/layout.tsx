import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("leaderboard", "Leaderboard — Top Authors & Stories").trim();
  const description = t("homeTopTenStageSub", "Discover the top stories and most active writers across Codex.").trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/leaderboard", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/leaderboard`,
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
