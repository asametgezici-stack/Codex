"use client";

import React, { use, useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  deleteDoc,
  deleteField,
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
  Timestamp,
  updateDoc,
  where,
  writeBatch,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { getDownloadURL, getStorage, ref, uploadBytes } from "firebase/storage";
import {
  ArrowDown,
  ArrowLeft,
  ArrowUp,
  BarChart3,
  Bold,
  BookOpen,
  CalendarClock,
  CheckCircle2,
  ChevronDown,
  Clock,
  Compass,
  Crown,
  Edit3,
  Eye,
  FileText,
  GitBranch,
  GripVertical,
  Heading2,
  Headphones,
  HelpCircle,
  History,
  Image as ImageIcon,
  Italic,
  LogOut,
  Mic,
  Minus,
  Palette,
  Plus,
  Quote,
  RotateCcw,
  Save,
  Send,
  ShieldAlert,
  Trash2,
  UserPlus,
  Users,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { useI18n } from "@/components/LocaleProvider";
import { StudioBranchingRoadmap } from "@/components/StudioBranchingRoadmap";
import { StudioQuizEditor } from "@/components/StudioQuizEditor";
import { StoryWorldEditor } from "@/components/StoryWorldEditor";
import StoryAnalyticsV2Panel from "@/components/studio/StoryAnalyticsV2Panel";
import {
  StudioPublishTarget,
  WebAudioStudioModal,
} from "@/components/studio/WebAudioStudioModal";
import {
  computeParagraphAuthors,
  extractNormalizedParagraphs,
  getStoryAuthorsRoster,
  hexToRgba,
  parseCoAuthorIds,
} from "@/lib/co-author";
import { extractCleanChapterText, formatCompactNumber } from "@/lib/content-parser";
import {
  DEFAULT_ECONOMY_CONFIG,
  EconomyConfig,
  fetchEconomyConfig,
  getAuthorNetPerPaidCoin,
} from "@/lib/economy-config";
import { isFoundingAuthorUser } from "@/lib/auth-helpers";
import { db, firebaseApp, functions } from "@/lib/firebase-client";
import {
  getAuthorNameDisplay,
  getChapterTitleDisplay,
  getStoryTitleDisplay,
  getTranslatedCategory,
} from "@/lib/i18n/helpers";
import { LANGUAGE_NAMES, SupportedLocale } from "@/lib/i18n/languages";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { ALL_STORY_CATEGORIES } from "@/lib/types";
import { decodeAudioBlobToBuffer } from "@/lib/web-audio-dsp";

interface StudioChapter {
  id: string;
  index: number;
  title: string;
  content: string;
  wordCount: number;
  status: string;
  isPublished: boolean;
  hasPrivateContent?: boolean;
  isPaidLocked?: boolean;
  isPremiumOnly?: boolean;
  views?: number;
  isRoot?: boolean;
  isEndNode?: boolean;
  endingType?: "good" | "bad" | "secret" | "neutral";
  options?: Array<{ id: string; text: string; targetNodeId: string }>;
  audioUrl?: string;
  isAudioChapter?: boolean;
  authorNoteAudioUrl?: string;
  authorId?: string;
  paragraphAuthors?: string[];
}

interface PendingCoAuthorInvite {
  id: string;
  inviteeId: string;
  inviteeName: string;
  inviteeUsername: string;
  status: string;
}

const STUDIO_STORY_LANGUAGES: Array<{ code: SupportedLocale; flag: string }> = [
  { code: "tr", flag: "🇹🇷" },
  { code: "en", flag: "🇬🇧" },
  { code: "hi", flag: "🇮🇳" },
  { code: "ja", flag: "🇯🇵" },
  { code: "ko", flag: "🇰🇷" },
  { code: "pt", flag: "🇵🇹" },
  { code: "zh", flag: "🇨🇳" },
  { code: "ar", flag: "🇸🇦" },
  { code: "ru", flag: "🇷🇺" },
  { code: "de", flag: "🇩🇪" },
  { code: "fr", flag: "🇫🇷" },
  { code: "es", flag: "🇪🇸" },
  { code: "it", flag: "🇮🇹" },
];

const STUDIO_COPYRIGHT_OPTIONS = [
  {
    id: "allRightsReserved",
    titleKey: "allRightsReserved",
    defaultTitle: "All Rights Reserved",
  },
  {
    id: "publicDomain",
    titleKey: "publicDomain",
    defaultTitle: "Public Domain",
  },
  {
    id: "creativeCommonsAttribution",
    titleKey: "webCopyrightCcAttrTitle",
    defaultTitle: "Creative Commons (Attribution)",
  },
  {
    id: "creativeCommonsNonCommercial",
    titleKey: "webCopyrightCcNcTitle",
    defaultTitle: "Creative Commons (Non-Commercial)",
  },
];

function normalizeAudioUploadMeta(file: File): {
  ext: string;
  contentType: string;
} {
  const baseMime = (file.type || "").split(";")[0].trim().toLowerCase();
  const rawExt = file.name.split(".").pop()?.toLowerCase() || "";
  if (baseMime === "audio/mp4" || baseMime === "audio/x-m4a" || baseMime === "audio/m4a") {
    return { ext: "m4a", contentType: "audio/mp4" };
  }
  if (baseMime === "audio/mpeg" || baseMime === "audio/mp3") {
    return { ext: "mp3", contentType: "audio/mpeg" };
  }
  if (baseMime === "audio/ogg") {
    return { ext: "ogg", contentType: "audio/ogg" };
  }
  if (baseMime === "audio/wav" || baseMime === "audio/wave" || baseMime === "audio/x-wav") {
    return { ext: "wav", contentType: "audio/wav" };
  }
  if (baseMime === "audio/webm") {
    return { ext: "webm", contentType: "audio/webm" };
  }
  if (baseMime.startsWith("audio/")) {
    const ext = rawExt && /^[a-z0-9]{2,5}$/.test(rawExt) ? rawExt : "webm";
    return { ext, contentType: baseMime };
  }
  if (rawExt === "m4a" || rawExt === "mp4" || rawExt === "aac") {
    return { ext: "m4a", contentType: "audio/mp4" };
  }
  if (rawExt === "mp3") return { ext: "mp3", contentType: "audio/mpeg" };
  if (rawExt === "wav") return { ext: "wav", contentType: "audio/wav" };
  if (rawExt === "ogg" || rawExt === "opus") return { ext: "ogg", contentType: "audio/ogg" };
  return { ext: "webm", contentType: "audio/webm" };
}

async function uploadAuthorVoiceNoteFile(params: {
  storyId: string;
  cid: string;
  uid: string;
  file: File;
  persistToDoc?: boolean;
}): Promise<string> {
  const { storyId, cid, uid, file, persistToDoc = true } = params;
  if (!file || file.size === 0) {
    throw new Error("Recorded audio is empty.");
  }
  const storage = getStorage(firebaseApp);
  const { ext, contentType } = normalizeAudioUploadMeta(file);
  const folderChapterId =
    cid && cid !== "__new__" && cid !== "__editor__" ? cid : "drafts";
  const voiceRef = ref(
    storage,
    `stories/${storyId}/chapters/${folderChapterId}/author_note_${uid}_${Date.now()}.${ext}`
  );
  await uploadBytes(voiceRef, file, {
    contentType,
    cacheControl: "public, max-age=31536000",
  });
  const url = await getDownloadURL(voiceRef);
  if (persistToDoc && cid && cid !== "__new__" && cid !== "__editor__") {
    await updateDoc(doc(db, "stories", storyId, "chapters", cid), {
      authorNoteAudioUrl: url,
      updatedAt: serverTimestamp(),
    });
  }
  return url;
}

async function measureAudioFileDuration(file: File | Blob): Promise<number> {
  try {
    const decoded = await decodeAudioBlobToBuffer(file);
    if (Number.isFinite(decoded.duration) && decoded.duration > 0) {
      return Math.max(1, Math.round(decoded.duration));
    }
  } catch {
    // fallback to HTMLAudioElement metadata probing
  }
  if (typeof window === "undefined" || typeof Audio === "undefined") {
    return 0;
  }
  return new Promise<number>((resolve) => {
    const url = URL.createObjectURL(file);
    const audio = new Audio();
    audio.preload = "metadata";
    let settled = false;
    const finish = (sec: number) => {
      if (settled) return;
      settled = true;
      clearTimeout(timer);
      URL.revokeObjectURL(url);
      resolve(sec);
    };
    const timer = setTimeout(() => finish(0), 4000);
    audio.onloadedmetadata = () => {
      const dur = audio.duration;
      finish(Number.isFinite(dur) && dur > 0 ? Math.max(1, Math.round(dur)) : 0);
    };
    audio.onerror = () => finish(0);
    audio.src = url;
  });
}

async function uploadNarrationFile(params: {
  storyId: string;
  cid: string;
  uid: string;
  narratorName: string;
  narratorPhoto: string;
  file: File;
  durationSec?: number;
  scriptText?: string;
}) {
  const {
    storyId,
    cid,
    uid,
    narratorName,
    narratorPhoto,
    file,
    durationSec,
    scriptText,
  } = params;
  const resolvedDuration =
    durationSec && durationSec > 0
      ? Math.round(durationSec)
      : await measureAudioFileDuration(file);
  const safeDuration = Math.max(1, resolvedDuration || 0);

  const storage = getStorage(firebaseApp);
  const { ext, contentType } = normalizeAudioUploadMeta(file);
  const audioRef = ref(
    storage,
    `narrations/${storyId}/${cid}/${uid}_${Date.now()}.${ext}`
  );
  await uploadBytes(audioRef, file, {
    contentType,
    cacheControl: "public, max-age=31536000",
  });
  const url = await getDownloadURL(audioRef);
  await addDoc(
    collection(db, "stories", storyId, "chapters", cid, "narrations"),
    {
      narratorId: uid,
      narratorName,
      narratorPhoto,
      audioUrl: url,
      duration: safeDuration,
      isOfficial: true,
      status: "approved",
      votes: 0,
      createdAt: serverTimestamp(),
    }
  );
  const chapterPatch: Record<string, unknown> = {
    audioUrl: url,
    duration: safeDuration,
    audioDuration: safeDuration,
    isAudioChapter: true,
    hasAudio: true,
    updatedAt: serverTimestamp(),
  };
  const cleanScript = (scriptText ?? "").trim();
  if (cleanScript.length > 0) {
    chapterPatch.content = cleanScript;
    chapterPatch.wordCount = cleanScript.split(/\s+/).filter(Boolean).length;
  }
  await updateDoc(doc(db, "stories", storyId, "chapters", cid), chapterPatch);
  await updateDoc(doc(db, "stories", storyId), {
    "podcast.isEnabled": true,
    hasAudio: true,
  }).catch(() => {});
}

export default function StoryDashboardPage({
  params,
}: {
  params: Promise<{ storyId: string }>;
}) {
  const { storyId } = use(params);
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();
  const isTr = locale === "tr";

  const [tab, setTab] = useState<
    "chapters" | "world" | "collaborators" | "quiz" | "analytics" | "settings"
  >("chapters");
  const [storyData, setStoryData] = useState<Record<string, unknown> | null>(null);
  const [chapters, setChapters] = useState<StudioChapter[]>([]);
  const [openAudioMenuCid, setOpenAudioMenuCid] = useState<string | null>(null);
  const [reorderingChaps, setReorderingChaps] = useState(false);
  const [draggedChapIdx, setDraggedChapIdx] = useState<number | null>(null);
  const [dragOverChapIdx, setDragOverChapIdx] = useState<number | null>(null);
  const settingsHydratedForRef = React.useRef<string>("");
  const [statusMsg, setStatusMsg] = useState("");

  // Chapter / Node Editor State
  const [editingId, setEditingId] = useState<string | null>(null);
  const [edTitle, setEdTitle] = useState("");
  const [edContent, setEdContent] = useState("");
  const [edPrevParagraphs, setEdPrevParagraphs] = useState<string[]>([]);
  const [edPrevAuthors, setEdPrevAuthors] = useState<string[]>([]);
  const [edPublished, setEdPublished] = useState(true);
  const [edIsPremiumOnly, setEdIsPremiumOnly] = useState(false);
  const [edIsRoot, setEdIsRoot] = useState(false);
  const [edIsEndNode, setEdIsEndNode] = useState(false);
  const [edEndingType, setEdEndingType] = useState<"good" | "bad" | "secret" | "neutral">("neutral");
  const [edOptions, setEdOptions] = useState<
    Array<{ id: string; text: string; targetNodeId: string }>
  >([]);
  const [edAuthorNoteAudioUrl, setEdAuthorNoteAudioUrl] = useState("");
  const [uploadingVoiceNote, setUploadingVoiceNote] = useState(false);
  const [recordingCid, setRecordingCid] = useState<string | null>(null);
  const [recordingSeconds, setRecordingSeconds] = useState(0);
  const [recMicLevel, setRecMicLevel] = useState(0);
  const mediaRecRef = React.useRef<MediaRecorder | null>(null);
  const recTimerRef = React.useRef<ReturnType<typeof setInterval> | null>(null);
  const recAudioCtxRef = React.useRef<AudioContext | null>(null);
  const recAnalyserRef = React.useRef<AnalyserNode | null>(null);
  const recRafRef = React.useRef<number | null>(null);
  const recPeakSeenRef = React.useRef<number>(0);
  const textareaRef = React.useRef<HTMLTextAreaElement | null>(null);
  const [savingChapter, setSavingChapter] = useState(false);
  const [generatingTemplate, setGeneratingTemplate] = useState(false);
  const [pollQuestion, setPollQuestion] = useState("");
  const [pollOptions, setPollOptions] = useState("");
  const [draftStatus, setDraftStatus] = useState("");
  const [recoverableDraft, setRecoverableDraft] = useState<{ title: string; content: string } | null>(null);
  const [versionsOpen, setVersionsOpen] = useState(false);
  const [loadingVersions, setLoadingVersions] = useState(false);
  const [versionsList, setVersionsList] = useState<
    Array<{ id: string; title: string; content: string; createdAtMs: number }>
  >([]);
  const [teleprompterCid, setTeleprompterCid] = useState<string | null>(null);
  const [teleprompterText, setTeleprompterText] = useState("");
  const [audioStudioTarget, setAudioStudioTarget] = useState<{
    cid: string;
    title: string;
    initialScript: string;
    initialPublishTarget: StudioPublishTarget;
    preloadedFile?: File | null;
  } | null>(null);

  // Story Settings Form (Full Mobile parity)
  const [economy, setEconomy] = useState<EconomyConfig>(DEFAULT_ECONOMY_CONFIG);
  const [stTitle, setStTitle] = useState("");
  const [stSummary, setStSummary] = useState("");
  const [stCategories, setStCategories] = useState<string[]>([ALL_STORY_CATEGORIES[0]]);
  const [stTags, setStTags] = useState<string[]>([]);
  const [stTagInput, setStTagInput] = useState("");
  const [stMainCharacters, setStMainCharacters] = useState<string[]>([]);
  const [stCharInput, setStCharInput] = useState("");
  const [stLanguage, setStLanguage] = useState("tr");
  const [stTargetAudience, setStTargetAudience] = useState("Genç Kurgu");
  const [stIsMature, setStIsMature] = useState(false);
  const [stCopyright, setStCopyright] = useState("allRightsReserved");
  const [stIsPaid, setStIsPaid] = useState(false);
  const [stPrice, setStPrice] = useState(5);
  const [stFreeChapters, setStFreeChapters] = useState(3);
  const [stDiscount, setStDiscount] = useState(20);
  const [savingSettings, setSavingSettings] = useState(false);
  const [deletingStory, setDeletingStory] = useState(false);
  const [scheduleModalOpen, setScheduleModalOpen] = useState(false);
  const [scheduleDateInput, setScheduleDateInput] = useState("");
  const [savingSchedule, setSavingSchedule] = useState(false);

  useEffect(() => {
    let active = true;
    fetchEconomyConfig()
      .then((cfg) => {
        if (active) setEconomy(cfg);
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, []);

  // Co-author search & live invites
  const [coSearch, setCoSearch] = useState("");
  const [coSearching, setCoSearching] = useState(false);
  const [coBusy, setCoBusy] = useState(false);
  const [coResults, setCoResults] = useState<
    Array<{ uid: string; name: string; username: string }>
  >([]);
  const [pendingInvites, setPendingInvites] = useState<PendingCoAuthorInvite[]>([]);

  useEffect(() => {
    const unsubStory = onSnapshot(doc(db, "stories", storyId), (snap) => {
      if (!snap.exists()) return;
      const d = snap.data() as Record<string, unknown>;
      setStoryData(d);
      // Hydrate editable settings form ONCE per storyId so live view/like ticks NEVER clobber unsaved edits!
      if (settingsHydratedForRef.current !== storyId) {
        settingsHydratedForRef.current = storyId;
        setStTitle(String(d.title || ""));
        setStSummary(String(d.summary || d.blurb || ""));
        const rawCats = Array.isArray(d.categories)
          ? d.categories.map(String).filter(Boolean)
          : [];
        if (rawCats.length > 0) {
          setStCategories(rawCats.slice(0, 3));
        } else {
          const single = String(d.category || ALL_STORY_CATEGORIES[0]);
          setStCategories([single]);
        }
        setStTags(Array.isArray(d.tags) ? d.tags.map(String).filter(Boolean) : []);
        setStMainCharacters(
          Array.isArray(d.mainCharacters)
            ? d.mainCharacters.map(String).filter(Boolean)
            : []
        );
        setStLanguage(String(d.language || "tr").toLowerCase());
        setStTargetAudience(String(d.targetAudience || "Genç Kurgu"));
        setStIsMature(d.isMature === true);
        setStCopyright(String(d.copyright || "allRightsReserved"));
        setStIsPaid(d.isOriginal === true && d.isPaid !== false);
        setStPrice(Number(d.customChapterPrice ?? 5));
        setStFreeChapters(Number(d.freeChapters ?? 3));
        setStDiscount(Math.min(50, Math.max(0, Number(d.buyAllDiscount ?? 20))));
      }
    });

    const unsubChaps = onSnapshot(
      collection(db, "stories", storyId, "chapters"),
      (snap) => {
        setChapters(
          snap.docs
            .map((d, idx) => {
              const c = d.data();
              return {
                id: d.id,
                index: Number(c.index ?? idx),
                title: String(c.title || ""),
                content: extractCleanChapterText(c.content),
                wordCount: Number(c.wordCount || 0),
                status: String(c.status || "published"),
                isPublished: c.isPublished !== false && c.status !== "draft",
                hasPrivateContent: c.hasPrivateContent === true,
                isPaidLocked: c.isPaidLocked === true,
                isPremiumOnly: c.isPremiumOnly === true,
                views: Number(c.views || 0),
                isRoot: c.isRoot === true,
                isEndNode: c.isEndNode === true,
                endingType:
                  c.endingType === "good" ||
                  c.endingType === "bad" ||
                  c.endingType === "secret" ||
                  c.endingType === "neutral"
                    ? c.endingType
                    : undefined,
                options: Array.isArray(c.options) ? c.options : [],
                audioUrl: c.audioUrl ? String(c.audioUrl) : undefined,
                isAudioChapter: c.isAudioChapter === true,
                authorNoteAudioUrl: c.authorNoteAudioUrl
                  ? String(c.authorNoteAudioUrl)
                  : undefined,
                authorId: c.authorId ? String(c.authorId) : undefined,
                paragraphAuthors: Array.isArray(c.paragraphAuthors)
                  ? c.paragraphAuthors.map(String)
                  : undefined,
              };
            })
            .sort((a, b) => a.index - b.index)
        );
      }
    );

    const unsubInvites = onSnapshot(
      query(
        collection(db, "coauthor_invites"),
        where("storyId", "==", storyId),
        where("status", "==", "pending")
      ),
      (snap) => {
        setPendingInvites(
          snap.docs.map((d) => {
            const x = d.data();
            return {
              id: d.id,
              inviteeId: String(x.inviteeId || ""),
              inviteeName: String(x.inviteeName || t("user", "User")),
              inviteeUsername: String(x.inviteeUsername || ""),
              status: String(x.status || "pending"),
            };
          })
        );
      },
      () => {
        setPendingInvites([]);
      }
    );

    return () => {
      unsubStory();
      unsubChaps();
      unsubInvites();
    };
  }, [storyId]);

  // LocalStorage auto-save every 20 seconds when editing a chapter
  useEffect(() => {
    if (!editingId) return;
    const timer = setInterval(() => {
      try {
        localStorage.setItem(
          `codex_studio_draft_${storyId}_${editingId}`,
          JSON.stringify({ title: edTitle, content: edContent, ts: Date.now() })
        );
        setDraftStatus(t("draftSavedLocally", "Draft saved locally"));
      } catch {
        // ignore storage quota errors
      }
    }, 20000);
    return () => clearInterval(timer);
  }, [editingId, edTitle, edContent, storyId, t]);

  const applyMarkdownFormat = (prefix: string, suffix = "") => {
    const el = textareaRef.current;
    if (!el) {
      setEdContent((prev) => `${prev}${prefix}${suffix}`);
      return;
    }
    const start = el.selectionStart ?? edContent.length;
    const end = el.selectionEnd ?? edContent.length;
    const selected = edContent.slice(start, end);
    const next =
      edContent.slice(0, start) + prefix + selected + suffix + edContent.slice(end);
    setEdContent(next);
    setTimeout(() => {
      el.focus();
      const cursor = start + prefix.length + selected.length;
      el.setSelectionRange(cursor, cursor);
    }, 0);
  };

  const openVersionsHistory = async () => {
    if (!editingId || editingId === "__new__") return;
    setVersionsOpen((prev) => !prev);
    if (versionsOpen) return;
    setLoadingVersions(true);
    try {
      const snap = await getDocs(
        query(
          collection(db, "stories", storyId, "chapters", editingId, "versions"),
          orderBy("createdAt", "desc"),
          limit(20)
        )
      );
      setVersionsList(
        snap.docs.map((d) => {
          const data = d.data();
          const created = data.createdAt as { toMillis?: () => number } | undefined;
          return {
            id: d.id,
            title: String(data.title || ""),
            content: extractCleanChapterText(data.content),
            createdAtMs: created?.toMillis ? created.toMillis() : 0,
          };
        })
      );
    } finally {
      setLoadingVersions(false);
    }
  };

  const toggleTeleprompter = async (ch: StudioChapter) => {
    if (teleprompterCid === ch.id) {
      setTeleprompterCid(null);
      return;
    }
    setTeleprompterCid(ch.id);
    if (ch.content.trim()) {
      setTeleprompterText(ch.content);
      return;
    }
    setTeleprompterText(t("loading", "Loading..."));
    try {
      const privSnap = await getDoc(
        doc(db, "stories", storyId, "chapters", ch.id, "private", "content")
      );
      if (privSnap.exists()) {
        setTeleprompterText(extractCleanChapterText(privSnap.data()?.content));
        return;
      }
    } catch {
      // ignore
    }
    setTeleprompterText(t("webChapterContentPlaceholder", "Write your chapter text here..."));
  };

  const openAudioStudio = async (
    ch: StudioChapter,
    initialPublishTarget: StudioPublishTarget = "narration",
    preloadedFile: File | null = null
  ) => {
    let script = ch.content.trim();
    if (!script) {
      try {
        const privSnap = await getDoc(
          doc(db, "stories", storyId, "chapters", ch.id, "private", "content")
        );
        if (privSnap.exists()) {
          script = extractCleanChapterText(privSnap.data()?.content);
        }
      } catch {
        // ignore private read errors
      }
    }
    setAudioStudioTarget({
      cid: ch.id,
      title: ch.title || `${t("chapter", "Chapter")} ${ch.index + 1}`,
      initialScript: script,
      initialPublishTarget,
      preloadedFile,
    });
  };

  const handleAudioStudioPublish = async (result: {
    file: File;
    durationSec: number;
    scriptText: string;
    publishTarget: StudioPublishTarget;
  }) => {
    if (!audioStudioTarget || !user) return;
    const { cid } = audioStudioTarget;
    const saveAsVoiceNote = result.publishTarget === "voiceNote";
    setUploadingVoiceNote(true);
    try {
      if (saveAsVoiceNote) {
        const url = await uploadAuthorVoiceNoteFile({
          storyId,
          cid,
          uid: user.uid,
          file: result.file,
          persistToDoc: Boolean(cid && cid !== "__new__"),
        });
        if (editingId === cid) {
          setEdAuthorNoteAudioUrl(url);
        }
        setStatusMsg(
          t("webVoiceNoteSavedMsg", "Author's voice note saved to this chapter!")
        );
      } else {
        await uploadNarrationFile({
          storyId,
          cid,
          uid: user.uid,
          narratorName: getAuthorNameDisplay(
            profile?.name || user.displayName,
            t
          ),
          narratorPhoto: profile?.profilePic || user.photoURL || "",
          file: result.file,
          durationSec: result.durationSec,
          scriptText: result.scriptText,
        });
        setStatusMsg(
          t("webAudioNarrationUploaded", "Audio chapter narration uploaded!")
        );
      }
      setAudioStudioTarget(null);
    } catch (uploadErr) {
      console.error("Audio studio publish failed:", uploadErr);
      setStatusMsg(
        `${t("voiceNoteUploadError", "Audio upload failed")}: ${
          uploadErr instanceof Error ? uploadErr.message : String(uploadErr)
        }`
      );
      throw uploadErr;
    } finally {
      setUploadingVoiceNote(false);
    }
  };

  const generateQuickStarter = async () => {
    if (!user || generatingTemplate) return;
    setGeneratingTemplate(true);
    try {
      const colRef = collection(db, "stories", storyId, "chapters");
      const baseIndex = chapters.length;
      const createNode = async (
        title: string,
        content: string,
        idxOffset: number,
        flags: {
          isRoot?: boolean;
          isEndNode?: boolean;
          endingType?: "good" | "bad" | "secret" | "neutral";
        }
      ) => {
        const refDoc = await addDoc(colRef, {
          title,
          content,
          wordCount: content.trim().split(/\s+/).filter(Boolean).length,
          index: baseIndex + idxOffset,
          status: "published",
          isPublished: true,
          isRoot: flags.isRoot === true,
          isEndNode: flags.isEndNode === true,
          ...(flags.endingType ? { endingType: flags.endingType } : {}),
          options: [],
          hasPrivateContent: false,
          isPaidLocked: false,
          views: 0,
          likes: 0,
          comments: 0,
          authorId: user.uid,
          createdAt: serverTimestamp(),
          updatedAt: serverTimestamp(),
        });
        return refDoc.id;
      };

      const endGood = await createNode(
        t("interactiveV2EndingGood", "Good Ending"),
        t("webChapterContentPlaceholder", "Write your scene text here..."),
        1,
        { isEndNode: true, endingType: "good" }
      );
      const endSecret = await createNode(
        t("interactiveV2EndingSecret", "Secret Ending"),
        t("webChapterContentPlaceholder", "Write your scene text here..."),
        2,
        { isEndNode: true, endingType: "secret" }
      );
      const rootId = await createNode(
        t("interactiveV2RoleStart", "Start"),
        t("webChapterContentPlaceholder", "Write your opening scene here..."),
        0,
        { isRoot: chapters.length === 0 }
      );
      await updateDoc(doc(db, "stories", storyId, "chapters", rootId), {
        options: [
          {
            id: `opt_${Date.now()}_a`,
            text: t("webPathALabel", "Path A"),
            targetNodeId: endGood,
          },
          {
            id: `opt_${Date.now()}_b`,
            text: t("webPathBLabel", "Path B"),
            targetNodeId: endSecret,
          },
        ],
      });

      await updateDoc(doc(db, "stories", storyId), {
        "stats.chapters": increment(3),
        updatedAt: serverTimestamp(),
      }).catch(() => {});
      setStatusMsg(t("interactiveV2StarterTemplateBtn", "Quick 3-Scene Starter created!"));
    } finally {
      setGeneratingTemplate(false);
    }
  };

  const handleSetRootScene = async (cid: string) => {
    if (!user) return;
    try {
      const updates: Promise<unknown>[] = [];
      for (const ch of chapters) {
        if (ch.id === cid && !ch.isRoot) {
          updates.push(
            updateDoc(doc(db, "stories", storyId, "chapters", ch.id), {
              isRoot: true,
              updatedAt: serverTimestamp(),
            })
          );
        } else if (ch.id !== cid && ch.isRoot) {
          updates.push(
            updateDoc(doc(db, "stories", storyId, "chapters", ch.id), {
              isRoot: false,
              updatedAt: serverTimestamp(),
            })
          );
        }
      }
      await Promise.all(updates);
    } catch (err) {
      console.error("Failed to set root scene:", err);
    }
  };

  const handleCreateLinkedScene = async (
    parentId: string,
    optionId: string,
    optionText: string
  ) => {
    if (!user) return;
    try {
      const cleanTitle =
        optionText.trim() || `${t("interactiveV2RoleScene", "Scene")} ${chapters.length + 1}`;
      const newRef = await addDoc(collection(db, "stories", storyId, "chapters"), {
        title: cleanTitle,
        content: "",
        wordCount: 0,
        index: chapters.length,
        status: "published",
        isPublished: true,
        isRoot: false,
        isEndNode: false,
        options: [],
        hasPrivateContent: false,
        isPaidLocked: false,
        views: 0,
        likes: 0,
        comments: 0,
        authorId: user.uid,
        createdAt: serverTimestamp(),
        updatedAt: serverTimestamp(),
      });
      const parentCh = chapters.find((c) => c.id === parentId);
      if (parentCh) {
        const nextOpts = (parentCh.options || []).map((o) =>
          o.id === optionId ? { ...o, targetNodeId: newRef.id } : o
        );
        await updateDoc(doc(db, "stories", storyId, "chapters", parentId), {
          options: nextOpts,
          updatedAt: serverTimestamp(),
        });
      }
      await updateDoc(doc(db, "stories", storyId), {
        "stats.chapters": increment(1),
        updatedAt: serverTimestamp(),
      }).catch(() => {});

      // Immediately open the newly created scene for seamless linear writing!
      setEditingId(newRef.id);
      setEdTitle(cleanTitle);
      setEdContent("");
      setEdPrevParagraphs([]);
      setEdPrevAuthors([]);
      setEdPublished(true);
      setEdIsPremiumOnly(false);
      setEdIsRoot(false);
      setEdIsEndNode(false);
      setEdEndingType("neutral");
      setEdOptions([]);
      setEdAuthorNoteAudioUrl("");
    } catch (err) {
      console.error("Create linked scene failed:", err);
    }
  };

  const handleCreateTargetFromEditorOption = async (optIdx: number) => {
    if (!user) return;
    const opt = edOptions[optIdx];
    if (!opt) return;
    try {
      const cleanTitle =
        opt.text.trim() || `${t("interactiveV2RoleScene", "Scene")} ${chapters.length + 1}`;
      const newRef = await addDoc(collection(db, "stories", storyId, "chapters"), {
        title: cleanTitle,
        content: "",
        wordCount: 0,
        index: chapters.length,
        status: "published",
        isPublished: true,
        isRoot: false,
        isEndNode: false,
        options: [],
        hasPrivateContent: false,
        isPaidLocked: false,
        views: 0,
        likes: 0,
        comments: 0,
        authorId: user.uid,
        createdAt: serverTimestamp(),
        updatedAt: serverTimestamp(),
      });
      const updatedOpts = edOptions.map((o, i) =>
        i === optIdx ? { ...o, targetNodeId: newRef.id } : o
      );
      setEdOptions(updatedOpts);
      if (editingId && editingId !== "__new__") {
        await updateDoc(doc(db, "stories", storyId, "chapters", editingId), {
          options: updatedOpts.filter((o) => o.text.trim() || o.targetNodeId),
          updatedAt: serverTimestamp(),
        }).catch(() => {});
      }
      await updateDoc(doc(db, "stories", storyId), {
        "stats.chapters": increment(1),
        updatedAt: serverTimestamp(),
      }).catch(() => {});
      setStatusMsg(
        `${t("interactiveV2CreateAndWriteNext", "New scene created & linked")}: ${cleanTitle}`
      );
    } catch (err) {
      console.error("Create target scene from editor failed:", err);
    }
  };

  const generateBinaryTemplate = async () => {
    if (!user || generatingTemplate) return;
    setGeneratingTemplate(true);
    try {
      const colRef = collection(db, "stories", storyId, "chapters");
      const baseIndex = chapters.length;
      const createNode = async (
        title: string,
        idxOffset: number,
        flags: {
          isRoot?: boolean;
          isEndNode?: boolean;
          endingType?: "good" | "bad" | "secret" | "neutral";
        }
      ) => {
        const refDoc = await addDoc(colRef, {
          title,
          content: `${title} — ${t("webChapterContentPlaceholder", "Write your chapter text here...")}`,
          wordCount: 8,
          index: baseIndex + idxOffset,
          status: "published",
          isPublished: true,
          isRoot: flags.isRoot === true,
          isEndNode: flags.isEndNode === true,
          ...(flags.endingType ? { endingType: flags.endingType } : {}),
          options: [],
          hasPrivateContent: false,
          isPaidLocked: false,
          views: 0,
          likes: 0,
          comments: 0,
          authorId: user.uid,
          createdAt: serverTimestamp(),
          updatedAt: serverTimestamp(),
        });
        return refDoc.id;
      };

      const end1 = await createNode(`${t("finale", "Finale")} A1`, 3, { isEndNode: true, endingType: "good" });
      const end2 = await createNode(`${t("finale", "Finale")} A2`, 4, { isEndNode: true, endingType: "neutral" });
      const end3 = await createNode(`${t("finale", "Finale")} B1`, 5, { isEndNode: true, endingType: "bad" });
      const end4 = await createNode(`${t("finale", "Finale")} B2`, 6, { isEndNode: true, endingType: "secret" });

      const mid1 = await createNode(t("webPathALabel", "Path A"), 1, {});
      await updateDoc(doc(db, "stories", storyId, "chapters", mid1), {
        options: [
          { id: `opt_${Date.now()}_1`, text: "A1", targetNodeId: end1 },
          { id: `opt_${Date.now()}_2`, text: "A2", targetNodeId: end2 },
        ],
      });
      const mid2 = await createNode(t("webPathBLabel", "Path B"), 2, {});
      await updateDoc(doc(db, "stories", storyId, "chapters", mid2), {
        options: [
          { id: `opt_${Date.now()}_3`, text: "B1", targetNodeId: end3 },
          { id: `opt_${Date.now()}_4`, text: "B2", targetNodeId: end4 },
        ],
      });
      const root = await createNode(t("webStartNodeLabel", "Start Node"), 0, { isRoot: chapters.length === 0 });
      await updateDoc(doc(db, "stories", storyId, "chapters", root), {
        options: [
          { id: `opt_${Date.now()}_5`, text: t("webPathALabel", "Path A"), targetNodeId: mid1 },
          { id: `opt_${Date.now()}_6`, text: t("webPathBLabel", "Path B"), targetNodeId: mid2 },
        ],
      });

      await updateDoc(doc(db, "stories", storyId), {
        "stats.chapters": increment(7),
        updatedAt: serverTimestamp(),
      }).catch(() => {});
      setStatusMsg(t("webBinaryTemplateCreated", "7-node branching tree template added!"));
    } finally {
      setGeneratingTemplate(false);
    }
  };

  const startNewChapter = () => {
    setEditingId("__new__");
    setEdTitle(t("webChapterNumberDefault", "Chapter {number}", { number: chapters.length + 1 }));
    setEdContent("");
    setEdPrevParagraphs([]);
    setEdPrevAuthors([]);
    setEdPublished(true);
    setEdIsPremiumOnly(false);
    setEdIsRoot(chapters.length === 0);
    setEdIsEndNode(false);
    setEdEndingType("neutral");
    setEdOptions([]);
    setEdAuthorNoteAudioUrl("");
    setVersionsOpen(false);
    setDraftStatus("");
    setRecoverableDraft(null);
  };

  const openEditChapter = async (ch: StudioChapter) => {
    setEditingId(ch.id);
    setEdTitle(ch.title);
    setEdPublished(ch.isPublished);
    setEdIsPremiumOnly(ch.isPremiumOnly === true);
    setEdIsRoot(ch.isRoot === true);
    setEdIsEndNode(ch.isEndNode === true);
    setEdEndingType(ch.endingType || "neutral");
    setEdOptions(Array.isArray(ch.options) ? ch.options : []);
    setEdAuthorNoteAudioUrl(ch.authorNoteAudioUrl || "");
    // Reset & hydrate chapter-scoped poll state (prevents cross-chapter poll bleed!)
    setPollQuestion("");
    setPollOptions("");
    getDoc(doc(db, "stories", storyId, "chapters", ch.id, "polls", "active_poll"))
      .then((pSnap) => {
        if (pSnap.exists()) {
          const pd = pSnap.data() || {};
          setPollQuestion(String(pd.question || ""));
          setPollOptions(Array.isArray(pd.options) ? pd.options.map(String).join(", ") : "");
        }
      })
      .catch(() => {});
    setVersionsOpen(false);
    setDraftStatus("");
    setRecoverableDraft(null);

    const chIdx = chapters.findIndex((c) => c.id === ch.id);
    const isOrig = storyData?.isOriginal === true && storyData?.isPaid !== false;
    const freeCount = Math.max(0, Number(storyData?.freeChapters ?? 3));
    const checkPrivate =
      ch.hasPrivateContent === true ||
      ch.isPaidLocked === true ||
      (isOrig && chIdx >= freeCount);

    if (checkPrivate && !ch.content.trim()) {
      setEdContent(t("webLoadingPaidChapterText", "Loading paid chapter text..."));
      try {
        const privSnap = await getDoc(
          doc(db, "stories", storyId, "chapters", ch.id, "private", "content")
        );
        if (privSnap.exists()) {
          const privData = privSnap.data() || {};
          const loaded = extractCleanChapterText(privData.content);
          const privAuthors = Array.isArray(privData.paragraphAuthors)
            ? privData.paragraphAuthors.map(String)
            : Array.isArray(ch.paragraphAuthors)
              ? ch.paragraphAuthors
              : [];
          setEdContent(loaded);
          setEdPrevParagraphs(extractNormalizedParagraphs(loaded));
          setEdPrevAuthors(privAuthors);
          try {
            const raw = localStorage.getItem(`codex_studio_draft_${storyId}_${ch.id}`);
            if (raw) {
              const parsed = JSON.parse(raw) as { title?: string; content?: string };
              if (parsed.content && parsed.content !== loaded) {
                setRecoverableDraft({ title: parsed.title || ch.title, content: parsed.content });
              }
            }
          } catch {
            // ignore
          }
          return;
        }
      } catch {
        setStatusMsg(t("error", "Could not load protected chapter text. Please retry."));
        setEditingId(null);
        return;
      }
    }
    setEdContent(ch.content);
    setEdPrevParagraphs(extractNormalizedParagraphs(ch.content));
    setEdPrevAuthors(Array.isArray(ch.paragraphAuthors) ? ch.paragraphAuthors : []);
    try {
      const raw = localStorage.getItem(`codex_studio_draft_${storyId}_${ch.id}`);
      if (raw) {
        const parsed = JSON.parse(raw) as { title?: string; content?: string };
        if (parsed.content && parsed.content !== ch.content) {
          setRecoverableDraft({ title: parsed.title || ch.title, content: parsed.content });
        }
      }
    } catch {
      // ignore
    }
  };

  const handleSaveChapter = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !editingId || !edTitle.trim() || savingChapter) return;
    setSavingChapter(true);
    try {
      const words = edContent.trim().split(/\s+/).filter(Boolean).length;
      const isOrig = storyData?.isOriginal === true && storyData?.isPaid !== false;
      const freeCount = Math.max(0, Number(storyData?.freeChapters ?? 3));
      const targetIdx =
        editingId === "__new__"
          ? chapters.length
          : Math.max(0, chapters.findIndex((c) => c.id === editingId));
      const shouldProtectPrivate = isOrig && targetIdx >= freeCount;
      const prevChapter =
        editingId === "__new__"
          ? undefined
          : chapters.find((c) => c.id === editingId);
      const primaryUid = String(storyData?.authorId || user.uid);
      const isOwnerOrAdmin =
        primaryUid === user.uid ||
        profile?.role === "admin" ||
        profile?.isAdmin === true;

      const nextParagraphs = extractNormalizedParagraphs(edContent);
      const paragraphAuthors = computeParagraphAuthors({
        prevParagraphs: edPrevParagraphs,
        prevAuthors: edPrevAuthors,
        nextParagraphs,
        editorUid: user.uid,
        fallbackAuthorUid: prevChapter?.authorId || primaryUid || user.uid,
      });

      const basePayload = {
        title: edTitle.trim(),
        wordCount: words,
        status: edPublished ? "published" : "draft",
        isPublished: edPublished,
        isPremiumOnly: edIsPremiumOnly,
        isRoot: edIsRoot,
        isEndNode: edIsEndNode,
        ...(storyData?.storyFormat === "interactive"
          ? {
              endingType: edIsEndNode ? edEndingType : "neutral",
              options: edIsEndNode ? [] : edOptions.filter((o) => o.text.trim()),
            }
          : {}),
        hasPrivateContent: shouldProtectPrivate,
        isPaidLocked: shouldProtectPrivate,
        order: targetIdx,
        hasPoll: Boolean(pollQuestion.trim() && pollOptions.trim()),
        paragraphAuthors,
        lastEditedBy: user.uid,
        updatedAt: serverTimestamp(),
      };

      let savedChapId = editingId;
      let wordDeltaForStreak = 0;
      if (editingId === "__new__") {
        wordDeltaForStreak = words;
        const ref = await addDoc(collection(db, "stories", storyId, "chapters"), {
          ...basePayload,
          authorId: user.uid,
          ...(edAuthorNoteAudioUrl.trim()
            ? { authorNoteAudioUrl: edAuthorNoteAudioUrl.trim() }
            : {}),
          ...(shouldProtectPrivate ? {} : { content: edContent }),
          index: chapters.length,
          publishedDate: serverTimestamp(),
          createdAt: serverTimestamp(),
          views: 0,
          likes: 0,
          comments: 0,
        });
        savedChapId = ref.id;
        await updateDoc(doc(db, "stories", storyId), {
          "stats.chapters": increment(1),
          "stats.totalWords": increment(words),
          updatedAt: serverTimestamp(),
          ...(edPublished && isOwnerOrAdmin ? { lastChapterAt: serverTimestamp() } : {}),
        }).catch(() => {});
      } else {
        const prevWords = Number(prevChapter?.wordCount || 0);
        const deltaWords = words - prevWords;
        wordDeltaForStreak = deltaWords;
        await updateDoc(
          doc(db, "stories", storyId, "chapters", editingId),
          {
            ...basePayload,
            authorNoteAudioUrl: edAuthorNoteAudioUrl.trim()
              ? edAuthorNoteAudioUrl.trim()
              : deleteField(),
            content: shouldProtectPrivate ? deleteField() : edContent,
          }
        );
        await updateDoc(doc(db, "stories", storyId), {
          ...(deltaWords !== 0 ? { "stats.totalWords": increment(deltaWords) } : {}),
          updatedAt: serverTimestamp(),
          ...(edPublished && isOwnerOrAdmin ? { lastChapterAt: serverTimestamp() } : {}),
        }).catch(() => {});
        // Save snapshot in chapter versions subcollection (author-only rule)
        await addDoc(
          collection(db, "stories", storyId, "chapters", editingId, "versions"),
          {
            title: edTitle.trim(),
            content: edContent,
            paragraphAuthors,
            editedBy: user.uid,
            createdAt: serverTimestamp(),
          }
        ).catch(() => {});
      }

      if (wordDeltaForStreak !== 0) {
        const now = new Date();
        const dateKey = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
        httpsCallable(functions, "recordWritingProgress")({
          storyId,
          chapterId: savedChapId,
          wordDelta: wordDeltaForStreak,
          dateKey,
        }).catch(() => {});
      }

      if (shouldProtectPrivate) {
        await setDoc(
          doc(db, "stories", storyId, "chapters", savedChapId, "private", "content"),
          {
            content: edContent,
            paragraphAuthors,
            lastEditedBy: user.uid,
            updatedAt: serverTimestamp(),
          },
          { merge: true }
        );
      }

      if (pollQuestion.trim() && pollOptions.trim()) {
        await setDoc(
          doc(db, "stories", storyId, "chapters", savedChapId, "polls", "active_poll"),
          {
            question: pollQuestion.trim(),
            options: pollOptions
              .split(",")
              .map((o) => o.trim())
              .filter(Boolean),
            createdAt: serverTimestamp(),
          },
          { merge: true }
        ).catch(() => {});
      }

      try {
        localStorage.removeItem(`codex_studio_draft_${storyId}_${editingId}`);
      } catch {
        // ignore
      }
      setEditingId(null);
      setRecoverableDraft(null);
      setStatusMsg(t("webChapterSavedMsg", "Chapter saved!"));
    } finally {
      setSavingChapter(false);
    }
  };

  const handleDeleteChapter = async (cid: string) => {
    if (!confirm(t("webDeleteChapterConfirm", "Do you want to delete this chapter?"))) return;
    await deleteDoc(doc(db, "stories", storyId, "chapters", cid, "private", "content")).catch(
      () => {}
    );
    await deleteDoc(doc(db, "stories", storyId, "chapters", cid));
    await updateDoc(doc(db, "stories", storyId), {
      "stats.chapters": increment(-1),
    }).catch(() => {});
  };

  const isAudioBook =
    storyData?.storyFormat === "audio" ||
    storyData?.hasAudio === true ||
    (storyData as unknown as Record<string, unknown> | null)?.isAudioStory === true ||
    Boolean((storyData as unknown as { podcast?: { isEnabled?: boolean } } | null)?.podcast?.isEnabled);

  const openAudioStudioForNewOrEditor = async (
    initialPublishTarget: StudioPublishTarget = "narration",
    preloadedFile: File | null = null
  ) => {
    if (!user) return;
    const activeEditingId = editingId;
    if (activeEditingId && activeEditingId !== "__new__") {
      setAudioStudioTarget({
        cid: activeEditingId,
        title:
          edTitle.trim() ||
          t("webChapterNumberDefault", "Chapter {number}", {
            number: chapters.length + 1,
          }),
        initialScript: edContent.trim(),
        initialPublishTarget,
        preloadedFile,
      });
      return;
    }

    // Auto-create a chapter doc so authors can jump straight into Audio Studio without saving text first!
    setUploadingVoiceNote(true);
    try {
      const nextIndex = chapters.length;
      const defaultTitle =
        (activeEditingId === "__new__" ? edTitle.trim() : "") ||
        t("webChapterNumberDefault", "Chapter {number}", {
          number: nextIndex + 1,
        });
      const initialText = activeEditingId === "__new__" ? edContent.trim() : "";
      const shouldPublish = activeEditingId === "__new__" ? edPublished : true;
      const createdRef = await addDoc(
        collection(db, "stories", storyId, "chapters"),
        {
          title: defaultTitle,
          content: initialText,
          wordCount: initialText ? initialText.split(/\s+/).filter(Boolean).length : 0,
          index: nextIndex,
          order: nextIndex,
          isPublished: shouldPublish,
          status: shouldPublish ? "published" : "draft",
          isAudioChapter: initialPublishTarget === "narration",
          isPremiumOnly: activeEditingId === "__new__" ? edIsPremiumOnly : false,
          hasPrivateContent: false,
          isPaidLocked: false,
          views: 0,
          likes: 0,
          comments: 0,
          authorId: user.uid,
          lastEditedBy: user.uid,
          publishedDate: serverTimestamp(),
          createdAt: serverTimestamp(),
          updatedAt: serverTimestamp(),
        }
      );
      await updateDoc(doc(db, "stories", storyId), {
        "stats.chapters": increment(1),
        updatedAt: serverTimestamp(),
      }).catch(() => {});
      if (activeEditingId === "__new__") {
        setEditingId(createdRef.id);
        setEdTitle(defaultTitle);
      }
      setAudioStudioTarget({
        cid: createdRef.id,
        title: defaultTitle,
        initialScript: initialText,
        initialPublishTarget,
        preloadedFile,
      });
    } catch (err) {
      console.error("Quick audio chapter create failed:", err);
      setStatusMsg(
        `${t("voiceNoteUploadError", "Audio Studio error")}: ${
          err instanceof Error ? err.message : String(err)
        }`
      );
    } finally {
      setUploadingVoiceNote(false);
    }
  };

  const cleanupMicMeter = () => {
    if (recRafRef.current !== null) {
      cancelAnimationFrame(recRafRef.current);
      recRafRef.current = null;
    }
    recAnalyserRef.current = null;
    if (recAudioCtxRef.current) {
      recAudioCtxRef.current.close().catch(() => {});
      recAudioCtxRef.current = null;
    }
    setRecMicLevel(0);
  };

  useEffect(() => {
    return () => {
      if (recTimerRef.current) clearInterval(recTimerRef.current);
      cleanupMicMeter();
      if (mediaRecRef.current && mediaRecRef.current.state !== "inactive") {
        try {
          mediaRecRef.current.stop();
        } catch {
          // ignore
        }
      }
    };
  }, []);

  const formatRecDuration = (secs: number) => {
    const m = String(Math.floor(secs / 60)).padStart(2, "0");
    const s = String(secs % 60).padStart(2, "0");
    return `${m}:${s}`;
  };

  const toggleMicRecording = async (
    cid: string,
    opts?: { forceVoiceNote?: boolean; isEditor?: boolean }
  ) => {
    if (!user) return;
    const targetKey = opts?.isEditor ? "__editor__" : cid;
    if (recordingCid === targetKey && mediaRecRef.current) {
      if (recTimerRef.current) {
        clearInterval(recTimerRef.current);
        recTimerRef.current = null;
      }
      cleanupMicMeter();
      if (mediaRecRef.current.state !== "inactive") {
        try {
          mediaRecRef.current.requestData();
        } catch {
          // ignore if unsupported
        }
        mediaRecRef.current.stop();
      }
      setRecordingCid(null);
      return;
    }
    if (mediaRecRef.current && mediaRecRef.current.state !== "inactive") {
      if (recTimerRef.current) {
        clearInterval(recTimerRef.current);
        recTimerRef.current = null;
      }
      cleanupMicMeter();
      try {
        mediaRecRef.current.requestData();
      } catch {
        // ignore
      }
      mediaRecRef.current.stop();
      setRecordingCid(null);
    }
    if (
      typeof navigator === "undefined" ||
      !navigator.mediaDevices?.getUserMedia ||
      typeof MediaRecorder === "undefined"
    ) {
      setStatusMsg(
        t(
          "webMicPermissionDenied",
          "Microphone recording is not supported in this browser or insecure context."
        )
      );
      return;
    }
    try {
      const stream = await navigator.mediaDevices.getUserMedia({
        audio: {
          echoCancellation: true,
          noiseSuppression: true,
          autoGainControl: true,
        },
      });

      // Live microphone meter so the author immediately sees signal & silent-mic detection works
      recPeakSeenRef.current = 0;
      try {
        const AudioCtx =
          window.AudioContext ||
          (window as unknown as { webkitAudioContext: typeof AudioContext })
            .webkitAudioContext;
        if (AudioCtx) {
          const ctx = new AudioCtx();
          if (ctx.state === "suspended") {
            await ctx.resume().catch(() => {});
          }
          const srcNode = ctx.createMediaStreamSource(stream);
          const analyser = ctx.createAnalyser();
          analyser.fftSize = 1024;
          srcNode.connect(analyser);
          recAudioCtxRef.current = ctx;
          recAnalyserRef.current = analyser;
          const timeBuf = new Float32Array(analyser.fftSize);
          const tick = () => {
            if (!recAnalyserRef.current) return;
            recAnalyserRef.current.getFloatTimeDomainData(timeBuf);
            let peak = 0;
            let sumSq = 0;
            for (let i = 0; i < timeBuf.length; i++) {
              const a = Math.abs(timeBuf[i]);
              if (a > peak) peak = a;
              sumSq += a * a;
            }
            if (peak > recPeakSeenRef.current) {
              recPeakSeenRef.current = peak;
            }
            const rms = Math.sqrt(sumSq / timeBuf.length);
            const scaled = Math.min(1, Math.sqrt(rms) * 2.4);
            setRecMicLevel(scaled);
            recRafRef.current = requestAnimationFrame(tick);
          };
          recRafRef.current = requestAnimationFrame(tick);
        }
      } catch {
        // Non-fatal: continue recording even if AnalyserNode fails
      }

      const preferredMimes = [
        "audio/webm;codecs=opus",
        "audio/webm",
        "audio/mp4",
        "audio/ogg;codecs=opus",
      ];
      const chosenMime =
        typeof MediaRecorder.isTypeSupported === "function"
          ? preferredMimes.find((m) => MediaRecorder.isTypeSupported(m)) || ""
          : "";
      const chunks: BlobPart[] = [];
      const rec = chosenMime
        ? new MediaRecorder(stream, {
            mimeType: chosenMime,
            audioBitsPerSecond: 128000,
          })
        : new MediaRecorder(stream);
      rec.ondataavailable = (ev) => {
        if (ev.data && ev.data.size > 0) chunks.push(ev.data);
      };
      rec.onstop = async () => {
        if (recTimerRef.current) {
          clearInterval(recTimerRef.current);
          recTimerRef.current = null;
        }
        cleanupMicMeter();
        stream.getTracks().forEach((track) => track.stop());
        const rawMime = (rec.mimeType || chosenMime || "audio/webm")
          .split(";")[0]
          .trim()
          .toLowerCase();
        const safeMime = rawMime.startsWith("audio/") ? rawMime : "audio/webm";
        const ext =
          safeMime === "audio/mp4"
            ? "m4a"
            : safeMime === "audio/ogg"
              ? "ogg"
              : "webm";
        const blob = new Blob(chunks, { type: safeMime });
        if (blob.size === 0) {
          setStatusMsg(
            t("voiceNoteUploadError", "Recorded audio was empty. Please try again.")
          );
          return;
        }

        // Route recorded clip cleanly into Audio Studio with real decoded duration & live preview before publish
        const recordedFile = new File([blob], `codex_record_${Date.now()}.${ext}`, {
          type: safeMime,
        });
        const initialTarget: StudioPublishTarget = opts?.forceVoiceNote
          ? "voiceNote"
          : isAudioBook
            ? "narration"
            : "voiceNote";

        if (opts?.isEditor || cid === "__new__") {
          await openAudioStudioForNewOrEditor(initialTarget, recordedFile);
          return;
        }
        const targetChapter = chapters.find((c) => c.id === cid);
        if (targetChapter) {
          await openAudioStudio(targetChapter, initialTarget, recordedFile);
          return;
        }
        await openAudioStudioForNewOrEditor(initialTarget, recordedFile);
      };
      mediaRecRef.current = rec;
      rec.start(250);
      setRecordingSeconds(0);
      setRecordingCid(targetKey);
      recTimerRef.current = setInterval(() => {
        setRecordingSeconds((prev) => prev + 1);
      }, 1000);
    } catch (micErr) {
      console.error("Microphone access error:", micErr);
      setStatusMsg(t("webMicPermissionDenied", "Microphone permission denied."));
    }
  };

  const handleAudioUpload = async (
    cid: string,
    e: React.ChangeEvent<HTMLInputElement>,
    opts?: { forceVoiceNote?: boolean; isEditor?: boolean }
  ) => {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file || !user) return;
    // Route direct uploads through Audio Studio so authors get real decoded duration,
    // instant live preview, trim/mastering, and Narration vs Voice Note selection before publishing!
    const initialTarget: StudioPublishTarget = opts?.forceVoiceNote
      ? "voiceNote"
      : isAudioBook
        ? "narration"
        : "voiceNote";
    if (opts?.isEditor || cid === "__new__") {
      await openAudioStudioForNewOrEditor(initialTarget, file);
      return;
    }
    const targetChapter = chapters.find((c) => c.id === cid);
    if (targetChapter) {
      await openAudioStudio(targetChapter, initialTarget, file);
      return;
    }
    await openAudioStudioForNewOrEditor(initialTarget, file);
  };

  const handleRemoveVoiceNote = async (cid: string, isEditor = false) => {
    if (!user) return;
    if (isEditor || cid === "__new__") {
      setEdAuthorNoteAudioUrl("");
    }
    if (cid && cid !== "__new__") {
      await updateDoc(doc(db, "stories", storyId, "chapters", cid), {
        authorNoteAudioUrl: deleteField(),
        updatedAt: serverTimestamp(),
      });
    }
    setStatusMsg(t("webVoiceNoteRemovedMsg", "Author's voice note removed."));
  };

  const handleConvertAudioToVoiceNote = async (ch: StudioChapter) => {
    if (!user) return;
    const targetUrl = ch.authorNoteAudioUrl || ch.audioUrl || "";
    await updateDoc(doc(db, "stories", storyId, "chapters", ch.id), {
      ...(targetUrl ? { authorNoteAudioUrl: targetUrl } : {}),
      audioUrl: deleteField(),
      isAudioChapter: deleteField(),
      updatedAt: serverTimestamp(),
    });
    try {
      const narSnap = await getDocs(
        collection(db, "stories", storyId, "chapters", ch.id, "narrations")
      );
      await Promise.all(
        narSnap.docs
          .filter(
            (d) =>
              d.data()?.narratorId === user.uid || d.data()?.isOfficial === true
          )
          .map((d) => deleteDoc(d.ref))
      );
    } catch {
      // Ignore narration cleanup errors if missing permission
    }
    const anyOtherAudioChapter = chapters.some(
      (c) => c.id !== ch.id && (c.isAudioChapter === true || Boolean(c.audioUrl))
    );
    if (!anyOtherAudioChapter && !isAudioBook) {
      await updateDoc(doc(db, "stories", storyId), {
        hasAudio: false,
        "podcast.isEnabled": false,
        updatedAt: serverTimestamp(),
      }).catch(() => {});
    }
    if (editingId === ch.id && targetUrl) {
      setEdAuthorNoteAudioUrl(targetUrl);
    }
    setStatusMsg(
      t(
        "webConvertedToVoiceNoteMsg",
        "Chapter audio converted into an author voice note. Story restored to text mode."
      )
    );
  };

  const togglePublishStory = async () => {
    if (!storyData || !user) return;
    const next = storyData.isPublished !== true;
    const normalizedLang = String(storyData.language || "tr").trim().toLowerCase() || "tr";
    const updates: Record<string, unknown> = {
      isPublished: next,
      updatedAt: serverTimestamp(),
      language: normalizedLang,
    };
    if (next) {
      updates.publishedDate = serverTimestamp();
      updates.isScheduled = false;
      updates.scheduledPublishAt = deleteField();
      if (!storyData.title_lowercase && storyData.title) {
        updates.title_lowercase = String(storyData.title).trim().toLowerCase();
      }
      if (profile?.profilePic || user.photoURL) {
        updates.authorImage = profile?.profilePic || user.photoURL || "";
      }
      const cleanU = String(profile?.username || "")
        .trim()
        .replace(/^@+/, "")
        .toLowerCase();
      if (cleanU) {
        updates.authorUsername = cleanU;
      }
    }
    await updateDoc(doc(db, "stories", storyId), updates);
    await updateDoc(doc(db, "users", user.uid), {
      "stats.works": increment(next ? 1 : -1),
    }).catch(() => {});
    setStatusMsg(
      next
        ? t("webStoryPublishedNotifMsg", "Story published! Notifying your followers.")
        : t("webStoryMovedToDraftMsg", "Story moved to drafts.")
    );
  };

  const openScheduleModal = () => {
    const rawTs = storyData?.scheduledPublishAt as
      | { toMillis?: () => number }
      | number
      | undefined;
    const existingMs =
      rawTs && typeof rawTs === "object" && typeof rawTs.toMillis === "function"
        ? rawTs.toMillis()
        : typeof rawTs === "number"
          ? rawTs
          : 0;
    const baseDate =
      existingMs > Date.now()
        ? new Date(existingMs)
        : new Date(Date.now() + 2 * 3600 * 1000);
    const pad = (n: number) => String(n).padStart(2, "0");
    const localVal = `${baseDate.getFullYear()}-${pad(baseDate.getMonth() + 1)}-${pad(
      baseDate.getDate()
    )}T${pad(baseDate.getHours())}:${pad(baseDate.getMinutes())}`;
    setScheduleDateInput(localVal);
    setScheduleModalOpen(true);
  };

  const handleSaveSchedule = async () => {
    if (!storyData || !user || savingSchedule) return;
    const parsedMs = scheduleDateInput ? Date.parse(scheduleDateInput) : NaN;
    if (!Number.isFinite(parsedMs) || parsedMs <= Date.now() + 60 * 1000) {
      setStatusMsg(
        t("studioScheduleMustBeFuture", "Please select a future date and time.")
      );
      return;
    }
    setSavingSchedule(true);
    try {
      await updateDoc(doc(db, "stories", storyId), {
        isPublished: false,
        isScheduled: true,
        scheduledPublishAt: Timestamp.fromMillis(parsedMs),
        updatedAt: serverTimestamp(),
      });
      const formatted = new Intl.DateTimeFormat(undefined, {
        day: "2-digit",
        month: "short",
        year: "numeric",
        hour: "2-digit",
        minute: "2-digit",
      }).format(new Date(parsedMs));
      setScheduleModalOpen(false);
      setStatusMsg(
        t(
          "studioScheduleSavedMsg",
          "Story scheduled to publish on {date}.",
          { date: formatted }
        )
      );
    } finally {
      setSavingSchedule(false);
    }
  };

  const handleCancelSchedule = async () => {
    if (!storyData || !user || savingSchedule) return;
    setSavingSchedule(true);
    try {
      await updateDoc(doc(db, "stories", storyId), {
        isScheduled: false,
        scheduledPublishAt: deleteField(),
        updatedAt: serverTimestamp(),
      });
      setScheduleModalOpen(false);
      setStatusMsg(
        t("studioScheduleCancelledMsg", "Scheduled publication cancelled.")
      );
    } finally {
      setSavingSchedule(false);
    }
  };

  const toggleCompletedStory = async () => {
    if (!storyData) return;
    const next = storyData.isCompleted !== true;
    await updateDoc(doc(db, "stories", storyId), { isCompleted: next });
  };

  const handleSaveSettings = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!canEditPrimarySettings || savingSettings) return;
    if (!stTitle.trim() || stCategories.length === 0) {
      setStatusMsg(
        t(
          "studioTitleAndCategoryRequired",
          "Title and at least 1 category are required."
        )
      );
      return;
    }
    setSavingSettings(true);
    try {
      const safePrice =
        Number.isFinite(Number(stPrice)) && Number(stPrice) > 0
          ? Math.min(
              economy.maxChapterPrice,
              Math.max(economy.minChapterPrice, Math.floor(Number(stPrice)))
            )
          : 5;
      const safeFree = Number.isFinite(Number(stFreeChapters))
        ? Math.min(50, Math.max(0, Math.floor(Number(stFreeChapters))))
        : 3;
      const safeDiscount = Number.isFinite(Number(stDiscount))
        ? Math.min(50, Math.max(0, Math.floor(Number(stDiscount))))
        : 20;
      const cleanTitle = stTitle.trim();
      const isStoryOrig = storyData?.isOriginal === true;
      const canTogglePaid = isAdminUser || isStoryOrig;
      const effectivePaid = canTogglePaid && stIsPaid;

      const updatePayload: Record<string, unknown> = {
        title: cleanTitle,
        title_lowercase: cleanTitle.toLowerCase(),
        summary: stSummary.trim(),
        category: stCategories[0],
        categories: stCategories.slice(0, 3),
        tags: stTags,
        mainCharacters: stMainCharacters,
        language: stLanguage || "tr",
        targetAudience: stTargetAudience,
        isMature: stIsMature,
        copyright: stCopyright || "allRightsReserved",
        updatedAt: serverTimestamp(),
      };

      if (isAdminUser) {
        updatePayload.isOriginal = effectivePaid;
        updatePayload.isPaid = effectivePaid;
      } else if (isStoryOrig) {
        updatePayload.isPaid = effectivePaid;
      }

      if (effectivePaid) {
        updatePayload.customChapterPrice = safePrice;
        updatePayload.freeChapters = safeFree;
        updatePayload.buyAllDiscount = safeDiscount;
      }

      await updateDoc(doc(db, "stories", storyId), updatePayload);
      setStPrice(safePrice);
      setStFreeChapters(safeFree);
      setStDiscount(safeDiscount);
      setStatusMsg(
        t("webStorySettingsPricingUpdated", "Story settings and pricing updated.")
      );
    } catch (err) {
      setStatusMsg(
        err instanceof Error
          ? err.message
          : t("studioSaveSettingsFailed", "Failed to save story settings.")
      );
    } finally {
      setSavingSettings(false);
    }
  };

  const handleDeleteEntireStory = async () => {
    if (!canEditPrimarySettings || deletingStory) return;
    const confirmed = window.confirm(
      t(
        "studioDeleteStoryConfirm",
        'Permanently delete "{title}"? This action cannot be undone.',
        { title: stTitle || t("untitled", "Untitled") }
      )
    );
    if (!confirmed) return;
    setDeletingStory(true);
    try {
      await deleteDoc(doc(db, "stories", storyId));
      router.push("/studio");
    } catch (err) {
      setStatusMsg(
        err instanceof Error
          ? err.message
          : t("coAuthorActionFailed", "Action failed.")
      );
      setDeletingStory(false);
    }
  };

  const handleCoverUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user || !canEditPrimarySettings) return;
    const url = await uploadCompressedWebImage({
      file,
      storagePath: `story_covers/${user.uid}_${storyId}_${Date.now()}.jpg`,
      preset: "cover",
    });
    await updateDoc(doc(db, "stories", storyId), {
      coverUrl: url,
      img: url,
      updatedAt: serverTimestamp(),
    });
    setStatusMsg(t("webCoverCompressedUpdated", "Cover compressed and updated!"));
  };

  const handleSearchCoAuthors = async (e: React.FormEvent) => {
    e.preventDefault();
    const raw = coSearch.trim().toLowerCase();
    const cleanHandle = raw.replace(/^@+/, "");
    if (!cleanHandle) return;
    setCoSearching(true);
    try {
      const [byName, byUser, byUserAt] = await Promise.all([
        getDocs(
          query(
            collection(db, "users"),
            orderBy("name_lowercase"),
            where("name_lowercase", ">=", cleanHandle),
            where("name_lowercase", "<=", `${cleanHandle}\uf8ff`),
            limit(8)
          )
        ).catch(() => null),
        getDocs(
          query(
            collection(db, "users"),
            orderBy("username"),
            where("username", ">=", cleanHandle),
            where("username", "<=", `${cleanHandle}\uf8ff`),
            limit(8)
          )
        ).catch(() => null),
        getDocs(
          query(
            collection(db, "users"),
            orderBy("username"),
            where("username", ">=", `@${cleanHandle}`),
            where("username", "<=", `@${cleanHandle}\uf8ff`),
            limit(8)
          )
        ).catch(() => null),
      ]);

      const excluded = new Set<string>([
        ...(user?.uid ? [user.uid] : []),
        ...(primaryAuthorId ? [primaryAuthorId] : []),
        ...coAuthorIds,
        ...pendingInvites.map((inv) => inv.inviteeId),
      ]);

      const merged = new Map<string, { uid: string; name: string; username: string }>();
      for (const snap of [byName, byUser, byUserAt]) {
        if (!snap) continue;
        for (const d of snap.docs) {
          if (excluded.has(d.id) || merged.has(d.id)) continue;
          const x = d.data();
          merged.set(d.id, {
            uid: d.id,
            name: String(x.name || x.username || t("user", "User")),
            username: String(x.username || ""),
          });
        }
      }
      setCoResults(Array.from(merged.values()));
    } finally {
      setCoSearching(false);
    }
  };

  const inviteCoAuthorUser = async (u: { uid: string; name: string }) => {
    if (coBusy) return;
    setCoBusy(true);
    try {
      const fn = httpsCallable<
        { storyId: string; targetUserId: string },
        { success: boolean }
      >(functions, "inviteCoAuthor");
      await fn({ storyId, targetUserId: u.uid });
      setCoResults((prev) => prev.filter((item) => item.uid !== u.uid));
      setCoSearch("");
      setStatusMsg(
        t("coAuthorInviteSent", "Co-author invitation sent to {name}.", {
          name: u.name,
        })
      );
    } catch (err) {
      setStatusMsg(
        err instanceof Error
          ? err.message
          : t("coAuthorInviteFailed", "Failed to send invitation.")
      );
    } finally {
      setCoBusy(false);
    }
  };

  const cancelInvite = async (inviteId: string) => {
    if (coBusy) return;
    setCoBusy(true);
    try {
      const fn = httpsCallable<{ inviteId: string }, { success: boolean }>(
        functions,
        "cancelCoAuthorInvite"
      );
      await fn({ inviteId });
      setStatusMsg(t("coAuthorInviteCancelled", "Invitation cancelled."));
    } catch (err) {
      setStatusMsg(
        err instanceof Error
          ? err.message
          : t("coAuthorActionFailed", "Action failed.")
      );
    } finally {
      setCoBusy(false);
    }
  };

  const removeCoAuthorUser = async (targetUid: string, isSelfLeave = false) => {
    if (coBusy) return;
    const confirmed = window.confirm(
      isSelfLeave
        ? t(
            "coAuthorLeaveConfirm",
            "Are you sure you want to leave this co-authored story?"
          )
        : t(
            "coAuthorRemoveConfirm",
            "Are you sure you want to remove this co-author from the story?"
          )
    );
    if (!confirmed) return;
    setCoBusy(true);
    try {
      const fn = httpsCallable<
        { storyId: string; targetUserId: string },
        { success: boolean }
      >(functions, "removeCoAuthor");
      await fn({ storyId, targetUserId: targetUid });
      if (isSelfLeave) {
        router.push("/studio");
        return;
      }
      setStatusMsg(t("coAuthorRemovedSuccess", "Co-author removed."));
    } catch (err) {
      setStatusMsg(
        err instanceof Error
          ? err.message
          : t("coAuthorActionFailed", "Action failed.")
      );
    } finally {
      setCoBusy(false);
    }
  };

  const isInteractive = storyData?.storyFormat === "interactive";
  const isPublished = storyData?.isPublished === true;
  const scheduledRaw = storyData?.scheduledPublishAt as
    | { toMillis?: () => number }
    | number
    | undefined;
  const scheduledPublishMs =
    scheduledRaw &&
    typeof scheduledRaw === "object" &&
    typeof scheduledRaw.toMillis === "function"
      ? scheduledRaw.toMillis()
      : typeof scheduledRaw === "number"
        ? scheduledRaw
        : 0;
  const isScheduled =
    !isPublished && (storyData?.isScheduled === true || scheduledPublishMs > 0);
  const formattedScheduledTime = scheduledPublishMs
    ? new Intl.DateTimeFormat(undefined, {
        day: "2-digit",
        month: "short",
        year: "numeric",
        hour: "2-digit",
        minute: "2-digit",
      }).format(new Date(scheduledPublishMs))
    : "";
  const stats = (storyData?.stats as Record<string, number>) || {};
  const isAdminUser =
    profile?.role === "admin" || profile?.isAdmin === true;
  const primaryAuthorId = String(storyData?.authorId || "");
  const coAuthorIds = parseCoAuthorIds(storyData?.coAuthorIds);
  const isPrimaryAuthor = Boolean(user && primaryAuthorId === user.uid);
  const isCoAuthor = Boolean(
    user && !isPrimaryAuthor && coAuthorIds.includes(user.uid)
  );
  const canEditPrimarySettings = isPrimaryAuthor || isAdminUser;
  const authorsRoster = getStoryAuthorsRoster({
    authorId: primaryAuthorId,
    authorName: String(storyData?.authorName || ""),
    authorImage: String(storyData?.authorImage || ""),
    coAuthorIds,
    coAuthorNames: storyData?.coAuthorNames as
      | Record<string, string>
      | string[]
      | undefined,
    coAuthorColors: storyData?.coAuthorColors as
      | Record<string, string>
      | undefined,
    coAuthorList: storyData?.coAuthorList as
      | Array<{ uid: string; name: string; photoUrl?: string; color?: string }>
      | undefined,
  });
  const handleReorderChapterTo = async (fromIdx: number, toIdx: number) => {
    if (
      fromIdx === toIdx ||
      fromIdx < 0 ||
      toIdx < 0 ||
      fromIdx >= chapters.length ||
      toIdx >= chapters.length ||
      reorderingChaps
    ) {
      return;
    }
    setReorderingChaps(true);
    try {
      const nextOrder = [...chapters];
      const [moved] = nextOrder.splice(fromIdx, 1);
      nextOrder.splice(toIdx, 0, moved);
      const batch = writeBatch(db);
      nextOrder.forEach((c, i) => {
        batch.update(doc(db, "stories", storyId, "chapters", c.id), {
          index: i,
          order: i,
          updatedAt: serverTimestamp(),
        });
      });
      await batch.commit();
      setStatusMsg(t("ecoV2StudioReorderChapters", "Chapters reordered."));
    } finally {
      setReorderingChaps(false);
      setDraggedChapIdx(null);
      setDragOverChapIdx(null);
    }
  };

  const handleMoveChapter = async (idx: number, direction: -1 | 1) => {
    await handleReorderChapterTo(idx, idx + direction);
  };

  const myAuthorEntry = authorsRoster.find((a) => a.uid === user?.uid);
  const storyCoverUrl = String(storyData?.coverUrl || storyData?.cover || "").trim();
  const isAuthorizedForStudio =
    !storyData ||
    !user ||
    String(storyData.authorId || "") === user.uid ||
    coAuthorIds.includes(user.uid) ||
    profile?.role === "admin" ||
    profile?.isAdmin === true;

  if (storyData && user && !isAuthorizedForStudio) {
    return (
      <div className="mx-auto max-w-xl px-4 py-20 text-center space-y-4">
        <div className="folio-bento p-8 space-y-3">
          <ShieldAlert className="h-10 w-10 text-coral mx-auto" />
          <h1 className="folio-display text-2xl font-bold">
            {t("adminV2NoRoleAccess", "Access Restricted")}
          </h1>
          <Link prefetch={false} href="/studio" className="folio-btn folio-btn-coral !text-xs inline-flex">
            {t("webStudioHomeLink", "Studio Home")}
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-6 sm:px-6 lg:px-8 space-y-6">
      {/* Cinematic Nocturnal Literary Studio Header */}
      <div className="relative overflow-hidden rounded-[24px] border border-coral/30 bg-[#0E1017] text-[#FAF7F2] p-5 sm:p-6 shadow-xl">
        {storyCoverUrl && (
          <img
            src={storyCoverUrl}
            alt=""
            aria-hidden="true"
            className="pointer-events-none absolute inset-0 h-full w-full object-cover opacity-20 blur-2xl scale-110"
          />
        )}
        <div className="pointer-events-none absolute inset-0 bg-gradient-to-r from-[#0E1017]/95 via-[#0E1017]/85 to-[#0E1017]/75" />
        <div className="relative flex flex-wrap items-center justify-between gap-5">
          <div className="flex items-center gap-4 min-w-0 flex-1">
            {storyCoverUrl && (
              <img
                src={storyCoverUrl}
                alt={String(storyData?.title || "")}
                className="hidden sm:block h-24 w-16 rounded-[12px] object-cover border border-white/15 shadow-lg shrink-0"
              />
            )}
            <div className="space-y-1.5 min-w-0">
              <Link
                prefetch={false}
                href="/studio"
                className="text-xs font-semibold text-[#B2B7C4] hover:text-coral inline-flex items-center gap-1"
              >
                <ArrowLeft className="h-3.5 w-3.5" />
                <span>{t("webStudioHomeLink", "Studio Home")}</span>
              </Link>
              <h1 className="folio-display text-2xl sm:text-3xl font-bold text-[#FAF7F2] truncate">
                {storyData ? getStoryTitleDisplay(String(storyData.title || ""), t) : t("loading", "Loading...")}
              </h1>
              <div className="flex flex-wrap items-center gap-2">
                {isScheduled ? (
                  <span className="inline-flex items-center gap-1 rounded-[6px] bg-amber-500/20 border border-amber-500/40 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-amber-300">
                    <CalendarClock className="h-3 w-3" />
                    {t("studioBadgeScheduledUpper", "SCHEDULED")}
                  </span>
                ) : (
                  <span className={`inline-flex items-center rounded-[6px] px-2.5 py-0.5 folio-mono text-[10px] font-bold border ${isPublished ? "bg-emerald-500/20 border-emerald-500/40 text-emerald-300" : "bg-white/10 border-white/15 text-[#B2B7C4]"}`}>
                    {isPublished ? t("webBadgePublishedUpper", "PUBLISHED") : t("webBadgeDraftUpper", "DRAFT")}
                  </span>
                )}
                {isAudioBook && (
                  <span className="inline-flex items-center gap-1 rounded-[6px] bg-coral/20 border border-coral/40 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-coral">
                    <Headphones className="h-3 w-3" />
                    {t("webAudioBadge", "AUDIO")}
                  </span>
                )}
                {coAuthorIds.length > 0 && (
                  <span className="inline-flex items-center gap-1 rounded-[6px] bg-blue-600/80 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-white">
                    <Users className="h-3 w-3" /> {t("coAuthorBadgeUpper", "CO-AUTHORED")}
                  </span>
                )}
                {isInteractive && (
                  <span className="inline-flex items-center gap-1 rounded-[6px] bg-coral/25 border border-coral/45 px-2.5 py-0.5 folio-mono text-[10px] font-bold text-coral">
                    <GitBranch className="h-3 w-3" /> {t("webInteractiveUpper", "INTERACTIVE")}
                  </span>
                )}
                <span className="folio-mono text-[11px] text-[#B2B7C4]">
                  {formatCompactNumber(stats.views || 0)} {t("views", "reads").toLowerCase()} ·{" "}
                  {chapters.length} {t("chapters", "ch").toLowerCase()} ·{" "}
                  {formatCompactNumber(stats.totalWords || 0)} {t("words", "words").toLowerCase()}
                </span>
              </div>
              {authorsRoster.length > 1 && (
                <div className="flex flex-wrap items-center gap-1.5 pt-0.5">
                  {authorsRoster.map((a) => (
                    <span
                      key={a.uid}
                      className="inline-flex items-center gap-1.5 rounded-full border px-2.5 py-0.5 text-[10.5px] font-bold"
                      style={{
                        borderColor: hexToRgba(a.color, 0.55),
                        backgroundColor: hexToRgba(a.color, 0.16),
                        color: "#FAF7F2",
                      }}
                    >
                      <span
                        className="h-2 w-2 rounded-full"
                        style={{ backgroundColor: a.color }}
                      />
                      <span>{a.name}</span>
                    </span>
                  ))}
                </div>
              )}
            </div>
          </div>

          <div className="flex flex-wrap gap-2">
            <Link prefetch={false} href={`/story/${storyId}`} className="inline-flex items-center gap-1.5 rounded-[12px] border border-white/15 bg-white/8 px-3.5 py-2 text-xs font-bold text-[#FAF7F2] hover:border-coral transition-colors">
              <Eye className="h-3.5 w-3.5 text-coral" />
              <span>{t("webReaderPageLink", "Reader Page")}</span>
            </Link>
            {canEditPrimarySettings && !isPublished && (
              <button
                type="button"
                onClick={openScheduleModal}
                className="inline-flex items-center gap-1.5 rounded-[12px] border border-amber-500/45 bg-amber-500/15 px-3.5 py-2 text-xs font-bold text-amber-300 hover:bg-amber-500/25 transition-colors cursor-pointer"
              >
                <CalendarClock className="h-3.5 w-3.5" />
                <span>
                  {isScheduled
                    ? t("studioScheduleEditBtn", "Reschedule")
                    : t("studioSchedulePublish", "Publish Later")}
                </span>
              </button>
            )}
            {canEditPrimarySettings && (
              <button
                type="button"
                onClick={togglePublishStory}
                className="inline-flex items-center gap-1.5 rounded-[12px] bg-coral px-4 py-2 text-xs font-bold text-[#FAF7F2] hover:opacity-90 transition-opacity cursor-pointer"
              >
                <CheckCircle2 className="h-3.5 w-3.5" />
                <span>
                  {isPublished
                    ? t("webUnpublishToDraftBtn", "Move to Draft")
                    : t("webPublishStoryBtn", "Publish Story")}
                </span>
              </button>
            )}
          </div>
        </div>
      </div>

      {isScheduled && formattedScheduledTime && (
        <div className="folio-bento border-amber-500/40 bg-amber-500/8 p-4 flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2.5 text-sm font-semibold text-amber-700 dark:text-amber-300">
            <CalendarClock className="h-4.5 w-4.5 shrink-0" />
            <span>
              {t("studioScheduledForLabel", "Scheduled for {date}", {
                date: formattedScheduledTime,
              })}
            </span>
          </div>
          {canEditPrimarySettings && (
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={openScheduleModal}
                className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
              >
                {t("studioScheduleEditBtn", "Reschedule")}
              </button>
              <button
                type="button"
                onClick={handleCancelSchedule}
                disabled={savingSchedule}
                className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer text-[var(--status-danger)]"
              >
                {t("studioScheduleCancelBtn", "Cancel Schedule")}
              </button>
            </div>
          )}
        </div>
      )}

      {scheduleModalOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/55 backdrop-blur-xs p-4"
          onClick={() => setScheduleModalOpen(false)}
        >
          <div
            className="folio-bento w-full max-w-md p-6 space-y-4 shadow-2xl"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <CalendarClock className="h-5 w-5 text-amber-500" />
                <h2 className="folio-display text-lg font-bold">
                  {t("studioScheduleTitle", "Schedule Publication")}
                </h2>
              </div>
              <button
                type="button"
                onClick={() => setScheduleModalOpen(false)}
                className="text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-xs text-ink-secondary leading-relaxed">
              {t(
                "studioScheduleDesc",
                "Choose a future date and time to automatically publish this story."
              )}
            </p>
            <div className="space-y-1.5">
              <label className="block text-xs font-semibold text-ink-primary">
                {t("studioScheduleDateTimeLabel", "Publish Date & Time")}
              </label>
              <input
                type="datetime-local"
                value={scheduleDateInput}
                onChange={(e) => setScheduleDateInput(e.target.value)}
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm text-ink-primary outline-none focus:border-coral"
              />
            </div>
            <div className="flex flex-wrap items-center justify-end gap-2 pt-2">
              {isScheduled && (
                <button
                  type="button"
                  onClick={handleCancelSchedule}
                  disabled={savingSchedule}
                  className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs text-[var(--status-danger)] mr-auto"
                >
                  {t("studioScheduleCancelBtn", "Cancel Schedule")}
                </button>
              )}
              <button
                type="button"
                onClick={() => setScheduleModalOpen(false)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                onClick={handleSaveSchedule}
                disabled={savingSchedule}
                className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
              >
                <CalendarClock className="h-3.5 w-3.5" />
                <span>{t("studioScheduleConfirmBtn", "Schedule Publish")}</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {statusMsg && (
        <div className="folio-bento p-3.5 text-sm font-semibold text-coral">{statusMsg}</div>
      )}

      {/* Dashboard Tabs */}
      <div className="flex flex-wrap gap-2">
        {[
          {
            k: "chapters",
            l: isInteractive
              ? `${t("webNodesTab", "Nodes")} (${chapters.length})`
              : `${t("webChaptersTab", "Chapters")} (${chapters.length})`,
            i: BookOpen,
          },
          { k: "world", l: t("webStoryWorldTab", "Story World"), i: Compass },
          { k: "collaborators", l: t("webCoAuthorsTab", "Co-Authors"), i: Users },
          { k: "quiz", l: t("webCharacterQuizTab", "Character Quiz"), i: HelpCircle },
          { k: "analytics", l: t("webAnalyticsTab", "Analytics"), i: BarChart3 },
          { k: "settings", l: t("webSettingsPricingTab", "Settings & Pricing"), i: Edit3 },
        ].map((item) => {
          const Icon = item.i;
          return (
            <button
              key={item.k}
              type="button"
              onClick={() => setTab(item.k as typeof tab)}
              className={`folio-btn !py-2 !px-3.5 !text-xs ${
                tab === item.k ? "folio-btn-coral" : "folio-btn-outline"
              }`}
            >
              <Icon className="h-3.5 w-3.5" />
              <span>{item.l}</span>
            </button>
          );
        })}
      </div>

      {/* TAB 1: CHAPTERS & WRITER EDITOR */}
      {tab === "chapters" && (
        <div className="space-y-5">
          {editingId ? (
            <form onSubmit={handleSaveChapter} className="folio-bento p-6 space-y-4">
              <div className="flex items-center justify-between">
                <h2 className="folio-display text-xl font-bold">
                  {editingId === "__new__"
                    ? t("webNewChapterNodeHeading", "New Chapter / Node")
                    : t("webEditChapterHeading", "Edit Chapter")}
                </h2>
                <button
                  type="button"
                  onClick={() => setEditingId(null)}
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                >
                  {t("webBackToListBtn", "Back to List")}
                </button>
              </div>

              <input
                type="text"
                required
                value={edTitle}
                onChange={(e) => setEdTitle(e.target.value)}
                placeholder={t("webChapterTitlePlaceholder", "Chapter title")}
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-4 text-base font-bold"
              />

              {/* Prominent Nocturnal Literary Audio Studio Panel inside Chapter Editor for Audio Stories */}
              {isAudioBook && (
                <div className="rounded-[18px] border border-[#F97316]/40 bg-[#0E1017] p-4 sm:p-5 text-[#FAF7F2] shadow-lg space-y-3">
                  <div className="flex flex-wrap items-center justify-between gap-3">
                    <div className="flex items-start gap-3 min-w-0">
                      <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-[#F97316]/15 border border-[#F97316]/35 text-[#F97316]">
                        <Headphones className="h-5 w-5" />
                      </div>
                      <div className="min-w-0">
                        <div className="folio-mono text-[10px] font-bold uppercase tracking-widest text-[#F97316]">
                          CODEX {t("audioV2StudioTitle", "Audio Studio")}
                        </div>
                        <h3 className="text-sm sm:text-base font-bold text-[#FAF7F2]">
                          {t("audioV2OpenAudioStudio", "Audio Studio")} — {t("audioV2StepRecord", "Record")} &amp; {t("audioV2ImportAudio", "Import Audio")}
                        </h3>
                        <p className="text-xs text-[#FAF7F2]/65 mt-0.5">
                          {t(
                            "audioV2ImportAudioHint",
                            "MP3, M4A, WAV, OGG — edit & master before publishing"
                          )}
                        </p>
                      </div>
                    </div>
                    <button
                      type="button"
                      disabled={uploadingVoiceNote}
                      onClick={() => openAudioStudioForNewOrEditor("narration")}
                      className="folio-btn folio-btn-coral !py-2.5 !px-4 !text-xs cursor-pointer shrink-0"
                    >
                      <Headphones className="h-4 w-4" />
                      <span>{t("audioV2OpenAudioStudio", "Audio Studio")}</span>
                    </button>
                  </div>
                  {(() => {
                    const existingCh =
                      editingId && editingId !== "__new__"
                        ? chapters.find((c) => c.id === editingId)
                        : null;
                    return existingCh?.audioUrl ? (
                      <audio
                        controls
                        src={existingCh.audioUrl}
                        className="w-full h-9"
                      />
                    ) : null;
                  })()}
                </div>
              )}

              {authorsRoster.length > 1 && myAuthorEntry && (
                <div
                  className="flex flex-wrap items-center justify-between gap-2 rounded-[12px] border px-3.5 py-2.5 text-xs"
                  style={{
                    borderColor: hexToRgba(myAuthorEntry.color, 0.35),
                    backgroundColor: hexToRgba(myAuthorEntry.color, 0.08),
                  }}
                >
                  <div className="flex items-center gap-2">
                    <Palette
                      className="h-4 w-4 shrink-0"
                      style={{ color: myAuthorEntry.color }}
                    />
                    <span className="font-semibold text-ink-primary">
                      {t("coAuthorYourPenColor", "Your pen color:")}{" "}
                      <span
                        className="font-bold"
                        style={{ color: myAuthorEntry.color }}
                      >
                        {myAuthorEntry.name}
                      </span>
                    </span>
                  </div>
                  <span className="text-[11px] text-ink-secondary">
                    {t(
                      "coAuthorPenColorHint",
                      "Paragraphs you write or edit appear to readers in your author color."
                    )}
                  </span>
                </div>
              )}

              {recoverableDraft && (
                <div className="rounded-[12px] border border-amber-500/40 bg-amber-500/10 p-3 flex flex-wrap items-center justify-between gap-2 text-xs">
                  <span>{t("webUnsavedLocalDraftFound", "Unsaved local draft found for this chapter.")}</span>
                  <div className="flex gap-2">
                    <button
                      type="button"
                      onClick={() => {
                        setEdTitle(recoverableDraft.title);
                        setEdContent(recoverableDraft.content);
                        setRecoverableDraft(null);
                      }}
                      className="folio-btn folio-btn-coral !py-1 !px-2.5 !text-[11px]"
                    >
                      <RotateCcw className="h-3 w-3" />
                      <span>{t("webRestoreDraftBtn", "Restore Draft")}</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => setRecoverableDraft(null)}
                      className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px]"
                    >
                      {t("dismiss", "Dismiss")}
                    </button>
                  </div>
                </div>
              )}

              {/* Rich Formatting Toolbar & Version History */}
              <div className="flex flex-wrap items-center justify-between gap-2 rounded-[12px] border border-border-subtle bg-canvas px-3 py-2">
                <div className="flex flex-wrap items-center gap-1">
                  <button
                    type="button"
                    onClick={() => applyMarkdownFormat("**", "**")}
                    className="rounded-[8px] px-2 py-1 text-xs font-bold hover:bg-card cursor-pointer"
                    title={t("bold", "Bold")}
                  >
                    <Bold className="h-3.5 w-3.5" />
                  </button>
                  <button
                    type="button"
                    onClick={() => applyMarkdownFormat("*", "*")}
                    className="rounded-[8px] px-2 py-1 text-xs italic hover:bg-card cursor-pointer"
                    title={t("italic", "Italic")}
                  >
                    <Italic className="h-3.5 w-3.5" />
                  </button>
                  <button
                    type="button"
                    onClick={() => applyMarkdownFormat("\n## ", "")}
                    className="rounded-[8px] px-2 py-1 text-xs font-bold hover:bg-card cursor-pointer"
                    title={t("heading", "Heading")}
                  >
                    <Heading2 className="h-3.5 w-3.5" />
                  </button>
                  <button
                    type="button"
                    onClick={() => applyMarkdownFormat("\n> ", "")}
                    className="rounded-[8px] px-2 py-1 text-xs hover:bg-card cursor-pointer"
                    title={t("quote", "Quote")}
                  >
                    <Quote className="h-3.5 w-3.5" />
                  </button>
                  <button
                    type="button"
                    onClick={() => applyMarkdownFormat("\n\n---\n\n", "")}
                    className="rounded-[8px] px-2 py-1 text-xs hover:bg-card cursor-pointer"
                    title={t("webSceneBreak", "Scene Break")}
                  >
                    <Minus className="h-3.5 w-3.5" />
                  </button>
                </div>
                <div className="flex items-center gap-2 text-[11px] text-ink-muted">
                  <span>{edContent.trim().split(/\s+/).filter(Boolean).length} {t("words", "words")}</span>
                  {draftStatus && <span className="text-petrol font-semibold">{draftStatus}</span>}
                  {editingId !== "__new__" && (
                    <button
                      type="button"
                      onClick={openVersionsHistory}
                      className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px]"
                    >
                      <History className="h-3 w-3" />
                      <span>{t("webVersionHistoryBtn", "Versions")}</span>
                    </button>
                  )}
                </div>
              </div>

              {versionsOpen && (
                <div className="rounded-[12px] border border-border-subtle bg-canvas p-3 space-y-2 max-h-56 overflow-y-auto">
                  <div className="flex items-center justify-between text-xs font-bold">
                    <span>{t("webVersionHistoryTitle", "Saved Chapter Snapshots")}</span>
                    {loadingVersions && <span className="text-ink-muted">{t("loading", "Loading...")}</span>}
                  </div>
                  {!loadingVersions && versionsList.length === 0 ? (
                    <p className="text-xs text-ink-muted">
                      {t("webNoSavedVersionsYet", "No previous snapshots saved yet.")}
                    </p>
                  ) : (
                    versionsList.map((v) => (
                      <div
                        key={v.id}
                        className="flex items-center justify-between gap-2 rounded-[8px] bg-card border border-border-subtle p-2 text-xs"
                      >
                        <div className="min-w-0">
                          <div className="font-semibold truncate">{v.title}</div>
                          <div className="folio-mono text-[10px] text-ink-muted">
                            {v.createdAtMs ? new Date(v.createdAtMs).toLocaleString() : ""} · {v.content.split(/\s+/).filter(Boolean).length} {t("words", "words")}
                          </div>
                        </div>
                        <button
                          type="button"
                          onClick={() => {
                            setEdTitle(v.title);
                            setEdContent(v.content);
                            setVersionsOpen(false);
                          }}
                          className="folio-btn folio-btn-outline !py-1 !px-2 !text-[11px] shrink-0"
                        >
                          <RotateCcw className="h-3 w-3" />
                          <span>{t("webRestoreDraftBtn", "Restore")}</span>
                        </button>
                      </div>
                    ))
                  )}
                </div>
              )}

              <textarea
                ref={textareaRef}
                rows={16}
                value={edContent}
                onChange={(e) => setEdContent(e.target.value)}
                placeholder={t("webChapterContentPlaceholder", "Write your chapter text here...")}
                className="w-full rounded-[14px] border border-border-subtle bg-canvas p-4 font-serif text-base leading-relaxed focus:border-coral focus:outline-none"
              />

              <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                <input
                  type="text"
                  value={pollQuestion}
                  onChange={(e) => setPollQuestion(e.target.value)}
                  placeholder={t("webOptionalPollQuestion", "Optional Chapter Poll Question")}
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <input
                  type="text"
                  value={pollOptions}
                  onChange={(e) => setPollOptions(e.target.value)}
                  placeholder={t("webOptionalPollOptions", "Options (comma-separated: Yes, No)")}
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
              </div>

              {isInteractive && (
                <div className="rounded-[16px] border border-border-subtle bg-canvas p-4 sm:p-5 space-y-4">
                  {/* 1. Intuitive 3-Way Scene Role Selector */}
                  <div className="space-y-2">
                    <div className="text-xs font-bold text-ink-secondary">
                      {t("interactiveV2SceneTypeLabel", "Scene Role")}
                    </div>
                    <div className="grid grid-cols-3 gap-2">
                      {(
                        [
                          {
                            id: "start",
                            label: `🚀 ${t("interactiveV2RoleStart", "Start")}`,
                            active: edIsRoot && !edIsEndNode,
                            onClick: () => {
                              setEdIsRoot(true);
                              setEdIsEndNode(false);
                            },
                          },
                          {
                            id: "scene",
                            label: `📖 ${t("interactiveV2RoleScene", "Scene")}`,
                            active: !edIsRoot && !edIsEndNode,
                            onClick: () => {
                              setEdIsRoot(false);
                              setEdIsEndNode(false);
                            },
                          },
                          {
                            id: "ending",
                            label: `🏁 ${t("interactiveV2RoleEnding", "Ending")}`,
                            active: edIsEndNode,
                            onClick: () => {
                              setEdIsRoot(false);
                              setEdIsEndNode(true);
                            },
                          },
                        ] as const
                      ).map((role) => (
                        <button
                          key={role.id}
                          type="button"
                          onClick={role.onClick}
                          className={`rounded-[12px] border py-2.5 px-3 text-xs font-bold transition-colors cursor-pointer ${
                            role.active
                              ? "border-[var(--signal-coral)] bg-[var(--signal-coral)] text-white"
                              : "border-border-subtle bg-card text-ink-secondary hover:text-ink-primary"
                          }`}
                        >
                          {role.label}
                        </button>
                      ))}
                    </div>
                  </div>

                  {/* 2A. Ending Tone Selector (only for Ending scenes) */}
                  {edIsEndNode ? (
                    <div className="space-y-2 pt-1">
                      <div className="text-xs font-bold text-ink-secondary">
                        {t("interactiveV2EndingToneLabel", "Ending Type")}
                      </div>
                      <div className="grid grid-cols-2 sm:grid-cols-4 gap-2">
                        {(
                          [
                            {
                              id: "good" as const,
                              label: `✨ ${t("interactiveV2EndingGood", "Good Ending")}`,
                            },
                            {
                              id: "bad" as const,
                              label: `💀 ${t("interactiveV2EndingBad", "Dark Ending")}`,
                            },
                            {
                              id: "secret" as const,
                              label: `🔮 ${t("interactiveV2EndingSecret", "Secret Ending")}`,
                            },
                            {
                              id: "neutral" as const,
                              label: `🏁 ${t("interactiveV2EndingNeutral", "Classic Ending")}`,
                            },
                          ] as const
                        ).map((tone) => (
                          <button
                            key={tone.id}
                            type="button"
                            onClick={() => setEdEndingType(tone.id)}
                            className={`rounded-[10px] border py-2 px-2.5 text-xs font-semibold transition-colors cursor-pointer ${
                              edEndingType === tone.id
                                ? "border-[var(--petrol-teal)] bg-[var(--petrol-teal)]/15 text-petrol"
                                : "border-border-subtle bg-card text-ink-secondary hover:text-ink-primary"
                            }`}
                          >
                            {tone.label}
                          </button>
                        ))}
                      </div>
                    </div>
                  ) : (
                    /* 2B. Reader Choices (Up to 4: A, B, C, D) */
                    <div className="space-y-3 pt-1">
                      <div className="flex flex-wrap items-center justify-between gap-2">
                        <div>
                          <div className="text-xs font-bold text-ink-primary">
                            {t("webInteractiveBranchOptions", "Reader Choices")} ({edOptions.length}/4)
                          </div>
                          <div className="text-[11px] text-ink-muted">
                            {t("interactiveV2MaxFourChoices", "Up to 4 choices per scene")}
                          </div>
                        </div>
                        {edOptions.length < 4 && (
                          <button
                            type="button"
                            onClick={() =>
                              setEdOptions((prev) => [
                                ...prev,
                                { id: `opt_${Date.now()}`, text: "", targetNodeId: "" },
                              ])
                            }
                            className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                          >
                            <Plus className="h-3.5 w-3.5" />
                            <span>{t("webAddChoiceBtn", "Add Choice")}</span>
                          </button>
                        )}
                      </div>

                      {edOptions.length === 0 ? (
                        <div className="rounded-[12px] border border-dashed border-border-subtle bg-card p-4 text-center text-xs text-ink-muted">
                          {t(
                            "webNoChoicesAssigned",
                            "Add choices below so readers can decide what happens next, or mark this scene as an Ending above."
                          )}
                        </div>
                      ) : (
                        <div className="space-y-2.5">
                          {edOptions.map((opt, idx) => {
                            const letter = ["A", "B", "C", "D"][idx] || String(idx + 1);
                            const linkedTarget = opt.targetNodeId
                              ? chapters.find((c) => c.id === opt.targetNodeId)
                              : null;
                            return (
                              <div
                                key={opt.id}
                                className="rounded-[12px] border border-border-subtle bg-card p-3 space-y-2"
                              >
                                <div className="flex items-center gap-2">
                                  <span className="inline-flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-[var(--contrast-block)] text-[var(--contrast-ink)] font-mono text-xs font-bold">
                                    {letter}
                                  </span>
                                  <input
                                    type="text"
                                    value={opt.text}
                                    onChange={(e) =>
                                      setEdOptions((prev) =>
                                        prev.map((x, i) =>
                                          i === idx ? { ...x, text: e.target.value } : x
                                        )
                                      )
                                    }
                                    placeholder={t(
                                      "webChoiceTextExample",
                                      "Choice text (e.g., Open the secret door)"
                                    )}
                                    className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs font-semibold"
                                  />
                                  <button
                                    type="button"
                                    onClick={() =>
                                      setEdOptions((prev) => prev.filter((_, i) => i !== idx))
                                    }
                                    className="p-1.5 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                                  >
                                    <Trash2 className="h-4 w-4" />
                                  </button>
                                </div>

                                <div className="flex flex-wrap items-center gap-2 pl-9">
                                  <select
                                    value={opt.targetNodeId}
                                    onChange={(e) =>
                                      setEdOptions((prev) =>
                                        prev.map((x, i) =>
                                          i === idx
                                            ? { ...x, targetNodeId: e.target.value }
                                            : x
                                        )
                                      )
                                    }
                                    className="h-8 flex-1 min-w-[180px] rounded-[8px] border border-border-subtle bg-canvas px-2 text-xs"
                                  >
                                    <option value="">
                                      {t("interactiveV2LinkExistingScene", "Link existing scene...")}
                                    </option>
                                    {chapters
                                      .filter((c) => c.id !== editingId)
                                      .map((c, cIdx) => (
                                        <option key={c.id} value={c.id}>
                                          {getChapterTitleDisplay(c.title, cIdx, t)}
                                        </option>
                                      ))}
                                  </select>
                                  {linkedTarget ? (
                                    <button
                                      type="button"
                                      onClick={() => openEditChapter(linkedTarget)}
                                      className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px] cursor-pointer"
                                    >
                                      <span>
                                        {t("interactiveV2OpenLinkedScene", "Open Scene")} →
                                      </span>
                                    </button>
                                  ) : (
                                    <button
                                      type="button"
                                      onClick={() => handleCreateTargetFromEditorOption(idx)}
                                      className="folio-btn folio-btn-outline !border-coral/45 !text-coral !py-1 !px-2.5 !text-[11px] cursor-pointer"
                                    >
                                      <Plus className="h-3 w-3" />
                                      <span>
                                        {t("interactiveV2CreateAndWriteNext", "Create & Link Scene")}
                                      </span>
                                    </button>
                                  )}
                                </div>
                              </div>
                            );
                          })}
                        </div>
                      )}
                    </div>
                  )}
                </div>
              )}

              {/* Author Voice Note (always stays chapter-level Author Voice Note, never converts book to audiobook) */}
              <div className="rounded-[14px] border border-coral/30 bg-canvas p-4 space-y-3">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div>
                    <div className="text-xs font-bold flex items-center gap-1.5 text-coral">
                      <Mic className="h-3.5 w-3.5" />
                      <span>{t("webAuthorVoiceNoteTitle", "Author's Voice Note")}</span>
                    </div>
                    <p className="text-[11px] text-ink-muted mt-0.5">
                      {t(
                        "webAudioModeOnlyNotice",
                        "Recording adds an Author Voice Note only (readers listen inside the chapter without converting the book into an audiobook)."
                      )}
                    </p>
                  </div>
                  <div className="flex flex-wrap items-center gap-2">
                    {!isAudioBook && (
                      <button
                        type="button"
                        disabled={uploadingVoiceNote}
                        onClick={() => openAudioStudioForNewOrEditor("narration")}
                        className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                      >
                        <Headphones className="h-3.5 w-3.5" />
                        <span>{t("audioStory", "Chapter Narration")}</span>
                      </button>
                    )}
                    <button
                      type="button"
                      disabled={uploadingVoiceNote}
                      onClick={() => openAudioStudioForNewOrEditor("voiceNote")}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                    >
                      <Headphones className="h-3.5 w-3.5 text-coral" />
                      <span>{t("audioV2OpenAudioStudio", "Audio Studio")}</span>
                    </button>
                    <button
                      type="button"
                      disabled={uploadingVoiceNote}
                      onClick={() =>
                        toggleMicRecording(editingId, {
                          forceVoiceNote: true,
                          isEditor: true,
                        })
                      }
                      className={`folio-btn !py-1.5 !px-3 !text-xs ${
                        recordingCid === "__editor__"
                          ? "folio-btn-coral"
                          : "folio-btn-outline"
                      }`}
                    >
                      <Mic className="h-3.5 w-3.5" />
                      <span>
                        {recordingCid === "__editor__"
                          ? `${t("webStopAndSaveVoiceNoteBtn", "Stop & Save Note")} (${formatRecDuration(recordingSeconds)})`
                          : t("webRecordVoiceNoteBtn", "Record Voice Note")}
                      </span>
                    </button>
                    <label className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer">
                      <Mic className="h-3.5 w-3.5 text-petrol" />
                      <span>{t("webUploadVoiceNoteBtn", "Upload Voice Note")}</span>
                      <input
                        type="file"
                        accept="audio/*"
                        disabled={uploadingVoiceNote}
                        onChange={(e) =>
                          handleAudioUpload(editingId, e, {
                            forceVoiceNote: true,
                            isEditor: true,
                          })
                        }
                        className="sr-only"
                      />
                    </label>
                    {edAuthorNoteAudioUrl && (
                      <button
                        type="button"
                        onClick={() => handleRemoveVoiceNote(editingId, true)}
                        className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs !text-[var(--status-danger)]"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                        <span>{t("webRemoveVoiceNoteBtn", "Remove Voice Note")}</span>
                      </button>
                    )}
                  </div>
                </div>
                {recordingCid === "__editor__" && (
                  <div className="space-y-1.5 pt-1">
                    <div className="flex items-center justify-between text-[11px] folio-mono">
                      <span className="text-coral font-bold flex items-center gap-1.5">
                        <span className="h-2 w-2 rounded-full bg-red-500 animate-pulse" />
                        {t("audioV2InputLevel", "Input Level")}
                      </span>
                      <span className="text-ink-muted">
                        {Math.round(recMicLevel * 100)}%
                      </span>
                    </div>
                    <div className="h-2 w-full rounded-full bg-elevated overflow-hidden border border-border-subtle">
                      <div
                        style={{ width: `${Math.max(2, Math.round(recMicLevel * 100))}%` }}
                        className={`h-full transition-all duration-75 ${
                          recMicLevel > 0.12 ? "bg-emerald-500" : "bg-[var(--signal-coral)]"
                        }`}
                      />
                    </div>
                    {recordingSeconds >= 2 && recPeakSeenRef.current < 0.001 && (
                      <p className="text-[11px] text-amber-500 font-semibold">
                        {t(
                          "audioV2SilentMicWarning",
                          "No sound detected from this microphone. Try switching to another Microphone in Audio Studio or check your system mic."
                        )}
                      </p>
                    )}
                  </div>
                )}
                {edAuthorNoteAudioUrl && (
                  <audio
                    key={edAuthorNoteAudioUrl}
                    controls
                    preload="metadata"
                    src={edAuthorNoteAudioUrl}
                    className="w-full h-9"
                  />
                )}
              </div>

              <div className="flex flex-wrap items-center justify-between gap-4 pt-2">
                <div className="flex flex-wrap gap-4 text-xs font-semibold">
                  <label className="flex items-center gap-2 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={edPublished}
                      onChange={(e) => setEdPublished(e.target.checked)}
                    />
                    <span>{t("publish", "Publish")}</span>
                  </label>
                  <label className="flex items-center gap-2 cursor-pointer text-amber-600">
                    <input
                      type="checkbox"
                      checked={edIsPremiumOnly}
                      onChange={(e) => setEdIsPremiumOnly(e.target.checked)}
                    />
                    <Crown className="h-3.5 w-3.5" />
                    <span>{t("webVipProOnlyLabel", "CODEX PRO Early Access")}</span>
                  </label>
                </div>

                <button
                  type="submit"
                  disabled={savingChapter}
                  className="folio-btn folio-btn-coral"
                >
                  <Save className="h-4 w-4" />
                  <span>{savingChapter ? t("saving", "Saving...") : t("save", "Save")}</span>
                </button>
              </div>
            </form>
          ) : (
            <div className="space-y-5">
              {isInteractive && (
                <StudioBranchingRoadmap
                  chapters={chapters}
                  onSelectChapter={(cid) => {
                    const target = chapters.find((c) => c.id === cid);
                    if (target) openEditChapter(target);
                  }}
                  onCreateNewScene={startNewChapter}
                  onCreateLinkedScene={handleCreateLinkedScene}
                  onSetRootScene={handleSetRootScene}
                  onDeleteScene={handleDeleteChapter}
                  onGenerateQuickStarter={generateQuickStarter}
                  onGenerateBinaryTemplate={generateBinaryTemplate}
                  generatingTemplate={generatingTemplate}
                />
              )}
              {isAudioBook && (
                <div className="rounded-[20px] border border-[#F97316]/40 bg-[#0E1017] p-5 text-[#FAF7F2] shadow-lg flex flex-wrap items-center justify-between gap-4">
                  <div className="flex items-start gap-3.5 min-w-0">
                    <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl bg-[#F97316]/15 border border-[#F97316]/35 text-[#F97316]">
                      <Headphones className="h-6 w-6" />
                    </div>
                    <div className="min-w-0">
                      <div className="folio-mono text-[10px] font-bold uppercase tracking-widest text-[#F97316]">
                        CODEX {t("audioV2StudioTitle", "Audio Studio")}
                      </div>
                      <h3 className="folio-display text-lg font-bold text-[#FAF7F2]">
                        {t("audioV2StepRecord", "Record")} · {t("audioV2ImportAudio", "Import Audio")} · {t("audioV2StepMaster", "Studio Mix")}
                      </h3>
                      <p className="text-xs text-[#FAF7F2]/70 mt-0.5">
                        {t(
                          "audioV2ImportAudioHint",
                          "MP3, M4A, WAV, OGG — edit & master before publishing"
                        )}
                      </p>
                    </div>
                  </div>
                  <button
                    type="button"
                    disabled={uploadingVoiceNote}
                    onClick={() => openAudioStudioForNewOrEditor("narration")}
                    className="folio-btn folio-btn-coral !py-2.5 !px-5 !text-xs cursor-pointer shrink-0"
                  >
                    <Headphones className="h-4 w-4" />
                    <span>{t("audioV2OpenAudioStudio", "Audio Studio")}</span>
                  </button>
                </div>
              )}

              {!isInteractive && (
                <div className="folio-bento p-6 space-y-4">
                <div className="flex items-center justify-between">
                  <h2 className="folio-display text-xl font-bold">
                    {t("webChapterListTitle", "Chapter List")}
                  </h2>
                <button
                  type="button"
                  onClick={startNewChapter}
                  className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                >
                  <Plus className="h-4 w-4" />
                  <span>{t("webAddNewChapterBtn", "Add New Chapter")}</span>
                </button>
              </div>

              {!isAudioBook && (
                <p className="text-xs text-ink-muted flex items-center gap-1.5">
                  <Mic className="h-3.5 w-3.5 text-coral shrink-0" />
                  <span>
                    {t(
                      "webAudioModeOnlyNotice",
                      "Recording adds an Author Voice Note only (readers listen inside the chapter without converting the book into an audiobook)."
                    )}
                  </span>
                </p>
              )}

              {chapters.length === 0 ? (
                <p className="py-8 text-center text-sm text-ink-muted">
                  {t(
                    "webNoChaptersStudioHint",
                    "No chapters written yet. Click the \"Add New Chapter\" button."
                  )}
                </p>
              ) : (
                <div className="divide-y divide-border-subtle">
                  {chapters.map((ch, idx) => (
                    <div
                      key={ch.id}
                      draggable={!reorderingChaps}
                      onDragStart={(e) => {
                        setDraggedChapIdx(idx);
                        e.dataTransfer.effectAllowed = "move";
                        e.dataTransfer.setData("text/plain", String(idx));
                      }}
                      onDragOver={(e) => {
                        e.preventDefault();
                        e.dataTransfer.dropEffect = "move";
                        if (dragOverChapIdx !== idx) {
                          setDragOverChapIdx(idx);
                        }
                      }}
                      onDragLeave={() => {
                        if (dragOverChapIdx === idx) setDragOverChapIdx(null);
                      }}
                      onDrop={(e) => {
                        e.preventDefault();
                        const from =
                          draggedChapIdx !== null
                            ? draggedChapIdx
                            : Number(e.dataTransfer.getData("text/plain"));
                        if (Number.isInteger(from) && from !== idx) {
                          void handleReorderChapterTo(from, idx);
                        } else {
                          setDraggedChapIdx(null);
                          setDragOverChapIdx(null);
                        }
                      }}
                      onDragEnd={() => {
                        setDraggedChapIdx(null);
                        setDragOverChapIdx(null);
                      }}
                      className={`py-3.5 flex flex-wrap items-center justify-between gap-3 transition-colors rounded-[10px] ${
                        draggedChapIdx === idx ? "opacity-50" : ""
                      } ${
                        dragOverChapIdx === idx && draggedChapIdx !== idx
                          ? "border-t-2 border-[var(--signal-coral)] bg-[var(--signal-coral)]/5 px-2"
                          : ""
                      }`}
                    >
                      <div className="min-w-0">
                        <div className="flex items-center gap-2">
                          <span
                            title={t("ecoV2StudioReorderChapters", "Drag to reorder")}
                            className="cursor-grab active:cursor-grabbing text-ink-muted hover:text-ink-primary shrink-0"
                          >
                            <GripVertical className="h-4 w-4" />
                          </span>
                          <span className="folio-badge !text-[10px]">
                            {String(idx + 1).padStart(2, "0")}
                          </span>
                          <strong className="text-sm">
                            {getChapterTitleDisplay(ch.title, idx, t)}
                          </strong>
                          <span className="folio-badge !text-[10px]">
                            {ch.isPublished
                              ? t("webPublishedLabel", "Published")
                              : t("webDraftLabel", "Draft")}
                          </span>
                          {ch.isPremiumOnly && (
                            <span className="folio-badge !bg-amber-500/15 !text-amber-600 !border-amber-500/30 !text-[10px]">
                              PRO
                            </span>
                          )}
                          {ch.authorNoteAudioUrl && (
                            <span className="folio-badge folio-badge-coral !text-[10px]">
                              <Mic className="h-3 w-3" />
                              {t("webAuthorVoiceNoteTitle", "Author's Voice Note")}
                            </span>
                          )}
                          {(ch.audioUrl || ch.isAudioChapter) && (
                            <span className="folio-badge folio-badge-petrol !text-[10px]">
                              {t("webAudioBadge", "AUDIO")}
                            </span>
                          )}
                        </div>
                        <div className="folio-mono text-[11px] text-ink-muted mt-1">
                          {ch.wordCount} {t("words", "words").toLowerCase()}
                        </div>
                        {ch.audioUrl && ch.audioUrl !== ch.authorNoteAudioUrl && (
                          <audio
                            key={ch.audioUrl}
                            controls
                            preload="metadata"
                            src={ch.audioUrl}
                            className="mt-2 h-8 w-full max-w-xs"
                          />
                        )}
                        {ch.authorNoteAudioUrl && (
                          <audio
                            key={ch.authorNoteAudioUrl}
                            controls
                            preload="metadata"
                            src={ch.authorNoteAudioUrl}
                            className="mt-2 h-8 w-full max-w-xs"
                          />
                        )}
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        {/* Primary CTA is Edit for Text Stories, Audio Studio ONLY for Audiobooks! */}
                        {isAudioBook ? (
                          <button
                            type="button"
                            onClick={() => openAudioStudio(ch, "narration")}
                            disabled={uploadingVoiceNote}
                            className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                          >
                            <Headphones className="h-3.5 w-3.5" />
                            <span>{t("audioV2OpenAudioStudio", "Audio Studio")}</span>
                          </button>
                        ) : (
                          <button
                            type="button"
                            onClick={() => openEditChapter(ch)}
                            className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                          >
                            <Edit3 className="h-3.5 w-3.5" />
                            <span>{t("edit", "Edit")}</span>
                          </button>
                        )}

                        {isAudioBook && (
                          <button
                            type="button"
                            onClick={() => openEditChapter(ch)}
                            className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                          >
                            <Edit3 className="h-3.5 w-3.5" />
                            <span>{t("edit", "Edit")}</span>
                          </button>
                        )}

                        {/* Compact expandable Audio & Voice Notes drawer button (keeps text rows ultra clean!) */}
                        <button
                          type="button"
                          onClick={() =>
                            setOpenAudioMenuCid(openAudioMenuCid === ch.id ? null : ch.id)
                          }
                          className={`folio-btn !py-1.5 !px-2.5 !text-xs cursor-pointer ${
                            openAudioMenuCid === ch.id || recordingCid === ch.id
                              ? "folio-btn-coral"
                              : "folio-btn-outline"
                          }`}
                        >
                          <Mic className="h-3.5 w-3.5" />
                          <span>
                            {recordingCid === ch.id
                              ? `${formatRecDuration(recordingSeconds)}`
                              : t("ecoV2StudioAudioToolsMenu", "Audio & Voice")}
                          </span>
                          <ChevronDown className="h-3 w-3 opacity-70" />
                        </button>

                        {/* Chapter Reorder Controls */}
                        <div className="inline-flex items-center rounded-[10px] border border-border-subtle overflow-hidden">
                          <button
                            type="button"
                            disabled={idx === 0 || reorderingChaps}
                            onClick={() => handleMoveChapter(idx, -1)}
                            title={t("ecoV2StudioReorderChapters", "Move Up")}
                            className="p-1.5 text-ink-muted hover:text-ink-primary hover:bg-elevated disabled:opacity-30 cursor-pointer"
                          >
                            <ArrowUp className="h-3.5 w-3.5" />
                          </button>
                          <button
                            type="button"
                            disabled={idx === chapters.length - 1 || reorderingChaps}
                            onClick={() => handleMoveChapter(idx, 1)}
                            title={t("ecoV2StudioReorderChapters", "Move Down")}
                            className="p-1.5 text-ink-muted hover:text-ink-primary hover:bg-elevated disabled:opacity-30 cursor-pointer border-l border-border-subtle"
                          >
                            <ArrowDown className="h-3.5 w-3.5" />
                          </button>
                        </div>

                        <button
                          type="button"
                          onClick={() => handleDeleteChapter(ch.id)}
                          className="rounded-[10px] border border-border-subtle p-2 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      </div>

                      {/* Collapsible Audio / Voice Note / Teleprompter Toolbar */}
                      {(openAudioMenuCid === ch.id || recordingCid === ch.id) && (
                        <div className="w-full mt-2 pt-2.5 border-t border-border-subtle flex flex-wrap items-center gap-2">
                          {!isAudioBook && (
                            <>
                              <button
                                type="button"
                                onClick={() => openAudioStudio(ch, "narration")}
                                disabled={uploadingVoiceNote}
                                className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                              >
                                <Headphones className="h-3.5 w-3.5" />
                                <span>{t("audioStory", "Chapter Narration")}</span>
                              </button>
                              <button
                                type="button"
                                onClick={() => openAudioStudio(ch, "voiceNote")}
                                disabled={uploadingVoiceNote}
                                className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                              >
                                <Mic className="h-3.5 w-3.5 text-coral" />
                                <span>{t("webAuthorVoiceNoteTitle", "Voice Note")}</span>
                              </button>
                            </>
                          )}
                          {!isAudioBook && (ch.audioUrl || ch.isAudioChapter) && (
                            <button
                              type="button"
                              onClick={() => handleConvertAudioToVoiceNote(ch)}
                              className="folio-btn folio-btn-coral !py-1.5 !px-2.5 !text-xs cursor-pointer"
                            >
                              <RotateCcw className="h-3.5 w-3.5" />
                              <span>{t("webConvertToVoiceNoteBtn", "Convert to Voice Note")}</span>
                            </button>
                          )}
                          <button
                            type="button"
                            onClick={() => toggleTeleprompter(ch)}
                            className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                          >
                            <FileText className="h-3.5 w-3.5 text-coral" />
                            <span>{t("webTeleprompterBtn", "Script")}</span>
                          </button>
                          <button
                            type="button"
                            onClick={() => toggleMicRecording(ch.id)}
                            disabled={uploadingVoiceNote}
                            className={`folio-btn !py-1.5 !px-2.5 !text-xs cursor-pointer ${
                              recordingCid === ch.id ? "folio-btn-coral" : "folio-btn-outline"
                            }`}
                          >
                            <Mic className="h-3.5 w-3.5" />
                            <span>
                              {recordingCid === ch.id
                                ? `${
                                    isAudioBook
                                      ? t("webStopAndUploadRecording", "Stop & Upload Recording")
                                      : t("webStopAndSaveVoiceNoteBtn", "Stop & Save Note")
                                  } (${formatRecDuration(recordingSeconds)})`
                                : isAudioBook
                                  ? t("webRecordAudioBtn", "Record Audio")
                                  : t("webRecordVoiceNoteBtn", "Record Voice Note")}
                            </span>
                          </button>
                          <label className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer">
                            <Mic className="h-3.5 w-3.5 text-petrol" />
                            <span>
                              {isAudioBook
                                ? t("webUploadAudioBtn", "Upload Audio")
                                : t("webUploadVoiceNoteBtn", "Upload Voice Note")}
                            </span>
                            <input
                              type="file"
                              accept="audio/*"
                              disabled={uploadingVoiceNote}
                              onChange={(e) => handleAudioUpload(ch.id, e)}
                              className="sr-only"
                            />
                          </label>
                          {ch.authorNoteAudioUrl && (
                            <button
                              type="button"
                              onClick={() => handleRemoveVoiceNote(ch.id)}
                              title={t("webRemoveVoiceNoteBtn", "Remove Voice Note")}
                              className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs !text-[var(--status-danger)] cursor-pointer"
                            >
                              <Trash2 className="h-3.5 w-3.5" />
                            </button>
                          )}
                        </div>
                      )}
                    </div>
                  ))}
                </div>
              )}
              {teleprompterCid && (
                <div className="rounded-[14px] border border-coral/30 bg-canvas p-4 space-y-2 mt-4">
                  <div className="flex items-center justify-between">
                    <span className="folio-mono text-xs font-bold uppercase text-coral">
                      {t("webAudioTeleprompterTitle", "Recording Teleprompter")}
                    </span>
                    <button
                      type="button"
                      onClick={() => setTeleprompterCid(null)}
                      className="text-xs font-semibold text-ink-muted hover:text-ink-primary cursor-pointer"
                    >
                      {t("close", "Close")}
                    </button>
                  </div>
                  <div className="max-h-60 overflow-y-auto whitespace-pre-wrap font-serif text-base leading-relaxed text-ink-primary">
                    {teleprompterText}
                  </div>
                </div>
              )}
              </div>
              )}
            </div>
          )}
        </div>
      )}

      {/* TAB 2: STORY WORLD */}
      {tab === "world" && (
        <div className="folio-bento p-6">
          <StoryWorldEditor
            storyId={storyId}
            storyTitle={String(storyData?.title || "")}
            authorId={primaryAuthorId}
            coAuthorIds={coAuthorIds}
            initialWorldMapUrl={String(storyData?.worldMapUrl || "")}
            mainCharacters={
              Array.isArray(storyData?.mainCharacters)
                ? storyData.mainCharacters.map(String)
                : []
            }
          />
        </div>
      )}

      {/* TAB 3: COLLABORATORS */}
      {tab === "collaborators" && (
        <div className="space-y-5">
          {/* Active Authors & Assigned Text Colors */}
          <div className="folio-bento p-6 space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <h2 className="folio-display text-xl font-bold flex items-center gap-2">
                  <Users className="h-5 w-5 text-[#2563EB]" />
                  <span>{t("webCoAuthorsTab", "Co-Authors")}</span>
                </h2>
                <p className="text-xs text-ink-secondary mt-0.5">
                  {t(
                    "coAuthorStudioIntroDesc",
                    "Co-authors can edit chapters, the Story World, and the Character Quiz together. Each author's paragraphs appear to readers in their assigned color."
                  )}
                </p>
              </div>
              {isCoAuthor && user && (
                <button
                  type="button"
                  disabled={coBusy}
                  onClick={() => removeCoAuthorUser(user.uid, true)}
                  className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs !border-[var(--status-danger)]/40 !text-[var(--status-danger)] cursor-pointer"
                >
                  <LogOut className="h-3.5 w-3.5" />
                  <span>{t("coAuthorLeaveStoryBtn", "Leave Story")}</span>
                </button>
              )}
            </div>

            <div className="divide-y divide-border-subtle rounded-[14px] border border-border-subtle bg-canvas px-4">
              {authorsRoster.map((author) => (
                <div
                  key={author.uid}
                  className="py-3.5 flex flex-wrap items-center justify-between gap-3 text-sm"
                >
                  <div className="flex items-center gap-3 min-w-0">
                    <span
                      className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full text-xs font-black text-white"
                      style={{ backgroundColor: author.color }}
                    >
                      {(author.name[0] || "?").toUpperCase()}
                    </span>
                    <div className="min-w-0">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className="font-bold truncate">{author.name}</span>
                        <span
                          className="folio-mono rounded-full px-2 py-0.5 text-[10px] font-bold uppercase"
                          style={{
                            backgroundColor: hexToRgba(author.color, 0.14),
                            color: author.color,
                          }}
                        >
                          {author.isPrimary
                            ? t("coAuthorLeadBadge", "LEAD")
                            : t("coAuthorBadgeUpper", "CO-AUTHORED")}
                        </span>
                      </div>
                      <div className="mt-1 flex items-center gap-2 text-[11px] text-ink-muted">
                        <span
                          className="inline-block h-2.5 w-8 rounded-full"
                          style={{ backgroundColor: author.color }}
                        />
                        <span>
                          {t("coAuthorReaderTextColor", "Reader Text Color")} ({author.color})
                        </span>
                      </div>
                    </div>
                  </div>
                  {!author.isPrimary && canEditPrimarySettings && (
                    <button
                      type="button"
                      disabled={coBusy}
                      onClick={() => removeCoAuthorUser(author.uid, false)}
                      className="text-xs font-bold text-[var(--status-danger)] hover:underline cursor-pointer"
                    >
                      {t("webRemoveBtn", "Remove")}
                    </button>
                  )}
                </div>
              ))}
            </div>
          </div>

          {/* Invite New Co-Author (Primary Author / Admin only) */}
          {canEditPrimarySettings && (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex items-center gap-2">
                <UserPlus className="h-4.5 w-4.5 text-coral" />
                <h3 className="folio-display text-base font-bold">
                  {t("coAuthorInviteBtn", "Invite a Co-Author")}
                </h3>
              </div>

              <form onSubmit={handleSearchCoAuthors} className="flex flex-wrap gap-2 max-w-lg">
                <input
                  type="search"
                  value={coSearch}
                  onChange={(e) => setCoSearch(e.target.value)}
                  placeholder={t(
                    "webSearchCoAuthorsPlaceholder",
                    "Search by name or @username..."
                  )}
                  className="h-10 flex-1 min-w-[200px] rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                />
                <button
                  type="submit"
                  disabled={coSearching}
                  className="folio-btn folio-btn-coral cursor-pointer"
                >
                  {coSearching ? "..." : t("search", "Search")}
                </button>
              </form>

              {coResults.length > 0 && (
                <div className="flex flex-wrap gap-2">
                  {coResults.map((u) => (
                    <button
                      key={u.uid}
                      type="button"
                      disabled={coBusy}
                      onClick={() => inviteCoAuthorUser(u)}
                      className="inline-flex items-center gap-1.5 rounded-full border border-[#2563EB]/35 bg-[#2563EB]/10 px-3.5 py-1.5 text-xs font-bold text-[#2563EB] hover:bg-[#2563EB] hover:text-white transition-colors cursor-pointer"
                    >
                      <Send className="h-3 w-3" />
                      <span>
                        {u.name}
                        {u.username ? ` (${u.username.startsWith("@") ? u.username : `@${u.username}`})` : ""}
                      </span>
                    </button>
                  ))}
                </div>
              )}

              {/* Pending Invites */}
              {pendingInvites.length > 0 && (
                <div className="border-t border-border-subtle pt-4 space-y-2.5">
                  <div className="folio-mono text-[11px] font-bold uppercase text-ink-muted flex items-center gap-1.5">
                    <Clock className="h-3.5 w-3.5 text-amber-500" />
                    <span>
                      {t("coAuthorPendingInvitesUpper", "PENDING INVITES")} ({pendingInvites.length})
                    </span>
                  </div>
                  <div className="space-y-2">
                    {pendingInvites.map((inv) => (
                      <div
                        key={inv.id}
                        className="flex flex-wrap items-center justify-between gap-2 rounded-[12px] border border-amber-500/30 bg-amber-500/5 px-3.5 py-2.5 text-xs"
                      >
                        <div>
                          <span className="font-bold text-ink-primary">
                            {inv.inviteeName}
                          </span>
                          {inv.inviteeUsername && (
                            <span className="ml-1.5 text-ink-muted">
                              {inv.inviteeUsername.startsWith("@")
                                ? inv.inviteeUsername
                                : `@${inv.inviteeUsername}`}
                            </span>
                          )}
                          <span className="ml-2 folio-mono text-[10px] font-bold uppercase text-amber-600">
                            {t("adminPendingUpper", "PENDING")}
                          </span>
                        </div>
                        <button
                          type="button"
                          disabled={coBusy}
                          onClick={() => cancelInvite(inv.id)}
                          className="text-xs font-bold text-[var(--status-danger)] hover:underline cursor-pointer"
                        >
                          {t("coAuthorCancelInviteBtn", "Cancel Invite")}
                        </button>
                      </div>
                    ))}
                  </div>
                </div>
              )}
            </div>
          )}
        </div>
      )}

      {/* TAB 4: CHARACTER QUIZ */}
      {tab === "quiz" && (
        <StudioQuizEditor
          storyId={storyId}
          initialRawQuiz={storyData?.characterQuiz as Record<string, unknown> | undefined}
          onSaved={(msg) => setStatusMsg(msg)}
        />
      )}

      {/* TAB 5: 1-READ RICH AUTHOR ANALYTICS V2 */}
      {tab === "analytics" && (
        <StoryAnalyticsV2Panel
          storyId={storyId}
          freeChapters={stFreeChapters}
          isPaidStory={stIsPaid}
          fallbackViews={stats.views || 0}
          fallbackLikes={stats.likes || 0}
          fallbackComments={stats.comments || 0}
          fallbackWords={stats.totalWords || 0}
        />
      )}

      {/* TAB 6: SETTINGS & PRICING (Full Mobile Parity + Strict Single-Currency + Max Coin Cap) */}
      {tab === "settings" && (
        <form onSubmit={handleSaveSettings} className="space-y-6">
          {!canEditPrimarySettings && (
            <div className="folio-bento border-amber-500/35 bg-amber-500/8 p-4 text-xs font-semibold text-amber-700 dark:text-amber-300">
              {t(
                "coAuthorSettingsRestricted",
                "As a co-author, you can edit chapters, Story World, and Character Quiz. Story settings and pricing can only be changed by the lead author."
              )}
            </div>
          )}

          <fieldset
            disabled={!canEditPrimarySettings}
            className="space-y-6 disabled:opacity-70"
          >
            {/* General Details */}
            <div className="folio-bento p-6 space-y-5">
              <div className="flex flex-wrap items-center justify-between gap-4">
                <h2 className="folio-display text-xl font-bold">
                  {t("webStorySettingsPricingHeading", "Work Settings & Pricing")}
                </h2>
                {canEditPrimarySettings && (
                  <label className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs cursor-pointer">
                    <ImageIcon className="h-4 w-4 text-coral" />
                    <span>{t("webChangeCoverCompressed", "Change Cover (Compressed)")}</span>
                    <input
                      type="file"
                      accept="image/*"
                      onChange={handleCoverUpload}
                      className="sr-only"
                    />
                  </label>
                )}
              </div>

              <div className="space-y-1.5">
                <div className="flex items-center justify-between text-xs text-ink-secondary">
                  <label className="font-semibold">{t("webStoryTitleUpper", "Story Title")}</label>
                  <span className="folio-mono text-[11px]">{stTitle.length}/80</span>
                </div>
                <input
                  type="text"
                  maxLength={80}
                  required
                  value={stTitle}
                  onChange={(e) => setStTitle(e.target.value)}
                  className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-bold"
                />
              </div>

              <div className="space-y-1.5">
                <div className="flex items-center justify-between text-xs text-ink-secondary">
                  <label className="font-semibold">{t("webBlurbSummaryUpper", "Summary")}</label>
                  <span className="folio-mono text-[11px]">{stSummary.length}/500</span>
                </div>
                <textarea
                  rows={4}
                  maxLength={500}
                  value={stSummary}
                  onChange={(e) => setStSummary(e.target.value)}
                  className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
                />
              </div>

              {/* Multi-Category Selector (up to 3, Mobile Parity) */}
              <div className="space-y-2">
                <div className="flex items-center justify-between">
                  <label className="text-xs font-semibold text-ink-secondary">
                    {t("category", "Categories")} ({stCategories.length}/3)
                  </label>
                  <span className="text-[11px] text-ink-muted">
                    {t("studioMaxThreeCategories", "Select up to 3 categories")}
                  </span>
                </div>
                <div className="flex flex-wrap gap-1.5 max-h-40 overflow-y-auto rounded-[12px] border border-border-subtle bg-canvas p-3">
                  {ALL_STORY_CATEGORIES.map((cat) => {
                    const selected = stCategories.includes(cat);
                    return (
                      <button
                        key={cat}
                        type="button"
                        onClick={() => {
                          if (selected) {
                            if (stCategories.length <= 1) return;
                            setStCategories((prev) => prev.filter((c) => c !== cat));
                          } else {
                            if (stCategories.length >= 3) return;
                            setStCategories((prev) => [...prev, cat]);
                            if (cat === "Yetişkin") setStIsMature(true);
                          }
                        }}
                        className={`rounded-full px-2.5 py-1 text-xs font-semibold border transition-colors cursor-pointer ${
                          selected
                            ? "border-coral bg-coral text-white"
                            : "border-border-subtle bg-card text-ink-secondary hover:border-coral/50"
                        }`}
                      >
                        {getTranslatedCategory(cat, t)}
                      </button>
                    );
                  })}
                </div>
              </div>

              {/* Language & Target Audience (Story Format is locked after creation, matching Mobile) */}
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-semibold text-ink-secondary mb-1">
                    {t("webStoryLanguageLabel", "Story Language")}
                  </label>
                  <select
                    value={stLanguage}
                    onChange={(e) => setStLanguage(e.target.value)}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  >
                    {STUDIO_STORY_LANGUAGES.map((l) => (
                      <option key={l.code} value={l.code}>
                        {l.flag} {LANGUAGE_NAMES[l.code]}
                      </option>
                    ))}
                  </select>
                </div>

                <div>
                  <label className="block text-xs font-semibold text-ink-secondary mb-1">
                    {t("targetAudience", "Target Audience")}
                  </label>
                  <select
                    value={stTargetAudience}
                    onChange={(e) => setStTargetAudience(e.target.value)}
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  >
                    <option value="Genel">{t("general", "General")}</option>
                    <option value="Genç Kurgu">{t("youngAdult", "Young Adult")}</option>
                    <option value="Yeni Yetişkin">{t("newAdult", "New Adult")}</option>
                    <option value="Yetişkin">{t("adult", "Adult")}</option>
                  </select>
                </div>
              </div>

              {/* Tags & Main Characters */}
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div className="space-y-2">
                  <label className="block text-xs font-semibold text-ink-secondary">
                    {t("tags", "Tags")}
                  </label>
                  <div className="flex gap-2">
                    <input
                      type="text"
                      value={stTagInput}
                      onChange={(e) => setStTagInput(e.target.value)}
                      onKeyDown={(e) => {
                        if (e.key === "Enter") {
                          e.preventDefault();
                          const clean = stTagInput.trim().replace(/^#/, "");
                          if (clean && !stTags.includes(clean)) {
                            setStTags((prev) => [...prev, clean]);
                          }
                          setStTagInput("");
                        }
                      }}
                      placeholder={t("webAddTagPlaceholder", "Add tag...")}
                      className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                    />
                    <button
                      type="button"
                      onClick={() => {
                        const clean = stTagInput.trim().replace(/^#/, "");
                        if (clean && !stTags.includes(clean)) {
                          setStTags((prev) => [...prev, clean]);
                        }
                        setStTagInput("");
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                    >
                      <Plus className="h-3.5 w-3.5" />
                    </button>
                  </div>
                  {stTags.length > 0 && (
                    <div className="flex flex-wrap gap-1.5">
                      {stTags.map((tag) => (
                        <span key={tag} className="folio-badge folio-badge-coral !text-[11px]">
                          #{tag.replace(/^#/, "")}
                          <button
                            type="button"
                            onClick={() =>
                              setStTags((prev) => prev.filter((x) => x !== tag))
                            }
                            className="cursor-pointer hover:opacity-70"
                          >
                            <X className="h-3 w-3" />
                          </button>
                        </span>
                      ))}
                    </div>
                  )}
                </div>

                <div className="space-y-2">
                  <label className="block text-xs font-semibold text-ink-secondary">
                    {t("webMainCharactersLabel", "Main Characters")}
                  </label>
                  <div className="flex gap-2">
                    <input
                      type="text"
                      value={stCharInput}
                      onChange={(e) => setStCharInput(e.target.value)}
                      onKeyDown={(e) => {
                        if (e.key === "Enter") {
                          e.preventDefault();
                          const clean = stCharInput.trim();
                          if (clean && !stMainCharacters.includes(clean)) {
                            setStMainCharacters((prev) => [...prev, clean]);
                          }
                          setStCharInput("");
                        }
                      }}
                      placeholder={t("webAddCharacterNamePlaceholder", "Add character...")}
                      className="h-9 flex-1 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                    />
                    <button
                      type="button"
                      onClick={() => {
                        const clean = stCharInput.trim();
                        if (clean && !stMainCharacters.includes(clean)) {
                          setStMainCharacters((prev) => [...prev, clean]);
                        }
                        setStCharInput("");
                      }}
                      className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                    >
                      <Plus className="h-3.5 w-3.5" />
                    </button>
                  </div>
                  {stMainCharacters.length > 0 && (
                    <div className="flex flex-wrap gap-1.5">
                      {stMainCharacters.map((ch) => (
                        <span key={ch} className="folio-badge !text-[11px]">
                          {ch}
                          <button
                            type="button"
                            onClick={() =>
                              setStMainCharacters((prev) =>
                                prev.filter((x) => x !== ch)
                              )
                            }
                            className="cursor-pointer hover:opacity-70"
                          >
                            <X className="h-3 w-3" />
                          </button>
                        </span>
                      ))}
                    </div>
                  )}
                </div>
              </div>

              {/* Mature Toggle & Copyright */}
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4 pt-2 border-t border-border-subtle">
                <label className="flex items-center justify-between gap-3 rounded-[12px] border border-border-subtle bg-canvas p-3.5 cursor-pointer">
                  <div>
                    <div className="text-sm font-bold">
                      {t("webMatureWarningTitle", "Mature Content (+18)")}
                    </div>
                    <div className="text-xs text-ink-secondary">
                      {t(
                        "webMatureWarningQuestion",
                        "Contains violence, profanity, or adult themes."
                      )}
                    </div>
                  </div>
                  <input
                    type="checkbox"
                    checked={stIsMature}
                    onChange={(e) => setStIsMature(e.target.checked)}
                    className="h-4 w-4 accent-[var(--status-danger)]"
                  />
                </label>

                <div>
                  <label className="block text-xs font-semibold text-ink-secondary mb-1">
                    {t("copyright", "Copyright License")}
                  </label>
                  <select
                    value={stCopyright}
                    onChange={(e) => setStCopyright(e.target.value)}
                    className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  >
                    {STUDIO_COPYRIGHT_OPTIONS.map((opt) => (
                      <option key={opt.id} value={opt.id}>
                        {t(opt.titleKey, opt.defaultTitle)}
                      </option>
                    ))}
                  </select>
                </div>
              </div>
            </div>

            {/* Pricing Section (Matches Mobile: Collapsed by default for free stories with ON/OFF switch) */}
            {(() => {
              const canTogglePaid = isAdminUser || storyData?.isOriginal === true;
              const pricingActive = canTogglePaid && stIsPaid;
              return (
                <div className="folio-bento p-6 space-y-5">
                  <div className="flex flex-wrap items-center justify-between gap-3">
                    <div className="min-w-0 flex-1">
                      <div className="flex flex-wrap items-center gap-2">
                        <h3 className="folio-display text-lg font-bold">
                          {t("pricingSectionTitle", "Chapter Pricing & Payout")}
                        </h3>
                        <span
                          className={`folio-badge ${
                            pricingActive ? "folio-badge-coral" : ""
                          }`}
                        >
                          {pricingActive
                            ? t("pricingMaxCoinsBadge", "MAX {max} COINS", {
                                max: economy.maxChapterPrice,
                              })
                            : t("free", "Free")}
                        </span>
                      </div>
                      <p className="text-xs text-ink-secondary mt-1">
                        {pricingActive
                          ? t(
                              "pricingRulesShortSummary",
                              "Chapter price must be between {min} and {max} Codex Coins (1 Coin = {coinPrice}). Exceeding the maximum cap is not allowed.",
                              {
                                min: economy.minChapterPrice,
                                max: economy.maxChapterPrice,
                                coinPrice: isTr
                                  ? `${economy.baseCoinPriceTL.toFixed(0)} ₺`
                                  : `$${economy.baseCoinPriceUSD.toFixed(2)}`,
                              }
                            )
                          : canTogglePaid
                            ? t(
                                "isStoryPaidQuestion",
                                "This story is currently free for all readers. Turn on the switch to configure paid chapters and author earnings."
                              )
                            : t(
                                "codexOriginalsFreeChaptersInfo",
                                "This story is free for all readers. Paid chapter pricing is available for approved Codex Originals."
                              )}
                      </p>
                    </div>

                    <button
                      type="button"
                      role="switch"
                      aria-checked={pricingActive}
                      disabled={!canTogglePaid}
                      onClick={() => {
                        if (canTogglePaid) setStIsPaid((v) => !v);
                      }}
                      title={
                        canTogglePaid
                          ? t("isStoryPaidQuestion", "Toggle paid chapters")
                          : t("codexOriginals", "Codex Originals")
                      }
                      className={`relative inline-flex h-7 w-12 shrink-0 items-center rounded-full border transition-colors ${
                        pricingActive
                          ? "bg-[var(--signal-coral)] border-[var(--signal-coral)]"
                          : "bg-canvas border-border-subtle"
                      } ${canTogglePaid ? "cursor-pointer" : "opacity-45 cursor-not-allowed"}`}
                    >
                      <span
                        className={`inline-block h-5 w-5 rounded-full bg-white shadow-sm transition-transform ${
                          pricingActive ? "translate-x-6" : "translate-x-1"
                        }`}
                      />
                    </button>
                  </div>

                  {pricingActive && (
                    <>
                      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
                        <div className="space-y-2">
                          <label className="block text-xs font-semibold text-ink-secondary">
                            {t("webChapterPriceCoinsLabel", "Chapter Price (Coin)")}{" "}
                            <span className="text-coral">
                              ({economy.minChapterPrice}–{economy.maxChapterPrice})
                            </span>
                          </label>
                          <input
                            type="number"
                            min={economy.minChapterPrice}
                            max={economy.maxChapterPrice}
                            value={stPrice}
                            onChange={(e) => {
                              const raw = Number(e.target.value);
                              if (!Number.isFinite(raw)) {
                                setStPrice(economy.minChapterPrice);
                                return;
                              }
                              setStPrice(
                                Math.min(
                                  economy.maxChapterPrice,
                                  Math.max(economy.minChapterPrice, Math.floor(raw))
                                )
                              );
                            }}
                            className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono font-bold"
                          />
                          <input
                            type="range"
                            min={economy.minChapterPrice}
                            max={economy.maxChapterPrice}
                            value={Math.min(
                              economy.maxChapterPrice,
                              Math.max(economy.minChapterPrice, Number(stPrice) || economy.minChapterPrice)
                            )}
                            onChange={(e) => setStPrice(Number(e.target.value))}
                            className="w-full accent-[var(--signal-coral)] cursor-pointer"
                          />
                        </div>

                        <div className="space-y-2">
                          <label className="block text-xs font-semibold text-ink-secondary">
                            {t("webFreeOpeningChaptersLabel", "Free Initial Chapters")}{" "}
                            <span className="text-ink-muted">(0–50)</span>
                          </label>
                          <input
                            type="number"
                            min={0}
                            max={50}
                            value={stFreeChapters}
                            onChange={(e) => {
                              const raw = Number(e.target.value);
                              setStFreeChapters(
                                Number.isFinite(raw) ? Math.min(50, Math.max(0, Math.floor(raw))) : 0
                              );
                            }}
                            className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono font-bold"
                          />
                        </div>

                        <div className="space-y-2">
                          <label className="block text-xs font-semibold text-ink-secondary">
                            {t("webBulkUnlockDiscountLabel", "Bulk Unlock Discount (%)")}{" "}
                            <span className="text-petrol">(0–50%)</span>
                          </label>
                          <input
                            type="number"
                            min={0}
                            max={50}
                            value={stDiscount}
                            onChange={(e) => {
                              const raw = Number(e.target.value);
                              setStDiscount(
                                Number.isFinite(raw) ? Math.min(50, Math.max(0, Math.floor(raw))) : 0
                              );
                            }}
                            className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-mono font-bold"
                          />
                          <input
                            type="range"
                            min={0}
                            max={50}
                            step={5}
                            value={Math.min(50, Math.max(0, Number(stDiscount) || 0))}
                            onChange={(e) => setStDiscount(Number(e.target.value))}
                            className="w-full accent-[var(--petrol-teal)] cursor-pointer"
                          />
                        </div>
                      </div>

                      {(() => {
                        const safePrice = Number.isFinite(Number(stPrice))
                          ? Math.min(
                              economy.maxChapterPrice,
                              Math.max(economy.minChapterPrice, Math.floor(Number(stPrice)))
                            )
                          : 5;
                        const safeDiscount = Number.isFinite(Number(stDiscount))
                          ? Math.min(50, Math.max(0, Math.floor(Number(stDiscount))))
                          : 0;
                        const discountedCoins = Math.round(safePrice * (1 - safeDiscount / 100));
                        const readerTL = safePrice * economy.baseCoinPriceTL;
                        const readerUSD = safePrice * economy.baseCoinPriceUSD;
                        const discountedTL = discountedCoins * economy.baseCoinPriceTL;
                        const discountedUSD = discountedCoins * economy.baseCoinPriceUSD;
                        const isFounding = isFoundingAuthorUser(profile);
                        const authorRates = getAuthorNetPerPaidCoin(economy, isFounding);
                        const earnedCoins = Math.round(safePrice * authorRates.share * 100) / 100;
                        const netUnitTL = authorRates.tl * (1 - economy.withdrawalTaxRate);
                        const netUnitUSD = authorRates.usd * (1 - economy.withdrawalTaxRate);
                        const netTL = safePrice * netUnitTL;
                        const netUSD = safePrice * netUnitUSD;
                        const sharePct = authorRates.sharePct;
                        return (
                          <div className="rounded-[14px] border border-[var(--status-success)]/25 bg-[var(--status-success)]/5 p-4 space-y-2.5 text-xs">
                            <div className="flex flex-wrap items-center justify-between gap-2 pb-1">
                              <span
                                className={`folio-mono text-[10px] font-bold uppercase px-2 py-0.5 rounded-full border ${
                                  isFounding
                                    ? "border-[#F59E0B]/50 bg-[#0E1017] text-[#FCD34D]"
                                    : "border-border-subtle bg-elevated text-ink-secondary"
                                }`}
                              >
                                {isFounding
                                  ? t(
                                      "walletV3FoundingRatePill",
                                      "FOUNDING #{num} · 0% PLATFORM FEE",
                                      { num: profile?.foundingAuthorNumber ?? "" }
                                    )
                                  : t(
                                      "walletV3StandardRatePill",
                                      "STANDARD · 70% AUTHOR SHARE"
                                    )}
                              </span>
                              <span className="folio-mono text-[10.5px] text-ink-muted">
                                1 Coin = {economy.baseCoinPriceTL.toFixed(2)} ₺ / $
                                {economy.baseCoinPriceUSD.toFixed(2)}
                              </span>
                            </div>
                            <div className="flex flex-wrap items-center justify-between gap-2">
                              <span className="text-ink-secondary">
                                {t("pricingStandardChapterReader", "Standard Chapter Price (Reader):")}
                              </span>
                              <span className="folio-mono font-bold text-ink-primary">
                                {t("pricingCoinsApprox", "{coins} Coins (≈ {price})", {
                                  coins: safePrice,
                                  price: isTr
                                    ? `${readerTL.toFixed(2)} ₺ / $${readerUSD.toFixed(2)}`
                                    : `$${readerUSD.toFixed(2)} / ${readerTL.toFixed(2)} ₺`,
                                })}
                              </span>
                            </div>
                            <div className="flex flex-wrap items-center justify-between gap-2">
                              <span className="text-ink-secondary">
                                {t(
                                  "pricingBulkUnlockPerChapter",
                                  "Bulk Unlock Per-Chapter ({discount}% off):",
                                  { discount: safeDiscount }
                                )}
                              </span>
                              <span className="folio-mono font-bold text-petrol">
                                {t("pricingCoinsApproxTilde", "~{coins} Coins (≈ {price})", {
                                  coins: discountedCoins,
                                  price: isTr
                                    ? `${discountedTL.toFixed(2)} ₺`
                                    : `$${discountedUSD.toFixed(2)}`,
                                })}
                              </span>
                            </div>
                            <div className="border-t border-border-subtle pt-2.5 flex flex-wrap items-center justify-between gap-2">
                              <span className="font-bold text-ink-primary">
                                {t(
                                  "pricingNetPayoutWithCoins",
                                  "Your net payout per sale ({share}% share · {coins} Coins):",
                                  { share: sharePct, coins: safePrice }
                                )}
                              </span>
                              <span className="folio-mono font-bold text-[var(--status-success)]">
                                {t(
                                  "pricingEarnedCoinsAmount",
                                  "{earned} Earned Coins • {netCurrency}",
                                  {
                                    earned: earnedCoins.toFixed(2),
                                    netCurrency: isTr
                                      ? `${netTL.toFixed(2)} ₺ (Global: $${netUSD.toFixed(2)})`
                                      : `$${netUSD.toFixed(2)} (TR: ${netTL.toFixed(2)} ₺)`,
                                  }
                                )}
                              </span>
                            </div>
                            <p className="text-[11px] text-ink-muted">
                              {t(
                                "pricingPayoutMaxFootnote",
                                "1 Paid Coin Net = {payoutUnit} · Maximum allowed price: {max} Coins (≈ {maxCurrency}).",
                                {
                                  payoutUnit: isTr
                                    ? `${netUnitTL.toFixed(3)} ₺ / $${netUnitUSD.toFixed(4)}`
                                    : `$${netUnitUSD.toFixed(4)} / ${netUnitTL.toFixed(3)} ₺`,
                                  max: economy.maxChapterPrice,
                                  maxCurrency: isTr
                                    ? `${(economy.maxChapterPrice * economy.baseCoinPriceTL).toFixed(0)} ₺`
                                    : `$${(economy.maxChapterPrice * economy.baseCoinPriceUSD).toFixed(2)}`,
                                }
                              )}
                            </p>
                          </div>
                        );
                      })()}
                    </>
                  )}
                </div>
              );
            })()}

            {canEditPrimarySettings && (
              <div className="flex flex-wrap items-center justify-between gap-3">
                <div className="flex flex-wrap gap-3">
                  <button
                    type="submit"
                    disabled={savingSettings}
                    className="folio-btn folio-btn-coral cursor-pointer"
                  >
                    <Save className="h-4 w-4" />
                    <span>
                      {savingSettings
                        ? t("saving", "Saving...")
                        : t("saveChanges", "Save Changes")}
                    </span>
                  </button>
                  <button
                    type="button"
                    onClick={toggleCompletedStory}
                    className="folio-btn folio-btn-outline cursor-pointer"
                  >
                    {storyData?.isCompleted === true
                      ? t("webMarkOngoingBtn", "Mark as Ongoing")
                      : t("webMarkCompletedBtn", "Mark as Completed")}
                  </button>
                </div>

                {/* Danger Zone: Permanent Story Delete (Owner / Admin Only) */}
                <button
                  type="button"
                  disabled={deletingStory}
                  onClick={handleDeleteEntireStory}
                  className="folio-btn folio-btn-outline !border-[var(--status-danger)]/45 !text-[var(--status-danger)] hover:!bg-[var(--status-danger)]/10 cursor-pointer"
                >
                  <ShieldAlert className="h-4 w-4" />
                  <span>
                    {deletingStory
                      ? "..."
                      : t("deleteStoryPermanently", "Delete Story Permanently")}
                  </span>
                </button>
              </div>
            )}
          </fieldset>
        </form>
      )}

      <WebAudioStudioModal
        open={Boolean(audioStudioTarget)}
        chapterTitle={audioStudioTarget?.title ?? ""}
        initialScript={audioStudioTarget?.initialScript ?? ""}
        initialPublishTarget={audioStudioTarget?.initialPublishTarget ?? "narration"}
        allowTargetSwitch={true}
        initialAudioFile={audioStudioTarget?.preloadedFile ?? null}
        modeLabel={
          audioStudioTarget?.initialPublishTarget === "voiceNote"
            ? t("webAuthorVoiceNoteTitle", "Author's Voice Note")
            : t("audioStory", "Audio Narration")
        }
        onClose={() => setAudioStudioTarget(null)}
        onPublish={handleAudioStudioPublish}
      />
    </div>
  );
}
