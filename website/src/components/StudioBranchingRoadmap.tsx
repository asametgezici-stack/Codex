"use client";

import React, { useMemo, useState } from "react";
import {
  AlertTriangle,
  ArrowRight,
  CheckCircle2,
  Compass,
  Edit3,
  Flag,
  GitBranch,
  Layers,
  Play,
  Plus,
  RotateCcw,
  Sparkles,
  Trash2,
  Undo2,
  Unlink,
} from "lucide-react";
import { getChapterTitleDisplay } from "@/lib/i18n/helpers";
import { useI18n } from "./LocaleProvider";

export type EndingTone = "good" | "bad" | "secret" | "neutral";

export interface StudioNodeChapter {
  id: string;
  title: string;
  content?: string;
  wordCount?: number;
  isRoot?: boolean;
  isEndNode?: boolean;
  endingType?: EndingTone;
  options?: Array<{ id: string; text: string; targetNodeId: string }>;
}

const CHOICE_LETTERS = ["A", "B", "C", "D"];

function getEndingBadgeMeta(
  tone: EndingTone | undefined,
  t: (k: string, d?: string) => string
) {
  switch (tone) {
    case "good":
      return {
        emoji: "✨",
        label: t("interactiveV2EndingGood", "Good Ending"),
        pillClass:
          "border-emerald-500/35 bg-emerald-500/10 text-emerald-600 dark:text-emerald-400",
      };
    case "bad":
      return {
        emoji: "💀",
        label: t("interactiveV2EndingBad", "Dark Ending"),
        pillClass:
          "border-red-500/35 bg-red-500/10 text-red-600 dark:text-red-400",
      };
    case "secret":
      return {
        emoji: "🔮",
        label: t("interactiveV2EndingSecret", "Secret Ending"),
        pillClass:
          "border-amber-500/35 bg-amber-500/10 text-amber-600 dark:text-amber-400",
      };
    default:
      return {
        emoji: "🏁",
        label: t("interactiveV2EndingNeutral", "Classic Ending"),
        pillClass:
          "border-[var(--petrol-teal)]/35 bg-[var(--petrol-teal)]/10 text-petrol",
      };
  }
}

export function StudioBranchingRoadmap({
  chapters,
  onSelectChapter,
  onCreateNewScene,
  onCreateLinkedScene,
  onSetRootScene,
  onDeleteScene,
  onGenerateQuickStarter,
  onGenerateBinaryTemplate,
  generatingTemplate,
}: {
  chapters: StudioNodeChapter[];
  onSelectChapter: (cid: string) => void;
  onCreateNewScene: () => void;
  onCreateLinkedScene: (parentId: string, optionId: string, optionText: string) => void;
  onSetRootScene: (cid: string) => void;
  onDeleteScene?: (cid: string) => void;
  onGenerateQuickStarter: () => void;
  onGenerateBinaryTemplate: () => void;
  generatingTemplate: boolean;
}) {
  const { t } = useI18n();
  const [view, setView] = useState<"scenes" | "map" | "playtest">("scenes");

  // Playtest state (100% client-side, 0 extra Firestore reads)
  const rootNode = useMemo(
    () => chapters.find((c) => c.isRoot) || chapters[0] || null,
    [chapters]
  );
  const [playNodeId, setPlayNodeId] = useState<string | null>(null);
  const [playHistory, setPlayHistory] = useState<string[]>([]);
  const [playFoundEndings, setPlayFoundEndings] = useState<string[]>([]);

  const chapterById = useMemo(
    () => new Map(chapters.map((c) => [c.id, c])),
    [chapters]
  );
  const titleMap = useMemo(
    () =>
      new Map(
        chapters.map((c, idx) => [c.id, getChapterTitleDisplay(c.title, idx, t)])
      ),
    [chapters, t]
  );

  // Health & BFS Tree Layer Calculation
  const analysis = useMemo(() => {
    let endingsCount = 0;
    let unlinkedChoices = 0;
    let deadEndScenes = 0;
    const incomingCounts = new Map<string, number>();

    for (const ch of chapters) {
      const opts = Array.isArray(ch.options) ? ch.options : [];
      if (ch.isEndNode) {
        endingsCount++;
      } else {
        if (opts.length === 0) {
          deadEndScenes++;
        } else {
          for (const opt of opts) {
            if (!opt.targetNodeId || !chapterById.has(opt.targetNodeId)) {
              unlinkedChoices++;
            } else {
              incomingCounts.set(
                opt.targetNodeId,
                (incomingCounts.get(opt.targetNodeId) || 0) + 1
              );
            }
          }
        }
      }
    }

    // BFS layers from root
    const layers: StudioNodeChapter[][] = [];
    const visited = new Set<string>();
    if (rootNode) {
      let currentLevel: StudioNodeChapter[] = [rootNode];
      visited.add(rootNode.id);
      while (currentLevel.length > 0 && layers.length < 12) {
        layers.push(currentLevel);
        const nextLevel: StudioNodeChapter[] = [];
        for (const node of currentLevel) {
          const opts = Array.isArray(node.options) ? node.options : [];
          for (const opt of opts) {
            if (
              opt.targetNodeId &&
              !visited.has(opt.targetNodeId) &&
              chapterById.has(opt.targetNodeId)
            ) {
              visited.add(opt.targetNodeId);
              nextLevel.push(chapterById.get(opt.targetNodeId)!);
            }
          }
        }
        currentLevel = nextLevel;
      }
    }

    const orphans = chapters.filter((c) => !visited.has(c.id));
    const isReady =
      chapters.length > 0 &&
      Boolean(rootNode) &&
      endingsCount > 0 &&
      unlinkedChoices === 0 &&
      deadEndScenes === 0;

    return {
      endingsCount,
      unlinkedChoices,
      deadEndScenes,
      layers,
      orphans,
      incomingCounts,
      isReady,
    };
  }, [chapters, chapterById, rootNode]);

  const activePlayNode =
    (playNodeId ? chapterById.get(playNodeId) : null) || rootNode;

  const startPlaytest = () => {
    setPlayNodeId(rootNode?.id ?? null);
    setPlayHistory([]);
    setView("playtest");
  };

  const handlePlayChoice = (targetId: string) => {
    if (!activePlayNode) return;
    const target = chapterById.get(targetId);
    if (!target) return;
    setPlayHistory((prev) => [...prev, activePlayNode.id]);
    setPlayNodeId(target.id);
    if (target.isEndNode) {
      setPlayFoundEndings((prev) =>
        prev.includes(target.id) ? prev : [...prev, target.id]
      );
    }
  };

  const handlePlayUndo = () => {
    if (playHistory.length === 0) return;
    const prevId = playHistory[playHistory.length - 1];
    setPlayHistory((prev) => prev.slice(0, -1));
    setPlayNodeId(prevId);
  };

  // Empty State Hero: Zero-Confusion Quick Start
  if (chapters.length === 0) {
    return (
      <div className="rounded-[22px] border border-[var(--signal-coral)]/30 bg-gradient-to-br from-[#0E1017] via-[#151822] to-[#1D1518] p-6 sm:p-8 text-[#FAF7F2] space-y-6 shadow-lg">
        <div className="space-y-2 max-w-2xl">
          <div className="inline-flex items-center gap-2 rounded-full border border-[var(--signal-coral)]/40 bg-[var(--signal-coral)]/15 px-3 py-1 text-[11px] font-mono font-bold text-[#F97316]">
            <GitBranch className="h-3.5 w-3.5" />
            <span>{t("webBranchingFictionUpper", "INTERACTIVE STORY STUDIO")}</span>
          </div>
          <h3 className="folio-display text-2xl sm:text-3xl font-bold text-[#FAF7F2]">
            {t("interactiveV2QuickStartTitle", "Build Your Interactive Story")}
          </h3>
          <p className="text-sm text-[#FAF7F2]/75 leading-relaxed">
            {t(
              "interactiveV2QuickStartSubtitle",
              "Write scenes, add up to 4 reader choices, and link each choice to the next scene or an ending."
            )}
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <button
            type="button"
            disabled={generatingTemplate}
            onClick={onGenerateQuickStarter}
            className="text-left rounded-[18px] border border-[#F97316]/50 bg-[#F97316]/12 hover:bg-[#F97316]/20 p-5 space-y-2 transition-colors cursor-pointer group"
          >
            <div className="flex items-center justify-between">
              <span className="inline-flex h-10 w-10 items-center justify-center rounded-xl bg-[#F97316] text-white">
                <Sparkles className="h-5 w-5" />
              </span>
              <ArrowRight className="h-4 w-4 text-[#F97316] transition-transform group-hover:translate-x-1" />
            </div>
            <div className="folio-display text-base font-bold text-[#FAF7F2]">
              {generatingTemplate
                ? t("webProcessing", "Generating...")
                : t("interactiveV2StarterTemplateBtn", "Quick 3-Scene Starter")}
            </div>
            <p className="text-xs text-[#FAF7F2]/70 leading-relaxed">
              {t(
                "interactiveV2StarterTemplateDesc",
                "Creates a ready Start scene with 2 choices and 2 endings you can edit right away."
              )}
            </p>
          </button>

          <button
            type="button"
            onClick={onCreateNewScene}
            className="text-left rounded-[18px] border border-white/15 bg-white/5 hover:bg-white/10 p-5 space-y-2 transition-colors cursor-pointer group"
          >
            <div className="flex items-center justify-between">
              <span className="inline-flex h-10 w-10 items-center justify-center rounded-xl bg-white/12 text-[#FAF7F2]">
                <Plus className="h-5 w-5" />
              </span>
              <ArrowRight className="h-4 w-4 text-white/60 transition-transform group-hover:translate-x-1" />
            </div>
            <div className="folio-display text-base font-bold text-[#FAF7F2]">
              {t("interactiveV2WriteFirstSceneBtn", "Write First Scene")}
            </div>
            <p className="text-xs text-[#FAF7F2]/70 leading-relaxed">
              {t(
                "interactiveV2MaxFourChoices",
                "Up to 4 choices per scene"
              )}
            </p>
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="folio-bento p-5 sm:p-6 space-y-5">
      {/* Header + 3-Tab Switcher + Quick Actions */}
      <div className="flex flex-wrap items-center justify-between gap-3 pb-4 border-b border-border-subtle">
        <div className="flex flex-wrap items-center gap-2">
          <div className="inline-flex rounded-[12px] border border-border-subtle bg-canvas p-1 gap-1">
            <button
              type="button"
              onClick={() => setView("scenes")}
              className={`inline-flex items-center gap-1.5 rounded-[9px] px-3 py-1.5 text-xs font-bold transition-colors cursor-pointer ${
                view === "scenes"
                  ? "bg-[var(--signal-coral)] text-white"
                  : "text-ink-secondary hover:text-ink-primary"
              }`}
            >
              <Layers className="h-3.5 w-3.5" />
              <span>
                {t("interactiveV2ScenesTab", "Scenes")} ({chapters.length})
              </span>
            </button>
            <button
              type="button"
              onClick={() => setView("map")}
              className={`inline-flex items-center gap-1.5 rounded-[9px] px-3 py-1.5 text-xs font-bold transition-colors cursor-pointer ${
                view === "map"
                  ? "bg-[var(--signal-coral)] text-white"
                  : "text-ink-secondary hover:text-ink-primary"
              }`}
            >
              <GitBranch className="h-3.5 w-3.5" />
              <span>{t("interactiveV2MapTab", "Flow Map")}</span>
            </button>
            <button
              type="button"
              onClick={startPlaytest}
              className={`inline-flex items-center gap-1.5 rounded-[9px] px-3 py-1.5 text-xs font-bold transition-colors cursor-pointer ${
                view === "playtest"
                  ? "bg-emerald-600 text-white"
                  : "text-ink-secondary hover:text-ink-primary"
              }`}
            >
              <Play className="h-3.5 w-3.5" />
              <span>{t("interactiveV2PlaytestTab", "Playtest")}</span>
            </button>
          </div>
        </div>

        <div className="flex flex-wrap items-center gap-2">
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
                : t("webGenerateBinaryTreeBtn", "Add 7-Scene Template")}
            </span>
          </button>
          <button
            type="button"
            onClick={onCreateNewScene}
            className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>{t("interactiveV2AddSceneBtn", "New Scene")}</span>
          </button>
        </div>
      </div>

      {/* Live Story Health Strip */}
      <div className="flex flex-wrap items-center gap-2.5 text-xs">
        <span className="inline-flex items-center gap-1.5 rounded-full border border-border-subtle bg-canvas px-3 py-1 font-mono font-bold text-ink-secondary">
          <Layers className="h-3.5 w-3.5 text-coral" />
          {chapters.length} {t("interactiveV2ScenesTab", "Scenes")}
        </span>
        <span className="inline-flex items-center gap-1.5 rounded-full border border-border-subtle bg-canvas px-3 py-1 font-mono font-bold text-ink-secondary">
          <Flag className="h-3.5 w-3.5 text-petrol" />
          {analysis.endingsCount} {t("interactiveV2RoleEnding", "Ending")}
        </span>

        {analysis.isReady ? (
          <span className="inline-flex items-center gap-1.5 rounded-full border border-emerald-500/35 bg-emerald-500/10 px-3 py-1 font-bold text-emerald-600 dark:text-emerald-400">
            <CheckCircle2 className="h-3.5 w-3.5" />
            {t("interactiveV2ReadyToPublish", "Ready to publish")}
          </span>
        ) : (
          <>
            {analysis.unlinkedChoices > 0 && (
              <span className="inline-flex items-center gap-1.5 rounded-full border border-amber-500/40 bg-amber-500/10 px-3 py-1 font-bold text-amber-600 dark:text-amber-400">
                <AlertTriangle className="h-3.5 w-3.5" />
                {t("interactiveV2MissingLinksWarning", "{count} unlinked choice(s)", {
                  count: analysis.unlinkedChoices,
                })}
              </span>
            )}
            {analysis.endingsCount === 0 && (
              <span className="inline-flex items-center gap-1.5 rounded-full border border-amber-500/40 bg-amber-500/10 px-3 py-1 font-bold text-amber-600 dark:text-amber-400">
                <AlertTriangle className="h-3.5 w-3.5" />
                {t("interactiveV2MissingEndingWarning", "Add at least 1 ending scene")}
              </span>
            )}
          </>
        )}
      </div>

      {/* VIEW 1: GUIDED SCENE CARDS */}
      {view === "scenes" && (
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {chapters.map((ch, idx) => {
            const opts = Array.isArray(ch.options) ? ch.options : [];
            const endingMeta = ch.isEndNode
              ? getEndingBadgeMeta(ch.endingType, t)
              : null;
            const snippet = (ch.content || "").replace(/\s+/g, " ").trim();

            return (
              <div
                key={ch.id}
                className={`rounded-[16px] border p-4 space-y-3 transition-all ${
                  ch.isRoot
                    ? "border-[var(--signal-coral)]/60 bg-[var(--signal-coral)]/[0.04]"
                    : ch.isEndNode
                      ? "border-[var(--petrol-teal)]/50 bg-[var(--petrol-teal)]/[0.04]"
                      : "border-border-subtle bg-canvas"
                }`}
              >
                <div className="flex items-start justify-between gap-2">
                  <div className="min-w-0 flex-1 space-y-1">
                    <div className="flex flex-wrap items-center gap-1.5">
                      {ch.isRoot ? (
                        <span className="folio-badge folio-badge-coral !text-[10px]">
                          🚀 {t("interactiveV2RoleStart", "Start")}
                        </span>
                      ) : ch.isEndNode && endingMeta ? (
                        <span
                          className={`inline-flex items-center gap-1 rounded-full border px-2 py-0.5 text-[10px] font-mono font-bold ${endingMeta.pillClass}`}
                        >
                          {endingMeta.emoji} {endingMeta.label}
                        </span>
                      ) : (
                        <span className="folio-badge !text-[10px]">
                          #{idx + 1} {t("interactiveV2RoleScene", "Scene")}
                        </span>
                      )}
                      {typeof ch.wordCount === "number" && (
                        <span className="folio-mono text-[10px] text-ink-muted">
                          {ch.wordCount} {t("words", "words").toLowerCase()}
                        </span>
                      )}
                    </div>
                    <button
                      type="button"
                      onClick={() => onSelectChapter(ch.id)}
                      className="folio-display text-base font-bold text-ink-primary hover:text-coral text-left line-clamp-1 cursor-pointer"
                    >
                      {getChapterTitleDisplay(ch.title, idx, t)}
                    </button>
                  </div>

                  <div className="flex items-center gap-1 shrink-0">
                    {!ch.isRoot && (
                      <button
                        type="button"
                        onClick={() => onSetRootScene(ch.id)}
                        title={t("interactiveV2RoleStart", "Set as Start")}
                        className="p-1.5 rounded-lg border border-border-subtle bg-card text-ink-muted hover:text-coral hover:border-coral/40 cursor-pointer"
                      >
                        <Compass className="h-3.5 w-3.5" />
                      </button>
                    )}
                    <button
                      type="button"
                      onClick={() => onSelectChapter(ch.id)}
                      title={t("edit", "Edit")}
                      className="p-1.5 rounded-lg border border-border-subtle bg-card text-ink-secondary hover:text-coral hover:border-coral/40 cursor-pointer"
                    >
                      <Edit3 className="h-3.5 w-3.5" />
                    </button>
                    {onDeleteScene && (
                      <button
                        type="button"
                        onClick={() => onDeleteScene(ch.id)}
                        title={t("delete", "Delete")}
                        className="p-1.5 rounded-lg border border-border-subtle bg-card text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
                    )}
                  </div>
                </div>

                {snippet && (
                  <p className="text-xs text-ink-secondary line-clamp-2 leading-relaxed">
                    {snippet}
                  </p>
                )}

                {/* Choices Row */}
                {!ch.isEndNode && (
                  <div className="space-y-1.5 pt-1">
                    {opts.length > 0 ? (
                      opts.map((opt, optIdx) => {
                        const targetExists =
                          Boolean(opt.targetNodeId) &&
                          chapterById.has(opt.targetNodeId);
                        const targetTitle = targetExists
                          ? titleMap.get(opt.targetNodeId)
                          : null;
                        return (
                          <div
                            key={opt.id || optIdx}
                            className="flex items-center gap-2 rounded-[10px] border border-border-subtle bg-card px-2.5 py-2 text-xs"
                          >
                            <span className="inline-flex h-5 w-5 shrink-0 items-center justify-center rounded-md bg-[var(--contrast-block)] text-[var(--contrast-ink)] font-mono text-[10px] font-bold">
                              {CHOICE_LETTERS[optIdx] || optIdx + 1}
                            </span>
                            <span className="truncate font-semibold text-ink-primary flex-1">
                              {opt.text || "..."}
                            </span>
                            {targetExists ? (
                              <button
                                type="button"
                                onClick={() => onSelectChapter(opt.targetNodeId)}
                                className="inline-flex items-center gap-1 rounded-md bg-emerald-500/10 border border-emerald-500/30 px-2 py-0.5 text-[11px] font-semibold text-emerald-600 dark:text-emerald-400 hover:bg-emerald-500/20 shrink-0 max-w-[155px] cursor-pointer"
                              >
                                <ArrowRight className="h-3 w-3 shrink-0" />
                                <span className="truncate">{targetTitle}</span>
                              </button>
                            ) : (
                              <button
                                type="button"
                                onClick={() =>
                                  onCreateLinkedScene(
                                    ch.id,
                                    opt.id,
                                    opt.text || `${t("chapter", "Scene")} ${chapters.length + 1}`
                                  )
                                }
                                className="inline-flex items-center gap-1 rounded-md bg-[var(--signal-coral)]/12 border border-[var(--signal-coral)]/40 px-2 py-0.5 text-[11px] font-bold text-coral hover:bg-[var(--signal-coral)] hover:text-white transition-colors shrink-0 cursor-pointer"
                              >
                                <Plus className="h-3 w-3" />
                                <span>
                                  {t("interactiveV2CreateAndWriteNext", "Create & Write Next")}
                                </span>
                              </button>
                            )}
                          </div>
                        );
                      })
                    ) : (
                      <button
                        type="button"
                        onClick={() => onSelectChapter(ch.id)}
                        className="w-full flex items-center justify-between gap-2 rounded-[10px] border border-dashed border-amber-500/50 bg-amber-500/5 px-3 py-2 text-xs font-semibold text-amber-600 dark:text-amber-400 hover:bg-amber-500/10 cursor-pointer"
                      >
                        <span className="inline-flex items-center gap-1.5">
                          <Unlink className="h-3.5 w-3.5" />
                          {t("webNoChoicesAssigned", "No choices yet — click to add choices or mark as Ending")}
                        </span>
                        <ArrowRight className="h-3.5 w-3.5" />
                      </button>
                    )}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      )}

      {/* VIEW 2: VISUAL BFS LEVEL-BY-LEVEL FLOW MAP */}
      {view === "map" && (
        <div className="space-y-6">
          {analysis.layers.map((layer, depth) => (
            <div key={depth} className="space-y-3">
              <div className="flex items-center gap-2">
                <span className="folio-mono text-[10px] font-bold uppercase tracking-wider px-2.5 py-0.5 rounded-full bg-elevated border border-border-subtle text-ink-muted">
                  {depth === 0
                    ? `1 · ${t("interactiveV2RoleStart", "Start")}`
                    : t("interactiveV2StepCounter", "Step {step}", {
                        step: depth + 1,
                      })}
                </span>
                <div className="flex-1 h-px bg-border-subtle" />
              </div>

              <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-3.5">
                {layer.map((node) => {
                  const opts = Array.isArray(node.options) ? node.options : [];
                  const endingMeta = node.isEndNode
                    ? getEndingBadgeMeta(node.endingType, t)
                    : null;
                  return (
                    <div
                      key={node.id}
                      className={`rounded-[15px] border p-3.5 space-y-2.5 shadow-sm ${
                        node.isRoot
                          ? "border-[var(--signal-coral)] bg-[var(--signal-coral)]/[0.05]"
                          : node.isEndNode
                            ? "border-[var(--petrol-teal)]/60 bg-[var(--petrol-teal)]/[0.05]"
                            : "border-border-subtle bg-canvas"
                      }`}
                    >
                      <div className="flex items-center justify-between gap-2">
                        <button
                          type="button"
                          onClick={() => onSelectChapter(node.id)}
                          className="folio-display text-sm font-bold text-ink-primary hover:text-coral truncate text-left cursor-pointer"
                        >
                          {node.title || t("untitled", "Untitled")}
                        </button>
                        {node.isRoot && (
                          <span className="folio-badge folio-badge-coral !text-[9px] shrink-0">
                            {t("interactiveV2RoleStart", "Start")}
                          </span>
                        )}
                        {node.isEndNode && endingMeta && (
                          <span
                            className={`inline-flex items-center gap-1 rounded-full border px-2 py-0.5 text-[9px] font-mono font-bold shrink-0 ${endingMeta.pillClass}`}
                          >
                            {endingMeta.emoji} {endingMeta.label}
                          </span>
                        )}
                      </div>

                      {!node.isEndNode && opts.length > 0 && (
                        <div className="space-y-1.5 border-l-2 border-[var(--signal-coral)]/40 pl-2.5 ml-1">
                          {opts.map((o, oi) => {
                            const hasTarget =
                              Boolean(o.targetNodeId) &&
                              chapterById.has(o.targetNodeId);
                            return (
                              <div
                                key={o.id || oi}
                                className="flex items-center justify-between gap-2 text-[11px] bg-card border border-border-subtle rounded-lg px-2 py-1"
                              >
                                <span className="truncate font-semibold text-ink-primary">
                                  <span className="folio-mono text-coral mr-1">
                                    {CHOICE_LETTERS[oi] || oi + 1}.
                                  </span>
                                  {o.text || "..."}
                                </span>
                                {hasTarget ? (
                                  <button
                                    type="button"
                                    onClick={() => onSelectChapter(o.targetNodeId)}
                                    className="folio-mono text-[10px] text-emerald-600 dark:text-emerald-400 hover:underline shrink-0 max-w-[115px] truncate cursor-pointer"
                                  >
                                    → {titleMap.get(o.targetNodeId)}
                                  </button>
                                ) : (
                                  <button
                                    type="button"
                                    onClick={() =>
                                      onCreateLinkedScene(
                                        node.id,
                                        o.id,
                                        o.text || t("newChapter", "New Scene")
                                      )
                                    }
                                    className="folio-mono text-[10px] font-bold text-coral hover:underline shrink-0 cursor-pointer"
                                  >
                                    + {t("add", "Add")}
                                  </button>
                                )}
                              </div>
                            );
                          })}
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </div>
          ))}

          {analysis.orphans.length > 0 && (
            <div className="space-y-2.5 pt-2 border-t border-dashed border-amber-500/40">
              <div className="flex items-center gap-2 text-xs font-bold text-amber-600 dark:text-amber-400">
                <Unlink className="h-3.5 w-3.5" />
                <span>
                  {t("interactiveV2UnconnectedScenes", "Unconnected Scenes")} (
                  {analysis.orphans.length})
                </span>
              </div>
              <div className="flex flex-wrap gap-2">
                {analysis.orphans.map((or) => (
                  <button
                    key={or.id}
                    type="button"
                    onClick={() => onSelectChapter(or.id)}
                    className="inline-flex items-center gap-1.5 rounded-xl border border-amber-500/35 bg-amber-500/10 px-3 py-1.5 text-xs font-semibold text-ink-primary hover:border-coral cursor-pointer"
                  >
                    <span>{or.title || t("untitled", "Untitled")}</span>
                    <Edit3 className="h-3 w-3 text-coral" />
                  </button>
                ))}
              </div>
            </div>
          )}
        </div>
      )}

      {/* VIEW 3: BUILT-IN LIVE PLAYTEST SIMULATOR */}
      {view === "playtest" && activePlayNode && (
        <div className="rounded-[20px] border border-border-subtle bg-gradient-to-b from-[#0E1017] to-[#151822] text-[#FAF7F2] p-5 sm:p-7 space-y-5">
          <div className="flex flex-wrap items-center justify-between gap-2 pb-3 border-b border-white/10">
            <div className="flex flex-wrap items-center gap-2">
              <span className="inline-flex items-center gap-1.5 rounded-full bg-[#F97316]/20 border border-[#F97316]/40 px-3 py-1 text-[11px] font-mono font-bold text-[#F97316]">
                <Play className="h-3 w-3" />
                {t("interactiveV2StepCounter", "Step {step}", {
                  step: playHistory.length + 1,
                })}
              </span>
              {analysis.endingsCount > 0 && (
                <span className="inline-flex items-center gap-1 rounded-full bg-white/10 px-2.5 py-1 text-[11px] font-mono text-[#FAF7F2]/80">
                  🏆{" "}
                  {t(
                    "interactiveV2EndingsDiscovered",
                    "{found}/{total} Endings Discovered",
                    {
                      found: playFoundEndings.length,
                      total: analysis.endingsCount,
                    }
                  )}
                </span>
              )}
            </div>
            <div className="flex items-center gap-2">
              {playHistory.length > 0 && (
                <button
                  type="button"
                  onClick={handlePlayUndo}
                  className="inline-flex items-center gap-1 rounded-lg border border-white/15 bg-white/5 hover:bg-white/10 px-2.5 py-1.5 text-xs font-semibold cursor-pointer"
                >
                  <Undo2 className="h-3.5 w-3.5" />
                  <span>{t("goBack", "Back")}</span>
                </button>
              )}
              <button
                type="button"
                onClick={startPlaytest}
                className="inline-flex items-center gap-1 rounded-lg border border-white/15 bg-white/5 hover:bg-white/10 px-2.5 py-1.5 text-xs font-semibold cursor-pointer"
              >
                <RotateCcw className="h-3.5 w-3.5" />
                <span>{t("playAgainDiff", "Restart")}</span>
              </button>
              <button
                type="button"
                onClick={() => onSelectChapter(activePlayNode.id)}
                className="inline-flex items-center gap-1 rounded-lg bg-[#F97316] text-white px-2.5 py-1.5 text-xs font-bold cursor-pointer"
              >
                <Edit3 className="h-3.5 w-3.5" />
                <span>{t("edit", "Edit")}</span>
              </button>
            </div>
          </div>

          <div className="space-y-3 max-w-2xl mx-auto">
            <h4 className="folio-display text-xl sm:text-2xl font-bold text-[#FAF7F2]">
              {activePlayNode.title || t("untitled", "Untitled")}
            </h4>
            <p className="font-serif text-base leading-relaxed text-[#FAF7F2]/85 whitespace-pre-wrap">
              {(activePlayNode.content || "").trim() ||
                t("noContentYet", "No content yet.")}
            </p>
          </div>

          <div className="max-w-2xl mx-auto pt-3 space-y-2.5">
            {activePlayNode.isEndNode ? (
              (() => {
                const em = getEndingBadgeMeta(activePlayNode.endingType, t);
                return (
                  <div className="rounded-[16px] border border-[#F97316]/45 bg-[#F97316]/10 p-5 text-center space-y-3">
                    <div className="text-2xl">{em.emoji}</div>
                    <div className="folio-display text-lg font-bold text-[#FAF7F2]">
                      {em.label}
                    </div>
                    <button
                      type="button"
                      onClick={startPlaytest}
                      className="folio-btn folio-btn-coral !text-xs cursor-pointer"
                    >
                      <RotateCcw className="h-3.5 w-3.5" />
                      <span>{t("playAgainDiff", "Play Again & Try Other Choices")}</span>
                    </button>
                  </div>
                );
              })()
            ) : (activePlayNode.options || []).length > 0 ? (
              (activePlayNode.options || []).map((opt, idx) => {
                const valid =
                  Boolean(opt.targetNodeId) && chapterById.has(opt.targetNodeId);
                return (
                  <button
                    key={opt.id || idx}
                    type="button"
                    disabled={!valid}
                    onClick={() => valid && handlePlayChoice(opt.targetNodeId)}
                    className={`w-full flex items-center gap-3 rounded-[14px] border px-4 py-3.5 text-left transition-all ${
                      valid
                        ? "border-[#F97316]/45 bg-white/[0.06] hover:bg-[#F97316] hover:border-[#F97316] text-[#FAF7F2] cursor-pointer group"
                        : "border-white/10 bg-white/[0.03] text-white/40 cursor-not-allowed"
                    }`}
                  >
                    <span className="inline-flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-[#F97316] text-white font-mono text-xs font-bold">
                      {CHOICE_LETTERS[idx] || idx + 1}
                    </span>
                    <span className="flex-1 text-sm font-semibold">
                      {opt.text || "..."}
                      {!valid && ` (${t("unlinkedOptions", "Unlinked")})`}
                    </span>
                    {valid && (
                      <ArrowRight className="h-4 w-4 shrink-0 transition-transform group-hover:translate-x-1" />
                    )}
                  </button>
                );
              })
            ) : (
              <div className="rounded-xl border border-amber-500/35 bg-amber-500/10 p-4 text-xs text-amber-300 text-center">
                {t("webNoChoicesAssigned", "No choices assigned to this scene yet.")}
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
