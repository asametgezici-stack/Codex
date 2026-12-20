"use client";

import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { useI18n } from "./LocaleProvider";

interface SectionHeaderProps {
  title: string;
  subtitle?: string;
  actionHref?: string;
  actionLabel?: string;
  accent?: "coral" | "petrol";
}

export function SectionHeader({
  title,
  subtitle,
  actionHref,
  actionLabel,
  accent = "coral",
}: SectionHeaderProps) {
  const { t } = useI18n();
  const resolvedLabel = actionLabel || t("seeAll", "See All");
  return (
    <div className="flex flex-wrap items-end justify-between gap-3">
      <div className="space-y-1">
        <div className="flex items-center gap-2.5">
          <span
            aria-hidden="true"
            className={`h-5 w-1.5 rounded-full ${
              accent === "petrol" ? "bg-[var(--petrol-teal)]" : "bg-[var(--signal-coral)]"
            }`}
          />
          <h2 className="folio-display text-xl sm:text-2xl font-bold text-ink-primary">
            {title}
          </h2>
        </div>
        {subtitle && (
          <p className="text-sm text-ink-secondary pl-4">{subtitle}</p>
        )}
      </div>

      {actionHref && (
        <Link
          prefetch={false}
          href={actionHref}
          className="inline-flex items-center gap-1.5 rounded-[10px] border border-border-subtle bg-card px-3 py-1.5 text-xs font-semibold text-ink-primary hover:border-coral transition-colors"
        >
          <span>{resolvedLabel}</span>
          <ArrowRight className="h-3.5 w-3.5 text-coral" />
        </Link>
      )}
    </div>
  );
}
