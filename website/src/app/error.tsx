"use client";

import { useEffect } from "react";
import Link from "next/link";
import { AlertTriangle, Home, RotateCcw } from "lucide-react";
import { useI18n } from "@/components/LocaleProvider";

export default function ErrorPage({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  const { t } = useI18n();

  useEffect(() => {
    console.error("App route error:", error);
  }, [error]);

  return (
    <div className="min-h-[68vh] flex items-center justify-center px-4 py-16">
      <div className="w-full max-w-md folio-card p-8 text-center space-y-5">
        <div className="inline-flex items-center justify-center h-14 w-14 rounded-2xl bg-[var(--signal-coral)]/12 border border-coral/30 mx-auto">
          <AlertTriangle className="h-6 w-6 text-coral" />
        </div>
        <div className="space-y-2">
          <h1 className="folio-display text-xl font-extrabold text-ink-primary">
            {t("unknownError", "An error occurred, please try again.")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webNotFoundDesc",
              "The story, profile, or page you are looking for may have moved or been removed."
            )}
          </p>
        </div>
        <div className="flex flex-wrap items-center justify-center gap-2.5 pt-1">
          <button
            type="button"
            onClick={reset}
            className="folio-btn folio-btn-coral !px-5 !py-2.5 !text-xs cursor-pointer"
          >
            <RotateCcw className="h-4 w-4" />
            {t("webTryAgainBtn", "Try Again")}
          </button>
          <Link prefetch={false} href="/" className="folio-btn folio-btn-outline !px-5 !py-2.5 !text-xs">
            <Home className="h-4 w-4" />
            {t("webBackToHome", "Back to Home")}
          </Link>
        </div>
      </div>
    </div>
  );
}
