"use client";

import React, { use, useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  ArrowLeft,
  ArrowRight,
  BookOpen,
  MessageSquare,
  Send,
  User as UserIcon,
  Users,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";
import { db } from "@/lib/firebase-client";
import { formatRelativeTr, sanitizeCoverUrl } from "@/lib/content-parser";
import { getAuthorNameDisplay } from "@/lib/i18n/helpers";

interface ClubDoc {
  id: string;
  name: string;
  description: string;
  storyId: string;
  storyTitle: string;
  storyCoverUrl: string;
  members: string[];
  currentWeek: number;
  createdBy: string;
}

interface ClubMemberInfo {
  uid: string;
  name: string;
  profilePic: string;
}

interface ClubDiscussion {
  id: string;
  authorId: string;
  authorName: string;
  authorImage: string;
  content: string;
  timestamp: string;
  commentCount: number;
}

export default function ClubDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = use(params);
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();

  const [club, setClub] = useState<ClubDoc | null>(null);
  const [membersInfo, setMembersInfo] = useState<ClubMemberInfo[]>([]);
  const [posts, setPosts] = useState<ClubDiscussion[]>([]);
  const [loading, setLoading] = useState(true);
  const [draft, setDraft] = useState("");
  const [sending, setSending] = useState(false);

  const loadRoom = async () => {
    try {
      const cSnap = await getDoc(doc(db, "book_clubs", id));
      if (!cSnap.exists()) {
        setClub(null);
        setLoading(false);
        return;
      }
      const d = cSnap.data() as Record<string, unknown>;
      const memberIds = Array.isArray(d.members) ? d.members.map(String) : [];
      const clubObj: ClubDoc = {
        id: cSnap.id,
        name: String(d.name || t("bookClubs", "Book Club")),
        description: String(d.description || ""),
        storyId: String(d.storyId || ""),
        storyTitle: String(d.storyTitle || ""),
        storyCoverUrl: sanitizeCoverUrl(d.storyCoverUrl),
        members: memberIds,
        currentWeek: Number(d.currentWeek || 1),
        createdBy: String(d.createdBy || ""),
      };
      setClub(clubObj);

      // Load public member profiles from user_stats
      const memberProfiles = await Promise.all(
        memberIds.slice(0, 18).map(async (uid) => {
          try {
            const ms = await getDoc(doc(db, "user_stats", uid));
            if (!ms.exists()) return { uid, name: "", profilePic: "" };
            const md = ms.data() as Record<string, unknown>;
            return {
              uid,
              name: String(md.name || md.displayName || ""),
              profilePic: sanitizeCoverUrl(md.profilePic || md.photoURL),
            };
          } catch {
            return { uid, name: "", profilePic: "" };
          }
        })
      );
      setMembersInfo(memberProfiles);

      // Load Book Club discussions (matching clubId or weekly story)
      const qDisc = clubObj.storyId
        ? query(
            collection(db, "discussions"),
            where("storyId", "==", clubObj.storyId),
            limit(30)
          )
        : query(
            collection(db, "discussions"),
            where("category", "==", "Kitap Kulübü"),
            orderBy("timestamp", "desc"),
            limit(25)
          );
      const discSnap = await getDocs(qDisc).catch(() => null);
      if (discSnap) {
        const list: ClubDiscussion[] = discSnap.docs
          .map((dd) => {
            const raw = dd.data() as Record<string, unknown>;
            if (raw.isDeleted === true) return null;
            if (raw.clubId && String(raw.clubId) !== id) return null;
            return {
              id: dd.id,
              authorId: String(raw.authorId || ""),
              authorName: String(raw.authorName || ""),
              authorImage: sanitizeCoverUrl(raw.authorImage),
              content: String(raw.content || raw.title || ""),
              timestamp:
                (raw.timestamp as { toDate?: () => Date } | undefined)
                  ?.toDate?.()
                  ?.toISOString() || "",
              commentCount: Number(raw.commentCount || 0),
            };
          })
          .filter((x): x is ClubDiscussion => Boolean(x));
        setPosts(list);
      }
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadRoom();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [id]);

  const toggleJoin = async () => {
    if (!club) return;
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/clubs/${club.id}`)}`);
      return;
    }
    const isMember = club.members.includes(user.uid);
    setClub((prev) =>
      prev
        ? {
            ...prev,
            members: isMember
              ? prev.members.filter((m) => m !== user.uid)
              : [...prev.members, user.uid],
          }
        : prev
    );
    await updateDoc(doc(db, "book_clubs", club.id), {
      members: isMember ? arrayRemove(user.uid) : arrayUnion(user.uid),
    }).catch(() => {});
  };

  const handlePostNote = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !club || !draft.trim() || sending) return;
    setSending(true);
    try {
      const authorName =
        profile?.name || user.displayName || user.email?.split("@")[0] || t("okur", "Reader");
      const ref = await addDoc(collection(db, "discussions"), {
        authorId: user.uid,
        authorName,
        authorUsername: profile?.username || "",
        authorImage: profile?.profilePic || user.photoURL || "",
        isVerified: Boolean(profile?.isVerified),
        isFounder: Boolean(profile?.isFounder),
        isPremium: Boolean(profile?.isPremium),
        title: `${club.name} — ${t("webWeekNumberUpper", "WEEK {week}", { week: club.currentWeek })}`,
        content: draft.trim(),
        category: "Kitap Kulübü",
        clubId: club.id,
        storyId: club.storyId,
        storyTitle: club.storyTitle,
        storyCover: club.storyCoverUrl,
        language: locale || "tr",
        tags: [club.name.toLowerCase().replace(/\s+/g, "")],
        likes: [],
        reposts: [],
        commentCount: 0,
        views: 0,
        popularityScore: 1,
        isDeleted: false,
        timestamp: serverTimestamp(),
      });
      setPosts((prev) => [
        {
          id: ref.id,
          authorId: user.uid,
          authorName,
          authorImage: profile?.profilePic || user.photoURL || "",
          content: draft.trim(),
          timestamp: new Date().toISOString(),
          commentCount: 0,
        },
        ...prev,
      ]);
      setDraft("");
    } finally {
      setSending(false);
    }
  };

  if (loading) {
    return (
      <div className="mx-auto max-w-[1100px] px-4 py-12">
        <div className="folio-bento h-64 animate-pulse bg-elevated" />
      </div>
    );
  }

  if (!club) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16 text-center space-y-4">
        <h1 className="folio-display text-2xl font-bold">{t("webNoClubsYet", "Club not found")}</h1>
        <Link href="/clubs" className="folio-btn folio-btn-coral">
          {t("webBookClubs", "Book Clubs")}
        </Link>
      </div>
    );
  }

  const isMember = Boolean(user && club.members.includes(user.uid));

  return (
    <div className="mx-auto max-w-[1160px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <Link href="/clubs" className="inline-flex items-center gap-1.5 text-xs font-bold text-ink-secondary hover:text-coral">
        <ArrowLeft className="h-4 w-4" />
        <span>{t("webBookClubs", "Book Clubs")}</span>
      </Link>

      {/* Club Header Hero */}
      <section className="folio-bento p-6 sm:p-8 flex flex-col md:flex-row justify-between gap-6 items-start">
        <div className="space-y-3 flex-1 min-w-0">
          <div className="flex flex-wrap items-center gap-2">
            <span className="folio-badge folio-badge-coral uppercase">
              {t("webWeekNumberUpper", "WEEK {week}", { week: club.currentWeek })}
            </span>
            <span className="folio-badge folio-badge-petrol">
              <Users className="h-3 w-3" /> {club.members.length} {t("members", "Members")}
            </span>
          </div>
          <h1 className="folio-display text-2xl sm:text-3xl font-extrabold text-ink-primary">
            {club.name}
          </h1>
          {club.description && (
            <p className="text-sm text-ink-secondary leading-relaxed max-w-2xl">
              {club.description}
            </p>
          )}
          <button
            type="button"
            onClick={toggleJoin}
            className={`folio-btn !py-2 !px-5 !text-xs cursor-pointer ${
              isMember ? "folio-btn-outline" : "folio-btn-coral"
            }`}
          >
            {isMember ? t("webLeaveClub", "Leave Club") : t("webJoinClub", "Join Club")}
          </button>
        </div>

        {/* Book of the Week Spotlight */}
        {club.storyId && club.storyTitle && (
          <Link
            href={`/story/${club.storyId}`}
            className="folio-bento-elevated p-4 w-full md:w-[300px] shrink-0 flex items-center gap-3.5 hover:border-coral transition-colors group"
          >
            <div className="folio-cover-wrap h-24 w-16 shrink-0 rounded-[9px]">
              <SafeImg
                src={club.storyCoverUrl}
                alt={club.storyTitle}
                className="h-full w-full object-cover"
                fallback={<BookOpen className="h-6 w-6 text-coral m-auto" />}
              />
            </div>
            <div className="min-w-0 flex-1 space-y-1">
              <span className="folio-mono text-[10px] font-bold uppercase text-coral">
                {t("bookClubBookOfWeek", "BOOK OF THE WEEK")}
              </span>
              <div className="folio-display text-sm font-bold text-ink-primary line-clamp-2 group-hover:text-coral">
                {club.storyTitle}
              </div>
              <span className="inline-flex items-center gap-1 text-xs font-semibold text-ink-secondary">
                <span>{t("readNow", "Read")}</span>
                <ArrowRight className="h-3 w-3 text-coral" />
              </span>
            </div>
          </Link>
        )}
      </section>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Club Discussion Feed */}
        <div className="lg:col-span-8 space-y-5">
          <div className="folio-bento p-5 space-y-4">
            <div className="flex items-center gap-2">
              <MessageSquare className="h-4 w-4 text-coral" />
              <h2 className="folio-display text-lg font-bold">
                {t("discussionTitle", "Club Discussions")} ({posts.length})
              </h2>
            </div>

            {user ? (
              <form onSubmit={handlePostNote} className="space-y-2.5">
                <textarea
                  rows={3}
                  value={draft}
                  onChange={(e) => setDraft(e.target.value)}
                  placeholder={t("discussionPlaceholder", "Share your chapter impressions with the club...")}
                  className="w-full rounded-[14px] border border-border-subtle bg-canvas p-3 text-sm focus:border-coral focus:outline-none"
                />
                <div className="flex justify-end">
                  <button
                    type="submit"
                    disabled={!draft.trim() || sending}
                    className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer disabled:opacity-50"
                  >
                    <Send className="h-3.5 w-3.5" />
                    <span>{t("send", "Post Note")}</span>
                  </button>
                </div>
              </form>
            ) : (
              <Link
                href={`/login?next=${encodeURIComponent(`/clubs/${club.id}`)}`}
                className="folio-btn folio-btn-outline !text-xs"
              >
                {t("login", "Sign in to join discussion")}
              </Link>
            )}

            <div className="divide-y divide-border-subtle">
              {posts.length === 0 ? (
                <p className="text-sm text-ink-muted py-4">
                  {t("webNoStoryCommentsYet", "No club notes yet. Start the conversation!")}
                </p>
              ) : (
                posts.map((p) => (
                  <Link
                    key={p.id}
                    href={`/discussion/${p.id}`}
                    className="block py-4 hover:bg-elevated/40 px-2 -mx-2 rounded-[12px] transition-colors space-y-1.5"
                  >
                    <div className="flex items-center justify-between text-xs">
                      <span className="font-bold text-ink-primary">
                        {getAuthorNameDisplay(p.authorName, t)}
                      </span>
                      <span className="folio-mono text-[11px] text-ink-muted">
                        {formatRelativeTr(p.timestamp, t, locale)}
                      </span>
                    </div>
                    <p className="text-sm text-ink-secondary line-clamp-3">{p.content}</p>
                  </Link>
                ))
              )}
            </div>
          </div>
        </div>

        {/* Members Directory */}
        <aside className="lg:col-span-4 folio-bento p-5 space-y-4">
          <h3 className="folio-display text-base font-bold text-ink-primary">
            {t("members", "Members")} ({club.members.length})
          </h3>
          <div className="space-y-2.5 max-h-[420px] overflow-y-auto folio-scroll">
            {membersInfo.map((m) => (
              <Link
                key={m.uid}
                href={`/user/${m.uid}`}
                className="flex items-center gap-2.5 rounded-[12px] border border-border-subtle bg-canvas p-2.5 hover:border-coral transition-colors"
              >
                <div className="h-8 w-8 rounded-full overflow-hidden bg-elevated shrink-0 flex items-center justify-center">
                  <SafeImg
                    src={m.profilePic}
                    alt={getAuthorNameDisplay(m.name, t)}
                    className="h-full w-full object-cover"
                    fallback={<UserIcon className="h-4 w-4 text-ink-muted" />}
                  />
                </div>
                <span className="text-xs font-semibold text-ink-primary truncate">
                  {getAuthorNameDisplay(m.name, t)}
                </span>
              </Link>
            ))}
          </div>
        </aside>
      </div>
    </div>
  );
}
