"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  limitToLast,
  onSnapshot,
  orderBy,
  query,
  where,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  BookOpen,
  CheckCircle2,
  Copy,
  Headphones,
  HelpCircle,
  Mail,
  MessageSquare,
  Search,
  Send,
  Star,
  Ticket,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { db, functions } from "@/lib/firebase-client";
import {
  ACTIVE_TICKET_STATUSES,
  getSupportCategoryLabel,
  getSupportStatusLabel,
  SupportCategory,
  VALID_SUPPORT_CATEGORIES,
} from "@/lib/admin-rbac";

interface SupportTicketDoc {
  id: string;
  category: string;
  subject: string;
  status: string;
  lastMessageText?: string;
  assignedAdminName?: string;
  rating?: number;
}

interface SupportMessageDoc {
  id: string;
  senderId: string;
  senderRole: "user" | "admin" | "system";
  senderName: string;
  text: string;
}

type FaqCategoryId =
  | "all"
  | "reading"
  | "writing"
  | "audio_interactive"
  | "monetization"
  | "account_safety"
  | "community"
  | "technical";

export function HelpAndLiveSupportClient() {
  const sp = useSearchParams();
  const initialTab = sp.get("tab") === "tickets" ? "tickets" : "faq";
  const initialTicketParam = sp.get("ticket") || "";

  const { user } = useAuth();
  const { t } = useI18n();

  const [mainTab, setMainTab] = useState<"faq" | "tickets">(
    initialTicketParam ? "tickets" : initialTab
  );
  const [faqCategory, setFaqCategory] = useState<FaqCategoryId>("all");
  const [searchQuery, setSearchQuery] = useState("");
  const [banner, setBanner] = useState<{ type: "ok" | "err"; text: string } | null>(
    null
  );

  // Tickets & Live Chat state
  const [tickets, setTickets] = useState<SupportTicketDoc[]>([]);
  const [loadingTickets, setLoadingTickets] = useState(false);
  const [selectedTicketId, setSelectedTicketId] = useState<string>(initialTicketParam);
  const [selectedTicketLive, setSelectedTicketLive] =
    useState<SupportTicketDoc | null>(null);
  const [messages, setMessages] = useState<SupportMessageDoc[]>([]);
  const [chatInput, setChatInput] = useState("");
  const [sendingMsg, setSendingMsg] = useState(false);
  const [closingChat, setClosingChat] = useState(false);
  const [ratingVal, setRatingVal] = useState(0);

  // Start Live Support Modal
  const [launcherOpen, setLauncherOpen] = useState(false);
  const [chosenCategory, setChosenCategory] = useState<SupportCategory>("general");
  const [subjectInput, setSubjectInput] = useState("");
  const [initialMessage, setInitialMessage] = useState("");
  const [creatingTicket, setCreatingTicket] = useState(false);

  const msgEndRef = useRef<HTMLDivElement | null>(null);

  const loadMyTickets = useCallback(async () => {
    if (!user) return;
    setLoadingTickets(true);
    try {
      const [snap, legacySnap] = await Promise.all([
        getDocs(
          query(
            collection(db, "support_tickets"),
            where("userId", "==", user.uid),
            orderBy("updatedAt", "desc"),
            limit(25)
          )
        ),
        getDocs(
          query(
            collection(db, "user_feedback"),
            where("userId", "==", user.uid),
            orderBy("createdAt", "desc"),
            limit(10)
          )
        ).catch(() => null),
      ]);
      const liveRows: SupportTicketDoc[] = snap.docs.map((d) => {
        const data = d.data();
        return {
          id: d.id,
          category: String(data.category || "general"),
          subject: String(data.subject || ""),
          status: String(data.status || "waiting"),
          lastMessageText: String(data.lastMessageText || ""),
          assignedAdminName: data.assignedAdminName
            ? String(data.assignedAdminName)
            : undefined,
          rating: typeof data.rating === "number" ? data.rating : 0,
        };
      });
      const legacyRows: SupportTicketDoc[] = legacySnap
        ? legacySnap.docs.map((d) => {
            const data = d.data();
            return {
              id: `legacy_${d.id}`,
              category: "general",
              subject: String(data.subject || t("generalFeedback", "Feedback")),
              status: data.adminReply ? "resolved" : "closed",
              lastMessageText: String(data.adminReply || data.message || ""),
            };
          })
        : [];
      setTickets([...liveRows, ...legacyRows]);
    } catch {
      // fallback silently
    } finally {
      setLoadingTickets(false);
    }
  }, [user]);

  useEffect(() => {
    if (user) {
      loadMyTickets();
    }
  }, [user, loadMyTickets]);

  // Listen ONLY to an active open ticket; closed/legacy tickets use zero-listener one-shot getDocs (billing-safe!)
  useEffect(() => {
    if (!user || !selectedTicketId) {
      setSelectedTicketLive(null);
      setMessages([]);
      return;
    }
    if (selectedTicketId.startsWith("legacy_")) {
      const found = tickets.find((tk) => tk.id === selectedTicketId) || null;
      setSelectedTicketLive(found);
      setMessages(
        found
          ? [
              {
                id: "legacy_msg",
                senderId: user.uid,
                senderRole: "system",
                senderName: "Codex",
                text: found.lastMessageText || "",
              },
            ]
          : []
      );
      return;
    }

    let cancelled = false;
    let unsubTicket: (() => void) | null = null;
    let unsubMsgs: (() => void) | null = null;

    const mapMsgs = (docs: Array<{ id: string; data: () => Record<string, unknown> }>) =>
      docs.map((d) => {
        const m = d.data();
        return {
          id: d.id,
          senderId: String(m.senderId || ""),
          senderRole: (m.senderRole as "user" | "admin" | "system") || "user",
          senderName: String(m.senderName || ""),
          text: String(m.text || ""),
        };
      });

    const selectedSummary = tickets.find((tk) => tk.id === selectedTicketId);
    const knownClosed =
      selectedSummary &&
      !(ACTIVE_TICKET_STATUSES as readonly string[]).includes(selectedSummary.status);

    if (knownClosed) {
      // Closed ticket: one-shot fetch, 0 persistent listeners!
      Promise.all([
        getDoc(doc(db, "support_tickets", selectedTicketId)),
        getDocs(
          query(
            collection(db, "support_tickets", selectedTicketId, "messages"),
            orderBy("createdAt", "asc"),
            limitToLast(60)
          )
        ),
      ])
        .then(([tSnap, mSnap]) => {
          if (cancelled) return;
          if (tSnap.exists()) {
            const d = tSnap.data();
            setSelectedTicketLive({
              id: tSnap.id,
              category: String(d.category || "general"),
              subject: String(d.subject || ""),
              status: String(d.status || "closed"),
              lastMessageText: String(d.lastMessageText || ""),
              assignedAdminName: d.assignedAdminName ? String(d.assignedAdminName) : undefined,
              rating: typeof d.rating === "number" ? d.rating : 0,
            });
          }
          setMessages(mapMsgs(mSnap.docs));
        })
        .catch(() => {});
      return () => {
        cancelled = true;
      };
    }

    unsubTicket = onSnapshot(
      doc(db, "support_tickets", selectedTicketId),
      (snap) => {
        if (!snap.exists()) return;
        const d = snap.data();
        const st = String(d.status || "waiting");
        setSelectedTicketLive({
          id: snap.id,
          category: String(d.category || "general"),
          subject: String(d.subject || ""),
          status: st,
          lastMessageText: String(d.lastMessageText || ""),
          assignedAdminName: d.assignedAdminName ? String(d.assignedAdminName) : undefined,
          rating: typeof d.rating === "number" ? d.rating : 0,
        });
        // Auto-detach live listeners the moment ticket closes/resolves
        if (!(ACTIVE_TICKET_STATUSES as readonly string[]).includes(st)) {
          unsubMsgs?.();
          unsubMsgs = null;
          unsubTicket?.();
          unsubTicket = null;
        }
      },
      () => {}
    );

    unsubMsgs = onSnapshot(
      query(
        collection(db, "support_tickets", selectedTicketId, "messages"),
        orderBy("createdAt", "asc"),
        limitToLast(60)
      ),
      (snap) => {
        setMessages(mapMsgs(snap.docs));
        setTimeout(() => msgEndRef.current?.scrollIntoView({ behavior: "smooth" }), 80);
      },
      () => {}
    );

    return () => {
      cancelled = true;
      unsubTicket?.();
      unsubMsgs?.();
    };
  }, [user, selectedTicketId, tickets]);

  const activeTicket = useMemo(
    () =>
      tickets.find((tk) =>
        (ACTIVE_TICKET_STATUSES as readonly string[]).includes(tk.status)
      ) || null,
    [tickets]
  );

  const allFaqs = useMemo(
    () => [
      // Reading & Library
      { cat: "reading", q: t("helpFaq01Q", "How do I read a story?"), a: t("helpFaq01A", "") },
      { cat: "reading", q: t("helpFaq02Q", "How does text-to-speech (TTS) work?"), a: t("helpFaq02A", "") },
      { cat: "reading", q: t("helpFaq03Q", "How do I comment on a chapter?"), a: t("helpFaq03A", "") },
      { cat: "reading", q: t("helpFaq04Q", "How do I share a quote?"), a: t("helpFaq04A", "") },
      { cat: "reading", q: t("helpFaq13Q", "How do I add a story to my library?"), a: t("helpFaq13A", "") },
      { cat: "reading", q: t("helpFaq14Q", "How does offline reading work?"), a: t("helpFaq14A", "") },
      { cat: "reading", q: t("helpFaq15Q", "Where can I see my reading history?"), a: t("helpFaq15A", "") },
      { cat: "reading", q: t("helpFaq20Q", "How do Reading Lists work?"), a: t("helpFaq20A", "") },
      // Writing & Studio
      { cat: "writing", q: t("helpFaq05Q", "How do I write a story?"), a: t("helpFaq05A", "") },
      { cat: "writing", q: t("helpFaq06Q", "What story formats are available?"), a: t("helpFaq06A", "") },
      { cat: "writing", q: t("helpFaq08Q", "What is Story World?"), a: t("helpFaq08A", "") },
      { cat: "writing", q: t("helpV2NewFaqCoAuthorQ", "Can multiple writers co-author a story?"), a: t("helpV2NewFaqCoAuthorA", "") },
      // Audio & Interactive
      { cat: "audio_interactive", q: t("helpV2NewFaqInteractiveQ", "How do Interactive Branching Stories work?"), a: t("helpV2NewFaqInteractiveA", "") },
      { cat: "audio_interactive", q: t("helpV2NewFaqAudioStudioQ", "How do I record or upload audio narrations?"), a: t("helpV2NewFaqAudioStudioA", "") },
      { cat: "audio_interactive", q: t("helpFaq07Q", "Can I add voice notes to my story?"), a: t("helpFaq07A", "") },
      { cat: "audio_interactive", q: t("helpFaq16Q", "What is the Audio Studio?"), a: t("helpFaq16A", "") },
      { cat: "audio_interactive", q: t("helpFaq17Q", "How do I listen to audio narrations?"), a: t("helpFaq17A", "") },
      // Monetization
      { cat: "monetization", q: t("helpFaq09Q", "What are Codex Coins and how do I earn them?"), a: t("helpFaq09A", "", { store: "App Store / Google Play" }) },
      { cat: "monetization", q: t("helpFaq10Q", "How do I unlock locked chapters?"), a: t("helpFaq10A", "") },
      { cat: "monetization", q: t("helpFaq11Q", "How do authors earn money?"), a: t("helpFaq11A", "") },
      { cat: "monetization", q: t("helpFaq12Q", "Can I tip an author?"), a: t("helpFaq12A", "") },
      { cat: "monetization", q: t("helpFaq24Q", "What benefits does Premium membership offer?"), a: t("helpFaq24A", "", { store: "App Store / Google Play" }) },
      { cat: "monetization", q: t("helpV2NewFaqWriterSubQ", "How do Writer Subscriptions and custom chapter pricing work?"), a: t("helpV2NewFaqWriterSubA", "") },
      // Account & 13-17 Safety
      { cat: "account_safety", q: t("helpV2NewFaqMinorSafetyQ", "How does Codex protect users aged 13–17?"), a: t("helpV2NewFaqMinorSafetyA", "") },
      { cat: "account_safety", q: t("helpFaq25Q", "How do I edit my profile?"), a: t("helpFaq25A", "") },
      { cat: "account_safety", q: t("helpFaq26Q", "How do I change the app language?"), a: t("helpFaq26A", "") },
      { cat: "account_safety", q: t("helpFaq27Q", "How do I switch between dark and light mode?"), a: t("helpFaq27A", "") },
      { cat: "account_safety", q: t("helpFaq29Q", "How do I block a user?"), a: t("helpFaq29A", "") },
      { cat: "account_safety", q: t("helpFaq30Q", "How do I delete my account?"), a: t("helpFaq30A", "") },
      // Community & Clubs
      { cat: "community", q: t("helpV2NewFaqBookClubsQ", "What are Book Clubs and how do I join?"), a: t("helpV2NewFaqBookClubsA", "") },
      { cat: "community", q: t("helpFaq18Q", "What is the Match system?"), a: t("helpFaq18A", "") },
      { cat: "community", q: t("helpFaq19Q", "What is the Discussions section?"), a: t("helpFaq19A", "") },
      { cat: "community", q: t("helpFaq21Q", "How does chat/messaging work?"), a: t("helpFaq21A", "") },
      { cat: "community", q: t("helpFaq22Q", "How does the Leaderboard work?"), a: t("helpFaq22A", "") },
      // Technical
      { cat: "technical", q: t("helpFaq23Q", "What is Codex AI?"), a: t("helpFaq23A", "") },
      { cat: "technical", q: t("helpFaq28Q", "How do I manage notifications?"), a: t("helpFaq28A", "") },
    ].filter((x) => x.q && x.a),
    [t]
  );

  const filteredFaqs = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return allFaqs.filter((f) => {
      if (faqCategory !== "all" && f.cat !== faqCategory) return false;
      if (!q) return true;
      return f.q.toLowerCase().includes(q) || f.a.toLowerCase().includes(q);
    });
  }, [allFaqs, faqCategory, searchQuery]);

  const handleStartTicket = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || creatingTicket || initialMessage.trim().length < 3) return;
    setCreatingTicket(true);
    try {
      const fn = httpsCallable<
        { category: string; subject: string; message: string; platform: string },
        { ticketId: string }
      >(functions, "createSupportTicket");
      const res = await fn({
        category: chosenCategory,
        subject:
          subjectInput.trim() || getSupportCategoryLabel(chosenCategory, t),
        message: initialMessage.trim(),
        platform: "web",
      });
      setLauncherOpen(false);
      setSubjectInput("");
      setInitialMessage("");
      setMainTab("tickets");
      setSelectedTicketId(res.data.ticketId);
      await loadMyTickets();
    } catch (err) {
      setBanner({
        type: "err",
        text: err instanceof Error ? err.message : "Could not start live support.",
      });
    } finally {
      setCreatingTicket(false);
    }
  };

  const handleSendMessage = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!selectedTicketId || !chatInput.trim() || sendingMsg) return;
    setSendingMsg(true);
    try {
      const fn = httpsCallable(functions, "sendSupportMessage");
      await fn({ ticketId: selectedTicketId, text: chatInput.trim() });
      setChatInput("");
    } catch (err) {
      setBanner({
        type: "err",
        text: err instanceof Error ? err.message : "Message could not be sent.",
      });
    } finally {
      setSendingMsg(false);
    }
  };

  const handleCloseTicket = async () => {
    if (!selectedTicketId || closingChat) return;
    setClosingChat(true);
    try {
      const fn = httpsCallable(functions, "closeSupportTicket");
      await fn({ ticketId: selectedTicketId });
      await loadMyTickets();
    } finally {
      setClosingChat(false);
    }
  };

  const handleRate = async (stars: number) => {
    if (!selectedTicketId) return;
    setRatingVal(stars);
    try {
      const fn = httpsCallable(functions, "rateSupportTicket");
      await fn({ ticketId: selectedTicketId, rating: stars });
    } catch {}
  };

  const selectedIsActive =
    selectedTicketLive &&
    (ACTIVE_TICKET_STATUSES as readonly string[]).includes(
      selectedTicketLive.status
    );

  return (
    <div className="mx-auto max-w-[1200px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      {/* Nocturnal Literary Help & Live Support Hero */}
      <section className="rounded-[24px] border border-[#F97316]/30 bg-gradient-to-br from-[#0E1017] via-[#131722] to-[#1D1513] p-6 sm:p-8 text-[#FAF7F2] shadow-lg space-y-5">
        <div className="flex flex-wrap items-start justify-between gap-4">
          <div className="space-y-2 max-w-2xl">
            <span className="inline-flex items-center gap-1.5 rounded-full border border-[#F97316]/40 bg-[#F97316]/15 px-3 py-0.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-[#F97316]">
              <HelpCircle className="h-3 w-3" />
              {t("helpV2Badge", "HELP CENTER")}
            </span>
            <h1 className="folio-display text-2xl sm:text-4xl font-bold">
              {t("helpV2Headline", "How can we help you today?")}
            </h1>
            <p className="text-sm text-[#FAF7F2]/75">
              {activeTicket
                ? t(
                    "liveSupportActiveBanner",
                    "You have an active live support conversation"
                  )
                : t(
                    "liveSupportSubtitle",
                    "Connect directly with the right specialist team"
                  )}
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-2.5">
            {user ? (
              <button
                type="button"
                onClick={() => {
                  if (activeTicket) {
                    setMainTab("tickets");
                    setSelectedTicketId(activeTicket.id);
                  } else {
                    setLauncherOpen(true);
                  }
                }}
                className="inline-flex items-center gap-2 rounded-[14px] bg-[#F97316] hover:bg-[#EA580C] px-5 py-3 text-xs font-bold text-white shadow-md cursor-pointer transition-colors"
              >
                <Headphones className="h-4 w-4" />
                <span>
                  {activeTicket
                    ? t("liveSupportOpenChatBtn", "Open Live Chat")
                    : t("liveSupportStartBtn", "Start Live Support")}
                </span>
              </button>
            ) : (
              <Link
                prefetch={false}
                href="/login?next=%2Fhelp"
                className="inline-flex items-center gap-2 rounded-[14px] bg-[#F97316] px-5 py-3 text-xs font-bold text-white"
              >
                <Headphones className="h-4 w-4" />
                <span>{t("liveSupportStartBtn", "Start Live Support")}</span>
              </Link>
            )}

            <button
              type="button"
              onClick={() => {
                navigator.clipboard
                  ?.writeText("hello@codexstories.com")
                  .then(() =>
                    setBanner({
                      type: "ok",
                      text: `${t("copied", "Copied")}: hello@codexstories.com`,
                    })
                  )
                  .catch(() => {});
              }}
              className="inline-flex items-center gap-1.5 rounded-[14px] border border-white/15 bg-white/10 hover:bg-white/15 px-4 py-3 text-xs font-bold text-[#FAF7F2] cursor-pointer"
            >
              <Copy className="h-3.5 w-3.5" />
              <span>hello@codexstories.com</span>
            </button>
          </div>
        </div>

        {/* Main Segmented Switch */}
        <div className="flex flex-wrap gap-2 pt-1">
          <button
            type="button"
            onClick={() => setMainTab("faq")}
            className={`inline-flex items-center gap-2 rounded-[12px] px-4 py-2 text-xs font-bold cursor-pointer ${
              mainTab === "faq"
                ? "bg-[#F97316] text-white"
                : "bg-white/[0.07] text-[#FAF7F2]/80 hover:bg-white/[0.14]"
            }`}
          >
            <BookOpen className="h-3.5 w-3.5" />
            <span>
              {t("liveSupportFaqTab", "Knowledge Base")} ({allFaqs.length})
            </span>
          </button>
          {user && (
            <button
              type="button"
              onClick={() => {
                setMainTab("tickets");
                loadMyTickets();
              }}
              className={`inline-flex items-center gap-2 rounded-[12px] px-4 py-2 text-xs font-bold cursor-pointer ${
                mainTab === "tickets"
                  ? "bg-[#F97316] text-white"
                  : "bg-white/[0.07] text-[#FAF7F2]/80 hover:bg-white/[0.14]"
              }`}
            >
              <Ticket className="h-3.5 w-3.5" />
              <span>
                {t("liveSupportMyTicketsTab", "My Tickets")} ({tickets.length})
              </span>
            </button>
          )}
        </div>
      </section>

      {banner && (
        <div
          className={`folio-bento p-4 text-sm font-semibold flex items-center justify-between ${
            banner.type === "ok"
              ? "border-emerald-500/40 text-emerald-600 dark:text-emerald-400"
              : "border-[var(--status-danger)] text-[var(--status-danger)]"
          }`}
        >
          <span>{banner.text}</span>
          <button type="button" onClick={() => setBanner(null)} className="cursor-pointer">
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      {/* TAB 1: CATEGORIZED KNOWLEDGE BASE */}
      {mainTab === "faq" && (
        <div className="space-y-4">
          <div className="folio-bento p-4 space-y-3">
            <div className="relative">
              <Search className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-muted" />
              <input
                type="search"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder={t(
                  "helpV2SearchPlaceholder",
                  "Search guides, features, or questions..."
                )}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-10 pr-4 text-sm focus:border-coral focus:outline-none"
              />
            </div>
            <div className="flex flex-wrap gap-1.5">
              {(
                [
                  ["all", t("helpV2CatAll", "All Topics")],
                  ["reading", t("helpV2CatReading", "Reading & Library")],
                  ["writing", t("helpV2CatWriting", "Writing & Studio")],
                  ["audio_interactive", t("helpV2CatAudioInteractive", "Audio & Interactive")],
                  ["monetization", t("helpV2CatMonetization", "Coins & Payouts")],
                  ["account_safety", t("helpV2CatAccountSafety", "Account & 13–17 Safety")],
                  ["community", t("helpV2CatCommunity", "Clubs & Community")],
                  ["technical", t("helpV2CatTechnical", "Technical & Moderation")],
                ] as Array<[FaqCategoryId, string]>
              ).map(([id, label]) => (
                <button
                  key={id}
                  type="button"
                  onClick={() => setFaqCategory(id)}
                  className={`rounded-full border px-3 py-1.5 text-xs font-semibold cursor-pointer transition-colors ${
                    faqCategory === id
                      ? "border-coral bg-[var(--signal-coral)]/15 text-coral"
                      : "border-border-subtle bg-elevated/60 text-ink-secondary hover:border-coral/40"
                  }`}
                >
                  {label}
                </button>
              ))}
            </div>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-3.5">
            {filteredFaqs.map((faq) => (
              <details
                key={faq.q}
                className="folio-bento p-5 group open:border-coral/45"
              >
                <summary className="folio-display text-base font-bold cursor-pointer list-none flex items-start justify-between gap-3">
                  <span>{faq.q}</span>
                  <span className="text-coral folio-mono text-xs shrink-0 group-open:rotate-45 transition-transform">
                    +
                  </span>
                </summary>
                <p className="mt-3 text-sm text-ink-secondary leading-relaxed whitespace-pre-line">
                  {faq.a}
                </p>
              </details>
            ))}
          </div>

          <div className="folio-bento p-5 flex flex-wrap items-center justify-between gap-4">
            <div className="flex items-center gap-3">
              <Mail className="h-5 w-5 text-coral" />
              <div className="text-sm font-semibold">
                {t("webContact", "Contact & Support")} · hello@codexstories.com
              </div>
            </div>
            <Link prefetch={false} href="/contact" className="folio-btn folio-btn-outline !text-xs">
              {t("webContact", "Contact Form")}
            </Link>
          </div>
        </div>
      )}

      {/* TAB 2: LIVE SUPPORT TICKETS & REAL-TIME CHAT */}
      {mainTab === "tickets" && user && (
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-start">
          {/* Ticket List */}
          <aside className="lg:col-span-4 folio-bento p-4 space-y-3">
            <div className="flex items-center justify-between">
              <h2 className="folio-display text-base font-bold">
                {t("liveSupportMyTicketsTab", "My Tickets")}
              </h2>
              {!activeTicket && (
                <button
                  type="button"
                  onClick={() => setLauncherOpen(true)}
                  className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs"
                >
                  + {t("liveSupportTitle", "Live Support")}
                </button>
              )}
            </div>

            {loadingTickets ? (
              <p className="text-xs text-ink-muted py-6 text-center">
                {t("loading", "Loading...")}
              </p>
            ) : tickets.length === 0 ? (
              <p className="text-xs text-ink-muted py-6 text-center">
                {t("liveSupportEmptyTickets", "You have no support tickets yet.")}
              </p>
            ) : (
              <div className="space-y-2">
                {tickets.map((tk) => {
                  const selected = selectedTicketId === tk.id;
                  const isAct = (ACTIVE_TICKET_STATUSES as readonly string[]).includes(
                    tk.status
                  );
                  return (
                    <button
                      key={tk.id}
                      type="button"
                      onClick={() => setSelectedTicketId(tk.id)}
                      className={`w-full text-left rounded-[14px] border p-3.5 transition-colors cursor-pointer ${
                        selected
                          ? "border-coral bg-[var(--signal-coral)]/10"
                          : "border-border-subtle bg-elevated/50 hover:border-coral/40"
                      }`}
                    >
                      <div className="flex items-center justify-between gap-2">
                        <span className="font-bold text-sm truncate">
                          {tk.subject || t("liveSupportTitle", "Live Support")}
                        </span>
                        <span
                          className={`h-2 w-2 rounded-full shrink-0 ${
                            isAct ? "bg-emerald-500" : "bg-ink-muted"
                          }`}
                        />
                      </div>
                      <div className="folio-mono text-[10px] text-coral mt-1">
                        {getSupportCategoryLabel(tk.category, t)}
                      </div>
                      <div className="text-[11px] text-ink-muted truncate mt-1">
                        {getSupportStatusLabel(tk.status, t)}
                      </div>
                    </button>
                  );
                })}
              </div>
            )}
          </aside>

          {/* Live Chat Room */}
          <section className="lg:col-span-8 folio-bento overflow-hidden flex flex-col min-h-[520px] max-h-[760px]">
            {!selectedTicketLive ? (
              <div className="flex-1 flex flex-col items-center justify-center p-10 text-center space-y-3">
                <MessageSquare className="h-10 w-10 text-ink-muted opacity-50" />
                <p className="text-sm text-ink-secondary">
                  {t("liveSupportSubtitle", "Select a conversation or start a new live support chat.")}
                </p>
              </div>
            ) : (
              <>
                <div className="px-5 py-4 border-b border-border-subtle bg-elevated/40 flex flex-wrap items-center justify-between gap-3">
                  <div>
                    <div className="folio-display text-base font-bold">
                      {selectedTicketLive.subject}
                    </div>
                    <div className="folio-mono text-[11px] text-coral">
                      {getSupportCategoryLabel(selectedTicketLive.category, t)} ·{" "}
                      {getSupportStatusLabel(selectedTicketLive.status, t)}
                      {selectedTicketLive.assignedAdminName
                        ? ` · ${selectedTicketLive.assignedAdminName}`
                        : ""}
                    </div>
                  </div>
                  {selectedIsActive && (
                    <button
                      type="button"
                      disabled={closingChat}
                      onClick={handleCloseTicket}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs text-[var(--status-danger)]"
                    >
                      <CheckCircle2 className="h-3.5 w-3.5" />
                      <span>{t("liveSupportCloseTicketBtn", "End Chat")}</span>
                    </button>
                  )}
                </div>

                <div className="flex-1 overflow-y-auto p-5 space-y-3">
                  {messages.map((m) => {
                    if (m.senderRole === "system") {
                      return (
                        <div key={m.id} className="text-center">
                          <span className="inline-block rounded-full bg-elevated px-3 py-1 folio-mono text-[10px] text-ink-muted">
                            {m.text}
                          </span>
                        </div>
                      );
                    }
                    const isMine = m.senderId === user.uid;
                    return (
                      <div
                        key={m.id}
                        className={`flex ${isMine ? "justify-end" : "justify-start"}`}
                      >
                        <div
                          className={`max-w-[78%] rounded-[16px] px-4 py-2.5 text-sm leading-relaxed ${
                            isMine
                              ? "bg-[var(--signal-coral)] text-white"
                              : "bg-[#0E1017] text-[#FAF7F2] border border-[#F97316]/30"
                          }`}
                        >
                          {!isMine && m.senderName && (
                            <div className="folio-mono text-[10px] text-[#F97316] font-bold mb-1">
                              {m.senderName}
                            </div>
                          )}
                          <div className="whitespace-pre-wrap break-words">{m.text}</div>
                        </div>
                      </div>
                    );
                  })}
                  <div ref={msgEndRef} />
                </div>

                {selectedIsActive ? (
                  <form
                    onSubmit={handleSendMessage}
                    className="p-3.5 border-t border-border-subtle space-y-1.5"
                  >
                    <div className="flex items-end gap-2">
                      <textarea
                        rows={2}
                        maxLength={15000}
                        value={chatInput}
                        onChange={(e) => setChatInput(e.target.value)}
                        onKeyDown={(e) => {
                          if (e.key === "Enter" && !e.shiftKey && !e.nativeEvent.isComposing) {
                            e.preventDefault();
                            if (selectedTicketId && chatInput.trim() && !sendingMsg) {
                              handleSendMessage(e as unknown as React.FormEvent);
                            }
                          }
                        }}
                        placeholder={t(
                          "liveSupportMessageHint",
                          "Write your message to support..."
                        )}
                        className="min-h-[48px] max-h-[220px] flex-1 resize-y overflow-y-auto rounded-[12px] border border-border-subtle bg-canvas px-3.5 py-2.5 text-sm leading-relaxed focus:border-coral focus:outline-none"
                      />
                      <button
                        type="submit"
                        disabled={sendingMsg || !chatInput.trim()}
                        className="folio-btn folio-btn-coral !px-4 !py-3 shrink-0"
                      >
                        <Send className="h-4 w-4" />
                      </button>
                    </div>
                    {chatInput.length > 500 && (
                      <div className="text-right text-[10px] folio-mono text-ink-muted">
                        {chatInput.length.toLocaleString()} / 15,000
                      </div>
                    )}
                  </form>
                ) : (
                  <div className="p-4 border-t border-border-subtle bg-elevated/40 text-center space-y-2">
                    <div className="text-xs font-bold">
                      {t("liveSupportRatePrompt", "How was your support experience?")}
                    </div>
                    <div className="flex justify-center gap-1">
                      {[1, 2, 3, 4, 5].map((star) => {
                        const active =
                          (selectedTicketLive.rating || ratingVal) >= star;
                        return (
                          <button
                            key={star}
                            type="button"
                            disabled={(selectedTicketLive.rating || 0) > 0}
                            onClick={() => handleRate(star)}
                            className="p-1 cursor-pointer"
                          >
                            <Star
                              className={`h-6 w-6 ${
                                active
                                  ? "fill-amber-400 text-amber-400"
                                  : "text-ink-muted"
                              }`}
                            />
                          </button>
                        );
                      })}
                    </div>
                  </div>
                )}
              </>
            )}
          </section>
        </div>
      )}

      {/* Start Live Support Modal */}
      {launcherOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form
            onSubmit={handleStartTicket}
            className="folio-bento w-full max-w-lg p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("liveSupportTitle", "Live Support")}
              </h3>
              <button
                type="button"
                onClick={() => setLauncherOpen(false)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="space-y-2">
              <label className="text-xs font-bold text-coral folio-mono uppercase">
                {t("liveSupportSelectCategory", "Select Support Category")}
              </label>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                {VALID_SUPPORT_CATEGORIES.map((cat) => (
                  <button
                    key={cat}
                    type="button"
                    onClick={() => setChosenCategory(cat)}
                    className={`rounded-[12px] border px-3 py-2 text-left text-xs font-semibold cursor-pointer transition-colors ${
                      chosenCategory === cat
                        ? "border-coral bg-[var(--signal-coral)]/15 text-coral"
                        : "border-border-subtle bg-elevated/60 text-ink-primary"
                    }`}
                  >
                    {getSupportCategoryLabel(cat, t)}
                  </button>
                ))}
              </div>
            </div>
            <input
              type="text"
              maxLength={200}
              value={subjectInput}
              onChange={(e) => setSubjectInput(e.target.value)}
              placeholder={t(
                "settingsV2SupportSubjectHint",
                "Subject (e.g. Audio playback, Account)"
              )}
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={5}
              required
              minLength={3}
              maxLength={15000}
              value={initialMessage}
              onChange={(e) => setInitialMessage(e.target.value)}
              placeholder={t(
                "settingsV2SupportMessageHint",
                "Describe your issue or suggestion in detail..."
              )}
              className="w-full max-h-[260px] resize-y overflow-y-auto rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm leading-relaxed"
            />
            {initialMessage.length > 500 && (
              <div className="text-right text-[10px] folio-mono text-ink-muted -mt-2">
                {initialMessage.length.toLocaleString()} / 15,000
              </div>
            )}
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setLauncherOpen(false)}
                className="folio-btn folio-btn-outline"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="submit"
                disabled={creatingTicket || initialMessage.trim().length < 3}
                className="folio-btn folio-btn-coral"
              >
                {creatingTicket
                  ? t("loading", "Loading...")
                  : t("liveSupportStartBtn", "Start Live Support")}
              </button>
            </div>
          </form>
        </div>
      )}
    </div>
  );
}
