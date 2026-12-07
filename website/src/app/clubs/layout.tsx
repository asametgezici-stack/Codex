import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("bookClubs", "Book Clubs — Read Together on Codex").trim();
  const description = t("bookClubsDesc", "Join literary book clubs, discuss chapters, and read together on Codex.").trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/clubs", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/clubs`,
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
