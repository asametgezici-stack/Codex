"use client";

import React, { useEffect, useRef, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  collection,
  doc,
  getDoc,
  getDocs,
  increment,
  limit,
  onSnapshot,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
  writeBatch,
} from "firebase/firestore";
import {
  Hash,
  Image as ImageIcon,
  MessageCircle,
  Plus,
  Search,
  Send,
  User as UserIcon,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { SafeImg } from "@/components/SafeImg";
import { useI18n } from "@/components/LocaleProvider";
import { db } from "@/lib/firebase-client";
import { resolveIntlLocale } from "@/lib/i18n/helpers";
import { uploadCompressedWebImage } from "@/lib/image-compression";

interface ChatSummaryItem {
  chatId: string;
  otherId: string;
  otherName: string;
  otherPic: string;
  lastMessage: string;
}

interface ChannelItem {
  id: string;
  name: string;
  description: string;
  imageUrl: string;
  membersCount: number;
  ownerId: string;
}

interface MessageDoc {
  id: string;
  senderId: string;
  senderName: string;
  content: string;
  type: string;
  timestamp: string;
}

export default function MessagesPage() {
  const { user, profile, loading } = useAuth();
  const { locale, t } = useI18n();

  const [mode, setMode] = useState<"dm" | "channels">("dm");
  const [chats, setChats] = useState<ChatSummaryItem[]>([]);
  const [activeChat, setActiveChat] = useState<ChatSummaryItem | null>(null);
  const [channels, setChannels] = useState<ChannelItem[]>([]);
  const [activeChannel, setActiveChannel] = useState<ChannelItem | null>(null);
  const [joinedChannelIds, setJoinedChannelIds] = useState<Set<string>>(new Set());

  const [messages, setMessages] = useState<MessageDoc[]>([]);
  const [draft, setDraft] = useState("");
  const [sending, setSending] = useState(false);

  // User search for new DM
  const [userSearch, setUserSearch] = useState("");
  const [searchResults, setSearchResults] = useState<
    Array<{ uid: string; name: string; profilePic: string }>
  >([]);

  // Create Channel Modal
  const [createChOpen, setCreateChOpen] = useState(false);
  const [chName, setChName] = useState("");
  const [chDesc, setChDesc] = useState("");
  const [chImgFile, setChImgFile] = useState<File | null>(null);

  const bottomRef = useRef<HTMLDivElement>(null);

  // Listen to DMs & Channels list
  useEffect(() => {
    if (!user) return;

    const unsubChats = onSnapshot(
      query(
        collection(db, "chats"),
        where("participants", "array-contains", user.uid),
        limit(40)
      ),
      async (snap) => {
        const items: ChatSummaryItem[] = await Promise.all(
          snap.docs.map(async (d) => {
            const data = d.data();
            const parts = Array.isArray(data.participants)
              ? data.participants.map(String)
              : [];
            const otherId = parts.find((p) => p !== user.uid) || user.uid;
            let otherName = "";
            let otherPic = "";
            try {
              const uSnap = await getDoc(doc(db, "users", otherId));
              if (uSnap.exists()) {
                otherName = String(uSnap.data().name || uSnap.data().username || "");
                otherPic = String(uSnap.data().profilePic || "");
              }
            } catch {}
            return {
              chatId: d.id,
              otherId,
              otherName,
              otherPic,
              lastMessage: String(data.lastMessage || ""),
            };
          })
        );
        setChats(items);
      }
    );

    const unsubChannels = onSnapshot(
      query(collection(db, "channels"), orderBy("createdAt", "desc"), limit(40)),
      (snap) => {
        setChannels(
          snap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || ""),
            description: String(d.data().description || ""),
            imageUrl: String(d.data().imageUrl || ""),
            membersCount: Number(d.data().membersCount || 1),
            ownerId: String(d.data().ownerId || ""),
          }))
        );
      }
    );

    getDocs(collection(db, "users", user.uid, "myChannels"))
      .then((snap) => setJoinedChannelIds(new Set(snap.docs.map((d) => d.id))))
      .catch(() => {});

    return () => {
      unsubChats();
      unsubChannels();
    };
  }, [user]);

  // Listen to active conversation messages
  useEffect(() => {
    if (!user) return;
    if (mode === "dm" && activeChat) {
      return onSnapshot(
        query(
          collection(db, "chats", activeChat.chatId, "messages"),
          orderBy("timestamp", "asc"),
          limit(100)
        ),
        (snap) => {
          setMessages(
            snap.docs
              .filter((d) => d.data().isDeleted !== true)
              .map((d) => ({
                id: d.id,
                senderId: String(d.data().senderId || ""),
                senderName:
                  d.data().senderId === user.uid
                    ? profile?.name || ""
                    : activeChat.otherName,
                content: String(d.data().content || ""),
                type: String(d.data().type || "text"),
                timestamp: d.data().timestamp?.toDate?.()
                  ? d.data().timestamp.toDate().toLocaleTimeString(resolveIntlLocale(locale), {
                      hour: "2-digit",
                      minute: "2-digit",
                    })
                  : "",
              }))
          );
          setTimeout(() => bottomRef.current?.scrollIntoView({ behavior: "smooth" }), 50);
        }
      );
    }

    if (mode === "channels" && activeChannel) {
      return onSnapshot(
        query(
          collection(db, "channels", activeChannel.id, "messages"),
          orderBy("timestamp", "asc"),
          limit(100)
        ),
        (snap) => {
          setMessages(
            snap.docs.map((d) => ({
              id: d.id,
              senderId: String(d.data().senderId || ""),
              senderName: String(d.data().senderName || ""),
              content: String(d.data().content || ""),
              type: String(d.data().type || "text"),
              timestamp: d.data().timestamp?.toDate?.()
                ? d.data().timestamp.toDate().toLocaleTimeString(resolveIntlLocale(locale), {
                    hour: "2-digit",
                    minute: "2-digit",
                  })
                : "",
            }))
          );
          setTimeout(() => bottomRef.current?.scrollIntoView({ behavior: "smooth" }), 50);
        }
      );
    }
  }, [user, mode, activeChat, activeChannel, profile?.name, locale]);

  const handleSearchUsers = async (e: React.FormEvent) => {
    e.preventDefault();
    const qStr = userSearch.trim().toLowerCase();
    if (!qStr) return;
    const snap = await getDocs(
      query(
        collection(db, "users"),
        orderBy("name_lowercase"),
        where("name_lowercase", ">=", qStr),
        where("name_lowercase", "<=", `${qStr}\uf8ff`),
        limit(12)
      )
    ).catch(() => null);
    if (!snap) return;
    setSearchResults(
      snap.docs
        .filter((d) => d.id !== user?.uid)
        .map((d) => ({
          uid: d.id,
          name: String(d.data().name || d.data().username || ""),
          profilePic: String(d.data().profilePic || ""),
        }))
    );
  };

  const startDirectChat = async (target: {
    uid: string;
    name: string;
    profilePic: string;
  }) => {
    if (!user) return;
    const ids = [user.uid, target.uid].sort();
    const chatId = `${ids[0]}_${ids[1]}`;
    const existing = chats.find((c) => c.chatId === chatId);
    if (existing) {
      setActiveChat(existing);
      setSearchResults([]);
      setUserSearch("");
      return;
    }

    await setDoc(
      doc(db, "chats", chatId),
      {
        participants: ids,
        createdAt: serverTimestamp(),
        lastMessage: "",
        lastMessageTimestamp: serverTimestamp(),
      },
      { merge: true }
    );
    const created: ChatSummaryItem = {
      chatId,
      otherId: target.uid,
      otherName: target.name,
      otherPic: target.profilePic,
      lastMessage: "",
    };
    setActiveChat(created);
    setSearchResults([]);
    setUserSearch("");
  };

  const sendMessageText = async (
    e?: React.FormEvent,
    overrideContent?: string,
    overrideType = "text"
  ) => {
    if (e) e.preventDefault();
    const text = (overrideContent ?? draft).trim();
    if (!user || !text || sending) return;
    setSending(true);
    try {
      if (mode === "dm" && activeChat) {
        await addDoc(collection(db, "chats", activeChat.chatId, "messages"), {
          senderId: user.uid,
          receiverId: activeChat.otherId,
          content: text,
          type: overrideType,
          timestamp: serverTimestamp(),
          isRead: false,
          isDeleted: false,
        });
        await updateDoc(doc(db, "chats", activeChat.chatId), {
          lastMessage: overrideType === "image" ? `📷 ${t("webPhotoLabel", "Photo")}` : text,
          lastMessageTimestamp: serverTimestamp(),
          lastSenderId: user.uid,
        });
      } else if (mode === "channels" && activeChannel) {
        if (!joinedChannelIds.has(activeChannel.id)) {
          await joinChannel(activeChannel);
        }
        await addDoc(collection(db, "channels", activeChannel.id, "messages"), {
          senderId: user.uid,
          senderName: profile?.name || user.displayName || t("webMemberDefault", "Member"),
          senderImage: profile?.profilePic || user.photoURL || "",
          content: text,
          type: overrideType,
          timestamp: serverTimestamp(),
        });
      }
      if (!overrideContent) setDraft("");
    } finally {
      setSending(false);
    }
  };

  const handleUploadImage = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    const folder =
      mode === "dm" && activeChat
        ? activeChat.chatId
        : activeChannel
          ? `channel_${activeChannel.id}`
          : user.uid;
    const url = await uploadCompressedWebImage({
      file,
      storagePath: `chat_images/${folder}/${user.uid}_${Date.now()}.jpg`,
      preset: "post",
    });
    await sendMessageText(undefined, url, "image");
  };

  const joinChannel = async (ch: ChannelItem) => {
    if (!user) return;
    const batch = writeBatch(db);
    batch.set(doc(db, "channels", ch.id, "members", user.uid), {
      userId: user.uid,
      role: "member",
      joinedAt: serverTimestamp(),
    });
    batch.set(doc(db, "users", user.uid, "myChannels", ch.id), {
      channelId: ch.id,
      joinedAt: serverTimestamp(),
    });
    batch.update(doc(db, "channels", ch.id), { membersCount: increment(1) });
    await batch.commit().catch(() => {});
    setJoinedChannelIds((prev) => new Set(prev).add(ch.id));
  };

  const handleCreateChannel = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !chName.trim()) return;
    const newRef = doc(collection(db, "channels"));
    let imgUrl = "";
    if (chImgFile) {
      imgUrl = await uploadCompressedWebImage({
        file: chImgFile,
        storagePath: `channel_images/${user.uid}_${Date.now()}.jpg`,
        preset: "avatar",
      });
    }
    const batch = writeBatch(db);
    batch.set(newRef, {
      id: newRef.id,
      name: chName.trim(),
      description: chDesc.trim(),
      imageUrl: imgUrl,
      ownerId: user.uid,
      createdAt: serverTimestamp(),
      membersCount: 1,
      type: "public",
    });
    batch.set(doc(db, "channels", newRef.id, "members", user.uid), {
      userId: user.uid,
      role: "admin",
      joinedAt: serverTimestamp(),
    });
    batch.set(doc(db, "users", user.uid, "myChannels", newRef.id), {
      channelId: newRef.id,
      joinedAt: serverTimestamp(),
    });
    await batch.commit();
    setChName("");
    setChDesc("");
    setChImgFile(null);
    setCreateChOpen(false);
    setJoinedChannelIds((prev) => new Set(prev).add(newRef.id));
  };

  if (!loading && !user) {
    return (
      <div className="mx-auto max-w-[680px] px-4 py-16">
        <div className="folio-bento p-8 text-center space-y-4">
          <MessageCircle className="h-9 w-9 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("messages", "Mesajlar & Kanallar")}
          </h1>
          <p className="text-sm text-ink-secondary">
            {t(
              "webMessagesLoginPrompt",
              "Sign in to chat with readers and writers and join channels."
            )}
          </p>
          <Link href="/login?next=%2Fmessages" className="folio-btn folio-btn-coral">
            {t("login", "Login")}
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1380px] px-4 py-6 sm:px-6 lg:px-8">
      <div className="folio-bento overflow-hidden grid grid-cols-1 md:grid-cols-12 min-h-[76vh]">
        {/* Left Sidebar: DMs & Channels List */}
        <aside className="md:col-span-4 lg:col-span-3 border-b md:border-b-0 md:border-r border-border-subtle flex flex-col">
          <div className="p-4 border-b border-border-subtle space-y-3">
            <div className="grid grid-cols-2 gap-1.5">
              <button
                type="button"
                onClick={() => setMode("dm")}
                className={`folio-btn !py-2 !text-xs ${
                  mode === "dm" ? "folio-btn-coral" : "folio-btn-outline"
                }`}
              >
                <MessageCircle className="h-3.5 w-3.5" />
                <span>{t("webDirectTab", "Direct")}</span>
              </button>
              <button
                type="button"
                onClick={() => setMode("channels")}
                className={`folio-btn !py-2 !text-xs ${
                  mode === "channels" ? "folio-btn-coral" : "folio-btn-outline"
                }`}
              >
                <Hash className="h-3.5 w-3.5" />
                <span>{t("channels", "Channels")}</span>
              </button>
            </div>

            {mode === "dm" ? (
              <form onSubmit={handleSearchUsers} className="relative">
                <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
                <input
                  type="search"
                  value={userSearch}
                  onChange={(e) => setUserSearch(e.target.value)}
                  placeholder={t("webSearchUserHint", "Search & message user...")}
                  className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-xs"
                />
              </form>
            ) : (
              <button
                type="button"
                onClick={() => setCreateChOpen(true)}
                className="folio-btn folio-btn-contrast w-full !py-2 !text-xs"
              >
                <Plus className="h-3.5 w-3.5" />
                <span>{t("createChannel", "Create New Channel")}</span>
              </button>
            )}
          </div>

          <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
            {mode === "dm" ? (
              <>
                {searchResults.map((u) => (
                  <button
                    key={u.uid}
                    type="button"
                    onClick={() => startDirectChat(u)}
                    className="w-full p-3 flex items-center gap-3 text-left bg-[var(--signal-coral)]/5 hover:bg-elevated cursor-pointer"
                  >
                    <UserIcon className="h-5 w-5 text-coral shrink-0" />
                    <div className="text-xs font-bold">
                      {u.name || t("webUserDefault", "User")} ({t("webStartChatAction", "Start Chat")})
                    </div>
                  </button>
                ))}
                {chats.length === 0 ? (
                  <p className="p-6 text-center text-xs text-ink-muted">
                    {t("noMessagesYet", "No messages yet.")}
                  </p>
                ) : (
                  chats.map((c) => (
                    <button
                      key={c.chatId}
                      type="button"
                      onClick={() => setActiveChat(c)}
                      className={`w-full p-3.5 flex items-center gap-3 text-left transition-colors cursor-pointer ${
                        activeChat?.chatId === c.chatId
                          ? "bg-[var(--signal-coral)]/10"
                          : "hover:bg-elevated/60"
                      }`}
                    >
                      <div className="h-10 w-10 rounded-full border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                        <SafeImg
                          src={c.otherPic}
                          alt={c.otherName}
                          className="h-full w-full object-cover"
                          fallback={<UserIcon className="h-4 w-4 text-ink-secondary" />}
                        />
                      </div>
                      <div className="min-w-0 flex-1">
                        <div className="text-sm font-bold truncate">
                          {c.otherName || t("webUserDefault", "User")}
                        </div>
                        <div className="text-xs text-ink-muted truncate">
                          {c.lastMessage || t("webStartConversationHint", "Start chatting...")}
                        </div>
                      </div>
                    </button>
                  ))
                )}
              </>
            ) : channels.length === 0 ? (
              <p className="p-6 text-center text-xs text-ink-muted">
                {t("noChannels", "No channels yet.")}
              </p>
            ) : (
              channels.map((ch) => (
                <button
                  key={ch.id}
                  type="button"
                  onClick={() => setActiveChannel(ch)}
                  className={`w-full p-3.5 flex items-center gap-3 text-left transition-colors cursor-pointer ${
                    activeChannel?.id === ch.id
                      ? "bg-[var(--signal-coral)]/10"
                      : "hover:bg-elevated/60"
                  }`}
                >
                  <div className="h-10 w-10 rounded-[10px] border border-border-subtle bg-elevated overflow-hidden shrink-0 flex items-center justify-center">
                    <SafeImg
                      src={ch.imageUrl}
                      alt={ch.name || t("webChannelDefault", "Channel")}
                      className="h-full w-full object-cover"
                      fallback={<Hash className="h-4 w-4 text-coral" />}
                    />
                  </div>
                  <div className="min-w-0 flex-1">
                    <div className="text-sm font-bold truncate">
                      {ch.name || t("webChannelDefault", "Channel")}
                    </div>
                    <div className="folio-mono text-[11px] text-ink-muted flex items-center gap-1">
                      <Users className="h-3 w-3" /> {ch.membersCount}
                    </div>
                  </div>
                </button>
              ))
            )}
          </div>
        </aside>

        {/* Main Chat Pane */}
        <section className="md:col-span-8 lg:col-span-9 flex flex-col max-h-[76vh]">
          {(mode === "dm" && activeChat) || (mode === "channels" && activeChannel) ? (
            <>
              <div className="p-4 border-b border-border-subtle flex items-center justify-between">
                <div>
                  <h2 className="folio-display text-lg font-bold">
                    {mode === "dm"
                      ? activeChat?.otherName || t("webUserDefault", "User")
                      : `# ${activeChannel?.name || t("webChannelDefault", "Channel")}`}
                  </h2>
                  {mode === "channels" && activeChannel?.description && (
                    <p className="text-xs text-ink-secondary">{activeChannel.description}</p>
                  )}
                </div>

                {mode === "channels" &&
                  activeChannel &&
                  !joinedChannelIds.has(activeChannel.id) && (
                    <button
                      type="button"
                      onClick={() => joinChannel(activeChannel)}
                      className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                    >
                      {t("joinChannel", "Join Channel")}
                    </button>
                  )}
              </div>

              <div className="flex-1 overflow-y-auto p-5 space-y-3">
                {messages.map((m) => {
                  const mine = m.senderId === user?.uid;
                  return (
                    <div
                      key={m.id}
                      className={`flex flex-col ${mine ? "items-end" : "items-start"}`}
                    >
                      <div className="text-[11px] text-ink-muted mb-0.5 px-1">
                        {m.senderName ||
                          (m.senderId === user?.uid
                            ? t("webYouLabel", "You")
                            : t("webMemberDefault", "Member"))}{" "}
                        · {m.timestamp}
                      </div>
                      <div
                        className={`max-w-[75%] rounded-[16px] px-4 py-2.5 text-sm ${
                          mine
                            ? "bg-[var(--signal-coral)] text-white"
                            : "bg-elevated text-ink-primary border border-border-subtle"
                        }`}
                      >
                        {m.type === "image" ? (
                          <SafeImg
                            src={m.content}
                            alt={t("webImageAlt", "Image")}
                            className="max-h-64 rounded-[10px]"
                            fallback={
                              <span className="text-xs opacity-70">
                                {t("webImageLoadError", "Image failed to load")}
                              </span>
                            }
                          />
                        ) : (
                          <p className="whitespace-pre-wrap">{m.content}</p>
                        )}
                      </div>
                    </div>
                  );
                })}
                <div ref={bottomRef} />
              </div>

              <form
                onSubmit={(e) => sendMessageText(e)}
                className="p-3.5 border-t border-border-subtle flex items-center gap-2"
              >
                <label className="folio-btn folio-btn-outline !p-2.5 cursor-pointer shrink-0">
                  <ImageIcon className="h-4 w-4 text-coral" />
                  <input
                    type="file"
                    accept="image/*"
                    onChange={handleUploadImage}
                    className="sr-only"
                  />
                </label>
                <input
                  type="text"
                  value={draft}
                  onChange={(e) => setDraft(e.target.value)}
                  placeholder={t("writeMessage", "Write message...")}
                  className="h-10 flex-1 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm focus:border-coral focus:outline-none"
                />
                <button
                  type="submit"
                  disabled={!draft.trim() || sending}
                  className="folio-btn folio-btn-coral !px-4"
                >
                  <Send className="h-4 w-4" />
                </button>
              </form>
            </>
          ) : (
            <div className="flex-1 flex flex-col items-center justify-center p-10 text-center text-ink-muted space-y-2">
              <MessageCircle className="h-10 w-10 text-coral opacity-60" />
              <p className="font-semibold text-sm">
                {t("webSelectChatOrChannel", "Select a chat or channel from the left list.")}
              </p>
            </div>
          )}
        </section>
      </div>

      {createChOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleCreateChannel} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("createChannelTitle", "New Community Channel")}
              </h3>
              <button type="button" onClick={() => setCreateChOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <input
              type="text"
              required
              value={chName}
              onChange={(e) => setChName(e.target.value)}
              placeholder={t("channelName", "Channel name")}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              value={chDesc}
              onChange={(e) => setChDesc(e.target.value)}
              placeholder={t("channelDesc", "Description...")}
              className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <label className="folio-btn folio-btn-outline w-full cursor-pointer">
              <ImageIcon className="h-4 w-4" />
              <span>
                {chImgFile
                  ? t("webChannelImageSelected", "Channel Image Selected")
                  : t("webUploadChannelImage", "Upload Channel Image")}
              </span>
              <input
                type="file"
                accept="image/*"
                onChange={(e) => setChImgFile(e.target.files?.[0] || null)}
                className="sr-only"
              />
            </label>
            <div className="flex justify-end gap-2">
              <button type="button" onClick={() => setCreateChOpen(false)} className="folio-btn folio-btn-outline">
                {t("cancel", "Cancel")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral">
                {t("create", "Create")}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
