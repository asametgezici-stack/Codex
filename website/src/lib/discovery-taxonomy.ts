import type { Story } from "./types";

export const MOOD_KEYS = [
  "sad",
  "action",
  "romance",
  "horror",
  "calm",
  "mystery",
  "comedy",
] as const;

export type MoodKey = (typeof MOOD_KEYS)[number];

export function foldTaxonomyText(raw: string): string {
  return String(raw || "")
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
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .trim();
}

export function normalizeTagSlug(raw: string): string {
  return foldTaxonomyText(raw)
    .replace(/^#+/, "")
    .replace(/[^a-z0-9]/g, "");
}

export function formatTagLabel(raw: string): string {
  return String(raw || "")
    .replace(/^#+/, "")
    .replace(/İ/g, "i")
    .replace(/I/g, "ı")
    .toLowerCase()
    .replace(/\u0307/g, "")
    .replace(/\s+/g, "")
    .slice(0, 32)
    .trim();
}

interface MoodProfile {
  primaryCategories: string[];
  secondaryCategories: string[];
  tagKeywords: string[];
  textKeywords: string[];
}

const MOOD_PROFILES: Record<MoodKey, MoodProfile> = {
  sad: {
    primaryCategories: ["dram", "siir", "gercekhikaye", "klasik"],
    secondaryCategories: ["tarihikurgu", "genelkurgu", "kisahikaye", "romantik"],
    tagKeywords: [
      "huzun", "huzunlu", "dram", "drama", "aglatan", "gozyasi", "ayrilik",
      "kayip", "aci", "hasret", "ozlem", "yalnizlik", "trajedi", "veda",
      "melankoli", "keder", "depresyon", "travma", "kirikkalp", "ihanet",
      "sad", "angst", "heartbreak", "tragedy", "emotional", "grief", "tears",
      "melancholy", "tragic", "lonely", "hurt", "loss", "siir", "poetry",
    ],
    textKeywords: [
      "gozyasi", "ayrilik", "huzun", "yalniz", "kaybetti", "veda", "ozlem",
      "hasret", "kirik", "aci", "agla", "olum", "mezar", "unutamad", "yarali",
      "heartbreak", "tears", "grief", "goodbye", "lonely", "tragedy", "loss",
    ],
  },
  action: {
    primaryCategories: ["aksiyonmacera", "aksiyon", "macera", "gerilim"],
    secondaryCategories: ["bilimkurgu", "fantastik", "distopya", "tarihikurgu"],
    tagKeywords: [
      "aksiyon", "macera", "heyecan", "heyecanli", "savas", "mafya", "ajan",
      "intikam", "hayattakalma", "kacis", "suikast", "suikastci", "dovus",
      "kahraman", "adrenalin", "asker", "ceteler", "silah", "operasyon",
      "isyan", "arena", "kilic", "imparatorluk", "ejderha", "buyu",
      "action", "adventure", "thriller", "mafia", "revenge", "war", "survival",
      "assassin", "fighter", "hero", "epic", "battle", "rebellion", "spy",
    ],
    textKeywords: [
      "savas", "intikam", "kacis", "mafya", "silah", "ajan", "operasyon",
      "tehlike", "hayatta kal", "mucadele", "kilic", "saldiri", "isyan",
      "gorev", "kovalamaca", "battle", "revenge", "escape", "mission", "fight",
    ],
  },
  romance: {
    primaryCategories: ["romantik", "ask"],
    secondaryCategories: ["genckurgu", "yeniyetiskin", "tarihikurgu", "fantastik"],
    tagKeywords: [
      "ask", "romantik", "romantizm", "sevgi", "sevgili", "dusmandanaska",
      "yasakask", "evlilik", "sahteevlilik", "kalp", "tutku", "lise",
      "universite", "platonik", "ikincisans", "patron", "milyarder", "ruhesi",
      "ilkask", "cift", "opusme", "flort", "romcom", "romantikkomedi",
      "romance", "love", "enemiestolovers", "enemies2lovers", "slowburn",
      "crush", "billionaire", "soulmate", "marriage", "fakemarriage", "passion",
      "forbiddenlove", "secondchance", "highschool", "college", "fluff",
    ],
    textKeywords: [
      "ask", "asik", "kalbi", "kalbim", "sevgili", "sevda", "tutku", "evlilik",
      "opucuk", "bakislari", "platonik", "romantik", "love", "kiss", "heart",
      "romance", "crush", "soulmate", "passion", "marriage",
    ],
  },
  horror: {
    primaryCategories: ["korku", "paranormal"],
    secondaryCategories: ["gerilim", "vampir", "kurtadam", "dogaustu"],
    tagKeywords: [
      "korku", "korkutucu", "dehset", "karanlik", "hayalet", "cin", "lanet",
      "kabus", "psikolojik", "katil", "serikatil", "kan", "zombi", "vampir",
      "kurtadam", "urpertici", "perili", "seytan", "ayin", "ruh", "gotik",
      "horror", "scary", "creepy", "ghost", "haunted", "dark", "nightmare",
      "slasher", "paranormal", "zombie", "vampire", "werewolf", "curse",
      "demon", "blood", "gothic", "killer", "psycho", "terror",
    ],
    textKeywords: [
      "korku", "karanlik", "hayalet", "lanet", "kabus", "katil", "kanli",
      "ciglik", "urper", "perili", "seytan", "zombi", "vampir", "oluler",
      "horror", "haunted", "ghost", "nightmare", "scream", "blood", "curse",
    ],
  },
  calm: {
    primaryCategories: ["spirituel", "kisahikaye"],
    secondaryCategories: ["siir", "genelkurgu", "mizah", "kurgudisi"],
    tagKeywords: [
      "huzur", "huzurlu", "rahatlatici", "sakin", "kahve", "yagmur", "doga",
      "yolculuk", "dostluk", "arkadaslik", "umut", "iyilesme", "gunluk",
      "sicak", "kasaba", "deniz", "sonbahar", "kitapci", "felsefe", "ilham",
      "calm", "cozy", "healing", "sliceoflife", "peaceful", "warm", "comfort",
      "wholesome", "nature", "spiritual", "friendship", "hope", "coffee",
      "rain", "autumn", "gentle", "relaxing", "feelgood",
    ],
    textKeywords: [
      "huzur", "sakin", "kahve", "yagmur", "doga", "kasaba", "deniz", "umut",
      "dostluk", "iyiles", "sicak", "sonbahar", "sessiz", "kitapci",
      "peaceful", "cozy", "warm", "coffee", "rain", "hope", "healing",
    ],
  },
  mystery: {
    primaryCategories: ["gizempolisiye", "gizem", "polisiye"],
    secondaryCategories: ["gerilim", "paranormal", "bilimkurgu", "tarihikurgu"],
    tagKeywords: [
      "gizem", "gizemli", "polisiye", "dedektif", "cinayet", "sir", "sirlar",
      "ipucu", "kayip", "komplo", "supheli", "labirent", "golge", "esrar",
      "bilmece", "sorusturma", "suc", "sifre", "psikolojikgerilim",
      "mystery", "detective", "crime", "murder", "secret", "secrets", "clue",
      "conspiracy", "whodunit", "noir", "suspense", "investigation", "missing",
      "enigma", "riddle", "twist", "unsolved",
    ],
    textKeywords: [
      "gizem", "cinayet", "dedektif", "ipucu", "komplo", "supheli", "sorusturma",
      "kaybol", "sifre", "kim oldurdu", "sakli", "sirri", "esrar",
      "mystery", "murder", "detective", "clue", "secret", "missing", "suspect",
    ],
  },
  comedy: {
    primaryCategories: ["mizah", "komedi"],
    secondaryCategories: ["genckurgu", "romantik", "kisahikaye"],
    tagKeywords: [
      "komedi", "mizah", "komik", "eglenceli", "kahkaha", "romantikkomedi",
      "ironi", "absurt", "kaos", "espri", "saka", "nese", "keyifli", "parodi",
      "comedy", "humor", "humour", "funny", "romcom", "satire", "hilarious",
      "lighthearted", "parody", "chaotic", "witty", "laugh",
    ],
    textKeywords: [
      "komik", "kahkaha", "mizah", "eglenceli", "espri", "saka", "guldur",
      "kaos", "absurt", "romantik komedi", "sakar",
      "funny", "hilarious", "laugh", "comedy", "humor", "joke", "romcom",
    ],
  },
};

const MOOD_ALIASES: Record<string, MoodKey> = {
  huzun: "sad",
  huzunlu: "sad",
  sad: "sad",
  dram: "sad",
  aksiyon: "action",
  heyecanli: "action",
  heyecan: "action",
  action: "action",
  exciting: "action",
  ask: "romance",
  romantik: "romance",
  romance: "romance",
  romantic: "romance",
  korku: "horror",
  korkutucu: "horror",
  horror: "horror",
  scary: "horror",
  huzur: "calm",
  rahatlatici: "calm",
  sakin: "calm",
  calm: "calm",
  relaxing: "calm",
  gizem: "mystery",
  gizemli: "mystery",
  mystery: "mystery",
  mysterious: "mystery",
  komedi: "comedy",
  komik: "comedy",
  mizah: "comedy",
  comedy: "comedy",
  funny: "comedy",
};

export function resolveMoodKey(raw: string): MoodKey | null {
  const slug = normalizeTagSlug(raw);
  if (slug in MOOD_PROFILES) return slug as MoodKey;
  return MOOD_ALIASES[slug] || null;
}

export function scoreStoryForMood(story: Story, moodKey: MoodKey): number {
  const serverScore = story.moodScores?.[moodKey];
  if (typeof serverScore === "number" && Number.isFinite(serverScore)) {
    return Math.max(0, Math.min(100, serverScore));
  }

  const profile = MOOD_PROFILES[moodKey];
  if (!profile) return 0;

  let score = 0;
  const catSlugs = story.categories.map((c) => normalizeTagSlug(c)).filter(Boolean);
  let primaryHit = false;
  let secondaryHit = false;
  for (const c of catSlugs) {
    if (profile.primaryCategories.includes(c)) primaryHit = true;
    else if (profile.secondaryCategories.includes(c)) secondaryHit = true;
  }
  if (primaryHit) score += 42;
  else if (secondaryHit) score += 18;

  const tagSlugs = new Set<string>();
  for (const t of [...(story.normalizedTags || []), ...(story.tags || [])]) {
    const s = normalizeTagSlug(t);
    if (s) tagSlugs.add(s);
  }
  let tagPts = 0;
  for (const ts of tagSlugs) {
    if (profile.tagKeywords.includes(ts)) {
      tagPts += 34;
    } else if (
      profile.tagKeywords.some(
        (kw) => kw.length >= 4 && (ts.includes(kw) || kw.includes(ts))
      )
    ) {
      tagPts += 18;
    }
  }
  score += Math.min(52, tagPts);

  const foldedTitle = foldTaxonomyText(story.title);
  const foldedSummary = foldTaxonomyText(story.summary);
  let textPts = 0;
  for (const kw of profile.textKeywords) {
    if (foldedTitle.includes(kw)) textPts += 14;
    else if (foldedSummary.includes(kw)) textPts += 9;
    if (textPts >= 34) break;
  }
  score += Math.min(34, textPts);

  return Math.max(0, Math.min(100, Math.round(score)));
}

export function scoreStoryForTag(story: Story, rawTag: string): number {
  const slug = normalizeTagSlug(rawTag);
  if (!slug) return 0;

  const tagSlugs = new Set<string>();
  for (const t of [...(story.normalizedTags || []), ...(story.tags || [])]) {
    const s = normalizeTagSlug(t);
    if (s) tagSlugs.add(s);
  }
  const catSlugs = new Set(story.categories.map((c) => normalizeTagSlug(c)).filter(Boolean));

  let score = 0;
  if (tagSlugs.has(slug)) {
    score += 65;
  } else if (
    slug.length >= 3 &&
    Array.from(tagSlugs).some((t) => t.includes(slug) || slug.includes(t))
  ) {
    score += 36;
  }

  if (catSlugs.has(slug)) {
    score += 45;
  } else if (slug.length >= 3 && Array.from(catSlugs).some((c) => c.includes(slug))) {
    score += 24;
  }

  if (story.bestTagRank && normalizeTagSlug(story.bestTagRank.tag) === slug) {
    score += 20 / (1 + story.bestTagRank.rank * 0.25);
  }

  const foldedTitle = foldTaxonomyText(story.title);
  const foldedSummary = foldTaxonomyText(story.summary);
  if (foldedTitle.includes(slug)) score += 22;
  if (foldedSummary.includes(`#${slug}`) || (slug.length >= 4 && foldedSummary.includes(slug))) {
    score += 12;
  }

  return Math.max(0, Math.min(100, Math.round(score)));
}

export function scoreStoryForQuery(story: Story, rawQuery: string): number {
  const cleanFolded = foldTaxonomyText(rawQuery.replace(/^#+/, ""));
  if (!cleanFolded) return 0;
  const slug = normalizeTagSlug(cleanFolded);
  const words = cleanFolded.split(/\s+/).filter((w) => w.length >= 2);

  const foldedTitle = foldTaxonomyText(story.title);
  const foldedAuthor = foldTaxonomyText(story.authorName);
  const foldedUsername = foldTaxonomyText(story.authorUsername || "");
  const foldedSummary = foldTaxonomyText(story.summary);

  let score = 0;
  if (foldedTitle === cleanFolded) score += 95;
  else if (foldedTitle.startsWith(cleanFolded)) score += 75;
  else if (foldedTitle.includes(cleanFolded)) score += 55;

  if (foldedAuthor === cleanFolded || (foldedUsername && foldedUsername === cleanFolded)) {
    score += 65;
  } else if (
    foldedAuthor.includes(cleanFolded) ||
    (foldedUsername && foldedUsername.includes(cleanFolded))
  ) {
    score += 40;
  }

  score += scoreStoryForTag(story, slug) * 0.65;
  if (foldedSummary.includes(cleanFolded)) score += 20;

  if (words.length > 1) {
    const combined = `${foldedTitle} ${foldedAuthor} ${foldedSummary}`;
    let matched = 0;
    for (const w of words) {
      if (combined.includes(w) || scoreStoryForTag(story, w) >= 24) matched++;
    }
    if (matched === words.length) score += 36;
    else if (matched > 0) score += (matched / words.length) * 18;
  }

  const moodKey = resolveMoodKey(cleanFolded);
  if (moodKey) {
    score += scoreStoryForMood(story, moodKey) * 0.45;
  }

  return Math.max(0, Math.min(120, Math.round(score)));
}

export function computeStoryDiscoveryQuality(story: Story): number {
  const views = Math.max(0, story.stats.views || 0);
  const likes = Math.max(0, story.stats.likes || 0);
  const comments = Math.max(0, story.stats.comments || 0);
  const chapters = Math.max(0, story.stats.chapters || 0);

  const logVolume = Math.log1p(views) * 6 + Math.log1p(likes) * 8 + Math.log1p(comments) * 5;
  const bayesianConv = ((likes + 2 * comments + 3) / (views + 35)) * 45;
  const pubMs = story.publishedDate ? Date.parse(story.publishedDate) : 0;
  const ageDays = pubMs > 0 ? Math.max(0, (Date.now() - pubMs) / (1000 * 60 * 60 * 24)) : 90;
  const freshnessBoost = ageDays <= 14 ? 22 : ageDays <= 45 ? 10 : 0;
  const craftBonus = (story.coverUrl ? 6 : 0) + (story.summary.length >= 60 ? 5 : 0) + (chapters >= 3 ? 6 : 0);

  return logVolume + bayesianConv + freshnessBoost + craftBonus;
}

export function diversifyStoriesByAuthor(
  stories: Story[],
  maxPerAuthor = 2,
  limit = 60
): Story[] {
  const primary: Story[] = [];
  const overflow: Story[] = [];
  const counts = new Map<string, number>();

  for (const s of stories) {
    const key = s.authorId || s.id;
    const cnt = counts.get(key) || 0;
    if (cnt < maxPerAuthor) {
      primary.push(s);
      counts.set(key, cnt + 1);
    } else {
      overflow.push(s);
    }
    if (primary.length >= limit) break;
  }

  if (primary.length < limit) {
    primary.push(...overflow.slice(0, limit - primary.length));
  }
  return primary;
}
