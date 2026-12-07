export interface CoAuthorRosterEntry {
  uid: string;
  name: string;
  photoUrl: string;
  color: string;
  isPrimary: boolean;
}

export const CO_AUTHOR_PALETTE = [
  "#E84A27", // Primary Author — Signal Coral
  "#2563EB", // Co-Author 1 — Cobalt Ink Blue
  "#0F766E", // Co-Author 2 — Petrol Teal
  "#7C3AED", // Co-Author 3 — Royal Violet
  "#D97706", // Co-Author 4 — Warm Amber
  "#DB2777", // Co-Author 5 — Editorial Rose
] as const;

export function parseCoAuthorIds(raw: unknown): string[] {
  if (!Array.isArray(raw)) return [];
  const seen = new Set<string>();
  const out: string[] = [];
  for (const item of raw) {
    const uid = String(item || "").trim();
    if (uid && !seen.has(uid)) {
      seen.add(uid);
      out.push(uid);
    }
  }
  return out;
}

export function parseCoAuthorNamesMap(
  rawNames: unknown,
  coAuthorIds: string[],
  rawList?: unknown
): Record<string, string> {
  const map: Record<string, string> = {};
  if (rawNames && typeof rawNames === "object" && !Array.isArray(rawNames)) {
    for (const [k, v] of Object.entries(rawNames as Record<string, unknown>)) {
      const uid = k.trim();
      const name = String(v || "").trim();
      if (uid && name) map[uid] = name;
    }
  } else if (Array.isArray(rawNames)) {
    for (let i = 0; i < coAuthorIds.length && i < rawNames.length; i++) {
      const name = String(rawNames[i] || "").trim();
      if (name) map[coAuthorIds[i]] = name;
    }
  }
  if (Array.isArray(rawList)) {
    for (const entry of rawList) {
      if (entry && typeof entry === "object") {
        const rec = entry as Record<string, unknown>;
        const uid = String(rec.uid || "").trim();
        const name = String(rec.name || "").trim();
        if (uid && name && !map[uid]) map[uid] = name;
      }
    }
  }
  return map;
}

export function resolveCoAuthorColorMap(params: {
  authorId?: string;
  coAuthorIds?: string[];
  coAuthorColors?: Record<string, string>;
}): Record<string, string> {
  const primaryId = String(params.authorId || "").trim();
  const coIds = parseCoAuthorIds(params.coAuthorIds);
  const ordered = [primaryId, ...coIds].filter(
    (id, idx, arr) => id.length > 0 && arr.indexOf(id) === idx
  );
  const existing = params.coAuthorColors || {};
  const used = new Set<string>();
  const result: Record<string, string> = {};

  for (const uid of ordered) {
    const prev = existing[uid];
    if (
      typeof prev === "string" &&
      /^#[0-9A-Fa-f]{6}$/.test(prev) &&
      !used.has(prev.toUpperCase())
    ) {
      result[uid] = prev;
      used.add(prev.toUpperCase());
    }
  }
  for (const uid of ordered) {
    if (result[uid]) continue;
    const nextColor =
      CO_AUTHOR_PALETTE.find((c) => !used.has(c.toUpperCase())) ||
      CO_AUTHOR_PALETTE[Object.keys(result).length % CO_AUTHOR_PALETTE.length];
    result[uid] = nextColor;
    used.add(nextColor.toUpperCase());
  }
  return result;
}

export function getStoryAuthorsRoster(story: {
  authorId?: string;
  authorName?: string;
  authorImage?: string;
  coAuthorIds?: string[];
  coAuthorNames?: Record<string, string> | string[];
  coAuthorColors?: Record<string, string>;
  coAuthorList?: Array<{ uid: string; name: string; photoUrl?: string; color?: string }>;
}): CoAuthorRosterEntry[] {
  const primaryId = String(story.authorId || "").trim();
  const primaryName = String(story.authorName || "Yazar").trim() || "Yazar";
  const primaryPic = String(story.authorImage || "").trim();
  const coIds = parseCoAuthorIds(story.coAuthorIds);
  const namesMap = parseCoAuthorNamesMap(
    story.coAuthorNames,
    coIds,
    story.coAuthorList
  );
  const colorMap = resolveCoAuthorColorMap({
    authorId: primaryId,
    coAuthorIds: coIds,
    coAuthorColors: story.coAuthorColors,
  });

  const photoMap: Record<string, string> = {};
  if (Array.isArray(story.coAuthorList)) {
    for (const item of story.coAuthorList) {
      if (item?.uid && item?.photoUrl) photoMap[item.uid] = item.photoUrl;
    }
  }

  const roster: CoAuthorRosterEntry[] = [];
  if (primaryId) {
    roster.push({
      uid: primaryId,
      name: primaryName,
      photoUrl: primaryPic,
      color: colorMap[primaryId] || CO_AUTHOR_PALETTE[0],
      isPrimary: true,
    });
  }
  for (const coUid of coIds) {
    if (coUid === primaryId) continue;
    roster.push({
      uid: coUid,
      name: namesMap[coUid] || "Ortak Yazar",
      photoUrl: photoMap[coUid] || "",
      color:
        colorMap[coUid] ||
        CO_AUTHOR_PALETTE[roster.length % CO_AUTHOR_PALETTE.length],
      isPrimary: false,
    });
  }
  return roster;
}

export function extractNormalizedParagraphs(cleanText: string): string[] {
  return String(cleanText || "")
    .split(/\r?\n+/)
    .map((line) => line.trim())
    .filter(Boolean);
}

/**
 * Diff-preserving paragraph-level attribution:
 * untouched paragraphs keep their previous authorId; new or edited paragraphs
 * get stamped with `editorUid`.
 */
export function computeParagraphAuthors(params: {
  prevParagraphs: string[];
  prevAuthors: string[];
  nextParagraphs: string[];
  editorUid: string;
  fallbackAuthorUid: string;
}): string[] {
  const { prevParagraphs, prevAuthors, nextParagraphs, editorUid, fallbackAuthorUid } =
    params;
  if (nextParagraphs.length === 0) return [];
  const safeFallback = fallbackAuthorUid || editorUid;

  const buckets = new Map<string, string[]>();
  for (let i = 0; i < prevParagraphs.length; i++) {
    const key = prevParagraphs[i].trim();
    if (!key) continue;
    const author =
      i < prevAuthors.length && prevAuthors[i]?.trim()
        ? prevAuthors[i].trim()
        : safeFallback;
    const arr = buckets.get(key) || [];
    arr.push(author);
    buckets.set(key, arr);
  }

  return nextParagraphs.map((para) => {
    const key = para.trim();
    const arr = buckets.get(key);
    if (arr && arr.length > 0) {
      return arr.shift()!;
    }
    return editorUid || safeFallback;
  });
}

export function hexToRgba(hex: string, alpha: number): string {
  const clean = (hex || "#E84A27").replace("#", "").trim();
  if (clean.length !== 6) return `rgba(232, 74, 39, ${alpha})`;
  const r = parseInt(clean.slice(0, 2), 16);
  const g = parseInt(clean.slice(2, 4), 16);
  const b = parseInt(clean.slice(4, 6), 16);
  if ([r, g, b].some(Number.isNaN)) return `rgba(232, 74, 39, ${alpha})`;
  return `rgba(${r}, ${g}, ${b}, ${alpha})`;
}
