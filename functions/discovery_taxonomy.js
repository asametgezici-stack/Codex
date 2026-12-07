/**
 * Wattpad-grade Multilingual Tag, Mood & Semantic Taxonomy Engine for Codex.
 * Normalizes tags across accents/Turkish characters, infers multi-dimensional moods
 * with weighted confidence scores across ALL published books, computes per-tag
 * Wattpad-style rankings (#1 in #gizem), and builds live Explore indexes.
 */

const MOOD_KEYS = [
  "sad",
  "action",
  "romance",
  "horror",
  "calm",
  "mystery",
  "comedy",
];

/**
 * Turkish-safe + Latin-diacritic-safe lowercase folding for search & tag matching.
 * @param {string} raw Input string.
 * @return {string} Folded lowercase text.
 */
function foldText(raw) {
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

/**
 * Normalizes a tag into a canonical slug without `#` or spaces.
 * Example: "#Düşmandan Aşka!" -> "dusmandanaska"
 * @param {string} raw Raw tag.
 * @return {string} Canonical slug.
 */
function normalizeTagSlug(raw) {
  return foldText(raw)
      .replace(/^#+/, "")
      .replace(/[^a-z0-9]/g, "");
}

/**
 * Produces a clean display label for a tag (preserving Turkish letters, no leading `#`).
 * @param {string} raw Raw tag.
 * @return {string} Clean display label.
 */
function formatTagLabel(raw) {
  return String(raw || "")
      .replace(/^#+/, "")
      .replace(/İ/g, "i")
      .replace(/I/g, "ı")
      .toLowerCase()
      .replace(/\u0307/g, "")
      .replace(/\s+/g, "")
      .replace(/[^\p{L}\p{N}_]/gu, "")
      .slice(0, 32)
      .trim();
}

const MOOD_PROFILES = {
  sad: {
    primaryCategories: ["dram", "siir", "gercekhikaye", "klasik"],
    secondaryCategories: ["tarihikurgu", "genelkurgu", "kisahikaye", "romantik"],
    tagKeywords: [
      "huzun", "huzunlu", "dram", "drama", "aglatan", "gozyasi", "ayrilik",
      "kayip", "aci", "hasret", "ozlem", "yalnizlik", "trajedi", "veda",
      "melankoli", "keder", "depresyon", "travma", "kirikkalp", "ihanet",
      "sad", "angst", "heartbreak", "tragedy", "emotional", "grief", "tears",
      "melancholy", "tragic", "lonely", "hurt", "loss", "siir", "poetry",
      "traurig", "triste", "melancolie",
    ],
    textKeywords: [
      "gozyasi", "ayrilik", "huzun", "yalniz", "kaybetti", "veda", "ozlem",
      "hasret", "kirik", "aci", "agla", "olum", "mezar", "unutamad", "yarali",
      "heartbreak", "tears", "grief", "goodbye", "lonely", "tragedy", "loss",
      "crying", "broken", "sorrow",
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
      "gang", "adrenaline", "quest", "dystopia",
    ],
    textKeywords: [
      "savas", "intikam", "kacis", "mafya", "silah", "ajan", "operasyon",
      "tehlike", "hayatta kal", "mucadele", "kilic", "saldiri", "isyan",
      "gorev", "kovalamaca", "hedef", "patlama",
      "battle", "revenge", "escape", "mission", "fight", "danger", "war",
      "survive", "weapon", "mafia", "assassin",
    ],
  },
  romance: {
    primaryCategories: ["romantik", "ask"],
    secondaryCategories: ["genckurgu", "yeniyetiskin", "tarihikurgu", "fantastik"],
    tagKeywords: [
      "ask", "romantik", "romantizm", "sevgi", "sevgili", "dusmandanaska",
      "yasakask", "evlilik", "sahteevlilik", "kalp", "tutku", "lise",
      "universite", "platonik", "ikincisans", "patron", "milyarder", "ruhesi",
      "ilkaşk", "ilkask", "cift", "opusme", "flort", "romcom", "romantikkomedi",
      "romance", "love", "enemiestolovers", "enemies2lovers", "slowburn",
      "crush", "billionaire", "soulmate", "marriage", "fakemarriage", "passion",
      "forbiddenlove", "secondchance", "highschool", "college", "fluff",
      "boyxboy", "girlxgirl", "badboy", "ceo", "liebe", "amour", "amor",
    ],
    textKeywords: [
      "ask", "asik", "kalbi", "kalbim", "sevgili", "sevda", "tutku", "evlilik",
      "opucuk", "bakislari", "nefret", "dusman", "platonik", "romantik",
      "love", "kiss", "heart", "romance", "crush", "soulmate", "fell for",
      "passion", "marriage", "boyfriend", "girlfriend",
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
      "demon", "blood", "gothic", "killer", "psycho", "terror", "spooky",
    ],
    textKeywords: [
      "korku", "karanlik", "hayalet", "lanet", "kabus", "katil", "kanli",
      "ciglik", "urper", "perili", "seytan", "cin", "zombi", "vampir", "oluler",
      "horror", "haunted", "ghost", "nightmare", "scream", "blood", "curse",
      "demon", "terror", "shadow", "creepy", "killer",
    ],
  },
  calm: {
    primaryCategories: ["spirituel", "kisahikaye"],
    secondaryCategories: ["siir", "genelkurgu", "mizah", "kurgudisi"],
    tagKeywords: [
      "huzur", "huzurlu", "rahatlatici", "sakin", "kahve", "yagmur", "doga",
      "yolculuk", "dostluk", "arkadaslik", "umut", "iyilesme", "gunluk",
      "sicak", "kasaba", "deniz", "sonbahar", "kitapci", "felsefe", "meditasyon",
      "kisiselgelisim", "ilham", "masal",
      "calm", "cozy", "healing", "sliceoflife", "peaceful", "warm", "comfort",
      "wholesome", "nature", "spiritual", "friendship", "hope", "coffee",
      "rain", "autumn", "gentle", "relaxing", "mindful", "feelgood",
    ],
    textKeywords: [
      "huzur", "sakin", "kahve", "yagmur", "doga", "kasaba", "deniz", "umut",
      "dostluk", "iyiles", "sicak", "sonbahar", "gunbatimi", "sessiz", "kitapci",
      "peaceful", "cozy", "warm", "coffee", "rain", "hope", "healing", "quiet",
      "friendship", "sunset", "gentle", "comfort",
    ],
  },
  mystery: {
    primaryCategories: ["gizempolisiye", "gizem", "polisiye"],
    secondaryCategories: ["gerilim", "paranormal", "bilimkurgu", "tarihikurgu"],
    tagKeywords: [
      "gizem", "gizemli", "polisiye", "dedektif", "cinayet", "sir", "sirlar",
      "ipucu", "kayip", "komplo", "supheli", "labirent", "golge", "esrar",
      "bilmece", "sorusturma", "suc", "sifre", "ajan", "psikolojikgerilim",
      "mystery", "detective", "crime", "murder", "secret", "secrets", "clue",
      "conspiracy", "whodunit", "noir", "suspense", "investigation", "missing",
      "enigma", "riddle", "twist", "thriller", "unsolved",
    ],
    textKeywords: [
      "gizem", "cinayet", "dedektif", "ipucu", "komplo", "supheli", "sorusturma",
      "kaybol", "sifre", "gercek ne", "kim oldurdu", "sakli", "sirri", "esrar",
      "mystery", "murder", "detective", "clue", "secret", "missing", "suspect",
      "investigat", "conspiracy", "unsolved", "riddle",
    ],
  },
  comedy: {
    primaryCategories: ["mizah", "komedi"],
    secondaryCategories: ["genckurgu", "romantik", "kisahikaye"],
    tagKeywords: [
      "komedi", "mizah", "komik", "eglenceli", "kahkaha", "romantikkomedi",
      "ironi", "absurt", "kaos", "espri", "saka", "nese", "keyifli", "parodi",
      "comedy", "humor", "humour", "funny", "romcom", "satire", "hilarious",
      "lighthearted", "parody", "crack", "chaotic", "witty", "laugh",
      "lustig", "comedia", "humour",
    ],
    textKeywords: [
      "komik", "kahkaha", "mizah", "eglenceli", "espri", "saka", "guldur",
      "kaos", "absurt", "romantik komedi", "sakar",
      "funny", "hilarious", "laugh", "comedy", "humor", "joke", "chaotic",
      "ridiculous", "witty", "romcom",
    ],
  },
};

// Map common mood aliases to canonical mood key
const MOOD_ALIASES = {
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

function resolveMoodKey(raw) {
  const slug = normalizeTagSlug(raw);
  return MOOD_ALIASES[slug] || (MOOD_PROFILES[slug] ? slug : null);
}

/**
 * Extracts normalized tags, mood scores, top moods, and folded search tokens for a story.
 * Works identically on legacy books (with few/no tags) and new books.
 * @param {object} story Raw Firestore story document data.
 * @return {object} Computed taxonomy fields.
 */
function extractStoryTaxonomy(story) {
  const rawTags = Array.isArray(story?.tags) ? story.tags : [];
  const rawCategories = Array.isArray(story?.categories) ?
    story.categories :
    (story?.category ? [story.category] : []);
  const manualMoods = Array.isArray(story?.manualMoods) ?
    story.manualMoods.map(resolveMoodKey).filter(Boolean) :
    [];

  const title = String(story?.title || "");
  const summary = String(story?.summary || story?.description || "");
  const authorName = String(story?.authorName || "");
  const foldedTitle = foldText(title);
  const foldedSummary = foldText(summary);
  const foldedBody = `${foldedTitle} ${foldedSummary}`.trim();

  // Collect explicit tags + inline #hashtags from summary
  const slugToLabel = new Map();
  const addTag = (rawVal) => {
    const slug = normalizeTagSlug(rawVal);
    if (!slug || slug.length < 2 || slug.length > 32) return;
    const label = formatTagLabel(rawVal) || slug;
    if (!slugToLabel.has(slug)) {
      slugToLabel.set(slug, label);
    }
  };

  for (const t of rawTags) {
    if (typeof t === "string") addTag(t);
  }

  // Extract inline #hashtags written inside summary
  const hashtagMatches = summary.match(/#([\p{L}\p{N}_]{2,28})/gu) || [];
  for (const m of hashtagMatches) {
    addTag(m);
  }

  // Category slugs for mood scoring + search matching
  const categorySlugs = rawCategories
      .map((c) => normalizeTagSlug(c))
      .filter(Boolean);
  const explicitTagSlugs = Array.from(slugToLabel.keys());

  // Score every mood 0..100
  const moodScores = {};
  for (const moodKey of MOOD_KEYS) {
    const profile = MOOD_PROFILES[moodKey];
    let score = 0;

    if (manualMoods.includes(moodKey)) {
      score += 48;
    }

    // Category signals
    let matchedPrimaryCat = false;
    let matchedSecondaryCat = false;
    for (const cs of categorySlugs) {
      if (profile.primaryCategories.includes(cs)) matchedPrimaryCat = true;
      else if (profile.secondaryCategories.includes(cs)) matchedSecondaryCat = true;
    }
    if (matchedPrimaryCat) score += 42;
    else if (matchedSecondaryCat) score += 18;

    // Explicit tag signals (highest semantic intent!)
    let tagPoints = 0;
    for (const ts of explicitTagSlugs) {
      if (profile.tagKeywords.includes(ts)) {
        tagPoints += 34;
      } else if (profile.tagKeywords.some((kw) => kw.length >= 4 && (ts.includes(kw) || kw.includes(ts)))) {
        tagPoints += 18;
      }
    }
    score += Math.min(52, tagPoints);

    // Title & summary lexical cues
    let textPoints = 0;
    for (const kw of profile.textKeywords) {
      if (foldedTitle.includes(kw)) {
        textPoints += 14;
      } else if (foldedSummary.includes(kw)) {
        textPoints += 9;
      }
      if (textPoints >= 34) break;
    }
    score += Math.min(34, textPoints);

    const capped = Math.min(100, Math.round(score));
    if (capped > 0) {
      moodScores[moodKey] = capped;
    }
  }

  // Select top moods passing confidence threshold (>= 28), max 3 moods per book
  const sortedMoods = Object.entries(moodScores)
      .filter(([, sc]) => sc >= 28)
      .sort((a, b) => b[1] - a[1])
      .slice(0, 3)
      .map(([k]) => k);

  // If a published book had zero strong signals, assign single strongest signal >= 14 if any
  if (sortedMoods.length === 0) {
    const best = Object.entries(moodScores).sort((a, b) => b[1] - a[1])[0];
    if (best && best[1] >= 14) {
      sortedMoods.push(best[0]);
    }
  }

  // Build normalizedTags (explicit tags + primary category slugs so category tags also work)
  const normalizedTagsSet = new Set(explicitTagSlugs);
  for (const cs of categorySlugs) {
    if (cs.length >= 2 && normalizedTagsSet.size < 24) {
      normalizedTagsSet.add(cs);
    }
  }
  const normalizedTags = Array.from(normalizedTagsSet).slice(0, 24);

  // Build clean folded searchKeywords for fast Firestore arrayContains search
  const keywordSet = new Set();
  for (const t of normalizedTags) keywordSet.add(t);
  for (const m of sortedMoods) keywordSet.add(m);
  for (const c of rawCategories) {
    const fc = foldText(c);
    if (fc) {
      keywordSet.add(fc);
      for (const w of fc.split(/[^a-z0-9]+/).filter((x) => x.length >= 2)) {
        keywordSet.add(w);
      }
    }
  }
  for (const w of foldedTitle.split(/[^a-z0-9]+/).filter((x) => x.length >= 2)) {
    keywordSet.add(w);
  }
  for (const w of foldText(authorName).split(/[^a-z0-9]+/).filter((x) => x.length >= 2)) {
    keywordSet.add(w);
  }

  return {
    normalizedTags,
    explicitTagSlugs,
    tagLabels: Object.fromEntries(slugToLabel.entries()),
    moods: sortedMoods,
    moodScores,
    searchKeywords: Array.from(keywordSet).slice(0, 60),
    foldedBody,
  };
}

/**
 * Computes Wattpad-style per-tag rankings (`#1 in #gizem`) and global/language Explore index.
 * @param {Array<object>} enrichedStories Stories carrying `id`, `authorId`, `coverUrl`, `_score`, `_taxonomy`.
 * @return {{tagRanksByStoryId: Map<string, Array>, exploreIndex: object}}
 */
function buildExploreTaxonomyIndex(enrichedStories) {
  const tagBuckets = new Map(); // slug -> { label, stories: [], labelCounts: Map }
  const moodBuckets = new Map(); // mood -> Array<{ story, combinedScore }>
  const moodCounts = {};
  for (const m of MOOD_KEYS) {
    moodBuckets.set(m, []);
    moodCounts[m] = 0;
  }

  for (const s of enrichedStories) {
    const tax = s._taxonomy || extractStoryTaxonomy(s);
    const qualityScore = Math.max(1, Number(s._score || 0));

    // Only index real user-added explicit tags (never pollute trending tags with smashed category names)
    const tagsForRanking = tax.explicitTagSlugs.filter(
      (slug) => slug && slug.length >= 2 && !slug.startsWith("_") && slug !== "novella",
    );

    for (const slug of tagsForRanking) {
      if (!tagBuckets.has(slug)) {
        tagBuckets.set(slug, {
          slug,
          labelCounts: new Map(),
          stories: [],
          hotScore: 0,
        });
      }
      const bucket = tagBuckets.get(slug);
      const lbl = tax.tagLabels[slug] || slug;
      bucket.labelCounts.set(lbl, (bucket.labelCounts.get(lbl) || 0) + 1);
      bucket.stories.push({story: s, score: qualityScore});
      bucket.hotScore += qualityScore;
    }

    for (const moodKey of tax.moods) {
      const mScore = Number(tax.moodScores?.[moodKey] || 30);
      moodCounts[moodKey] = (moodCounts[moodKey] || 0) + 1;
      // Blend mood relevance (60%) with discovery quality (40%) so top results fit the mood AND are great reads
      const combined = mScore * 1.4 + qualityScore * 0.85;
      moodBuckets.get(moodKey).push({story: s, combinedScore: combined, moodScore: mScore});
    }
  }

  // Compute per-tag ranks (#1..#100) and record best 5 ranks per story
  const storyRankCollector = new Map();
  const trendingTagsRaw = [];

  for (const [slug, bucket] of tagBuckets.entries()) {
    bucket.stories.sort((a, b) => b.score - a.score);
    const total = bucket.stories.length;

    // Pick most common display label for this tag slug
    let bestLabel = slug;
    let bestLabelCount = -1;
    for (const [lbl, cnt] of bucket.labelCounts.entries()) {
      if (cnt > bestLabelCount) {
        bestLabelCount = cnt;
        bestLabel = lbl;
      }
    }

    const cappedRankLimit = Math.min(total, 100);
    for (let i = 0; i < cappedRankLimit; i++) {
      const st = bucket.stories[i].story;
      if (!storyRankCollector.has(st.id)) storyRankCollector.set(st.id, []);
      storyRankCollector.get(st.id).push({
        tag: slug,
        label: bestLabel,
        rank: i + 1,
        total,
      });
    }

    const sampleCover = bucket.stories.find((x) => x.story.coverUrl)?.story.coverUrl || "";
    trendingTagsRaw.push({
      slug,
      label: bestLabel,
      count: total,
      hotScore: Math.round(total * 25 + Math.log1p(bucket.hotScore) * 18),
      sampleCover,
    });
  }

  // Sort each story's ranks: prioritize best rank (1, 2, 3...) and larger tag pools
  const tagRanksByStoryId = new Map();
  for (const [storyId, ranks] of storyRankCollector.entries()) {
    ranks.sort((a, b) => {
      if (a.rank !== b.rank) return a.rank - b.rank;
      return b.total - a.total;
    });
    tagRanksByStoryId.set(storyId, ranks.slice(0, 5));
  }

  // Rank primarily by real user usage count DESC, then discovery hotScore; cap at Top 12 for clean UI
  trendingTagsRaw.sort((a, b) => (b.count - a.count) || (b.hotScore - a.hotScore));
  const trendingTags = trendingTagsRaw.slice(0, 12);

  // Author-diversified top stories per mood (IDs only to keep index doc lightweight)
  const topStoryIdsByMood = {};
  for (const [moodKey, list] of moodBuckets.entries()) {
    list.sort((a, b) => b.combinedScore - a.combinedScore);
    const picked = [];
    const authorCounts = new Map();
    for (const item of list) {
      const aid = String(item.story.authorId || item.story.id);
      const cnt = authorCounts.get(aid) || 0;
      if (cnt >= 2) continue;
      picked.push(item.story.id);
      authorCounts.set(aid, cnt + 1);
      if (picked.length >= 24) break;
    }
    topStoryIdsByMood[moodKey] = picked;
  }

  return {
    tagRanksByStoryId,
    exploreIndex: {
      trendingTags,
      moodCounts,
      topStoryIdsByMood,
      totalIndexedStories: enrichedStories.length,
    },
  };
}

module.exports = {
  MOOD_KEYS,
  MOOD_PROFILES,
  foldText,
  normalizeTagSlug,
  formatTagLabel,
  resolveMoodKey,
  extractStoryTaxonomy,
  buildExploreTaxonomyIndex,
};
