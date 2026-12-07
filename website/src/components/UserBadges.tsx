import React from "react";
import { BadgeCheck, Crown, Star } from "lucide-react";
import { isActivePremiumUser, isPioneerMember } from "@/lib/auth-helpers";
import type { TranslateFn } from "@/lib/i18n/helpers";

export interface UserBadgesProps {
  isVerified?: boolean | null;
  isFounder?: boolean | null;
  joinIndex?: number | null;
  isPremium?: boolean | null;
  premiumExpiryDate?: unknown;
  size?: "xs" | "sm" | "md";
  showLabels?: boolean;
  className?: string;
  t?: TranslateFn;
}

const SIZE_CLASSES = {
  xs: {
    pill: "px-1.5 py-0.5 text-[10px] gap-1",
    iconOnly: "p-0.5",
    icon: "h-3 w-3",
  },
  sm: {
    pill: "px-2 py-0.5 text-[11px] gap-1",
    iconOnly: "p-1",
    icon: "h-3.5 w-3.5",
  },
  md: {
    pill: "px-2.5 py-1 text-xs gap-1.5",
    iconOnly: "p-1",
    icon: "h-4 w-4",
  },
};

const defaultTranslate: TranslateFn = (
  _key: string,
  fallback?: string,
): string => fallback || _key;

export function UserBadges({
  isVerified,
  isFounder,
  joinIndex,
  isPremium,
  premiumExpiryDate,
  size = "sm",
  showLabels = false,
  className = "",
  t = defaultTranslate,
}: UserBadgesProps) {
  const verified = isVerified === true;
  const pioneer = isPioneerMember({ isFounder, joinIndex });
  const pro = isActivePremiumUser({ isPremium, premiumExpiryDate });

  if (!verified && !pioneer && !pro) return null;

  const sizing = SIZE_CLASSES[size];
  const numericJoinIndex =
    typeof joinIndex === "number" && Number.isFinite(joinIndex) && joinIndex > 0
      ? joinIndex
      : null;

  const pioneerLabel = numericJoinIndex
    ? t("webPioneerBadgeNumbered", "Pioneer Member (#{index})").replace(
        "{index}",
        String(numericJoinIndex),
      )
    : t("pioneerBadge", "Pioneer");

  return (
    <span className={`inline-flex flex-wrap items-center gap-1.5 ${className}`}>
      {verified && (
        <span
          title={`${t("verifiedBadge", "Verified")} — ${t("verifiedBadgeDesc", "Verified Writer")}`}
          aria-label={t("verifiedBadge", "Verified")}
          className={`inline-flex items-center rounded-full border border-[#E05D50]/35 bg-[#E05D50]/10 font-bold text-[#E05D50] ${showLabels ? sizing.pill : sizing.iconOnly}`}
        >
          <BadgeCheck className={`${sizing.icon} shrink-0`} />
          {showLabels && <span>{t("verifiedBadge", "Verified")}</span>}
        </span>
      )}

      {pioneer && (
        <span
          title={`${pioneerLabel} — ${t("pioneerBadgeDesc", "Early member of Codex")}`}
          aria-label={pioneerLabel}
          className={`inline-flex items-center rounded-full border border-amber-500/40 bg-amber-500/12 font-bold text-amber-600 dark:text-amber-400 ${showLabels ? sizing.pill : sizing.iconOnly}`}
        >
          <Star className={`${sizing.icon} shrink-0 fill-amber-500/35`} />
          {showLabels && <span>{pioneerLabel}</span>}
        </span>
      )}

      {pro && (
        <span
          title={`${t("webCodexPremiumBadge", "Codex Premium")} — ${t("webCodexPremiumBadgeDesc", "Privileged member with an active Codex Premium subscription.")}`}
          aria-label={t("webCodexPremiumBadge", "Codex Premium")}
          className={`inline-flex items-center rounded-full border border-violet-500/40 bg-violet-500/12 font-bold text-violet-600 dark:text-violet-400 ${showLabels ? sizing.pill : sizing.iconOnly}`}
        >
          <Crown className={`${sizing.icon} shrink-0`} />
          {showLabels && <span>{t("webCodexPremiumBadge", "Codex Premium")}</span>}
        </span>
      )}
    </span>
  );
}
