"use client";

import { useEffect } from "react";
import { usePathname, useRouter } from "next/navigation";
import { useAuth } from "./AuthProvider";

const PUBLIC_UNRESTRICTED_ROUTES = new Set([
  "/verify-email",
  "/complete-profile",
  "/about",
  "/privacy",
  "/terms",
  "/rules",
  "/contact",
  "/help",
]);

export function AuthGateGuard() {
  const pathname = usePathname();
  const router = useRouter();
  const {
    user,
    loading,
    profileLoaded,
    needsEmailVerification,
    needsProfileCompletion,
  } = useAuth();

  useEffect(() => {
    if (loading || !user || !pathname) return;

    if (needsEmailVerification) {
      if (!PUBLIC_UNRESTRICTED_ROUTES.has(pathname)) {
        router.replace("/verify-email");
      }
      return;
    }

    if (profileLoaded && needsProfileCompletion) {
      if (!PUBLIC_UNRESTRICTED_ROUTES.has(pathname)) {
        router.replace("/complete-profile");
      }
      return;
    }

    if (
      profileLoaded &&
      !needsProfileCompletion &&
      !needsEmailVerification &&
      (pathname === "/login" ||
        pathname === "/register" ||
        pathname === "/verify-email" ||
        pathname === "/complete-profile")
    ) {
      const next =
        typeof window !== "undefined"
          ? new URLSearchParams(window.location.search).get("next")
          : null;
      const target =
        next && next.startsWith("/") && !next.startsWith("//") ? next : "/";
      router.replace(target);
    }
  }, [
    user,
    loading,
    profileLoaded,
    needsEmailVerification,
    needsProfileCompletion,
    pathname,
    router,
  ]);

  return null;
}
