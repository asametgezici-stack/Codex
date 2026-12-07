import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("quoteStudioTitle", "Quote Studio — Create Story Quote Cards").trim();
  const description = t("quoteStudioSubtitle", "Design and share atmospheric quote cards from any story on Codex.").trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/quote-studio", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/quote-studio`,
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
