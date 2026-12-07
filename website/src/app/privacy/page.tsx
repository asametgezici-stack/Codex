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
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  return (
    <div className="mx-auto max-w-[880px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <article className="folio-bento p-8 space-y-6">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <span className="folio-badge folio-badge-petrol">
            {t("webPrivacyBadge", "PRIVACY")}
          </span>
          <span className="folio-mono text-[11px] font-semibold text-ink-muted">
            {t("legalLastUpdated2026", "Last Updated: December 2026")}
          </span>
        </div>

        <h1 className="folio-display text-3xl font-bold">
          {t("webPrivacy", "Privacy Policy")}
        </h1>

        <p className="text-sm leading-relaxed text-ink-secondary">
          {t(
            "webPrivacyIntro",
            "The Codex platform securely processes core platform data such as user account identity, selected language preference and reading lists on Firebase Authentication and Cloud Firestore infrastructure."
          )}
        </p>

        <div className="space-y-4 text-sm leading-relaxed text-ink-secondary">
          <div className="folio-bento-elevated p-5 space-y-1.5">
            <h2 className="folio-display text-base font-bold text-ink-primary">
              {t("webPrivacyAuthDataTitle", "Sign-In & Identity Security:")}
            </h2>
            <p>
              {t(
                "webPrivacyAuthDataBody",
                "Codex supports Sign in with Apple, Google Sign-In, and Email/Password authentication. Your email address and date of birth (used solely for 13+ age verification) are isolated inside a private subcollection (private/account) inaccessible to other users or search engines. Usernames are protected by a globally unique registry (@username) with a 14-day change cooldown."
              )}
            </p>
          </div>

          <div className="folio-bento-elevated p-5 space-y-1.5">
            <h2 className="folio-display text-base font-bold text-ink-primary">
              {t("webPrivacyAccountTitle", "Account Information:")}
            </h2>
            <p>
              {t(
                "webPrivacyAccountBody",
                "Your email address and private account records are stored separately from public profile documents in the private subcollection and are not publicly visible."
              )}
            </p>
          </div>

          <div className="folio-bento-elevated p-5 space-y-1.5">
            <h2 className="folio-display text-base font-bold text-ink-primary">
              {t(
                "webPrivacyContentSeoTitle",
                "Public Content vs. Private Drafts & Search Engines:"
              )}
            </h2>
            <p>
              {t(
                "webPrivacyContentSeoBody",
                "Published stories, public discussions, book clubs, and public author profiles on codexstories.com may be indexed by search engines (Google, Bing, Yahoo, DuckDuckGo, Safari/Apple, Yandex) including via IndexNow. Unpublished drafts, scheduled stories before release, direct messages, libraries, wallets, and settings are strictly protected and marked noindex."
              )}
            </p>
          </div>

          <div className="folio-bento-elevated p-5 space-y-1.5">
            <h2 className="folio-display text-base font-bold text-ink-primary">
              {t("webPrivacyCookiesTitle", "Cookies & Local Storage:")}
            </h2>
            <p>
              {t(
                "webPrivacyCookiesBody",
                "Language selection (codex_locale), theme preference (codex_theme) and reading appearance settings are stored in your browser to preserve your experience."
              )}
            </p>
          </div>

          <div className="folio-bento-elevated p-5 space-y-1.5">
            <h2 className="folio-display text-base font-bold text-ink-primary">
              {t(
                "webPrivacyRightsTitle",
                "Your Rights (KVKK & GDPR) & Data Controller:"
              )}
            </h2>
            <p>
              {t(
                "webPrivacyRightsBody",
                "Operated by Biyomedit Studio (codexstories.com). Under KVKK and GDPR, you have the right to access, correct, export, or permanently erase your personal data at any time. Contact hello@codexstories.com for any data inquiry."
              )}
            </p>
          </div>

          <div className="folio-bento-elevated p-5 space-y-1.5">
            <h2 className="folio-display text-base font-bold text-ink-primary">
              {t("webPrivacyDeleteTitle", "Right to Delete Account:")}
            </h2>
            <p>
              {t(
                "webPrivacyDeleteBody",
                "You can permanently delete your account and all associated content at any time from"
              )}{" "}
              <Link href="/settings" className="text-coral font-semibold hover:underline">
                {t("settings", "Settings")}
              </Link>
              .
            </p>
          </div>
        </div>

        <div className="pt-2 flex flex-wrap gap-3">
          <Link href="/terms" className="folio-btn folio-btn-outline">
            {t("webTerms", "Terms of Service")}
          </Link>
          <Link href="/rules" className="folio-btn folio-btn-outline">
            {t("webRules", "Community Guidelines")}
          </Link>
          <Link href="/contact" className="folio-btn folio-btn-coral">
            {t("webContact", "Contact & Support")}
          </Link>
        </div>
      </article>
    </div>
  );
}
