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
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const updatedLabel = new Intl.DateTimeFormat(locale, {
    month: "long",
    year: "numeric",
  }).format(new Date());

  const clauses = [
    {
      id: "acceptance",
      num: "01",
      title: t("webTerms", "Terms of Service"),
      body: t(
        "webTermsPara1",
        "By using the Codex website and mobile apps, you agree to comply with all content rules, intellectual property rights and community guidelines published on the platform."
      ),
    },
    {
      id: "intellectual-property",
      num: "02",
      title: t("webRule2Title", "Copyright & Original Content"),
      body: t(
        "webTermsPara2",
        "Stories, comments and discussions shared on the platform are the responsibility of their respective authors. Authors retain intellectual property rights to their published works."
      ),
    },
    {
      id: "purchases",
      num: "03",
      title: t("monetizationAndResponsibilities", "Coins, Subscriptions & Purchases"),
      body: t(
        "webTermsPara3",
        "In-app purchases (Coins / Subscriptions) are governed by the respective app store (App Store / Google Play) terms. Deleting your account does not automatically cancel active store subscriptions; manage them via your store account settings."
      ),
    },
    {
      id: "platform-features",
      num: "04",
      title: t("webRule5Title", "Platform Features & Unique Handles"),
      body: t(
        "webTermsPara4",
        "Platform Features & Unique Handles: Codex provides Written Stories, Interactive Branching Stories, Audio Stories, Scheduled Publishing, Quote Studio, Cody's visual teasers, Co-Author Duet Mode, and 60-language access across codexstories.com and mobile apps. Impersonating official accounts (such as @codex) or attempting to manipulate rankings, coins, or engagement is strictly prohibited."
      ),
    },
    {
      id: "age-and-contact",
      num: "05",
      title: t("contact", "Age Requirement (13+) & Legal Contact"),
      body: t(
        "webTermsPara5",
        "Age Requirement (13+) & Contact: You must be at least 13 years old to create an account. For copyright (DMCA), legal notices, or support, contact Biyomedit Studio at hello@codexstories.com."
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
              {t("webTermsBadge", "LEGAL")}
            </span>
            <span className="folio-mono text-[11px] opacity-70">{updatedLabel}</span>
          </div>
          <h1 className="folio-display text-3xl sm:text-4xl font-black tracking-tight">
            {t("webTerms", "Terms of Service")}
          </h1>
          <p className="max-w-2xl text-sm opacity-80 leading-relaxed">
            {t(
              "webTermsMetaDesc",
              "Codex terms of use and legal responsibility notice."
            )}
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
              {clauses.map((c) => (
                <li key={c.id}>
                  <a
                    href={`#${c.id}`}
                    className="flex items-start gap-2.5 rounded-[10px] px-2.5 py-2 text-xs font-semibold text-ink-secondary hover:bg-elevated hover:text-coral transition-colors"
                  >
                    <span className="folio-mono text-[10.5px] font-bold text-coral shrink-0">
                      {c.num}
                    </span>
                    <span className="leading-snug">{c.title}</span>
                  </a>
                </li>
              ))}
            </ul>
          </nav>

          <div className="folio-bento p-4 flex flex-wrap gap-2">
            <Link prefetch={false} href="/privacy" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              {t("webPrivacy", "Privacy Policy")}
            </Link>
            <Link prefetch={false} href="/rules" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              {t("webRules", "Community Guidelines")}
            </Link>
            <Link prefetch={false} href="/contact" className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs">
              {t("webContact", "Contact & Support")}
            </Link>
          </div>
        </aside>

        <article className="lg:col-span-8 space-y-4">
          {clauses.map((c) => (
            <section
              key={c.id}
              id={c.id}
              className="scroll-mt-24 folio-bento p-6 space-y-2.5"
            >
              <div className="flex items-center gap-3">
                <span className="inline-flex h-7 w-7 items-center justify-center rounded-lg bg-[var(--signal-coral)]/12 folio-mono text-xs font-extrabold text-coral shrink-0">
                  {c.num}
                </span>
                <h2 className="folio-display text-lg font-bold text-ink-primary">
                  {c.title}
                </h2>
              </div>
              <p className="text-sm leading-relaxed text-ink-secondary">{c.body}</p>
            </section>
          ))}
        </article>
      </div>
    </div>
  );
}
