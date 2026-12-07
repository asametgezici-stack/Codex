import type { Metadata } from "next";
import Link from "next/link";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("webTermsMetaTitle", "Terms of Service & Legal Notice");
  const description = t(
    "webTermsMetaDesc",
    "Codex terms of use and legal responsibility notice."
  );
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/terms", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/terms`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default async function TermsPage() {
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  return (
    <div className="mx-auto max-w-[880px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <article className="folio-bento p-8 space-y-6">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <span className="folio-badge folio-badge-coral">
            {t("webTermsBadge", "LEGAL")}
          </span>
          <span className="folio-mono text-[11px] font-semibold text-ink-muted">
            {t("legalLastUpdated2026", "Last Updated: December 2026")}
          </span>
        </div>

        <h1 className="folio-display text-3xl font-bold">
          {t("webTerms", "Terms of Service")}
        </h1>

        <div className="space-y-4 text-sm leading-relaxed text-ink-secondary">
          <p>
            {t(
              "webTermsPara1",
              "By using the Codex website and mobile apps, you agree to comply with all content rules, intellectual property rights and community guidelines published on the platform."
            )}
          </p>
          <p>
            {t(
              "webTermsPara2",
              "Stories, comments and discussions shared on the platform are the responsibility of their respective authors. Authors retain intellectual property rights to their published works."
            )}
          </p>
          <p>
            {t(
              "webTermsPara3",
              "In-app purchases (Coins / Subscriptions) are governed by the respective app store (App Store / Google Play) terms. Deleting your account does not automatically cancel active store subscriptions; manage them via your store account settings."
            )}
          </p>
          <p>
            {t(
              "webTermsPara4",
              "Platform Features & Unique Handles: Codex provides Written Stories, Interactive Branching Stories, Audio Stories, Scheduled Publishing, Quote Studio, Cody's visual teasers, Co-Author Duet Mode, and 60-language access across codexstories.com and mobile apps. Impersonating official accounts (such as @codex) or attempting to manipulate rankings, coins, or engagement is strictly prohibited."
            )}
          </p>
          <p>
            {t(
              "webTermsPara5",
              "Age Requirement (13+) & Contact: You must be at least 13 years old to create an account. For copyright (DMCA), legal notices, or support, contact Biyomedit Studio at hello@codexstories.com."
            )}
          </p>
        </div>

        <div className="pt-2 flex flex-wrap gap-3">
          <Link href="/rules" className="folio-btn folio-btn-outline">
            {t("webRules", "Community Guidelines")}
          </Link>
          <Link href="/privacy" className="folio-btn folio-btn-outline">
            {t("webPrivacy", "Privacy Policy")}
          </Link>
          <Link href="/contact" className="folio-btn folio-btn-coral">
            {t("webContact", "Contact & Support")}
          </Link>
        </div>
      </article>
    </div>
  );
}
