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
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const updatedLabel = new Intl.DateTimeFormat(locale, {
    month: "long",
    year: "numeric",
  }).format(new Date());

  const rules = [
    {
      id: "safety",
      num: "01",
      title: t("webRule1Title", "1. Respectful Communication & Safety"),
      body: t(
        "webRule1Body",
        "Hate speech, harassment, threats and unauthorized sharing of personal information are strictly prohibited in discussions, comments and messaging channels."
      ),
    },
    {
      id: "copyright",
      num: "02",
      title: t("webRule2Title", "2. Copyright & Original Content"),
      body: t(
        "webRule2Body",
        "Copying works belonging to other authors without permission or publishing them as your own will result in account termination. Share only content you hold rights to."
      ),
    },
    {
      id: "age-rating",
      num: "03",
      title: t("webRule3Title", "3. Age Rating (+18) Labeling"),
      body: t(
        "webRule3Body",
        "Selecting the mature rating (+18) option is mandatory for stories containing adult or sensitive themes."
      ),
    },
    {
      id: "spam",
      num: "04",
      title: t("webRule4Title", "4. Spam & Manipulation"),
      body: t(
        "webRule4Body",
        "Automated bot usage, fake engagement, misleading links and commercial spam will be removed."
      ),
    },
    {
      id: "impersonation",
      num: "05",
      title: t("webRule5Title", "5. Impersonation & Unique Identity"),
      body: t(
        "webRule5Body",
        "Every Codex member holds a unique @username. Impersonating other authors, public figures, or official Codex accounts (@codex, @admin, @support) results in immediate suspension."
      ),
    },
  ];

  return (
    <div className="mx-auto max-w-[1100px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <header className="relative overflow-hidden rounded-[24px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-9 border border-white/10">
        <div className="pointer-events-none absolute -right-12 -top-12 h-44 w-44 rounded-full border-[18px] border-[var(--signal-coral)]/22" />
        <div className="relative space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <span className="inline-flex items-center rounded-[8px] border border-[var(--signal-coral)]/45 bg-[var(--signal-coral)]/20 px-2.5 py-1 folio-mono text-[11px] font-bold text-[var(--signal-coral)]">
              {t("webRulesBadge", "GUIDELINES")}
            </span>
            <span className="folio-mono text-[11px] opacity-70">{updatedLabel}</span>
          </div>
          <h1 className="folio-display text-3xl sm:text-4xl font-black tracking-tight">
            {t("webRules", "Community Guidelines")}
          </h1>
          <p className="max-w-2xl text-sm opacity-80 leading-relaxed">
            {t("webRulesMetaDesc", "Codex community standards and safety rules.")}
          </p>
        </div>
      </header>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        <aside className="lg:col-span-4 lg:sticky lg:top-24 space-y-4">
          <nav className="folio-bento p-5 space-y-3">
            <div className="folio-mono text-[10.5px] font-bold uppercase tracking-wider text-ink-muted">
              {t("contents", "Contents")}
            </div>
            <ul className="space-y-1.5">
              {rules.map((r) => (
                <li key={r.id}>
                  <a
                    href={`#${r.id}`}
                    className="flex items-start gap-2.5 rounded-[10px] px-2.5 py-2 text-xs font-semibold text-ink-secondary hover:bg-elevated hover:text-coral transition-colors"
                  >
                    <span className="folio-mono text-[10.5px] font-bold text-coral shrink-0">
                      {r.num}
                    </span>
                    <span className="leading-snug">{r.title}</span>
                  </a>
                </li>
              ))}
            </ul>
          </nav>

          <div className="folio-bento p-4 flex flex-wrap gap-2">
            <Link prefetch={false} href="/explore" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              ← {t("webBackToExplore", "Back to Explore")}
            </Link>
            <Link prefetch={false} href="/privacy" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              {t("webPrivacy", "Privacy Policy")}
            </Link>
            <Link prefetch={false} href="/terms" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              {t("webTerms", "Terms of Service")}
            </Link>
            <Link prefetch={false} href="/help" className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs">
              {t("helpSupport", "Help & Support")}
            </Link>
          </div>
        </aside>

        <article className="lg:col-span-8 space-y-4">
          {rules.map((r) => (
            <section
              key={r.id}
              id={r.id}
              className="scroll-mt-24 folio-bento p-6 space-y-2.5"
            >
              <div className="flex items-center gap-3">
                <span className="inline-flex h-7 w-7 items-center justify-center rounded-lg bg-[var(--signal-coral)]/12 folio-mono text-xs font-extrabold text-coral shrink-0">
                  {r.num}
                </span>
                <h2 className="folio-display text-lg font-bold text-ink-primary">
                  {r.title}
                </h2>
              </div>
              <p className="text-sm leading-relaxed text-ink-secondary">{r.body}</p>
            </section>
          ))}
        </article>
      </div>
    </div>
  );
}
