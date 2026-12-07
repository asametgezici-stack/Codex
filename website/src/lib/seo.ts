import type { Metadata } from "next";
import { SITE_URL } from "./firebase-config";
import { SUPPORTED_LANGUAGE_CODES, type SupportedLocale } from "./i18n/languages";

const OG_LOCALE_MAP: Partial<Record<SupportedLocale, string>> = {
  tr: "tr_TR",
  en: "en_US",
  de: "de_DE",
  fr: "fr_FR",
  es: "es_ES",
  it: "it_IT",
  pt: "pt_BR",
  ru: "ru_RU",
  ar: "ar_SA",
  ja: "ja_JP",
  ko: "ko_KR",
  zh: "zh_CN",
  nl: "nl_NL",
  pl: "pl_PL",
  uk: "uk_UA",
  hi: "hi_IN",
  id: "id_ID",
  vi: "vi_VN",
  th: "th_TH",
  sv: "sv_SE",
  az: "az_AZ",
};

/**
 * Safely serializes JSON-LD payloads for inline `<script type="application/ld+json">`,
 * escaping `<`, `>`, `&`, and line separators to prevent `</script>` XSS breaks.
 */
export function safeJsonLd(payload: unknown): string {
  return JSON.stringify(payload)
    .replace(/</g, "\\u003c")
    .replace(/>/g, "\\u003e")
    .replace(/&/g, "\\u0026")
    .replace(/\u2028/g, "\\u2028")
    .replace(/\u2029/g, "\\u2029");
}

export function resolveOgLocale(locale: SupportedLocale): string {
  return OG_LOCALE_MAP[locale] || `${locale}_${locale.toUpperCase()}`;
}

/**
 * Builds canonical + hreflang alternates (`?hl=<lang>`) across all 60 supported
 * languages plus `x-default`, making multi-language pages discoverable by
 * Google, Bing, Yahoo, DuckDuckGo, Applebot, and Yandex.
 */
export function buildHreflangAlternates(
  canonicalPath: string,
  includeAllLocales = true
): NonNullable<Metadata["alternates"]> {
  const cleanPath = canonicalPath.startsWith("/")
    ? canonicalPath
    : `/${canonicalPath}`;
  const canonicalUrl = `${SITE_URL}${cleanPath === "/" ? "" : cleanPath}`;

  if (!includeAllLocales) {
    return { canonical: canonicalUrl };
  }

  const sep = cleanPath.includes("?") ? "&" : "?";
  const languages: Record<string, string> = {
    "x-default": canonicalUrl,
  };
  for (const code of SUPPORTED_LANGUAGE_CODES) {
    languages[code] = `${canonicalUrl}${sep}hl=${code}`;
  }
  return {
    canonical: canonicalUrl,
    languages,
  };
}

/**
 * Builds complete OpenGraph metadata without losing `siteName` or fallback
 * `1200x630` image under Next.js shallow metadata merging.
 */
export function buildOpenGraph(opts: {
  title: string;
  description: string;
  url: string;
  type?: "website" | "article" | "book" | "profile";
  image?: string | null;
  imageAlt?: string;
  locale?: SupportedLocale;
}): NonNullable<Metadata["openGraph"]> {
  const cleanImg = (opts.image || "").trim();
  const images = cleanImg
    ? [{ url: cleanImg, alt: opts.imageAlt || opts.title }]
    : [
        {
          url: `${SITE_URL}/opengraph-image`,
          width: 1200,
          height: 630,
          alt: opts.imageAlt || "Codex",
        },
      ];

  return {
    type: opts.type || "website",
    siteName: "Codex",
    title: opts.title,
    description: opts.description,
    url: opts.url,
    locale: opts.locale ? resolveOgLocale(opts.locale) : "tr_TR",
    images,
  };
}

export function buildTwitterCard(opts: {
  title: string;
  description: string;
  image?: string | null;
}): NonNullable<Metadata["twitter"]> {
  const cleanImg = (opts.image || "").trim();
  return {
    card: "summary_large_image",
    site: "@codexstories",
    title: opts.title,
    description: opts.description,
    images: [cleanImg || `${SITE_URL}/opengraph-image`],
  };
}

export function buildBreadcrumbJsonLd(
  items: Array<{ name: string; url: string }>
) {
  return {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    itemListElement: items.map((item, index) => ({
      "@type": "ListItem",
      position: index + 1,
      name: item.name,
      item: item.url.startsWith("http") ? item.url : `${SITE_URL}${item.url}`,
    })),
  };
}

export function buildWebsiteAndOrgJsonLd(description: string) {
  return [
    {
      "@context": "https://schema.org",
      "@type": "WebSite",
      "@id": `${SITE_URL}/#website`,
      name: "Codex",
      alternateName: "Codex Stories",
      url: SITE_URL,
      description,
      inLanguage: SUPPORTED_LANGUAGE_CODES,
      potentialAction: {
        "@type": "SearchAction",
        target: {
          "@type": "EntryPoint",
          urlTemplate: `${SITE_URL}/explore?q={search_term_string}`,
        },
        "query-input": "required name=search_term_string",
      },
    },
    {
      "@context": "https://schema.org",
      "@type": "Organization",
      "@id": `${SITE_URL}/#organization`,
      name: "Codex",
      legalName: "Biyomedit Studio",
      url: SITE_URL,
      logo: {
        "@type": "ImageObject",
        url: `${SITE_URL}/logo.png`,
      },
      contactPoint: {
        "@type": "ContactPoint",
        email: "hello@codexstories.com",
        contactType: "customer support",
      },
      sameAs: [
        "https://play.google.com/store/apps/details?id=com.codex.story.official",
      ],
    },
  ];
}

export const NOINDEX_METADATA: Metadata = {
  robots: {
    index: false,
    follow: false,
    nocache: true,
    googleBot: {
      index: false,
      follow: false,
      noimageindex: true,
    },
  },
};
