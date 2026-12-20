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
  ArrowLeft,
  Award,
  Check,
  Crown,
  Gift,
  HelpCircle,
  RotateCcw,
  Share2,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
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
  const { t } = useI18n();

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
  const [quizAnswers, setQuizAnswers] = useState<string[]>([]);
  const [quizScores, setQuizScores] = useState<Record<string, number>>({});
  const [quizResult, setQuizResult] = useState<QuizCharacter | null>(null);
  const [quizCopied, setQuizCopied] = useState(false);

  // Story World characters (used to enrich Quiz outcome portraits)
  const [worldChars, setWorldChars] = useState<WorldCharacter[]>([]);

  useEffect(() => {
    let cancelled = false;
    getDoc(doc(db, "stories", storyId))
      .then(async (sSnap) => {
        if (cancelled) return;
        const sData = sSnap.data() || {};
        const pool = Number(sData.patronagePool || 0);
        const pCount = Number(sData.patronCount || 0);
        setPatronPool(pool);

        const rawQuiz = sData.characterQuiz as Record<string, unknown> | undefined;
        const hasQuiz = Boolean(rawQuiz && rawQuiz.enabled === true);
        if (hasQuiz && rawQuiz) {
          setQuizEnabled(true);
          const parsedChars: QuizCharacter[] = Array.isArray(rawQuiz.characters)
            ? rawQuiz.characters.map((c: Record<string, unknown>, idx: number) => ({
                id: String(c.id || `char_${idx}`),
                name: String(c.name || t("character", "Character")),
                role: c.role ? String(c.role) : "",
                description: c.description ? String(c.description) : "",
                imageUrl: c.imageUrl ? String(c.imageUrl) : "",
              }))
            : [];
          setQuizChars(parsedChars);
          if (Array.isArray(rawQuiz.questions)) {
            setQuizQuestions(
              rawQuiz.questions.map((q: Record<string, unknown>) => ({
                stem: String(q.stem || q.question || ""),
                options: Array.isArray(q.options)
                  ? q.options.map((o: Record<string, unknown>) => {
                      const rawCid = String(o.characterId || "");
                      const byName = o.characterName
                        ? parsedChars.find(
                            (pc) => pc.name.toLowerCase() === String(o.characterName).toLowerCase()
                          )?.id
                        : undefined;
                      return {
                        text: String(o.text || ""),
                        characterId: rawCid || byName || String(o.characterName || ""),
                      };
                    })
                  : [],
              }))
            );
          }
        }

        // Only query subcollections when patrons or character quiz actually exist
        const [pSnap, cSnap] = await Promise.all([
          pool > 0 || pCount > 0
            ? getDocs(
                query(
                  collection(db, "stories", storyId, "patrons"),
                  orderBy("coins", "desc"),
                  limit(12)
                )
              ).catch(() => null)
            : Promise.resolve(null),
          hasQuiz
            ? getDocs(
                query(collection(db, "stories", storyId, "characters"), limit(40))
              ).catch(() => null)
            : Promise.resolve(null),
        ]);
        if (cancelled) return;

        if (pSnap) {
          setPatrons(
            pSnap.docs.map((d) => ({
              id: d.id,
              userName: String(d.data().userName || t("supporter", "Supporter")),
              userAvatar: String(d.data().userAvatar || ""),
              tier: String(d.data().tier || "silver"),
              coins: Number(d.data().coins || 0),
            }))
          );
        }
        if (cSnap) {
          setWorldChars(
            cSnap.docs.map((d) => ({
              id: d.id,
              name: String(d.data().name || t("character", "Character")),
              role: String(d.data().role || ""),
              description: String(d.data().description || d.data().bio || ""),
              imageUrl: String(d.data().imageUrl || ""),
            }))
          );
        }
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
            ? t(
                "webInsufficientCoinsTopUp",
                "Insufficient Codex Coin balance. You can add Coins from the store or app."
              )
            : t("angelInvestorFailed", "Support action could not be completed.")
        );
        return;
      }
      setPatronPool((p) => p + tierCoins);
      setPatrons((prev) => {
        const existingIdx = prev.findIndex((p) => p.id === user.uid);
        const updated: PatronItem = {
          id: user.uid,
          userName: profile?.name || user.displayName || t("supporter", "Supporter"),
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
      setStatusBanner(
        t("angelInvestorSuccess", "Congratulations! You became an Angel Investor of {title}!", {
          title: storyTitle,
        })
      );
    } catch {
      setStatusBanner(t("angelInvestorFailed", "An error occurred while sending support."));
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
        chapterTitle: t("storySupport", "Story Support"),
      });
      if (!res.data.success) {
        setStatusBanner(
          res.data.error === "INSUFFICIENT_FUNDS"
            ? t("yetersizBakiyeHata", "Insufficient balance.")
            : t("tipFailed", "Tip could not be sent.")
        );
        return;
      }
      setTipModalOpen(false);
      setStatusBanner(
        t("webTipSentAuthor", "Sent {amount} Coin tip to {author}!", {
          author: authorName,
          amount: tipAmount,
        })
      );
    } catch {
      setStatusBanner(t("tipFailed", "Tip could not be sent."));
    } finally {
      setTipSending(false);
    }
  };

  const startQuiz = () => {
    setQuizStep(0);
    setQuizAnswers([]);
    setQuizScores({});
    setQuizResult(null);
    setQuizCopied(false);
    setQuizOpen(true);
  };

  const enrichCharacter = (char: QuizCharacter): QuizCharacter => {
    const worldMatch = worldChars.find(
      (wc) =>
        wc.id === char.id ||
        wc.name.trim().toLowerCase() === char.name.trim().toLowerCase()
    );
    if (!worldMatch) return char;
    return {
      ...char,
      imageUrl: char.imageUrl || worldMatch.imageUrl,
      role: char.role || worldMatch.role,
      description: char.description || worldMatch.description,
    };
  };

  const answerQuiz = (characterId: string) => {
    const nextAnswers = [...quizAnswers.slice(0, quizStep), characterId];
    setQuizAnswers(nextAnswers);
    const nextScores: Record<string, number> = {};
    for (const cid of nextAnswers) {
      nextScores[cid] = (nextScores[cid] || 0) + 1;
    }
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
    const rawFound =
      quizChars.find((c) => c.id === bestId) || quizChars[0] || {
        id: bestId,
        name: t("quizMysteriousCharacter", "Mysterious Character"),
        description: storySummary,
      };
    setQuizResult(enrichCharacter(rawFound));
  };

  const handlePrevQuizStep = () => {
    if (quizStep > 0) setQuizStep((s) => s - 1);
  };

  const handleShareQuizResult = async () => {
    if (!quizResult) return;
    const shareText = `${t(
      "quizShareResultWithStory",
      'I got {character} in the "{story}" character quiz! Which character are you?',
      { character: quizResult.name, story: storyTitle }
    )} https://codexstories.com/story/${storyId}`;
    try {
      if (navigator.share) {
        await navigator.share({ title: storyTitle, text: shareText });
        return;
      }
    } catch {}
    try {
      await navigator.clipboard.writeText(shareText);
      setQuizCopied(true);
      setTimeout(() => setQuizCopied(false), 2200);
    } catch {}
  };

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
            <span className="folio-badge folio-badge-coral uppercase">
              {t("webSupportInteractionUpper", "SUPPORT & INTERACTION")}
            </span>
            <h2 className="folio-display text-lg font-bold mt-1">
              {t("webSupportAuthorJoinWorld", "Support the Author & Join the World")}
            </h2>
          </div>
          {patronPool > 0 && (
            <span className="folio-badge folio-badge-petrol">
              <Crown className="h-3.5 w-3.5" />{" "}
              {t("webCoinPoolSupporters", "{pool} Coin Pool ({count} Supporters)", {
                pool: patronPool,
                count: patrons.length,
              })}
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
            <span>{t("becomeAngelInvestor", "Become Angel Investor")}</span>
          </button>

          {(!user || user.uid !== authorId) && authorId && (
            <button
              type="button"
              onClick={() => setTipModalOpen(true)}
              className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
            >
              <Gift className="h-4 w-4 text-coral" />
              <span>{t("webSendTipAuthor", "Send Tip to Author")}</span>
            </button>
          )}

          {quizEnabled && quizQuestions.length > 0 && (
            <button
              type="button"
              onClick={startQuiz}
              className="folio-btn folio-btn-contrast !py-2 !px-4 !text-xs"
            >
              <HelpCircle className="h-4 w-4" />
              <span>{t("webTakeCharacterQuiz", "Which Character Are You? Take Quiz")}</span>
            </button>
          )}
        </div>

        {patrons.length > 0 && (
          <div className="pt-2 border-t border-border-subtle">
            <div className="folio-mono text-[10px] font-bold text-ink-muted mb-2 uppercase">
              {t("webSupporterShowcaseUpper", "SUPPORTER SHOWCASE")}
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

      {/* Patronage Modal */}
      {patronModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("yazarinMelekYatirimcisiOl", "Become an Angel Investor")}
              </h3>
              <button type="button" onClick={() => setPatronModalOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary">
              {t(
                "hikayeyiErkenAsamadaDestekle",
                "Support the story early with your chosen package and earn a permanent badge in the supporter showcase."
              )}
            </p>
            <div className="grid grid-cols-3 gap-2">
              {[
                { k: "silver" as const, label: t("silver1", "Silver"), coins: 100 },
                { k: "gold" as const, label: t("tierGold", "Gold"), coins: 250 },
                { k: "diamond" as const, label: t("tierDiamond", "Diamond"), coins: 500 },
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
                  <div className="folio-mono text-[11px] text-ink-muted">
                    {tItem.coins} {t("coin", "Coin")}
                  </div>
                </button>
              ))}
            </div>
            <button
              type="button"
              onClick={handlePatronSubmit}
              disabled={patronLoading}
              className="folio-btn folio-btn-coral w-full"
            >
              {patronLoading
                ? t("webProcessing", "Processing...")
                : t("webSupportWithCoins", "Support with {coins} Codex Coins", {
                    coins: tierCoins,
                  })}
            </button>
          </div>
        </div>
      )}

      {/* Tip Modal */}
      {tipModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <form onSubmit={handleTipSubmit} className="folio-bento w-full max-w-md p-6 space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {t("webTipAuthorTitle", "Tip {author}", { author: authorName })}
              </h3>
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
                  {amt} {t("coin", "Coin")}
                </button>
              ))}
            </div>
            <button type="submit" disabled={tipSending} className="folio-btn folio-btn-coral w-full">
              {tipSending
                ? t("webSending", "Sending...")
                : t("webSendTipAmount", "Send {amount} Coin Tip", { amount: tipAmount })}
            </button>
          </form>
        </div>
      )}

      {/* Character Quiz Modal */}
      {quizOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-lg p-6 space-y-5">
            <div className="flex items-center justify-between">
              <span className="folio-badge folio-badge-coral uppercase">
                {t("webQuizBadge", "WHICH CHARACTER ARE YOU?")}
              </span>
              <button type="button" onClick={() => setQuizOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>

            {quizResult ? (
              <div className="text-center space-y-4 py-2">
                <div className="h-24 w-24 rounded-[18px] border-2 border-coral mx-auto overflow-hidden bg-gradient-to-br from-[#141413] to-[#E84A27] flex items-center justify-center text-white text-3xl font-bold">
                  <SafeImg
                    src={quizResult.imageUrl}
                    alt={quizResult.name}
                    className="h-full w-full object-cover"
                    fallback={quizResult.name.slice(0, 1).toUpperCase()}
                  />
                </div>
                <div className="space-y-1">
                  <div className="folio-mono text-xs text-coral uppercase">
                    {t("webYourMatchUpper", "YOUR MATCH")}
                  </div>
                  <h3 className="folio-display text-2xl font-bold">{quizResult.name}</h3>
                  {quizResult.role && <div className="text-xs font-semibold text-ink-muted">{quizResult.role}</div>}
                </div>
                {quizResult.description && (
                  <p className="text-sm text-ink-secondary leading-relaxed">{quizResult.description}</p>
                )}

                {Object.keys(quizScores).length > 0 && (
                  <div className="rounded-[14px] border border-border-subtle bg-canvas p-3.5 text-left space-y-2">
                    <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted">
                      {t("quizMatchBreakdownUpper", "MATCH BREAKDOWN")}
                    </div>
                    {Object.entries(quizScores)
                      .sort((a, b) => b[1] - a[1])
                      .slice(0, 4)
                      .map(([cid, count]) => {
                        const ch = quizChars.find((c) => c.id === cid);
                        const totalAns = Math.max(1, quizAnswers.length);
                        const pct = Math.round((count / totalAns) * 100);
                        return (
                          <div key={cid} className="space-y-1">
                            <div className="flex justify-between text-xs font-semibold">
                              <span>{ch?.name || cid}</span>
                              <span className="folio-mono text-coral">{pct}%</span>
                            </div>
                            <div className="h-1.5 rounded-full bg-elevated overflow-hidden">
                              <div
                                className="h-full rounded-full bg-[var(--signal-coral)]"
                                style={{ width: `${pct}%` }}
                              />
                            </div>
                          </div>
                        );
                      })}
                  </div>
                )}

                <div className="flex flex-wrap justify-center gap-2 pt-1">
                  <button
                    type="button"
                    onClick={handleShareQuizResult}
                    className="folio-btn folio-btn-coral !text-xs cursor-pointer"
                  >
                    {quizCopied ? (
                      <>
                        <Check className="h-4 w-4" />
                        <span>{t("quizCopiedShort", "Copied!")}</span>
                      </>
                    ) : (
                      <>
                        <Share2 className="h-4 w-4" />
                        <span>{t("quizShareResultBtn", "Share Result")}</span>
                      </>
                    )}
                  </button>
                  <button
                    type="button"
                    onClick={startQuiz}
                    className="folio-btn folio-btn-outline !text-xs cursor-pointer"
                  >
                    <RotateCcw className="h-4 w-4" /> {t("webRetakeQuiz", "Retake Quiz")}
                  </button>
                </div>
              </div>
            ) : (
              <div className="space-y-4">
                <div className="space-y-1.5">
                  <div className="flex items-center justify-between folio-mono text-xs text-ink-muted">
                    <span>
                      {t("webQuestionProgress", "Question {current} / {total}", {
                        current: quizStep + 1,
                        total: quizQuestions.length,
                      })}
                    </span>
                    <span>
                      {Math.round(((quizStep + 1) / Math.max(1, quizQuestions.length)) * 100)}%
                    </span>
                  </div>
                  <div className="h-1.5 w-full rounded-full bg-elevated overflow-hidden">
                    <div
                      className="h-full rounded-full bg-[var(--signal-coral)] transition-all duration-300"
                      style={{
                        width: `${Math.round(((quizStep + 1) / Math.max(1, quizQuestions.length)) * 100)}%`,
                      }}
                    />
                  </div>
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
                {quizStep > 0 && (
                  <button
                    type="button"
                    onClick={handlePrevQuizStep}
                    className="inline-flex items-center gap-1 text-xs font-semibold text-ink-muted hover:text-coral cursor-pointer"
                  >
                    <ArrowLeft className="h-3.5 w-3.5" />
                    <span>{t("quizPreviousQuestion", "Previous Question")}</span>
                  </button>
                )}
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
