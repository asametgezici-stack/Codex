import type { Metadata, Viewport } from "next";
import {
  Cormorant_Garamond,
  Inter,
  JetBrains_Mono,
  Literata,
  Lora,
  Merriweather,
  Montserrat,
  Outfit,
  Playfair_Display,
  Space_Grotesk,
} from "next/font/google";
import "./globals.css";
import { ThemeProvider } from "@/components/ThemeProvider";
import { LocaleProvider } from "@/components/LocaleProvider";
import { AuthProvider } from "@/components/AuthProvider";
import { AuthGateGuard } from "@/components/AuthGateGuard";
import { Navbar } from "@/components/Navbar";
import { SidebarNav } from "@/components/SidebarNav";
import { SplitKineticBottomNav } from "@/components/SplitKineticBottomNav";
import { PlatformChrome } from "@/components/PlatformChrome";
import { AdSenseScriptGate } from "@/components/AdSenseSlot";
import { GoogleAnalyticsTracker } from "@/components/GoogleAnalyticsTracker";
import { ServiceWorkerCleanup } from "@/components/ServiceWorkerCleanup";
import { Footer } from "@/components/Footer";
import { SITE_URL } from "@/lib/firebase-config";
import { RTL_LOCALES } from "@/lib/i18n/languages";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import {
  buildHreflangAlternates,
  buildOpenGraph,
  buildTwitterCard,
  buildWebsiteAndOrgJsonLd,
  safeJsonLd,
} from "@/lib/seo";

const spaceGrotesk = Space_Grotesk({
  variable: "--font-space-grotesk",
  subsets: ["latin", "latin-ext"],
  weight: ["500", "600", "700"],
});

const outfit = Outfit({
  variable: "--font-outfit",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "500", "600", "700"],
});

const interFont = Inter({
  variable: "--font-inter",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "500", "600", "700"],
});

const jetbrainsMono = JetBrains_Mono({
  variable: "--font-jetbrains-mono",
  subsets: ["latin", "latin-ext"],
  weight: ["500", "600", "700"],
});

const literata = Literata({
  variable: "--font-literata",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "500", "600"],
});

const merriweather = Merriweather({
  variable: "--font-merriweather",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "700"],
});

const playfairDisplay = Playfair_Display({
  variable: "--font-playfair",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "600", "700"],
});

const cormorantGaramond = Cormorant_Garamond({
  variable: "--font-cormorant",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "600", "700"],
});

const loraFont = Lora({
  variable: "--font-lora",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "600"],
});

const montserratFont = Montserrat({
  variable: "--font-montserrat",
  subsets: ["latin", "latin-ext"],
  weight: ["400", "500", "600"],
});

export const viewport: Viewport = {
  themeColor: [
    { media: "(prefers-color-scheme: light)", color: "#FAF7F2" },
    { media: "(prefers-color-scheme: dark)", color: "#0E1017" },
  ],
  colorScheme: "light dark",
  width: "device-width",
  initialScale: 1,
};

export async function generateMetadata(): Promise<Metadata> {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const siteTitle = t(
    "webSiteTitle",
    "Codex — Stories, Novels & Writing Community"
  ).trim();
  const siteDescription = t(
    "webSiteDescription",
    "Codex: Discover thousands of stories, novels, chapters and literary discussions, write your own stories and connect with readers."
  ).trim();

  const googleVerification =
    process.env.NEXT_PUBLIC_GOOGLE_SITE_VERIFICATION?.trim() || undefined;
  const bingVerification =
    process.env.NEXT_PUBLIC_BING_VERIFICATION?.trim() || undefined;
  const yandexVerification =
    process.env.NEXT_PUBLIC_YANDEX_VERIFICATION?.trim() || undefined;
  const appleAppId =
    process.env.NEXT_PUBLIC_APPLE_APP_ID?.trim() || undefined;

  const otherMeta: Record<string, string> = {
    "google-adsense-account": "ca-pub-4348464336484193",
  };
  if (bingVerification) {
    otherMeta["msvalidate.01"] = bingVerification;
  }
  if (appleAppId) {
    otherMeta["apple-itunes-app"] = `app-id=${appleAppId}`;
  }

  return {
    metadataBase: new URL(SITE_URL),
    applicationName: "Codex",
    authors: [{ name: "Biyomedit Studio", url: SITE_URL }],
    creator: "Biyomedit Studio",
    publisher: "Codex",
    category: "books",
    keywords: [
      "Codex",
      "Codex Stories",
      "hikaye okuma",
      "roman okuma",
      "hikaye yazma",
      "sesli hikaye",
      "interaktif hikaye",
      "online novels",
      "read stories",
      "write stories",
      "interactive fiction",
      "audio stories",
    ],
    title: {
      default: siteTitle,
      template: "%s | Codex",
    },
    description: siteDescription,
    alternates: {
      ...buildHreflangAlternates("/", true),
      types: {
        "application/rss+xml": `${SITE_URL}/feed.xml`,
      },
    },
    icons: {
      icon: [
        { url: "/favicon.ico", sizes: "any" },
        { url: "/favicon.png", type: "image/png", sizes: "64x64" },
        { url: "/icon-192.png", type: "image/png", sizes: "192x192" },
      ],
      apple: [
        { url: "/apple-touch-icon.png", sizes: "180x180", type: "image/png" },
      ],
      other: [
        {
          rel: "mask-icon",
          url: "/safari-pinned-tab.svg",
          color: "#FF4F17",
        },
      ],
    },
    appleWebApp: {
      capable: true,
      title: "Codex",
      statusBarStyle: "black-translucent",
    },
    formatDetection: {
      telephone: false,
      email: false,
      address: false,
    },
    openGraph: buildOpenGraph({
      title: siteTitle,
      description: siteDescription,
      url: SITE_URL,
      type: "website",
      locale,
    }),
    twitter: buildTwitterCard({
      title: siteTitle,
      description: siteDescription,
    }),
    verification: {
      ...(googleVerification ? { google: googleVerification } : {}),
      ...(yandexVerification ? { yandex: yandexVerification } : {}),
      ...(bingVerification ? { other: { "msvalidate.01": bingVerification } } : {}),
    },
    other: otherMeta,
  };
}

const themeInitScript = `
(function() {
  try {
    var saved = localStorage.getItem('codex_theme');
    var theme = saved === 'dark' || saved === 'light'
      ? saved
      : (window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');
    document.documentElement.setAttribute('data-theme', theme);
  } catch (e) {}
})();
`;

export default async function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const { locale, dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);
  const isRtl = RTL_LOCALES.has(locale);
  const siteDescription = t(
    "webSiteDescription",
    "Codex: Discover thousands of stories, novels, chapters and literary discussions, write your own stories and connect with readers."
  ).trim();
  const globalJsonLd = buildWebsiteAndOrgJsonLd(siteDescription);

  return (
    <html
      lang={locale}
      dir={isRtl ? "rtl" : "ltr"}
      data-scroll-behavior="smooth"
      suppressHydrationWarning
      className={`${spaceGrotesk.variable} ${outfit.variable} ${interFont.variable} ${jetbrainsMono.variable} ${literata.variable} ${merriweather.variable} ${playfairDisplay.variable} ${cormorantGaramond.variable} ${loraFont.variable} ${montserratFont.variable}`}
    >
      <head suppressHydrationWarning>
        <link
          rel="search"
          type="application/opensearchdescription+xml"
          title="Codex"
          href="/opensearch.xml"
        />
        <link
          rel="alternate"
          type="application/rss+xml"
          title="Codex — Latest Stories"
          href="/feed.xml"
        />
        <script
          id="codex-adsense-script"
          async
          src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-4348464336484193"
          crossOrigin="anonymous"
        />
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{ __html: safeJsonLd(globalJsonLd) }}
        />
      </head>
      <body className="min-h-screen flex flex-col bg-canvas text-ink-primary antialiased selection:bg-[var(--signal-coral)] selection:text-white">
        <script
          id="codex-theme-init"
          dangerouslySetInnerHTML={{ __html: themeInitScript }}
        />
        <ServiceWorkerCleanup />
        <ThemeProvider>
          <LocaleProvider initialLocale={locale} initialDict={dict}>
            <AuthProvider>
              <PlatformChrome>
                <AdSenseScriptGate />
                <GoogleAnalyticsTracker />
                <AuthGateGuard />
                <Navbar />
                <div className="flex flex-1 w-full">
                  <SidebarNav />
                  <main className="flex-1 min-w-0 w-full">{children}</main>
                </div>
                <Footer />
                <SplitKineticBottomNav />
              </PlatformChrome>
            </AuthProvider>
          </LocaleProvider>
        </ThemeProvider>
      </body>
    </html>
  );
}
