const { onRequest } = require("firebase-functions/v2/https");
const path = require("path");
const fs = require("fs");

let cachedNextHandler = null;
let cachedNextInitPromise = null;

const CANONICAL_ORIGIN = "https://codexstories.com";
const REDIRECT_HOSTS = new Set([
  "www.codexstories.com",
  "codex-dd290.web.app",
  "codex-dd290.firebaseapp.com",
]);

// Whitelisted AdSense crawlers (always permitted; never blocked by UA/header filters)
const ALLOWED_ADSENSE_BOTS = [
  "mediapartners-google",
  "adsbot-google",
  "adsbot-google-mobile",
  "googleadsenseinfeed",
  "googleadsense",
  "google-display-ads",
  "google-adwords",
  "google-read-aloud",
  "googleother",
];

// Whitelisted major search engine crawlers (permitted on clean public URLs only)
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

// Blocked AI trainers, SEO crawlers, CLI clients, headless browsers, and generic bots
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

// Static/system routes exempt from bot UA and fake-browser blocks
const SYSTEM_BYPASS_PATHS = new Set([
  "/robots.txt",
  "/ads.txt",
  "/app-ads.txt",
  "/sitemap.xml",
  "/manifest.webmanifest",
  "/opensearch.xml",
  "/favicon.ico",
  "/favicon.png",
  "/codex2026indexnow8a9f4c3e7b1d5e2a.txt",
]);

// Known vulnerability/CMS probe paths (prevents rendering 127 KiB Next.js 404 HTML)
const PROBE_PATH_PREFIXES = [
  "/wp-",
  "/wordpress",
  "/blog",
  "/site",
  "/xmlrpc",
  "/phpmyadmin",
  "/pma",
  "/cgi-bin",
  "/.env",
  "/.git",
  "/.svn",
  "/vendor/",
  "/actuator",
  "/boaform",
];
const PROBE_EXTENSIONS =
  /\.(php|asp|aspx|jsp|cgi|sql|bak|old|orig|zip|tar|gz|rar|ini|log|sh)$/i;

// /explore facet & noindex parameters
const EXPLORE_FACET_KEYS = [
  "category",
  "collection",
  "format",
  "mood",
  "sort",
  "status",
  "tag",
  "q",
  "mode",
];
const NOINDEX_EXPLORE_KEYS = [
  "q",
  "sort",
  "mood",
  "collection",
  "format",
  "status",
  "mode",
];
const MAX_FACETS_FOR_DOCUMENT_REQUEST = 3;

// Public CDN caching allowlists (cookie-free anonymous GET/HEAD HTML only)
const CATALOG_CDN_CACHE_CONTROL =
  "public, max-age=60, s-maxage=300, stale-while-revalidate=600";
const STATIC_PAGE_CDN_CACHE_CONTROL =
  "public, max-age=300, s-maxage=3600, stale-while-revalidate=86400";

const STATIC_CACHEABLE_PATHS = new Set([
  "/about",
  "/help",
  "/contact",
  "/rules",
  "/privacy",
  "/terms",
]);

const CATALOG_CACHEABLE_EXACT_PATHS = new Set([
  "/",
  "/explore",
  "/discussions",
  "/clubs",
  "/codys",
  "/leaderboard",
  "/challenges",
]);

const CATALOG_CACHEABLE_PREFIX_PATHS = [
  "/story/",
  "/user/",
  "/discussion/",
  "/clubs/",
  "/playlist/",
];

const SUPPORTED_HL_RE = /^[a-z]{2,3}$/;

// In-instance IP rate-limit buckets with expired-entry pruning (never wipes active bans)
const RATE_WINDOW_MS = 60 * 1000;
const MAX_BUCKET_ENTRIES = 2500;
const rateBuckets = {
  facet: new Map(), // /explore?* and /discussions?*
  read: new Map(), // Strict per-IP cap for auth-walled /read/*
  content: new Map(), // /story/*, /user/*, /discussion/*, /clubs/*, /playlist/*, /feed.xml, /api/*
  global: new Map(), // All SSR + _rsc requests
  bot: new Map(), // Whitelisted search/AdSense bots (anti-UA-spoofing flood cap)
};

function pruneRateBucket(bucket, now) {
  if (bucket.size < MAX_BUCKET_ENTRIES) return;
  for (const [key, entry] of bucket.entries()) {
    if (now > entry.resetAt) {
      bucket.delete(key);
    }
  }
  if (bucket.size >= MAX_BUCKET_ENTRIES) {
    let removed = 0;
    for (const key of bucket.keys()) {
      bucket.delete(key);
      removed += 1;
      if (removed >= 500) break;
    }
  }
}

function isRateLimited(bucket, ip, maxHits, now) {
  const entry = bucket.get(ip);
  if (!entry || now > entry.resetAt) {
    pruneRateBucket(bucket, now);
    bucket.set(ip, { count: 1, resetAt: now + RATE_WINDOW_MS });
    return false;
  }
  entry.count += 1;
  return entry.count > maxHits;
}

function getClientIp(req) {
  const cfIp = String(req.headers["cf-connecting-ip"] || "").trim();
  if (cfIp) return cfIp;
  const xff = String(req.headers["x-forwarded-for"] || "");
  return (xff.split(",")[0] || req.ip || "unknown").trim();
}

function getRequestHost(req) {
  const raw = String(
    req.headers["x-forwarded-host"] || req.headers["host"] || ""
  );
  return raw.split(",")[0].trim().toLowerCase().replace(/:\d+$/, "");
}

function parseUrlSafe(req) {
  try {
    return new URL(req.url || "/", "http://localhost");
  } catch {
    return null;
  }
}

function isAdSenseBot(uaLower) {
  return ALLOWED_ADSENSE_BOTS.some((bot) => uaLower.includes(bot));
}

function isAllowedSearchBot(uaLower) {
  return ALLOWED_SEARCH_BOTS.some((bot) => uaLower.includes(bot));
}

function isSystemBypassPath(pathname) {
  return (
    SYSTEM_BYPASS_PATHS.has(pathname) ||
    pathname.startsWith("/.well-known/") ||
    pathname.startsWith("/_next/static/")
  );
}

// Verified Next.js client-side RSC navigation (cannot be spoofed merely via `?_rsc=1`)
function isVerifiedNextClientNav(req) {
  const hasRscHeader =
    req.headers["rsc"] === "1" || req.headers["next-router-prefetch"] === "1";
  if (!hasRscHeader) return false;
  const fetchMode = String(req.headers["sec-fetch-mode"] || "").toLowerCase();
  if (fetchMode === "navigate") return false;
  return true;
}

function isProbePath(pathname) {
  const lowerPath = pathname.toLowerCase();
  if (
    lowerPath === "/site" ||
    lowerPath.startsWith("/site/") ||
    lowerPath === "/blog" ||
    lowerPath.startsWith("/blog/") ||
    PROBE_EXTENSIONS.test(lowerPath)
  ) {
    return true;
  }
  return PROBE_PATH_PREFIXES.some(
    (prefix) =>
      prefix !== "/site" && prefix !== "/blog" && lowerPath.startsWith(prefix)
  );
}

function isBlockedUserAgent(ua, uaLower) {
  if (!ua || uaLower === "mozilla/5.0" || ua.length < 12) {
    return true;
  }
  if (isAdSenseBot(uaLower) || isAllowedSearchBot(uaLower)) {
    return false;
  }
  return BLOCKED_BOT_PATTERNS.some((pattern) => uaLower.includes(pattern));
}

function isReadRoutePath(pathname) {
  return pathname === "/read" || pathname.startsWith("/read/");
}

function isSuspiciousFakeBrowser(req, url, uaLower) {
  if (isAdSenseBot(uaLower) || isAllowedSearchBot(uaLower)) {
    return false;
  }

  // 1) Spoofed `?_rsc=` bypass attempt without actual RSC header or CORS fetch mode
  const fetchMode = String(req.headers["sec-fetch-mode"] || "").toLowerCase();
  const fetchDest = String(req.headers["sec-fetch-dest"] || "").toLowerCase();
  const fetchSite = String(req.headers["sec-fetch-site"] || "").toLowerCase();

  if (
    url.searchParams.has("_rsc") &&
    !req.headers["rsc"] &&
    !req.headers["next-router-prefetch"] &&
    fetchMode !== "cors"
  ) {
    return true;
  }
  if (req.headers["rsc"] && fetchMode === "navigate") {
    return true;
  }

  // 2) Fake Chrome/CriOS/Edge/Firefox scraper omitting Accept-Language
  const claimsMajorBrowser =
    uaLower.includes("chrome/") ||
    uaLower.includes("crios/") ||
    uaLower.includes("edg/") ||
    uaLower.includes("firefox/");
  const hasAcceptLang = Boolean(
    String(req.headers["accept-language"] || "").trim()
  );
  if (claimsMajorBrowser && !hasAcceptLang) {
    return true;
  }

  // 3) Modern desktop Chrome (>= 100, non-WebView) on HTTPS always sends Sec-Fetch-* headers
  const isModernDesktopChrome =
    /chrome\/(1\d{2}|[2-9]\d{2})\./.test(uaLower) &&
    !uaLower.includes("; wv") &&
    !uaLower.includes("crios/") &&
    !uaLower.includes("mobile");
  if (isModernDesktopChrome && !fetchMode && !fetchDest && !fetchSite) {
    return true;
  }

  // 4) On /read/*, modern Chrome Mobile & CriOS (>= 120, non-WebView) also always send Sec-Fetch-*
  if (isReadRoutePath(url.pathname)) {
    const isModernChromiumOrCriOS =
      /(?:chrome|crios)\/(1[2-9]\d|[2-9]\d{2})\./.test(uaLower) &&
      !uaLower.includes("; wv");
    if (isModernChromiumOrCriOS && !fetchMode && !fetchDest && !fetchSite) {
      return true;
    }
    const hasAccept = Boolean(String(req.headers["accept"] || "").trim());
    if (!hasAccept) {
      return true;
    }
  }

  return false;
}

// URL-intrinsic permanent traps (safe to cache 410 in CDN because invalid for everyone)
function isPermanentFacetTrap(req, url) {
  if (!url.search || url.search.length <= 1) return false;
  if (isVerifiedNextClientNav(req)) return false;

  if (url.pathname === "/explore" || url.pathname.endsWith("/explore")) {
    let count = 0;
    for (const key of EXPLORE_FACET_KEYS) {
      if (url.searchParams.has(key)) count += 1;
    }
    return count >= MAX_FACETS_FOR_DOCUMENT_REQUEST;
  }

  if (url.pathname === "/discussions") {
    return (
      url.searchParams.has("q") &&
      url.searchParams.has("category") &&
      url.searchParams.has("sort")
    );
  }

  return false;
}

// Search & AdSense crawlers must never crawl auth-walled /read/* or noindex parameter variants
function isSearchBotDisallowedParamRoute(url, uaLower) {
  const isSearch = isAllowedSearchBot(uaLower);
  const isAdSense = isAdSenseBot(uaLower);
  if (!isSearch && !isAdSense) return false;

  // Always block /read and /read/* regardless of query string
  if (isReadRoutePath(url.pathname)) {
    return true;
  }

  if (isAdSense) return false;
  if (!url.search || url.search.length <= 1) return false;

  if (url.pathname === "/explore" || url.pathname.endsWith("/explore")) {
    if (NOINDEX_EXPLORE_KEYS.some((k) => url.searchParams.has(k))) return true;
    let count = 0;
    for (const key of EXPLORE_FACET_KEYS) {
      if (url.searchParams.has(key)) count += 1;
    }
    return count >= 2;
  }

  if (url.pathname === "/discussions") {
    return url.searchParams.has("q") || url.searchParams.has("sort");
  }

  return false;
}

function shouldSendNoIndexHeader(url) {
  if (isReadRoutePath(url.pathname)) return true;
  if (url.pathname === "/explore" && url.search.length > 1) {
    if (NOINDEX_EXPLORE_KEYS.some((k) => url.searchParams.has(k))) return true;
    let count = 0;
    for (const key of EXPLORE_FACET_KEYS) {
      if (url.searchParams.has(key)) count += 1;
    }
    return count >= 2;
  }
  if (url.pathname === "/discussions" && (url.searchParams.has("q") || url.searchParams.has("sort"))) {
    return true;
  }
  return false;
}

function resolvePublicCdnCacheControl(req, url) {
  if (req.method !== "GET" && req.method !== "HEAD") return null;
  if (req.headers["cookie"] || req.headers["authorization"]) return null;
  if (
    isVerifiedNextClientNav(req) ||
    req.headers["rsc"] ||
    req.headers["next-router-prefetch"] ||
    req.headers["next-router-state-tree"]
  ) {
    return null;
  }
  if (url.searchParams.has("_rsc") || url.searchParams.has("q")) return null;

  const p = url.pathname;
  if (p.endsWith("/edit") || p.endsWith("/new")) return null;

  if (STATIC_CACHEABLE_PATHS.has(p)) {
    return STATIC_PAGE_CDN_CACHE_CONTROL;
  }
  if (
    CATALOG_CACHEABLE_EXACT_PATHS.has(p) ||
    CATALOG_CACHEABLE_PREFIX_PATHS.some((prefix) => p.startsWith(prefix))
  ) {
    return CATALOG_CDN_CACHE_CONTROL;
  }
  return null;
}

function mergeVaryAcceptLanguage(existing) {
  const raw = Array.isArray(existing)
    ? existing.join(", ")
    : String(existing || "");
  const parts = raw
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
  if (!parts.some((v) => v.toLowerCase() === "accept-language")) {
    parts.push("Accept-Language");
  }
  return parts.join(", ");
}

function attachResponseHeaderPolicy(res, cdnCacheControl, addNoIndex) {
  if (!cdnCacheControl && !addNoIndex) return;
  let applied = false;

  const applyHeaders = (statusCode, passedHeaders) => {
    if (applied) return;
    applied = true;

    if (addNoIndex && !res.headersSent) {
      if (Array.isArray(passedHeaders)) {
        passedHeaders.push("X-Robots-Tag", "noindex, nofollow");
      } else if (passedHeaders && typeof passedHeaders === "object") {
        passedHeaders["X-Robots-Tag"] = "noindex, nofollow";
      } else {
        res.setHeader("X-Robots-Tag", "noindex, nofollow");
      }
    }

    if (!cdnCacheControl || statusCode !== 200) return;
    if (res.getHeader("set-cookie")) return;

    if (Array.isArray(passedHeaders)) {
      let varyVal = res.getHeader("vary");
      for (let i = 0; i < passedHeaders.length; i += 2) {
        const lower = String(passedHeaders[i] || "").toLowerCase();
        const val = String(passedHeaders[i + 1] || "");
        if (lower === "set-cookie") return;
        if (lower === "content-type" && val.includes("text/x-component")) return;
      }
      for (let i = passedHeaders.length - 2; i >= 0; i -= 2) {
        const lower = String(passedHeaders[i] || "").toLowerCase();
        if (lower === "cache-control") {
          passedHeaders.splice(i, 2);
        } else if (lower === "vary") {
          varyVal = passedHeaders[i + 1];
          passedHeaders.splice(i, 2);
        }
      }
      res.removeHeader("cache-control");
      res.removeHeader("vary");
      passedHeaders.push("Cache-Control", cdnCacheControl);
      passedHeaders.push("Vary", mergeVaryAcceptLanguage(varyVal));
      return;
    }

    if (passedHeaders && typeof passedHeaders === "object") {
      for (const k of Object.keys(passedHeaders)) {
        const lower = k.toLowerCase();
        if (lower === "set-cookie") return;
        if (
          lower === "content-type" &&
          String(passedHeaders[k]).includes("text/x-component")
        ) {
          return;
        }
      }
      let varyVal = res.getHeader("vary");
      for (const k of Object.keys(passedHeaders)) {
        const lower = k.toLowerCase();
        if (lower === "cache-control") {
          delete passedHeaders[k];
        } else if (lower === "vary") {
          varyVal = passedHeaders[k];
          delete passedHeaders[k];
        }
      }
      res.removeHeader("cache-control");
      res.removeHeader("vary");
      passedHeaders["Cache-Control"] = cdnCacheControl;
      passedHeaders["Vary"] = mergeVaryAcceptLanguage(varyVal);
      return;
    }

    const ct = String(res.getHeader("content-type") || "");
    if (ct.includes("text/x-component")) return;

    res.setHeader("Cache-Control", cdnCacheControl);
    res.setHeader("Vary", mergeVaryAcceptLanguage(res.getHeader("vary")));
  };

  const origWriteHead = res.writeHead;
  res.writeHead = function patchedWriteHead(statusCode, statusMessage, headers) {
    if (typeof statusMessage === "object" && statusMessage !== null) {
      applyHeaders(statusCode, statusMessage);
      return origWriteHead.call(this, statusCode, statusMessage);
    }
    applyHeaders(statusCode, headers);
    return origWriteHead.apply(this, arguments);
  };

  if (typeof res.flushHeaders === "function") {
    const origFlushHeaders = res.flushHeaders;
    res.flushHeaders = function patchedFlushHeaders() {
      applyHeaders(this.statusCode, null);
      return origFlushHeaders.apply(this, arguments);
    };
  }
}

// URL-intrinsic permanent block (safe to cache in CDN)
function sendPermanentGone(res) {
  res
    .status(410)
    .set({
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "public, max-age=3600, s-maxage=86400",
      "X-Robots-Tag": "noindex, nofollow",
    })
    .send("Gone");
}

// Requester-specific block (UA/header/bot check) — NEVER cached in CDN to prevent cache poisoning
function sendBlockedPrivate(res) {
  res
    .status(410)
    .set({
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "private, no-store, no-cache, max-age=0",
      "X-Robots-Tag": "noindex, nofollow",
    })
    .send("Gone");
}

// IP rate-limit response — NEVER cached in CDN
function sendRateLimited(res) {
  res
    .status(429)
    .set({
      "Content-Type": "text/plain; charset=utf-8",
      "Retry-After": "60",
      "Cache-Control": "private, no-store, no-cache, max-age=0",
      "X-Robots-Tag": "noindex, nofollow",
    })
    .send("Too Many Requests");
}

function getNextRequestHandler() {
  if (cachedNextHandler) {
    return Promise.resolve(cachedNextHandler);
  }
  if (!cachedNextInitPromise) {
    cachedNextInitPromise = (async () => {
      const nextDir = path.join(__dirname, "next-bundle");
      const confPath = path.join(nextDir, "next-config.json");
      let conf = {};
      if (fs.existsSync(confPath)) {
        conf = JSON.parse(fs.readFileSync(confPath, "utf8"));
      }
      process.env.NODE_ENV = "production";
      process.env.__NEXT_PRIVATE_STANDALONE_CONFIG = JSON.stringify(conf);
      try {
        process.chdir(nextDir);
      } catch {
        // Fallback path resolution in server.ts handles chdir restrictions
      }
      const next = require("next");
      const app = next({
        dev: false,
        dir: nextDir,
        conf,
        minimalMode: true,
      });
      await app.prepare();
      cachedNextHandler = app.getRequestHandler();
      return cachedNextHandler;
    })().catch((err) => {
      cachedNextInitPromise = null;
      throw err;
    });
  }
  return cachedNextInitPromise;
}

exports.nextApp = onRequest(
  {
    region: "us-central1",
    memory: "1GiB",
    cpu: 1,
    timeoutSeconds: 60,
    concurrency: 80,
    // Cost safety net: hard cap so a crawler flood can never scale without limit.
    maxInstances: 10,
  },
  async (req, res) => {
    const url = parseUrlSafe(req);
    const pathname = url ? url.pathname : "/";
    const ua = String(req.headers["user-agent"] || "").trim();
    const uaLower = ua.toLowerCase();

    // 1. Always cut vulnerability/CMS probe paths first (zero Next.js init)
    if (isProbePath(pathname)) {
      sendPermanentGone(res);
      return;
    }

    // 2. Canonical host enforcement (web.app, firebaseapp.com, www, direct *.a.run.app)
    const host = getRequestHost(req);
    if (host && host !== "codexstories.com" && host !== "localhost" && host !== "127.0.0.1") {
      if (REDIRECT_HOSTS.has(host)) {
        res
          .status(301)
          .set({
            Location: `${CANONICAL_ORIGIN}${req.url || "/"}`,
            "Cache-Control": "public, max-age=3600, s-maxage=86400",
          })
          .send("Moved Permanently");
        return;
      }
      if (host.endsWith(".a.run.app") || host.endsWith(".cloudfunctions.net")) {
        if (
          isBlockedUserAgent(ua, uaLower) ||
          (url && isPermanentFacetTrap(req, url)) ||
          (url && isReadRoutePath(pathname) && (isSuspiciousFakeBrowser(req, url, uaLower) || isAllowedSearchBot(uaLower) || isAdSenseBot(uaLower)))
        ) {
          sendBlockedPrivate(res);
          return;
        }
        res
          .status(301)
          .set({
            Location: `${CANONICAL_ORIGIN}${req.url || "/"}`,
            "Cache-Control": "private, no-store, max-age=0",
          })
          .send("Moved Permanently");
        return;
      }
    }

    // 3. System / static bypass paths (AdSense ads.txt, robots.txt, sitemap.xml, well-known, _next/static)
    const isBypassPath = isSystemBypassPath(pathname);

    if (!isBypassPath) {
      // 4. Block known AI/SEO/CLI/headless scrapers & empty/short UAs (never cached in CDN!)
      if (isBlockedUserAgent(ua, uaLower)) {
        sendBlockedPrivate(res);
        return;
      }

      // 5. Block fake Chrome/CriOS scrapers & spoofed `_rsc` requests across ALL SSR routes
      if (url && isSuspiciousFakeBrowser(req, url, uaLower)) {
        sendBlockedPrivate(res);
        return;
      }

      // 6. Block permanent multi-facet crawl traps (3+ facets on /explore, 3 params on /discussions)
      if (url && isPermanentFacetTrap(req, url)) {
        sendPermanentGone(res);
        return;
      }

      // 7. Block search crawlers from wasting crawl budget on noindex/multi-facet parameter pages
      if (url && isSearchBotDisallowedParamRoute(url, uaLower)) {
        sendBlockedPrivate(res);
        return;
      }

      // 8. Multi-tier per-IP rate limiting (returns 429 private/no-store — zero CDN cache poisoning)
      const now = Date.now();
      const ip = getClientIp(req);
      if (isAdSenseBot(uaLower) || isAllowedSearchBot(uaLower)) {
        if (isRateLimited(rateBuckets.bot, ip, 90, now)) {
          sendRateLimited(res);
          return;
        }
      } else {
        const isParamFacetRoute =
          url &&
          url.search.length > 1 &&
          (pathname === "/explore" || pathname === "/discussions");
        if (isParamFacetRoute && isRateLimited(rateBuckets.facet, ip, 12, now)) {
          sendRateLimited(res);
          return;
        }

        if (isReadRoutePath(pathname) && isRateLimited(rateBuckets.read, ip, 15, now)) {
          sendRateLimited(res);
          return;
        }

        const isContentRoute =
          pathname.startsWith("/story/") ||
          pathname.startsWith("/user/") ||
          pathname.startsWith("/discussion/") ||
          pathname.startsWith("/clubs/") ||
          pathname.startsWith("/playlist/") ||
          pathname === "/feed.xml" ||
          pathname.startsWith("/api/");
        if (isContentRoute && isRateLimited(rateBuckets.content, ip, 45, now)) {
          sendRateLimited(res);
          return;
        }

        if (isRateLimited(rateBuckets.global, ip, 90, now)) {
          sendRateLimited(res);
          return;
        }
      }
    }

    // 9. Propagate `?hl=<lang>` to `x-codex-hl` (Next 16 proxy.ts does not execute in minimalMode)
    if (url) {
      const hl = (url.searchParams.get("hl") || "").trim().toLowerCase();
      if (hl && SUPPORTED_HL_RE.test(hl)) {
        req.headers["x-codex-hl"] = hl;
      }
    }

    // 10. Attach Firebase Hosting CDN Cache-Control + X-Robots-Tag policy on public anonymous SSR HTML
    if (url && !isBypassPath) {
      const cdnCacheControl = resolvePublicCdnCacheControl(req, url);
      const addNoIndex = shouldSendNoIndexHeader(url);
      attachResponseHeaderPolicy(res, cdnCacheControl, addNoIndex);
    }

    try {
      const handler = await getNextRequestHandler();
      await handler(req, res);
    } catch (err) {
      console.error("nextApp SSR error:", err);
      if (!res.headersSent) {
        res.status(500).send("Internal Server Error");
      }
    }
  }
);
