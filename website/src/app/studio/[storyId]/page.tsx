"use client";

import React, { use, useEffect, useState } from "react";
import Link from "next/link";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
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
  updateDoc,
  where,
} from "firebase/firestore";
import { getDownloadURL, getStorage, ref, uploadBytes } from "firebase/storage";
import {
  ArrowLeft,
  BarChart3,
  BookOpen,
  CheckCircle2,
  Compass,
  Edit3,
  Eye,
  GitBranch,
  HelpCircle,
  Image as ImageIcon,
  Mic,
  Plus,
  Save,
  Trash2,
  Users,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { StoryWorldEditor } from "@/components/StoryWorldEditor";
import { extractCleanChapterText, formatCompactNumber } from "@/lib/content-parser";
import { db, firebaseApp } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { ALL_CATEGORIES } from "@/lib/types";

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
  isRoot?: boolean;
  isEndNode?: boolean;
  options?: Array<{ id: string; text: string; targetNodeId: string }>;
  audioUrl?: string;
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
  const audioRef = ref(
    storage,
    `narrations/${storyId}/${cid}/${uid}_${Date.now()}.m4a`
  );
  await uploadBytes(audioRef, file, {
    contentType: file.type || "audio/mp4",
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
  });
}

export default function StoryDashboardPage({
  params,
}: {
  params: Promise<{ storyId: string }>;
}) {
  const { storyId } = use(params);
  const { user, profile } = useAuth();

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
  const [edPublished, setEdPublished] = useState(true);
  const [edIsRoot, setEdIsRoot] = useState(false);
  const [edIsEndNode, setEdIsEndNode] = useState(false);
  const [edOptions, setEdOptions] = useState<
    Array<{ id: string; text: string; targetNodeId: string }>
  >([]);
  const [recordingCid, setRecordingCid] = useState<string | null>(null);
  const mediaRecRef = React.useRef<MediaRecorder | null>(null);
  const [savingChapter, setSavingChapter] = useState(false);
  const [pollQuestion, setPollQuestion] = useState("");
  const [pollOptions, setPollOptions] = useState("");

  // Story Settings Form
  const [stTitle, setStTitle] = useState("");
  const [stSummary, setStSummary] = useState("");
  const [stCategory, setStCategory] = useState("");
  const [stPrice, setStPrice] = useState(5);
  const [stFreeChapters, setStFreeChapters] = useState(3);
  const [stDiscount, setStDiscount] = useState(20);

  // Co-author search
  const [coSearch, setCoSearch] = useState("");
  const [coResults, setCoResults] = useState<Array<{ uid: string; name: string }>>([]);

  // Quiz Builder
  const [quizEnabled, setQuizEnabled] = useState(false);
  const [quizQuestionDraft, setQuizQuestionDraft] = useState("");
  const [quizQuestions, setQuizQuestions] = useState<
    Array<{ question: string; options: Array<{ text: string; characterName: string }> }>
  >([]);

  useEffect(() => {
    const unsubStory = onSnapshot(doc(db, "stories", storyId), (snap) => {
      if (!snap.exists()) return;
      const d = snap.data() as Record<string, unknown>;
      setStoryData(d);
      setStTitle(String(d.title || ""));
      setStSummary(String(d.summary || d.blurb || ""));
      setStCategory(
        String(d.category || (Array.isArray(d.categories) ? d.categories[0] : "") || ALL_CATEGORIES[0])
      );
      setStPrice(Number(d.customChapterPrice ?? 5));
      setStFreeChapters(Number(d.freeChapters ?? 3));
      setStDiscount(Number(d.buyAllDiscount ?? 20));
      const cq = (d.characterQuiz as Record<string, unknown>) || {};
      setQuizEnabled(cq.enabled === true);
      if (Array.isArray(cq.questions)) {
        setQuizQuestions(
          cq.questions as Array<{
            question: string;
            options: Array<{ text: string; characterName: string }>;
          }>
        );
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
                title: String(c.title || "Bölüm"),
                content: extractCleanChapterText(c.content),
                wordCount: Number(c.wordCount || 0),
                status: String(c.status || "published"),
                isPublished: c.isPublished !== false && c.status !== "draft",
                hasPrivateContent: c.hasPrivateContent === true,
                isPaidLocked: c.isPaidLocked === true,
                isRoot: c.isRoot === true,
                isEndNode: c.isEndNode === true,
                options: Array.isArray(c.options) ? c.options : [],
                audioUrl: c.audioUrl ? String(c.audioUrl) : undefined,
              };
            })
            .sort((a, b) => a.index - b.index)
        );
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
    };
  }, [storyId]);

  const startNewChapter = () => {
    setEditingId("__new__");
    setEdTitle(`Bölüm ${chapters.length + 1}`);
    setEdContent("");
    setEdPublished(true);
    setEdIsRoot(chapters.length === 0);
    setEdIsEndNode(false);
    setEdOptions([]);
  };

  const openEditChapter = async (ch: StudioChapter) => {
    setEditingId(ch.id);
    setEdTitle(ch.title);
    setEdPublished(ch.isPublished);
    setEdIsRoot(ch.isRoot === true);
    setEdIsEndNode(ch.isEndNode === true);
    setEdOptions(Array.isArray(ch.options) ? ch.options : []);

    const chIdx = chapters.findIndex((c) => c.id === ch.id);
    const isOrig = storyData?.isOriginal === true;
    const freeCount = Math.max(0, Number(storyData?.freeChapters ?? 3));
    const checkPrivate =
      ch.hasPrivateContent === true ||
      ch.isPaidLocked === true ||
      (isOrig && chIdx >= freeCount);

    if (checkPrivate && !ch.content.trim()) {
      setEdContent("Ücretli bölüm metni yükleniyor...");
      try {
        const privSnap = await getDoc(
          doc(db, "stories", storyId, "chapters", ch.id, "private", "content")
        );
        if (privSnap.exists()) {
          setEdContent(extractCleanChapterText(privSnap.data()?.content));
          return;
        }
      } catch {
        // fallback below
      }
    }
    setEdContent(ch.content);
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

      const basePayload = {
        title: edTitle.trim(),
        wordCount: words,
        status: edPublished ? "published" : "draft",
        isPublished: edPublished,
        isRoot: edIsRoot,
        isEndNode: edIsEndNode,
        ...(storyData?.storyFormat === "interactive"
          ? { options: edOptions.filter((o) => o.text.trim()) }
          : {}),
        hasPrivateContent: shouldProtectPrivate,
        isPaidLocked: shouldProtectPrivate,
        updatedAt: serverTimestamp(),
      };

      let savedChapId = editingId;
      if (editingId === "__new__") {
        const ref = await addDoc(collection(db, "stories", storyId, "chapters"), {
          ...basePayload,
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
          ...(edPublished ? { lastChapterAt: serverTimestamp() } : {}),
        }).catch(() => {});
      } else {
        await updateDoc(
          doc(db, "stories", storyId, "chapters", editingId),
          {
            ...basePayload,
            content: shouldProtectPrivate ? deleteField() : edContent,
          }
        );
        await updateDoc(doc(db, "stories", storyId), {
          updatedAt: serverTimestamp(),
          ...(edPublished ? { lastChapterAt: serverTimestamp() } : {}),
        }).catch(() => {});
        // Save snapshot in chapter versions subcollection (author-only rule)
        await addDoc(
          collection(db, "stories", storyId, "chapters", editingId, "versions"),
          {
            title: edTitle.trim(),
            content: edContent,
            createdAt: serverTimestamp(),
          }
        ).catch(() => {});
      }

      if (shouldProtectPrivate) {
        await setDoc(
          doc(db, "stories", storyId, "chapters", savedChapId, "private", "content"),
          {
            content: edContent,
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

      setEditingId(null);
      setStatusMsg("Bölüm kaydedildi!");
    } finally {
      setSavingChapter(false);
    }
  };

  const handleDeleteChapter = async (cid: string) => {
    if (!confirm("Bölümü silmek istiyor musun?")) return;
    await deleteDoc(doc(db, "stories", storyId, "chapters", cid, "private", "content")).catch(
      () => {}
    );
    await deleteDoc(doc(db, "stories", storyId, "chapters", cid));
    await updateDoc(doc(db, "stories", storyId), {
      "stats.chapters": increment(-1),
    }).catch(() => {});
  };

  const toggleMicRecording = async (cid: string) => {
    if (!user) return;
    if (recordingCid === cid && mediaRecRef.current) {
      mediaRecRef.current.stop();
      setRecordingCid(null);
      return;
    }
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      const chunks: BlobPart[] = [];
      const rec = new MediaRecorder(stream);
      rec.ondataavailable = (ev) => {
        if (ev.data.size > 0) chunks.push(ev.data);
      };
      rec.onstop = async () => {
        stream.getTracks().forEach((t) => t.stop());
        const blob = new Blob(chunks, { type: rec.mimeType || "audio/webm" });
        const file = new File([blob], `record_${Date.now()}.webm`, {
          type: blob.type || "audio/webm",
        });
        await uploadNarrationFile({
          storyId,
          cid,
          uid: user.uid,
          narratorName: profile?.name || user.displayName || "Yazar",
          narratorPhoto: profile?.profilePic || user.photoURL || "",
          file,
        });
        setStatusMsg("Mikrofon kaydı yüklendi!");
      };
      mediaRecRef.current = rec;
      rec.start();
      setRecordingCid(cid);
    } catch {
      setStatusMsg("Mikrofon izni alınamadı.");
    }
  };

  const handleAudioUpload = async (
    cid: string,
    e: React.ChangeEvent<HTMLInputElement>
  ) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    await uploadNarrationFile({
      storyId,
      cid,
      uid: user.uid,
      narratorName: profile?.name || user.displayName || "Yazar",
      narratorPhoto: profile?.profilePic || user.photoURL || "",
      file,
    });
    setStatusMsg("Sesli bölüm anlatımı yüklendi!");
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
        ? "Hikaye yayına alındı! Takipçilerine bildirim gönderiliyor."
        : "Hikaye taslağa çekildi."
    );
  };

  const toggleCompletedStory = async () => {
    if (!storyData) return;
    const next = storyData.isCompleted !== true;
    await updateDoc(doc(db, "stories", storyId), { isCompleted: next });
  };

  const handleSaveSettings = async (e: React.FormEvent) => {
    e.preventDefault();
    await updateDoc(doc(db, "stories", storyId), {
      title: stTitle.trim(),
      summary: stSummary.trim(),
      category: stCategory,
      categories: [stCategory],
      customChapterPrice:
        Number.isFinite(Number(stPrice)) && Number(stPrice) > 0
          ? Math.floor(Number(stPrice))
          : 5,
      freeChapters: Number.isFinite(Number(stFreeChapters))
        ? Math.max(0, Math.floor(Number(stFreeChapters)))
        : 3,
      buyAllDiscount: Number.isFinite(Number(stDiscount))
        ? Math.min(90, Math.max(0, Math.floor(Number(stDiscount))))
        : 20,
      updatedAt: serverTimestamp(),
    });
    setStatusMsg("Hikaye ayarları ve ücretlendirme güncellendi.");
  };

  const handleCoverUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user) return;
    const url = await uploadCompressedWebImage({
      file,
      storagePath: `story_covers/${user.uid}_${storyId}_${Date.now()}.jpg`,
      preset: "cover",
    });
    await updateDoc(doc(db, "stories", storyId), { coverUrl: url, img: url });
    setStatusMsg("Kapak sıkıştırılarak güncellendi!");
  };

  const handleSearchCoAuthors = async (e: React.FormEvent) => {
    e.preventDefault();
    const qStr = coSearch.trim().toLowerCase();
    if (!qStr) return;
    const snap = await getDocs(
      query(
        collection(db, "users"),
        orderBy("name_lowercase"),
        where("name_lowercase", ">=", qStr),
        where("name_lowercase", "<=", `${qStr}\uf8ff`),
        limit(10)
      )
    );
    setCoResults(
      snap.docs.map((d) => ({
        uid: d.id,
        name: String(d.data().name || d.data().username || "Kullanıcı"),
      }))
    );
  };

  const addCoAuthor = async (u: { uid: string; name: string }) => {
    await updateDoc(doc(db, "stories", storyId), {
      coAuthorIds: arrayUnion(u.uid),
      [`coAuthorNames.${u.uid}`]: u.name,
    });
    setCoResults([]);
    setCoSearch("");
  };

  const removeCoAuthor = async (uid: string) => {
    await updateDoc(doc(db, "stories", storyId), {
      coAuthorIds: arrayRemove(uid),
    });
  };

  const handleSaveQuiz = async () => {
    await updateDoc(doc(db, "stories", storyId), {
      characterQuiz: {
        enabled: quizEnabled,
        questions: quizQuestions,
        updatedAt: serverTimestamp(),
      },
    });
    setStatusMsg("Karakter testi kaydedildi.");
  };

  const isInteractive = storyData?.storyFormat === "interactive";
  const isPublished = storyData?.isPublished === true;
  const stats = (storyData?.stats as Record<string, number>) || {};
  const coAuthorIds = Array.isArray(storyData?.coAuthorIds)
    ? (storyData?.coAuthorIds as string[])
    : [];
  const coAuthorNames = (storyData?.coAuthorNames as Record<string, string>) || {};

  return (
    <div className="mx-auto max-w-[1320px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <Link
            href="/studio"
            className="text-xs font-semibold text-ink-muted hover:text-coral inline-flex items-center gap-1"
          >
            <ArrowLeft className="h-3.5 w-3.5" />
            <span>Stüdyo Ana Sayfası</span>
          </Link>
          <h1 className="folio-display text-2xl sm:text-3xl font-bold">
            {String(storyData?.title || "Yükleniyor...")}
          </h1>
          <div className="flex flex-wrap gap-2">
            <span className={`folio-badge ${isPublished ? "folio-badge-petrol" : ""}`}>
              {isPublished ? "YAYINDA" : "TASLAK"}
            </span>
            {isInteractive && (
              <span className="folio-badge folio-badge-coral">
                <GitBranch className="h-3 w-3" /> İNTERAKTİF
              </span>
            )}
          </div>
        </div>

        <div className="flex flex-wrap gap-2">
          <Link href={`/story/${storyId}`} className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs">
            <Eye className="h-3.5 w-3.5" />
            <span>Okur Sayfası</span>
          </Link>
          <button
            type="button"
            onClick={togglePublishStory}
            className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
          >
            <CheckCircle2 className="h-3.5 w-3.5" />
            <span>{isPublished ? "Taslağa Çek" : "Hikayeyi Yayınla"}</span>
          </button>
        </div>
      </div>

      {statusMsg && (
        <div className="folio-bento p-3.5 text-sm font-semibold text-coral">{statusMsg}</div>
      )}

      {/* Dashboard Tabs */}
      <div className="flex flex-wrap gap-2">
        {[
          { k: "chapters", l: isInteractive ? `Düğümler (${chapters.length})` : `Bölümler (${chapters.length})`, i: BookOpen },
          { k: "world", l: "Hikaye Dünyası", i: Compass },
          { k: "collaborators", l: "Ortak Yazarlar", i: Users },
          { k: "quiz", l: "Karakter Testi", i: HelpCircle },
          { k: "analytics", l: "Analitik", i: BarChart3 },
          { k: "settings", l: "Ayarlar & Ücretlendirme", i: Edit3 },
        ].map((t) => {
          const Icon = t.i;
          return (
            <button
              key={t.k}
              type="button"
              onClick={() => setTab(t.k as typeof tab)}
              className={`folio-btn !py-2 !px-3.5 !text-xs ${
                tab === t.k ? "folio-btn-coral" : "folio-btn-outline"
              }`}
            >
              <Icon className="h-3.5 w-3.5" />
              <span>{t.l}</span>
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
                  {editingId === "__new__" ? "Yeni Bölüm / Düğüm" : "Bölümü Düzenle"}
                </h2>
                <button
                  type="button"
                  onClick={() => setEditingId(null)}
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                >
                  Listeye Dön
                </button>
              </div>

              <input
                type="text"
                required
                value={edTitle}
                onChange={(e) => setEdTitle(e.target.value)}
                placeholder="Bölüm başlığı"
                className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-4 text-base font-bold"
              />

              <textarea
                rows={16}
                value={edContent}
                onChange={(e) => setEdContent(e.target.value)}
                placeholder="Bölüm metnini buraya yaz..."
                className="w-full rounded-[14px] border border-border-subtle bg-canvas p-4 font-serif text-base leading-relaxed focus:border-coral focus:outline-none"
              />

              <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                <input
                  type="text"
                  value={pollQuestion}
                  onChange={(e) => setPollQuestion(e.target.value)}
                  placeholder="Opsiyonel Bölüm Anketi Sorusu"
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
                <input
                  type="text"
                  value={pollOptions}
                  onChange={(e) => setPollOptions(e.target.value)}
                  placeholder="Seçenekler (virgülle ayır: Evet, Hayır)"
                  className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-xs"
                />
              </div>

              {isInteractive && (
                <div className="rounded-[14px] border border-border-subtle bg-canvas p-4 space-y-3">
                  <div className="flex items-center justify-between">
                    <span className="text-xs font-bold">İnteraktif Dallanma Seçenekleri</span>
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
                      + Seçenek Ekle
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
                        placeholder="Seçenek metni (örn: Kapıyı aç)"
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
                        <option value="">Hedef bölüm/düğüm seç...</option>
                        {chapters.map((c) => (
                          <option key={c.id} value={c.id}>
                            {c.title}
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

              <div className="flex flex-wrap items-center justify-between gap-4 pt-2">
                <div className="flex flex-wrap gap-4 text-xs font-semibold">
                  <label className="flex items-center gap-2 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={edPublished}
                      onChange={(e) => setEdPublished(e.target.checked)}
                    />
                    <span>Yayınla</span>
                  </label>
                  {isInteractive && (
                    <>
                      <label className="flex items-center gap-2 cursor-pointer">
                        <input
                          type="checkbox"
                          checked={edIsRoot}
                          onChange={(e) => setEdIsRoot(e.target.checked)}
                        />
                        <span>Başlangıç Düğümü</span>
                      </label>
                      <label className="flex items-center gap-2 cursor-pointer">
                        <input
                          type="checkbox"
                          checked={edIsEndNode}
                          onChange={(e) => setEdIsEndNode(e.target.checked)}
                        />
                        <span>Final / Son Düğüm</span>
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
                  <span>{savingChapter ? "Kaydediliyor..." : "Kaydet"}</span>
                </button>
              </div>
            </form>
          ) : (
            <div className="folio-bento p-6 space-y-4">
              <div className="flex items-center justify-between">
                <h2 className="folio-display text-xl font-bold">Bölüm Listesi</h2>
                <button
                  type="button"
                  onClick={startNewChapter}
                  className="folio-btn folio-btn-coral !py-2 !px-4 !text-xs"
                >
                  <Plus className="h-4 w-4" />
                  <span>Yeni Bölüm Ekle</span>
                </button>
              </div>

              {chapters.length === 0 ? (
                <p className="py-8 text-center text-sm text-ink-muted">
                  Henüz bölüm yazılmamış. &quot;Yeni Bölüm Ekle&quot; butonuna bas.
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
                          <strong className="text-sm">{ch.title}</strong>
                          <span className="folio-badge !text-[10px]">
                            {ch.isPublished ? "Yayında" : "Taslak"}
                          </span>
                          {ch.audioUrl && (
                            <span className="folio-badge folio-badge-petrol !text-[10px]">
                              SESLİ
                            </span>
                          )}
                        </div>
                        <div className="folio-mono text-[11px] text-ink-muted mt-1">
                          {ch.wordCount} kelime
                        </div>
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        <button
                          type="button"
                          onClick={() => toggleMicRecording(ch.id)}
                          className={`folio-btn !py-1.5 !px-2.5 !text-xs ${
                            recordingCid === ch.id ? "folio-btn-coral" : "folio-btn-outline"
                          }`}
                        >
                          <Mic className="h-3.5 w-3.5" />
                          <span>{recordingCid === ch.id ? "Kaydı Durdur & Yükle" : "Ses Kaydet"}</span>
                        </button>
                        <label className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer">
                          <Mic className="h-3.5 w-3.5 text-petrol" />
                          <span>Ses Yükle</span>
                          <input
                            type="file"
                            accept="audio/*"
                            onChange={(e) => handleAudioUpload(ch.id, e)}
                            className="sr-only"
                          />
                        </label>
                        <button
                          type="button"
                          onClick={() => openEditChapter(ch)}
                          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                        >
                          Düzenle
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
            </div>
          )}
        </div>
      )}

      {/* TAB 2: STORY WORLD */}
      {tab === "world" && (
        <div className="folio-bento p-6">
          <StoryWorldEditor
            storyId={storyId}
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
        <div className="folio-bento p-6 space-y-4">
          <h2 className="folio-display text-xl font-bold">Ortak Yazarlar</h2>
          <form onSubmit={handleSearchCoAuthors} className="flex gap-2 max-w-md">
            <input
              type="search"
              value={coSearch}
              onChange={(e) => setCoSearch(e.target.value)}
              placeholder="Ortak yazar ara..."
              className="h-10 flex-1 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <button type="submit" className="folio-btn folio-btn-coral">
              Ara
            </button>
          </form>

          {coResults.length > 0 && (
            <div className="flex flex-wrap gap-2">
              {coResults.map((u) => (
                <button
                  key={u.uid}
                  type="button"
                  onClick={() => addCoAuthor(u)}
                  className="folio-badge hover:border-coral cursor-pointer !py-1.5 !px-3"
                >
                  + {u.name} ekle
                </button>
              ))}
            </div>
          )}

          <div className="divide-y divide-border-subtle">
            {coAuthorIds.length === 0 ? (
              <p className="text-sm text-ink-muted py-4">Henüz ortak yazar eklenmemiş.</p>
            ) : (
              coAuthorIds.map((uid) => (
                <div key={uid} className="py-3 flex justify-between items-center text-sm">
                  <span>{coAuthorNames[uid] || uid}</span>
                  <button
                    type="button"
                    onClick={() => removeCoAuthor(uid)}
                    className="text-xs text-[var(--status-danger)] hover:underline cursor-pointer"
                  >
                    Kaldır
                  </button>
                </div>
              ))
            )}
          </div>
        </div>
      )}

      {/* TAB 4: CHARACTER QUIZ */}
      {tab === "quiz" && (
        <div className="folio-bento p-6 space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="folio-display text-xl font-bold">Karakter Testi Editörü</h2>
            <label className="flex items-center gap-2 text-xs font-bold cursor-pointer">
              <input
                type="checkbox"
                checked={quizEnabled}
                onChange={(e) => setQuizEnabled(e.target.checked)}
              />
              <span>Test Aktif</span>
            </label>
          </div>
          <div className="flex gap-2">
            <input
              type="text"
              value={quizQuestionDraft}
              onChange={(e) => setQuizQuestionDraft(e.target.value)}
              placeholder="Yeni soru ekle (örn: Tehlike anında ilk tepkin ne olur?)"
              className="h-10 flex-1 rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <button
              type="button"
              onClick={() => {
                if (!quizQuestionDraft.trim()) return;
                setQuizQuestions((prev) => [
                  ...prev,
                  {
                    question: quizQuestionDraft.trim(),
                    options: [
                      { text: "Cesurca öne atılırım", characterName: "Başrol" },
                      { text: "Strateji kurarım", characterName: "Bilge" },
                    ],
                  },
                ]);
                setQuizQuestionDraft("");
              }}
              className="folio-btn folio-btn-outline"
            >
              Soru Ekle
            </button>
          </div>
          <div className="space-y-2">
            {quizQuestions.map((q, idx) => (
              <div key={idx} className="folio-bento-elevated p-3 flex justify-between items-center text-sm">
                <span>
                  {idx + 1}. {q.question}
                </span>
                <button
                  type="button"
                  onClick={() =>
                    setQuizQuestions((prev) => prev.filter((_, i) => i !== idx))
                  }
                  className="text-[var(--status-danger)] cursor-pointer"
                >
                  <Trash2 className="h-4 w-4" />
                </button>
              </div>
            ))}
          </div>
          <button type="button" onClick={handleSaveQuiz} className="folio-btn folio-btn-coral">
            Testi Kaydet
          </button>
        </div>
      )}

      {/* TAB 5: ANALYTICS */}
      {tab === "analytics" && (
        <div className="space-y-5">
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">OKUNMA</div>
              <div className="folio-display text-2xl font-bold text-coral">
                {formatCompactNumber(stats.views || 0)}
              </div>
            </div>
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">BEĞENİ</div>
              <div className="folio-display text-2xl font-bold">
                {formatCompactNumber(stats.likes || 0)}
              </div>
            </div>
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">YORUM</div>
              <div className="folio-display text-2xl font-bold">
                {formatCompactNumber(stats.comments || 0)}
              </div>
            </div>
            <div className="folio-bento p-5">
              <div className="folio-mono text-xs text-ink-muted">KELİME</div>
              <div className="folio-display text-2xl font-bold">
                {formatCompactNumber(stats.totalWords || 0)}
              </div>
            </div>
          </div>

          <div className="folio-bento p-6 space-y-3">
            <h3 className="folio-display text-lg font-bold">Son Günlük Okuma Verileri</h3>
            {dailyStats.length === 0 ? (
              <p className="text-sm text-ink-muted">Henüz günlük okuma kaydı yok.</p>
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
        </div>
      )}

      {/* TAB 6: SETTINGS & PRICING */}
      {tab === "settings" && (
        <form onSubmit={handleSaveSettings} className="folio-bento p-6 space-y-5">
          <div className="flex flex-wrap items-center justify-between gap-4">
            <h2 className="folio-display text-xl font-bold">Eser Ayarları & Ücretlendirme</h2>
            <label className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs cursor-pointer">
              <ImageIcon className="h-4 w-4 text-coral" />
              <span>Kapak Değiştir (Sıkıştırmalı)</span>
              <input type="file" accept="image/*" onChange={handleCoverUpload} className="sr-only" />
            </label>
          </div>

          <input
            type="text"
            required
            value={stTitle}
            onChange={(e) => setStTitle(e.target.value)}
            className="h-11 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm font-bold"
          />

          <textarea
            rows={4}
            value={stSummary}
            onChange={(e) => setStSummary(e.target.value)}
            className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm"
          />

          <div className="grid grid-cols-1 sm:grid-cols-4 gap-3">
            <div>
              <label className="block text-xs text-ink-secondary mb-1">Kategori</label>
              <select
                value={stCategory}
                onChange={(e) => setStCategory(e.target.value)}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              >
                {ALL_CATEGORIES.map((c) => (
                  <option key={c} value={c}>
                    {c}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label className="block text-xs text-ink-secondary mb-1">Bölüm Fiyatı (Coin)</label>
              <input
                type="number"
                value={stPrice}
                onChange={(e) => setStPrice(Number(e.target.value))}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>
            <div>
              <label className="block text-xs text-ink-secondary mb-1">Ücretsiz İlk Bölüm</label>
              <input
                type="number"
                value={stFreeChapters}
                onChange={(e) => setStFreeChapters(Number(e.target.value))}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>
            <div>
              <label className="block text-xs text-ink-secondary mb-1">Toplu Açma İndirimi (%)</label>
              <input
                type="number"
                value={stDiscount}
                onChange={(e) => setStDiscount(Number(e.target.value))}
                className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>
          </div>

          <div className="flex flex-wrap gap-3">
            <button type="submit" className="folio-btn folio-btn-coral">
              Değişiklikleri Kaydet
            </button>
            <button
              type="button"
              onClick={toggleCompletedStory}
              className="folio-btn folio-btn-outline"
            >
              {storyData?.isCompleted === true ? "Devam Ediyor İşaretle" : "Tamamlandı İşaretle"}
            </button>
          </div>
        </form>
      )}
    </div>
  );
}
