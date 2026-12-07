"use client";

import React, { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  collection,
  getDocs,
  limit,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import {
  ArrowRight,
  Loader2,
  User as UserIcon,
  Users,
} from "lucide-react";
import { db } from "@/lib/firebase-client";
import { isActivePremiumUser, isPioneerMember } from "@/lib/auth-helpers";
import { formatCompactNumber, sanitizeCoverUrl } from "@/lib/content-parser";
import { getAuthorNameDisplay } from "@/lib/i18n/helpers";
import type { AuthorSearchResult } from "@/lib/public-data";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { UserBadges } from "./UserBadges";

function trLower(input: string): string {
  return input
    .trim()
    .replace(/İ/g, "i")
    .replace(/I/g, "ı")
    .toLowerCase()
    .replace(/\u0307/g, "");
}

function foldText(input: string): string {
  return trLower(input)
    .replace(/ı/g, "i")
    .replace(/ş/g, "s")
    .replace(/ğ/g, "g")
    .replace(/ü/g, "u")
    .replace(/ö/g, "o")
    .replace(/ç/g, "c")
    .replace(/â/g, "a")
    .replace(/î/g, "i")
    .replace(/û/g, "u");
}

function scoreClientUser(u: AuthorSearchResult, qFold: string): number {
  if (!qFold) return 1;
  const nameFold = foldText(u.name);
  const userFold = foldText(u.username.replace(/^@+/, ""));
  if (!nameFold && !userFold) return 0;

  let score = 0;
  if (userFold && userFold === qFold) {
    score = 140;
  } else if (nameFold && nameFold === qFold) {
    score = 130;
  } else if (userFold && userFold.startsWith(qFold)) {
    score = 95;
  } else if (nameFold && nameFold.startsWith(qFold)) {
    score = 85;
  } else if (nameFold.split(/[\s._-]+/).some((w) => w.startsWith(qFold))) {
    score = 60;
  } else if (userFold && userFold.includes(qFold)) {
    score = 45;
  } else if (nameFold && nameFold.includes(qFold)) {
    score = 40;
  }

  if (score === 0) return 0;
  if (u.isVerified) score += 8;
  if (u.isFounder) score += 4;
  if (u.followersCount > 0) score += Math.min(5, Math.floor(Math.log10(u.followersCount + 1)));
  return score;
}

function mapDocToAuthor(
  uid: string,
  d: Record<string, unknown>,
  prev?: AuthorSearchResult
): AuthorSearchResult | null {
  if (!uid || d.isDeleted === true || d.deleted === true) return null;
  const name = String(d.name || d.displayName || "").trim();
  const username = String(d.username || "").trim().replace(/^@+/, "");
  if (!name && !username) return null;
  const stats =
    d.stats && typeof d.stats === "object"
      ? (d.stats as Record<string, unknown>)
      : {};
  const rawJoinIdx = Number(d.joinIndex);
  const joinIndex =
    Number.isFinite(rawJoinIdx) && rawJoinIdx > 0
      ? rawJoinIdx
      : prev?.joinIndex;

  return {
    uid,
    name: name || prev?.name || username,
    username: username || prev?.username || "",
    profilePic:
      sanitizeCoverUrl(d.profilePic || d.photoURL) || prev?.profilePic || "",
    isVerified: Boolean(d.isVerified) || Boolean(prev?.isVerified),
    isFounder:
      isPioneerMember({ isFounder: d.isFounder, joinIndex }) ||
      Boolean(prev?.isFounder),
    isPremium: isActivePremiumUser(d) || Boolean(prev?.isPremium),
    joinIndex,
    followersCount: Math.max(
      prev?.followersCount || 0,
      Number(d.followerCount ?? d.followers ?? stats.followers ?? 0) || 0
    ),
    totalViews: Math.max(
      prev?.totalViews || 0,
      Number(d.totalViews ?? stats.totalViews ?? 0) || 0
    ),
  };
}

interface ExploreUsersSearchClientProps {
  queryText: string;
  initialAuthors: AuthorSearchResult[];
  variant: "inline" | "full";
}

export function ExploreUsersSearchClient({
  queryText,
  initialAuthors,
  variant,
}: ExploreUsersSearchClientProps) {
  const { user, loading: authLoading } = useAuth();
  const { t } = useI18n();
  const [clientUsers, setClientUsers] = useState<AuthorSearchResult[]>([]);
  const [searching, setSearching] = useState(false);

  const cleanNoAt = queryText.trim().replace(/^@+/, "").trim();
  const qLower = trLower(cleanNoAt);
  const qFold = foldText(cleanNoAt);

  useEffect(() => {
    if (authLoading) return;
    if (variant === "inline" && !qFold) return;

    let cancelled = false;
    const runSearch = async () => {
      setSearching(true);
      const merged = new Map<string, AuthorSearchResult>();

      const ingestSnap = (
        docs: Array<{ id: string; data: () => Record<string, unknown> }>,
        preferPrimary: boolean
      ) => {
        for (const docSnap of docs) {
          const prev = merged.get(docSnap.id);
          const mapped = mapDocToAuthor(
            docSnap.id,
            docSnap.data(),
            preferPrimary ? prev : undefined
          );
          if (!mapped) continue;
          if (!prev || preferPrimary) {
            merged.set(docSnap.id, mapped);
          } else {
            merged.set(docSnap.id, {
              ...mapped,
              ...prev,
              username: prev.username || mapped.username,
              profilePic: prev.profilePic || mapped.profilePic,
              followersCount: Math.max(prev.followersCount, mapped.followersCount),
              totalViews: Math.max(prev.totalViews, mapped.totalViews),
            });
          }
        }
      };

      const safeQuery = async (qRef: ReturnType<typeof query>) => {
        try {
          const snap = await getDocs(qRef);
          return snap.docs.map((d) => ({
            id: d.id,
            data: () => d.data() as Record<string, unknown>,
          }));
        } catch {
          return [];
        }
      };

      const tasks: Promise<void>[] = [];

      // Signed-in users can directly query `users` (finds readers, new signups, 0-view accounts!)
      if (user?.uid) {
        const usersCol = collection(db, "users");
        if (qLower) {
          tasks.push(
            safeQuery(
              query(
                usersCol,
                orderBy("name_lowercase"),
                where("name_lowercase", ">=", qLower),
                where("name_lowercase", "<", `${qLower}\uf8ff`),
                limit(25)
              )
            ).then((docs) => ingestSnap(docs, true))
          );
          tasks.push(
            safeQuery(
              query(
                usersCol,
                orderBy("username"),
                where("username", ">=", cleanNoAt),
                where("username", "<", `${cleanNoAt}\uf8ff`),
                limit(25)
              )
            ).then((docs) => ingestSnap(docs, true))
          );
          if (qLower !== cleanNoAt) {
            tasks.push(
              safeQuery(
                query(
                  usersCol,
                  orderBy("username"),
                  where("username", ">=", qLower),
                  where("username", "<", `${qLower}\uf8ff`),
                  limit(25)
                )
              ).then((docs) => ingestSnap(docs, true))
            );
          }
          tasks.push(
            safeQuery(
              query(
                usersCol,
                orderBy("username_lowercase"),
                where("username_lowercase", ">=", qLower),
                where("username_lowercase", "<", `${qLower}\uf8ff`),
                limit(25)
              )
            ).then((docs) => ingestSnap(docs, true))
          );
          tasks.push(
            safeQuery(
              query(
                usersCol,
                where("keywords", "array-contains", qLower),
                limit(25)
              )
            ).then((docs) => ingestSnap(docs, true))
          );
        }
        // Broad users pool scan for Turkish diacritics, mixed-case usernames & middle words
        tasks.push(
          safeQuery(query(usersCol, limit(200))).then((docs) =>
            ingestSnap(docs, true)
          )
        );
      }

      // Always query public `user_stats` (works for guests too, no totalViews orderBy exclusion)
      tasks.push(
        safeQuery(query(collection(db, "user_stats"), limit(250))).then(
          (docs) => ingestSnap(docs, false)
        )
      );

      await Promise.all(tasks);
      if (cancelled) return;

      setClientUsers(Array.from(merged.values()));
      setSearching(false);
    };

    const timer = window.setTimeout(runSearch, 80);
    return () => {
      cancelled = true;
      window.clearTimeout(timer);
    };
  }, [user?.uid, authLoading, cleanNoAt, qLower, qFold, variant]);

  const results = useMemo(() => {
    const map = new Map<string, AuthorSearchResult>();
    for (const a of initialAuthors) {
      map.set(a.uid, a);
    }
    for (const c of clientUsers) {
      const prev = map.get(c.uid);
      if (!prev) {
        map.set(c.uid, c);
      } else {
        map.set(c.uid, {
          ...prev,
          ...c,
          name: c.name || prev.name,
          username: c.username || prev.username,
          profilePic: c.profilePic || prev.profilePic,
          followersCount: Math.max(prev.followersCount, c.followersCount),
          totalViews: Math.max(prev.totalViews, c.totalViews),
          isVerified: prev.isVerified || c.isVerified,
          isFounder: prev.isFounder || c.isFounder,
          isPremium: prev.isPremium || c.isPremium,
        });
      }
    }

    const list = Array.from(map.values()).filter((a) => {
      const n = a.name.trim();
      const u = a.username.trim();
      if (!n && !u) return false;
      if (!u && (n.toLowerCase() === "user" || n.startsWith("User_"))) return false;
      return true;
    });

    if (!qFold) {
      return list
        .sort(
          (a, b) =>
            b.totalViews - a.totalViews ||
            b.followersCount - a.followersCount
        )
        .slice(0, 48);
    }

    return list
      .map((item) => ({ item, score: scoreClientUser(item, qFold) }))
      .filter((x) => x.score > 0)
      .sort(
        (a, b) =>
          b.score - a.score ||
          b.item.totalViews - a.item.totalViews ||
          b.item.followersCount - a.item.followersCount
      )
      .slice(0, 48)
      .map((x) => x.item);
  }, [initialAuthors, clientUsers, qFold]);

  if (variant === "inline") {
    if (!qFold) return null;
    if (!searching && results.length === 0) return null;

    return (
      <section className="folio-bento p-5 space-y-4">
        <div className="flex items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <span className="h-5 w-1.5 rounded-full bg-[var(--signal-coral)]" />
            <Users className="h-4 w-4 text-coral" />
            <h2 className="folio-display text-base sm:text-lg font-extrabold text-ink-primary">
              {t("users", "Users")}
            </h2>
            <span className="folio-badge folio-badge-coral !text-[10px]">
              {results.length}
            </span>
            {searching && (
              <Loader2 className="h-3.5 w-3.5 animate-spin text-ink-muted" />
            )}
          </div>
          {results.length > 0 && (
            <Link
              href={`/explore?q=${encodeURIComponent(queryText)}&mode=authors`}
              className="inline-flex items-center gap-1 text-xs font-semibold text-coral hover:underline"
            >
              <span>{t("seeAll", "See All")}</span>
              <ArrowRight className="h-3.5 w-3.5" />
            </Link>
          )}
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
          {results.slice(0, 6).map((a) => (
            <UserResultCard key={a.uid} userItem={a} t={t} />
          ))}
        </div>
      </section>
    );
  }

  // Full Users Mode
  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between px-1">
        <span className="inline-flex items-center gap-1.5 rounded-full border border-border-subtle bg-card px-3 py-1 folio-mono text-xs font-bold text-ink-primary">
          <Users className="h-3.5 w-3.5 text-coral" />
          <span>
            {results.length} {t("users", "Users")}
          </span>
          {searching && (
            <Loader2 className="h-3 w-3 animate-spin text-coral ml-1" />
          )}
        </span>
      </div>

      {results.length > 0 ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {results.map((a) => (
            <UserResultCard key={a.uid} userItem={a} t={t} />
          ))}
        </div>
      ) : searching ? (
        <div className="folio-bento p-12 flex items-center justify-center gap-2.5 text-sm text-ink-muted">
          <Loader2 className="h-5 w-5 animate-spin text-coral" />
          <span>{t("loading", "Loading...")}</span>
        </div>
      ) : (
        <div className="folio-bento p-12 text-center text-sm text-ink-muted">
          {t("userNotFound", "User not found")}
        </div>
      )}
    </div>
  );
}

function UserResultCard({
  userItem,
  t,
}: {
  userItem: AuthorSearchResult;
  t: (key: string, fallback?: string) => string;
}) {
  const cleanHandle = userItem.username.replace(/^@+/, "");
  return (
    <Link
      href={`/user/${userItem.uid}`}
      className="folio-bento folio-bento-interactive p-4 flex items-center gap-3.5 group"
    >
      <div className="h-14 w-14 rounded-full overflow-hidden border-2 border-border-subtle group-hover:border-coral transition-colors bg-elevated shrink-0 flex items-center justify-center">
        <SafeImg
          src={userItem.profilePic}
          alt={getAuthorNameDisplay(userItem.name, t)}
          className="h-full w-full object-cover"
          fallback={<UserIcon className="h-6 w-6 text-ink-muted" />}
        />
      </div>
      <div className="min-w-0 flex-1">
        <div className="flex items-center gap-1.5 flex-wrap">
          <span className="folio-display text-base font-bold text-ink-primary truncate group-hover:text-coral transition-colors">
            {getAuthorNameDisplay(userItem.name, t)}
          </span>
          <UserBadges
            isVerified={userItem.isVerified}
            isFounder={userItem.isFounder}
            joinIndex={userItem.joinIndex}
            isPremium={userItem.isPremium}
            size="xs"
            t={t}
          />
        </div>
        {cleanHandle && (
          <div className="folio-mono text-xs text-ink-muted truncate">
            @{cleanHandle}
          </div>
        )}
        <div className="folio-mono text-[11px] text-ink-secondary mt-1 flex items-center gap-2.5">
          {userItem.followersCount > 0 && (
            <span>
              {formatCompactNumber(userItem.followersCount)}{" "}
              {t("followers", "followers")}
            </span>
          )}
          {userItem.totalViews > 0 && (
            <span>
              {formatCompactNumber(userItem.totalViews)}{" "}
              {t("views", "views")}
            </span>
          )}
        </div>
      </div>
      <ArrowRight className="h-4 w-4 text-ink-muted group-hover:text-coral group-hover:translate-x-0.5 transition-all shrink-0" />
    </Link>
  );
}
