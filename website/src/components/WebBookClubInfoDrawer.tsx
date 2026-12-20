"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import {
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  runTransaction,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
  writeBatch,
} from "firebase/firestore";
import {
  BookOpen,
  Clock,
  Crown,
  Edit3,
  Hash,
  LogOut,
  Pin,
  Plus,
  RefreshCw,
  Shield,
  ShieldOff,
  Trash2,
  UserMinus,
  UserX,
  VolumeX,
  X,
} from "lucide-react";
import { db } from "@/lib/firebase-client";
import { useI18n } from "@/components/LocaleProvider";
import { SafeImg } from "@/components/SafeImg";

export interface WebBookClubRoom {
  id: string;
  name: string;
  type: string;
}

export interface WebBookClubSummary {
  id: string;
  name: string;
  description: string;
  imageUrl: string;
  membersCount: number;
  ownerId: string;
  category?: string;
  featuredStoryId?: string;
  featuredStoryTitle?: string;
  featuredStoryCover?: string;
  slowModeSeconds?: number;
}

interface ClubMemberRow {
  uid: string;
  role: string;
  name: string;
  photo: string;
  mutedUntilMs: number | null;
}

interface PinnedMsgRow {
  id: string;
  senderName: string;
  content: string;
}

interface StoryOptionRow {
  id: string;
  title: string;
  authorName: string;
  coverUrl: string;
}

const memberProfileCache = new Map<string, { name: string; photo: string; at: number }>();

interface WebBookClubInfoDrawerProps {
  open: boolean;
  club: WebBookClubSummary;
  currentUid: string;
  isJoined: boolean;
  currentUserRole: string;
  rooms: WebBookClubRoom[];
  activeRoomId: string | null;
  onSelectRoom: (room: WebBookClubRoom | null) => void;
  onRoomsChanged: () => void;
  onClubUpdated: (patch: Partial<WebBookClubSummary>) => void;
  onClubLeft: () => void;
  onClubDeleted: () => void;
  onClose: () => void;
}

export function WebBookClubInfoDrawer({
  open,
  club,
  currentUid,
  isJoined,
  currentUserRole,
  rooms,
  activeRoomId,
  onSelectRoom,
  onRoomsChanged,
  onClubUpdated,
  onClubLeft,
  onClubDeleted,
  onClose,
}: WebBookClubInfoDrawerProps) {
  const { t } = useI18n();
  const isOwner = club.ownerId === currentUid;
  const isAdmin = isOwner || currentUserRole === "admin";

  const [section, setSection] = useState<"rooms" | "members" | "pinned" | "settings">("rooms");
  const [members, setMembers] = useState<ClubMemberRow[]>([]);
  const [loadingMembers, setLoadingMembers] = useState(false);
  const [pinned, setPinned] = useState<PinnedMsgRow[]>([]);
  const [loadingPinned, setLoadingPinned] = useState(false);

  const [newRoomName, setNewRoomName] = useState("");
  const [newRoomType, setNewRoomType] = useState<"text" | "broadcast">("text");
  const [creatingRoom, setCreatingRoom] = useState(false);

  const [editName, setEditName] = useState(club.name);
  const [editDesc, setEditDesc] = useState(club.description);
  const [editCat, setEditCat] = useState(club.category || "general");
  const [slowMode, setSlowMode] = useState<number>(club.slowModeSeconds || 0);
  const [savingSettings, setSavingSettings] = useState(false);

  const [bookPickerOpen, setBookPickerOpen] = useState(false);
  const [bookSearch, setBookSearch] = useState("");
  const [storyOptions, setStoryOptions] = useState<StoryOptionRow[]>([]);
  const [loadingStories, setLoadingStories] = useState(false);

  useEffect(() => {
    setEditName(club.name);
    setEditDesc(club.description);
    setEditCat(club.category || "general");
    setSlowMode(club.slowModeSeconds || 0);
  }, [club.id, club.name, club.description, club.category, club.slowModeSeconds]);

  const loadMembers = async (force = false) => {
    setLoadingMembers(true);
    try {
      const snap = await getDocs(
        query(collection(db, "channels", club.id, "members"), limit(40))
      );
      const rows = await Promise.all(
        snap.docs.map(async (d) => {
          const md = d.data() as Record<string, unknown>;
          const uid = String(md.userId || d.id);
          let name = "Okur";
          let photo = "";
          const cached = memberProfileCache.get(uid);
          if (!force && cached && Date.now() - cached.at < 300_000) {
            name = cached.name;
            photo = cached.photo;
          } else {
            const uSnap = await getDoc(doc(db, "users", uid)).catch(() => null);
            if (uSnap && uSnap.exists()) {
              const ud = uSnap.data() as Record<string, unknown>;
              name = String(ud.name || ud.username || "Okur");
              photo = String(ud.profilePic || ud.photoURL || "");
              memberProfileCache.set(uid, { name, photo, at: Date.now() });
            }
          }
          const mutedRaw = md.mutedUntil as { toMillis?: () => number } | undefined;
          return {
            uid,
            role: String(md.role || "member"),
            name,
            photo,
            mutedUntilMs: mutedRaw?.toMillis ? mutedRaw.toMillis() : null,
          };
        })
      );
      rows.sort((a, b) => {
        if (a.uid === club.ownerId) return -1;
        if (b.uid === club.ownerId) return 1;
        if (a.role === "admin" && b.role !== "admin") return -1;
        if (a.role !== "admin" && b.role === "admin") return 1;
        return a.name.localeCompare(b.name);
      });
      setMembers(rows);
    } finally {
      setLoadingMembers(false);
    }
  };

  const loadPinned = async () => {
    setLoadingPinned(true);
    try {
      const colRef = activeRoomId
        ? collection(db, "channels", club.id, "rooms", activeRoomId, "messages")
        : collection(db, "channels", club.id, "messages");
      const snap = await getDocs(
        query(colRef, where("isPinned", "==", true), limit(20))
      );
      setPinned(
        snap.docs.map((d) => {
          const data = d.data() as Record<string, unknown>;
          return {
            id: d.id,
            senderName: String(data.senderName || ""),
            content: String(data.content || ""),
          };
        })
      );
    } finally {
      setLoadingPinned(false);
    }
  };

  useEffect(() => {
    if (!open) return;
    if (section === "members") void loadMembers();
    if (section === "pinned") void loadPinned();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, section, club.id, activeRoomId]);

  const openBookPicker = async () => {
    setBookPickerOpen(true);
    if (storyOptions.length > 0) return;
    setLoadingStories(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "stories"),
          where("isPublished", "==", true),
          orderBy("createdAt", "desc"),
          limit(20)
        )
      );
      setStoryOptions(
        snap.docs.map((d) => {
          const s = d.data() as Record<string, unknown>;
          return {
            id: d.id,
            title: String(s.title || ""),
            authorName: String(s.authorName || ""),
            coverUrl: String(s.coverUrl || ""),
          };
        })
      );
    } finally {
      setLoadingStories(false);
    }
  };

  const handleSetFeaturedStory = async (story: StoryOptionRow | null) => {
    await updateDoc(doc(db, "channels", club.id), {
      featuredStoryId: story ? story.id : null,
      featuredStoryTitle: story ? story.title : null,
      featuredStoryCover: story ? story.coverUrl : null,
    });
    onClubUpdated({
      featuredStoryId: story?.id || "",
      featuredStoryTitle: story?.title || "",
      featuredStoryCover: story?.coverUrl || "",
    });
    setBookPickerOpen(false);
  };

  const handleCreateRoom = async (e: React.FormEvent) => {
    e.preventDefault();
    const clean = newRoomName.trim().slice(0, 60);
    if (!clean || !isAdmin || creatingRoom) return;
    setCreatingRoom(true);
    try {
      const ref = doc(collection(db, "channels", club.id, "rooms"));
      await setDoc(ref, {
        name: clean,
        type: newRoomType,
        membersCount: 1,
        maxCapacity: 0,
        createdAt: serverTimestamp(),
      });
      setNewRoomName("");
      onRoomsChanged();
    } finally {
      setCreatingRoom(false);
    }
  };

  const handleDeleteRoom = async (roomId: string) => {
    if (!isAdmin) return;
    await deleteDoc(doc(db, "channels", club.id, "rooms", roomId)).catch(() => {});
    if (activeRoomId === roomId) onSelectRoom(null);
    onRoomsChanged();
  };

  const handleToggleRole = async (m: ClubMemberRow) => {
    if (!isOwner || m.uid === club.ownerId) return;
    const nextRole = m.role === "admin" ? "member" : "admin";
    await updateDoc(doc(db, "channels", club.id, "members", m.uid), {
      role: nextRole,
    });
    setMembers((prev) =>
      prev.map((x) => (x.uid === m.uid ? { ...x, role: nextRole } : x))
    );
  };

  const handleMuteMember = async (m: ClubMemberRow) => {
    if (!isAdmin || m.uid === club.ownerId) return;
    const mutedUntil = new Date(Date.now() + 60 * 60 * 1000);
    await updateDoc(doc(db, "channels", club.id, "members", m.uid), {
      mutedUntil,
    });
    setMembers((prev) =>
      prev.map((x) => (x.uid === m.uid ? { ...x, mutedUntilMs: mutedUntil.getTime() } : x))
    );
  };

  const handleKickMember = async (m: ClubMemberRow) => {
    if (!isAdmin || m.uid === club.ownerId) return;
    const clubRef = doc(db, "channels", club.id);
    const memberRef = doc(db, "channels", club.id, "members", m.uid);
    await runTransaction(db, async (tx) => {
      const mSnap = await tx.get(memberRef);
      if (!mSnap.exists()) return;
      const cSnap = await tx.get(clubRef);
      const cur = Number(cSnap.data()?.membersCount || 1);
      tx.delete(memberRef);
      tx.update(clubRef, { membersCount: Math.max(0, cur - 1) });
    });
    deleteDoc(doc(db, "users", m.uid, "myChannels", club.id)).catch(() => {});
    setMembers((prev) => prev.filter((x) => x.uid !== m.uid));
    onClubUpdated({ membersCount: Math.max(0, club.membersCount - 1) });
  };

  const handleBanMember = async (m: ClubMemberRow) => {
    if (!isAdmin || m.uid === club.ownerId) return;
    const clubRef = doc(db, "channels", club.id);
    const memberRef = doc(db, "channels", club.id, "members", m.uid);
    const banRef = doc(db, "channels", club.id, "bans", m.uid);
    await runTransaction(db, async (tx) => {
      const mSnap = await tx.get(memberRef);
      const cSnap = await tx.get(clubRef);
      const cur = Number(cSnap.data()?.membersCount || 0);
      tx.set(banRef, {
        userId: m.uid,
        bannedBy: currentUid,
        bannedAt: serverTimestamp(),
      });
      if (mSnap.exists()) {
        tx.delete(memberRef);
        tx.update(clubRef, { membersCount: Math.max(0, cur - 1) });
      }
    });
    deleteDoc(doc(db, "users", m.uid, "myChannels", club.id)).catch(() => {});
    setMembers((prev) => prev.filter((x) => x.uid !== m.uid));
    onClubUpdated({ membersCount: Math.max(0, club.membersCount - 1) });
  };

  const handleSaveSettings = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!isAdmin || savingSettings) return;
    setSavingSettings(true);
    try {
      const safeName = editName.trim().slice(0, 80) || club.name;
      const safeDesc = editDesc.trim().slice(0, 500);
      await updateDoc(doc(db, "channels", club.id), {
        name: safeName,
        description: safeDesc,
        category: editCat,
        "settings.slowMode": slowMode,
      });
      onClubUpdated({
        name: safeName,
        description: safeDesc,
        category: editCat,
        slowModeSeconds: slowMode,
      });
    } finally {
      setSavingSettings(false);
    }
  };

  const handleLeaveClub = async () => {
    if (isOwner) return;
    const clubRef = doc(db, "channels", club.id);
    const memberRef = doc(db, "channels", club.id, "members", currentUid);
    await runTransaction(db, async (tx) => {
      const mSnap = await tx.get(memberRef);
      if (!mSnap.exists()) return;
      const cSnap = await tx.get(clubRef);
      const cur = Number(cSnap.data()?.membersCount || 1);
      tx.delete(memberRef);
      tx.update(clubRef, { membersCount: Math.max(0, cur - 1) });
      tx.delete(doc(db, "users", currentUid, "myChannels", club.id));
    });
    onClubLeft();
  };

  const handleDeleteClub = async () => {
    if (!isOwner) return;
    if (
      !confirm(
        t(
          "deleteChannelConfirm",
          "Are you sure you want to permanently delete this Book Club?"
        )
      )
    ) {
      return;
    }
    const batch = writeBatch(db);
    batch.delete(doc(db, "channels", club.id));
    batch.delete(doc(db, "users", currentUid, "myChannels", club.id));
    await batch.commit();
    onClubDeleted();
  };

  if (!open) return null;

  const filteredStories = storyOptions.filter((s) =>
    !bookSearch.trim()
      ? true
      : s.title.toLowerCase().includes(bookSearch.trim().toLowerCase())
  );

  return (
    <aside className="w-full md:w-[320px] shrink-0 border-l border-border-subtle bg-card flex flex-col h-full overflow-hidden">
      {/* Header */}
      <div className="px-4 py-3 border-b border-border-subtle flex items-center justify-between">
        <div className="min-w-0">
          <h3 className="text-sm font-bold truncate">{club.name}</h3>
          <p className="folio-mono text-[10.5px] text-ink-muted">
            {club.membersCount} {t("members", "members")}
          </p>
        </div>
        <button
          type="button"
          onClick={onClose}
          className="p-1 rounded-lg hover:bg-elevated text-ink-muted cursor-pointer"
        >
          <X className="h-4 w-4" />
        </button>
      </div>

      {/* Section Pills */}
      <div className="px-3 py-2 border-b border-border-subtle flex gap-1">
        {(
          [
            ["rooms", t("clubV2RoomsTitle", "Rooms")],
            ["members", t("members", "Members")],
            ["pinned", t("pinnedMessages", "Pinned")],
            ...(isAdmin ? [["settings", t("settings", "Settings")]] : []),
          ] as Array<[typeof section, string]>
        ).map(([id, label]) => (
          <button
            key={id}
            type="button"
            onClick={() => setSection(id)}
            className={`flex-1 rounded-lg py-1.5 text-[11px] font-semibold transition cursor-pointer ${
              section === id
                ? "bg-[var(--signal-coral)]/14 text-coral"
                : "text-ink-muted hover:text-ink-primary"
            }`}
          >
            {label}
          </button>
        ))}
      </div>

      {/* Body */}
      <div className="flex-1 overflow-y-auto p-3.5 space-y-4">
        {/* Featured Book Card */}
        <div className="rounded-xl border border-border-subtle bg-elevated/60 p-3 space-y-2">
          <div className="flex items-center justify-between gap-2">
            <span className="folio-mono text-[10px] font-bold uppercase text-coral flex items-center gap-1">
              <BookOpen className="h-3 w-3" />
              {t("clubV2CurrentBook", "Currently Reading")}
            </span>
            {isAdmin && (
              <button
                type="button"
                onClick={openBookPicker}
                className="text-[11px] font-semibold text-coral hover:underline cursor-pointer"
              >
                {t("clubV2SetBook", "Pin Club Book")}
              </button>
            )}
          </div>
          {club.featuredStoryId && club.featuredStoryTitle ? (
            <div className="flex items-center gap-2.5">
              <Link
                prefetch={false}
                href={`/story/${club.featuredStoryId}`}
                className="flex items-center gap-2.5 flex-1 min-w-0 group"
              >
                <div className="h-11 w-8 rounded overflow-hidden border border-border-subtle shrink-0 bg-card flex items-center justify-center">
                  <SafeImg
                    src={club.featuredStoryCover || ""}
                    alt={club.featuredStoryTitle}
                    className="h-full w-full object-cover"
                    fallback={<BookOpen className="h-3.5 w-3.5 text-coral" />}
                  />
                </div>
                <span className="text-xs font-bold truncate group-hover:text-coral">
                  {club.featuredStoryTitle}
                </span>
              </Link>
              {isAdmin && (
                <button
                  type="button"
                  onClick={() => handleSetFeaturedStory(null)}
                  title={t("clubV2ClearBook", "Remove Book")}
                  className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                >
                  <X className="h-3.5 w-3.5" />
                </button>
              )}
            </div>
          ) : (
            <p className="text-[11px] text-ink-muted">
              {t("noDescriptionShort", "Not selected yet.")}
            </p>
          )}
        </div>

        {/* ROOMS SECTION */}
        {section === "rooms" && (
          <div className="space-y-2">
            <button
              type="button"
              onClick={() => onSelectRoom(null)}
              className={`w-full flex items-center gap-2 rounded-xl px-3 py-2 text-xs font-semibold transition cursor-pointer ${
                activeRoomId === null
                  ? "bg-[var(--signal-coral)]/14 text-coral"
                  : "hover:bg-elevated text-ink-secondary"
              }`}
            >
              <Hash className="h-3.5 w-3.5" />
              <span>{t("clubV2RoomGeneral", "general")}</span>
            </button>

            {rooms.map((r) => (
              <div
                key={r.id}
                className={`flex items-center justify-between gap-2 rounded-xl px-3 py-2 text-xs transition ${
                  activeRoomId === r.id
                    ? "bg-[var(--signal-coral)]/14 text-coral font-semibold"
                    : "hover:bg-elevated text-ink-secondary"
                }`}
              >
                <button
                  type="button"
                  onClick={() => onSelectRoom(r)}
                  className="flex-1 flex items-center gap-2 text-left min-w-0 cursor-pointer"
                >
                  <Hash className="h-3.5 w-3.5 shrink-0" />
                  <span className="truncate">{r.name}</span>
                  {r.type === "broadcast" && (
                    <span className="folio-mono text-[9px] px-1.5 py-0.5 rounded bg-card border border-border-subtle">
                      ADMIN
                    </span>
                  )}
                </button>
                {isAdmin && (
                  <button
                    type="button"
                    onClick={() => handleDeleteRoom(r.id)}
                    className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                  >
                    <Trash2 className="h-3 w-3" />
                  </button>
                )}
              </div>
            ))}

            {isAdmin && (
              <form onSubmit={handleCreateRoom} className="pt-2 space-y-2 border-t border-border-subtle">
                <div className="flex gap-1.5">
                  <input
                    type="text"
                    value={newRoomName}
                    onChange={(e) => setNewRoomName(e.target.value)}
                    maxLength={60}
                    placeholder={t("clubV2CreateRoom", "New Room")}
                    className="flex-1 h-8 rounded-lg border border-border-subtle bg-canvas px-2.5 text-xs focus:outline-none focus:border-coral"
                  />
                  <button
                    type="submit"
                    disabled={!newRoomName.trim() || creatingRoom}
                    className="h-8 px-2.5 rounded-lg bg-[var(--signal-coral)] text-white text-xs font-bold disabled:opacity-40 cursor-pointer"
                  >
                    <Plus className="h-3.5 w-3.5" />
                  </button>
                </div>
                <select
                  value={newRoomType}
                  onChange={(e) => setNewRoomType(e.target.value as "text" | "broadcast")}
                  className="w-full h-8 rounded-lg border border-border-subtle bg-canvas px-2 text-[11px]"
                >
                  <option value="text">{t("clubV2RoomGeneral", "Text Chat")}</option>
                  <option value="broadcast">
                    {t("broadcastChannel", "Announcements (Admins only)")}
                  </option>
                </select>
              </form>
            )}
          </div>
        )}

        {/* MEMBERS & MODERATION SECTION */}
        {section === "members" && (
          <div className="space-y-2">
            <div className="flex items-center justify-between">
              <span className="folio-mono text-[10.5px] text-ink-muted uppercase">
                {members.length} / {club.membersCount}
              </span>
              <button
                type="button"
                onClick={() => loadMembers(true)}
                className="text-ink-muted hover:text-coral cursor-pointer"
                title={t("refresh", "Refresh")}
              >
                <RefreshCw className="h-3.5 w-3.5" />
              </button>
            </div>
            {loadingMembers ? (
              <p className="text-xs text-ink-muted py-4 text-center">
                {t("loading", "Loading...")}
              </p>
            ) : (
              members.map((m) => (
                <div
                  key={m.uid}
                  className="flex items-center gap-2 rounded-xl border border-border-subtle/70 bg-elevated/40 px-2.5 py-2"
                >
                  <div className="h-7 w-7 rounded-full overflow-hidden border border-border-subtle shrink-0 flex items-center justify-center text-[10px] font-bold bg-card">
                    <SafeImg
                      src={m.photo}
                      alt={m.name}
                      className="h-full w-full object-cover"
                      fallback={m.name.slice(0, 1).toUpperCase()}
                    />
                  </div>
                  <div className="min-w-0 flex-1">
                    <div className="flex items-center gap-1 text-xs font-semibold truncate">
                      <Link
                        prefetch={false}
                        href={`/user/${m.uid}`}
                        className="truncate hover:text-coral"
                      >
                        {m.name}
                      </Link>
                      {m.uid === club.ownerId && (
                        <Crown className="h-3 w-3 text-amber-500 shrink-0" />
                      )}
                      {m.role === "admin" && m.uid !== club.ownerId && (
                        <Shield className="h-3 w-3 text-coral shrink-0" />
                      )}
                    </div>
                  </div>
                  {isAdmin && m.uid !== club.ownerId && m.uid !== currentUid && (
                    <div className="flex items-center gap-1 shrink-0">
                      {isOwner && (
                        <button
                          type="button"
                          onClick={() => handleToggleRole(m)}
                          title={m.role === "admin" ? "Demote" : "Make Admin"}
                          className="p-1 rounded hover:bg-card text-ink-muted hover:text-coral cursor-pointer"
                        >
                          {m.role === "admin" ? (
                            <ShieldOff className="h-3.5 w-3.5" />
                          ) : (
                            <Shield className="h-3.5 w-3.5" />
                          )}
                        </button>
                      )}
                      <button
                        type="button"
                        onClick={() => handleMuteMember(m)}
                        title="Mute 1h"
                        className="p-1 rounded hover:bg-card text-ink-muted hover:text-amber-500 cursor-pointer"
                      >
                        <VolumeX className="h-3.5 w-3.5" />
                      </button>
                      <button
                        type="button"
                        onClick={() => handleKickMember(m)}
                        title="Kick"
                        className="p-1 rounded hover:bg-card text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                      >
                        <UserMinus className="h-3.5 w-3.5" />
                      </button>
                      <button
                        type="button"
                        onClick={() => handleBanMember(m)}
                        title="Ban"
                        className="p-1 rounded hover:bg-card text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                      >
                        <UserX className="h-3.5 w-3.5" />
                      </button>
                    </div>
                  )}
                </div>
              ))
            )}
          </div>
        )}

        {/* PINNED MESSAGES SECTION */}
        {section === "pinned" && (
          <div className="space-y-2">
            {loadingPinned ? (
              <p className="text-xs text-ink-muted py-4 text-center">
                {t("loading", "Loading...")}
              </p>
            ) : pinned.length === 0 ? (
              <p className="text-xs text-ink-muted py-6 text-center">
                {t("noPinnedMessages", "No pinned messages yet.")}
              </p>
            ) : (
              pinned.map((pm) => (
                <div
                  key={pm.id}
                  className="rounded-xl border border-border-subtle bg-elevated/50 p-2.5 space-y-1"
                >
                  <div className="flex items-center gap-1 text-[10.5px] font-bold text-coral">
                    <Pin className="h-3 w-3" />
                    <span>{pm.senderName}</span>
                  </div>
                  <p className="text-xs text-ink-primary whitespace-pre-wrap break-words">
                    {pm.content}
                  </p>
                </div>
              ))
            )}
          </div>
        )}

        {/* ADMIN SETTINGS SECTION */}
        {section === "settings" && isAdmin && (
          <form onSubmit={handleSaveSettings} className="space-y-3">
            <div className="space-y-1">
              <label className="folio-mono text-[10px] uppercase text-ink-muted">
                {t("channelName", "Club Name")}
              </label>
              <input
                type="text"
                value={editName}
                onChange={(e) => setEditName(e.target.value)}
                maxLength={80}
                className="w-full h-9 rounded-lg border border-border-subtle bg-canvas px-2.5 text-xs"
              />
            </div>
            <div className="space-y-1">
              <label className="folio-mono text-[10px] uppercase text-ink-muted">
                {t("channelDescription", "Club Description")}
              </label>
              <textarea
                rows={3}
                value={editDesc}
                onChange={(e) => setEditDesc(e.target.value)}
                maxLength={500}
                className="w-full rounded-lg border border-border-subtle bg-canvas p-2.5 text-xs"
              />
            </div>
            <div className="space-y-1">
              <label className="folio-mono text-[10px] uppercase text-ink-muted">
                {t("clubV2CategoryLabel", "Club Category")}
              </label>
              <select
                value={editCat}
                onChange={(e) => setEditCat(e.target.value)}
                className="w-full h-9 rounded-lg border border-border-subtle bg-canvas px-2 text-xs"
              >
                <option value="general">{t("clubV2CatGeneral", "General")}</option>
                <option value="fantasy">{t("clubV2CatFantasy", "Fantasy")}</option>
                <option value="romance">{t("clubV2CatRomance", "Romance")}</option>
                <option value="scifi">{t("clubV2CatSciFi", "Sci-Fi")}</option>
                <option value="mystery">{t("clubV2CatMystery", "Mystery")}</option>
                <option value="writers">{t("clubV2CatWriters", "Writers")}</option>
              </select>
            </div>
            <div className="space-y-1">
              <label className="folio-mono text-[10px] uppercase text-ink-muted flex items-center gap-1">
                <Clock className="h-3 w-3" /> Slow Mode (sec)
              </label>
              <select
                value={slowMode}
                onChange={(e) => setSlowMode(Number(e.target.value))}
                className="w-full h-9 rounded-lg border border-border-subtle bg-canvas px-2 text-xs"
              >
                <option value={0}>0s (2s anti-spam)</option>
                <option value={5}>5s</option>
                <option value={15}>15s</option>
                <option value={30}>30s</option>
                <option value={60}>60s</option>
              </select>
            </div>
            <button
              type="submit"
              disabled={savingSettings}
              className="folio-btn folio-btn-coral w-full !py-2 !text-xs cursor-pointer"
            >
              <Edit3 className="h-3.5 w-3.5" />
              <span>{savingSettings ? "..." : t("save", "Save")}</span>
            </button>
          </form>
        )}
      </div>

      {/* Footer Actions: Leave / Delete Club */}
      <div className="p-3 border-t border-border-subtle space-y-1.5">
        {!isOwner && isJoined && (
          <button
            type="button"
            onClick={handleLeaveClub}
            className="w-full flex items-center justify-center gap-1.5 rounded-xl border border-border-subtle py-2 text-xs font-semibold text-ink-secondary hover:text-[var(--status-danger)] cursor-pointer"
          >
            <LogOut className="h-3.5 w-3.5" />
            <span>{t("leaveChannel", "Leave Club")}</span>
          </button>
        )}
        {isOwner && (
          <button
            type="button"
            onClick={handleDeleteClub}
            className="w-full flex items-center justify-center gap-1.5 rounded-xl border border-[var(--status-danger)]/40 py-2 text-xs font-semibold text-[var(--status-danger)] hover:bg-[var(--status-danger)]/10 cursor-pointer"
          >
            <Trash2 className="h-3.5 w-3.5" />
            <span>{t("deleteChannel", "Delete Book Club")}</span>
          </button>
        )}
      </div>

      {/* Featured Book Picker Modal */}
      {bookPickerOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-5 space-y-3 max-h-[80vh] flex flex-col">
            <div className="flex items-center justify-between">
              <h4 className="folio-display text-base font-bold">
                {t("clubV2SetBook", "Pin Club Book")}
              </h4>
              <button
                type="button"
                onClick={() => setBookPickerOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <input
              type="search"
              value={bookSearch}
              onChange={(e) => setBookSearch(e.target.value)}
              placeholder={t("clubV2BookPlaceholder", "Search story title...")}
              className="h-9 w-full rounded-xl border border-border-subtle bg-canvas px-3 text-xs"
            />
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle/60">
              {loadingStories ? (
                <p className="py-8 text-center text-xs text-ink-muted">
                  {t("loading", "Loading...")}
                </p>
              ) : (
                filteredStories.map((s) => (
                  <button
                    key={s.id}
                    type="button"
                    onClick={() => handleSetFeaturedStory(s)}
                    className="w-full py-2 flex items-center gap-2.5 text-left hover:bg-elevated/60 px-1 rounded-lg cursor-pointer"
                  >
                    <div className="h-10 w-7 rounded overflow-hidden border border-border-subtle shrink-0 bg-elevated">
                      <SafeImg
                        src={s.coverUrl}
                        alt={s.title}
                        className="h-full w-full object-cover"
                        fallback={<BookOpen className="h-3 w-3 text-coral m-auto" />}
                      />
                    </div>
                    <div className="min-w-0 flex-1">
                      <div className="text-xs font-bold truncate">{s.title}</div>
                      <div className="text-[11px] text-ink-muted truncate">
                        {s.authorName}
                      </div>
                    </div>
                  </button>
                ))
              )}
            </div>
          </div>
        </div>
      )}
    </aside>
  );
}
