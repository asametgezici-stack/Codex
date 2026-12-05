"use client";

import React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  Compass,
  LayoutGrid,
  MessageSquareText,
  SquarePen,
  User as UserIcon,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";

export function SidebarNav() {
  const pathname = usePathname();
  const { user, profile } = useAuth();
  const { t } = useI18n();

  const profileHref = user ? `/user/${user.uid}` : "/login?next=%2Fsettings";
  const avatarUrl =
    sanitizeCoverUrl(profile?.profilePic) ||
    sanitizeCoverUrl(user?.photoURL) ||
    "";

  const navItems = [
    { href: "/", label: t("home", "Ana Sayfa"), icon: LayoutGrid },
    {
      href: "/discussions",
      label: t("discussionTitle", "Tartışmalar"),
      icon: MessageSquareText,
    },
    { href: "/studio", label: t("write", "Yaz"), icon: SquarePen },
    { href: "/explore", label: t("explore", "Keşfet"), icon: Compass },
    {
      href: profileHref,
      label: t("profile", "Profil"),
      icon: UserIcon,
      isProfile: true,
    },
  ];

  const isItemActive = (href: string, isProfile?: boolean) => {
    if (isProfile && user) {
      return pathname === `/user/${user.uid}`;
    }
    return href === "/"
      ? pathname === "/"
      : pathname === href || pathname.startsWith(`${href}/`);
  };

  return (
    <aside
      aria-label="Sol Navigasyon"
      className="hidden lg:flex lg:w-[216px] xl:w-[232px] shrink-0 flex-col sticky top-[70px] h-[calc(100vh-70px)] overflow-y-auto border-e border-border-subtle bg-card/75 px-3.5 py-5"
    >
      <nav
        className="flex flex-col gap-2 rounded-[20px] border border-border-subtle bg-canvas/85 p-2.5 shadow-xs"
        aria-label="Ana Menü"
      >
        {navItems.map((item) => {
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
    </aside>
  );
}
