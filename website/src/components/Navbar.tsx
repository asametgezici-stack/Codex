"use client";

import React, { useState } from "react";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import {
  Bell,
  BookMarked,
  Coins,
  Compass,
  Feather,
  Flame,
  Globe,
  Home,
  LogOut,
  Menu,
  MessageCircle,
  MessageSquareText,
  Moon,
  Search,
  Settings,
  Shield,
  Sun,
  Trophy,
  User as UserIcon,
  X,
} from "lucide-react";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { useFolioTheme } from "./ThemeProvider";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import {
  LANGUAGE_NAMES,
  SUPPORTED_LANGUAGE_CODES,
  SupportedLocale,
} from "@/lib/i18n/languages";

export function Navbar() {
  const pathname = usePathname();
  const router = useRouter();
  const { theme, toggleTheme } = useFolioTheme();
  const {
    user,
    profile,
    isAdmin,
    needsEmailVerification,
    needsProfileCompletion,
    signOutUser,
  } = useAuth();
  const { locale, setLocale, t } = useI18n();
  const [searchTerm, setSearchTerm] = useState("");
  const [mobileOpen, setMobileOpen] = useState(false);

  const mobileNavItems = [
    { href: "/", label: t("home", "Ana Sayfa"), icon: Home },
    { href: "/explore", label: t("explore", "Keşfet"), icon: Compass },
    { href: "/discussions", label: t("discussionTitle", "Tartışmalar"), icon: MessageSquareText },
    { href: "/studio", label: t("write", "Yaz"), icon: Feather },
    { href: "/codys", label: t("codyTitle", "Cody's"), icon: Flame },
    { href: "/library", label: t("library", "Kütüphane"), icon: BookMarked },
    { href: "/leaderboard", label: t("leaderboard", "Liderlik"), icon: Trophy },
  ];

  const topQuickLinks = [
    { href: "/codys", label: t("codyTitle", "Cody's"), icon: Flame },
    { href: "/library", label: t("library", "Kütüphane"), icon: BookMarked },
    { href: "/leaderboard", label: t("leaderboard", "Liderlik"), icon: Trophy },
  ];

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    const trimmed = searchTerm.trim();
    setMobileOpen(false);
    router.push(trimmed ? `/explore?q=${encodeURIComponent(trimmed)}` : "/explore");
  };

  const displayName =
    profile?.name || user?.displayName || user?.email?.split("@")[0] || "Okur";
  const avatarUrl =
    sanitizeCoverUrl(profile?.profilePic) ||
    sanitizeCoverUrl(user?.photoURL) ||
    "";
  const codexCoins = Number(profile?.codexCoins ?? 0) || 0;

  return (
    <header className="sticky top-0 z-50 w-full border-b border-border-subtle bg-canvas/90 backdrop-blur-md">
      <div className="flex h-[70px] w-full items-center justify-between gap-3 px-4 sm:px-6 lg:px-8">
        {/* Brand (top navigation items moved to left SidebarNav) */}
        <div className="flex items-center gap-3 shrink-0">
          <button
            type="button"
            onClick={() => setMobileOpen((prev) => !prev)}
            aria-label="Menu"
            className="flex lg:hidden h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-primary cursor-pointer"
          >
            {mobileOpen ? <X className="h-5 w-5" /> : <Menu className="h-5 w-5" />}
          </button>

          <Link href="/" className="flex items-center gap-2.5 shrink-0">
            <div className="h-9 w-9 overflow-hidden rounded-[10px] border border-border-subtle bg-card flex items-center justify-center">
              <SafeImg src="/logo.png" alt="Codex" loading="eager" className="h-7 w-7 object-contain" />
            </div>
            <div className="flex items-baseline gap-2">
              <span className="folio-display text-xl font-bold tracking-tight text-ink-primary">
                CODEX
              </span>
            </div>
          </Link>
        </div>

        {/* Centered Global Search */}
        <form
          onSubmit={handleSearch}
          action="/explore"
          method="GET"
          className="hidden md:flex flex-1 max-w-xs lg:max-w-sm items-center relative"
        >
          <Search className="pointer-events-none absolute left-3 h-4 w-4 text-ink-muted" />
          <input
            type="search"
            name="q"
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            placeholder={t("searchHint", "Hikaye, yazar veya etiket ara...")}
            className="h-9 w-full rounded-[11px] border border-border-subtle bg-card pl-9 pr-3 text-xs sm:text-sm text-ink-primary placeholder:text-ink-muted focus:border-coral focus:outline-none"
          />
        </form>

        {/* Cody's, Kütüphane, Liderlik, Dil Seçimi & Coin Mağazası */}
        <div className="flex items-center gap-1.5 sm:gap-2">
          <nav
            className="hidden lg:flex items-center gap-1"
            aria-label="Hızlı Erişim"
          >
            {topQuickLinks.map((item) => {
              const Icon = item.icon;
              const active =
                pathname === item.href || pathname.startsWith(`${item.href}/`);
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  className={`flex h-9 items-center gap-1.5 rounded-[11px] px-2.5 text-xs font-semibold transition-colors whitespace-nowrap ${
                    active
                      ? "bg-[var(--signal-coral)]/12 text-coral border border-coral/35"
                      : "border border-border-subtle bg-card text-ink-secondary hover:text-ink-primary hover:border-coral"
                  }`}
                >
                  <Icon className="h-3.5 w-3.5 shrink-0" />
                  <span>{item.label}</span>
                </Link>
              );
            })}
          </nav>

          {/* 60-Language Selector */}
          <div className="hidden sm:flex items-center relative">
            <Globe className="pointer-events-none absolute left-2.5 h-3.5 w-3.5 text-ink-muted" />
            <select
              aria-label={t("webSelectLanguage", "Language")}
              value={locale}
              onChange={(e) => {
                const v = e.target.value;
                setLocale(v === "auto" ? "auto" : (v as SupportedLocale));
              }}
              className="h-9 max-w-[132px] rounded-[11px] border border-border-subtle bg-card pl-8 pr-2 text-xs font-semibold text-ink-primary focus:border-coral focus:outline-none cursor-pointer"
            >
              <option value="auto">{t("webBrowserLanguageAuto", "Auto")}</option>
              {SUPPORTED_LANGUAGE_CODES.map((code) => (
                <option key={code} value={code}>
                  {LANGUAGE_NAMES[code]}
                </option>
              ))}
            </select>
          </div>

          {/* Codex Coin Balance / Store Button -> Opens Coin Store */}
          <Link
            href="/wallet?tab=store"
            title="Coin Mağazası"
            className="inline-flex h-9 items-center gap-1.5 rounded-[11px] border border-coral/35 bg-[var(--signal-coral)]/12 px-2.5 sm:px-3 text-xs font-bold text-coral hover:bg-[var(--signal-coral)]/20 transition-colors shrink-0"
          >
            <Coins className="h-3.5 w-3.5 shrink-0" />
            {user ? (
              <>
                <span className="folio-mono">{codexCoins.toLocaleString()}</span>
                <span className="hidden sm:inline text-[11px]">Coin</span>
              </>
            ) : (
              <span className="hidden sm:inline text-[11px]">Coin Mağazası</span>
            )}
          </Link>

          {/* Theme Toggle */}
          <button
            type="button"
            onClick={toggleTheme}
            title={theme === "dark" ? t("dayMode", "Gündüz") : t("nightMode", "Gece")}
            aria-label="Theme"
            className="flex h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-primary hover:border-coral transition-colors cursor-pointer shrink-0"
          >
            {theme === "dark" ? (
              <Sun className="h-4 w-4 text-coral" />
            ) : (
              <Moon className="h-4 w-4" />
            )}
          </button>

          {/* Quick Action Icons */}
          {user && (
            <div className="hidden md:flex items-center gap-1.5">
              <Link
                href="/messages"
                title={t("messages", "Mesajlar")}
                className="flex h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-secondary hover:text-coral hover:border-coral transition-colors"
              >
                <MessageCircle className="h-4 w-4" />
              </Link>
              <Link
                href="/notifications"
                title={t("notifications", "Bildirimler")}
                className="flex h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-secondary hover:text-coral hover:border-coral transition-colors"
              >
                <Bell className="h-4 w-4" />
              </Link>
              <Link
                href="/settings"
                title={t("settings", "Ayarlar")}
                className="flex h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-secondary hover:text-coral hover:border-coral transition-colors"
              >
                <Settings className="h-4 w-4" />
              </Link>
              {isAdmin && (
                <Link
                  href="/admin"
                  title={t("adminPanel", "Admin")}
                  className="flex h-9 px-2.5 items-center gap-1 rounded-[11px] border border-coral bg-[var(--signal-coral)]/12 text-coral text-xs font-bold"
                >
                  <Shield className="h-3.5 w-3.5" />
                  <span className="hidden 2xl:inline">Admin</span>
                </Link>
              )}
            </div>
          )}

          {/* Profile / Login & Register */}
          {user ? (
            <div className="hidden sm:flex items-center gap-1.5">
              {(needsEmailVerification || needsProfileCompletion) && (
                <Link
                  href={needsEmailVerification ? "/verify-email" : "/complete-profile"}
                  className="folio-badge folio-badge-coral !text-[10px] hover:opacity-90"
                >
                  {needsEmailVerification
                    ? "E-posta Doğrula"
                    : t("completeRegistration", "Profili Tamamla")}
                </Link>
              )}
              <Link
                href={`/user/${user.uid}`}
                className="flex items-center gap-2 rounded-[11px] border border-border-subtle bg-card px-2 py-1 hover:border-coral transition-colors"
              >
                <div className="h-7 w-7 overflow-hidden rounded-full border border-border-subtle bg-elevated flex items-center justify-center shrink-0">
                  <SafeImg
                    src={avatarUrl}
                    alt={displayName}
                    loading="eager"
                    className="h-full w-full object-cover"
                    fallback={<UserIcon className="h-4 w-4 text-ink-secondary" />}
                  />
                </div>
                <span className="max-w-[96px] truncate text-xs font-semibold text-ink-primary">
                  {displayName}
                </span>
              </Link>
              <button
                type="button"
                onClick={() => signOutUser()}
                title="Çıkış"
                className="flex h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-secondary hover:text-ink-primary hover:border-coral transition-colors cursor-pointer"
              >
                <LogOut className="h-4 w-4" />
              </button>
            </div>
          ) : (
            <div className="hidden sm:flex items-center gap-2">
              <Link
                href="/settings"
                title={t("settings", "Ayarlar")}
                className="flex h-9 w-9 items-center justify-center rounded-[11px] border border-border-subtle bg-card text-ink-secondary hover:text-coral transition-colors"
              >
                <Settings className="h-4 w-4" />
              </Link>
              <Link
                href={`/login?next=${encodeURIComponent(pathname || "/")}`}
                className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs"
              >
                {t("login", "Giriş Yap")}
              </Link>
              <Link
                href={`/register?next=${encodeURIComponent(pathname || "/")}`}
                className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
              >
                {t("signup", "Kayıt Ol")}
              </Link>
            </div>
          )}

          {/* Responsive Drawer Button hidden on desktop */}
        </div>
      </div>

      {/* Responsive Menu Panel (< lg) */}
      {mobileOpen && (
        <div className="border-t border-border-subtle bg-card px-4 py-4 lg:hidden space-y-4">
          <form onSubmit={handleSearch} className="relative">
            <Search className="pointer-events-none absolute left-3 top-3 h-4 w-4 text-ink-muted" />
            <input
              type="search"
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              placeholder={t("explore", "Ara...")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
            />
          </form>

          <div className="grid grid-cols-2 sm:grid-cols-4 gap-2">
            {[
              ...mobileNavItems,
              { href: "/messages", label: t("messages", "Mesajlar"), icon: MessageCircle },
              { href: "/notifications", label: t("notifications", "Bildirimler"), icon: Bell },
              { href: "/wallet?tab=store", label: "Coin Mağazası", icon: Coins },
              { href: "/settings", label: t("settings", "Ayarlar"), icon: Settings },
              ...(isAdmin
                ? [{ href: "/admin", label: t("adminPanel", "Admin"), icon: Shield }]
                : []),
            ].map((item) => {
              const Icon = item.icon;
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  onClick={() => setMobileOpen(false)}
                  className="flex items-center gap-2 rounded-[12px] border border-border-subtle bg-canvas px-3 py-2 text-xs font-semibold text-ink-primary"
                >
                  <Icon className="h-4 w-4 text-coral shrink-0" />
                  <span className="truncate">{item.label}</span>
                </Link>
              );
            })}
          </div>

          <div className="flex flex-wrap items-center justify-between gap-3 pt-2 border-t border-border-subtle">
            <select
              aria-label="Language mobile"
              value={locale}
              onChange={(e) => {
                const v = e.target.value;
                setLocale(v === "auto" ? "auto" : (v as SupportedLocale));
              }}
              className="h-9 rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs font-semibold"
            >
              <option value="auto">{t("webBrowserLanguageAuto", "Auto")}</option>
              {SUPPORTED_LANGUAGE_CODES.map((code) => (
                <option key={code} value={code}>
                  {LANGUAGE_NAMES[code]}
                </option>
              ))}
            </select>

            {user ? (
              <div className="flex items-center gap-2">
                <Link
                  href={`/user/${user.uid}`}
                  onClick={() => setMobileOpen(false)}
                  className="text-xs font-bold text-coral"
                >
                  {displayName}
                </Link>
                <button
                  type="button"
                  onClick={() => {
                    setMobileOpen(false);
                    signOutUser();
                  }}
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                >
                  Çıkış
                </button>
              </div>
            ) : (
              <div className="flex items-center gap-2">
                <Link
                  href="/login"
                  onClick={() => setMobileOpen(false)}
                  className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs"
                >
                  {t("login", "Giriş Yap")}
                </Link>
                <Link
                  href="/register"
                  onClick={() => setMobileOpen(false)}
                  className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
                >
                  {t("signup", "Kayıt Ol")}
                </Link>
              </div>
            )}
          </div>
        </div>
      )}
    </header>
  );
}
