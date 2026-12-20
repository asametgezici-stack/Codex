"use client";

import React, { useEffect, useMemo, useState } from "react";
import {
  Bell,
  ExternalLink,
  Languages,
  Megaphone,
  Newspaper,
  Pin,
  Rocket,
  Share2,
  Sparkles,
  X,
} from "lucide-react";
import { useI18n } from "@/components/LocaleProvider";

export interface WebPlatformAnnouncement {
  id: string;
  title: string;
  body: string;
  sourceLang: string;
  category: "update" | "feature" | "news" | "maintenance";
  versionTag?: string;
  imageUrl?: string;
  actionUrl?: string;
  actionLabel?: string;
  titles: Record<string, string>;
  bodies: Record<string, string>;
  actionLabels: Record<string, string>;
  isPinned: boolean;
  createdAtMs: number;
}

const LAST_SEEN_KEY = "codex_updates_last_seen_ms";

function resolveLocalized(
  map: Record<string, string>,
  fallback: string,
  locale: string,
  sourceLang: string
): { text: string; translated: boolean } {
  const norm = locale.trim().toLowerCase().split(/[-_]/)[0] || "en";
  if (map[norm] && map[norm].trim()) {
    return { text: map[norm].trim(), translated: norm !== sourceLang };
  }
  if (map.en && map.en.trim()) {
    return { text: map.en.trim(), translated: "en" !== sourceLang };
  }
  if (map[sourceLang] && map[sourceLang].trim()) {
    return { text: map[sourceLang].trim(), translated: false };
  }
  if (map.tr && map.tr.trim()) {
    return { text: map.tr.trim(), translated: false };
  }
  return { text: fallback, translated: false };
}

export function UpdatesFeedClient({
  items,
}: {
  items: WebPlatformAnnouncement[];
}) {
  const { locale, t } = useI18n();
  const [category, setCategory] = useState<string>("all");
  const [selected, setSelected] = useState<WebPlatformAnnouncement | null>(null);
  const [baselineSeenMs, setBaselineSeenMs] = useState<number>(0);

  useEffect(() => {
    try {
      const prev = Number(window.localStorage.getItem(LAST_SEEN_KEY) || "0") || 0;
      setBaselineSeenMs(prev);
      const latestMs = items.reduce(
        (max, item) => Math.max(max, item.createdAtMs),
        Date.now()
      );
      window.localStorage.setItem(LAST_SEEN_KEY, String(latestMs));
      window.dispatchEvent(new CustomEvent("codex-updates-read"));
    } catch {
      // ignore storage errors
    }
  }, [items]);

  const filtered = useMemo(() => {
    if (category === "all") return items;
    return items.filter((item) => item.category === category);
  }, [items, category]);

  const unreadCount = useMemo(
    () => items.filter((item) => item.createdAtMs > baselineSeenMs).length,
    [items, baselineSeenMs]
  );

  const categoryMeta = (cat: string) => {
    switch (cat) {
      case "update":
        return {
          label: t("updatesCategoryUpdate", "Update"),
          icon: Rocket,
          cls: "bg-coral/15 text-coral border-coral/30",
        };
      case "feature":
        return {
          label: t("updatesCategoryFeature", "New Feature"),
          icon: Sparkles,
          cls: "bg-petrol/15 text-petrol border-petrol/30",
        };
      case "news":
        return {
          label: t("updatesCategoryNews", "News"),
          icon: Newspaper,
          cls: "bg-amber-500/15 text-amber-600 dark:text-amber-400 border-amber-500/30",
        };
      default:
        return {
          label: t("updatesCategoryMaintenance", "Notice"),
          icon: Megaphone,
          cls: "bg-elevated text-ink-secondary border-border-subtle",
        };
    }
  };

  const formatDate = (ms: number) => {
    try {
      return new Intl.DateTimeFormat(locale || "en", {
        year: "numeric",
        month: "short",
        day: "numeric",
      }).format(new Date(ms));
    } catch {
      return new Date(ms).toISOString().slice(0, 10);
    }
  };

  const handleShare = async (item: WebPlatformAnnouncement) => {
    const title = resolveLocalized(item.titles, item.title, locale, item.sourceLang).text;
    const body = resolveLocalized(item.bodies, item.body, locale, item.sourceLang).text;
    const shareText = `${title}\n\n${body}\n\nhttps://codexstories.com/updates`;
    try {
      if (navigator.share) {
        await navigator.share({ title, text: shareText, url: "https://codexstories.com/updates" });
      } else if (navigator.clipboard) {
        await navigator.clipboard.writeText(shareText);
      }
    } catch {
      // ignore cancel
    }
  };

  return (
    <div className="mx-auto max-w-4xl px-4 py-6 sm:py-8 space-y-6">
      {/* Kinetic Folio Editorial Masthead */}
      <section className="rounded-[22px] bg-ink-primary text-canvas p-6 sm:p-8 border border-border-subtle shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <span className="inline-flex items-center gap-1.5 rounded-full bg-[var(--signal-coral)] px-3 py-1 folio-mono text-[10px] font-extrabold uppercase tracking-wider text-white">
            <Bell className="h-3 w-3" />
            {t("updatesTitle", "Updates & News")}
          </span>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-white/10 px-3 py-1 folio-mono text-[10px] font-bold uppercase text-canvas/90">
            <Languages className="h-3 w-3" />
            {(locale || "en").toUpperCase()}
          </span>
        </div>
        <h1 className="folio-display text-2xl sm:text-3xl font-extrabold tracking-tight mt-4">
          {t("updatesAndNews", "Updates & News")}
        </h1>
        <p className="text-sm text-canvas/75 mt-1.5 max-w-2xl">
          {t(
            "updatesAndNewsSubtitle",
            "Platform changelog, releases and official announcements"
          )}
        </p>
        {unreadCount > 0 && (
          <div className="mt-4 inline-flex items-center gap-2 rounded-full border border-coral/40 bg-coral/20 px-3 py-1 folio-mono text-[11px] font-bold text-white">
            <span className="h-2 w-2 rounded-full bg-coral" />
            {unreadCount} {t("updatesNewBadge", "NEW")}
          </div>
        )}
      </section>

      {/* Category Filter Strip */}
      <div className="flex flex-wrap gap-2">
        {[
          { key: "all", label: t("updatesFilterAll", "All") },
          { key: "update", label: t("updatesCategoryUpdate", "Update") },
          { key: "feature", label: t("updatesCategoryFeature", "New Feature") },
          { key: "news", label: t("updatesCategoryNews", "News") },
          { key: "maintenance", label: t("updatesCategoryMaintenance", "Notice") },
        ].map((chip) => {
          const active = category === chip.key;
          return (
            <button
              key={chip.key}
              type="button"
              onClick={() => setCategory(chip.key)}
              className={`rounded-[14px] px-4 py-2 text-xs font-bold border transition-all cursor-pointer ${
                active
                  ? "bg-ink-primary text-canvas border-ink-primary"
                  : "bg-card text-ink-primary border-border-subtle hover:bg-elevated"
              }`}
            >
              {chip.label}
            </button>
          );
        })}
      </div>

      {/* Feed Cards */}
      {filtered.length === 0 ? (
        <div className="folio-bento p-10 text-center space-y-3">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-coral/15 text-coral">
            <Megaphone className="h-6 w-6" />
          </div>
          <h2 className="folio-display text-lg font-bold">
            {t("updatesEmptyTitle", "You are all caught up")}
          </h2>
          <p className="text-sm text-ink-secondary max-w-md mx-auto">
            {t(
              "updatesEmptySubtitle",
              "New platform updates, features, and official announcements will appear here."
            )}
          </p>
        </div>
      ) : (
        <div className="space-y-4">
          {filtered.map((item) => {
            const meta = categoryMeta(item.category);
            const Icon = meta.icon;
            const resolvedTitle = resolveLocalized(
              item.titles,
              item.title,
              locale,
              item.sourceLang
            );
            const resolvedBody = resolveLocalized(
              item.bodies,
              item.body,
              locale,
              item.sourceLang
            );
            const isNew = item.createdAtMs > baselineSeenMs;

            return (
              <article
                key={item.id}
                onClick={() => setSelected(item)}
                className={`folio-bento p-5 sm:p-6 cursor-pointer transition-all hover:border-coral/50 ${
                  isNew ? "border-coral/50" : ""
                }`}
              >
                <div className="flex flex-wrap items-center gap-2">
                  <span
                    className={`inline-flex items-center gap-1.5 rounded-full border px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase ${meta.cls}`}
                  >
                    <Icon className="h-3 w-3" />
                    {meta.label}
                  </span>
                  {item.versionTag && (
                    <span className="rounded-full border border-border-subtle bg-elevated px-2.5 py-0.5 folio-mono text-[10px] font-bold text-ink-primary">
                      {item.versionTag}
                    </span>
                  )}
                  {item.isPinned && (
                    <Pin className="h-3.5 w-3.5 text-amber-500" />
                  )}
                  <div className="ms-auto flex items-center gap-2">
                    {isNew && (
                      <span className="rounded-full bg-[var(--signal-coral)] px-2 py-0.5 folio-mono text-[9px] font-extrabold uppercase text-white">
                        {t("updatesNewBadge", "NEW")}
                      </span>
                    )}
                    <time className="folio-mono text-[11px] text-ink-muted">
                      {formatDate(item.createdAtMs)}
                    </time>
                  </div>
                </div>

                {item.imageUrl && item.imageUrl.startsWith("http") && (
                  <div className="mt-4 overflow-hidden rounded-[14px] border border-border-subtle aspect-[16/8]">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img
                      src={item.imageUrl}
                      alt={resolvedTitle.text}
                      className="h-full w-full object-cover"
                    />
                  </div>
                )}

                <h2 className="folio-display text-lg sm:text-xl font-extrabold text-ink-primary mt-3">
                  {resolvedTitle.text}
                </h2>
                <p className="text-sm text-ink-secondary mt-2 line-clamp-3 whitespace-pre-line leading-relaxed">
                  {resolvedBody.text}
                </p>

                <div className="mt-4 flex items-center justify-between text-xs">
                  {resolvedTitle.translated ? (
                    <span className="inline-flex items-center gap-1 folio-mono text-[10px] text-petrol font-semibold">
                      <Languages className="h-3 w-3" />
                      {t("updatesAutoTranslatedHint", "Auto-translated for your language")}
                    </span>
                  ) : (
                    <span />
                  )}
                  <span className="folio-mono font-bold text-coral">
                    {t("popupInspectNow", "Inspect")} →
                  </span>
                </div>
              </article>
            );
          })}
        </div>
      )}

      {/* Editorial Reading Modal */}
      {selected && (() => {
        const meta = categoryMeta(selected.category);
        const resolvedTitle = resolveLocalized(
          selected.titles,
          selected.title,
          locale,
          selected.sourceLang
        );
        const resolvedBody = resolveLocalized(
          selected.bodies,
          selected.body,
          locale,
          selected.sourceLang
        );
        const resolvedAction = selected.actionLabel
          ? resolveLocalized(
              selected.actionLabels,
              selected.actionLabel,
              locale,
              selected.sourceLang
            ).text
          : t("popupInspectNow", "Inspect");

        return (
          <div
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm"
            onClick={() => setSelected(null)}
          >
            <div
              className="folio-bento w-full max-w-2xl max-h-[85vh] flex flex-col overflow-hidden"
              onClick={(e) => e.stopPropagation()}
            >
              <div className="flex items-center justify-between gap-3 border-b border-border-subtle px-5 py-4">
                <div className="flex items-center gap-2">
                  <span
                    className={`inline-flex items-center gap-1 rounded-full border px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase ${meta.cls}`}
                  >
                    {meta.label}
                  </span>
                  {selected.versionTag && (
                    <span className="rounded-full border border-border-subtle bg-elevated px-2.5 py-0.5 folio-mono text-[10px] font-bold">
                      {selected.versionTag}
                    </span>
                  )}
                </div>
                <div className="flex items-center gap-2">
                  <button
                    type="button"
                    onClick={() => handleShare(selected)}
                    className="rounded-lg border border-border-subtle p-2 hover:bg-elevated cursor-pointer"
                    aria-label="Share"
                  >
                    <Share2 className="h-4 w-4" />
                  </button>
                  <button
                    type="button"
                    onClick={() => setSelected(null)}
                    className="rounded-lg border border-border-subtle p-2 hover:bg-elevated cursor-pointer"
                    aria-label="Close"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              </div>

              <div className="flex-1 overflow-y-auto p-6 space-y-4">
                <div className="folio-mono text-[11px] text-ink-muted">
                  {formatDate(selected.createdAtMs)}
                </div>
                <h2 className="folio-display text-2xl font-extrabold text-ink-primary">
                  {resolvedTitle.text}
                </h2>
                {selected.imageUrl && selected.imageUrl.startsWith("http") && (
                  <div className="overflow-hidden rounded-[14px] border border-border-subtle">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img
                      src={selected.imageUrl}
                      alt={resolvedTitle.text}
                      className="w-full object-cover max-h-72"
                    />
                  </div>
                )}
                <div className="rounded-[16px] border border-border-subtle bg-elevated/40 p-5 text-sm text-ink-primary whitespace-pre-line leading-relaxed">
                  {resolvedBody.text}
                </div>
                {selected.actionUrl && selected.actionUrl.startsWith("http") && (
                  <a
                    href={selected.actionUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="folio-btn folio-btn-coral inline-flex items-center gap-2 !text-xs"
                  >
                    <span>{resolvedAction}</span>
                    <ExternalLink className="h-3.5 w-3.5" />
                  </a>
                )}
              </div>
            </div>
          </div>
        );
      })()}
    </div>
  );
}
