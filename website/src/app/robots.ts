import type { MetadataRoute } from "next";
import { SITE_URL } from "@/lib/firebase-config";

const ADSENSE_BOTS = [
  "Mediapartners-Google",
  "AdsBot-Google",
  "AdsBot-Google-Mobile",
];

const BLOCKED_SEO_AND_AI_BOTS = [
  "AhrefsBot",
  "SemrushBot",
  "MJ12bot",
  "DotBot",
  "BLEXBot",
  "DataForSeoBot",
  "PetalBot",
  "Bytespider",
  "TikTokSpider",
  "GPTBot",
  "ChatGPT-User",
  "OAI-SearchBot",
  "ClaudeBot",
  "Claude-Web",
  "Claude-SearchBot",
  "PerplexityBot",
  "Perplexity-User",
  "Google-Extended",
  "Applebot-Extended",
  "CCBot",
  "Amazonbot",
  "meta-externalagent",
  "meta-externalfetcher",
  "meta-webindexer",
  "FacebookBot",
  "Diffbot",
  "omgili",
  "omgilibot",
  "KeenableBot",
  "AI2Bot",
  "YouBot",
  "Timpibot",
  "DuckAssistBot",
  "MistralAI-User",
  "cohere-ai",
  "cohere-training-data-crawler",
  "Webzio-Extended",
  "FriendlyCrawler",
  "img2dataset",
  "PanguBot",
  "Baiduspider",
  "Sogou",
  "Yeti",
  "SeznamBot",
  "Scrapy",
  "IbouBot",
];

const DISALLOWED_PRIVATE_PATHS = [
  "/read",
  "/read/",
  "/admin",
  "/admin/",
  "/studio",
  "/studio/",
  "/library",
  "/library/",
  "/login",
  "/register",
  "/complete-profile",
  "/verify-email",
  "/settings",
  "/settings/",
  "/messages",
  "/messages/",
  "/notifications",
  "/wallet",
  "/wrapped",
  "/quote-studio",
  "/store",
  "/api/",
  "/explore?",
  "/explore?category=*&",
  "/explore?tag=*&",
  "/explore?*&",
  "/explore?*q=",
  "/explore?*mood=",
  "/explore?*collection=",
  "/explore?*format=",
  "/explore?*status=",
  "/explore?*sort=",
  "/explore?*mode=",
  "/discussions?*q=",
  "/discussions?*sort=",
];

const ALLOWED_PUBLIC_PATHS = [
  "/",
  "/explore",
  "/explore?category=",
  "/explore?tag=",
  "/story/",
  "/user/",
  "/discussions",
  "/discussion/",
  "/codys",
  "/clubs",
  "/clubs/",
  "/leaderboard",
  "/challenges",
  "/playlist/",
  "/about",
  "/help",
  "/contact",
  "/rules",
  "/privacy",
  "/terms",
  "/feed.xml",
  "/opensearch.xml",
];

// Synchronized with functions-web/index.js: AdSense + major search engines allowed on clean public URLs;
// AI/SEO scrapers blocked completely; private/facet-trap URLs disallowed.
const TEMPORARY_BLOCK_ALL_NON_ADSENSE = false;

export default function robots(): MetadataRoute.Robots {
  if (TEMPORARY_BLOCK_ALL_NON_ADSENSE) {
    return {
      rules: [
        {
          userAgent: ADSENSE_BOTS,
          allow: "/",
        },
        {
          userAgent: "*",
          disallow: "/",
        },
      ],
      sitemap: `${SITE_URL}/sitemap.xml`,
      host: SITE_URL,
    };
  }

  return {
    rules: [
      {
        userAgent: ADSENSE_BOTS,
        allow: "/",
        disallow: [
          "/read",
          "/read/",
          "/admin",
          "/admin/",
          "/studio",
          "/studio/",
          "/settings",
          "/settings/",
          "/messages",
          "/messages/",
          "/wallet",
          "/library",
          "/library/",
          "/api/",
        ],
      },
      {
        userAgent: BLOCKED_SEO_AND_AI_BOTS,
        disallow: "/",
      },
      {
        userAgent: [
          "Googlebot",
          "Bingbot",
          "Slurp",
          "DuckDuckBot",
          "Applebot",
          "Yandex",
          "*",
        ],
        allow: ALLOWED_PUBLIC_PATHS,
        disallow: DISALLOWED_PRIVATE_PATHS,
      },
    ],
    sitemap: `${SITE_URL}/sitemap.xml`,
    host: SITE_URL,
  };
}