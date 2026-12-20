import fs from "node:fs";
import path from "node:path";

const rootDir = path.resolve(import.meta.dirname, "..", "..");
const l10nDir = path.join(rootDir, "lib", "l10n");
const outDir = path.join(rootDir, "website", "public", "locales");
const libOutDir = path.join(rootDir, "website", "src", "lib", "i18n");

fs.mkdirSync(outDir, { recursive: true });
fs.mkdirSync(libOutDir, { recursive: true });

if (!fs.existsSync(l10nDir)) {
  console.log(`Skipped l10n sync: ${l10nDir} not found (using checked-in locale JSONs).`);
  process.exit(0);
}

// Extra web-specific UI keys merged cleanly if absent from mobile .arb
const WEB_EXTRA_DEFAULTS = {
  tr: {
    webTagline: "Edebiyatın Yeni Nesil Okuma ve Yazarlık Platformu",
    webLoginApple: "Apple ile Giriş Yap",
    webLoginGoogle: "Google ile Giriş Yap",
    webBrowserLanguageAuto: "Tarayıcı Dili (Otomatik)",
    webSelectLanguage: "Dil Seçimi",
    webNotifications: "Bildirimler",
    webLeaderboard: "Liderlik Tablosu",
    webCodys: "Cody's",
    webMessages: "Mesajlar & Kitap Kulüpleri",
    webStudio: "Yazarlık Stüdyosu",
    webAdmin: "Yönetici Paneli",
    webBookClubs: "Kitap Kulüpleri",
    webChallenges: "Okuma Hedefleri",
    webWallet: "Cüzdan & Coin",
    webDiscoverSwipe: "Keşif Akışı",
    webWrapped: "Codex Özeti",
    webSettings: "Ayarlar",
    webAbout: "Hakkında",
    webRules: "Topluluk Kuralları",
    webPrivacy: "Gizlilik Politikası",
    webTerms: "Kullanım Koşulları",
    webContact: "İletişim",
  },
  en: {
    webTagline: "Next-Gen Story Reading & Writing Platform",
    webLoginApple: "Sign in with Apple",
    webLoginGoogle: "Sign in with Google",
    webBrowserLanguageAuto: "Browser Language (Auto)",
    webSelectLanguage: "Language",
    webNotifications: "Notifications",
    webLeaderboard: "Leaderboard",
    webCodys: "Cody's",
    webMessages: "Messages & Book Clubs",
    webStudio: "Writer Studio",
    webAdmin: "Admin Panel",
    webBookClubs: "Book Clubs",
    webChallenges: "Reading Challenges",
    webWallet: "Wallet & Coins",
    webDiscoverSwipe: "Discover Feed",
    webWrapped: "Codex Wrapped",
    webSettings: "Settings",
    webAbout: "About",
    webRules: "Community Rules",
    webPrivacy: "Privacy Policy",
    webTerms: "Terms of Use",
    webContact: "Contact",
  },
};

const files = fs
  .readdirSync(l10nDir)
  .filter((f) => f.startsWith("app_") && f.endsWith(".arb"))
  .sort();

const availableCodes = [];

for (const file of files) {
  const code = file.replace(/^app_/, "").replace(/\.arb$/, "");
  const raw = JSON.parse(fs.readFileSync(path.join(l10nDir, file), "utf8"));
  const clean = {};
  for (const [k, v] of Object.entries(raw)) {
    if (k.startsWith("@")) continue;
    if (typeof v === "string") {
      clean[k] = v;
    }
  }

  const extras = WEB_EXTRA_DEFAULTS[code] || WEB_EXTRA_DEFAULTS.en;
  for (const [ek, ev] of Object.entries(extras)) {
    if (!(ek in clean)) clean[ek] = ev;
  }

  fs.writeFileSync(
    path.join(outDir, `${code}.json`),
    JSON.stringify(clean),
    "utf8"
  );
  availableCodes.push(code);
}

// Write lightweight fallback bundles for SSR fast-path (tr & en in memory, others read from public/locales on server or fetched on client)
for (const core of ["tr", "en"]) {
  const json = fs.readFileSync(path.join(outDir, `${core}.json`), "utf8");
  fs.writeFileSync(
    path.join(libOutDir, `fallback-${core}.json`),
    json,
    "utf8"
  );
}

console.log(`Synced ${availableCodes.length} ARB locales to ${outDir}`);
