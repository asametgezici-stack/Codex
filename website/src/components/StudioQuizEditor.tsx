"use client";

import React, { useEffect, useState } from "react";
import {
  collection,
  doc,
  getDocs,
  serverTimestamp,
  updateDoc,
} from "firebase/firestore";
import {
  AlertCircle,
  Download,
  HelpCircle,
  ImagePlus,
  Plus,
  Save,
  Trash2,
  Users,
  X,
} from "lucide-react";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { SafeImg } from "./SafeImg";
import { useI18n } from "./LocaleProvider";

export interface StudioQuizChar {
  id: string;
  name: string;
  role: string;
  description: string;
  imageUrl?: string;
}

export interface StudioQuizQuestion {
  stem: string;
  options: Array<{ text: string; characterId: string }>;
}

export function StudioQuizEditor({
  storyId,
  initialRawQuiz,
  onSaved,
}: {
  storyId: string;
  initialRawQuiz?: Record<string, unknown>;
  onSaved: (msg: string) => void;
}) {
  const { t } = useI18n();
  const [enabled, setEnabled] = useState(initialRawQuiz?.enabled === true);
  const [chars, setChars] = useState<StudioQuizChar[]>([]);
  const [questions, setQuestions] = useState<StudioQuizQuestion[]>([]);
  const [saving, setSaving] = useState(false);
  const [importingWorld, setImportingWorld] = useState(false);
  const [uploadingCharId, setUploadingCharId] = useState<string | null>(null);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);
  const [infoMsg, setInfoMsg] = useState<string | null>(null);

  const importFromStoryWorld = async (silentIfEmpty = false) => {
    setImportingWorld(true);
    setErrorMsg(null);
    setInfoMsg(null);
    try {
      const snap = await getDocs(
        collection(db, "stories", storyId, "characters")
      );
      if (snap.empty) {
        if (!silentIfEmpty) {
          setInfoMsg(
            t("quizNoWorldCharsError", "No characters found in Story World yet.")
          );
        }
        return;
      }

      let addedCount = 0;
      setChars((prev) => {
        const next = [...prev];
        const existingNames = new Set(
          next.map((c) => c.name.trim().toLowerCase()).filter(Boolean)
        );
        const existingIds = new Set(next.map((c) => c.id));

        for (const d of snap.docs) {
          const data = d.data() as Record<string, unknown>;
          const name = String(data.name || "").trim();
          if (!name) continue;
          const lower = name.toLowerCase();
          if (existingIds.has(d.id) || existingNames.has(lower)) {
            // Enrich missing image/description on existing match
            const idx = next.findIndex(
              (c) => c.id === d.id || c.name.trim().toLowerCase() === lower
            );
            if (idx >= 0) {
              const cur = next[idx];
              next[idx] = {
                ...cur,
                role: cur.role || String(data.role || ""),
                description:
                  cur.description ||
                  String(data.bio || data.description || ""),
                imageUrl: cur.imageUrl || String(data.imageUrl || ""),
              };
            }
            continue;
          }
          existingIds.add(d.id);
          existingNames.add(lower);
          addedCount += 1;
          next.push({
            id: d.id,
            name,
            role: String(data.role || ""),
            description: String(data.bio || data.description || ""),
            imageUrl: String(data.imageUrl || ""),
          });
        }
        return next;
      });

      if (!silentIfEmpty) {
        setInfoMsg(
          addedCount > 0
            ? t(
                "quizImportedWorldChars",
                "Imported {count} characters from Story World.",
                { count: addedCount }
              )
            : t(
                "quizAllWorldCharsExist",
                "All Story World characters are already in the quiz (missing details enriched)."
              )
        );
      }
    } catch (err) {
      if (!silentIfEmpty) {
        setErrorMsg(
          err instanceof Error
            ? err.message
            : t("quizLoadWorldCharsFailed", "Failed to load Story World characters.")
        );
      }
    } finally {
      setImportingWorld(false);
    }
  };

  const hydratedForStoryRef = React.useRef<string>("");

  useEffect(() => {
    if (hydratedForStoryRef.current === storyId) return;
    hydratedForStoryRef.current = storyId;
    let active = true;
    const raw = initialRawQuiz || {};

    const parsedChars: StudioQuizChar[] = Array.isArray(raw.characters)
      ? raw.characters.map((c: Record<string, unknown>, idx: number) => ({
          id: String(c.id || `char_${idx}`),
          name: String(c.name || ""),
          role: String(c.role || ""),
          description: String(c.description || ""),
          imageUrl: c.imageUrl ? String(c.imageUrl) : "",
        }))
      : [];

    // Recover characters if older web studio docs only saved characterName strings
    const nameSet = new Set(parsedChars.map((c) => c.name.toLowerCase()));
    if (Array.isArray(raw.questions)) {
      for (const q of raw.questions as Array<Record<string, unknown>>) {
        if (!Array.isArray(q.options)) continue;
        for (const o of q.options as Array<Record<string, unknown>>) {
          const cName = String(o.characterName || "").trim();
          if (cName && !nameSet.has(cName.toLowerCase())) {
            nameSet.add(cName.toLowerCase());
            parsedChars.push({
              id: `char_${parsedChars.length + 1}`,
              name: cName,
              role: "",
              description: "",
            });
          }
        }
      }
    }

    const parsedQ: StudioQuizQuestion[] = Array.isArray(raw.questions)
      ? raw.questions.map((q: Record<string, unknown>) => ({
          stem: String(q.question || q.stem || ""),
          options: Array.isArray(q.options)
            ? q.options.map((o: Record<string, unknown>) => {
                const rawId = String(o.characterId || "");
                const matchByName = o.characterName
                  ? parsedChars.find(
                      (c) =>
                        c.name.toLowerCase() ===
                        String(o.characterName).toLowerCase()
                    )?.id
                  : undefined;
                return {
                  text: String(o.text || ""),
                  characterId: rawId || matchByName || parsedChars[0]?.id || "",
                };
              })
            : [],
        }))
      : [];

    const syncTimer = window.setTimeout(() => {
      if (!active) return;
      setEnabled(raw.enabled === true);
      setChars(parsedChars);
      setQuestions(parsedQ);
    }, 0);

    // Auto-import Story World characters if quiz currently has none
    if (parsedChars.length === 0) {
      getDocs(collection(db, "stories", storyId, "characters"))
        .then((snap) => {
          if (!active || snap.empty) return;
          const imported: StudioQuizChar[] = snap.docs
            .map((d) => {
              const data = d.data() as Record<string, unknown>;
              return {
                id: d.id,
                name: String(data.name || "").trim(),
                role: String(data.role || ""),
                description: String(data.bio || data.description || ""),
                imageUrl: String(data.imageUrl || ""),
              };
            })
            .filter((c) => c.name.length > 0);
          if (imported.length > 0) {
            setChars(imported);
          }
        })
        .catch(() => {});
    }

    return () => {
      active = false;
      window.clearTimeout(syncTimer);
    };
  }, [initialRawQuiz, storyId]);

  const handlePortraitUpload = async (charId: string, file: File) => {
    setUploadingCharId(charId);
    setErrorMsg(null);
    try {
      const nonce =
        typeof crypto !== "undefined" && "randomUUID" in crypto
          ? crypto.randomUUID().slice(0, 8)
          : `${file.size}_${file.lastModified}`;
      const url = await uploadCompressedWebImage({
        file,
        storagePath: `story_worlds/${storyId}/characters/quiz_${charId}_${nonce}.jpg`,
        preset: "avatar",
      });
      setChars((prev) =>
        prev.map((c) => (c.id === charId ? { ...c, imageUrl: url } : c))
      );
    } catch (err) {
      setErrorMsg(
        err instanceof Error
          ? err.message
          : t("quizPortraitUploadFailed", "Failed to upload character portrait.")
      );
    } finally {
      setUploadingCharId(null);
    }
  };

  const handleSave = async () => {
    setErrorMsg(null);
    setInfoMsg(null);

    const validChars = chars
      .map((c) => ({
        id: c.id,
        name: c.name.trim(),
        role: c.role.trim(),
        description: c.description.trim(),
        ...(c.imageUrl?.trim() ? { imageUrl: c.imageUrl.trim() } : {}),
      }))
      .filter((c) => c.name.length > 0);

    const charById = new Map(validChars.map((c) => [c.id, c]));
    const fallbackChar = validChars[0];

    const normalizedQuestions = questions
      .map((q) => {
        const stem = q.stem.trim();
        const opts = q.options
          .map((o) => {
            const text = o.text.trim();
            if (!text) return null;
            const resolved = charById.get(o.characterId) || fallbackChar;
            return {
              text,
              characterId: resolved?.id || o.characterId || "",
              characterName: resolved?.name || "",
            };
          })
          .filter(
            (
              o
            ): o is {
              text: string;
              characterId: string;
              characterName: string;
            } => o !== null
          );
        return { stem, opts };
      })
      .filter((q) => q.stem.length > 0 || q.opts.length > 0);

    if (enabled) {
      if (validChars.length < 2) {
        setErrorMsg(
          t(
            "quizMinTwoCharsError",
            "Add at least 2 outcome characters before enabling the quiz."
          )
        );
        return;
      }
      if (normalizedQuestions.length < 1) {
        setErrorMsg(
          t(
            "quizMinOneQuestionError",
            "Add at least 1 question before enabling the quiz."
          )
        );
        return;
      }
      const invalidQ = normalizedQuestions.find(
        (q) => !q.stem || q.opts.length < 2
      );
      if (invalidQ) {
        setErrorMsg(
          t(
            "quizQuestionNeedsTwoOptions",
            "Every question must have a prompt and at least 2 filled options."
          )
        );
        return;
      }
    }

    const cleanQuestions = normalizedQuestions
      .filter((q) => q.stem.length > 0)
      .map((q) => ({
        question: q.stem,
        stem: q.stem,
        options: q.opts,
      }));

    setSaving(true);
    try {
      await updateDoc(doc(db, "stories", storyId), {
        characterQuiz: {
          enabled,
          characters: validChars,
          questions: cleanQuestions,
          updatedAt: serverTimestamp(),
        },
        updatedAt: serverTimestamp(),
      });
      onSaved(
        enabled
          ? t("webCharacterQuizSaved", "Character quiz saved and enabled.")
          : t("quizSavedDraftSuccess", "Character quiz saved as draft.")
      );
    } catch (err) {
      setErrorMsg(
        err instanceof Error
          ? err.message
          : t("quizSaveFailed", "Failed to save character quiz.")
      );
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="folio-bento p-6 space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-2">
          <HelpCircle className="h-5 w-5 text-coral" />
          <h2 className="folio-display text-xl font-bold">
            {t("webCharacterQuizEditorTitle", "Character Quiz Editor")}
          </h2>
        </div>
        <label className="flex items-center gap-2 text-xs font-bold cursor-pointer rounded-full border border-border-subtle bg-elevated px-3.5 py-1.5">
          <input
            type="checkbox"
            checked={enabled}
            onChange={(e) => setEnabled(e.target.checked)}
            className="accent-[var(--signal-coral)]"
          />
          <span>{t("webQuizEnabledLabel", "Quiz Enabled for Readers")}</span>
        </label>
      </div>

      {errorMsg && (
        <div className="flex items-center gap-2 rounded-xl border border-[var(--status-danger)]/40 bg-[var(--status-danger)]/10 px-4 py-3 text-xs font-semibold text-[var(--status-danger)]">
          <AlertCircle className="h-4 w-4 shrink-0" />
          <span>{errorMsg}</span>
        </div>
      )}

      {infoMsg && (
        <div className="rounded-xl border border-[var(--petrol-teal)]/35 bg-[var(--petrol-teal)]/10 px-4 py-2.5 text-xs font-semibold text-[var(--petrol-teal)]">
          {infoMsg}
        </div>
      )}

      {/* 1. Outcome Characters */}
      <div className="space-y-3 border-t border-border-subtle pt-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <span className="folio-mono text-xs font-bold uppercase text-ink-muted inline-flex items-center gap-1.5">
            <Users className="h-3.5 w-3.5 text-coral" />
            <span>
              {t("characters", "Quiz Outcome Characters")} ({chars.length})
            </span>
          </span>
          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              disabled={importingWorld}
              onClick={() => importFromStoryWorld(false)}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
            >
              <Download className="h-3.5 w-3.5" />
              <span>
                {importingWorld
                  ? t("quizImportingBtn", "Importing...")
                  : t("quizImportFromWorldBtn", "Import from Story World")}
              </span>
            </button>
            <button
              type="button"
              onClick={() =>
                setChars((prev) => [
                  ...prev,
                  {
                    id: `char_${Date.now()}`,
                    name: "",
                    role: "",
                    description: "",
                    imageUrl: "",
                  },
                ])
              }
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
            >
              <Plus className="h-3.5 w-3.5" />
              <span>{t("add", "Add Character")}</span>
            </button>
          </div>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
          {chars.map((c, idx) => {
            const safeImg = sanitizeCoverUrl(c.imageUrl);
            return (
              <div key={c.id} className="folio-bento-elevated p-3.5 space-y-2.5">
                <div className="flex items-center gap-2.5">
                  {/* Character portrait upload / preview */}
                  <div className="relative h-11 w-11 shrink-0 rounded-full border border-border-subtle bg-card overflow-hidden flex items-center justify-center">
                    {safeImg ? (
                      <SafeImg
                        src={safeImg}
                        alt={c.name || "Character"}
                        className="h-full w-full object-cover"
                      />
                    ) : (
                      <span className="folio-display text-sm font-bold text-ink-muted">
                        {(c.name.trim()[0] || "?").toUpperCase()}
                      </span>
                    )}
                    <label
                      title={t("worldUploadPortrait", "Upload Portrait")}
                      className="absolute inset-0 bg-black/45 opacity-0 hover:opacity-100 transition-opacity flex items-center justify-center cursor-pointer text-white"
                    >
                      <ImagePlus className="h-4 w-4" />
                      <input
                        type="file"
                        accept="image/*"
                        className="hidden"
                        disabled={uploadingCharId === c.id}
                        onChange={(e) => {
                          const file = e.target.files?.[0];
                          if (file) handlePortraitUpload(c.id, file);
                          e.target.value = "";
                        }}
                      />
                    </label>
                  </div>

                  <input
                    type="text"
                    value={c.name}
                    onChange={(e) =>
                      setChars((prev) =>
                        prev.map((x, i) =>
                          i === idx ? { ...x, name: e.target.value } : x
                        )
                      )
                    }
                    placeholder={t(
                      "webWorldPlaceholderCharName",
                      "Character Name"
                    )}
                    className="h-9 flex-1 min-w-0 rounded-[10px] border border-border-subtle bg-card px-3 text-xs font-bold"
                  />
                  <input
                    type="text"
                    value={c.role}
                    onChange={(e) =>
                      setChars((prev) =>
                        prev.map((x, i) =>
                          i === idx ? { ...x, role: e.target.value } : x
                        )
                      )
                    }
                    placeholder={t("webWorldPlaceholderCharRole", "Role")}
                    className="h-9 w-24 sm:w-28 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs"
                  />
                  <button
                    type="button"
                    onClick={() =>
                      setChars((prev) => prev.filter((_, i) => i !== idx))
                    }
                    className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                    title={t("delete", "Delete")}
                  >
                    <Trash2 className="h-4 w-4" />
                  </button>
                </div>
                <input
                  type="text"
                  value={c.description}
                  onChange={(e) =>
                    setChars((prev) =>
                      prev.map((x, i) =>
                        i === idx ? { ...x, description: e.target.value } : x
                      )
                    )
                  }
                  placeholder={t(
                    "webWorldPlaceholderShortDesc",
                    "Result match description..."
                  )}
                  className="h-9 w-full rounded-[10px] border border-border-subtle bg-card px-3 text-xs"
                />
                {uploadingCharId === c.id && (
                  <p className="text-[11px] font-medium text-coral">
                    {t("quizUploadingPortrait", "Uploading portrait...")}
                  </p>
                )}
              </div>
            );
          })}
        </div>
      </div>

      {/* 2. Questions & Linked Character Options */}
      <div className="space-y-3 border-t border-border-subtle pt-4">
        <div className="flex items-center justify-between">
          <span className="folio-mono text-xs font-bold uppercase text-ink-muted">
            {t("questions", "Questions")} ({questions.length})
          </span>
          <button
            type="button"
            onClick={() =>
              setQuestions((prev) => [
                ...prev,
                {
                  stem: "",
                  options: [
                    { text: "", characterId: chars[0]?.id || "" },
                    { text: "", characterId: chars[1]?.id || chars[0]?.id || "" },
                  ],
                },
              ])
            }
            className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>{t("webAddQuestionBtn", "Add Question")}</span>
          </button>
        </div>

        <div className="space-y-4">
          {questions.map((q, qIdx) => (
            <div key={qIdx} className="folio-bento-elevated p-4 space-y-3">
              <div className="flex items-center gap-2">
                <span className="folio-mono text-xs font-bold text-coral">
                  Q{qIdx + 1}
                </span>
                <input
                  type="text"
                  value={q.stem}
                  onChange={(e) =>
                    setQuestions((prev) =>
                      prev.map((x, i) =>
                        i === qIdx ? { ...x, stem: e.target.value } : x
                      )
                    )
                  }
                  placeholder={t(
                    "webQuestionPromptPlaceholder",
                    "Write your quiz question..."
                  )}
                  className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-card px-3 text-sm font-semibold"
                />
                <button
                  type="button"
                  onClick={() =>
                    setQuestions((prev) => prev.filter((_, i) => i !== qIdx))
                  }
                  className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                  title={t("delete", "Delete")}
                >
                  <Trash2 className="h-4 w-4" />
                </button>
              </div>

              <div className="space-y-2 pl-2 sm:pl-4">
                {q.options.map((opt, oIdx) => (
                  <div
                    key={oIdx}
                    className="flex flex-wrap sm:flex-nowrap items-center gap-2"
                  >
                    <span className="folio-mono inline-flex h-6 w-6 shrink-0 items-center justify-center rounded-md bg-contrast-block text-[10px] font-bold text-contrast-ink">
                      {String.fromCharCode(65 + oIdx)}
                    </span>
                    <input
                      type="text"
                      value={opt.text}
                      onChange={(e) =>
                        setQuestions((prev) =>
                          prev.map((x, i) =>
                            i === qIdx
                              ? {
                                  ...x,
                                  options: x.options.map((o, oi) =>
                                    oi === oIdx
                                      ? { ...o, text: e.target.value }
                                      : o
                                  ),
                                }
                              : x
                          )
                        )
                      }
                      placeholder={t(
                        "webOptionTextPlaceholder",
                        "Answer choice..."
                      )}
                      className="h-9 flex-1 min-w-[160px] rounded-[10px] border border-border-subtle bg-card px-3 text-xs"
                    />
                    <select
                      value={opt.characterId}
                      onChange={(e) =>
                        setQuestions((prev) =>
                          prev.map((x, i) =>
                            i === qIdx
                              ? {
                                  ...x,
                                  options: x.options.map((o, oi) =>
                                    oi === oIdx
                                      ? { ...o, characterId: e.target.value }
                                      : o
                                  ),
                                }
                              : x
                          )
                        )
                      }
                      className="h-9 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs"
                    >
                      <option value="">
                        {t("webSelectCharacterPlaceholder", "Target Character")}
                      </option>
                      {chars.map((c) => (
                        <option key={c.id} value={c.id}>
                          {c.name || c.id}
                        </option>
                      ))}
                    </select>
                    {q.options.length > 2 && (
                      <button
                        type="button"
                        onClick={() =>
                          setQuestions((prev) =>
                            prev.map((x, i) =>
                              i === qIdx
                                ? {
                                    ...x,
                                    options: x.options.filter(
                                      (_, oi) => oi !== oIdx
                                    ),
                                  }
                                : x
                            )
                          )
                        }
                        className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                        title={t("quizRemoveOptionTitle", "Remove Option")}
                      >
                        <X className="h-4 w-4" />
                      </button>
                    )}
                  </div>
                ))}
                {q.options.length < 6 && (
                  <button
                    type="button"
                    onClick={() =>
                      setQuestions((prev) =>
                        prev.map((x, i) =>
                          i === qIdx
                            ? {
                                ...x,
                                options: [
                                  ...x.options,
                                  {
                                    text: "",
                                    characterId:
                                      chars[x.options.length % Math.max(1, chars.length)]?.id ||
                                      chars[0]?.id ||
                                      "",
                                  },
                                ],
                              }
                            : x
                        )
                      )
                    }
                    className="text-xs font-bold text-coral hover:underline cursor-pointer"
                  >
                    + {t("webAddChoiceBtn", "Add Option")}
                  </button>
                )}
              </div>
            </div>
          ))}
        </div>
      </div>

      <button
        type="button"
        disabled={saving}
        onClick={handleSave}
        className="folio-btn folio-btn-coral cursor-pointer"
      >
        <Save className="h-4 w-4" />
        <span>{saving ? t("saving", "Saving...") : t("save", "Save Quiz")}</span>
      </button>
    </div>
  );
}
