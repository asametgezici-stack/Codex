import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("foundingAuthorHeroTitle", "Become a Verified Founding Author").trim();
  const description = t(
    "foundingAuthorHeroDesc",
    "Join Codex's first 100 verified authors. Keep 100% of post-store & tax net revenue with 0% Codex platform commission, enjoy an ad-free experience, and carry a permanent Founding Author seal on your profile."
  ).trim();
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/founding-author", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/founding-author`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default function FoundingAuthorLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return children;
}
