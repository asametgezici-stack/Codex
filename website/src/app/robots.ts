import type { MetadataRoute } from "next";
import { SITE_URL } from "@/lib/firebase-config";

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: "Mediapartners-Google",
        allow: "/",
      },
      {
        userAgent: "Googlebot",
        allow: "/",
      },
      {
        userAgent: "*",
        allow: ["/", "/explore", "/story/", "/read/", "/user/", "/discussions", "/discussion/"],
        disallow: ["/library", "/login", "/register", "/studio", "/admin", "/settings", "/messages", "/notifications"],
      },
    ],
    sitemap: `${SITE_URL}/sitemap.xml`,
  };
}
