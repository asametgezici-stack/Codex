      export interface ContentBlock {
  type: "heading" | "quote" | "paragraph";
  text: string;
}

/**
 * Extracts readable paragraphs from plain text, HTML fragments, Quill Delta,
 * or AppFlowy document JSON saved by the Codex mobile/web editor.
 */
export function extractCleanChapterText(raw: unknown): string {
  if (raw == null) return "";
  const str = typeof raw === "string" ? raw.trim() : JSON.stringify(raw);
  if (!str) return "";

  const looksLikeEditorJson =
    str.startsWith("{") ||
    str.startsWith("[") ||
    str.includes('"document"') ||
    str.includes('"delta"') ||
    str.includes('"insert"');

  if (looksLikeEditorJson) {
    const parseAttempts = [
      str,
      // Sanitize unescaped raw newlines/tabs inside legacy stored JSON strings
      str.replace(/\r/g, "\\r").replace(/\n/g, "\\n").replace(/\t/g, "\\t"),
    ];
    for (const candidate of parseAttempts) {
      try {
        const decoded = JSON.parse(candidate);
        const chunks: string[] = [];
        collectNodeText(decoded, chunks);
        const extracted = normalizeCollectedText(chunks.join(""));
        if (extracted) return extracted;
      } catch {
        // Try next strategy
      }
    }

    // Last-resort regex extractor if JSON is truncated or malformed
    const regexChunks: string[] = [];
    const insertRe = /"insert"\s*:\s*"((?:[^"\\]|\\.|[\r\n])*)"/g;
    let match: RegExpExecArray | null;
    while ((match = insertRe.exec(str)) !== null) {
      try {
        regexChunks.push(JSON.parse(`"${match[1].replace(/\r/g, "\\r").replace(/\n/g, "\\n")}"`));
      } catch {
        regexChunks.push(match[1].replace(/\\n/g, "\n").replace(/\\"/g, '"'));
      }
    }
    const regexExtracted = normalizeCollectedText(regexChunks.join("\n"));
    if (regexExtracted) return regexExtracted;

    return str
      .replace(/\{"type":"paragraph"[^}]*\}/g, "")
      .replace(/\{"delta":\[\]\}/g, "")
      .replace(/"\}]\}\},?/g, "")
      .replace(/\\n/g, "\n")
      .replace(/\\"/g, '"')
      .trim();
  }

  // Strip basic HTML tags while preserving line breaks cleanly
  if (/<(p|br|div|h[1-6]|li|blockquote)\b/i.test(str)) {
    return str
      .replace(/<br\s*\/?>/gi, "\n")
      .replace(/<\/(p|div|h[1-6]|li|blockquote)>/gi, "\n\n")
      .replace(/<[^>]+>/g, "")
      .replace(/&nbsp;/g, " ")
      .replace(/&amp;/g, "&")
      .replace(/&lt;/g, "<")
      .replace(/&gt;/g, ">")
      .replace(/&quot;/g, '"')
      .trim();
  }

  return str;
}

function normalizeCollectedText(rawText: string): string {
  return rawText
    .replace(/\r\n/g, "\n")
    .replace(/\n{3,}/g, "\n\n")
    .trim();
}

function collectNodeText(node: unknown, out: string[]): void {
  if (node == null) return;
  if (typeof node === "string") {
    const trimmed = node.trim();
    if (
      (trimmed.startsWith("{") || trimmed.startsWith("[")) &&
      (trimmed.includes('"document"') ||
        trimmed.includes('"delta"') ||
        trimmed.includes('"insert"'))
    ) {
      try {
        collectNodeText(JSON.parse(trimmed), out);
        return;
      } catch {
        // Not valid nested JSON; emit as text
      }
    }
    out.push(node);
    return;
  }
  if (Array.isArray(node)) {
    for (const item of node) {
      collectNodeText(item, out);
    }
    return;
  }
  if (typeof node === "object") {
    const rec = node as Record<string, unknown>;
    const nodeType = typeof rec.type === "string" ? rec.type.toLowerCase() : "";

    if ("document" in rec) {
      collectNodeText(rec.document, out);
      return;
    }
    if ("ops" in rec) {
      collectNodeText(rec.ops, out);
      out.push("\n");
      return;
    }
    if (typeof rec.insert === "string") {
      out.push(rec.insert);
      return;
    }

    const beforeLen = out.length;
    if (nodeType === "heading" || nodeType === "h1" || nodeType === "h2" || nodeType === "h3") {
      out.push("## ");
    } else if (nodeType === "quote" || nodeType === "blockquote") {
      out.push("> ");
    }

    if ("data" in rec) {
      collectNodeText(rec.data, out);
    }
    if ("delta" in rec) {
      collectNodeText(rec.delta, out);
      out.push("\n");
    }
    if (typeof rec.text === "string") {
      out.push(rec.text);
    }
    if (Array.isArray(rec.children)) {
      for (const child of rec.children) {
        collectNodeText(child, out);
      }
      out.push("\n");
    }

    if (out.length === beforeLen + 1 && (out[beforeLen] === "## " || out[beforeLen] === "> ")) {
      out.pop();
    }
  }
}

export function parseChapterBlocks(raw: unknown): ContentBlock[] {
  const clean = extractCleanChapterText(raw);
  if (!clean) return [];

  const lines = clean
    .split(/\r?\n+/)
    .map((line) => line.trim())
    .filter(Boolean);

  return lines.map((line) => {
    if (line.startsWith("# ") || line.startsWith("## ") || line.startsWith("### ")) {
      return { type: "heading", text: line.replace(/^#{1,3}\s+/, "") };
    }
    if (line.startsWith("> ")) {
      return { type: "quote", text: line.replace(/^>\s+/, "") };
    }
    return { type: "paragraph", text: line };
  });
}

export function formatCompactNumber(num: number): string {
  const safe = Number.isFinite(num) ? num : 0;
  if (safe >= 1_000_000) return `${(safe / 1_000_000).toFixed(1)}M`;
  if (safe >= 1_000) return `${(safe / 1_000).toFixed(1)}K`;
  return String(safe);
}

export function estimateReadingMinutes(wordCount: number): string {
  const mins = Math.max(1, Math.ceil((wordCount || 0) / 200));
  if (mins >= 60) {
    const h = Math.floor(mins / 60);
    const m = mins % 60;
    return m > 0 ? `${h} sa ${m} dk` : `${h} sa`;
  }
  return `${mins} dk`;
}

export function formatRelativeTr(isoDate?: string): string {
  if (!isoDate) return "";
  const ts = Date.parse(isoDate);
  if (Number.isNaN(ts)) return "";
  const diffSec = Math.max(0, Math.floor((Date.now() - ts) / 1000));
  if (diffSec < 60) return "Az önce";
  const diffMin = Math.floor(diffSec / 60);
  if (diffMin < 60) return `${diffMin} dk önce`;
  const diffHour = Math.floor(diffMin / 60);
  if (diffHour < 24) return `${diffHour} sa önce`;
  const diffDay = Math.floor(diffHour / 24);
  if (diffDay < 30) return `${diffDay} gün önce`;
  return new Date(ts).toLocaleDateString("tr-TR", {
    day: "numeric",
    month: "short",
    year: "numeric",
  });
}

const BROKEN_IMAGE_HOST_PATTERNS = [
  "picsum.photos",
  "hikaye-uygulamasi-62d96",
  "image.pollinations.ai",
  "standardebooks.org/images/covers/",
  "gutenberg.org/cache/epub/",
];

export function sanitizeCoverUrl(raw: unknown): string {
  const url = String(raw || "").trim();
  if (!url) return "";
  if (url.startsWith("/")) return url;
  if (!url.startsWith("http")) return "";
  const lower = url.toLowerCase();
  for (const pattern of BROKEN_IMAGE_HOST_PATTERNS) {
    if (lower.includes(pattern)) {
      return "";
    }
  }
  return url;
}

export function normalizeUsernameSlug(raw: unknown): string {
  const s = String(raw || "")
    .trim()
    .replace(/^@+/, "")
    .toLowerCase()
    .replace(/\s+/g, "")
    .replace(/[^a-z0-9._-]/g, "");
  return s;
}

export function getStoryHref(story: {
  id: string;
  authorUsername?: string;
}): string {
  const slug = normalizeUsernameSlug(story.authorUsername);
  if (slug) {
    return `/story/${encodeURIComponent(slug)}/${encodeURIComponent(story.id)}`;
  }
  return `/story/${encodeURIComponent(story.id)}`;
}
