"use client";

import React, { useEffect, useState } from "react";
import { doc, getDoc, setDoc } from "firebase/firestore";
import { EyeOff, MailCheck, Plus, Shield, X } from "lucide-react";
import { db } from "@/lib/firebase-client";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";

export function calculateAgeFromBirthDate(raw: unknown): number | null {
  if (!raw) return null;
  let parsed: Date | null = null;
  if (raw instanceof Date) {
    parsed = raw;
  } else if (typeof raw === "object" && raw !== null && "toDate" in raw && typeof (raw as { toDate: () => Date }).toDate === "function") {
    parsed = (raw as { toDate: () => Date }).toDate();
  } else if (typeof raw === "string") {
    const trimmed = raw.trim();
    if (!trimmed) return null;
    const direct = new Date(trimmed);
    if (!Number.isNaN(direct.getTime())) {
      parsed = direct;
    } else {
      const parts = trimmed.replace(/\./g, "/").replace(/-/g, "/").split("/");
      if (parts.length === 3) {
        const a = Number(parts[0]);
        const b = Number(parts[1]);
        const c = Number(parts[2]);
        if (Number.isFinite(a) && Number.isFinite(b) && Number.isFinite(c)) {
          if (a > 1900) parsed = new Date(a, b - 1, c);
          else if (c > 1900) parsed = new Date(c, b - 1, a);
        }
      }
    }
  }
  if (!parsed || Number.isNaN(parsed.getTime())) return null;
  const now = new Date();
  let age = now.getFullYear() - parsed.getFullYear();
  const m = now.getMonth() - parsed.getMonth();
  if (m < 0 || (m === 0 && now.getDate() < parsed.getDate())) {
    age--;
  }
  return age;
}

export function isMinorFromDocs(
  u: Record<string, unknown> | null | undefined,
  p: Record<string, unknown> | null | undefined
): boolean {
  if (p?.ageDeclarationLevel === "13_plus") return true;
  if (Number(p?.ageDeclarationMinimum) === 13) return true;
  if (p?.isMinor === true || u?.isMinor === true) return true;
  if (u?.ageDeclarationLevel === "13_plus") return true;
  if (Number(u?.ageDeclarationMinimum) === 13) return true;
  const age = calculateAgeFromBirthDate(p?.birthDate ?? u?.birthDate);
  return age !== null && age < 18;
}

export function WebPrivacySafetyCard() {
  const { user } = useAuth();
  const { t } = useI18n();
  const [dmPolicy, setDmPolicy] = useState<"everyone" | "following" | "none">("everyone");
  const [hideFollowLists, setHideFollowLists] = useState(false);
  const [isMinorAccount, setIsMinorAccount] = useState(false);
  const [mutedTags, setMutedTags] = useState<string[]>([]);
  const [tagInput, setTagInput] = useState("");
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    if (!user) return;
    let active = true;
    Promise.all([
      getDoc(doc(db, "users", user.uid)),
      getDoc(doc(db, "users", user.uid, "private", "account")).catch(() => null),
    ])
      .then(([uSnap, pSnap]) => {
        if (!active) return;
        const u = (uSnap.data() || {}) as Record<string, unknown>;
        const p = (pSnap?.data() || {}) as Record<string, unknown>;
        const minor = isMinorFromDocs(u, p);
        setIsMinorAccount(minor);
        setHideFollowLists(minor ? true : u.hideFollowLists === true);
        const rawPolicy = String(u.dmPolicy || "everyone");
        if (rawPolicy === "following" || rawPolicy === "none") {
          setDmPolicy(rawPolicy);
        } else {
          setDmPolicy("everyone");
        }
        if (Array.isArray(u.mutedTags)) {
          setMutedTags(
            u.mutedTags
              .map((x) => String(x || "").trim().toLowerCase())
              .filter(Boolean)
              .slice(0, 30)
          );
        }
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, [user]);

  if (!user) return null;

  const persist = async (fields: Record<string, unknown>) => {
    setSaving(true);
    try {
      await setDoc(doc(db, "users", user.uid), fields, { merge: true });
    } finally {
      setSaving(false);
    }
  };

  const addTag = () => {
    const clean = tagInput.trim().toLowerCase().replace(/^#+/, "").replace(/\s+/g, "");
    if (!clean || mutedTags.includes(clean) || mutedTags.length >= 30) {
      setTagInput("");
      return;
    }
    const next = [...mutedTags, clean];
    setMutedTags(next);
    setTagInput("");
    persist({ mutedTags: next }).catch(() => {});
  };

  const removeTag = (tag: string) => {
    const next = mutedTags.filter((x) => x !== tag);
    setMutedTags(next);
    persist({ mutedTags: next }).catch(() => {});
  };

  return (
    <section className="folio-bento p-5 sm:p-6 space-y-5">
      <div className="flex items-center gap-2.5">
        <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-petrol/15 text-petrol">
          <Shield className="h-4.5 w-4.5" />
        </div>
        <div>
          <h2 className="folio-display text-base font-bold text-ink-primary">
            {t("privacySafetyCenterTitle", "Privacy & Safety")}
          </h2>
          <p className="text-xs text-ink-secondary">
            {t("hideFollowListsSettingSubtitle", "Control who can message you or view your follower lists.")}
          </p>
        </div>
      </div>

      {isMinorAccount && (
        <div className="rounded-[14px] border border-amber-500/35 bg-amber-500/10 p-3.5 text-xs text-ink-primary flex items-start gap-2.5">
          <Shield className="h-4 w-4 text-amber-500 shrink-0 mt-0.5" />
          <div className="space-y-1">
            <p className="font-semibold">
              {t(
                "dmSafetyRestrictedNotice",
                "Direct messaging is restricted by child-safety rules or user privacy settings."
              )}
            </p>
            <p className="text-ink-secondary">
              {t(
                "settingsV2AdultFilterMinorLocked",
                "Protected for ages 13–17. Mature (+18) content is permanently hidden."
              )}
            </p>
          </div>
        </div>
      )}

      {/* DM Policy */}
      <div className="space-y-2">
        <div className="flex items-center gap-1.5 text-xs font-bold text-ink-primary">
          <MailCheck className="h-3.5 w-3.5 text-coral" />
          {t("dmPolicyTitle", "Who can send you direct messages?")}
        </div>
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
          {(
            [
              ["everyone", t("dmPolicyEveryone", "Everyone")],
              ["following", t("dmPolicyFollowing", "People I follow")],
              ["none", t("dmPolicyNone", "Nobody")],
            ] as const
          ).map(([val, label]) => (
            <button
              key={val}
              type="button"
              disabled={saving}
              onClick={() => {
                setDmPolicy(val);
                persist({ dmPolicy: val }).catch(() => {});
              }}
              className={`rounded-[12px] border px-3 py-2.5 text-xs font-semibold transition-colors cursor-pointer ${
                dmPolicy === val
                  ? "border-coral bg-coral/12 text-coral"
                  : "border-border-subtle bg-elevated text-ink-primary hover:border-coral/40"
              }`}
            >
              {label}
            </button>
          ))}
        </div>
      </div>

      {/* Follow list toggle */}
      <label className="flex items-center justify-between gap-4 rounded-[14px] border border-border-subtle bg-elevated/60 p-3.5 cursor-pointer">
        <div>
          <div className="text-xs font-bold text-ink-primary">
            {t("hideFollowListsSettingTitle", "Hide my followers & following lists")}
          </div>
          <div className="text-[11px] text-ink-secondary mt-0.5">
            {t(
              "hideFollowListsSettingSubtitle",
              "Only you can see your followers and following lists (always enabled for ages 13–17)."
            )}
          </div>
        </div>
        <input
          type="checkbox"
          checked={hideFollowLists}
          disabled={isMinorAccount || saving}
          onChange={(e) => {
            const next = e.target.checked;
            setHideFollowLists(next);
            persist({ hideFollowLists: next }).catch(() => {});
          }}
          className="h-4 w-4 accent-[var(--signal-coral)]"
        />
      </label>

      {/* Muted Tags */}
      <div className="space-y-2.5">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-1.5 text-xs font-bold text-ink-primary">
            <EyeOff className="h-3.5 w-3.5 text-petrol" />
            {t("mutedTagsTitle", "Muted Tags")}
          </div>
          <span className="folio-mono text-[10px] text-ink-muted">
            {mutedTags.length}/30
          </span>
        </div>
        <p className="text-[11px] text-ink-secondary">
          {t("mutedTagsSubtitle", "Hide stories containing these tags from your discovery feeds.")}
        </p>
        <div className="flex gap-2">
          <input
            type="text"
            value={tagInput}
            onChange={(e) => setTagInput(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === "Enter") {
                e.preventDefault();
                addTag();
              }
            }}
            placeholder={t("mutedTagsInputHint", "e.g. horror, spoiler")}
            className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
          />
          <button
            type="button"
            onClick={addTag}
            className="folio-btn folio-btn-coral h-9 !px-3 !text-xs inline-flex items-center gap-1"
          >
            <Plus className="h-3.5 w-3.5" />
            {t("add", "Add")}
          </button>
        </div>
        {mutedTags.length > 0 && (
          <div className="flex flex-wrap gap-1.5 pt-1">
            {mutedTags.map((tag) => (
              <span
                key={tag}
                className="inline-flex items-center gap-1 rounded-full border border-border-subtle bg-elevated px-2.5 py-1 folio-mono text-[11px]"
              >
                #{tag}
                <button
                  type="button"
                  onClick={() => removeTag(tag)}
                  className="text-ink-muted hover:text-coral cursor-pointer"
                  aria-label={`Remove ${tag}`}
                >
                  <X className="h-3 w-3" />
                </button>
              </span>
            ))}
          </div>
        )}
      </div>
    </section>
  );
}
