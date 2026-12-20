"use client";

import React, { useEffect, useRef, useState } from "react";
import { collection, onSnapshot, query, where } from "firebase/firestore";
import { Quote, Sparkles } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { QuoteStudioPanel } from "@/components/studio/QuoteStudioPanel";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { getAuthorNameDisplay, getStoryTitleDisplay } from "@/lib/i18n/helpers";

interface MyStoryChoice {
  id: string;
  title: string;
  authorName: string;
  coverUrl: string;
}

export default function QuoteStudioPage() {
  const { user, profile } = useAuth();
  const { t } = useI18n();
  const [myStories, setMyStories] = useState<MyStoryChoice[]>([]);
  const [toast, setToast] = useState<{ msg: string; ok: boolean } | null>(null);
  const toastTimer = useRef<ReturnType<typeof setTimeout> | null>(null);

  const authorName = getAuthorNameDisplay(
    profile?.name || user?.displayName || "",
    t
  );

  const showToast = (msg: string, ok: boolean) => {
    if (toastTimer.current) clearTimeout(toastTimer.current);
    setToast({ msg, ok });
    toastTimer.current = setTimeout(() => setToast(null), 3200);
  };

  useEffect(() => {
    return () => {
      if (toastTimer.current) clearTimeout(toastTimer.current);
    };
  }, []);

  useEffect(() => {
    if (!user?.uid) return;
    let active = true;
    import("firebase/firestore").then(({ getDocs, limit }) => {
      getDocs(
        query(collection(db, "stories"), where("authorId", "==", user.uid), limit(40))
      )
        .then((snap) => {
          if (!active) return;
          const list: MyStoryChoice[] = snap.docs.map((d) => {
            const data = d.data() as Record<string, unknown>;
            return {
              id: d.id,
              title: getStoryTitleDisplay(String(data.title || ""), t),
              authorName: getAuthorNameDisplay(
                String(data.authorName || authorName),
                t
              ),
              coverUrl: sanitizeCoverUrl(data.coverUrl || data.img),
            };
          });
          setMyStories(list);
        })
        .catch(() => {});
    });
    return () => {
      active = false;
    };
  }, [user?.uid, authorName, t]);

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Editorial Contrast Header */}
      <section className="folio-dark-stage p-6 sm:p-8">
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-20 -right-16 h-60 w-60 rounded-full bg-[#FF623D]/20 blur-3xl"
        />
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -bottom-24 -left-16 h-56 w-56 rounded-full bg-[#3FA7B8]/18 blur-3xl"
        />
        <div className="relative z-10 flex flex-wrap items-center justify-between gap-4">
          <div className="space-y-2 max-w-2xl">
            <span className="inline-flex items-center gap-1.5 rounded-[7px] bg-[#FF623D] px-2.5 py-1 folio-mono text-[10px] font-extrabold uppercase tracking-wider text-white">
              <Sparkles className="h-3 w-3" />
              {t("webQuoteStudioUpper", "QUOTE STUDIO")}
            </span>
            <h1 className="folio-display text-2xl sm:text-3xl font-extrabold text-white tracking-tight">
              {t("quoteStudioTitle", "Quote Studio")}
            </h1>
            <p className="text-sm text-white/75 leading-relaxed">
              {t(
                "quoteStudioSubtitle",
                "Design and share atmospheric quote cards from any story on Codex."
              )}
            </p>
          </div>
          <div className="hidden sm:flex h-14 w-14 rounded-2xl bg-white/10 border border-white/15 items-center justify-center shrink-0">
            <Quote className="h-7 w-7 text-[#FF623D]" />
          </div>
        </div>
      </section>

      <QuoteStudioPanel
        stories={myStories}
        authorName={authorName}
        onToast={showToast}
      />

      {toast && (
        <div
          className="fixed bottom-6 left-1/2 z-[70] -translate-x-1/2 rounded-[14px] px-5 py-3 text-sm font-semibold text-white shadow-lg"
          style={{
            backgroundColor: toast.ok
              ? "var(--status-success)"
              : "var(--status-danger)",
          }}
          role="status"
        >
          {toast.msg}
        </div>
      )}
    </div>
  );
}
