export const SUPPORTED_LANGUAGE_CODES = [
  "tr", "en", "de", "fr", "es", "it", "pt", "ru", "zh", "hi", "ja", "ko", "ar",
  "id", "fil", "vi", "th", "ms",
  "az", "uz", "kk", "ky", "tk", "ka",
  "pl", "nl", "sv", "nb", "da", "fi", "cs", "ro", "hu", "el", "he",
  "bn", "ur", "fa", "uk", "my", "km",
  "pa", "mr", "te", "ta", "gu", "kn", "ml",
  "sw", "ha", "yo", "am", "af",
  "sr", "hr", "bs", "bg", "sq", "sk", "sl",
] as const;

export type SupportedLocale = (typeof SUPPORTED_LANGUAGE_CODES)[number];

export const RTL_LOCALES = new Set<string>(["ar", "he", "fa", "ur"]);

export const LANGUAGE_NAMES: Record<SupportedLocale, string> = {
  tr: "🇹🇷 Türkçe",
  en: "🇬🇧 English",
  de: "🇩🇪 Deutsch",
  fr: "🇫🇷 Français",
  es: "🇪🇸 Español",
  it: "🇮🇹 Italiano",
  pt: "🇵🇹 Português",
  ru: "🇷🇺 Русский",
  zh: "🇨🇳 中文",
  ja: "🇯🇵 日本語",
  ko: "🇰🇷 한국어",
  hi: "🇮🇳 हिन्दी",
  ar: "🇸🇦 العربية",
  id: "🇮🇩 Bahasa Indonesia",
  fil: "🇵🇭 Filipino",
  vi: "🇻🇳 Tiếng Việt",
  th: "🇹🇭 ไทย (Thai)",
  ms: "🇲🇾 Bahasa Melayu",
  az: "🇦🇿 Azərbaycan dili",
  uz: "🇺🇿 Oʻzbekcha",
  kk: "🇰🇿 Qazaqsha (Қазақша)",
  ky: "🇰🇬 Кыргызча",
  tk: "🇹🇲 Türkmençe",
  ka: "🇬🇪 ქართული (Kartuli)",
  pl: "🇵🇱 Polski",
  nl: "🇳🇱 Nederlands",
  sv: "🇸🇪 Svenska",
  nb: "🇳🇴 Norsk Bokmål",
  da: "🇩🇰 Dansk",
  fi: "🇫🇮 Suomi",
  cs: "🇨🇿 Čeština",
  ro: "🇷🇴 Română",
  hu: "🇭🇺 Magyar",
  el: "🇬🇷 Ελληνικά",
  he: "🇮🇱 עברית (Ivrit)",
  bn: "🇧🇩 বাংলা (Bangla)",
  ur: "🇵🇰 اردو (Urdu)",
  fa: "🇮🇷 فارسی (Farsi)",
  uk: "🇺🇦 Українська",
  my: "🇲🇲 မြန်မာစာ (Burmese)",
  km: "🇰🇭 ខ្មែរ (Khmer)",
  pa: "🇮🇳 ਪੰਜਾਬੀ (Punjabi)",
  mr: "🇮🇳 मराठी (Marathi)",
  te: "🇮🇳 తెలుగు (Telugu)",
  ta: "🇮🇳 தமிழ் (Tamil)",
  gu: "🇮🇳 ગુજરાતી (Gujarati)",
  kn: "🇮🇳 ಕನ್ನಡ (Kannada)",
  ml: "🇮🇳 മലയാളം (Malayalam)",
  sw: "🇰🇪 Kiswahili",
  ha: "🇳🇬 Hausa",
  yo: "🇳🇬 Yorùbá",
  am: "🇪🇹 አማርኛ (Amharic)",
  af: "🇿🇦 Afrikaans",
  sr: "🇷🇸 Српски (Srpski)",
  hr: "🇭🇷 Hrvatski",
  bs: "🇧🇦 Bosanski",
  bg: "🇧🇬 Български",
  sq: "🇦🇱 Shqip",
  sk: "🇸🇰 Slovenčina",
  sl: "🇸🇮 Slovenščina",
};

const LOCALE_ALIASES: Record<string, SupportedLocale> = {
  tl: "fil",
  no: "nb",
  nn: "nb",
  iw: "he",
  in: "id",
  cmn: "zh",
  prs: "fa",
};

const SUPPORTED_SET = new Set<string>(SUPPORTED_LANGUAGE_CODES);

export function normalizeLocaleTag(tag?: string | null): SupportedLocale | null {
  if (!tag) return null;
  const cleaned = tag.trim().toLowerCase();
  if (!cleaned) return null;
  const primary = cleaned.split(/[-_]/)[0];
  if (SUPPORTED_SET.has(cleaned)) return cleaned as SupportedLocale;
  if (SUPPORTED_SET.has(primary)) return primary as SupportedLocale;
  if (LOCALE_ALIASES[primary]) return LOCALE_ALIASES[primary];
  return null;
}

/**
 * Parses an HTTP Accept-Language header or navigator.languages list and picks
 * the highest-priority supported locale across all 60 languages.
 */
export function resolveLocaleFromHeader(
  acceptLanguage?: string | null,
  cookieLocale?: string | null
): SupportedLocale {
  const fromCookie = normalizeLocaleTag(cookieLocale);
  if (fromCookie) return fromCookie;

  if (acceptLanguage) {
    const candidates = acceptLanguage
      .split(",")
      .map((part) => {
        const [tag, ...params] = part.trim().split(";");
        let q = 1.0;
        for (const p of params) {
          const m = /^q=([0-9.]+)$/i.exec(p.trim());
          if (m) q = Number(m[1]) || 0;
        }
        return { tag, q };
      })
      .sort((a, b) => b.q - a.q);

    for (const c of candidates) {
      const matched = normalizeLocaleTag(c.tag);
      if (matched) return matched;
    }
  }

  return "en";
}

export function interpolateI18n(
  template: string,
  vars?: Record<string, string | number>
): string {
  if (!vars) return template;
  return template.replace(/\{(\w+)\}/g, (_, key: string) =>
    key in vars ? String(vars[key]) : `{${key}}`
  );
}
