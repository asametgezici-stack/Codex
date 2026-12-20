"use client";

import React, { useState } from "react";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import {
  ArrowRight,
  Award,
  Bell,
  BookMarked,
  Bookmark,
  Check,
  Coins,
  Feather,
  Flame,
  Globe,
  HelpCircle,
  History,
  LogOut,
  Menu,
  MessageCircle,
  Monitor,
  Moon,
  Quote,
  Search,
  Settings,
  Share2,
  Shield,
  Sparkles,
  Sun,
  Target,
  Trophy,
  User as UserIcon,
  Users,
  X,
} from "lucide-react";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { useFolioTheme } from "./ThemeProvider";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { usePlatformConfig } from "./PlatformChrome";
import { AppVersionBadge } from "./AppVersionBadge";
import {
  LANGUAGE_NAMES,
  SUPPORTED_LANGUAGE_CODES,
  SupportedLocale,
} from "@/lib/i18n/languages";

export function Navbar() {
  const pathname = usePathname();
  const router = useRouter();
  const { theme, preference, setTheme, toggleTheme } = useFolioTheme();
  const { logoUrl } = usePlatformConfig();
  const {
    user,
    profile,
    loading: authLoading,
    isStaff,
    needsEmailVerification,
    needsProfileCompletion,
    signOutUser,
  } = useAuth();
  const { locale, setLocale, t } = useI18n();
  const [searchTerm, setSearchTerm] = useState("");
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [sharedCopied, setSharedCopied] = useState(false);

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    const trimmed = searchTerm.trim();
    setDrawerOpen(false);
    if (!trimmed) {
      router.push("/explore");
      return;
    }
    const modeSuffix = trimmed.startsWith("@") ? "&mode=users" : "";
    router.push(`/explore?q=${encodeURIComponent(trimmed)}${modeSuffix}`);
  };

  const handleShareApp = async () => {
    const shareText = t(
      "shareAppText",
      "Codex - Story Reading & Writing Platform"
    );
    const shareUrl =
      typeof window !== "undefined" ? window.location.origin : "https://codexstories.com";
    try {
      if (typeof navigator !== "undefined" && navigator.share) {
        await navigator.share({ title: "Codex", text: shareText, url: shareUrl });
        return;
      }
      if (typeof navigator !== "undefined" && navigator.clipboard) {
        await navigator.clipboard.writeText(`${shareText}\n${shareUrl}`);
        setSharedCopied(true);
        setTimeout(() => setSharedCopied(false), 2000);
      }
    } catch {
      // User cancelled share sheet
    }
  };

  const displayName =
    profile?.name ||
    user?.displayName ||
    user?.email?.split("@")[0] ||
    t("okur", "Reader");
  const usernameHandle = profile?.username
    ? `@${String(profile.username).replace(/^@/, "")}`
    : "";
  const avatarUrl =
    sanitizeCoverUrl(profile?.profilePic) ||
    sanitizeCoverUrl(user?.photoURL) ||
    "";
  const codexCoins =
    (Number(profile?.codexCoins ?? 0) || 0) +
    (Number(profile?.bonusCoins ?? 0) || 0);
  const unreadMsgs = Math.max(0, Number(profile?.unreadMessagesCount ?? 0) || 0);
  const unreadNotifs = Math.max(0, Number(profile?.unreadCount ?? 0) || 0);
  const streaksObj = (profile as unknown as Record<string, unknown> | null)?.streaks as
    | { reading?: { current?: number } }
    | undefined;
  const streakCount =
    Number(
      streaksObj?.reading?.current ??
        (profile as unknown as Record<string, unknown> | null)?.readingStreak ??
        profile?.stats?.readingStreak ??
        profile?.stats?.streak ??
        0
    ) || 0;

  return (
    <>
      <header className="sticky top-0 z-50 w-full border-b border-border-subtle bg-canvas/94 backdrop-blur-md">
        <div className="flex h-[68px] w-full items-center justify-between gap-2.5 px-3.5 sm:px-6 lg:px-8">
          {/* Left: Mobile-parity Clean Brand Lockup */}
          <Link prefetch={false} href="/" className="flex items-center gap-2.5 shrink-0">
            <div className="h-9 w-9 overflow-hidden rounded-[10px] border border-border-subtle bg-card flex items-center justify-center">
              <SafeImg
                src={logoUrl || "/logo.png"}
                alt="Codex"
                loading="eager"
                className="h-7 w-7 object-contain"
              />
            </div>
            <span className="folio-display text-xl font-bold tracking-tight text-ink-primary">
              CODEX
            </span>
          </Link>

          {/* Center Search Bar */}
          <form
            onSubmit={handleSearch}
            action="/explore"
            method="GET"
            className="hidden md:flex flex-1 max-w-md items-center relative mx-2"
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

          {/* Right Action Cluster (Mobile Kinetic TopBar + Desktop Tools) */}
          <div className="flex items-center gap-1.5 sm:gap-2 shrink-0">
            {/* 60-Language Selector (sm+) */}
            <div className="hidden sm:flex items-center relative">
              <Globe className="pointer-events-none absolute left-2.5 h-3.5 w-3.5 text-ink-muted" />
              <select
                aria-label={t("webSelectLanguage", "Language")}
                value={locale}
                onChange={(e) => {
                  const v = e.target.value;
                  setLocale(v === "auto" ? "auto" : (v as SupportedLocale));
                }}
                className="h-9 max-w-[130px] rounded-[11px] border border-border-subtle bg-card pl-8 pr-2 text-xs font-semibold text-ink-primary focus:border-coral focus:outline-none cursor-pointer"
              >
                <option value="auto">{t("webBrowserLanguageAuto", "Auto")}</option>
                {SUPPORTED_LANGUAGE_CODES.map((code) => (
                  <option key={code} value={code}>
                    {LANGUAGE_NAMES[code]}
                  </option>
                ))}
              </select>
            </div>

            {/* Codex Coin Balance Pill (Always visible like Mobile TopBar) */}
            <Link
              prefetch={false}
              href="/wallet?tab=store"
              title={t("coinStore", "Coin Store")}
              className="inline-flex h-9 items-center gap-1.5 rounded-[10px] border border-coral/45 bg-card px-2.5 text-xs font-bold text-coral hover:bg-[var(--signal-coral)]/10 transition-colors shrink-0"
            >
              <Coins className="h-3.5 w-3.5 shrink-0" />
              {user ? (
                <>
                  <span className="folio-mono font-extrabold">
                    {codexCoins.toLocaleString(locale)}
                  </span>
                  <span className="hidden sm:inline text-[11px]">
                    {t("coin", "Coin")}
                  </span>
                </>
              ) : (
                <span className="hidden sm:inline text-[11px]">
                  {t("coinStore", "Coin Store")}
                </span>
              )}
            </Link>

            {/* Unread Messages & Notifications Badges */}
            {user && (
              <>
                <Link
                  prefetch={false}
                  href="/messages"
                  title={t("messages", "Mesajlar")}
                  className="relative flex h-9 w-9 items-center justify-center rounded-[10px] border border-border-subtle bg-card text-ink-secondary hover:text-coral hover:border-coral transition-colors"
                >
                  <MessageCircle className="h-4 w-4" />
                  {unreadMsgs > 0 && (
                    <span className="absolute -top-1 -right-1 min-w-[17px] h-[17px] px-1 rounded-full bg-[var(--signal-coral)] text-white folio-mono text-[9px] font-extrabold flex items-center justify-center shadow-xs">
                      {unreadMsgs > 99 ? "99+" : unreadMsgs}
                    </span>
                  )}
                </Link>
                <Link
                  prefetch={false}
                  href="/notifications"
                  title={t("notifications", "Bildirimler")}
                  className="relative flex h-9 w-9 items-center justify-center rounded-[10px] border border-border-subtle bg-card text-ink-secondary hover:text-coral hover:border-coral transition-colors"
                >
                  <Bell className="h-4 w-4" />
                  {unreadNotifs > 0 && (
                    <span className="absolute -top-1 -right-1 min-w-[17px] h-[17px] px-1 rounded-full bg-[var(--signal-coral)] text-white folio-mono text-[9px] font-extrabold flex items-center justify-center shadow-xs">
                      {unreadNotifs > 99 ? "99+" : unreadNotifs}
                    </span>
                  )}
                </Link>
              </>
            )}

            {/* Theme Quick Toggle (Desktop) */}
            <button
              type="button"
              onClick={toggleTheme}
              title={
                theme === "dark"
                  ? t("dayMode", "Day Mode")
                  : t("nightMode", "Night Mode")
              }
              aria-label={t("theme", "Theme")}
              className="hidden lg:flex h-9 w-9 items-center justify-center rounded-[10px] border border-border-subtle bg-card text-ink-primary hover:border-coral transition-colors cursor-pointer shrink-0"
            >
              {theme === "dark" ? (
                <Sun className="h-4 w-4 text-coral" />
              ) : (
                <Moon className="h-4 w-4" />
              )}
            </button>

            {/* Desktop Settings + Admin + Profile */}
            {authLoading ? (
              <div className="hidden lg:flex items-center gap-2">
                <div className="h-9 w-24 rounded-[10px] bg-elevated animate-pulse" />
                <div className="h-9 w-9 rounded-[10px] bg-elevated animate-pulse" />
              </div>
            ) : user ? (
              <div className="hidden lg:flex items-center gap-1.5">
                {isStaff && (
                  <Link
                    prefetch={false}
                    href="/admin"
                    title={t("adminPanel", "Admin")}
                    className="flex h-9 px-2.5 items-center gap-1 rounded-[10px] border border-coral bg-[var(--signal-coral)]/12 text-coral text-xs font-bold"
                  >
                    <Shield className="h-3.5 w-3.5" />
                    <span className="hidden xl:inline">{t("admin", "Admin")}</span>
                  </Link>
                )}
                {(needsEmailVerification || needsProfileCompletion) && (
                  <Link
                    prefetch={false}
                    href={needsEmailVerification ? "/verify-email" : "/complete-profile"}
                    className="folio-badge folio-badge-coral !text-[10px] hover:opacity-90"
                  >
                    {needsEmailVerification
                      ? t("webVerifyEmail", "Verify Email")
                      : t("completeRegistration", "Complete Registration")}
                  </Link>
                )}
                <Link
                  prefetch={false}
                  href={`/user/${user.uid}`}
                  className="flex items-center gap-2 rounded-[10px] border border-border-subtle bg-card px-2 py-1 hover:border-coral transition-colors"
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
                  title={t("webLogout", "Sign Out")}
                  className="flex h-9 w-9 items-center justify-center rounded-[10px] border border-border-subtle bg-card text-ink-secondary hover:text-ink-primary hover:border-coral transition-colors cursor-pointer"
                >
                  <LogOut className="h-4 w-4" />
                </button>
              </div>
            ) : (
              <div className="hidden lg:flex items-center gap-2">
                <Link
                  prefetch={false}
                  href="/settings"
                  title={t("settings", "Ayarlar")}
                  className="flex h-9 w-9 items-center justify-center rounded-[10px] border border-border-subtle bg-card text-ink-secondary hover:text-coral transition-colors"
                >
                  <Settings className="h-4 w-4" />
                </Link>
                <Link
                  prefetch={false}
                  href={`/login?next=${encodeURIComponent(pathname || "/")}`}
                  className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs"
                >
                  {t("login", "Login")}
                </Link>
                <Link
                  prefetch={false}
                  href={`/register?next=${encodeURIComponent(pathname || "/")}`}
                  className="folio-btn folio-btn-coral !py-2 !px-3.5 !text-xs"
                >
                  {t("signup", "Sign Up")}
                </Link>
              </div>
            )}

            {/* Mobile Contrast Block Menu Trigger (Matches main_screen.dart L473-481) */}
            <button
              type="button"
              onClick={() => setDrawerOpen(true)}
              aria-label={t("webMenu", "Menu")}
              className="flex lg:hidden h-9 w-9 items-center justify-center rounded-[10px] bg-[var(--contrast-block)] text-[var(--contrast-ink)] cursor-pointer shrink-0"
            >
              <Menu className="h-4.5 w-4.5" />
            </button>
          </div>
        </div>
      </header>

      {/* Slide-Over Bento Drawer (< lg, Mirrors Mobile MainDrawer) */}
      {drawerOpen && (
        <div
          className="fixed inset-0 z-[80] lg:hidden flex justify-end bg-black/55 backdrop-blur-xs"
          onClick={() => setDrawerOpen(false)}
        >
          <aside
            className="h-full w-full max-w-[350px] bg-canvas border-l border-border-subtle flex flex-col overflow-y-auto folio-scroll p-4 gap-3.5 shadow-2xl"
            onClick={(e) => e.stopPropagation()}
            aria-label={t("webMenu", "Menu")}
          >
            {/* Drawer Header & Close */}
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <SafeImg
                  src={logoUrl || "/logo.png"}
                  alt="Codex"
                  className="h-6 w-6 object-contain"
                />
                <span className="folio-display text-base font-extrabold text-ink-primary">
                  CODEX
                </span>
              </div>
              <button
                type="button"
                onClick={() => setDrawerOpen(false)}
                aria-label={t("close", "Close")}
                className="h-9 w-9 rounded-[10px] border border-border-subtle bg-card flex items-center justify-center text-ink-primary cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            {/* Search Input inside Drawer */}
            <form onSubmit={handleSearch} className="relative">
              <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
              <input
                type="search"
                value={searchTerm}
                onChange={(e) => setSearchTerm(e.target.value)}
                placeholder={t("searchHint", "Hikaye, yazar veya etiket ara...")}
                className="h-9 w-full rounded-[11px] border border-border-subtle bg-card pl-9 pr-3 text-xs text-ink-primary"
              />
            </form>

            {/* Profile Card */}
            {user ? (
              <Link
                prefetch={false}
                href={`/user/${user.uid}`}
                onClick={() => setDrawerOpen(false)}
                className="folio-bento p-3.5 flex items-center gap-3 hover:border-coral transition-colors"
              >
                <div className="h-11 w-11 rounded-full overflow-hidden border border-border-subtle bg-elevated shrink-0 flex items-center justify-center">
                  <SafeImg
                    src={avatarUrl}
                    alt={displayName}
                    className="h-full w-full object-cover"
                    fallback={<UserIcon className="h-5 w-5 text-ink-muted" />}
                  />
                </div>
                <div className="min-w-0 flex-1">
                  <div className="flex items-center gap-1.5">
                    <span className="folio-display text-sm font-bold text-ink-primary truncate">
                      {displayName}
                    </span>
                    {profile?.isPremium && (
                      <span className="folio-mono text-[9px] font-bold bg-[var(--signal-coral)] text-white px-1.5 py-0.5 rounded">
                        PRO
                      </span>
                    )}
                  </div>
                  {usernameHandle && (
                    <div className="folio-mono text-[11px] text-ink-muted truncate">
                      {usernameHandle}
                    </div>
                  )}
                  <div className="mt-1 flex items-center gap-2">
                    <span className="text-[11px] font-semibold text-coral">
                      {t("viewProfile", "View Profile")}
                    </span>
                    {streakCount > 0 && (
                      <span className="folio-mono text-[10px] font-bold text-amber-600">
                        {t("streakDayShort", "{count}d", { count: streakCount })}
                      </span>
                    )}
                  </div>
                </div>
                <ArrowRight className="h-4 w-4 text-ink-muted shrink-0" />
              </Link>
            ) : (
              <div className="grid grid-cols-2 gap-2">
                <Link
                  prefetch={false}
                  href="/login"
                  onClick={() => setDrawerOpen(false)}
                  className="folio-btn folio-btn-outline !py-2.5 !text-xs text-center"
                >
                  {t("login", "Login")}
                </Link>
                <Link
                  prefetch={false}
                  href="/register"
                  onClick={() => setDrawerOpen(false)}
                  className="folio-btn folio-btn-coral !py-2.5 !text-xs text-center"
                >
                  {t("signup", "Sign Up")}
                </Link>
              </div>
            )}

            {/* 2x2 Bento Quick Grid (Matches MainDrawer L48-115) */}
            <div className="grid grid-cols-2 gap-2.5">
              <Link
                prefetch={false}
                href="/library"
                onClick={() => setDrawerOpen(false)}
                className="folio-bento p-3 space-y-2 hover:border-coral transition-colors"
              >
                <div className="h-8 w-8 rounded-lg bg-[var(--petrol-teal)]/15 text-[var(--petrol-teal)] flex items-center justify-center">
                  <BookMarked className="h-4 w-4" />
                </div>
                <div>
                  <div className="folio-display text-xs font-bold text-ink-primary truncate">
                    {t("library", "Library")}
                  </div>
                  <div className="text-[11px] text-ink-muted truncate">
                    {t("readingList", "Okuma Listesi")}
                  </div>
                </div>
              </Link>

              <Link
                prefetch={false}
                href="/library?tab=history"
                onClick={() => setDrawerOpen(false)}
                className="folio-bento p-3 space-y-2 hover:border-coral transition-colors"
              >
                <div className="h-8 w-8 rounded-lg bg-sky-500/15 text-sky-600 dark:text-sky-400 flex items-center justify-center">
                  <History className="h-4 w-4" />
                </div>
                <div>
                  <div className="folio-display text-xs font-bold text-ink-primary truncate">
                    {t("readingHistory", "Reading History")}
                  </div>
                  <div className="text-[11px] text-ink-muted truncate">
                    {t("continueReading", "Devam Et")}
                  </div>
                </div>
              </Link>

              <Link
                prefetch={false}
                href="/library?tab=codys"
                onClick={() => setDrawerOpen(false)}
                className="folio-bento p-3 space-y-2 hover:border-coral transition-colors"
              >
                <div className="h-8 w-8 rounded-lg bg-amber-500/15 text-amber-600 dark:text-amber-400 flex items-center justify-center">
                  <Bookmark className="h-4 w-4" />
                </div>
                <div>
                  <div className="folio-display text-xs font-bold text-ink-primary truncate">
                    {t("saved", "Kaydedilenler")}
                  </div>
                  <div className="text-[11px] text-ink-muted truncate">
                    {t("savedTeasersSubtitle", "Cody's")}
                  </div>
                </div>
              </Link>

              <Link
                prefetch={false}
                href="/wallet?tab=store"
                onClick={() => setDrawerOpen(false)}
                className="folio-bento p-3 space-y-2 hover:border-coral transition-colors"
              >
                <div className="h-8 w-8 rounded-lg bg-[var(--signal-coral)]/15 text-coral flex items-center justify-center">
                  <Coins className="h-4 w-4" />
                </div>
                <div>
                  <div className="folio-display text-xs font-bold text-ink-primary truncate">
                    {t("coinStore", "Coin Store")}
                  </div>
                  <div className="folio-mono text-[11px] font-bold text-coral truncate">
                    {codexCoins.toLocaleString(locale)} {t("coin", "Coin")}
                  </div>
                </div>
              </Link>
            </div>

            {/* Premium Contrast Highlight Module */}
            <Link
              prefetch={false}
              href="/wallet?tab=store&focus=premium"
              onClick={() => setDrawerOpen(false)}
              className="rounded-[18px] bg-[var(--contrast-block)] border border-coral/40 p-3.5 text-[var(--contrast-ink)] flex items-center gap-3"
            >
              <div className="h-9 w-9 rounded-[10px] bg-[var(--signal-coral)] text-white flex items-center justify-center shrink-0">
                <Sparkles className="h-4.5 w-4.5" />
              </div>
              <div className="min-w-0 flex-1">
                <div className="flex items-center gap-1.5">
                  <span className="folio-mono text-[9px] font-extrabold bg-[var(--signal-coral)] text-white px-1.5 py-0.5 rounded">
                    PRO
                  </span>
                  <span className="folio-display text-sm font-bold truncate">
                    {t("premiumMembership", "Premium Membership")}
                  </span>
                </div>
                <p className="text-[11px] opacity-75 truncate mt-0.5">
                  {t("premiumBenefit", "Unlimited reading & writing")}
                </p>
              </div>
              <ArrowRight className="h-4 w-4 text-coral shrink-0" />
            </Link>

            {/* Drawer Bento Rows */}
            <div className="space-y-1.5">
              {[
                { href: "/codys", label: t("codyTitle", "Cody's"), icon: Flame },
                { href: "/quote-studio", label: t("quoteStudioTitle", "Quote Studio"), icon: Quote },
                { href: "/leaderboard", label: t("leaderboard", "Liderlik"), icon: Trophy },
                {
                  href: "/founding-author",
                  label: t("foundingAuthorMenuTitle", "Founding Author Application"),
                  subtitle:
                    profile?.isFoundingAuthor === true && profile?.foundingAuthorNumber
                      ? t("foundingAuthorBadgeNum", "Founding Author #{num}", {
                          num: profile.foundingAuthorNumber,
                        })
                      : t("foundingAuthorMenuSub", "First 100 · 0% Commission"),
                  icon: Feather,
                  isGold: true,
                },
                { href: "/clubs", label: t("bookClubs", "Book Clubs"), icon: Users },
                { href: "/challenges", label: t("webChallenges", "Okuma Hedefleri"), icon: Target },
                { href: "/wrapped", label: t("codexWrapped", "Codex Wrapped"), icon: Award },
                { href: "/settings", label: t("settings", "Ayarlar"), icon: Settings },
                { href: "/help", label: t("helpSupport", "Help & Support"), icon: HelpCircle },
                ...(isStaff
                  ? [{ href: "/admin", label: t("adminPanel", "Admin Paneli"), icon: Shield }]
                  : []),
              ].map((row) => {
                const Icon = row.icon;
                const isGold = "isGold" in row && row.isGold;
                const subtitle = "subtitle" in row ? row.subtitle : undefined;
                return (
                  <Link
                    prefetch={false}
                    key={row.href}
                    href={row.href}
                    onClick={() => setDrawerOpen(false)}
                    className={`folio-bento px-3 py-2.5 flex items-center justify-between gap-2.5 text-xs font-semibold transition-colors ${
                      isGold
                        ? "!border-[#F59E0B]/45 !bg-amber-500/[0.08] text-amber-800 dark:text-[#FCD34D] hover:!border-[#F59E0B]"
                        : "text-ink-primary hover:border-coral"
                    }`}
                  >
                    <span className="flex items-center gap-2.5 min-w-0">
                      <Icon
                        className={`h-4 w-4 shrink-0 ${
                          isGold ? "text-[#F59E0B]" : "text-coral"
                        }`}
                      />
                      <span className="min-w-0">
                        <span className="block truncate">{row.label}</span>
                        {subtitle && (
                          <span className="block folio-mono text-[10px] opacity-80 truncate">
                            {subtitle}
                          </span>
                        )}
                      </span>
                    </span>
                    <ArrowRight
                      className={`h-3.5 w-3.5 shrink-0 ${
                        isGold ? "text-[#F59E0B]" : "text-ink-muted"
                      }`}
                    />
                  </Link>
                );
              })}

              <button
                type="button"
                onClick={handleShareApp}
                className="w-full folio-bento px-3 py-2.5 flex items-center justify-between gap-2.5 text-xs font-semibold text-ink-primary hover:border-coral transition-colors cursor-pointer"
              >
                <span className="flex items-center gap-2.5 min-w-0">
                  {sharedCopied ? (
                    <Check className="h-4 w-4 text-emerald-500 shrink-0" />
                  ) : (
                    <Share2 className="h-4 w-4 text-emerald-500 shrink-0" />
                  )}
                  <span className="truncate">{t("shareApp", "Share App")}</span>
                </span>
                <ArrowRight className="h-3.5 w-3.5 text-ink-muted shrink-0" />
              </button>
            </div>

            {/* 3-Way Theme Segmented Bento Card */}
            <div className="folio-bento p-3 space-y-2.5">
              <div className="flex items-center justify-between">
                <span className="folio-display text-xs font-bold text-ink-primary">
                  {t("theme", "Tema")}
                </span>
                <span className="folio-badge folio-badge-coral !text-[9px]">
                  {preference === "system"
                    ? t("system", "Sistem")
                    : preference === "dark"
                      ? t("nightMode", "Gece")
                      : t("dayMode", "Day Mode")}
                </span>
              </div>
              <div className="grid grid-cols-3 gap-1.5">
                {[
                  { id: "system" as const, icon: Monitor, label: t("system", "Sistem") },
                  { id: "light" as const, icon: Sun, label: t("dayMode", "Day Mode") },
                  { id: "dark" as const, icon: Moon, label: t("nightMode", "Gece") },
                ].map((opt) => {
                  const Icon = opt.icon;
                  const active = preference === opt.id;
                  return (
                    <button
                      key={opt.id}
                      type="button"
                      onClick={() => setTheme(opt.id)}
                      className={`flex flex-col items-center gap-1 rounded-[11px] py-2 px-1 text-[11px] font-bold border transition-colors cursor-pointer ${
                        active
                          ? "bg-[var(--signal-coral)] text-white border-coral"
                          : "bg-canvas border-border-subtle text-ink-secondary hover:text-ink-primary"
                      }`}
                    >
                      <Icon className="h-3.5 w-3.5" />
                      <span className="truncate max-w-full">{opt.label}</span>
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Language + Sign Out */}
            <div className="pt-2 border-t border-border-subtle space-y-2 pb-16">
              <div className="flex items-center justify-between gap-2">
                <select
                  aria-label={t("webSelectLanguage", "Language")}
                  value={locale}
                  onChange={(e) => {
                    const v = e.target.value;
                    setLocale(v === "auto" ? "auto" : (v as SupportedLocale));
                  }}
                  className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs font-semibold text-ink-primary"
                >
                  <option value="auto">{t("webBrowserLanguageAuto", "Auto")}</option>
                  {SUPPORTED_LANGUAGE_CODES.map((code) => (
                    <option key={code} value={code}>
                      {LANGUAGE_NAMES[code]}
                    </option>
                  ))}
                </select>

                {user && (
                  <button
                    type="button"
                    onClick={() => {
                      setDrawerOpen(false);
                      signOutUser();
                    }}
                    className="folio-btn folio-btn-outline !py-2 !px-3 !text-xs cursor-pointer"
                  >
                    {t("webLogout", "Sign Out")}
                  </button>
                )}
              </div>
              <div className="flex items-center justify-between px-1 pt-1">
                <span className="folio-mono text-[9.5px] uppercase tracking-widest text-ink-muted/50">
                  Codex
                </span>
                <AppVersionBadge />
              </div>
            </div>
          </aside>
        </div>
      )}
    </>
  );
}
