"use client";

import React, { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import {
  collection,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import {
  Award,
  BookOpen,
  Clock,
  Compass,
  Crown,
  Gift,
  HelpCircle,
  MapPin,
  MessageCircle,
  RotateCcw,
  Send,
  Shield,
  Sparkles,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { SafeImg } from "./SafeImg";
import { db, functions } from "@/lib/firebase-client";

interface QuizCharacter {
  id: string;
  name: string;
  role?: string;
  description?: string;
  imageUrl?: string;
}

interface QuizQuestion {
  stem: string;
  options: Array<{ text: string; characterId: string }>;
}

interface PatronItem {
  id: string;
  userName: string;
  userAvatar: string;
  tier: string;
  coins: number;
}

interface WorldCharacter {
  id: string;
  name: string;
  role: string;
  description: string;
  imageUrl: string;
}

interface Props {
  storyId: string;
  storyTitle: string;
  authorId: string;
  authorName: string;
  storySummary: string;
}

export function StoryExtrasPanel({
  storyId,
  storyTitle,
  authorId,
  authorName,
  storySummary,
}: Props) {
  const router = useRouter();
  const { user, profile } = useAuth();

  // Patronage & Tip
  const [patrons, setPatrons] = useState<PatronItem[]>([]);
  const [patronPool, setPatronPool] = useState(0);
  const [patronModalOpen, setPatronModalOpen] = useState(false);
  const [selectedTier, setSelectedTier] = useState<"silver" | "gold" | "diamond">("gold");
  const [patronLoading, setPatronLoading] = useState(false);
  const [tipModalOpen, setTipModalOpen] = useState(false);
  const [tipAmount, setTipAmount] = useState(25);
  const [tipSending, setTipSending] = useState(false);
  const [statusBanner, setStatusBanner] = useState("");

  // Quiz
  const [quizEnabled, setQuizEnabled] = useState(false);
  const [quizChars, setQuizChars] = useState<QuizCharacter[]>([]);
  const [quizQuestions, setQuizQuestions] = useState<QuizQuestion[]>([]);
  const [quizOpen, setQuizOpen] = useState(false);
  const [quizStep, setQuizStep] = useState(0);
  const [quizScores, setQuizScores] = useState<Record<string, number>>({});
  const [quizResult, setQuizResult] = useState<QuizCharacter | null>(null);

  // Story World & Character Chat
  const [worldChars, setWorldChars] = useState<WorldCharacter[]>([]);
  const [glossary, setGlossary] = useState<Array<{ id: string; term: string; definition: string }>>([]);
  const [timeline, setTimeline] = useState<Array<{ id: string; title: string; date: string; description: string }>>([]);
  const [factions, setFactions] = useState<Array<{ id: string; name: string; motto: string; description: string }>>([]);
  const [mapPins, setMapPins] = useState<Array<{ id: string; title: string; description: string }>>([]);
  const [worldTab, setWorldTab] = useState<"characters" | "glossary" | "timeline" | "factions" | "map">("characters");

  // Character RP Chat
  const [chatChar, setChatChar] = useState<WorldCharacter | null>(null);
  const [chatMessages, setChatMessages] = useState<Array<{ from: "user" | "char"; text: string }>>([]);
  const [chatInput, setChatInput] = useState("");

  useEffect(() => {
    let cancelled = false;
    Promise.all([
      getDoc(doc(db, "stories", storyId)),
      getDocs(query(collection(db, "stories", storyId, "patrons"), orderBy("coins", "desc"), limit(12))),
      getDocs(query(collection(db, "stories", storyId, "characters"), limit(20))),
      getDocs(query(collection(db, "stories", storyId, "glossary"), limit(25))),
      getDocs(query(collection(db, "stories", storyId, "timeline"), orderBy("order"), limit(25))).catch(() =>
        getDocs(query(collection(db, "stories", storyId, "timeline"), limit(25)))
      ),
      getDocs(query(collection(db, "stories", storyId, "factions"), limit(20))),
      getDocs(query(collection(db, "stories", storyId, "map_pins"), limit(20))),
    ])
      .then(([sSnap, pSnap, cSnap, gSnap, tSnap, fSnap, mSnap]) => {
        if (cancelled) return;
        const sData = sSnap.data() || {};
        setPatronPool(Number(sData.patronagePool || 0));

        const rawQuiz = sData.characterQuiz as Record<string, unknown> | undefined;
        if (rawQuiz && rawQuiz.enabled === true) {
          setQuizEnabled(true);
          if (Array.isArray(rawQuiz.characters)) {
            setQuizChars(
              rawQuiz.characters.map((c: Record<string, unknown>, idx: number) => ({
                id: String(c.id || `char_${idx}`),
                name: String(c.name || "Karakter"),
                role: c.role ? String(c.role) : "",
                description: c.description ? String(c.description) : "",
                imageUrl: c.imageUrl ? String(c.imageUrl) : "",
              }))
            );
          }
          if (Array.isArray(rawQuiz.questions)) {
            setQuizQuestions(
              rawQuiz.questions.map((q: Record<string, unknown>) => ({
                stem: String(q.stem || q.question || ""),
                options: Array.isArray(q.options)
                  ? q.options.map((o: Record<string, unknown>) => ({
                      text: String(o.text || ""),
                      characterId: String(o.characterId || ""),
                    }))
                  : [],
              }))
            );
          }
        }

        setPatrons(
          pSnap.docs.map((d) => ({
            id: d.id,
            userName: String(d.data().userName || "Destekçi"),
            userAvatar: String(d.data().userAvatar || ""),
            tier: String(d.data().tier || "silver"),
            coins: Number(d.data().coins || 0),
          }))
        );
        setWorldChars(
          cSnap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || "Karakter"),
            role: String(d.data().role || ""),
            description: String(d.data().description || d.data().bio || ""),
            imageUrl: String(d.data().imageUrl || ""),
          }))
        );
        setGlossary(
          gSnap.docs.map((d) => ({
            id: d.id,
            term: String(d.data().term || ""),
            definition: String(d.data().definition || ""),
          }))
        );
        setTimeline(
          tSnap.docs.map((d) => ({
            id: d.id,
            title: String(d.data().title || ""),
            date: String(d.data().date || ""),
            description: String(d.data().description || ""),
          }))
        );
        setFactions(
          fSnap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || ""),
            motto: String(d.data().motto || ""),
            description: String(d.data().description || ""),
          }))
        );
        setMapPins(
          mSnap.docs.map((d) => ({
            id: d.id,
            title: String(d.data().title || ""),
            description: String(d.data().description || ""),
          }))
        );
      })
      .catch(() => {});

    return () => {
      cancelled = true;
    };
  }, [storyId]);

  const tierCoins = selectedTier === "diamond" ? 500 : selectedTier === "gold" ? 250 : 100;

  const handlePatronSubmit = async () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/story/${storyId}`)}`);
      return;
    }
    setPatronLoading(true);
    setStatusBanner("");
    try {
      const fn = httpsCallable<
        { storyId: string; storyTitle: string; tier: string; coinAmount: number },
        { success: boolean; error?: string }
      >(functions, "becomePatron");
      const res = await fn({
        storyId,
        storyTitle,
        tier: selectedTier,
        coinAmount: tierCoins,
      });
      if (!res.data.success) {
        setStatusBanner(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? "Yetersiz Codex Coin bakiyesi. Mobil uygulamadan Coin yükleyebilirsin."
            : "Destek işlemi tamamlanamadı."
        );
        return;
      }
      setPatronPool((p) => p + tierCoins);
      setPatrons((prev) => {
        const existingIdx = prev.findIndex((p) => p.id === user.uid);
        const updated: PatronItem = {
          id: user.uid,
          userName: profile?.name || user.displayName || "Destekçi",
          userAvatar: profile?.profilePic || user.photoURL || "",
          tier: selectedTier,
          coins: (existingIdx >= 0 ? prev[existingIdx].coins : 0) + tierCoins,
        };
        if (existingIdx >= 0) {
          const copy = [...prev];
          copy[existingIdx] = updated;
          return copy;
        }
        return [updated, ...prev];
      });
      setPatronModalOpen(false);
      setStatusBanner(`"${storyTitle}" için destekçi rozetin eklendi!`);
    } catch {
      setStatusBanner("Destek gönderilirken bir hata oluştu.");
    } finally {
      setPatronLoading(false);
    }
  };

  const handleTipSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user) {
      router.push(`/login?next=${encodeURIComponent(`/story/${storyId}`)}`);
      return;
    }
    if (!authorId || authorId === user.uid || tipSending) return;
    setTipSending(true);
    setStatusBanner("");
    try {
      const fn = httpsCallable<
        { authorId: string; amount: number; storyTitle: string; chapterTitle: string },
        { success: boolean; error?: string }
      >(functions, "sendTip");
      const res = await fn({
        authorId,
        amount: tipAmount,
        storyTitle,
        chapterTitle: "Hikaye Desteği",
      });
      if (!res.data.success) {
        setStatusBanner(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? "Yetersiz Codex Coin bakiyesi."
            : "Bahşiş gönderilemedi."
        );
        return;
      }
      setTipModalOpen(false);
      setStatusBanner(`${authorName} yazarına ${tipAmount} Coin bahşiş gönderildi!`);
    } catch {
      setStatusBanner("Bahşiş gönderilirken hata oluştu.");
    } finally {
      setTipSending(false);
    }
  };

  const startQuiz = () => {
    setQuizStep(0);
    setQuizScores({});
    setQuizResult(null);
    setQuizOpen(true);
  };

  const answerQuiz = (characterId: string) => {
    const nextScores = {
      ...quizScores,
      [characterId]: (quizScores[characterId] || 0) + 1,
    };
    setQuizScores(nextScores);
    if (quizStep + 1 < quizQuestions.length) {
      setQuizStep(quizStep + 1);
      return;
    }
    let bestId = characterId;
    let bestScore = -1;
    for (const [cid, sc] of Object.entries(nextScores)) {
      if (sc > bestScore) {
        bestScore = sc;
        bestId = cid;
      }
    }
    const found =
      quizChars.find((c) => c.id === bestId) || quizChars[0] || {
        id: bestId,
        name: "Gizemli Kahraman",
        description: storySummary,
      };
    setQuizResult(found);
  };

  const openCharacterChat = (c: WorldCharacter) => {
    setChatChar(c);
    setChatMessages([
      {
        from: "char",
        text: `Merhaba! Ben ${c.name}${c.role ? ` (${c.role})` : ""}. "${storyTitle}" dünyası hakkında bana ne sormak istersin?`,
      },
    ]);
    setChatInput("");
  };

  const sendCharacterMessage = (e: React.FormEvent) => {
    e.preventDefault();
    if (!chatChar || !chatInput.trim()) return;
    const msg = chatInput.trim();
    const lower = msg.toLowerCase();
    let reply = "";
    if (lower.includes("kim") || lower.includes("rol") || lower.includes("sen")) {
      reply = `${chatChar.name} olarak bu hikayedeki yerim: ${chatChar.role || "hikayenin kilit karakterlerinden biri"}. ${chatChar.description || storySummary.slice(0, 140)}`;
    } else if (lower.includes("hikaye") || lower.includes("dünya") || lower.includes("ne oldu")) {
      reply = `"${storyTitle}" evreninde her seçim önemlidir. ${storySummary.slice(0, 180) || "Bölümleri okudukça sırlar açığa çıkacak."}`;
    } else {
      const loreHit = glossary.find(
        (g) => lower.includes(g.term.toLowerCase()) || g.definition.toLowerCase().includes(lower)
      );
      reply = loreHit
        ? `${loreHit.term} hakkında bildiğim şu: ${loreHit.definition}`
        : `${chatChar.description ? `${chatChar.description.slice(0, 130)} ` : ""}Bu soruyu yanıtlamak için hikayenin derinliklerine biraz daha bakmak gerekir — bölümlerde ipuçları saklı!`;
    }
    setChatMessages((prev) => [
      ...prev,
      { from: "user", text: msg },
      { from: "char", text: reply },
    ]);
    setChatInput("");
  };

  const hasWorldContent =
    worldChars.length > 0 ||
    glossary.length > 0 ||
    timeline.length > 0 ||
    factions.length > 0 ||
    mapPins.length > 0;

  return (
    <div className="space-y-6">
      {statusBanner && (
        <div className="folio-bento p-3.5 text-sm font-semibold text-coral flex items-center justify-between">
          <span>{statusBanner}</span>
          <button type="button" onClick={() => setStatusBanner("")} className="cursor-pointer">
            <X className="h-4 w-4" />
          </button>
        </div>
      )}

      {/* Patronage + Tip + Quiz Action Card */}
      <section className="folio-bento p-6 space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <span className="folio-badge folio-badge-coral">DESTEK & ETKİLEŞİM</span>
            <h2 className="folio-display text-lg font-bold mt-1">
              Yazarı Destekle ve Evrene Katıl
            </h2>
          </div>
          {patronPool > 0 && (
            <span className="folio-badge folio-badge-petrol">
              <Crown className="h-3.5 w-3.5" /> {patronPool} Coin Havuzu ({patrons.length} Destekçi)
            </span>
          )}
        </div>

        <div className="flex flex-wrap gap-2.5">
          <button
            type="button"
            onClick={() => setPatronModalOpen(true)}
            className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
          >
            <Crown className="h-4 w-4" />
            <span>Melek Yatırımcı Ol</span>
          </button>

          {(!user || user.uid !== authorId) && authorId && (
            <button
              type="button"
              onClick={() => setTipModalOpen(true)}
              className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
            >
              <Gift className="h-4 w-4 text-coral" />
              <span>Yazara Bahşiş Gönder</span>
            </button>
          )}

          {quizEnabled && quizQuestions.length > 0 && (
            <button
              type="button"
              onClick={startQuiz}
              className="folio-btn folio-btn-contrast !py-2 !px-4 !text-xs"
            >
              <HelpCircle className="h-4 w-4" />
              <span>Hangi Karaktersin? Testi Çöz</span>
            </button>
          )}
        </div>

        {patrons.length > 0 && (
          <div className="pt-2 border-t border-border-subtle">
            <div className="folio-mono text-[10px] font-bold text-ink-muted mb-2 uppercase">
              DESTEKÇİ VİTRİNİ
            </div>
            <div className="flex flex-wrap gap-2">
              {patrons.map((p) => (
                <div
                  key={p.id}
                  className="inline-flex items-center gap-2 rounded-full border border-border-subtle bg-canvas px-3 py-1 text-xs"
                >
                  <div className="h-5 w-5 rounded-full bg-elevated overflow-hidden shrink-0">
                    <SafeImg src={p.userAvatar} alt={p.userName} className="h-full w-full object-cover" />
                  </div>
                  <span className="font-semibold">{p.userName}</span>
                  <span className="folio-mono text-[10px] text-coral uppercase">
                    {p.tier} ({p.coins})
                  </span>
                </div>
              ))}
            </div>
          </div>
        )}
      </section>

      {/* Story World Lore Explorer */}
      {hasWorldContent && (
        <section className="folio-bento p-6 space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2">
              <Compass className="h-4 w-4 text-petrol" />
              <h2 className="folio-display text-lg font-bold">Hikaye Evreni & Ansiklopedi</h2>
            </div>
            <div className="flex flex-wrap gap-1.5">
              {worldChars.length > 0 && (
                <button
                  type="button"
                  onClick={() => setWorldTab("characters")}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    worldTab === "characters" ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <Users className="h-3.5 w-3.5" /> Karakterler ({worldChars.length})
                </button>
              )}
              {glossary.length > 0 && (
                <button
                  type="button"
                  onClick={() => setWorldTab("glossary")}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    worldTab === "glossary" ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <BookOpen className="h-3.5 w-3.5" /> Sözlük ({glossary.length})
                </button>
              )}
              {timeline.length > 0 && (
                <button
                  type="button"
                  onClick={() => setWorldTab("timeline")}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    worldTab === "timeline" ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <Clock className="h-3.5 w-3.5" /> Zaman Çizelgesi ({timeline.length})
                </button>
              )}
              {factions.length > 0 && (
                <button
                  type="button"
                  onClick={() => setWorldTab("factions")}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    worldTab === "factions" ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <Shield className="h-3.5 w-3.5" /> Gruplar ({factions.length})
                </button>
              )}
              {mapPins.length > 0 && (
                <button
                  type="button"
                  onClick={() => setWorldTab("map")}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    worldTab === "map" ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  <MapPin className="h-3.5 w-3.5" /> Mekanlar ({mapPins.length})
                </button>
              )}
            </div>
          </div>

          {worldTab === "characters" && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {worldChars.map((c) => (
                <div key={c.id} className="folio-bento-elevated p-4 flex flex-col justify-between gap-3">
                  <div className="flex items-start gap-3">
                    <div className="h-11 w-11 rounded-[10px] bg-card border border-border-subtle overflow-hidden shrink-0 flex items-center justify-center">
                      <SafeImg
                        src={c.imageUrl}
                        alt={c.name}
                        className="h-full w-full object-cover"
                        fallback={<Sparkles className="h-4 w-4 text-coral" />}
                      />
                    </div>
                    <div className="min-w-0">
                      <div className="font-bold text-sm truncate">{c.name}</div>
                      {c.role && <div className="folio-mono text-[10px] text-coral uppercase">{c.role}</div>}
                      {c.description && (
                        <p className="text-xs text-ink-secondary mt-1 line-clamp-3">{c.description}</p>
                      )}
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={() => openCharacterChat(c)}
                    className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs w-full"
                  >
                    <MessageCircle className="h-3.5 w-3.5 text-coral" />
                    <span>Karakterle Sohbet Et</span>
                  </button>
                </div>
              ))}
            </div>
          )}

          {worldTab === "glossary" && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {glossary.map((g) => (
                <div key={g.id} className="folio-bento-elevated p-3.5 space-y-1">
                  <div className="font-bold text-sm">{g.term}</div>
                  <p className="text-xs text-ink-secondary">{g.definition}</p>
                </div>
              ))}
            </div>
          )}

          {worldTab === "timeline" && (
            <div className="space-y-2.5 border-l-2 border-coral/40 pl-4">
              {timeline.map((ev) => (
                <div key={ev.id} className="folio-bento-elevated p-3 space-y-0.5">
                  <div className="flex items-center justify-between gap-2">
                    <span className="font-bold text-sm">{ev.title}</span>
                    {ev.date && <span className="folio-mono text-[10px] text-coral">{ev.date}</span>}
                  </div>
                  {ev.description && <p className="text-xs text-ink-secondary">{ev.description}</p>}
                </div>
              ))}
            </div>
          )}

          {worldTab === "factions" && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {factions.map((f) => (
                <div key={f.id} className="folio-bento-elevated p-3.5 space-y-1">
                  <div className="font-bold text-sm">{f.name}</div>
                  {f.motto && <div className="text-[11px] italic text-coral">“{f.motto}”</div>}
                  {f.description && <p className="text-xs text-ink-secondary">{f.description}</p>}
                </div>
              ))}
            </div>
          )}

          {worldTab === "map" && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {mapPins.map((pin) => (
                <div key={pin.id} className="folio-bento-elevated p-3.5 space-y-1">
                  <div className="font-bold text-sm inline-flex items-center gap-1.5">
                    <MapPin className="h-3.5 w-3.5 text-coral" /> {pin.title}
                  </div>
                  {pin.description && <p className="text-xs text-ink-secondary">{pin.description}</p>}
                </div>
              ))}
            </div>
          )}
        </section>
      )}

      {/* Patronage Modal */}
      {patronModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">Hikayeye Melek Yatırımcı Ol</h3>
              <button type="button" onClick={() => setPatronModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              Seçtiğin paket ile yazarı destekleyip hikayenin destekçi vitrininde kalıcı rozet kazanırsın.
            </p>
            <div className="grid grid-cols-3 gap-2">
              {[
                { k: "silver" as const, label: "Gümüş", coins: 100 },
                { k: "gold" as const, label: "Altın", coins: 250 },
                { k: "diamond" as const, label: "Elmas", coins: 500 },
              ].map((tItem) => (
                <button
                  key={tItem.k}
                  type="button"
                  onClick={() => setSelectedTier(tItem.k)}
                  className={`rounded-[14px] border p-3 text-center cursor-pointer ${
                    selectedTier === tItem.k
                      ? "border-coral bg-[var(--signal-coral)]/12"
                      : "border-border-subtle bg-canvas"
                  }`}
                >
                  <Award className="h-5 w-5 text-coral mx-auto mb-1" />
                  <div className="text-xs font-bold">{tItem.label}</div>
                  <div className="folio-mono text-[11px] text-ink-muted">{tItem.coins} Coin</div>
                </button>
              ))}
            </div>
            <button
              type="button"
              onClick={handlePatronSubmit}
              disabled={patronLoading}
              className="folio-btn folio-btn-coral w-full"
            >
              {patronLoading ? "İşleniyor..." : `${tierCoins} Codex Coin ile Destekle`}
            </button>
          </div>
        </div>
      )}

      {/* Tip Modal */}
      {tipModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleTipSubmit} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">{authorName} Yazarına Bahşiş</h3>
              <button type="button" onClick={() => setTipModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex flex-wrap gap-2">
              {[10, 25, 50, 100, 250].map((amt) => (
                <button
                  key={amt}
                  type="button"
                  onClick={() => setTipAmount(amt)}
                  className={`folio-btn !py-1.5 !px-3 !text-xs ${
                    tipAmount === amt ? "folio-btn-coral" : "folio-btn-outline"
                  }`}
                >
                  {amt} Coin
                </button>
              ))}
            </div>
            <button type="submit" disabled={tipSending} className="folio-btn folio-btn-coral w-full">
              {tipSending ? "Gönderiliyor..." : `${tipAmount} Coin Bahşiş Gönder`}
            </button>
          </form>
        </div>
      )}

      {/* Character Quiz Modal */}
      {quizOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-lg p-6 space-y-5">
            <div className="flex items-center justify-between">
              <span className="folio-badge folio-badge-coral">HANGİ KARAKTERSİN?</span>
              <button type="button" onClick={() => setQuizOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>

            {quizResult ? (
              <div className="text-center space-y-4 py-2">
                {quizResult.imageUrl && (
                  <div className="h-24 w-24 rounded-[18px] border-2 border-coral mx-auto overflow-hidden">
                    <SafeImg src={quizResult.imageUrl} alt={quizResult.name} className="h-full w-full object-cover" />
                  </div>
                )}
                <div className="space-y-1">
                  <div className="folio-mono text-xs text-coral uppercase">SENİN EŞLEŞMEN</div>
                  <h3 className="folio-display text-2xl font-bold">{quizResult.name}</h3>
                  {quizResult.role && <div className="text-xs font-semibold text-ink-muted">{quizResult.role}</div>}
                </div>
                {quizResult.description && (
                  <p className="text-sm text-ink-secondary leading-relaxed">{quizResult.description}</p>
                )}
                <button type="button" onClick={startQuiz} className="folio-btn folio-btn-outline">
                  <RotateCcw className="h-4 w-4" /> Testi Tekrarla
                </button>
              </div>
            ) : (
              <div className="space-y-4">
                <div className="folio-mono text-xs text-ink-muted">
                  Soru {quizStep + 1} / {quizQuestions.length}
                </div>
                <h3 className="folio-display text-xl font-bold">{quizQuestions[quizStep]?.stem}</h3>
                <div className="space-y-2.5">
                  {quizQuestions[quizStep]?.options.map((opt, idx) => (
                    <button
                      key={idx}
                      type="button"
                      onClick={() => answerQuiz(opt.characterId)}
                      className="w-full text-left rounded-[14px] border border-border-subtle bg-canvas p-3.5 text-sm font-semibold hover:border-coral hover:bg-[var(--signal-coral)]/5 transition-colors cursor-pointer"
                    >
                      {opt.text}
                    </button>
                  ))}
                </div>
              </div>
            )}
          </div>
        </div>
      )}

      {/* Character Chat Drawer */}
      {chatChar && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md h-[75vh] flex flex-col overflow-hidden">
            <div className="flex items-center justify-between border-b border-border-subtle px-5 py-3.5">
              <div className="flex items-center gap-2.5 min-w-0">
                <div className="h-9 w-9 rounded-full bg-elevated overflow-hidden shrink-0">
                  <SafeImg src={chatChar.imageUrl} alt={chatChar.name} className="h-full w-full object-cover" />
                </div>
                <div className="min-w-0">
                  <div className="text-sm font-bold truncate">{chatChar.name}</div>
                  <div className="text-[11px] text-ink-muted truncate">{chatChar.role || storyTitle}</div>
                </div>
              </div>
              <button type="button" onClick={() => setChatChar(null)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="flex-1 overflow-y-auto p-4 space-y-3">
              {chatMessages.map((m, idx) => (
                <div
                  key={idx}
                  className={`flex ${m.from === "user" ? "justify-end" : "justify-start"}`}
                >
                  <div
                    className={`max-w-[82%] rounded-[14px] px-3.5 py-2.5 text-sm ${
                      m.from === "user"
                        ? "bg-[var(--signal-coral)] text-white"
                        : "bg-elevated text-ink-primary"
                    }`}
                  >
                    {m.text}
                  </div>
                </div>
              ))}
            </div>
            <form onSubmit={sendCharacterMessage} className="border-t border-border-subtle p-3 flex gap-2">
              <input
                type="text"
                value={chatInput}
                onChange={(e) => setChatInput(e.target.value)}
                placeholder={`${chatChar.name} karakterine sor...`}
                className="h-10 flex-1 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
              <button type="submit" className="folio-btn folio-btn-coral !px-3">
                <Send className="h-4 w-4" />
              </button>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
