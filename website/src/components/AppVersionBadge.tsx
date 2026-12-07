"use client";

import { useState } from "react";

interface AppVersionBadgeProps {
  className?: string;
  showBuildByDefault?: boolean;
}

/**
 * Unobtrusive dynamic app version pill.
 * Automatically tracks `pubspec.yaml` (`version: X.Y.Z+BUILD`) via `next.config.ts`.
 */
export function AppVersionBadge({
  className = "",
  showBuildByDefault = false,
}: AppVersionBadgeProps) {
  const version = process.env.NEXT_PUBLIC_APP_VERSION || "";
  const full = process.env.NEXT_PUBLIC_APP_FULL_VERSION || version;
  const [showBuild, setShowBuild] = useState(showBuildByDefault);

  if (!version) return null;

  const display = showBuild && full ? `v${full}` : `v${version}`;

  return (
    <button
      type="button"
      onClick={() => setShowBuild((prev) => !prev)}
      title={`Codex v${full}`}
      aria-label={`Codex v${full}`}
      className={`folio-mono text-[10px] font-semibold tracking-wider text-ink-muted/65 hover:text-ink-secondary transition-colors select-none cursor-pointer ${className}`}
    >
      {display}
    </button>
  );
}
