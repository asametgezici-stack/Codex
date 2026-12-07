export type TranslateFn = (
  key: string,
  fallback?: string,
  vars?: Record<string, string | number>
) => string;

const INTL_LOCALE_OVERRIDES: Record<string, string> = {
  fil: "fil-PH",
  nb: "nb-NO",
  zh: "zh-CN",
  he: "he-IL",
  en: "en-US",
  tr: "tr-TR",
};

export function resolveIntlLocale(locale?: string): string {
  const clean = (locale || "en").trim().toLowerCase();
  if (!clean || clean === "auto") return "en-US";
  return INTL_LOCALE_OVERRIDES[clean] || clean;
}

export function formatLocaleNumber(value: number, locale?: string): string {
  const num = Number.isFinite(value) ? value : 0;
  try {
    return new Intl.NumberFormat(resolveIntlLocale(locale)).format(num);
  } catch {
    return num.toLocaleString("en-US");
  }
}

export function formatLocaleDate(
  input: number | string | Date,
  locale?: string,
  options?: Intl.DateTimeFormatOptions
): string {
  const date = input instanceof Date ? input : new Date(input);
  if (Number.isNaN(date.getTime())) return "";
  try {
    return date.toLocaleDateString(resolveIntlLocale(locale), options);
  } catch {
    return date.toLocaleDateString("en-US", options);
  }
}

export function formatLocaleDateTime(
  input: number | string | Date,
  locale?: string,
  options?: Intl.DateTimeFormatOptions
): string {
  const date = input instanceof Date ? input : new Date(input);
  if (Number.isNaN(date.getTime())) return "";
  try {
    return date.toLocaleString(resolveIntlLocale(locale), options);
  } catch {
    return date.toLocaleString("en-US", options);
  }
}

export function formatRelativeTimeLocalized(
  isoDate: string | undefined,
  t: TranslateFn,
  locale?: string
): string {
  if (!isoDate) return "";
  const ts = Date.parse(isoDate);
  if (Number.isNaN(ts)) return "";
  const diffSec = Math.max(0, Math.floor((Date.now() - ts) / 1000));
  if (diffSec < 60) return t("azOnce", "Just now");
  const diffMin = Math.floor(diffSec / 60);
  if (diffMin < 60) {
    return t("webMinutesAgo", "{count}m ago", { count: diffMin });
  }
  const diffHour = Math.floor(diffMin / 60);
  if (diffHour < 24) {
    return t("webHoursAgo", "{count}h ago", { count: diffHour });
  }
  const diffDay = Math.floor(diffHour / 24);
  if (diffDay < 30) {
    return t("webDaysAgo", "{count}d ago", { count: diffDay });
  }
  return formatLocaleDate(ts, locale, {
    day: "numeric",
    month: "short",
    year: "numeric",
  });
}

export function formatEstimatedReadingTime(
  wordCount: number,
  t: TranslateFn
): string {
  const mins = Math.max(1, Math.ceil((wordCount || 0) / 200));
  if (mins >= 60) {
    const hours = Math.floor(mins / 60);
    const remMins = mins % 60;
    return remMins > 0
      ? t("webHoursMinutesShort", "{hours}h {minutes}m", {
          hours,
          minutes: remMins,
        })
      : t("webHoursShort", "{hours}h", { hours });
  }
  return t("sleepTimerDk", "{minutes} min", { minutes: mins });
}

const STORY_CATEGORY_MAP: Record<string, [string, string]> = {
  "Tümü": ["all", "All"],
  All: ["all", "All"],
  "Aksiyon & Macera": ["catAction", "Action & Adventure"],
  Action: ["catAction", "Action & Adventure"],
  "Action & Adventure": ["catAction", "Action & Adventure"],
  "Bilim Kurgu": ["catSciFi", "Sci-Fi"],
  "Sci-Fi": ["catSciFi", "Sci-Fi"],
  Distopya: ["catDystopia", "Dystopia"],
  Dystopia: ["catDystopia", "Dystopia"],
  Fantastik: ["catFantasy", "Fantasy"],
  Fantasy: ["catFantasy", "Fantasy"],
  "Genç Kurgu": ["catTeen", "Teen Fiction"],
  "Teen Fiction": ["catTeen", "Teen Fiction"],
  "Genç Kız Edebiyatı": ["catChickLit", "ChickLit"],
  ChickLit: ["catChickLit", "ChickLit"],
  "Chick Lit": ["catChickLit", "ChickLit"],
  Gerilim: ["catThriller", "Thriller"],
  Thriller: ["catThriller", "Thriller"],
  "Gizem & Polisiye": ["catMystery", "Mystery"],
  Mystery: ["catMystery", "Mystery"],
  Korku: ["catHorror", "Horror"],
  Horror: ["catHorror", "Horror"],
  "Kurt Adam": ["catWerewolf", "Werewolf"],
  Werewolf: ["catWerewolf", "Werewolf"],
  "Kurgu Olmayan": ["catNonFiction", "Non-Fiction"],
  "Non-Fiction": ["catNonFiction", "Non-Fiction"],
  Mizah: ["catHumor", "Humor"],
  Humor: ["catHumor", "Humor"],
  Paranormal: ["catParanormal", "Paranormal"],
  Romantik: ["catRomance", "Romance"],
  Romance: ["catRomance", "Romance"],
  "Spiritüel": ["catSpiritual", "Spiritual"],
  Spiritual: ["catSpiritual", "Spiritual"],
  "Şiir": ["catPoetry", "Poetry"],
  Poetry: ["catPoetry", "Poetry"],
  "Tarihi Kurgu": ["catHistorical", "Historical Fiction"],
  "Historical Fiction": ["catHistorical", "Historical Fiction"],
  Vampir: ["catVampire", "Vampire"],
  Vampire: ["catVampire", "Vampire"],
  "Edebi Kurgu": ["catLiterary", "Literary Fiction"],
  "Literary Fiction": ["catLiterary", "Literary Fiction"],
  "Fan Kurgu": ["catFanfic", "Fanfic"],
  Fanfic: ["catFanfic", "Fanfic"],
  Dram: ["catDrama", "Drama"],
  Drama: ["catDrama", "Drama"],
  "Fütüristik": ["catFuturistic", "Futuristic"],
  Futuristic: ["catFuturistic", "Futuristic"],
  "Dünya Klasikleri": ["catClassics", "Classics"],
  Classics: ["catClassics", "Classics"],
  Biyografi: ["catBiography", "Biography"],
  Biography: ["catBiography", "Biography"],
  Felsefe: ["catPhilosophy", "Philosophy"],
  Philosophy: ["catPhilosophy", "Philosophy"],
  Novella: ["catNovella", "Novella"],
  "Genç Yetişkin": ["webAudienceYoungAdult", "Young Adult"],
  "Yeni Yetişkin": ["webAudienceNewAdult", "New Adult"],
  "Yetişkin": ["webAudienceAdult", "Adult (+18)"],
  Genel: ["webAudienceGeneral", "General"],
  "Kitap Kulübü": ["kitapKulubu", "Book Club"],
  "Yazarlık Tavsiyeleri": ["yazarlikTavsiyeleri", "Writing Tips"],
  "Karakter Analizi": ["karakterAnalizi", "Character Analysis"],
  "Teori & İnceleme": ["teoriVeInceleme", "Theory & Review"],
  "Evren Tasarımı": ["evrenTasarimi", "World Building"],
  "Sesli Hikayeler": ["sesliHikayeler", "Audio Stories"],
};

export function getTranslatedCategory(
  category: string | null | undefined,
  t: TranslateFn
): string {
  if (!category) return "";
  const entry = STORY_CATEGORY_MAP[category];
  if (entry) return t(entry[0], entry[1]);
  return category;
}

export function getTranslatedCopyright(
  copyright: string | null | undefined,
  t: TranslateFn
): string {
  const clean = (copyright || "").trim();
  if (
    !clean ||
    clean === "allRightsReserved" ||
    clean === "Tüm Hakları Saklıdır" ||
    clean === "All Rights Reserved"
  ) {
    return t("allRightsReserved", "All Rights Reserved");
  }
  if (clean === "publicDomain" || clean === "Kamu Malı" || clean === "Public Domain") {
    return t("publicDomain", "Public Domain");
  }
  if (clean === "creativeCommonsAttribution" || clean === "Creative Commons (Atıf)") {
    return t("webCopyrightCcAttrTitle", "Creative Commons (Attribution)");
  }
  if (
    clean === "creativeCommonsNonCommercial" ||
    clean === "Creative Commons (Ticari Olmayan)"
  ) {
    return t("webCopyrightCcNcTitle", "Creative Commons (Non-Commercial)");
  }
  return clean;
}

export function getStoryTitleDisplay(
  title: string | null | undefined,
  t: TranslateFn
): string {
  const clean = (title || "").trim();
  if (
    !clean ||
    clean === "İsimsiz Hikaye" ||
    clean === "İsimsiz Eser" ||
    clean === "Untitled" ||
    clean === "Untitled Story"
  ) {
    return t("untitledStory", "Untitled");
  }
  return clean;
}

export function getAuthorNameDisplay(
  name: string | null | undefined,
  t: TranslateFn
): string {
  const clean = (name || "").trim();
  if (clean === "Silinmiş Kullanıcı" || clean === "Deleted User") {
    return t("accountDeleted", "Account Deleted");
  }
  if (
    !clean ||
    clean === "Codex Yazarı" ||
    clean === "Codex Author" ||
    clean === "Okur" ||
    clean === "Reader" ||
    clean === "Kullanıcı" ||
    clean === "User" ||
    clean === "Codex Üyesi" ||
    clean === "Üye"
  ) {
    return t("codexAuthor", "Codex Author");
  }
  return clean;
}

export function getChapterTitleDisplay(
  title: string | null | undefined,
  index: number,
  t: TranslateFn
): string {
  const clean = (title || "").trim();
  const match = clean.match(/^Bölüm\s+(\d+)$/i);
  if (!clean || clean === "Bölüm") {
    return t("chapterNumber", "Chapter {number}", { number: index + 1 });
  }
  if (match) {
    return t("chapterNumber", "Chapter {number}", { number: Number(match[1]) });
  }
  return clean;
}
