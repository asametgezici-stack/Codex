import type { Metadata } from "next";
import Link from "next/link";
import { BookOpen, Compass, Feather, Globe, MessageSquareText } from "lucide-react";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import {
  buildHreflangAlternates,
  buildOpenGraph,
  buildTwitterCard,
} from "@/lib/seo";

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const title = t("webAbout", "About");
  const description = t(
    "webAboutMetaDesc",
    "About Codex story reading, novel writing and literary community."
  );
  return {
    title,
    description,
    alternates: buildHreflangAlternates("/about", true),
    openGraph: buildOpenGraph({
      title,
      description,
      url: `${SITE_URL}/about`,
      locale,
    }),
    twitter: buildTwitterCard({ title, description }),
  };
}

export default async function AboutPage() {
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  return (
    <div className="mx-auto max-w-[980px] px-4 py-10 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-8 space-y-5">
        <span className="folio-badge folio-badge-coral">
          {t("webAboutBadge", "CODEX PLATFORM")}
        </span>
        <h1 className="folio-display text-3xl sm:text-4xl font-bold">
          {t(
            "webAboutHeadline",
            "Next-Generation Literary Space Connecting Readers and Writers"
          )}
        </h1>
        <p className="text-base leading-relaxed text-ink-secondary">
          {t(
            "webAboutIntro",
            "Codex is an independent story platform bringing together novels, short stories, audio narrations and reader-writer discussions across 60 languages. Web and mobile (iOS & Android) apps run in real time on the same infrastructure."
          )}
        </p>
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 pt-3">
          <div className="folio-bento-elevated p-5 space-y-2">
            <BookOpen className="h-5 w-5 text-coral" />
            <h2 className="folio-display text-lg font-bold">
              {t("webAboutCard1Title", "Focused Reading Room")}
            </h2>
            <p className="text-sm text-ink-secondary">
              {t(
                "webAboutCard1Body",
                "With Limestone, Sepia and Obsidian themes, every book and chapter can be read fast via direct shareable URLs."
              )}
            </p>
          </div>
          <div className="folio-bento-elevated p-5 space-y-2">
            <Feather className="h-5 w-5 text-petrol" />
            <h2 className="folio-display text-lg font-bold">
              {t("webStudio", "Writer Studio")}
            </h2>
            <p className="text-sm text-ink-secondary">
              {t(
                "webAboutCard2Body",
                "Writers can publish works, manage chapters, and create story worlds and character notes."
              )}
            </p>
          </div>
          <div className="folio-bento-elevated p-5 space-y-2">
            <Globe className="h-5 w-5 text-coral" />
            <h2 className="folio-display text-lg font-bold">
              {t("webAboutCard3Title", "Access in 60 Languages")}
            </h2>
            <p className="text-sm text-ink-secondary">
              {t(
                "webAboutCard3Body",
                "Automatically detects your browser language and switches the entire interface within seconds."
              )}
            </p>
          </div>
          <div className="folio-bento-elevated p-5 space-y-2">
            <MessageSquareText className="h-5 w-5 text-petrol" />
            <h2 className="folio-display text-lg font-bold">
              {t("webAboutCard4Title", "Live Community")}
            </h2>
            <p className="text-sm text-ink-secondary">
              {t(
                "webAboutCard4Body",
                "Keep interacting through book clubs, discussion threads, messaging channels and weekly leaderboards."
              )}
            </p>
          </div>
        </div>
        <div className="flex flex-wrap gap-3 pt-4">
          <Link prefetch={false} href="/explore" className="folio-btn folio-btn-coral">
            <Compass className="h-4 w-4" />
            <span>{t("webExploreStories", "Explore Stories")}</span>
          </Link>
          <Link prefetch={false} href="/help" className="folio-btn folio-btn-outline">
            <span>{t("helpSupport", "Help & Support")}</span>
          </Link>
          <Link prefetch={false} href="/privacy" className="folio-btn folio-btn-outline">
            <span>{t("webPrivacy", "Privacy Policy")}</span>
          </Link>
          <Link prefetch={false} href="/terms" className="folio-btn folio-btn-outline">
            <span>{t("webTerms", "Terms of Service")}</span>
          </Link>
          <Link prefetch={false} href="/contact" className="folio-btn folio-btn-outline">
            <span>{t("webContact", "Contact & Support")}</span>
          </Link>
        </div>
      </div>
    </div>
  );
}
