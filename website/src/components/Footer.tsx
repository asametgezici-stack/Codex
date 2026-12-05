"use client";

import Link from "next/link";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";

export function Footer() {
  const { t } = useI18n();

  return (
    <footer className="mt-20 border-t border-border-subtle bg-card">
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
                "Hikayeleri, romanları ve edebiyat tartışmalarını hızlı ve gerçek bir web deneyimiyle keşfet."
              )}
            </p>
          </div>

          <div className="md:col-span-2 space-y-2.5">
            <div className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
              {t("explore", "Keşfet")}
            </div>
            <ul className="space-y-2 text-sm text-ink-secondary">
              <li>
                <Link href="/explore" className="hover:text-coral transition-colors">
                  {t("explore", "Keşfet")}
                </Link>
              </li>
              <li>
                <Link href="/codys" className="hover:text-coral transition-colors">
                  {t("codyTitle", "Cody's")}
                </Link>
              </li>
              <li>
                <Link href="/leaderboard" className="hover:text-coral transition-colors">
                  {t("leaderboard", "Liderlik")}
                </Link>
              </li>
              <li>
                <Link href="/discussions" className="hover:text-coral transition-colors">
                  {t("discussionTitle", "Tartışmalar")}
                </Link>
              </li>
            </ul>
          </div>

          <div className="md:col-span-3 space-y-2.5">
            <div className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
              {t("writerPortal", "Platform")}
            </div>
            <ul className="space-y-2 text-sm text-ink-secondary">
              <li>
                <Link href="/studio" className="hover:text-coral transition-colors">
                  {t("webStudio", "Yazarlık Stüdyosu")}
                </Link>
              </li>
              <li>
                <Link href="/clubs" className="hover:text-coral transition-colors">
                  {t("webBookClubs", "Kitap Kulüpleri")}
                </Link>
              </li>
              <li>
                <Link href="/challenges" className="hover:text-coral transition-colors">
                  {t("webChallenges", "Okuma Hedefleri")}
                </Link>
              </li>
              <li>
                <Link href="/wallet" className="hover:text-coral transition-colors">
                  {t("writerWallet", "Cüzdan")}
                </Link>
              </li>
              <li>
                <Link href="/settings" className="hover:text-coral transition-colors">
                  {t("settings", "Ayarlar")}
                </Link>
              </li>
            </ul>
          </div>

          <div className="md:col-span-3 space-y-2.5">
            <div className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
              {t("helpSupport", "Kurumsal & Destek")}
            </div>
            <ul className="space-y-2 text-sm text-ink-secondary">
              <li>
                <Link href="/about" className="hover:text-coral transition-colors">
                  {t("webAbout", "Hakkında")}
                </Link>
              </li>
              <li>
                <Link href="/rules" className="hover:text-coral transition-colors">
                  {t("webRules", "Topluluk Kuralları")}
                </Link>
              </li>
              <li>
                <Link href="/privacy" className="hover:text-coral transition-colors">
                  {t("webPrivacy", "Gizlilik Politikası")}
                </Link>
              </li>
              <li>
                <Link href="/terms" className="hover:text-coral transition-colors">
                  {t("webTerms", "Kullanım Koşulları")}
                </Link>
              </li>
              <li>
                <Link href="/contact" className="hover:text-coral transition-colors">
                  {t("webContact", "İletişim & Destek")}
                </Link>
              </li>
            </ul>
          </div>
        </div>

        <div className="mt-10 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4 border-t border-border-subtle pt-6 text-xs text-ink-muted">
          <p className="folio-mono font-semibold text-ink-secondary">
            © {new Date().getFullYear()} CODEX STORIES PLATFORM · BIYOMEDIT STUDIO
          </p>
          <p className="folio-mono text-[11px] tracking-wider uppercase text-ink-secondary">
            BIYOMEDIT STUDIO · CODEX
          </p>
        </div>
      </div>
    </footer>
  );
}
