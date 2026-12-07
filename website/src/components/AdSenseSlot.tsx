"use client";

import React, { useEffect, useRef, useState } from "react";
import { doc, getDoc } from "firebase/firestore";
import { db } from "@/lib/firebase-client";
import { isActivePremiumUser } from "@/lib/auth-helpers";
import { useAuth } from "./AuthProvider";
import { SafeImg } from "./SafeImg";
import { useI18n } from "./LocaleProvider";

export const ADSENSE_CLIENT_ID = "ca-pub-4348464336484193";

declare global {
  interface Window {
    adsbygoogle?: unknown[];
  }
}

interface GeneralAdConfig {
  adsEnabled?: boolean;
  adBannerTitle?: string;
  adBannerDescription?: string;
  adBannerImageUrl?: string;
  adBannerTargetUrl?: string;
}

let cachedAdConfig: GeneralAdConfig | null = null;
let cachedAt = 0;
let inFlightAdFetch: Promise<GeneralAdConfig> | null = null;

function fetchGeneralAdConfig(): Promise<GeneralAdConfig> {
  const now = Date.now();
  if (cachedAdConfig && now - cachedAt < 10 * 60 * 1000) {
    return Promise.resolve(cachedAdConfig);
  }
  if (inFlightAdFetch) return inFlightAdFetch;

  inFlightAdFetch = getDoc(doc(db, "app_config", "general"))
    .then((snap) => {
      const data = snap.exists() ? (snap.data() as GeneralAdConfig) : {};
      cachedAdConfig = data;
      cachedAt = Date.now();
      return data;
    })
    .catch(() => cachedAdConfig || {})
    .finally(() => {
      inFlightAdFetch = null;
    });

  return inFlightAdFetch;
}

interface AdSenseSlotProps {
  variant?: "banner" | "sidebar" | "inline" | "card";
  slotId?: string;
  className?: string;
}

export function AdSenseScriptGate() {
  const { user, profile, loading: authLoading } = useAuth();
  const [adsEnabled, setAdsEnabled] = useState<boolean>(
    () => cachedAdConfig?.adsEnabled !== false
  );

  useEffect(() => {
    let active = true;
    fetchGeneralAdConfig().then((cfg) => {
      if (active) setAdsEnabled(cfg.adsEnabled !== false);
    });
    return () => {
      active = false;
    };
  }, []);

  const isSubscriber = isActivePremiumUser(profile);
  const awaitingAuthProfile = authLoading || (Boolean(user) && profile === null);
  const shouldLoadScript = adsEnabled && !awaitingAuthProfile && !isSubscriber;

  useEffect(() => {
    if (!shouldLoadScript || typeof document === "undefined") return;
    const scriptId = "codex-adsense-script";
    if (document.getElementById(scriptId)) return;
    const script = document.createElement("script");
    script.id = scriptId;
    script.async = true;
    script.crossOrigin = "anonymous";
    script.src = `https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=${ADSENSE_CLIENT_ID}`;
    document.head.appendChild(script);
  }, [shouldLoadScript]);

  return null;
}

export function AdSenseSlot({
  variant = "banner",
  slotId,
  className = "",
}: AdSenseSlotProps) {
  const { user, profile, loading: authLoading } = useAuth();
  const { t } = useI18n();
  const [adConfig, setAdConfig] = useState<GeneralAdConfig>(
    () => cachedAdConfig || { adsEnabled: true }
  );
  const pushedRef = useRef(false);

  useEffect(() => {
    let active = true;
    fetchGeneralAdConfig().then((cfg) => {
      if (active) setAdConfig(cfg);
    });
    return () => {
      active = false;
    };
  }, []);

  const isSubscriber = isActivePremiumUser(profile);
  const awaitingAuthProfile = authLoading || (Boolean(user) && profile === null);
  const shouldShowAds =
    adConfig.adsEnabled !== false && !awaitingAuthProfile && !isSubscriber;

  useEffect(() => {
    if (!shouldShowAds) {
      pushedRef.current = false;
      return;
    }
    if (pushedRef.current || typeof window === "undefined") {
      return;
    }
    pushedRef.current = true;
    try {
      (window.adsbygoogle = window.adsbygoogle || []).push({});
    } catch {
      // Ignore AdSense initialization errors cleanly
    }
  }, [shouldShowAds]);

  if (!shouldShowAds) {
    return null;
  }

  const format =
    variant === "sidebar"
      ? "rectangle"
      : variant === "card"
        ? "fluid"
        : variant === "inline"
          ? "fluid"
          : "horizontal";

  const promoTitle = adConfig.adBannerTitle?.trim();
  const promoDesc = adConfig.adBannerDescription?.trim();
  const promoImg = adConfig.adBannerImageUrl?.trim();
  const promoTarget = adConfig.adBannerTargetUrl?.trim();

  if (variant === "card") {
    return (
      <aside
        aria-label={t("sponsorluIcerik", "Sponsored Content")}
        className={`folio-bento p-2.5 flex flex-col justify-between gap-2 overflow-hidden h-full ${className}`}
      >
        <div className="relative aspect-[2/3] w-full overflow-hidden rounded-[12px] border border-border-subtle bg-canvas/80 p-2 flex flex-col justify-center">
          <ins
            className="adsbygoogle block w-full h-full"
            style={{ display: "block", width: "100%", height: "100%", overflow: "hidden" }}
            data-ad-client={ADSENSE_CLIENT_ID}
            {...(slotId ? { "data-ad-slot": slotId } : {})}
            data-ad-format={format}
          />
          {promoTitle && promoTarget && (
            <a
              href={promoTarget}
              target="_blank"
              rel="noopener noreferrer sponsored"
              className="mt-1.5 flex flex-col gap-1.5 rounded-[10px] border border-border-subtle bg-card p-2 hover:border-coral transition-colors"
            >
              {promoImg && (
                <SafeImg
                  src={promoImg}
                  alt={promoTitle}
                  className="h-20 w-full rounded-[8px] object-cover"
                />
              )}
              <div className="text-xs font-bold text-ink-primary line-clamp-1">
                {promoTitle}
              </div>
              {promoDesc && (
                <div className="text-[10px] text-ink-secondary line-clamp-2">
                  {promoDesc}
                </div>
              )}
            </a>
          )}
        </div>
        <div className="flex items-center justify-between px-0.5 pt-0.5">
          <span className="folio-mono text-[10px] tracking-wider text-ink-muted uppercase">
            {t("sponsorlu", "Sponsored")}
          </span>
        </div>
      </aside>
    );
  }

  const containerClass =
    variant === "banner"
      ? "folio-bento mx-auto w-full max-w-[760px] px-3.5 py-2 overflow-hidden"
      : variant === "sidebar"
        ? "folio-bento w-full p-2.5 overflow-hidden"
        : "folio-bento px-4 py-3 overflow-hidden";

  const insStyle: React.CSSProperties =
    variant === "banner"
      ? { display: "block", width: "100%", height: "72px", maxHeight: "90px", overflow: "hidden" }
      : variant === "sidebar"
        ? { display: "block", width: "100%", height: "110px", maxHeight: "140px", overflow: "hidden" }
        : { display: "block", width: "100%", height: "76px", maxHeight: "96px", overflow: "hidden" };

  return (
    <aside
      aria-label={t("webAdArea", "Ad Space")}
      className={`${containerClass} flex flex-col justify-center ${className}`}
    >
      <div className="flex items-center justify-between gap-2 pb-1">
        <span className="folio-mono text-[10px] tracking-wider text-ink-muted uppercase">
          {t("webAdSponsoredUpper", "AD / SPONSORED")}
        </span>
      </div>

      <ins
        className="adsbygoogle block w-full"
        style={insStyle}
        data-ad-client={ADSENSE_CLIENT_ID}
        {...(slotId ? { "data-ad-slot": slotId } : {})}
        data-ad-format={format}
      />

      {promoTitle && promoTarget && (
        <a
          href={promoTarget}
          target="_blank"
          rel="noopener noreferrer sponsored"
          className="mt-1.5 flex items-center gap-3 rounded-[10px] border border-border-subtle bg-canvas p-2 hover:border-coral transition-colors"
        >
          {promoImg && (
            <SafeImg
              src={promoImg}
              alt={promoTitle}
              className="h-10 w-10 rounded-[8px] object-cover shrink-0"
            />
          )}
          <div className="min-w-0">
            <div className="text-xs font-bold text-ink-primary truncate">
              {promoTitle}
            </div>
            {promoDesc && (
              <div className="text-[11px] text-ink-secondary line-clamp-1">
                {promoDesc}
              </div>
            )}
          </div>
        </a>
      )}
    </aside>
  );
}
