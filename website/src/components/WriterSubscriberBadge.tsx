"use client";

import React from "react";
import { HeartHandshake } from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";

interface WriterSubscriberBadgeProps {
  targetUserId?: string | null;
  size?: "xs" | "sm" | "md";
  className?: string;
}

/**
 * Writer-only subscriber badge.
 *
 * Strictly visible ONLY when the currently signed-in user IS the writer to whom
 * `targetUserId` holds an active, unexpired writer subscription.
 * Invisible to everyone else so reader names never accumulate multiple writer badges.
 */
export function WriterSubscriberBadge({
  targetUserId,
  size = "xs",
  className = "",
}: WriterSubscriberBadgeProps) {
  const { user, myActiveSubscriberIds } = useAuth();
  const { t } = useI18n();

  if (!user || !targetUserId || targetUserId === user.uid) return null;
  if (!myActiveSubscriberIds.has(targetUserId)) return null;

  const label = t("subYourSubscriberLabel", "Your Subscriber");
  const tooltip = t(
    "subYourSubscriberTooltip",
    "This reader is actively subscribed to you (visible only to you)."
  );

  const sizeClass =
    size === "md"
      ? "px-2.5 py-1 text-xs gap-1.5"
      : size === "sm"
        ? "px-2 py-0.5 text-[11px] gap-1"
        : "px-1.5 py-0.5 text-[10px] gap-1";

  const iconClass =
    size === "md" ? "h-3.5 w-3.5" : size === "sm" ? "h-3 w-3" : "h-2.5 w-2.5";

  return (
    <span
      title={tooltip}
      aria-label={label}
      className={`inline-flex items-center rounded-full border border-emerald-500/40 bg-emerald-500/12 font-bold text-emerald-700 dark:text-emerald-300 shrink-0 ${sizeClass} ${className}`}
    >
      <HeartHandshake className={`${iconClass} shrink-0`} />
      <span>{label}</span>
    </span>
  );
}
