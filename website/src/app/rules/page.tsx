import type { Metadata } from "next";
import Link from "next/link";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("webRules", "Community Guidelines");
  const description = t("webRulesMetaDesc", "Codex community standards and safety rules.");
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/rules", true),
    openGraph: buildOpenGraph({ title, description, url: `${SITE_URL}/rules`, locale }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default async function RulesPage() {
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  const rules = [
    {
      title: t("webRule1Title", "1. Respectful Communication & Safety"),
      body: t(
        "webRule1Body",
        "Hate speech, harassment, threats and unauthorized sharing of personal information are strictly prohibited in discussions, comments and messaging channels."
      ),
    },
    {
      title: t("webRule2Title", "2. Copyright & Original Content"),
      body: t(
        "webRule2Body",
        "Copying works belonging to other authors without permission or publishing them as your own will result in account termination. Share only content you hold rights to."
      ),
    },
    {
      title: t("webRule3Title", "3. Age Rating (+18) Labeling"),
      body: t(
        "webRule3Body",
        "Selecting the mature rating (+18) option is mandatory for stories containing adult or sensitive themes."
      ),
    },
    {
      title: t("webRule4Title", "4. Spam & Manipulation"),
      body: t(
        "webRule4Body",
        "Automated bot usage, fake engagement, misleading links and commercial spam will be removed."
      ),
    },
    {
      title: t("webRule5Title", "5. Impersonation & Unique Identity"),
      body: t(
        "webRule5Body",
        "Every Codex member holds a unique @username. Impersonating other authors, public figures, or official Codex accounts (@codex, @admin, @support) results in immediate suspension."
      ),
    },
  ];

  return (
    <div className="mx-auto max-w-[880px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-8 space-y-6">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <span className="folio-badge folio-badge-coral">
            {t("webRulesBadge", "GUIDELINES")}
          </span>
          <span className="folio-mono text-[11px] font-semibold text-ink-muted">
            {t("legalLastUpdated2026", "Last Updated: December 2026")}
          </span>
        </div>
        <h1 className="folio-display text-3xl font-bold">
          {t("webRules", "Community Guidelines")}
        </h1>
        <div className="space-y-4">
          {rules.map((r) => (
            <div key={r.title} className="folio-bento-elevated p-5 space-y-1.5">
              <h2 className="folio-display text-lg font-bold">{r.title}</h2>
              <p className="text-sm leading-relaxed text-ink-secondary">{r.body}</p>
            </div>
          ))}
        </div>
        <div className="flex flex-wrap gap-3 pt-1">
          <Link href="/explore" className="folio-btn folio-btn-outline">
            ← {t("webBackToExplore", "Back to Explore")}
          </Link>
          <Link href="/privacy" className="folio-btn folio-btn-outline">
            {t("webPrivacy", "Privacy Policy")}
          </Link>
          <Link href="/terms" className="folio-btn folio-btn-outline">
            {t("webTerms", "Terms of Service")}
          </Link>
        </div>
      </div>
    </div>
  );
}
