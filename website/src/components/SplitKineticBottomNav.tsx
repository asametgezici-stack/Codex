"use client";

import React, { useEffect, useRef, useState } from "react";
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

const HIDDEN_PREFIXES = [
  "/read/",
  "/studio/",
  "/login",
  "/register",
  "/verify-email",
  "/complete-profile",
];

export function SplitKineticBottomNav() {
  const pathname = usePathname();
  const { user, profile } = useAuth();
  const { t } = useI18n();
  const [visible, setVisible] = useState(true);
  const lastYRef = useRef(0);

  useEffect(() => {
    const onScroll = () => {
      const y = window.scrollY || 0;
      const diff = y - lastYRef.current;
      if (y < 64) {
        setVisible(true);
      } else if (diff > 14 && y > 120) {
        setVisible(false);
      } else if (diff < -10) {
        setVisible(true);
      }
      lastYRef.current = y;
    };
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  if (!pathname || HIDDEN_PREFIXES.some((p) => pathname.startsWith(p))) {
    return null;
  }

  const profileHref = user ? `/user/${user.uid}` : "/login?next=%2Fsettings";
  const avatarUrl =
    sanitizeCoverUrl(profile?.profilePic) ||
    sanitizeCoverUrl(user?.photoURL) ||
    "";
  const displayName =
    profile?.name || user?.displayName || t("profile", "Profile");
  const isProfileActive = user
    ? pathname === `/user/${user.uid}`
    : pathname === "/login";

  const capsuleItems = [
    { href: "/", label: t("home", "Home"), icon: LayoutGrid },
    {
      href: "/discussions",
      label: t("discussionTitle", "Discussions"),
      icon: MessageSquareText,
    },
    { href: "/studio", label: t("write", "Write"), icon: SquarePen },
    { href: "/explore", label: t("explore", "Explore"), icon: Compass },
  ];

  const isActive = (href: string) =>
    href === "/"
      ? pathname === "/"
      : pathname === href || pathname.startsWith(`${href}/`);

  return (
    <div
      className={`lg:hidden fixed inset-x-0 bottom-3 z-40 px-3.5 transition-all duration-300 pointer-events-none ${
        visible
          ? "translate-y-0 opacity-100"
          : "translate-y-24 opacity-0"
      }`}
    >
      <div className="mx-auto flex max-w-md items-center justify-center gap-2.5">
        {/* Left Main Dark Capsule (Matches Mobile SplitKineticNavBar) */}
        <nav
          aria-label={t("webMainMenu", "Main Menu")}
          className="pointer-events-auto flex flex-1 items-center justify-around h-[60px] rounded-[30px] bg-[var(--contrast-block)] border border-white/10 px-1.5 shadow-[0_12px_28px_rgba(0,0,0,0.32)]"
        >
          {capsuleItems.map((item) => {
            const Icon = item.icon;
            const active = isActive(item.href);
            return (
              <Link
                prefetch={false}
                key={item.href}
                href={item.href}
                aria-label={item.label}
                className={`flex items-center justify-center h-[48px] rounded-[24px] transition-all duration-200 ${
                  active
                    ? "bg-card text-ink-primary px-3.5 shadow-sm"
                    : "px-3 text-[var(--contrast-ink)]/70 hover:text-[var(--contrast-ink)]"
                }`}
              >
                <Icon
                  className={`h-[19px] w-[19px] shrink-0 ${
                    active ? "text-coral" : ""
                  }`}
                />
                {active && (
                  <span className="ml-1.5 folio-mono text-[11px] font-bold uppercase tracking-wide whitespace-nowrap max-w-[84px] truncate">
                    {item.label}
                  </span>
                )}
              </Link>
            );
          })}
        </nav>

        {/* Right Circular Kinetic Profile Capsule */}
        <Link
          prefetch={false}
          href={profileHref}
          aria-label={t("profile", "Profile")}
          className={`pointer-events-auto flex h-[60px] w-[60px] shrink-0 items-center justify-center rounded-full bg-[var(--contrast-block)] shadow-[0_12px_28px_rgba(0,0,0,0.32)] transition-transform active:scale-95 ${
            isProfileActive
              ? "border-2 border-coral"
              : "border border-white/15"
          }`}
        >
          {avatarUrl ? (
            <div className="h-[46px] w-[46px] rounded-full overflow-hidden bg-elevated">
              <SafeImg
                src={avatarUrl}
                alt={displayName}
                className="h-full w-full object-cover"
                fallback={
                  <div className="h-full w-full flex items-center justify-center text-[var(--contrast-ink)]">
                    <UserIcon className="h-5 w-5" />
                  </div>
                }
              />
            </div>
          ) : (
            <div className="h-[46px] w-[46px] rounded-full bg-white/10 flex items-center justify-center text-[var(--contrast-ink)]">
              <UserIcon className="h-5 w-5" />
            </div>
          )}
        </Link>
      </div>
    </div>
  );
}
