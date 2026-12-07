import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("readingChallenges", "Reading & Writing Challenges").trim();
  const description = t("readingChallengesDesc", "Set reading goals, join writing marathons, and earn achievements on Codex.").trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/challenges", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/challenges`,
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
