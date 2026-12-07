import fs from "node:fs";
import path from "node:path";
import { cookies, headers } from "next/headers";
import fallbackEn from "./fallback-en.json";
import fallbackTr from "./fallback-tr.json";
import {
  interpolateI18n,
  resolveLocaleFromHeader,
  SupportedLocale,
} from "./languages";

export type TranslationDict = Record<string, string>;

const dictCache = new Map<SupportedLocale, TranslationDict>();

export function loadLocaleDictionarySync(locale: SupportedLocale): TranslationDict {
  const cached = dictCache.get(locale);
  if (cached) return cached;

  if (locale === "tr") {
    const d = fallbackTr as TranslationDict;
    dictCache.set("tr", d);
    return d;
  }
  if (locale === "en") {
    const d = fallbackEn as TranslationDict;
    dictCache.set("en", d);
    return d;
  }

  const candidates = [
    path.join(process.cwd(), "public", "locales", `${locale}.json`),
    path.join(process.cwd(), "next-bundle", "public", "locales", `${locale}.json`),
  ];

  for (const filePath of candidates) {
    try {
      if (fs.existsSync(/*turbopackIgnore: true*/ filePath)) {
        const parsed = JSON.parse(
          fs.readFileSync(/*turbopackIgnore: true*/ filePath, "utf8")
        ) as TranslationDict;
        dictCache.set(locale, parsed);
        return parsed;
      }
    } catch {
      // Try next candidate
    }
  }

  return fallbackEn as TranslationDict;
}

export async function getRequestLocaleAndDict(): Promise<{
  locale: SupportedLocale;
  dict: TranslationDict;
}> {
  try {
    const [cookieStore, headerList] = await Promise.all([cookies(), headers()]);
    const hlHeader = headerList.get("x-codex-hl");
    const cookieLocale =
      hlHeader ||
      cookieStore.get("codex_locale")?.value ||
      cookieStore.get("__session")?.value;
    const acceptLang = headerList.get("accept-language");
    const locale = resolveLocaleFromHeader(acceptLang, cookieLocale);
    const dict = loadLocaleDictionarySync(locale);
    return { locale, dict };
  } catch {
    return { locale: "en", dict: fallbackEn as TranslationDict };
  }
}

export function createServerTranslator(dict: TranslationDict) {
  const en = fallbackEn as TranslationDict;
  return (key: string, fallback?: string, vars?: Record<string, string | number>) => {
    const raw = dict[key] || en[key] || fallback || key;
    return interpolateI18n(raw, vars);
  };
}
