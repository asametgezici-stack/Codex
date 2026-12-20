import Link from "next/link";
import { Compass, Home } from "lucide-react";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";

export default async function NotFound() {
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  return (
    <div className="min-h-[70vh] flex items-center justify-center px-4 py-16">
      <div className="w-full max-w-md folio-card p-8 sm:p-10 text-center space-y-5">
        <div className="inline-flex items-center justify-center h-14 w-14 rounded-2xl bg-[var(--signal-coral)]/12 border border-coral/30 mx-auto">
          <span className="folio-mono text-lg font-extrabold text-coral">404</span>
        </div>
        <div className="space-y-2">
          <h1 className="folio-display text-2xl font-extrabold text-ink-primary">
            {t("webNotFoundTitle", "Page Not Found")}
          </h1>
          <p className="text-sm text-ink-secondary leading-relaxed">
            {t(
              "webNotFoundDesc",
              "The story, profile, or page you are looking for may have moved or been removed."
            )}
          </p>
        </div>
        <div className="flex flex-wrap items-center justify-center gap-2.5 pt-2">
          <Link prefetch={false} href="/" className="folio-btn folio-btn-coral !px-5 !py-2.5 !text-xs">
            <Home className="h-4 w-4" />
            {t("webBackToHome", "Back to Home")}
          </Link>
          <Link prefetch={false} href="/explore" className="folio-btn folio-btn-outline !px-5 !py-2.5 !text-xs">
            <Compass className="h-4 w-4" />
            {t("explore", "Explore")}
          </Link>
        </div>
      </div>
    </div>
  );
}
