import type { Metadata } from "next";
import { Space_Grotesk, Outfit, JetBrains_Mono, Literata } from "next/font/google";
import "./globals.css";
import { ThemeProvider } from "@/components/ThemeProvider";
import { LocaleProvider } from "@/components/LocaleProvider";
import { AuthProvider } from "@/components/AuthProvider";
import { AuthGateGuard } from "@/components/AuthGateGuard";
import { Navbar } from "@/components/Navbar";
import { SidebarNav } from "@/components/SidebarNav";
import { ServiceWorkerCleanup } from "@/components/ServiceWorkerCleanup";
import { Footer } from "@/components/Footer";
import { SITE_URL } from "@/lib/firebase-config";
import { RTL_LOCALES } from "@/lib/i18n/languages";
import { getRequestLocaleAndDict } from "@/lib/i18n/server";

const spaceGrotesk = Space_Grotesk({
  variable: "--font-space-grotesk",
  subsets: ["latin"],
  weight: ["500", "600", "700"],
});

const outfit = Outfit({
  variable: "--font-outfit",
  subsets: ["latin"],
  weight: ["400", "500", "600", "700"],
});

const jetbrainsMono = JetBrains_Mono({
  variable: "--font-jetbrains-mono",
  subsets: ["latin"],
  weight: ["500", "600", "700"],
});

const literata = Literata({
  variable: "--font-literata",
  subsets: ["latin"],
  weight: ["400", "500", "600"],
});

export const metadata: Metadata = {
  metadataBase: new URL(SITE_URL),
  title: {
    default: "Codex — Hikaye, Roman ve Yazarlık Platformu",
    template: "%s | Codex",
  },
  description:
    "Codex: Binlerce hikaye, roman, bölüm ve edebiyat tartışmasını keşfet, kendi hikayeni yaz ve okurlarla buluş.",
  icons: {
    icon: "/favicon.png",
    apple: "/favicon.png",
  },
  openGraph: {
    type: "website",
    siteName: "Codex",
    url: SITE_URL,
    images: [{ url: "/logo.png", width: 512, height: 512, alt: "Codex" }],
  },
  twitter: {
    card: "summary_large_image",
  },
};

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
  const isRtl = RTL_LOCALES.has(locale);

  return (
    <html
      lang={locale}
      dir={isRtl ? "rtl" : "ltr"}
      data-scroll-behavior="smooth"
      suppressHydrationWarning
      className={`${spaceGrotesk.variable} ${outfit.variable} ${jetbrainsMono.variable} ${literata.variable}`}
    >
      <head suppressHydrationWarning>
        <meta
          name="google-adsense-account"
          content="ca-pub-4348464336484193"
        />
        <script
          async
          src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-4348464336484193"
          crossOrigin="anonymous"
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
              <AuthGateGuard />
              <Navbar />
              <div className="flex flex-1 w-full">
                <SidebarNav />
                <main className="flex-1 min-w-0 w-full">{children}</main>
              </div>
              <Footer />
            </AuthProvider>
          </LocaleProvider>
        </ThemeProvider>
      </body>
    </html>
  );
}
