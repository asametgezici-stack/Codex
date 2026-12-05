"use client";

import React, { useEffect, useMemo, useState } from "react";
import { Download, Quote, Share2, Sparkles } from "lucide-react";

interface QuoteTemplate {
  name: string;
  bg: [string] | [string, string];
  text: string;
  sub: string;
}

const TEMPLATES: QuoteTemplate[] = [
  { name: "Editoryal", bg: ["#FAF7F0"], text: "#181816", sub: "#6B6A64" },
  { name: "Obsidyen", bg: ["#0D0F14", "#1C2029"], text: "#F5F5F0", sub: "#A0A4AD" },
  { name: "Bordo Folio", bg: ["#2B1018", "#561D2C"], text: "#FDF7F0", sub: "#E0B4A4" },
  { name: "Gün Batımı", bg: ["#C23B1F", "#E6833A"], text: "#FFFFFF", sub: "#FFE4CE" },
  { name: "Petrol", bg: ["#0E3D4F", "#17667A"], text: "#F2F8FA", sub: "#9AD0DC" },
  { name: "Orman", bg: ["#153226", "#265440"], text: "#F1F7F3", sub: "#A9D3BE" },
  { name: "Parşömen", bg: ["#F8F4EA", "#EAE1CD"], text: "#3A2416", sub: "#70503C" },
  { name: "Gece Kadife", bg: ["#161326", "#2B234A"], text: "#F4EFE6", sub: "#D9B26F" },
  { name: "Gül Kurusu", bg: ["#421C2D", "#7B3854"], text: "#FFF5F8", sub: "#F2C2D4" },
  { name: "Polaroid", bg: ["#FFFFFF"], text: "#1A1A1A", sub: "#6D6D6D" },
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

interface QuoteStudioPanelProps {
  stories: Array<{ id: string; title: string }>;
  authorName: string;
  onToast: (msg: string, ok: boolean) => void;
}

export function QuoteStudioPanel({ stories, authorName, onToast }: QuoteStudioPanelProps) {
  const [templateIdx, setTemplateIdx] = useState(4);
  const [fontIdx, setFontIdx] = useState(0);
  const [quote, setQuote] = useState(
    "Kelimeler bir kez yazıldığında asla unutulmazlar."
  );
  const [storyTitleOverride, setStoryTitle] = useState<string | null>(null);
  const storyTitle =
    storyTitleOverride &&
    (stories.length === 0 || stories.some((s) => s.title === storyTitleOverride))
      ? storyTitleOverride
      : stories[0]?.title || "Codex Hikayesi";
  const [author, setAuthor] = useState(authorName);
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

  const t = TEMPLATES[templateIdx];
  const font = FONTS[fontIdx];
  const isPolaroid = templateIdx === 9;
  const displayQuote = quote.length > 300 ? `${quote.slice(0, 300)}...` : quote;

  const background = useMemo(
    () =>
      t.bg.length > 1
        ? `linear-gradient(135deg, ${t.bg[0]}, ${t.bg[1]})`
        : t.bg[0],
    [t]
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

    // Background
    if (t.bg.length > 1) {
      const grad = ctx.createLinearGradient(0, 0, 1080, 1920);
      grad.addColorStop(0, t.bg[0]);
      grad.addColorStop(1, t.bg[1] ?? t.bg[0]);
      ctx.fillStyle = grad;
    } else {
      ctx.fillStyle = t.bg[0];
    }
    ctx.fillRect(0, 0, 1080, 1920);

    if (isPolaroid) {
      ctx.strokeStyle = "#D1D5DB";
      ctx.lineWidth = 24;
      ctx.strokeRect(12, 12, 1056, 1896);
    }

    // Inner hairline frame
    ctx.strokeStyle = hexAlpha(t.sub, 0.2);
    ctx.lineWidth = 3;
    roundedRectPath(ctx, 42, 42, 996, 1836, 42);
    ctx.stroke();

    // Header badge
    ctx.font = '700 29px "JetBrains Mono", ui-monospace, monospace';
    const badgeText = "ALINTI KARTI";
    const badgeW = ctx.measureText(badgeText).width + 60;
    ctx.fillStyle = hexAlpha(t.sub, 0.14);
    roundedRectPath(ctx, 78, 84, badgeW, 58, 18);
    ctx.fill();
    ctx.strokeStyle = hexAlpha(t.sub, 0.3);
    ctx.lineWidth = 2.4;
    roundedRectPath(ctx, 78, 84, badgeW, 58, 18);
    ctx.stroke();
    ctx.fillStyle = t.text;
    ctx.textAlign = "left";
    ctx.textBaseline = "middle";
    ctx.fillText(badgeText, 108, 115);

    // Quote glyph
    ctx.font = "90px Georgia, serif";
    ctx.fillStyle = hexAlpha(t.text, 0.65);
    ctx.textAlign = "right";
    ctx.fillText("”", 1002, 118);

    // Quote body
    ctx.font = `italic 500 54px "${font}", Georgia, serif`;
    const bodyText = `“${displayQuote}”`;
    const lines = wrapText(ctx, bodyText, 840);
    const lineHeight = 85;
    const blockH = lines.length * lineHeight;
    const centerY = 880;
    ctx.fillStyle = t.text;
    ctx.textAlign = "center";
    let y = centerY - blockH / 2 + lineHeight / 2;
    for (const line of lines) {
      ctx.fillText(line, 540, y);
      y += lineHeight;
    }

    // Divider ornament
    const ornY = centerY + blockH / 2 + 66;
    ctx.strokeStyle = hexAlpha(t.sub, 0.45);
    ctx.lineWidth = 4.5;
    ctx.beginPath();
    ctx.moveTo(540 - 100, ornY);
    ctx.lineTo(540 - 28, ornY);
    ctx.moveTo(540 + 28, ornY);
    ctx.lineTo(540 + 100, ornY);
    ctx.stroke();
    ctx.fillStyle = t.sub;
    ctx.beginPath();
    ctx.arc(540, ornY, 7.5, 0, Math.PI * 2);
    ctx.fill();

    // Story title
    ctx.fillStyle = t.text;
    ctx.font = '800 39px "Outfit", system-ui, sans-serif';
    const titleText = storyTitle.toUpperCase();
    ctx.fillText(
      ctx.measureText(titleText).width > 900
        ? `${titleText.slice(0, 34)}…`
        : titleText,
      540,
      ornY + 84
    );

    // Author
    ctx.fillStyle = hexAlpha(t.sub, 0.85);
    ctx.font = 'italic 400 36px "Outfit", system-ui, sans-serif';
    ctx.fillText(`— ${author}`, 540, ornY + 144);

    // CODEX pill
    ctx.font = '900 32px "Outfit", system-ui, sans-serif';
    const pillText = "C O D E X";
    const pillW = ctx.measureText(pillText).width + 130;
    const pillX = 540 - pillW / 2;
    const pillY = 1756;
    ctx.fillStyle = hexAlpha(t.text, 0.08);
    roundedRectPath(ctx, pillX, pillY, pillW, 76, 38);
    ctx.fill();
    ctx.strokeStyle = hexAlpha(t.sub, 0.35);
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
    ctx.fillStyle = t.text;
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
      a.download = `codex-alinti-${Date.now()}.png`;
      a.click();
      onToast("Alıntı kartı indirildi (1080x1920).", true);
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
      const file = new File([blob], `codex-alinti-${Date.now()}.png`, {
        type: "image/png",
      });
      const shareData = {
        files: [file],
        text: `📖 ${storyTitle} — ${author}`,
      };
      if (navigator.canShare?.(shareData)) {
        await navigator.share(shareData);
        onToast("Alıntı paylaşıldı!", true);
      } else {
        const a = document.createElement("a");
        a.href = URL.createObjectURL(blob);
        a.download = file.name;
        a.click();
        URL.revokeObjectURL(a.href);
        onToast("Paylaşım desteklenmiyor; kart indirildi.", true);
      }
    } catch (err) {
      if (!(err instanceof DOMException && err.name === "AbortError")) {
        onToast("Paylaşım sırasında bir hata oluştu.", false);
      }
    } finally {
      setRendering(false);
    }
  };

  return (
    <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
      {/* Controls */}
      <div className="lg:col-span-6 folio-bento p-6 space-y-5">
        <h2 className="folio-display text-xl font-bold flex items-center gap-2">
          <Sparkles className="h-5 w-5 text-coral" />
          <span>Alıntı Kartı Stüdyosu</span>
        </h2>

        <div>
          <div className="flex items-center justify-between mb-2">
            <span className="folio-badge folio-badge-coral !text-[10px]">ALINTI METNİ</span>
            <span className={`folio-badge !text-[10px] ${quote.length >= 280 ? "folio-badge-coral" : ""}`}>
              {quote.length}/300
            </span>
          </div>
          <textarea
            rows={4}
            maxLength={300}
            value={quote}
            onChange={(e) => setQuote(e.target.value)}
            placeholder="Hikayenden unutulmaz bir cümle..."
            className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm outline-none focus:border-coral"
          />
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div>
            <label className="block text-xs font-semibold text-ink-secondary mb-1">
              Hikaye
            </label>
            {stories.length > 0 ? (
              <select
                value={storyTitle}
                onChange={(e) => setStoryTitle(e.target.value)}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm cursor-pointer"
              >
                {stories.map((s) => (
                  <option key={s.id} value={s.title}>
                    {s.title}
                  </option>
                ))}
              </select>
            ) : (
              <input
                type="text"
                value={storyTitle}
                onChange={(e) => setStoryTitle(e.target.value)}
                placeholder="Hikaye adı"
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            )}
          </div>
          <div>
            <label className="block text-xs font-semibold text-ink-secondary mb-1">
              Yazar Adı
            </label>
            <input
              type="text"
              value={author}
              onChange={(e) => setAuthor(e.target.value)}
              placeholder="Yazar adı"
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
          </div>
        </div>

        <div>
          <span className="block text-xs font-semibold text-ink-secondary mb-2">
            Şablon · {t.name}
          </span>
          <div className="folio-scroll flex gap-2 overflow-x-auto pb-2">
            {TEMPLATES.map((tmpl, i) => (
              <button
                key={tmpl.name}
                type="button"
                title={tmpl.name}
                onClick={() => setTemplateIdx(i)}
                className={`h-11 w-11 shrink-0 rounded-full border-2 cursor-pointer transition-transform ${
                  templateIdx === i ? "border-coral scale-110" : "border-border-subtle"
                }`}
                style={{
                  background:
                    tmpl.bg.length > 1
                      ? `linear-gradient(135deg, ${tmpl.bg[0]}, ${tmpl.bg[1]})`
                      : tmpl.bg[0],
                }}
                aria-label={tmpl.name}
              />
            ))}
          </div>
        </div>

        <div>
          <span className="block text-xs font-semibold text-ink-secondary mb-2">Yazı Tipi</span>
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

        <div className="flex flex-wrap gap-2 pt-1">
          <button
            type="button"
            onClick={handleShare}
            disabled={rendering}
            className="folio-btn folio-btn-coral"
          >
            <Share2 className="h-4 w-4" />
            <span>{rendering ? "Hazırlanıyor..." : "Paylaş"}</span>
          </button>
          <button
            type="button"
            onClick={handleDownload}
            disabled={rendering}
            className="folio-btn folio-btn-outline"
          >
            <Download className="h-4 w-4" />
            <span>PNG İndir (1080x1920)</span>
          </button>
        </div>
      </div>

      {/* Live preview */}
      <div className="lg:col-span-6 flex items-start justify-center">
        <div
          className="w-full max-w-[340px] aspect-[9/16] flex flex-col p-6 shadow-xl"
          style={{
            background,
            color: t.text,
            borderRadius: isPolaroid ? 10 : 22,
            border: isPolaroid ? "8px solid #D1D5DB" : "1px solid var(--border-subtle)",
          }}
        >
          <div
            className="flex flex-1 flex-col rounded-[14px] p-4"
            style={{ border: `1px solid ${hexAlpha(t.sub, 0.2)}` }}
          >
            <div className="flex items-center justify-between">
              <span
                className="folio-mono rounded-[8px] px-2.5 py-1 text-[9px] font-bold tracking-[0.1em]"
                style={{
                  backgroundColor: hexAlpha(t.sub, 0.14),
                  border: `1px solid ${hexAlpha(t.sub, 0.3)}`,
                }}
              >
                ALINTI KARTI
              </span>
              <Quote className="h-6 w-6" style={{ color: hexAlpha(t.text, 0.65) }} />
            </div>
            <div className="flex flex-1 flex-col items-center justify-center text-center">
              <p
                className="text-[17px] leading-[1.58]"
                style={{ fontFamily: `"${font}", Georgia, serif`, fontStyle: "italic", fontWeight: 500 }}
              >
                “{displayQuote}”
              </p>
              <div className="mt-5 flex items-center gap-2">
                <span className="h-[1.5px] w-6" style={{ backgroundColor: hexAlpha(t.sub, 0.45) }} />
                <span className="h-[5px] w-[5px] rounded-full" style={{ backgroundColor: t.sub }} />
                <span className="h-[1.5px] w-6" style={{ backgroundColor: hexAlpha(t.sub, 0.45) }} />
              </div>
              <div
                className="mt-3.5 max-w-full truncate text-[12px] font-extrabold tracking-[0.12em]"
                style={{ fontFamily: '"Outfit", system-ui, sans-serif' }}
              >
                {storyTitle.toUpperCase()}
              </div>
              <div
                className="mt-1 max-w-full truncate text-[11px] italic"
                style={{ color: hexAlpha(t.sub, 0.85), fontFamily: '"Outfit", system-ui, sans-serif' }}
              >
                — {author}
              </div>
            </div>
            <div className="flex justify-center">
              <span
                className="inline-flex items-center gap-1.5 rounded-full px-3 py-1.5"
                style={{
                  backgroundColor: hexAlpha(t.text, 0.08),
                  border: `1px solid ${hexAlpha(t.sub, 0.35)}`,
                }}
              >
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src="/logo.png" alt="" className="h-4 w-4 object-contain" />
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