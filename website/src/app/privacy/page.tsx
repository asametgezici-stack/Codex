import type { Metadata } from "next";
import Link from "next/link";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { buildHreflangAlternates, buildOpenGraph, buildTwitterCard } from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("webPrivacy", "Privacy Policy");
  const description = t(
    "webPrivacyMetaDesc",
    "Codex personal data security and privacy policy."
  );
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/privacy", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/privacy`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default async function PrivacyPage() {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const updatedLabel = new Intl.DateTimeFormat(locale, {
    month: "long",
    year: "numeric",
  }).format(new Date());

  const sections = [
    {
      id: "auth-security",
      num: "01",
      title: t("webPrivacyAuthDataTitle", "Sign-In & Identity Security"),
      body: t(
        "webPrivacyAuthDataBody",
        "Codex supports Sign in with Apple, Google Sign-In, and Email/Password authentication. Your email address and date of birth (used solely for 13+ age verification) are isolated inside a private subcollection (private/account) inaccessible to other users or search engines. Usernames are protected by a globally unique registry (@username) with a 14-day change cooldown."
      ),
    },
    {
      id: "account-info",
      num: "02",
      title: t("webPrivacyAccountTitle", "Account Information"),
      body: t(
        "webPrivacyAccountBody",
        "Your email address and private account records are stored separately from public profile documents in the private subcollection and are not publicly visible."
      ),
    },
    {
      id: "public-vs-private",
      num: "03",
      title: t(
        "webPrivacyContentSeoTitle",
        "Public Content vs. Private Drafts & Search Engines"
      ),
      body: t(
        "webPrivacyContentSeoBody",
        "Published stories, public discussions, book clubs, and public author profiles on codexstories.com may be indexed by search engines (Google, Bing, Yahoo, DuckDuckGo, Safari/Apple, Yandex) including via IndexNow. Unpublished drafts, scheduled stories before release, direct messages, libraries, wallets, and settings are strictly protected and marked noindex."
      ),
    },
    {
      id: "cookies",
      num: "04",
      title: t("webPrivacyCookiesTitle", "Cookies & Local Storage"),
      body: t(
        "webPrivacyCookiesBody",
        "Language selection (codex_locale), theme preference (codex_theme) and reading appearance settings are stored in your browser to preserve your experience."
      ),
    },
    {
      id: "rights",
      num: "05",
      title: t("webPrivacyRightsTitle", "Your Rights (KVKK & GDPR) & Data Controller"),
      body: t(
        "webPrivacyRightsBody",
        "Operated by Biyomedit Studio (codexstories.com). Under KVKK and GDPR, you have the right to access, correct, export, or permanently erase your personal data at any time. Contact hello@codexstories.com for any data inquiry."
      ),
    },
    {
      id: "delete-account",
      num: "06",
      title: t("webPrivacyDeleteTitle", "Right to Delete Account"),
      body: t(
        "webPrivacyDeleteBody",
        "You can permanently delete your account and all associated content at any time from Settings."
      ),
      settingsLink: true,
    },
  ];

  return (
    <div className="mx-auto max-w-[1100px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Folio Hero */}
      <header className="relative overflow-hidden rounded-[24px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] p-7 sm:p-9 border border-white/10">
        <div className="pointer-events-none absolute -right-12 -top-12 h-44 w-44 rounded-full border-[18px] border-[var(--petrol-teal)]/25" />
        <div className="relative space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <span className="inline-flex items-center rounded-[8px] border border-[var(--petrol-teal)]/45 bg-[var(--petrol-teal)]/20 px-2.5 py-1 folio-mono text-[11px] font-bold text-teal-300">
              {t("webPrivacyBadge", "PRIVACY")}
            </span>
            <span className="folio-mono text-[11px] opacity-70">{updatedLabel}</span>
          </div>
          <h1 className="folio-display text-3xl sm:text-4xl font-black tracking-tight">
            {t("webPrivacy", "Privacy Policy")}
          </h1>
          <p className="max-w-2xl text-sm opacity-80 leading-relaxed">
            {t(
              "webPrivacyIntro",
              "The Codex platform securely processes core platform data such as user account identity, selected language preference and reading lists on Firebase Authentication and Cloud Firestore infrastructure."
            )}
          </p>
        </div>
      </header>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Sticky Table of Contents Sidebar */}
        <aside className="lg:col-span-4 lg:sticky lg:top-24 space-y-4">
          <nav className="folio-bento p-5 space-y-3">
            <div className="folio-mono text-[10.5px] font-bold uppercase tracking-wider text-ink-muted">
              {t("contents", "Contents")}
            </div>
            <ul className="space-y-1.5">
              {sections.map((s) => (
                <li key={s.id}>
                  <a
                    href={`#${s.id}`}
                    className="flex items-start gap-2.5 rounded-[10px] px-2.5 py-2 text-xs font-semibold text-ink-secondary hover:bg-elevated hover:text-coral transition-colors"
                  >
                    <span className="folio-mono text-[10.5px] font-bold text-coral shrink-0">
                      {s.num}
                    </span>
                    <span className="leading-snug">{s.title}</span>
                  </a>
                </li>
              ))}
            </ul>
          </nav>

          <div className="folio-bento p-4 flex flex-wrap gap-2">
            <Link prefetch={false} href="/terms" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              {t("webTerms", "Terms of Service")}
            </Link>
            <Link prefetch={false} href="/rules" className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs">
              {t("webRules", "Community Guidelines")}
            </Link>
            <Link prefetch={false} href="/help" className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs">
              {t("helpSupport", "Help & Support")}
            </Link>
          </div>
        </aside>

        {/* Numbered Folio Cards */}
        <article className="lg:col-span-8 space-y-4">
          {sections.map((s) => (
            <section
              key={s.id}
              id={s.id}
              className="scroll-mt-24 folio-bento p-6 space-y-2.5"
            >
              <div className="flex items-center gap-3">
                <span className="inline-flex h-7 w-7 items-center justify-center rounded-lg bg-[var(--signal-coral)]/12 folio-mono text-xs font-extrabold text-coral shrink-0">
                  {s.num}
                </span>
                <h2 className="folio-display text-lg font-bold text-ink-primary">
                  {s.title}
                </h2>
              </div>
              <p className="text-sm leading-relaxed text-ink-secondary">
                {s.body}
                {s.settingsLink && (
                  <>
                    {" "}
                    <Link
                      prefetch={false}
                      href="/settings"
                      className="text-coral font-semibold hover:underline"
                    >
                      {t("settings", "Settings")} →
                    </Link>
                  </>
                )}
              </p>
            </section>
          ))}
        </article>
      </div>
    </div>
  );
}
