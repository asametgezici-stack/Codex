import type { NextConfig } from "next";
import fs from "node:fs";
import path from "node:path";

function resolveAppVersion(): {
  version: string;
  build: string;
  full: string;
} {
  // Single source of truth: root pubspec.yaml (`version: X.Y.Z+BUILD`)
  try {
    const pubspecPath = path.resolve(__dirname, "..", "pubspec.yaml");
    if (fs.existsSync(pubspecPath)) {
      const content = fs.readFileSync(pubspecPath, "utf8");
      const match = content.match(/^version:\s*([^\s+#]+)(?:\+(\d+))?/m);
      if (match && match[1]) {
        const version = match[1].trim();
        const build = (match[2] || "").trim();
        return {
          version,
          build,
          full: build ? `${version}+${build}` : version,
        };
      }
    }
  } catch {
    // Fallback to local package.json below
  }

  try {
    const pkgPath = path.resolve(__dirname, "package.json");
    const pkg = JSON.parse(fs.readFileSync(pkgPath, "utf8")) as {
      version?: string;
    };
    const version = String(pkg.version || "1.0.0").trim();
    return { version, build: "", full: version };
  } catch {
    return { version: "1.0.0", build: "", full: "1.0.0" };
  }
}

const appVer = resolveAppVersion();

const nextConfig: NextConfig = {
  output: "standalone",
  env: {
    NEXT_PUBLIC_APP_VERSION: appVer.version,
    NEXT_PUBLIC_APP_BUILD: appVer.build,
    NEXT_PUBLIC_APP_FULL_VERSION: appVer.full,
  },
  images: {
    unoptimized: true,
    remotePatterns: [
      { protocol: "https", hostname: "firebasestorage.googleapis.com" },
      { protocol: "https", hostname: "codex-dd290.firebasestorage.app" },
      { protocol: "https", hostname: "storage.googleapis.com" },
      { protocol: "https", hostname: "lh3.googleusercontent.com" },
    ],
  },
  async redirects() {
    return [
      {
        source: "/listen/:storyId/:chapterId",
        destination: "/read/:storyId/:chapterId",
        permanent: true,
      },
      {
        source: "/listen/:storyId/:chapterId/:narrationId",
        destination: "/read/:storyId/:chapterId?narration=:narrationId",
        permanent: true,
      },
    ];
  },
  async headers() {
    return [
      {
        source: "/(.*)",
        headers: [
          { key: "X-Content-Type-Options", value: "nosniff" },
          { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" },
        ],
      },
      {
        source: "/sitemap.xml",
        headers: [
          {
            key: "Cache-Control",
            value: "public, s-maxage=1800, stale-while-revalidate=3600",
          },
        ],
      },
      {
        source: "/feed.xml",
        headers: [
          {
            key: "Cache-Control",
            value: "public, s-maxage=900, stale-while-revalidate=1800",
          },
        ],
      },
      {
        source: "/.well-known/apple-app-site-association",
        headers: [
          { key: "Content-Type", value: "application/json; charset=utf-8" },
          { key: "Cache-Control", value: "public, max-age=3600" },
        ],
      },
      {
        source: "/.well-known/assetlinks.json",
        headers: [
          { key: "Content-Type", value: "application/json; charset=utf-8" },
          { key: "Cache-Control", value: "public, max-age=3600" },
        ],
      },
    ];
  },
  turbopack: {
    root: path.resolve(__dirname),
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
