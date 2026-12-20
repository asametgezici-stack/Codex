"use client";

import { useEffect, useState } from "react";
import { usePathname, useRouter } from "next/navigation";
import { doc, getDoc } from "firebase/firestore";
import { db } from "@/lib/firebase-client";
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
    profile,
    loading,
    profileLoaded,
    isAdmin,
    needsEmailVerification,
    needsProfileCompletion,
    signOutUser,
  } = useAuth();

  const [maintenance, setMaintenance] = useState<{
    enabled: boolean;
    message: string;
  } | null>(null);

  useEffect(() => {
    let cancelled = false;
    getDoc(doc(db, "app_config", "general"))
      .then((snap) => {
        if (cancelled || !snap.exists()) return;
        const d = snap.data() as Record<string, unknown>;
        if (d.maintenanceMode === true) {
          setMaintenance({
            enabled: true,
            message: String(
              d.maintenanceMessage ||
                "Codex is currently undergoing scheduled maintenance. We will be back shortly."
            ),
          });
        }
      })
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, []);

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

  if (
    maintenance?.enabled &&
    !isAdmin &&
    !(pathname || "").startsWith("/admin") &&
    !PUBLIC_UNRESTRICTED_ROUTES.has(pathname || "")
  ) {
    return (
      <div className="fixed inset-0 z-[105] flex items-center justify-center bg-[#0E1017]/97 p-6 backdrop-blur-md">
        <div className="w-full max-w-md rounded-2xl border border-[#F97316]/40 bg-[#151822] p-8 text-center text-[#FAF7F2] shadow-2xl space-y-4">
          <div className="mx-auto inline-flex h-14 w-14 items-center justify-center rounded-2xl bg-[#F97316]/15 border border-[#F97316]/40 text-[#F97316] text-2xl">
            ⚙️
          </div>
          <h2 className="folio-display text-2xl font-bold tracking-tight">
            Codex Maintenance
          </h2>
          <p className="text-sm text-[#FAF7F2]/75 leading-relaxed">
            {maintenance.message}
          </p>
        </div>
      </div>
    );
  }

  if (
    !loading &&
    user &&
    profileLoaded &&
    !isAdmin &&
    profile?.isBanned === true &&
    !PUBLIC_UNRESTRICTED_ROUTES.has(pathname || "")
  ) {
    return (
      <div className="fixed inset-0 z-[100] flex items-center justify-center bg-[#0E1017]/95 p-6 backdrop-blur-md">
        <div className="w-full max-w-md rounded-2xl border border-[#F97316]/30 bg-[#151822] p-7 text-center text-[#FAF7F2] shadow-2xl">
          <div className="mx-auto mb-4 inline-flex h-12 w-12 items-center justify-center rounded-full bg-red-500/15 text-red-400 text-xl font-bold">
            !
          </div>
          <h2 className="text-xl font-bold tracking-tight">Account Suspended</h2>
          <p className="mt-2 text-sm text-[#FAF7F2]/75 leading-relaxed">
            Your Codex account is currently restricted. Please contact support if you believe this is a mistake.
          </p>
          <div className="mt-5 flex justify-center gap-3">
            <a
              href="/contact"
              className="rounded-xl border border-white/15 px-4 py-2 text-xs font-bold text-[#FAF7F2] hover:bg-white/5"
            >
              Support
            </a>
            <button
              type="button"
              onClick={() => signOutUser()}
              className="rounded-xl bg-[#F97316] px-4 py-2 text-xs font-bold text-white hover:bg-[#EA580C] cursor-pointer"
            >
              Sign Out
            </button>
          </div>
        </div>
      </div>
    );
  }

  return null;
}
