"use client";

import React, { Suspense, useEffect, useRef } from "react";
import Script from "next/script";
import { usePathname, useSearchParams } from "next/navigation";
import { firebaseConfig } from "@/lib/firebase-config";

const GA_MEASUREMENT_ID = firebaseConfig.measurementId;

declare global {
  interface Window {
    dataLayer?: unknown[];
    gtag?: (...args: unknown[]) => void;
  }
}

function GaRouteTracker() {
  const pathname = usePathname();
  const searchParams = useSearchParams();
  const lastTrackedRef = useRef<string>("");
  const isFirstMountRef = useRef<boolean>(true);

  useEffect(() => {
    if (!GA_MEASUREMENT_ID || typeof window === "undefined") return;
    const qs = searchParams?.toString() || "";
    const pagePath = qs ? `${pathname}?${qs}` : pathname;

    // Initial page_view is emitted automatically by the official gtag('config') snippet below.
    if (isFirstMountRef.current) {
      isFirstMountRef.current = false;
      lastTrackedRef.current = pagePath;
      return;
    }

    if (lastTrackedRef.current === pagePath) return;
    lastTrackedRef.current = pagePath;

    if (typeof window.gtag === "function") {
      window.gtag("event", "page_view", {
        page_path: pagePath,
        page_location: window.location.href,
        page_title: document.title,
        send_to: GA_MEASUREMENT_ID,
      });
    }
  }, [pathname, searchParams]);

  return null;
}

export function GoogleAnalyticsTracker() {
  if (!GA_MEASUREMENT_ID) return null;

  return (
    <>
      <Script
        id="codex-ga4-loader"
        src={`https://www.googletagmanager.com/gtag/js?id=${GA_MEASUREMENT_ID}`}
        strategy="afterInteractive"
      />
      <Script id="codex-ga4-init" strategy="afterInteractive">
        {`
          window.dataLayer = window.dataLayer || [];
          function gtag(){dataLayer.push(arguments);}
          window.gtag = gtag;
          gtag('js', new Date());
          gtag('config', '${GA_MEASUREMENT_ID}');
        `}
      </Script>
      <Suspense fallback={null}>
        <GaRouteTracker />
      </Suspense>
    </>
  );
}
