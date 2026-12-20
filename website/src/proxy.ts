import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";
import { SUPPORTED_LANGUAGE_CODES } from "@/lib/i18n/languages";

const SUPPORTED_SET = new Set<string>(SUPPORTED_LANGUAGE_CODES);

// Whitelisted AdSense & major search engine crawlers (synced with functions-web/index.js)
const ALLOWED_ADSENSE_BOTS = [
  "mediapartners-google",
  "adsbot-google",
  "adsbot-google-mobile",
];

const ALLOWED_SEARCH_BOTS = [
  "googlebot",
  "google-inspectiontool",
  "storebot-google",
  "bingbot",
  "applebot",
  "duckduckbot",
  "yandexbot",
  "slurp",
];

// Blocked AI, SEO, CLI, and headless scraper signatures
const BLOCKED_BOT_PATTERNS = [
  "keenablebot",
  "gptbot",
  "chatgpt-user",
  "oai-searchbot",
  "claudebot",
  "claude-web",
  "claude-searchbot",
  "perplexitybot",
  "perplexity-user",
  "google-extended",
  "applebot-extended",
  "bytespider",
  "ccbot",
  "amazonbot",
  "meta-externalagent",
  "meta-externalfetcher",
  "facebookbot",
  "diffbot",
  "omgili",
  "omgilibot",
  "youbot",
  "ai2bot",
  "timpibot",
  "petalbot",
  "serpstatbot",
  "dataforseobot",
  "ahrefsbot",
  "semrushbot",
  "mj12bot",
  "dotbot",
  "blexbot",
  "screaming frog",
  "rogerbot",
  "linkdexbot",
  "seznambot",
  "sogou",
  "yeti",
  "baiduspider",
  "curl/",
  "wget/",
  "python-requests",
  "python-urllib",
  "aiohttp",
  "httpx",
  "go-http-client",
  "node-fetch",
  "axios/",
  "undici",
  "scrapy",
  "httpclient",
  "java/",
  "libwww-perl",
  "headlesschrome",
  "phantomjs",
  "playwright",
  "puppeteer",
  "selenium",
  "bot",
  "crawler",
  "spider",
  "scraper",
];

function goneResponse(cacheableInCdn: boolean) {
  return new NextResponse("Gone", {
    status: 410,
    headers: {
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": cacheableInCdn
        ? "public, max-age=3600, s-maxage=86400"
        : "private, no-store, no-cache, max-age=0",
      "X-Robots-Tag": "noindex, nofollow",
    },
  });
}

function isBlockedBot(request: NextRequest): boolean {
  const ua = (request.headers.get("user-agent") || "").trim();
  const uaLower = ua.toLowerCase();
  const pathname = request.nextUrl.pathname;
  const isReadPath = pathname === "/read" || pathname.startsWith("/read/");

  if (!ua || uaLower === "mozilla/5.0" || ua.length < 12) {
    return true;
  }

  const isAdSense = ALLOWED_ADSENSE_BOTS.some((bot) => uaLower.includes(bot));
  const isSearch = ALLOWED_SEARCH_BOTS.some((bot) => uaLower.includes(bot));
  if (isAdSense || isSearch) {
    // /read/ is auth-walled & noindex: never let crawlers spend SSR/Firestore on it
    return isReadPath;
  }

  return BLOCKED_BOT_PATTERNS.some((pattern) => uaLower.includes(pattern));
}

/** Explore filter parameters that bots combine endlessly (facet crawl trap). */
const EXPLORE_FACET_KEYS = [
  "category",
  "collection",
  "format",
  "mood",
  "sort",
  "status",
  "tag",
];

/** Full-page requests combining this many facets are never real user navigation. */
const MAX_FACETS_FOR_DOCUMENT_REQUEST = 3;

function isFacetTrap(request: NextRequest): boolean {
  const { pathname, searchParams } = request.nextUrl;
  if (pathname !== "/explore") return false;

  // Client-side navigation (human using the filter UI) carries the RSC header.
  if (request.headers.get("rsc") || request.headers.get("next-router-prefetch")) {
    return false;
  }

  let facets = 0;
  for (const key of EXPLORE_FACET_KEYS) {
    if (searchParams.has(key)) facets += 1;
  }
  return facets >= MAX_FACETS_FOR_DOCUMENT_REQUEST;
}

/**
 * 0) Blocks non-AdSense bots and empty/generic User-Agent strings early.
 * 1) Rejects bot-driven `/explore` facet combinations before any SSR / Firestore work
 *    (saves Cloud Run CPU, Firestore reads and ~137 KiB egress per request).
 * 2) Propagates `?hl=<lang>` URL parameter as `x-codex-hl` header so search engine
 *    crawlers receive authentic SSR HTML for every hreflang alternate without cookies.
 */
export function proxy(request: NextRequest) {
  if (isBlockedBot(request)) {
    return goneResponse(false);
  }
  if (isFacetTrap(request)) {
    return goneResponse(true);
  }

  const hl = request.nextUrl.searchParams.get("hl")?.trim().toLowerCase();
  if (hl && SUPPORTED_SET.has(hl)) {
    const reqHeaders = new Headers(request.headers);
    reqHeaders.set("x-codex-hl", hl);
    return NextResponse.next({
      request: { headers: reqHeaders },
    });
  }
  return NextResponse.next();
}

export const config = {
  matcher: [
    "/((?!_next/static|_next/image|favicon.ico|favicon.png|robots.txt|sitemap.xml|feed.xml|opensearch.xml|manifest.webmanifest|\\.well-known/).*)",
  ],
};