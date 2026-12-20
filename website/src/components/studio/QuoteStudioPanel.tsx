"use client";

import React, { useEffect, useMemo, useState } from "react";
import {
  collection,
  getDocs,
  limit,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import {
  BookOpen,
  Check,
  Download,
  Loader2,
  Quote,
  Search,
  Share2,
  Sparkles,
  X,
} from "lucide-react";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { getAuthorNameDisplay, getStoryTitleDisplay } from "@/lib/i18n/helpers";

interface QuoteTemplate {
  nameKey: string;
  defaultName: string;
  bg: [string] | [string, string];
  text: string;
  sub: string;
}

const TEMPLATES: QuoteTemplate[] = [
  { nameKey: "webQuoteTmplEditorial", defaultName: "Editorial", bg: ["#FAF7F0"], text: "#181816", sub: "#6B6A64" },
  { nameKey: "webQuoteTmplObsidian", defaultName: "Obsidian", bg: ["#0D0F14", "#1C2029"], text: "#F5F5F0", sub: "#A0A4AD" },
  { nameKey: "webQuoteTmplBurgundy", defaultName: "Burgundy Folio", bg: ["#2B1018", "#561D2C"], text: "#FDF7F0", sub: "#E0B4A4" },
  { nameKey: "webQuoteTmplSunset", defaultName: "Sunset", bg: ["#C23B1F", "#E6833A"], text: "#FFFFFF", sub: "#FFE4CE" },
  { nameKey: "webQuoteTmplPetrol", defaultName: "Petrol", bg: ["#0E3D4F", "#17667A"], text: "#F2F8FA", sub: "#9AD0DC" },
  { nameKey: "webQuoteTmplForest", defaultName: "Forest", bg: ["#153226", "#265440"], text: "#F1F7F3", sub: "#A9D3BE" },
  { nameKey: "webQuoteTmplParchment", defaultName: "Parchment", bg: ["#F8F4EA", "#EAE1CD"], text: "#3A2416", sub: "#70503C" },
  { nameKey: "webQuoteTmplMidnight", defaultName: "Night Velvet", bg: ["#161326", "#2B234A"], text: "#F4EFE6", sub: "#D9B26F" },
  { nameKey: "webQuoteTmplRose", defaultName: "Rosewood", bg: ["#421C2D", "#7B3854"], text: "#FFF5F8", sub: "#F2C2D4" },
  { nameKey: "webQuoteTmplPolaroid", defaultName: "Polaroid", bg: ["#FFFFFF"], text: "#1A1A1A", sub: "#6D6D6D" },
];

const FONTS = [
  "Merriweather",
  "Outfit",
  "Playfair Display",
  "Lora",
  "Raleway",
  "Cormorant Garamond",
];

const FONT_LINK_ID = "codex-quote-studio-fonts";
const FONT_CSS_URL =
  "https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@1,500&family=Playfair+Display:ital,wght@1,500&family=Lora:ital,wght@1,500&family=Raleway:ital,wght@1,500&family=Cormorant+Garamond:ital,wght@1,500&display=swap";

function hexAlpha(hex: string, alpha: number): string {
  const h = hex.replace("#", "");
  const r = parseInt(h.slice(0, 2), 16);
  const g = parseInt(h.slice(2, 4), 16);
  const b = parseInt(h.slice(4, 6), 16);
  return `rgba(${r},${g},${b},${alpha})`;
}

function roundedRectPath(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  w: number,
  h: number,
  r: number
) {
  ctx.beginPath();
  ctx.moveTo(x + r, y);
  ctx.arcTo(x + w, y, x + w, y + h, r);
  ctx.arcTo(x + w, y + h, x, y + h, r);
  ctx.arcTo(x, y + h, x, y, r);
  ctx.arcTo(x, y, x + w, y, r);
  ctx.closePath();
}

function wrapText(
  ctx: CanvasRenderingContext2D,
  text: string,
  maxWidth: number
): string[] {
  const words = text.split(/\s+/).filter(Boolean);
  const lines: string[] = [];
  let line = "";
  for (const w of words) {
    const test = line ? `${line} ${w}` : w;
    if (ctx.measureText(test).width > maxWidth && line) {
      lines.push(line);
      line = w;
    } else {
      line = test;
    }
  }
  if (line) lines.push(line);
  return lines;
}

function foldSearch(raw: string): string {
  return raw
    .replace(/İ/g, "i")
    .replace(/I/g, "ı")
    .toLowerCase()
    .replace(/\u0307/g, "")
    .replace(/ı/g, "i")
    .replace(/ş/g, "s")
    .replace(/ğ/g, "g")
    .replace(/ü/g, "u")
    .replace(/ö/g, "o")
    .replace(/ç/g, "c")
    .trim();
}

export interface QuoteStoryOption {
  id: string;
  title: string;
  authorName?: string;
  coverUrl?: string;
}

interface QuoteStudioPanelProps {
  stories: QuoteStoryOption[];
  authorName: string;
  onToast: (msg: string, ok: boolean) => void;
}

export function QuoteStudioPanel({
  stories,
  authorName,
  onToast,
}: QuoteStudioPanelProps) {
  const { t } = useI18n();
  const [templateIdx, setTemplateIdx] = useState(4);
  const [fontIdx, setFontIdx] = useState(0);
  const [quote, setQuote] = useState(() =>
    t("webQuoteDefaultText", "Once words are written, they are never forgotten.")
  );
  const [storyTitle, setStoryTitle] = useState(
    () => stories[0]?.title || t("webQuoteDefaultStoryTitle", "Codex Story")
  );
  const [author, setAuthor] = useState(() => stories[0]?.authorName || authorName);
  const [selectedStory, setSelectedStory] = useState<QuoteStoryOption | null>(
    () => stories[0] || null
  );
  const [pickerTab, setPickerTab] = useState<"search" | "mine">(
    stories.length > 0 ? "search" : "search"
  );
  const [storySearchQuery, setStorySearchQuery] = useState("");
  const [catalogStories, setCatalogStories] = useState<QuoteStoryOption[]>([]);
  const [loadingCatalog, setLoadingCatalog] = useState(true);
  const [rendering, setRendering] = useState(false);

  useEffect(() => {
    if (!document.getElementById(FONT_LINK_ID)) {
      const link = document.createElement("link");
      link.id = FONT_LINK_ID;
      link.rel = "stylesheet";
      link.href = FONT_CSS_URL;
      document.head.appendChild(link);
    }
  }, []);

  // Load published Codex stories pool so users can search & quote ANY story
  useEffect(() => {
    let active = true;
    const loadCatalog = async () => {
      setLoadingCatalog(true);
      try {
        const [popSnap, newSnap] = await Promise.all([
          getDocs(
            query(
              collection(db, "stories"),
              where("isPublished", "==", true),
              orderBy("stats.views", "desc"),
              limit(80)
            )
          ).catch(() => null),
          getDocs(
            query(
              collection(db, "stories"),
              where("isPublished", "==", true),
              orderBy("publishedDate", "desc"),
              limit(80)
            )
          ).catch(() => null),
        ]);
        if (!active) return;
        const map = new Map<string, QuoteStoryOption>();
        for (const snap of [popSnap, newSnap]) {
          if (!snap) continue;
          for (const d of snap.docs) {
            if (map.has(d.id)) continue;
            const data = d.data() as Record<string, unknown>;
            if (data.isMature === true) continue;
            map.set(d.id, {
              id: d.id,
              title: getStoryTitleDisplay(String(data.title || ""), t),
              authorName: getAuthorNameDisplay(String(data.authorName || ""), t),
              coverUrl: sanitizeCoverUrl(data.coverUrl || data.img),
            });
          }
        }
        setCatalogStories(Array.from(map.values()));
      } finally {
        if (active) setLoadingCatalog(false);
      }
    };
    loadCatalog();
    return () => {
      active = false;
    };
  }, [t]);

  const filteredCatalog = useMemo(() => {
    const source = pickerTab === "mine" ? stories : catalogStories;
    const qFold = foldSearch(storySearchQuery);
    if (!qFold) return source.slice(0, 8);
    return source
      .filter(
        (s) =>
          foldSearch(s.title).includes(qFold) ||
          foldSearch(s.authorName || "").includes(qFold)
      )
      .slice(0, 12);
  }, [pickerTab, stories, catalogStories, storySearchQuery]);

  const handleSelectStory = (item: QuoteStoryOption) => {
    setSelectedStory(item);
    setStoryTitle(item.title);
    if (item.authorName) {
      setAuthor(item.authorName);
    }
  };

  const tmpl = TEMPLATES[templateIdx];
  const font = FONTS[fontIdx];
  const isPolaroid = templateIdx === 9;
  const displayQuote = quote.length > 300 ? `${quote.slice(0, 300)}...` : quote;

  const background = useMemo(
    () =>
      tmpl.bg.length > 1
        ? `linear-gradient(135deg, ${tmpl.bg[0]}, ${tmpl.bg[1]})`
        : tmpl.bg[0],
    [tmpl]
  );

  const renderCanvas = async (): Promise<HTMLCanvasElement | null> => {
    try {
      await Promise.allSettled([
        document.fonts.load(`italic 500 54px "${font}"`),
        document.fonts.load(`800 39px "Outfit"`),
        document.fonts.load(`italic 400 36px "Outfit"`),
      ]);
    } catch {
      // fall back to system serif/sans
    }

    const canvas = document.createElement("canvas");
    canvas.width = 1080;
    canvas.height = 1920;
    const ctx = canvas.getContext("2d");
    if (!ctx) return null;

    if (tmpl.bg.length > 1) {
      const grad = ctx.createLinearGradient(0, 0, 1080, 1920);
      grad.addColorStop(0, tmpl.bg[0]);
      grad.addColorStop(1, tmpl.bg[1] ?? tmpl.bg[0]);
      ctx.fillStyle = grad;
    } else {
      ctx.fillStyle = tmpl.bg[0];
    }
    ctx.fillRect(0, 0, 1080, 1920);

    if (isPolaroid) {
      ctx.strokeStyle = "#D1D5DB";
      ctx.lineWidth = 24;
      ctx.strokeRect(12, 12, 1056, 1896);
    }

    ctx.strokeStyle = hexAlpha(tmpl.sub, 0.2);
    ctx.lineWidth = 3;
    roundedRectPath(ctx, 42, 42, 996, 1836, 42);
    ctx.stroke();

    ctx.font = '700 29px "JetBrains Mono", ui-monospace, monospace';
    const badgeText = t("webQuoteCardUpper", "QUOTE CARD");
    const badgeW = ctx.measureText(badgeText).width + 60;
    ctx.fillStyle = hexAlpha(tmpl.sub, 0.14);
    roundedRectPath(ctx, 78, 84, badgeW, 58, 18);
    ctx.fill();
    ctx.strokeStyle = hexAlpha(tmpl.sub, 0.3);
    ctx.lineWidth = 2.4;
    roundedRectPath(ctx, 78, 84, badgeW, 58, 18);
    ctx.stroke();
    ctx.fillStyle = tmpl.text;
    ctx.textAlign = "left";
    ctx.textBaseline = "middle";
    ctx.fillText(badgeText, 108, 115);

    ctx.font = "90px Georgia, serif";
    ctx.fillStyle = hexAlpha(tmpl.text, 0.65);
    ctx.textAlign = "right";
    ctx.fillText("”", 1002, 118);

    // Dynamic typography scaling so 300-char quotes NEVER collide with bottom CODEX watermark!
    const bodyText = `“${displayQuote}”`;
    let fontPx = displayQuote.length > 220 ? 40 : displayQuote.length > 140 ? 48 : 54;
    let lineHeight = Math.round(fontPx * 1.52);
    ctx.font = `italic 500 ${fontPx}px "${font}", Georgia, serif`;
    let lines = wrapText(ctx, bodyText, 840);
    while (lines.length * lineHeight > 1060 && fontPx > 30) {
      fontPx -= 4;
      lineHeight = Math.round(fontPx * 1.48);
      ctx.font = `italic 500 ${fontPx}px "${font}", Georgia, serif`;
      lines = wrapText(ctx, bodyText, 840);
    }
    const blockH = lines.length * lineHeight;
    const centerY = 850;
    ctx.fillStyle = tmpl.text;
    ctx.textAlign = "center";
    let y = centerY - blockH / 2 + lineHeight / 2;
    for (const line of lines) {
      ctx.fillText(line, 540, y, 880);
      y += lineHeight;
    }

    const ornY = Math.min(1530, centerY + blockH / 2 + 56);
    ctx.strokeStyle = hexAlpha(tmpl.sub, 0.45);
    ctx.lineWidth = 4.5;
    ctx.beginPath();
    ctx.moveTo(540 - 100, ornY);
    ctx.lineTo(540 - 28, ornY);
    ctx.moveTo(540 + 28, ornY);
    ctx.lineTo(540 + 100, ornY);
    ctx.stroke();
    ctx.fillStyle = tmpl.sub;
    ctx.beginPath();
    ctx.arc(540, ornY, 7.5, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = tmpl.text;
    ctx.font = '800 39px "Outfit", system-ui, sans-serif';
    const titleText = storyTitle.toUpperCase();
    ctx.fillText(
      ctx.measureText(titleText).width > 900
        ? `${titleText.slice(0, 34)}…`
        : titleText,
      540,
      ornY + 76,
      900
    );

    ctx.fillStyle = hexAlpha(tmpl.sub, 0.85);
    ctx.font = 'italic 400 36px "Outfit", system-ui, sans-serif';
    ctx.fillText(`— ${author}`, 540, ornY + 132, 880);

    ctx.font = '900 32px "Outfit", system-ui, sans-serif';
    const pillText = "C O D E X";
    const pillW = ctx.measureText(pillText).width + 130;
    const pillX = 540 - pillW / 2;
    const pillY = 1756;
    ctx.fillStyle = hexAlpha(tmpl.text, 0.08);
    roundedRectPath(ctx, pillX, pillY, pillW, 76, 38);
    ctx.fill();
    ctx.strokeStyle = hexAlpha(tmpl.sub, 0.35);
    ctx.lineWidth = 2.7;
    roundedRectPath(ctx, pillX, pillY, pillW, 76, 38);
    ctx.stroke();
    try {
      const logo = await new Promise<HTMLImageElement>((resolve, reject) => {
        const img = new Image();
        img.onload = () => resolve(img);
        img.onerror = reject;
        img.src = "/logo.png";
      });
      ctx.drawImage(logo, pillX + 26, pillY + 16, 44, 44);
    } catch {
      // logo optional
    }
    ctx.fillStyle = tmpl.text;
    ctx.fillText(pillText, 540 + 24, pillY + 40);

    return canvas;
  };

  const handleDownload = async () => {
    if (rendering) return;
    setRendering(true);
    try {
      const canvas = await renderCanvas();
      if (!canvas) return;
      const a = document.createElement("a");
      a.href = canvas.toDataURL("image/png");
      a.download = `codex-quote-${Date.now()}.png`;
      a.click();
      onToast(
        t("webQuoteDownloaded", "Quote card downloaded (1080x1920)."),
        true
      );
    } finally {
      setRendering(false);
    }
  };

  const handleShare = async () => {
    if (rendering) return;
    setRendering(true);
    try {
      const canvas = await renderCanvas();
      if (!canvas) return;
      const blob = await new Promise<Blob | null>((resolve) =>
        canvas.toBlob(resolve, "image/png")
      );
      if (!blob) return;
      const file = new File([blob], `codex-quote-${Date.now()}.png`, {
        type: "image/png",
      });
      const shareData = {
        files: [file],
        text: `📖 ${storyTitle} — ${author}`,
      };
      if (navigator.canShare?.(shareData)) {
        await navigator.share(shareData);
        onToast(t("webQuoteSharedSuccess", "Quote shared!"), true);
      } else {
        const a = document.createElement("a");
        a.href = URL.createObjectURL(blob);
        a.download = file.name;
        a.click();
        URL.revokeObjectURL(a.href);
        onToast(
          t(
            "webShareUnsupportedDownloaded",
            "Sharing not supported; card downloaded."
          ),
          true
        );
      }
    } catch (err) {
      if (!(err instanceof DOMException && err.name === "AbortError")) {
        onToast(
          t("webShareErrorGeneric", "An error occurred while sharing."),
          false
        );
      }
    } finally {
      setRendering(false);
    }
  };

  return (
    <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
      {/* Controls */}
      <div className="lg:col-span-7 folio-bento p-5 sm:p-6 space-y-5">
        <h2 className="folio-display text-xl font-bold flex items-center gap-2">
          <Sparkles className="h-5 w-5 text-coral" />
          <span>{t("quoteStudioTitle", "Quote Studio")}</span>
        </h2>

        {/* Story Search & Picker (Search ANY Story on Codex or My Stories) */}
        <div className="rounded-[18px] border border-border-subtle bg-canvas/85 p-4 space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <span className="folio-badge folio-badge-petrol !text-[10px]">
              <BookOpen className="h-3 w-3" />
              {t("quoteStudioSearchStoryLabel", "Find a Story to Quote")}
            </span>
            <div className="flex items-center gap-1 rounded-[10px] border border-border-subtle bg-card p-0.5">
              <button
                type="button"
                onClick={() => setPickerTab("search")}
                className={`rounded-[8px] px-2.5 py-1 text-[11px] font-bold transition-colors cursor-pointer ${
                  pickerTab === "search"
                    ? "bg-[var(--signal-coral)] text-white"
                    : "text-ink-secondary hover:text-ink-primary"
                }`}
              >
                {t("quoteStudioAllStoriesTab", "Search Codex")}
              </button>
              {stories.length > 0 && (
                <button
                  type="button"
                  onClick={() => setPickerTab("mine")}
                  className={`rounded-[8px] px-2.5 py-1 text-[11px] font-bold transition-colors cursor-pointer ${
                    pickerTab === "mine"
                      ? "bg-[var(--signal-coral)] text-white"
                      : "text-ink-secondary hover:text-ink-primary"
                  }`}
                >
                  {t("quoteStudioMyStoriesTab", "My Stories")} ({stories.length})
                </button>
              )}
            </div>
          </div>

          <div className="relative flex items-center">
            <Search className="pointer-events-none absolute left-3 h-4 w-4 text-coral" />
            <input
              type="text"
              value={storySearchQuery}
              onChange={(e) => setStorySearchQuery(e.target.value)}
              placeholder={t(
                "quoteStudioSearchPlaceholder",
                "Search any story or author on Codex..."
              )}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-card pl-9 pr-9 text-sm outline-none focus:border-coral"
            />
            {storySearchQuery && (
              <button
                type="button"
                onClick={() => setStorySearchQuery("")}
                className="absolute right-2.5 text-ink-muted hover:text-ink-primary cursor-pointer"
                aria-label={t("webClearSearchAria", "Clear search")}
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>

          {loadingCatalog && pickerTab === "search" && catalogStories.length === 0 ? (
            <div className="flex items-center justify-center py-4 text-xs text-ink-muted gap-2">
              <Loader2 className="h-4 w-4 animate-spin text-coral" />
              <span>{t("loading", "Loading...")}</span>
            </div>
          ) : filteredCatalog.length > 0 ? (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 max-h-[210px] overflow-y-auto folio-scroll pr-1">
              {filteredCatalog.map((item) => {
                const isPicked = selectedStory?.id === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    onClick={() => handleSelectStory(item)}
                    className={`flex items-center gap-2.5 rounded-[12px] border p-2 text-left transition-all cursor-pointer ${
                      isPicked
                        ? "border-coral bg-[var(--signal-coral)]/10"
                        : "border-border-subtle bg-card hover:border-coral/60"
                    }`}
                  >
                    <div className="h-11 w-8 shrink-0 overflow-hidden rounded-[6px] bg-elevated flex items-center justify-center">
                      <SafeImg
                        src={item.coverUrl}
                        alt={item.title}
                        className="h-full w-full object-cover"
                        fallback={<BookOpen className="h-4 w-4 text-coral" />}
                      />
                    </div>
                    <div className="min-w-0 flex-1">
                      <div className="truncate text-xs font-bold text-ink-primary">
                        {item.title}
                      </div>
                      {item.authorName && (
                        <div className="truncate text-[11px] text-ink-muted">
                          {item.authorName}
                        </div>
                      )}
                    </div>
                    {isPicked && (
                      <Check className="h-4 w-4 text-coral shrink-0" />
                    )}
                  </button>
                );
              })}
            </div>
          ) : (
            <div className="py-3 text-center text-xs text-ink-muted">
              {t("quoteStudioNoStoriesMatch", "No matching stories found.")}
            </div>
          )}
        </div>

        {/* Quote Text */}
        <div>
          <div className="flex items-center justify-between mb-2">
            <span className="folio-badge folio-badge-coral !text-[10px]">
              {t("webQuoteTextUpper", "QUOTE TEXT")}
            </span>
            <span
              className={`folio-badge !text-[10px] ${
                quote.length >= 280 ? "folio-badge-coral" : ""
              }`}
            >
              {quote.length}/300
            </span>
          </div>
          <textarea
            rows={4}
            maxLength={300}
            value={quote}
            onChange={(e) => setQuote(e.target.value)}
            placeholder={t(
              "webQuoteInputPlaceholder",
              "A memorable sentence from your story..."
            )}
            className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm outline-none focus:border-coral"
          />
        </div>

        {/* Manual / Selected Title & Author Override */}
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div>
            <label className="block text-xs font-semibold text-ink-secondary mb-1">
              {t("quoteStudioSelectedStory", "Selected Story")}
            </label>
            <input
              type="text"
              value={storyTitle}
              onChange={(e) => setStoryTitle(e.target.value)}
              placeholder={t("storyTitleLabel", "Story title")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm outline-none focus:border-coral"
            />
          </div>
          <div>
            <label className="block text-xs font-semibold text-ink-secondary mb-1">
              {t("webAuthorNameLabel", "Author Name")}
            </label>
            <input
              type="text"
              value={author}
              onChange={(e) => setAuthor(e.target.value)}
              placeholder={t("webAuthorNameLabel", "Author name")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm outline-none focus:border-coral"
            />
          </div>
        </div>

        {/* Templates */}
        <div>
          <span className="block text-xs font-semibold text-ink-secondary mb-2">
            {t("webTemplateLabel", "Template")} ·{" "}
            {t(tmpl.nameKey, tmpl.defaultName)}
          </span>
          <div className="folio-scroll flex gap-2 overflow-x-auto pb-2">
            {TEMPLATES.map((item, i) => (
              <button
                key={item.nameKey}
                type="button"
                title={t(item.nameKey, item.defaultName)}
                onClick={() => setTemplateIdx(i)}
                className={`h-11 w-11 shrink-0 rounded-full border-2 cursor-pointer transition-transform ${
                  templateIdx === i
                    ? "border-coral scale-110"
                    : "border-border-subtle"
                }`}
                style={{
                  background:
                    item.bg.length > 1
                      ? `linear-gradient(135deg, ${item.bg[0]}, ${item.bg[1]})`
                      : item.bg[0],
                }}
                aria-label={t(item.nameKey, item.defaultName)}
              />
            ))}
          </div>
        </div>

        {/* Fonts */}
        <div>
          <span className="block text-xs font-semibold text-ink-secondary mb-2">
            {t("webFontLabel", "Font")}
          </span>
          <div className="folio-scroll flex gap-2 overflow-x-auto pb-2">
            {FONTS.map((f, i) => (
              <button
                key={f}
                type="button"
                onClick={() => setFontIdx(i)}
                className={`shrink-0 rounded-full border px-4 py-2 text-[13px] font-semibold cursor-pointer transition-colors ${
                  fontIdx === i
                    ? "border-contrast-block bg-contrast-block text-contrast-ink"
                    : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral"
                }`}
                style={{ fontFamily: `"${f}", serif` }}
              >
                {f}
              </button>
            ))}
          </div>
        </div>

        {/* Actions */}
        <div className="flex flex-wrap gap-2 pt-1">
          <button
            type="button"
            onClick={handleShare}
            disabled={rendering}
            className="folio-btn folio-btn-coral"
          >
            <Share2 className="h-4 w-4" />
            <span>
              {rendering
                ? t("webPreparingBtn", "Preparing...")
                : t("share", "Share")}
            </span>
          </button>
          <button
            type="button"
            onClick={handleDownload}
            disabled={rendering}
            className="folio-btn folio-btn-outline"
          >
            <Download className="h-4 w-4" />
            <span>
              {t("webDownloadPngBtn", "Download PNG (1080x1920)")}
            </span>
          </button>
        </div>
      </div>

      {/* Live 9:16 Preview */}
      <div className="lg:col-span-5 flex items-start justify-center">
        <div
          className="w-full max-w-[340px] aspect-[9/16] flex flex-col p-6 shadow-xl sticky top-24"
          style={{
            background,
            color: tmpl.text,
            borderRadius: isPolaroid ? 10 : 22,
            border: isPolaroid
              ? "8px solid #D1D5DB"
              : "1px solid var(--border-subtle)",
          }}
        >
          <div
            className="flex flex-1 flex-col rounded-[14px] p-4"
            style={{ border: `1px solid ${hexAlpha(tmpl.sub, 0.2)}` }}
          >
            <div className="flex items-center justify-between">
              <span
                className="folio-mono rounded-[8px] px-2.5 py-1 text-[9px] font-bold tracking-[0.1em]"
                style={{
                  backgroundColor: hexAlpha(tmpl.sub, 0.14),
                  border: `1px solid ${hexAlpha(tmpl.sub, 0.3)}`,
                }}
              >
                {t("webQuoteCardUpper", "QUOTE CARD")}
              </span>
              <Quote
                className="h-6 w-6"
                style={{ color: hexAlpha(tmpl.text, 0.65) }}
              />
            </div>
            <div className="flex flex-1 flex-col items-center justify-center text-center">
              <p
                className="text-[17px] leading-[1.58]"
                style={{
                  fontFamily: `"${font}", Georgia, serif`,
                  fontStyle: "italic",
                  fontWeight: 500,
                }}
              >
                “{displayQuote}”
              </p>
              <div className="mt-5 flex items-center gap-2">
                <span
                  className="h-[1.5px] w-6"
                  style={{ backgroundColor: hexAlpha(tmpl.sub, 0.45) }}
                />
                <span
                  className="h-[5px] w-[5px] rounded-full"
                  style={{ backgroundColor: tmpl.sub }}
                />
                <span
                  className="h-[1.5px] w-6"
                  style={{ backgroundColor: hexAlpha(tmpl.sub, 0.45) }}
                />
              </div>
              <div
                className="mt-3.5 max-w-full truncate text-[12px] font-extrabold tracking-[0.12em]"
                style={{ fontFamily: '"Outfit", system-ui, sans-serif' }}
              >
                {storyTitle.toUpperCase()}
              </div>
              <div
                className="mt-1 max-w-full truncate text-[11px] italic"
                style={{
                  color: hexAlpha(tmpl.sub, 0.85),
                  fontFamily: '"Outfit", system-ui, sans-serif',
                }}
              >
                — {author}
              </div>
            </div>
            <div className="flex justify-center">
              <span
                className="inline-flex items-center gap-1.5 rounded-full px-3 py-1.5"
                style={{
                  backgroundColor: hexAlpha(tmpl.text, 0.08),
                  border: `1px solid ${hexAlpha(tmpl.sub, 0.35)}`,
                }}
              >
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img
                  src="/logo.png"
                  alt=""
                  className="h-4 w-4 object-contain"
                />
                <span
                  className="text-[10px] font-black tracking-[0.25em]"
                  style={{ fontFamily: '"Outfit", system-ui, sans-serif' }}
                >
                  CODEX
                </span>
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
