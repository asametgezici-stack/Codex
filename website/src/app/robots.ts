import type { MetadataRoute } from "next";
import { SITE_URL } from "@/lib/firebase-config";

const DISALLOWED_PRIVATE_PATHS = [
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
  "/explore?*q=",
  "/discussions?*q=",
];

const ALLOWED_PUBLIC_PATHS = [
  "/",
  "/explore",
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

/**
 * RFC 9309 compliant robots.txt rules for Google, Bing, Yahoo (Slurp),
 * DuckDuckGo, Apple (Safari/Spotlight), Yandex, and all standard crawlers.
 */
export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: "Mediapartners-Google",
        allow: "/",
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
