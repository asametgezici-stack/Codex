import type { Metadata } from "next";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";
import { ContactClient } from "./ContactClient";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("contact", "Contact & Support");
  const description = t(
    "contactCodexTeamDesc",
    "Share your feedback, feature ideas, or technical issues with the Codex support team."
  );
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

export default function ContactPage() {
  return <ContactClient />;
}
