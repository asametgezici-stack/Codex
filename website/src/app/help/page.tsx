import type { Metadata } from "next";
import React, { Suspense } from "react";
import { HelpAndLiveSupportClient } from "@/components/support/HelpAndLiveSupportClient";
import { SITE_URL } from "@/lib/firebase-config";

export const metadata: Metadata = {
  title: "Help & Live Support",
  description:
    "Categorized Codex Help Center, 36+ platform guides, and live specialist support.",
  alternates: { canonical: `${SITE_URL}/help` },
};

export default function HelpPage() {
  return (
    <Suspense
      fallback={
        <div className="mx-auto max-w-[1200px] px-4 py-12">
          <div className="h-44 rounded-[24px] bg-elevated animate-pulse" />
        </div>
      }
    >
      <HelpAndLiveSupportClient />
    </Suspense>
  );
}
