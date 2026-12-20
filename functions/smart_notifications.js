/**
 * Codex Multilingual Smart Notification Engine v2 (60 Languages, 28 Rich Templates).
 *
 * Key upgrades over v1:
 * - True native coverage across ALL 60 application languages via `smart_notifications_catalog.json`.
 * - 10 format/time-aware Story Discovery hooks (including Audio & Interactive story specials)
 *   + 18 diverse Platform Experience hooks (Book Clubs, Audio Cinema, Interactive Fate, Cody's
 *   Quotes, Quote Studio, Writer Sparks, Community Debates, Weekly Leaderboard, Weekend Marathon,
 *   Midnight Mystery, Founding Author invite & Daytime Discovery).
 * - Strict rolling anti-repeat memory (`lastSmartPushTemplateKeys` last 14 keys +
 *   `lastSmartPushStoryIds` last 16 stories) so users never see the same notification repeatedly.
 * - Deep-link `route` emitted on every notification so tapping opens the exact featured destination.
 */

const CATALOG = require("./smart_notifications_catalog.json");

const DEFAULT_TZ_OFFSET_BY_LANG = {
  tr: 180,
  az: 240,
  de: 60,
  fr: 60,
  es: 60,
  it: 60,
  nl: 60,
  pl: 60,
  cs: 60,
  sk: 60,
  hu: 60,
  hr: 60,
  sl: 60,
  sr: 60,
  bs: 60,
  sq: 60,
  da: 60,
  sv: 60,
  nb: 60,
  fi: 120,
  el: 120,
  ro: 120,
  bg: 120,
  uk: 120,
  he: 120,
  af: 120,
  ru: 180,
  ar: 180,
  am: 180,
  sw: 180,
  fa: 210,
  ka: 240,
  ur: 300,
  uz: 300,
  tk: 300,
  kk: 300,
  hi: 330,
  bn: 360,
  ta: 330,
  te: 330,
  mr: 330,
  gu: 330,
  kn: 330,
  ml: 330,
  pa: 330,
  ky: 360,
  my: 390,
  th: 420,
  vi: 420,
  km: 420,
  id: 420,
  ms: 480,
  fil: 480,
  zh: 480,
  ja: 540,
  ko: 540,
  pt: -180,
  en: -300,
  ha: 60,
  yo: 60,
};

function normalizeLang(raw) {
  if (!raw || typeof raw !== "string") return "en";
  const cleaned = raw.trim().toLowerCase().replace(/_/g, "-");
  if (!cleaned) return "en";
  if (cleaned === "tl") return "fil";
  if (cleaned === "iw") return "he";
  if (cleaned === "no") return "nb";
  const base = cleaned.split("-")[0];
  if (CATALOG[base]) return base;
  return "en";
}

function getTemplatePack(rawLang) {
  const lang = normalizeLang(rawLang);
  return { lang, pack: CATALOG[lang] || CATALOG.en };
}

function getUserLocalDate(userData, nowMs = Date.now()) {
  const lang = normalizeLang(userData?.deviceLanguage || userData?.language || "tr");
  let offsetMin = Number(userData?.timezoneOffsetMinutes);
  if (!Number.isFinite(offsetMin) || offsetMin < -720 || offsetMin > 840) {
    offsetMin = DEFAULT_TZ_OFFSET_BY_LANG[lang] ?? 0;
  }
  return new Date(nowMs + offsetMin * 60 * 1000);
}

function getUserLocalHour(userData, nowMs = Date.now()) {
  return getUserLocalDate(userData, nowMs).getUTCHours();
}

function isWithinPrimeWindow(localHour) {
  return localHour >= 11 && localHour <= 22;
}

function deterministicHash(uid, seedNumber) {
  let hash = Math.abs(Number(seedNumber) || 0) ^ 0x5bd1e995;
  const s = String(uid || "codex");
  for (let i = 0; i < s.length; i++) {
    hash = ((hash << 5) - hash + s.charCodeAt(i)) | 0;
  }
  return Math.abs(hash);
}

/**
 * Picks a fresh, non-repeating, context-aware notification across ALL 60 languages.
 * Alternates organically (~60% personalized story discovery / ~40% rich platform experiences)
 * while respecting time of day, weekend mood, story format (audio/interactive/text),
 * and recent template/story history.
 */
function buildSmartNotificationForUser({
  uid,
  userData,
  candidateStories = [],
  seedNumber = 0,
  nowMs = Date.now(),
}) {
  const rawLang = userData?.deviceLanguage || userData?.language || "tr";
  const { lang, pack } = getTemplatePack(rawLang);
  const localDate = getUserLocalDate(userData, nowMs);
  const localHour = localDate.getUTCHours();
  const dayOfWeek = localDate.getUTCDay(); // 0=Sun, 6=Sat
  const isWeekend = dayOfWeek === 0 || dayOfWeek === 6;
  const isEvening = localHour >= 19;
  const isDaytime = localHour >= 11 && localHour <= 16;
  const isFoundingAuthor = userData?.isFoundingAuthor === true;

  const seenStoryIds = new Set(
    Array.isArray(userData?.lastSmartPushStoryIds)
      ? userData.lastSmartPushStoryIds.map((x) => String(x))
      : [],
  );
  const recentTemplateKeys = new Set(
    Array.isArray(userData?.lastSmartPushTemplateKeys)
      ? userData.lastSmartPushTemplateKeys.map((x) => String(x))
      : [],
  );

  const positiveHash = deterministicHash(uid, seedNumber);

  // Filter out user's own stories and recently pitched stories
  const eligibleStories = candidateStories.filter((s) => {
    if (!s || !s.id || !s.title) return false;
    if (s.authorId && s.authorId === uid) return false;
    return !seenStoryIds.has(String(s.id));
  });
  const storyPool = eligibleStories.length > 0
    ? eligibleStories
    : candidateStories.filter((s) => s && s.id && s.title && s.authorId !== uid);

  // Decide between personalized Story Hook (~60%) vs Platform Experience Hook (~40%)
  // If user's last 2 pushes were both story hooks, favor an experience hook for maximum variety!
  const lastKeysArr = Array.isArray(userData?.lastSmartPushTemplateKeys)
    ? userData.lastSmartPushTemplateKeys.map((x) => String(x))
    : [];
  const storyHookKeys = new Set((pack.storyHooks || []).map((h) => h.key));
  const lastTwoWereStory =
    lastKeysArr.length >= 2 &&
    storyHookKeys.has(lastKeysArr[0]) &&
    storyHookKeys.has(lastKeysArr[1]);
  const lastOneWasExperience =
    lastKeysArr.length >= 1 && !storyHookKeys.has(lastKeysArr[0]);

  let chooseStory = storyPool.length > 0 && (positiveHash % 5 < 3);
  if (lastTwoWereStory) chooseStory = false;
  if (lastOneWasExperience && storyPool.length > 0) chooseStory = true;

  if (chooseStory && storyPool.length > 0) {
    const story = storyPool[positiveHash % storyPool.length];
    const storyFormat = String(story.format || "text").trim().toLowerCase();
    const allStoryHooks = pack.storyHooks || CATALOG.en.storyHooks;

    // 1. Format-matched priority (Audio or Interactive stories get dedicated exciting hooks!)
    let chosenHook = null;
    if (storyFormat === "audio") {
      const audioHook = allStoryHooks.find((h) => h.key === "audio_story_hook");
      if (audioHook && !recentTemplateKeys.has(audioHook.key)) {
        chosenHook = audioHook;
      }
    } else if (storyFormat === "interactive") {
      const interHook = allStoryHooks.find((h) => h.key === "interactive_story_hook");
      if (interHook && !recentTemplateKeys.has(interHook.key)) {
        chosenHook = interHook;
      }
    }

    // 2. Otherwise pick from non-format-locked hooks matching time window & avoiding recent keys
    if (!chosenHook) {
      const formatCompatible = allStoryHooks.filter((h) => {
        if (h.format === "audio" && storyFormat !== "audio") return false;
        if (h.format === "interactive" && storyFormat !== "interactive") return false;
        if (h.window === "evening" && !isEvening) return false;
        if (h.window === "day" && !isDaytime) return false;
        return true;
      });
      const freshHooks = formatCompatible.filter((h) => !recentTemplateKeys.has(h.key));
      const finalHooks = freshHooks.length > 0 ? freshHooks : (formatCompatible.length > 0 ? formatCompatible : allStoryHooks);
      chosenHook = finalHooks[(positiveHash >> 3) % finalHooks.length];
    }

    const safeTitle = String(story.title || "").trim().slice(0, 68);
    const safeAuthor = String(story.authorName || "Codex").trim().slice(0, 36) || "Codex";
    const safeCategory = Array.isArray(story.categories) && story.categories.length > 0
      ? String(story.categories[0]).trim()
      : (lang === "tr" ? "Kurgu" : "Fiction");

    const title = chosenHook.title
      .replace(/\{title\}/g, safeTitle)
      .replace(/\{author\}/g, safeAuthor)
      .replace(/\{category\}/g, safeCategory);
    const body = chosenHook.body
      .replace(/\{title\}/g, safeTitle)
      .replace(/\{author\}/g, safeAuthor)
      .replace(/\{category\}/g, safeCategory);

    return {
      lang,
      templateKey: chosenHook.key,
      type: "smart_discovery",
      route: "story",
      title,
      body,
      storyId: String(story.id),
      storyTitle: safeTitle,
      storyImg: String(story.coverUrl || story.imageUrl || ""),
    };
  }

  // Platform Experience Hook (Book Clubs, Audio Cinema, Interactive, Cody's, Writer Spark,
  // Debates, Leaderboard, Quote Studio, Weekend Marathon, Midnight Thriller, Founding Author)
  const allExpHooks = pack.experienceHooks || CATALOG.en.experienceHooks;
  const eligibleExp = allExpHooks.filter((h) => {
    if (h.window === "resume" || h.window === "streak") return false;
    if (h.window === "weekend" && !isWeekend) return false;
    if (h.window === "evening" && !isEvening) return false;
    if (h.window === "day" && !isDaytime) return false;
    if (h.window === "founding" && isFoundingAuthor) return false;
    return true;
  });

  const freshExp = eligibleExp.filter((h) => !recentTemplateKeys.has(h.key));
  const poolExp = freshExp.length > 0 ? freshExp : (eligibleExp.length > 0 ? eligibleExp : allExpHooks.filter((h) => h.window === "any"));
  const chosenExp = poolExp[(positiveHash >> 2) % poolExp.length];

  return {
    lang,
    templateKey: chosenExp.key,
    type: "smart_discovery",
    route: chosenExp.route || "home",
    title: chosenExp.title,
    body: chosenExp.body,
    storyId: "",
    storyTitle: "",
    storyImg: "",
  };
}

module.exports = {
  normalizeLang,
  getTemplatePack,
  getUserLocalHour,
  isWithinPrimeWindow,
  buildSmartNotificationForUser,
};
