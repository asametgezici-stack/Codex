import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";
import { SUPPORTED_LANGUAGE_CODES } from "@/lib/i18n/languages";

const SUPPORTED_SET = new Set<string>(SUPPORTED_LANGUAGE_CODES);

/**
 * Propagates `?hl=<lang>` URL parameter as `x-codex-hl` header so search engine
 * crawlers (Googlebot, Bingbot, DuckDuckBot, Applebot, Yandex, Yahoo Slurp)
 * receive authentic SSR HTML for every hreflang alternate without cookies.
 */
export function proxy(request: NextRequest) {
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
