"use client";

import React, { useState } from "react";
import { Download, Share2, Timer, BookOpen, X, Pause, Play, Square } from "lucide-react";
import { useI18n } from "./LocaleProvider";

export async function renderAndShareQuotePng(opts: {
  quote: string;
  storyTitle: string;
  authorName: string;
  onDone?: () => void;
}) {
  const { quote, storyTitle, authorName, onDone } = opts;
  const width = 1080;
  const height = 1080;
  const canvas = document.createElement("canvas");
  canvas.width = width;
  canvas.height = height;
  const ctx = canvas.getContext("2d");
  if (!ctx) return;

  // Kinetic Folio Obsidian background card
  ctx.fillStyle = "#111319";
  ctx.fillRect(0, 0, width, height);

  // Subtle decorative coral vertical accent bar
  ctx.fillStyle = "#E84A27";
  ctx.fillRect(88, 120, 10, height - 240);

  // Header brand badge
  ctx.fillStyle = "#E84A27";
  ctx.font = "700 28px monospace";
  ctx.fillText("CODEX · QUOTE FOLIO", 130, 165);

  // Wrapped literary quote
  ctx.fillStyle = "#F5F5F0";
  const maxWidth = width - 220;
  const text = `“${quote.trim()}”`;
  const fontSize = quote.length > 260 ? 34 : quote.length > 140 ? 42 : 50;
  ctx.font = `italic 500 ${fontSize}px Georgia, serif`;
  const words = text.split(/\s+/);
  const lines: string[] = [];
  let current = "";
  for (const w of words) {
    const test = current ? `${current} ${w}` : w;
    if (ctx.measureText(test).width > maxWidth && current) {
      lines.push(current);
      current = w;
    } else {
      current = test;
    }
  }
  if (current) lines.push(current);

  const lineHeight = fontSize * 1.45;
  const maxLines = Math.min(lines.length, 11);
  const startY = Math.max(260, (height - maxLines * lineHeight) / 2);
  for (let i = 0; i < maxLines; i++) {
    let lineText = lines[i];
    if (i === maxLines - 1 && lines.length > maxLines) {
      lineText = `${lineText.slice(0, -4)}...”`;
    }
    ctx.fillText(lineText, 130, startY + i * lineHeight);
  }

  // Footer attribution
  ctx.fillStyle = "#A0A6B0";
  ctx.font = "600 28px sans-serif";
  ctx.fillText(storyTitle.slice(0, 52), 130, height - 180);
  ctx.fillStyle = "#E84A27";
  ctx.font = "700 24px monospace";
  ctx.fillText(`— ${authorName.toUpperCase().slice(0, 40)}`, 130, height - 135);

  canvas.toBlob(async (blob) => {
    if (!blob) return;
    const file = new File([blob], "codex-quote.png", { type: "image/png" });
    try {
      if (navigator.canShare && navigator.canShare({ files: [file] }) && navigator.share) {
        await navigator.share({ files: [file], title: storyTitle });
        onDone?.();
        return;
      }
    } catch {}
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `codex-quote-${Date.now()}.png`;
    a.click();
    setTimeout(() => URL.revokeObjectURL(url), 4000);
    onDone?.();
  }, "image/png");
}

export function FocusPomodoroModal({
  open,
  remainingSec,
  isRunning,
  isPaused,
  onStart,
  onPauseResume,
  onStop,
  onClose,
}: {
  open: boolean;
  remainingSec: number;
  isRunning: boolean;
  isPaused: boolean;
  onStart: (mins: number) => void;
  onPauseResume: () => void;
  onStop: () => void;
  onClose: () => void;
}) {
  const { t } = useI18n();
  if (!open) return null;

  const mins = Math.floor(remainingSec / 60);
  const secs = remainingSec % 60;
  const formatted = `${String(mins).padStart(2, "0")}:${String(secs).padStart(2, "0")}`;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
      <div className="folio-bento w-full max-w-sm p-6 space-y-5 bg-card text-ink-primary">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <Timer className="h-5 w-5 text-coral" />
            <h3 className="folio-display text-lg font-bold">
              {t("focusModeTitle", "Focus Mode")}
            </h3>
          </div>
          <button type="button" onClick={onClose} className="cursor-pointer">
            <X className="h-5 w-5 text-ink-muted" />
          </button>
        </div>

        {!isRunning ? (
          <div className="space-y-4">
            <p className="text-xs text-ink-secondary">
              {t("focusModeSubtitle", "Choose a deep reading interval without distractions.")}
            </p>
            <div className="grid grid-cols-3 gap-2">
              {[15, 25, 45].map((m) => (
                <button
                  key={m}
                  type="button"
                  onClick={() => onStart(m)}
                  className="folio-btn folio-btn-coral !py-2.5 !px-2 !text-xs cursor-pointer"
                >
                  {t("focusModeMinutes", "{minutes} min", { minutes: m })}
                </button>
              ))}
            </div>
          </div>
        ) : (
          <div className="text-center space-y-5">
            <div className="folio-mono text-5xl font-black tracking-tight text-coral">
              {formatted}
            </div>
            <div className="flex items-center justify-center gap-2.5">
              <button
                type="button"
                onClick={onPauseResume}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
              >
                {isPaused ? <Play className="h-4 w-4" /> : <Pause className="h-4 w-4" />}
                <span>
                  {isPaused
                    ? t("focusModeResume", "Resume")
                    : t("focusModePause", "Pause")}
                </span>
              </button>
              <button
                type="button"
                onClick={onStop}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs !text-[var(--status-danger)] cursor-pointer"
              >
                <Square className="h-3.5 w-3.5" />
                <span>{t("focusModeStop", "Stop")}</span>
              </button>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}

export function StoryRecapModal({
  open,
  storyTitle,
  storySummary,
  chapterIndex,
  totalChapters,
  onClose,
}: {
  open: boolean;
  storyTitle: string;
  storySummary: string;
  chapterIndex: number;
  totalChapters: number;
  onClose: () => void;
}) {
  const { t } = useI18n();
  if (!open) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
      <div className="folio-bento w-full max-w-lg p-6 space-y-4 bg-card text-ink-primary">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <BookOpen className="h-5 w-5 text-coral" />
            <h3 className="folio-display text-lg font-bold">
              {t("webStoryRecapTitle", "Story Recap")}
            </h3>
          </div>
          <button type="button" onClick={onClose} className="cursor-pointer">
            <X className="h-5 w-5 text-ink-muted" />
          </button>
        </div>
        <div className="space-y-1">
          <div className="folio-display text-base font-bold text-ink-primary">
            {storyTitle}
          </div>
          <div className="folio-mono text-xs text-coral">
            {t("chapter", "Chapter")} {chapterIndex + 1} / {Math.max(1, totalChapters)}
          </div>
        </div>
        <div className="max-h-60 overflow-y-auto rounded-[14px] border border-border-subtle bg-canvas p-4 text-sm text-ink-secondary leading-relaxed whitespace-pre-line">
          {storySummary || t("noSummary", "No synopsis provided.")}
        </div>
        <div className="flex justify-end">
          <button
            type="button"
            onClick={onClose}
            className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
          >
            {t("close", "Close")}
          </button>
        </div>
      </div>
    </div>
  );
}

export function QuoteShareAction({
  quote,
  storyTitle,
  authorName,
}: {
  quote: string;
  storyTitle: string;
  authorName: string;
}) {
  const { t } = useI18n();
  const [busy, setBusy] = useState(false);

  return (
    <button
      type="button"
      disabled={busy}
      onClick={() => {
        setBusy(true);
        renderAndShareQuotePng({
          quote,
          storyTitle,
          authorName,
          onDone: () => setBusy(false),
        });
      }}
      className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px] inline-flex items-center gap-1 cursor-pointer"
    >
      {typeof navigator !== "undefined" && typeof navigator.share === "function" ? (
        <Share2 className="h-3 w-3 text-coral" />
      ) : (
        <Download className="h-3 w-3 text-coral" />
      )}
      <span>{t("webQuoteCardBtn", "Quote Card")}</span>
    </button>
  );
}
