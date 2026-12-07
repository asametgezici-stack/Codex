import type { Metadata } from "next";
import Link from "next/link";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import {
  buildHreflangAlternates,
  buildOpenGraph,
  buildTwitterCard,
  safeJsonLd,
} from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("webHelpMetaTitle", "Help & Frequently Asked Questions");
  const description = t("webHelpMetaDesc", "Codex platform help center and FAQs.");
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/help", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/help`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default async function HelpPage() {
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  const faqs = [
    {
      q: t("webHelpFaq1Q", "How can I start writing a story?"),
      a: t(
        "webHelpFaq1A",
        "After signing in, go to the Studio (/studio) page from the menu to create a new story, add a cover and publish your chapters."
      ),
    },
    {
      q: t(
        "webHelpFaq2Q",
        "Are my mobile app account and library visible on the web?"
      ),
      a: t(
        "webHelpFaq2A",
        "Yes. The website and mobile apps run on the same Firebase account and database; signing in with Google, Apple or email syncs all your data."
      ),
    },
    {
      q: t("webHelpFaq3Q", "How do I change the site language?"),
      a: t(
        "webHelpFaq3A",
        "The site automatically detects your browser language; you can choose any of the 60 supported languages from the top language menu or Settings > Language & Region."
      ),
    },
    {
      q: t("webHelpFaq4Q", "How can I withdraw my earnings to my bank account?"),
      a: t(
        "webHelpFaq4A",
        "Once your balance on the Author Wallet (/wallet) page reaches the minimum threshold, you can submit a withdrawal request with your IBAN or payout details."
      ),
    },
    {
      q: t("webHelpFaq5Q", "Can I use Quote Studio and Scheduled Publishing?"),
      a: t(
        "webHelpFaq5A",
        "Yes! Open Quote Studio from the Explore navigation menu to design shareable quote cards from any published story on Codex. In Writer Studio, choose 'Publish Later' to schedule stories for automatic publication at your chosen date and time."
      ),
    },
  ];

  const faqJsonLd = {
    "@context": "https://schema.org",
    "@type": "FAQPage",
    mainEntity: faqs.map((f) => ({
      "@type": "Question",
      name: f.q,
      acceptedAnswer: {
        "@type": "Answer",
        text: f.a,
      },
    })),
  };

  return (
    <div className="mx-auto max-w-[900px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: safeJsonLd(faqJsonLd) }}
      />
      <div className="folio-bento p-8 space-y-6">
        <span className="folio-badge folio-badge-coral">
          {t("webHelpCenterBadge", "HELP CENTER")}
        </span>
        <h1 className="folio-display text-3xl font-bold">
          {t("webHelpHeading", "Frequently Asked Questions")}
        </h1>
        <div className="space-y-4">
          {faqs.map((f) => (
            <div key={f.q} className="folio-bento-elevated p-5 space-y-1.5">
              <h2 className="folio-display text-base font-bold">{f.q}</h2>
              <p className="text-sm text-ink-secondary leading-relaxed">{f.a}</p>
            </div>
          ))}
        </div>
        <div className="pt-2">
          <Link href="/contact" className="folio-btn folio-btn-coral">
            {t("webHelpSendMessage", "Message the Team")}
          </Link>
        </div>
      </div>
    </div>
  );
}
