"use client";

import React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  Award,
  BookMarked,
  Coins,
  Compass,
  Flame,
  History,
  LayoutGrid,
  MessageSquareText,
  Monitor,
  Moon,
  Quote,
  Settings,
  Shield,
  Sparkles,
  SquarePen,
  Sun,
  Target,
  Trophy,
  User as UserIcon,
  Users,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { useFolioTheme } from "./ThemeProvider";
import { AppVersionBadge } from "./AppVersionBadge";
import { sanitizeCoverUrl } from "@/lib/content-parser";

export function SidebarNav() {
  const pathname = usePathname();
  const { user, profile, isAdmin } = useAuth();
  const { t } = useI18n();
  const { preference, setTheme } = useFolioTheme();

  const profileHref = user ? `/user/${user.uid}` : "/login?next=%2Fsettings";
  const avatarUrl =
    sanitizeCoverUrl(profile?.profilePic) ||
    sanitizeCoverUrl(user?.photoURL) ||
    "";

  const primaryItems = [
    { href: "/", label: t("home", "Ana Sayfa"), icon: LayoutGrid },
    {
      href: "/discussions",
      label: t("discussionTitle", "Discussions"),
      icon: MessageSquareText,
    },
    { href: "/studio", label: t("write", "Yaz"), icon: SquarePen },
    { href: "/explore", label: t("explore", "Explore"), icon: Compass },
    {
      href: profileHref,
      label: t("profile", "Profil"),
      icon: UserIcon,
      isProfile: true,
    },
  ];

  const discoverItems = [
    { href: "/codys", label: t("codyTitle", "Cody's"), icon: Flame },
    {
      href: "/quote-studio",
      label: t("quoteStudioTitle", "Quote Studio"),
      icon: Quote,
    },
    { href: "/library", label: t("library", "Library"), icon: BookMarked },
    {
      href: "/library?tab=history",
      label: t("readingHistory", "Reading History"),
      icon: History,
    },
    { href: "/clubs", label: t("bookClubs", "Book Clubs"), icon: Users },
    {
      href: "/challenges",
      label: t("webChallenges", "Büyüme ve Motivasyon"),
      icon: Target,
    },
    { href: "/leaderboard", label: t("leaderboard", "Liderlik"), icon: Trophy },
    { href: "/wrapped", label: t("codexWrapped", "Codex Wrapped"), icon: Award },
    { href: "/wallet?tab=store", label: t("coinStore", "Coin Store"), icon: Coins },
    { href: "/settings", label: t("settings", "Ayarlar"), icon: Settings },
    ...(isAdmin
      ? [{ href: "/admin", label: t("adminPanel", "Admin"), icon: Shield }]
      : []),
  ];

  const isItemActive = (href: string, isProfile?: boolean) => {
    const baseHref = href.split("?")[0];
    if (isProfile && user) {
      return pathname === `/user/${user.uid}`;
    }
    return baseHref === "/"
      ? pathname === "/"
      : pathname === baseHref || pathname.startsWith(`${baseHref}/`);
  };

  return (
    <aside
      aria-label={t("webSidebarNav", "Sidebar Navigation")}
      className="hidden lg:flex lg:w-[228px] xl:w-[244px] shrink-0 flex-col sticky top-[70px] h-[calc(100vh-70px)] overflow-y-auto folio-scroll border-e border-border-subtle bg-card/75 px-3.5 py-4 gap-3.5"
    >
      {/* Core 5 Kinetic Destinations */}
      <nav
        className="flex flex-col gap-1.5 rounded-[20px] border border-border-subtle bg-canvas/90 p-2 shadow-xs"
        aria-label={t("webMainMenu", "Main Menu")}
      >
        {primaryItems.map((item) => {
          const Icon = item.icon;
          const active = isItemActive(item.href, item.isProfile);
          return (
            <Link
              key={item.href}
              href={item.href}
              className={`group flex items-center gap-3 rounded-[14px] px-3 py-2.5 text-sm font-semibold transition-all ${
                active
                  ? "bg-[var(--signal-coral)] text-white shadow-sm"
                  : "text-ink-secondary hover:text-ink-primary hover:bg-elevated"
              }`}
            >
              {item.isProfile && user && avatarUrl ? (
                <div
                  className={`h-7 w-7 rounded-full overflow-hidden border shrink-0 flex items-center justify-center ${
                    active ? "border-white/70" : "border-border-subtle bg-card"
                  }`}
                >
                  <SafeImg
                    src={avatarUrl}
                    alt={profile?.name || t("profile", "Profil")}
                    className="h-full w-full object-cover"
                    fallback={<UserIcon className="h-3.5 w-3.5" />}
                  />
                </div>
              ) : (
                <div
                  className={`flex h-7 w-7 items-center justify-center rounded-[10px] shrink-0 transition-colors ${
                    active
                      ? "bg-white/20 text-white"
                      : "bg-elevated/80 text-ink-muted group-hover:text-coral"
                  }`}
                >
                  <Icon className="h-4 w-4" />
                </div>
              )}
              <span className="truncate">{item.label}</span>
            </Link>
          );
        })}
      </nav>

      {/* Secondary Mobile Drawer Destinations */}
      <div className="flex flex-col gap-1 rounded-[20px] border border-border-subtle bg-canvas/75 p-2">
        <div className="px-2.5 pt-1 pb-1.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-ink-muted">
          {t("explore", "Explore")}
        </div>
        {discoverItems.map((item) => {
          const Icon = item.icon;
          const active =
            item.href === "/library?tab=history"
              ? false
              : isItemActive(item.href);
          return (
            <Link
              key={item.href}
              href={item.href}
              className={`flex items-center gap-2.5 rounded-[12px] px-2.5 py-2 text-xs font-semibold transition-colors ${
                active
                  ? "bg-[var(--signal-coral)]/12 text-coral"
                  : "text-ink-secondary hover:text-ink-primary hover:bg-elevated/80"
              }`}
            >
              <Icon className="h-3.5 w-3.5 shrink-0" />
              <span className="truncate">{item.label}</span>
            </Link>
          );
        })}
      </div>

      {/* PRO Highlight Module (Matches MainDrawer) */}
      <Link
        href="/wallet?tab=store&focus=premium"
        className="rounded-[18px] bg-[var(--contrast-block)] border border-coral/35 p-3.5 text-[var(--contrast-ink)] hover:opacity-95 transition-opacity space-y-1.5"
      >
        <div className="flex items-center gap-2">
          <span className="folio-mono text-[9px] font-extrabold bg-[var(--signal-coral)] text-white px-1.5 py-0.5 rounded">
            PRO
          </span>
          <span className="folio-display text-xs font-bold truncate">
            {t("premiumMembership", "Premium Membership")}
          </span>
        </div>
        <div className="flex items-center justify-between gap-2 text-[11px] opacity-75">
          <span className="truncate">{t("premiumBenefit", "Unlimited reading & writing")}</span>
          <Sparkles className="h-3.5 w-3.5 text-coral shrink-0" />
        </div>
      </Link>

      {/* 3-Way Theme Segmented Switcher */}
      <div className="mt-auto rounded-[16px] border border-border-subtle bg-canvas/85 p-1.5 grid grid-cols-3 gap-1">
        {[
          { id: "system" as const, icon: Monitor, label: t("system", "System") },
          { id: "light" as const, icon: Sun, label: t("dayMode", "Light") },
          { id: "dark" as const, icon: Moon, label: t("nightMode", "Dark") },
        ].map((mode) => {
          const Icon = mode.icon;
          const active = preference === mode.id;
          return (
            <button
              key={mode.id}
              type="button"
              onClick={() => setTheme(mode.id)}
              title={mode.label}
              className={`flex flex-col items-center justify-center gap-0.5 py-1.5 rounded-[11px] text-[10px] font-bold transition-colors cursor-pointer ${
                active
                  ? "bg-[var(--signal-coral)] text-white"
                  : "text-ink-muted hover:text-ink-primary hover:bg-elevated"
              }`}
            >
              <Icon className="h-3.5 w-3.5" />
              <span className="truncate max-w-full px-1">{mode.label}</span>
            </button>
          );
        })}
      </div>

      {/* Subtle Dynamic Version Watermark */}
      <div className="flex items-center justify-between px-1.5 pt-0.5">
        <span className="folio-mono text-[9.5px] uppercase tracking-widest text-ink-muted/50">
          Codex
        </span>
        <AppVersionBadge />
      </div>
    </aside>
  );
}
