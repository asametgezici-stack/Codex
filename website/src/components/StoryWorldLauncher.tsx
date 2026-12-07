"use client";

import React, { useEffect, useState } from "react";
import { ArrowUpRight, Compass, Globe, X } from "lucide-react";
import { useI18n } from "./LocaleProvider";
import { StoryWorldWorkspace } from "./StoryWorldWorkspace";

const OPEN_EVENT = "codex:open-story-world";

export function StoryWorldBadgeTrigger() {
  const { t } = useI18n();
  return (
    <button
      type="button"
      onClick={() => window.dispatchEvent(new CustomEvent(OPEN_EVENT))}
      className="folio-badge !bg-[var(--petrol-teal)]/15 !text-[var(--petrol-teal)] !border-[var(--petrol-teal)]/40 hover:!bg-[var(--petrol-teal)] hover:!text-white transition-colors uppercase cursor-pointer"
    >
      <Globe className="h-3 w-3" />
      {t("storyWorldTitle", "Story World")}
    </button>
  );
}

interface StoryWorldLauncherProps {
  storyId: string;
  storyTitle?: string;
  authorId: string;
  coAuthorIds?: string[];
  mainCharacters?: string[];
  initialWorldMapUrl?: string;
}

export function StoryWorldLauncher({
  storyId,
  storyTitle = "",
  authorId,
  coAuthorIds = [],
  mainCharacters = [],
  initialWorldMapUrl = "",
}: StoryWorldLauncherProps) {
  const { t } = useI18n();
  const [open, setOpen] = useState(false);

  // Allow hero badge button to open the same modal
  useEffect(() => {
    const handler = () => setOpen(true);
    window.addEventListener(OPEN_EVENT, handler);
    return () => window.removeEventListener(OPEN_EVENT, handler);
  }, []);

  // ESC to close + body scroll lock while modal is open
  useEffect(() => {
    if (!open) return;
    const prevOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === "Escape") setOpen(false);
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = prevOverflow;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [open]);

  const featurePills = [
    t("charactersTab", "Characters"),
    t("glossaryTab", "Glossary"),
    t("timeline", "Timeline"),
    t("worldMap", "World Map"),
    t("worldFamilyRelationsTab", "Family Tree & Relations"),
    t("webFactions", "Factions"),
  ];

  return (
    <>
      <button
        type="button"
        onClick={() => setOpen(true)}
        className="group w-full text-left folio-bento folio-bento-interactive overflow-hidden border-[var(--petrol-teal)]/40 hover:border-coral transition-all cursor-pointer"
      >
        <div className="bg-[var(--contrast-block)] text-[var(--contrast-ink)] px-5 py-4 flex items-center justify-between gap-3">
          <div className="flex items-center gap-3 min-w-0">
            <div className="h-10 w-10 rounded-[12px] bg-[#E84A27]/20 border border-[#E84A27]/45 text-[#FF8A65] flex items-center justify-center shrink-0 group-hover:bg-[#E84A27] group-hover:text-white transition-colors">
              <Globe className="h-5 w-5" />
            </div>
            <div className="min-w-0">
              <div className="folio-mono text-[10px] font-bold uppercase tracking-wider text-[#FF8A65]">
                {t("storyWorldTitle", "Story World")}
              </div>
              <div className="folio-display text-base font-bold text-white truncate">
                {t("worldBibleDefaultTitle", "World Bible & Atlas")}
              </div>
            </div>
          </div>
          <span className="inline-flex items-center gap-1 rounded-full bg-[#E84A27] px-3 py-1 folio-mono text-[10.5px] font-bold text-white shrink-0 group-hover:scale-105 transition-transform">
            <span>{t("webOpenBadgeArrow", "OPEN →")}</span>
          </span>
        </div>

        <div className="p-4 flex flex-wrap items-center justify-between gap-2 bg-card">
          <div className="flex flex-wrap gap-1.5">
            {featurePills.map((label) => (
              <span
                key={label}
                className="rounded-full border border-border-subtle bg-elevated px-2.5 py-0.5 text-[10.5px] font-semibold text-ink-secondary"
              >
                {label}
              </span>
            ))}
          </div>
          <span className="ml-auto inline-flex items-center gap-1 text-[11px] font-bold text-coral">
            <Compass className="h-3.5 w-3.5" />
            <ArrowUpRight className="h-3.5 w-3.5 group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-transform" />
          </span>
        </div>
      </button>

      {open && (
        <div
          role="dialog"
          aria-modal="true"
          aria-label={t("storyWorldTitle", "Story World")}
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/75 p-3 sm:p-6 backdrop-blur-sm"
          onClick={() => setOpen(false)}
        >
          <div
            onClick={(e) => e.stopPropagation()}
            className="relative flex w-full max-w-[1140px] max-h-[90vh] flex-col overflow-hidden rounded-[22px] border border-white/15 bg-card shadow-2xl"
          >
            <div className="flex items-center justify-between gap-3 bg-[#141413] px-5 py-3 text-white border-b border-white/10 shrink-0">
              <div className="flex items-center gap-2 min-w-0">
                <Globe className="h-4 w-4 text-[#FF8A65] shrink-0" />
                <span className="folio-mono text-xs font-bold uppercase tracking-wider truncate">
                  {t("storyWorldTitle", "Story World")}
                  {storyTitle ? ` · ${storyTitle}` : ""}
                </span>
              </div>
              <button
                type="button"
                onClick={() => setOpen(false)}
                title={t("close", "Close")}
                aria-label={t("close", "Close")}
                className="inline-flex items-center gap-1.5 rounded-full border border-white/20 bg-white/10 px-3 py-1 text-xs font-bold text-white hover:bg-[#E84A27] hover:border-[#E84A27] transition-colors cursor-pointer shrink-0"
              >
                <X className="h-3.5 w-3.5" />
                <span>{t("close", "Close")}</span>
              </button>
            </div>
            <div className="flex-1 overflow-y-auto [&>section]:rounded-none [&>section]:border-0">
              <StoryWorldWorkspace
                storyId={storyId}
                storyTitle={storyTitle}
                authorId={authorId}
                coAuthorIds={coAuthorIds}
                mainCharacters={mainCharacters}
                initialWorldMapUrl={initialWorldMapUrl}
                mode="reader"
              />
            </div>
          </div>
        </div>
      )}
    </>
  );
}
