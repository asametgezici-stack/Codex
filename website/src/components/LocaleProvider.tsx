"use client";

import React, { createContext, useCallback, useContext, useState } from "react";
import { useRouter } from "next/navigation";
import fallbackEn from "@/lib/i18n/fallback-en.json";
import {
  interpolateI18n,
  RTL_LOCALES,
  SupportedLocale,
} from "@/lib/i18n/languages";

type TranslationDict = Record<string, string>;

interface LocaleContextValue {
  locale: SupportedLocale;
  isRtl: boolean;
  t: (
    key: string,
    fallback?: string,
    vars?: Record<string, string | number>
  ) => string;
  setLocale: (next: SupportedLocale | "auto") => Promise<void>;
}

const LocaleContext = createContext<LocaleContextValue>({
  locale: "en",
  isRtl: false,
  t: (key, fallback) => fallback || key,
  setLocale: async () => {},
});

const enDict = fallbackEn as TranslationDict;

export function LocaleProvider({
  initialLocale,
  initialDict,
  children,
}: {
  initialLocale: SupportedLocale;
  initialDict: TranslationDict;
  children: React.ReactNode;
}) {
  const router = useRouter();
  const [locale, setLocaleState] = useState<SupportedLocale>(initialLocale);
  const [dict, setDict] = useState<TranslationDict>(initialDict);

  const setLocale = useCallback(
    async (next: SupportedLocale | "auto") => {
      if (next === "auto") {
        document.cookie = "codex_locale=; Path=/; Max-Age=0; SameSite=Lax";
        document.cookie = "__session=; Path=/; Max-Age=0; SameSite=Lax";
        try {
          localStorage.removeItem("codex_locale");
        } catch {}
        router.refresh();
        window.location.reload();
        return;
      }

      document.cookie = `codex_locale=${next}; Path=/; Max-Age=31536000; SameSite=Lax`;
      document.cookie = `__session=${encodeURIComponent(next)}; Path=/; Max-Age=31536000; SameSite=Lax`;
      try {
        localStorage.setItem("codex_locale", next);
      } catch {}

      document.documentElement.lang = next;
      document.documentElement.dir = RTL_LOCALES.has(next) ? "rtl" : "ltr";

      try {
        const res = await fetch(`/locales/${next}.json`);
        if (res.ok) {
          const loaded = (await res.json()) as TranslationDict;
          setDict(loaded);
          setLocaleState(next);
          router.refresh();
          return;
        }
      } catch {
        // Fallback silently
      }
      setLocaleState(next);
      router.refresh();
    },
    [router]
  );

  const t = useCallback(
    (
      key: string,
      fallback?: string,
      vars?: Record<string, string | number>
    ) => {
      const raw = dict[key] || enDict[key] || fallback || key;
      return interpolateI18n(raw, vars);
    },
    [dict]
  );

  return (
    <LocaleContext.Provider
      value={{
        locale,
        isRtl: RTL_LOCALES.has(locale),
        t,
        setLocale,
      }}
    >
      {children}
    </LocaleContext.Provider>
  );
}

export function useI18n() {
  return useContext(LocaleContext);
}
