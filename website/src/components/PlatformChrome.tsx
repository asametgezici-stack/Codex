"use client";

import React, { createContext, useContext, useEffect, useRef, useState } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  collection,
  doc,
  getDocs,
  increment,
  onSnapshot,
  query,
  updateDoc,
  where,
} from "firebase/firestore";
import { ArrowUpRight, Megaphone, Sparkles, Wrench, X } from "lucide-react";
import { db } from "@/lib/firebase-client";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";

export interface PlatformConfigState {
  logoUrl: string | null;
  logoSize: number;
  isAppleAuthEnabled: boolean;
  adsEnabled: boolean;
  adBannerImageUrl: string | null;
  adBannerTitle: string | null;
  adBannerDescription: string | null;
  adBannerTargetUrl: string | null;
  maintenanceMode: boolean;
  maintenanceMessage: string;
}

const DEFAULT_CONFIG: PlatformConfigState = {
  logoUrl: null,
  logoSize: 40,
  isAppleAuthEnabled: true,
  adsEnabled: true,
  adBannerImageUrl: null,
  adBannerTitle: null,
  adBannerDescription: null,
  adBannerTargetUrl: null,
  maintenanceMode: false,
  maintenanceMessage: "",
};

const PlatformConfigContext = createContext<PlatformConfigState>(DEFAULT_CONFIG);

export function usePlatformConfig(): PlatformConfigState {
  return useContext(PlatformConfigContext);
}

interface PopupDoc {
  id: string;
  title: string;
  message: string;
  imageUrl?: string;
  actionButtonText?: string;
  actionUrl?: string;
  announcementType: string;
  updateVersion?: string;
  isForceUpdate: boolean;
  revision: number;
  activeDays: number;
  createdAtMs: number;
  expiresAtMs?: number;
  targetPlatform: string;
  targetLanguage: string;
  titles: Record<string, string>;
  messages: Record<string, string>;
  actionButtonTexts: Record<string, string>;
}

function resolveLocalizedMapValue(
  map: Record<string, string>,
  fallback: string,
  locale: string
): string {
  const candidates = [locale, "en", "tr"];
  for (const code of candidates) {
    const clean = code.toLowerCase().split(/[-_]/)[0];
    const v = map[clean];
    if (v && v.trim()) return v.trim();
  }
  return fallback;
}

export function PlatformChrome({ children }: { children: React.ReactNode }) {
  const pathname = usePathname();
  const { user, isAdmin } = useAuth();
  const { locale, t } = useI18n();
  const [config, setConfig] = useState<PlatformConfigState>(DEFAULT_CONFIG);
  const [activePopup, setActivePopup] = useState<PopupDoc | null>(null);
  const viewedPopupIdRef = useRef<string>("");

  useEffect(() => {
    const unsub = onSnapshot(
      doc(db, "app_config", "general"),
      (snap) => {
        if (!snap.exists()) return;
        const d = snap.data() as Record<string, unknown>;
        const rawLogo = d.logoUrl ? String(d.logoUrl) : "";
        setConfig({
          logoUrl: rawLogo.startsWith("http") ? rawLogo : null,
          logoSize: Number(d.logoSize || 40),
          isAppleAuthEnabled: d.isAppleAuthEnabled !== false,
          adsEnabled: d.adsEnabled !== false,
          adBannerImageUrl: d.adBannerImageUrl ? String(d.adBannerImageUrl) : null,
          adBannerTitle: d.adBannerTitle ? String(d.adBannerTitle) : null,
          adBannerDescription: d.adBannerDescription ? String(d.adBannerDescription) : null,
          adBannerTargetUrl: d.adBannerTargetUrl ? String(d.adBannerTargetUrl) : null,
          maintenanceMode: d.maintenanceMode === true,
          maintenanceMessage: String(d.maintenanceMessage || "").trim(),
        });
      },
      () => {
        // Keep defaults on listener error
      }
    );
    return () => unsub();
  }, []);

  useEffect(() => {
    let active = true;
    const loadPopup = async () => {
      try {
        const snap = await getDocs(
          query(collection(db, "app_popups"), where("isActive", "==", true))
        );
        if (!active || snap.empty) return;
        const now = Date.now();
        const docs: PopupDoc[] = snap.docs.map((d) => {
          const data = d.data() as Record<string, unknown>;
          const created =
            (data.createdAt as { toMillis?: () => number } | undefined)?.toMillis?.() ?? now;
          const expires =
            (data.expiresAt as { toMillis?: () => number } | undefined)?.toMillis?.() ??
            undefined;
          const toMap = (raw: unknown): Record<string, string> => {
            if (!raw || typeof raw !== "object") return {};
            const out: Record<string, string> = {};
            for (const [k, v] of Object.entries(raw as Record<string, unknown>)) {
              if (v != null && String(v).trim()) out[k] = String(v);
            }
            return out;
          };
          return {
            id: d.id,
            title: String(data.title || ""),
            message: String(data.message || ""),
            imageUrl: data.imageUrl ? String(data.imageUrl) : undefined,
            actionButtonText: data.actionButtonText
              ? String(data.actionButtonText)
              : undefined,
            actionUrl: data.actionUrl ? String(data.actionUrl) : undefined,
            announcementType: String(data.announcementType || "info"),
            updateVersion: data.updateVersion ? String(data.updateVersion) : undefined,
            isForceUpdate: data.isForceUpdate === true,
            revision: Number(data.revision || 1),
            activeDays: Number(data.activeDays ?? 7),
            createdAtMs: created,
            expiresAtMs: expires,
            targetPlatform: String(data.targetPlatform || "all").toLowerCase(),
            targetLanguage: String(data.targetLanguage || "all").toLowerCase(),
            titles: toMap(data.titles),
            messages: toMap(data.messages),
            actionButtonTexts: toMap(data.actionButtonTexts),
          };
        });

        // Sort newest first
        docs.sort((a, b) => b.createdAtMs - a.createdAtMs);

        for (const p of docs) {
          if (p.targetPlatform !== "all" && p.targetPlatform !== "web") continue;
          if (p.targetLanguage !== "all" && p.targetLanguage !== locale) continue;
          if (p.activeDays > 0 && p.expiresAtMs && p.expiresAtMs < now) continue;
          if (!p.isForceUpdate) {
            try {
              const seenKey = `codex_popup_dismissed_${p.id}_v${p.revision}`;
              if (localStorage.getItem(seenKey) === "1") continue;
            } catch {}
          }
          setActivePopup(p);
          break;
        }
      } catch {
        // Non-fatal if rules restrict or offline
      }
    };
    loadPopup();
    return () => {
      active = false;
    };
  }, [locale]);

  useEffect(() => {
    if (!activePopup || !user || viewedPopupIdRef.current === activePopup.id) return;
    viewedPopupIdRef.current = activePopup.id;
    updateDoc(doc(db, "app_popups", activePopup.id), {
      viewCount: increment(1),
    }).catch(() => {});
  }, [activePopup, user]);

  const dismissPopup = () => {
    if (!activePopup) return;
    if (!activePopup.isForceUpdate) {
      try {
        localStorage.setItem(
          `codex_popup_dismissed_${activePopup.id}_v${activePopup.revision}`,
          "1"
        );
      } catch {}
    }
    setActivePopup(null);
  };

  const trackClick = () => {
    if (!activePopup || !user) return;
    updateDoc(doc(db, "app_popups", activePopup.id), {
      clickCount: increment(1),
    }).catch(() => {});
  };

  const allowMaintenanceBypass =
    isAdmin || pathname === "/login" || pathname === "/verify-email";

  if (config.maintenanceMode && !allowMaintenanceBypass) {
    return (
      <PlatformConfigContext.Provider value={config}>
        <div className="min-h-screen w-full bg-canvas flex items-center justify-center p-6">
          <div className="folio-bento max-w-lg w-full p-8 text-center space-y-5">
            <div className="mx-auto h-14 w-14 rounded-2xl bg-[var(--signal-coral)]/12 border border-coral/35 flex items-center justify-center">
              <Wrench className="h-7 w-7 text-coral" />
            </div>
            <div className="space-y-2">
              <span className="folio-badge folio-badge-coral">CODEX</span>
              <h1 className="folio-display text-2xl sm:text-3xl font-extrabold text-ink-primary">
                {t("webAdminConfigMaintenanceMode", "Maintenance Mode")}
              </h1>
              <p className="text-sm text-ink-secondary leading-relaxed">
                {config.maintenanceMessage ||
                  t(
                    "webMaintenanceFallbackDesc",
                    "Codex is currently undergoing scheduled maintenance. Please check back shortly."
                  )}
              </p>
            </div>
            <div className="pt-2">
              <Link
                href="/login"
                className="folio-btn folio-btn-outline !text-xs"
              >
                {t("admin", "Admin")} {t("login", "Sign In")}
              </Link>
            </div>
          </div>
        </div>
      </PlatformConfigContext.Provider>
    );
  }

  const popupTitle = activePopup
    ? resolveLocalizedMapValue(activePopup.titles, activePopup.title, locale)
    : "";
  const popupMessage = activePopup
    ? resolveLocalizedMapValue(activePopup.messages, activePopup.message, locale)
    : "";
  const popupBtnLabel = activePopup
    ? resolveLocalizedMapValue(
        activePopup.actionButtonTexts,
        activePopup.actionButtonText ||
          (activePopup.announcementType === "update"
            ? t("updateNowButton", "Update Now")
            : t("view", "View")),
        locale
      )
    : "";

  return (
    <PlatformConfigContext.Provider value={config}>
      {children}

      {activePopup && (
        <div
          className="fixed inset-0 z-[90] flex items-center justify-center bg-black/60 backdrop-blur-sm p-4"
          role="dialog"
          aria-modal="true"
        >
          <div className="folio-bento w-full max-w-md overflow-hidden bg-card shadow-2xl animate-in fade-in zoom-in-95 duration-200">
            {sanitizeCoverUrl(activePopup.imageUrl) && (
              <div className="relative h-44 w-full bg-elevated overflow-hidden">
                <SafeImg
                  src={sanitizeCoverUrl(activePopup.imageUrl)}
                  alt={popupTitle}
                  className="h-full w-full object-cover"
                />
              </div>
            )}

            <div className="p-6 space-y-4">
              <div className="flex items-start justify-between gap-3">
                <div className="flex items-center gap-2.5">
                  <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-[var(--signal-coral)]/12 text-coral shrink-0">
                    {activePopup.announcementType === "update" ? (
                      <Sparkles className="h-4.5 w-4.5" />
                    ) : (
                      <Megaphone className="h-4.5 w-4.5" />
                    )}
                  </div>
                  <div className="min-w-0">
                    <h2 className="folio-display text-lg font-bold text-ink-primary leading-snug">
                      {popupTitle}
                    </h2>
                    {activePopup.updateVersion && (
                      <span className="folio-mono text-[10px] font-bold uppercase text-coral">
                        v{activePopup.updateVersion}
                      </span>
                    )}
                  </div>
                </div>
                {!activePopup.isForceUpdate && (
                  <button
                    type="button"
                    onClick={dismissPopup}
                    aria-label={t("close", "Close")}
                    className="h-8 w-8 rounded-lg border border-border-subtle flex items-center justify-center text-ink-muted hover:text-ink-primary cursor-pointer"
                  >
                    <X className="h-4 w-4" />
                  </button>
                )}
              </div>

              {popupMessage && (
                <p className="text-sm text-ink-secondary whitespace-pre-line leading-relaxed">
                  {popupMessage}
                </p>
              )}

              <div className="flex items-center justify-end gap-2 pt-2">
                {!activePopup.isForceUpdate && (
                  <button
                    type="button"
                    onClick={dismissPopup}
                    className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
                  >
                    {t("updateLaterButton", "Later")}
                  </button>
                )}
                {activePopup.actionUrl ? (
                  <a
                    href={activePopup.actionUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    onClick={() => {
                      trackClick();
                      if (!activePopup.isForceUpdate) dismissPopup();
                    }}
                    className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs inline-flex items-center gap-1.5"
                  >
                    <span>{popupBtnLabel}</span>
                    <ArrowUpRight className="h-3.5 w-3.5" />
                  </a>
                ) : (
                  <button
                    type="button"
                    onClick={dismissPopup}
                    className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
                  >
                    {t("close", "Close")}
                  </button>
                )}
              </div>
            </div>
          </div>
        </div>
      )}
    </PlatformConfigContext.Provider>
  );
}
