"use client";

import React from "react";
import { ArrowRight, GitBranch, Sparkles, Unlink } from "lucide-react";
import { getChapterTitleDisplay } from "@/lib/i18n/helpers";
import { useI18n } from "./LocaleProvider";

export interface StudioNodeChapter {
  id: string;
  title: string;
  isRoot?: boolean;
  isEndNode?: boolean;
  options?: Array<{ id: string; text: string; targetNodeId: string }>;
}

export function StudioBranchingRoadmap({
  chapters,
  onSelectChapter,
  onGenerateBinaryTemplate,
  generatingTemplate,
}: {
  chapters: StudioNodeChapter[];
  onSelectChapter: (cid: string) => void;
  onGenerateBinaryTemplate: () => void;
  generatingTemplate: boolean;
}) {
  const { t } = useI18n();
  const titleMap = new Map(chapters.map((c, idx) => [c.id, getChapterTitleDisplay(c.title, idx, t)]));

  return (
    <div className="folio-bento p-5 space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-2">
          <GitBranch className="h-4.5 w-4.5 text-coral" />
          <h3 className="folio-display text-base font-bold">
            {t("webBranchingRoadmapTitle", "Story Choice Roadmap")}
          </h3>
        </div>
        <button
          type="button"
          disabled={generatingTemplate}
          onClick={onGenerateBinaryTemplate}
          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
        >
          <Sparkles className="h-3.5 w-3.5 text-coral" />
          <span>
            {generatingTemplate
              ? t("webProcessing", "Generating...")
              : t("webGenerateBinaryTreeBtn", "Create 7-Node Branching Template")}
          </span>
        </button>
      </div>

      {chapters.length === 0 ? (
        <p className="text-xs text-ink-muted">
          {t("webNoNodesYetHint", "Add chapters or generate the 7-node starter template.")}
        </p>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-3">
          {chapters.map((ch, idx) => {
            const opts = Array.isArray(ch.options) ? ch.options : [];
            return (
              <div
                key={ch.id}
                className={`rounded-[14px] border p-3.5 space-y-2 ${
                  ch.isRoot
                    ? "border-coral bg-[var(--signal-coral)]/5"
                    : ch.isEndNode
                      ? "border-[var(--petrol-teal)] bg-[var(--petrol-teal)]/5"
                      : "border-border-subtle bg-canvas"
                }`}
              >
                <div className="flex items-center justify-between gap-2">
                  <button
                    type="button"
                    onClick={() => onSelectChapter(ch.id)}
                    className="folio-display text-sm font-bold text-ink-primary hover:text-coral truncate cursor-pointer text-left"
                  >
                    #{idx + 1} · {ch.title || `${t("chapter", "Chapter")} ${idx + 1}`}
                  </button>
                  {ch.isRoot && (
                    <span className="folio-badge folio-badge-coral !text-[9px]">
                      {t("branchRootUpper", "ROOT")}
                    </span>
                  )}
                  {ch.isEndNode && (
                    <span className="folio-badge folio-badge-petrol !text-[9px]">
                      {t("branchEndUpper", "END")}
                    </span>
                  )}
                </div>

                {opts.length > 0 ? (
                  <div className="space-y-1">
                    {opts.map((o) => {
                      const targetTitle = o.targetNodeId ? titleMap.get(o.targetNodeId) : undefined;
                      return (
                        <div
                          key={o.id}
                          className="flex items-center gap-1.5 text-[11px] rounded-[8px] bg-card border border-border-subtle px-2.5 py-1"
                        >
                          <ArrowRight className="h-3 w-3 text-coral shrink-0" />
                          <span className="truncate font-semibold">{o.text || "..."}</span>
                          <span className="ml-auto folio-mono text-[10px] text-ink-muted shrink-0">
                            → {targetTitle || t("unlinkedOptions", "Unlinked")}
                          </span>
                        </div>
                      );
                    })}
                  </div>
                ) : !ch.isEndNode ? (
                  <div className="flex items-center gap-1 text-[11px] text-amber-600">
                    <Unlink className="h-3 w-3" />
                    <span>{t("webNoChoicesAssigned", "No outgoing choices")}</span>
                  </div>
                ) : null}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
