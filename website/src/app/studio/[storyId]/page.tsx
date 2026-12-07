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
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { getDownloadURL, getStorage, ref, uploadBytes } from "firebase/storage";
import {
  ArrowLeft,
  BarChart3,
  Bold,
  BookOpen,
  CalendarClock,
  CheckCircle2,
  Clock,
  Compass,
  Crown,
  Edit3,
  Eye,
  FileText,
  GitBranch,
  Heading2,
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
} from "@/lib/economy-config";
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

async function uploadNarrationFile(params: {
  storyId: string;
  cid: string;
  uid: string;
  narratorName: string;
  narratorPhoto: string;
  file: File;
}) {
  const { storyId, cid, uid, narratorName, narratorPhoto, file } = params;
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
      isOfficial: true,
      status: "approved",
      votes: 0,
      createdAt: serverTimestamp(),
    }
  );
  await updateDoc(doc(db, "stories", storyId, "chapters", cid), {
    audioUrl: url,
    isAudioChapter: true,
  });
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
  const [dailyStats, setDailyStats] = useState<Array<{ date: string; views: number }>>([]);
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
  const [edOptions, setEdOptions] = useState<
    Array<{ id: string; text: string; targetNodeId: string }>
  >([]);
  const [edAuthorNoteAudioUrl, setEdAuthorNoteAudioUrl] = useState("");
  const [uploadingVoiceNote, setUploadingVoiceNote] = useState(false);
  const [recordingCid, setRecordingCid] = useState<string | null>(null);
  const [recordingSeconds, setRecordingSeconds] = useState(0);
  const mediaRecRef = React.useRef<MediaRecorder | null>(null);
  const recTimerRef = React.useRef<ReturnType<typeof setInterval> | null>(null);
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
  const [stStoryFormat, setStStoryFormat] = useState<"text" | "audio" | "interactive">("text");
  const [stTargetAudience, setStTargetAudience] = useState("Genç Kurgu");
  const [stIsMature, setStIsMature] = useState(false);
  const [stCopyright, setStCopyright] = useState("allRightsReserved");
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
      const fmtRaw = String(
        d.storyFormat || (d.isAudioStory === true ? "audio" : "text")
      );
      setStStoryFormat(
        fmtRaw === "audio" || fmtRaw === "interactive" ? fmtRaw : "text"
      );
      setStTargetAudience(String(d.targetAudience || "Genç Kurgu"));
      setStIsMature(d.isMature === true);
      setStCopyright(String(d.copyright || "allRightsReserved"));
      setStPrice(Number(d.customChapterPrice ?? 5));
      setStFreeChapters(Number(d.freeChapters ?? 3));
      setStDiscount(Math.min(50, Math.max(0, Number(d.buyAllDiscount ?? 20))));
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

    getDocs(
      query(
        collection(db, "stories", storyId, "daily_stats"),
        orderBy("date", "desc"),
        limit(14)
      )
    )
      .then((snap) =>
        setDailyStats(
          snap.docs.map((d) => ({
            date: d.id,
            views: Number(d.data().views || 0),
          }))
        )
      )
      .catch(() => {});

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

  const generateBinaryTemplate = async () => {
    if (!user || generatingTemplate) return;
    setGeneratingTemplate(true);
    try {
      const colRef = collection(db, "stories", storyId, "chapters");
      const baseIndex = chapters.length;
      const createNode = async (title: string, idxOffset: number, flags: { isRoot?: boolean; isEndNode?: boolean }) => {
        const refDoc = await addDoc(colRef, {
          title,
          content: `${title} — ${t("webChapterContentPlaceholder", "Write your chapter text here...")}`,
          wordCount: 8,
          index: baseIndex + idxOffset,
          status: "draft",
          isPublished: false,
          isRoot: flags.isRoot === true,
          isEndNode: flags.isEndNode === true,
          options: [],
          hasPrivateContent: false,
          isPaidLocked: false,
          views: 0,
          likes: 0,
          comments: 0,
          createdAt: serverTimestamp(),
          updatedAt: serverTimestamp(),
        });
        return refDoc.id;
      };

      const end1 = await createNode(`${t("finale", "Finale")} A1`, 3, { isEndNode: true });
      const end2 = await createNode(`${t("finale", "Finale")} A2`, 4, { isEndNode: true });
      const end3 = await createNode(`${t("finale", "Finale")} B1`, 5, { isEndNode: true });
      const end4 = await createNode(`${t("finale", "Finale")} B2`, 6, { isEndNode: true });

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
    setEdOptions(Array.isArray(ch.options) ? ch.options : []);
    setEdAuthorNoteAudioUrl(ch.authorNoteAudioUrl || "");
    setVersionsOpen(false);
    setDraftStatus("");
    setRecoverableDraft(null);

    const chIdx = chapters.findIndex((c) => c.id === ch.id);
    const isOrig = storyData?.isOriginal === true;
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
        // fallback below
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
      const isOrig = storyData?.isOriginal === true;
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
          ? { options: edOptions.filter((o) => o.text.trim()) }
          : {}),
        hasPrivateContent: shouldProtectPrivate,
        isPaidLocked: shouldProtectPrivate,
        paragraphAuthors,
        lastEditedBy: user.uid,
        updatedAt: serverTimestamp(),
      };

      let savedChapId = editingId;
      if (editingId === "__new__") {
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
        if (words > 0) {
          await updateDoc(doc(db, "users", user.uid), {
            "stats.written_words": increment(words),
          }).catch(() => {});
        }
      } else {
        const prevWords = Number(prevChapter?.wordCount || 0);
        const deltaWords = words - prevWords;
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
        if (deltaWords !== 0) {
          await updateDoc(doc(db, "users", user.uid), {
            "stats.written_words": increment(deltaWords),
          }).catch(() => {});
        }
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

  const isAudioBook = storyData?.storyFormat === "audio";

  useEffect(() => {
    return () => {
      if (recTimerRef.current) clearInterval(recTimerRef.current);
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
      if (mediaRecRef.current.state !== "inactive") {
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
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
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
        ? new MediaRecorder(stream, { mimeType: chosenMime })
        : new MediaRecorder(stream);
      rec.ondataavailable = (ev) => {
        if (ev.data && ev.data.size > 0) chunks.push(ev.data);
      };
      rec.onstop = async () => {
        if (recTimerRef.current) {
          clearInterval(recTimerRef.current);
          recTimerRef.current = null;
        }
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
        const file = new File([blob], `record_${Date.now()}.${ext}`, {
          type: safeMime,
        });
        const saveAsVoiceNote = opts?.forceVoiceNote || !isAudioBook;
        if (saveAsVoiceNote) {
          setUploadingVoiceNote(true);
          try {
            const url = await uploadAuthorVoiceNoteFile({
              storyId,
              cid,
              uid: user.uid,
              file,
              persistToDoc: Boolean(cid && cid !== "__new__"),
            });
            if (editingId === cid || opts?.isEditor) {
              setEdAuthorNoteAudioUrl(url);
            }
            setStatusMsg(
              t(
                "webVoiceNoteSavedMsg",
                "Author's voice note saved to this chapter!"
              )
            );
          } catch (uploadErr) {
            console.error("Voice note upload failed:", uploadErr);
            setStatusMsg(
              `${t("voiceNoteUploadError", "Voice note upload failed")}: ${
                uploadErr instanceof Error ? uploadErr.message : String(uploadErr)
              }`
            );
          } finally {
            setUploadingVoiceNote(false);
          }
        } else {
          setUploadingVoiceNote(true);
          try {
            await uploadNarrationFile({
              storyId,
              cid,
              uid: user.uid,
              narratorName: getAuthorNameDisplay(profile?.name || user.displayName, t),
              narratorPhoto: profile?.profilePic || user.photoURL || "",
              file,
            });
            setStatusMsg(t("webMicRecordingUploaded", "Microphone recording uploaded!"));
          } catch (uploadErr) {
            console.error("Narration upload failed:", uploadErr);
            setStatusMsg(
              `${t("voiceNoteUploadError", "Audio upload failed")}: ${
                uploadErr instanceof Error ? uploadErr.message : String(uploadErr)
              }`
            );
          } finally {
            setUploadingVoiceNote(false);
          }
        }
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
    const saveAsVoiceNote = opts?.forceVoiceNote || !isAudioBook;
    if (saveAsVoiceNote) {
      setUploadingVoiceNote(true);
      try {
        const url = await uploadAuthorVoiceNoteFile({
          storyId,
          cid,
          uid: user.uid,
          file,
          persistToDoc: Boolean(cid && cid !== "__new__"),
        });
        if (editingId === cid || opts?.isEditor) {
          setEdAuthorNoteAudioUrl(url);
        }
        setStatusMsg(
          t("webVoiceNoteSavedMsg", "Author's voice note saved to this chapter!")
        );
      } catch (uploadErr) {
        console.error("Voice note file upload failed:", uploadErr);
        setStatusMsg(
          `${t("voiceNoteUploadError", "Voice note upload failed")}: ${
            uploadErr instanceof Error ? uploadErr.message : String(uploadErr)
          }`
        );
      } finally {
        setUploadingVoiceNote(false);
      }
      return;
    }
    setUploadingVoiceNote(true);
    try {
      await uploadNarrationFile({
        storyId,
        cid,
        uid: user.uid,
        narratorName: getAuthorNameDisplay(profile?.name || user.displayName, t),
        narratorPhoto: profile?.profilePic || user.photoURL || "",
        file,
      });
      setStatusMsg(t("webAudioNarrationUploaded", "Audio chapter narration uploaded!"));
    } catch (uploadErr) {
      console.error("Audio narration upload failed:", uploadErr);
      setStatusMsg(
        `${t("voiceNoteUploadError", "Audio upload failed")}: ${
          uploadErr instanceof Error ? uploadErr.message : String(uploadErr)
        }`
      );
    } finally {
      setUploadingVoiceNote(false);
    }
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
      const isAudio = stStoryFormat === "audio";

      await updateDoc(doc(db, "stories", storyId), {
        title: cleanTitle,
        title_lowercase: cleanTitle.toLowerCase(),
        summary: stSummary.trim(),
        category: stCategories[0],
        categories: stCategories.slice(0, 3),
        tags: stTags,
        mainCharacters: stMainCharacters,
        language: stLanguage || "tr",
        storyFormat: stStoryFormat,
        readingFormat: stStoryFormat,
        format: stStoryFormat,
        isAudioStory: isAudio,
        hasAudio: isAudio,
        targetAudience: stTargetAudience,
        isMature: stIsMature,
        copyright: stCopyright || "allRightsReserved",
        customChapterPrice: safePrice,
        freeChapters: safeFree,
        buyAllDiscount: safeDiscount,
        updatedAt: serverTimestamp(),
      });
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
  const myAuthorEntry = authorsRoster.find((a) => a.uid === user?.uid);

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <Link
            href="/studio"
            className="text-xs font-semibold text-ink-muted hover:text-coral inline-flex items-center gap-1"
          >
            <ArrowLeft className="h-3.5 w-3.5" />
            <span>{t("webStudioHomeLink", "Studio Home")}</span>
          </Link>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {storyData ? getStoryTitleDisplay(String(storyData.title || ""), t) : t("loading", "Loading...")}
          </h1>
          <div className="flex flex-wrap items-center gap-2">
            {isScheduled ? (
              <span className="inline-flex items-center gap-1 rounded-[6px] bg-amber-500/15 border border-amber-500/40 px-2.5 py-1 folio-mono text-[10.5px] font-bold text-amber-600 dark:text-amber-400">
                <CalendarClock className="h-3.5 w-3.5" />
                {t("studioBadgeScheduledUpper", "SCHEDULED")}
              </span>
            ) : (
              <span className={`folio-badge ${isPublished ? "folio-badge-petrol" : ""}`}>
                {isPublished ? t("webBadgePublishedUpper", "PUBLISHED") : t("webBadgeDraftUpper", "DRAFT")}
              </span>
            )}
            {coAuthorIds.length > 0 && (
              <span
                className="folio-badge !text-white !border-transparent"
                style={{ backgroundColor: "#2563EB" }}
              >
                <Users className="h-3 w-3" /> {t("coAuthorBadgeUpper", "CO-AUTHORED")}
              </span>
            )}
            {isInteractive && (
              <span className="folio-badge folio-badge-coral">
                <GitBranch className="h-3 w-3" /> {t("webInteractiveUpper", "INTERACTIVE")}
              </span>
            )}
            {authorsRoster.length > 1 &&
              authorsRoster.map((a) => (
                <span
                  key={a.uid}
                  className="inline-flex items-center gap-1.5 rounded-full border px-2.5 py-0.5 text-[11px] font-bold"
                  style={{
                    borderColor: hexToRgba(a.color, 0.45),
                    backgroundColor: hexToRgba(a.color, 0.1),
                    color: a.color,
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
        </div>

        <div className="flex flex-wrap gap-2">
          <Link href={`/story/${storyId}`} className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs">
            <Eye className="h-3.5 w-3.5" />
            <span>{t("webReaderPageLink", "Reader Page")}</span>
          </Link>
          {canEditPrimarySettings && !isPublished && (
            <button
              type="button"
              onClick={openScheduleModal}
              className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs cursor-pointer border-amber-500/45 text-amber-600 dark:text-amber-400 hover:!border-amber-500"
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
              className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs cursor-pointer"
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
                <div className="rounded-[14px] border border-border-subtle bg-canvas p-4 space-y-3">
                  <div className="flex items-center justify-between">
                    <span className="text-xs font-bold">
                      {t("webInteractiveBranchOptions", "Interactive Branching Choices")}
                    </span>
                    <button
                      type="button"
                      onClick={() =>
                        setEdOptions((prev) => [
                          ...prev,
                          { id: `opt_${Date.now()}`, text: "", targetNodeId: "" },
                        ])
                      }
                      className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-xs"
                    >
                      + {t("webAddChoiceBtn", "Add Choice")}
                    </button>
                  </div>
                  {edOptions.map((opt, idx) => (
                    <div key={opt.id} className="grid grid-cols-1 sm:grid-cols-12 gap-2 items-center">
                      <input
                        type="text"
                        value={opt.text}
                        onChange={(e) =>
                          setEdOptions((prev) =>
                            prev.map((x, i) => (i === idx ? { ...x, text: e.target.value } : x))
                          )
                        }
                        placeholder={t("webChoiceTextExample", "Choice text (e.g., Open the door)")}
                        className="sm:col-span-6 h-9 rounded-[10px] border border-border-subtle bg-card px-3 text-xs"
                      />
                      <select
                        value={opt.targetNodeId}
                        onChange={(e) =>
                          setEdOptions((prev) =>
                            prev.map((x, i) =>
                              i === idx ? { ...x, targetNodeId: e.target.value } : x
                            )
                          )
                        }
                        className="sm:col-span-5 h-9 rounded-[10px] border border-border-subtle bg-card px-2 text-xs"
                      >
                        <option value="">{t("webSelectTargetNodeOption", "Select target chapter/node...")}</option>
                        {chapters.map((c, cIdx) => (
                          <option key={c.id} value={c.id}>
                            {getChapterTitleDisplay(c.title, cIdx, t)}
                          </option>
                        ))}
                      </select>
                      <button
                        type="button"
                        onClick={() => setEdOptions((prev) => prev.filter((_, i) => i !== idx))}
                        className="sm:col-span-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer flex justify-center"
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                    </div>
                  ))}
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
                {edAuthorNoteAudioUrl && (
                  <audio controls src={edAuthorNoteAudioUrl} className="w-full h-9" />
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
                  {isInteractive && (
                    <>
                      <label className="flex items-center gap-2 cursor-pointer">
                        <input
                          type="checkbox"
                          checked={edIsRoot}
                          onChange={(e) => setEdIsRoot(e.target.checked)}
                        />
                        <span>{t("webStartNodeLabel", "Start Node")}</span>
                      </label>
                      <label className="flex items-center gap-2 cursor-pointer">
                        <input
                          type="checkbox"
                          checked={edIsEndNode}
                          onChange={(e) => setEdIsEndNode(e.target.checked)}
                        />
                        <span>{t("webFinalEndNodeLabel", "Final / End Node")}</span>
                      </label>
                    </>
                  )}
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
                  onGenerateBinaryTemplate={generateBinaryTemplate}
                  generatingTemplate={generatingTemplate}
                />
              )}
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
                      className="py-3.5 flex flex-wrap items-center justify-between gap-3"
                    >
                      <div className="min-w-0">
                        <div className="flex items-center gap-2">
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
                        {ch.authorNoteAudioUrl && (
                          <audio
                            controls
                            src={ch.authorNoteAudioUrl}
                            className="mt-2 h-8 w-full max-w-xs"
                          />
                        )}
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        {!isAudioBook && (ch.audioUrl || ch.isAudioChapter) && (
                          <button
                            type="button"
                            onClick={() => handleConvertAudioToVoiceNote(ch)}
                            className="folio-btn folio-btn-coral !py-1.5 !px-2.5 !text-xs"
                          >
                            <RotateCcw className="h-3.5 w-3.5" />
                            <span>
                              {t("webConvertToVoiceNoteBtn", "Convert to Voice Note")}
                            </span>
                          </button>
                        )}
                        <button
                          type="button"
                          onClick={() => toggleTeleprompter(ch)}
                          className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs"
                        >
                          <FileText className="h-3.5 w-3.5 text-coral" />
                          <span>{t("webTeleprompterBtn", "Script")}</span>
                        </button>
                        <button
                          type="button"
                          onClick={() => toggleMicRecording(ch.id)}
                          disabled={uploadingVoiceNote}
                          className={`folio-btn !py-1.5 !px-2.5 !text-xs ${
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
                            className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs !text-[var(--status-danger)]"
                          >
                            <Trash2 className="h-3.5 w-3.5" />
                          </button>
                        )}
                        <button
                          type="button"
                          onClick={() => openEditChapter(ch)}
                          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                        >
                          {t("edit", "Edit")}
                        </button>
                        <button
                          type="button"
                          onClick={() => handleDeleteChapter(ch.id)}
                          className="rounded-[10px] border border-border-subtle p-2 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      </div>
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

      {/* TAB 5: ANALYTICS */}
      {tab === "analytics" && (
        <div className="space-y-5">
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">
                {t("webReadsStatUpper", "READS")}
              </div>
              <div className="folio-display text-2xl font-bold text-coral">
                {formatCompactNumber(stats.views || 0)}
              </div>
            </div>
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">
                {t("webLikesStatUpper", "LIKES")}
              </div>
              <div className="folio-display text-2xl font-bold">
                {formatCompactNumber(stats.likes || 0)}
              </div>
            </div>
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">
                {t("webCommentsUpper", "COMMENTS")}
              </div>
              <div className="folio-display text-2xl font-bold">
                {formatCompactNumber(stats.comments || 0)}
              </div>
            </div>
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">
                {t("webWordsUpper", "WORDS")}
              </div>
              <div className="folio-display text-2xl font-bold">
                {formatCompactNumber(stats.totalWords || 0)}
              </div>
            </div>
          </div>

          <div className="folio-bento p-6 space-y-3">
            <h3 className="folio-display text-lg font-bold">
              {t("webDailyReadStatsTitle", "Recent Daily Reading Data")}
            </h3>
            {dailyStats.length === 0 ? (
              <p className="text-sm text-ink-muted">
                {t("webNoDailyStatsYet", "No daily reading data yet.")}
              </p>
            ) : (
              <div className="grid grid-cols-2 sm:grid-cols-7 gap-2">
                {dailyStats.map((d) => (
                  <div key={d.date} className="folio-bento-elevated p-3 text-center">
                    <div className="folio-mono text-[10px] text-ink-muted">{d.date}</div>
                    <div className="font-bold text-sm text-coral">{d.views}</div>
                  </div>
                ))}
              </div>
            )}
          </div>

          {chapters.length > 0 && (
            <div className="folio-bento p-6 space-y-3">
              <h3 className="folio-display text-lg font-bold">
                {t("webChapterPerformanceTitle", "Chapter Engagement Breakdown")}
              </h3>
              <div className="space-y-2.5">
                {(() => {
                  const maxViews = Math.max(1, ...chapters.map((c) => c.views || 0));
                  return chapters.map((ch, idx) => {
                    const pct = Math.round(((ch.views || 0) / maxViews) * 100);
                    return (
                      <div key={ch.id} className="space-y-1">
                        <div className="flex items-center justify-between text-xs">
                          <span className="font-semibold truncate">
                            {idx + 1}. {getChapterTitleDisplay(ch.title, idx, t)}
                          </span>
                          <span className="folio-mono text-ink-muted shrink-0">
                            {formatCompactNumber(ch.views || 0)} {t("webReadsStatUpper", "READS").toLowerCase()} · {ch.wordCount} {t("words", "words").toLowerCase()}
                          </span>
                        </div>
                        <div className="h-2 w-full rounded-full bg-canvas border border-border-subtle overflow-hidden">
                          <div className="h-full bg-coral rounded-full" style={{ width: `${pct}%` }} />
                        </div>
                      </div>
                    );
                  });
                })()}
              </div>
            </div>
          )}
        </div>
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

              {/* Language, Format, Target Audience & +18 */}
              <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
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
                    {t("webStoryFormatLabel", "Story Format")}
                  </label>
                  <select
                    value={stStoryFormat}
                    onChange={(e) =>
                      setStStoryFormat(
                        e.target.value as "text" | "audio" | "interactive"
                      )
                    }
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
                  >
                    <option value="text">{t("webFormatWrittenStory", "Written Story")}</option>
                    <option value="audio">{t("webFormatAudioStory", "Audio Story")}</option>
                    <option value="interactive">{t("webInteractiveTool", "Interactive")}</option>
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

            {/* Pricing Section (Strict Single-Currency + Explicit Max Chapter Coin Limit) */}
            <div className="folio-bento p-6 space-y-5">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <div>
                  <h3 className="folio-display text-lg font-bold">
                    {t("pricingSectionTitle", "Chapter Pricing & Payout")}
                  </h3>
                  <p className="text-xs text-ink-secondary mt-0.5">
                    {t(
                      "pricingRulesShortSummary",
                      "Chapter price must be between {min} and {max} Codex Coins (1 Coin = {coinPrice}). Exceeding the maximum cap is not allowed.",
                      {
                        min: economy.minChapterPrice,
                        max: economy.maxChapterPrice,
                        coinPrice: isTr
                          ? `${economy.baseCoinPriceTL.toFixed(0)} ₺`
                          : `$${economy.baseCoinPriceUSD.toFixed(2)}`,
                      }
                    )}
                  </p>
                </div>
                <span className="folio-badge folio-badge-coral">
                  {t("pricingMaxCoinsBadge", "MAX {max} COINS", {
                    max: economy.maxChapterPrice,
                  })}
                </span>
              </div>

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
                const earnedCoins = Math.round(safePrice * economy.authorShare * 100) / 100;
                const netTL =
                  earnedCoins * economy.coinPayoutTL * (1 - economy.withdrawalTaxRate);
                const netUSD =
                  earnedCoins * economy.coinPayoutUSD * (1 - economy.withdrawalTaxRate);
                const netUnitTL = economy.coinPayoutTL * (1 - economy.withdrawalTaxRate);
                const netUnitUSD = economy.coinPayoutUSD * (1 - economy.withdrawalTaxRate);
                const sharePct = Math.round(economy.authorShare * 100);
                return (
                  <div className="rounded-[14px] border border-[var(--status-success)]/25 bg-[var(--status-success)]/5 p-4 space-y-2.5 text-xs">
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <span className="text-ink-secondary">
                        {t("pricingStandardChapterReader", "Standard Chapter Price (Reader):")}
                      </span>
                      <span className="folio-mono font-bold text-ink-primary">
                        {t("pricingCoinsApprox", "{coins} Coins (≈ {price})", {
                          coins: safePrice,
                          price: isTr
                            ? `${readerTL.toFixed(2)} ₺`
                            : `$${readerUSD.toFixed(2)}`,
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
                              ? `${netTL.toFixed(2)} ₺`
                              : `$${netUSD.toFixed(3)}`,
                          }
                        )}
                      </span>
                    </div>
                    <p className="text-[11px] text-ink-muted">
                      {t(
                        "pricingPayoutMaxFootnote",
                        "1 Earned Coin = {payoutUnit} · Maximum allowed price: {max} Coins (≈ {maxCurrency}).",
                        {
                          payoutUnit: isTr
                            ? `${netUnitTL.toFixed(2)} ₺`
                            : `$${netUnitUSD.toFixed(3)}`,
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
            </div>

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
    </div>
  );
}
