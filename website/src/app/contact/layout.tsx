import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("webContact", "Contact & Support").trim();
  const description = t("webHelpMetaDesc", "Reach the Codex support team for help, partnerships, or feedback.").trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/contact", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/contact`,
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
