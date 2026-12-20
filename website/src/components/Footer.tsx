"use client";

import Link from "next/link";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { AppVersionBadge } from "./AppVersionBadge";

export function Footer() {
  const { t } = useI18n();

  return (
    <footer className="mt-20 border-t border-border-subtle bg-card pb-24 lg:pb-0">
      <div className="mx-auto max-w-[1440px] px-4 py-12 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 gap-8 md:grid-cols-12">
          <div className="md:col-span-4 space-y-4">
            <div className="flex items-center gap-2.5">
              <div className="h-9 w-9 overflow-hidden rounded-[10px] border border-border-subtle bg-elevated flex items-center justify-center">
                <SafeImg src="/logo.png" alt="Codex" className="h-6 w-6 object-contain" />
              </div>
              <span className="folio-display text-lg font-bold text-ink-primary">
                CODEX
              </span>
            </div>
            <p className="max-w-md text-sm leading-relaxed text-ink-secondary">
              {t(
                "webTagline",
                "Literature's Next-Generation Reading and Writing Platform — explore new worlds, authors, and genres."
              )}
            </p>
          </div>

          <div className="md:col-span-2 space-y-2.5">
            <div className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
              {t("explore", "Explore")}
            </div>
            <ul className="space-y-2 text-sm text-ink-secondary">
              <li>
                <Link prefetch={false} href="/explore" className="hover:text-coral transition-colors">
                  {t("explore", "Explore")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/codys" className="hover:text-coral transition-colors">
                  {t("codyTitle", "Cody's")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/leaderboard" className="hover:text-coral transition-colors">
                  {t("leaderboard", "Leaderboard")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/discussions" className="hover:text-coral transition-colors">
                  {t("discussionTitle", "Discussions")}
                </Link>
              </li>
            </ul>
          </div>

          <div className="md:col-span-3 space-y-2.5">
            <div className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
              {t("webPlatformLabel", "Platform")}
            </div>
            <ul className="space-y-2 text-sm text-ink-secondary">
              <li>
                <Link prefetch={false} href="/studio" className="hover:text-coral transition-colors">
                  {t("webStudio", "Writer Studio")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/clubs" className="hover:text-coral transition-colors">
                  {t("webBookClubs", "Book Clubs")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/challenges" className="hover:text-coral transition-colors">
                  {t("webChallenges", "Reading Goals")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/wallet" className="hover:text-coral transition-colors">
                  {t("writerWallet", "Writer Wallet")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/settings" className="hover:text-coral transition-colors">
                  {t("settings", "Settings")}
                </Link>
              </li>
            </ul>
          </div>

          <div className="md:col-span-3 space-y-2.5">
            <div className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
              {t("webCorporateSupportLabel", "Legal & Support")}
            </div>
            <ul className="space-y-2 text-sm text-ink-secondary">
              <li>
                <Link prefetch={false} href="/about" className="hover:text-coral transition-colors">
                  {t("webAbout", "About")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/help" className="hover:text-coral transition-colors">
                  {t("helpSupport", "Help & Support")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/rules" className="hover:text-coral transition-colors">
                  {t("webRules", "Community Guidelines")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/privacy" className="hover:text-coral transition-colors">
                  {t("webPrivacy", "Privacy Policy")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/terms" className="hover:text-coral transition-colors">
                  {t("webTerms", "Terms of Service")}
                </Link>
              </li>
              <li>
                <Link prefetch={false} href="/contact" className="hover:text-coral transition-colors">
                  {t("webContact", "Contact & Support")}
                </Link>
              </li>
            </ul>
          </div>
        </div>

        <div className="mt-10 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4 border-t border-border-subtle pt-6 text-xs text-ink-muted">
          <p className="folio-mono font-semibold text-ink-secondary">
            © {new Date().getFullYear()} CODEX STORIES PLATFORM · BIYOMEDIT STUDIO
          </p>
          <div className="flex items-center gap-3">
            <span className="folio-mono text-[11px] tracking-wider uppercase text-ink-secondary">
              BIYOMEDIT STUDIO · CODEX
            </span>
            <span className="text-border-strong">·</span>
            <AppVersionBadge />
          </div>
        </div>
      </div>
    </footer>
  );
}
