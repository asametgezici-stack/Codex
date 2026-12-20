"use client";

import React, { useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  addDoc,
  collection,
  doc,
  getDocs,
  increment,
  limit,
  query,
  serverTimestamp,
  updateDoc,
  where,
} from "firebase/firestore";
import {
  BookOpen,
  Image as ImageIcon,
  Link2,
  Plus,
  Search,
  Send,
  X,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { getTranslatedCategory } from "@/lib/i18n/helpers";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";
import { DISCUSSION_CATEGORIES } from "@/lib/types";

interface PickedStory {
  id: string;
  title: string;
  coverUrl: string;
  authorName: string;
}

function detectFirstUrl(text: string): string {
  const match = text.match(/https?:\/\/[^\s]+/i);
  return match ? match[0] : "";
}

export function DiscussionComposerClient({
  defaultCategory = "Kitap Kulübü",
}: {
  defaultCategory?: string;
}) {
  const router = useRouter();
  const { user, profile } = useAuth();
  const { t, locale } = useI18n();
  const [open, setOpen] = useState(false);
  const [title, setTitle] = useState("");
  const [category, setCategory] = useState(
    DISCUSSION_CATEGORIES.includes(defaultCategory)
      ? defaultCategory
      : DISCUSSION_CATEGORIES[0]
  );
  const [content, setContent] = useState("");
  const [linkUrl, setLinkUrl] = useState("");
  const [imageFile, setImageFile] = useState<File | null>(null);
  const [imagePreview, setImagePreview] = useState("");

  // Story Picker State (matching mobile CreatePostSheet)
  const [storyPickerOpen, setStoryPickerOpen] = useState(false);
  const [storyQuery, setStoryQuery] = useState("");
  const [storyResults, setStoryResults] = useState<PickedStory[]>([]);
  const [pickedStory, setPickedStory] = useState<PickedStory | null>(null);
  const [searchingStories, setSearchingStories] = useState(false);

  const [submitting, setSubmitting] = useState(false);
  const [error, setError] = useState("");

  const handleOpen = () => {
    if (!user) {
      router.push(`/login?next=${encodeURIComponent("/discussions")}`);
      return;
    }
    setOpen(true);
  };

  const handleOpenStoryPicker = async () => {
    setStoryPickerOpen(true);
    if (storyResults.length > 0) return;
    setSearchingStories(true);
    try {
      const snap = await getDocs(
        query(collection(db, "stories"), where("isPublished", "==", true), limit(25))
      );
      setStoryResults(
        snap.docs.map((d) => ({
          id: d.id,
          title: String(d.data().title || t("untitledStory", "Untitled")),
          coverUrl: sanitizeCoverUrl(d.data().coverUrl || d.data().img),
          authorName: String(d.data().authorName || t("author", "Author")),
        }))
      );
    } finally {
      setSearchingStories(false);
    }
  };

  const handleImagePick = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setImageFile(file);
    setImagePreview(URL.createObjectURL(file));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !content.trim() || submitting) return;
    setSubmitting(true);
    setError("");
    try {
      let imageUrl = "";
      if (imageFile) {
        imageUrl = await uploadCompressedWebImage({
          file: imageFile,
          storagePath: `discussion_images/${user.uid}_${Date.now()}.jpg`,
          preset: "post",
        });
      }

      const authorName =
        profile?.name ||
        user.displayName ||
        user.email?.split("@")[0] ||
        "Okur";
      const authorUsername =
        profile?.username ||
        (user.email ? `@${user.email.split("@")[0]}` : "@okur");
      const authorImage = profile?.profilePic || user.photoURL || "";
      const finalLink = linkUrl.trim() || detectFirstUrl(content);

      const ref = await addDoc(collection(db, "discussions"), {
        authorId: user.uid,
        authorName,
        authorUsername,
        authorImage,
        isVerified: profile?.isVerified ?? false,
        isFounder: profile?.isFounder ?? false,
        isPremium: profile?.isPremium ?? false,
        title: title.trim(),
        content: content.trim(),
        category,
        language: locale || "tr",
        ...(imageUrl ? { imageUrl } : {}),
        ...(finalLink ? { linkUrl: finalLink } : {}),
        ...(pickedStory
          ? {
              storyId: pickedStory.id,
              storyTitle: pickedStory.title,
              storyCover: pickedStory.coverUrl,
              storyAuthor: pickedStory.authorName,
              storyData: {
                id: pickedStory.id,
                title: pickedStory.title,
                coverUrl: pickedStory.coverUrl,
                author: pickedStory.authorName,
              },
            }
          : {}),
        likes: [],
        reposts: [],
        commentCount: 0,
        views: 1,
        popularityScore: 1,
        timestamp: serverTimestamp(),
      });

      updateDoc(doc(db, "users", user.uid), {
        "stats.discussions": increment(1),
      }).catch(() => {});

      setTitle("");
      setContent("");
      setLinkUrl("");
      setImageFile(null);
      setImagePreview("");
      setPickedStory(null);
      setOpen(false);
      router.push(`/discussion/${ref.id}`);
      router.refresh();
    } catch {
      setError(
        t("webDiscussionCreateError", "Could not create discussion. Please try again.")
      );
    } finally {
      setSubmitting(false);
    }
  };

  const filteredStories = storyResults.filter((s) => {
    const q = storyQuery.trim().toLowerCase();
    if (!q) return true;
    return (
      s.title.toLowerCase().includes(q) || s.authorName.toLowerCase().includes(q)
    );
  });

  return (
    <>
      <button type="button" onClick={handleOpen} className="folio-btn folio-btn-coral w-full">
        <Plus className="h-4 w-4" />
        <span>{t("yeniBirTartismaBaslat", "Start New Discussion")}</span>
      </button>

      {open && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-lg max-h-[90vh] overflow-y-auto p-6 space-y-4">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <span className="folio-badge folio-badge-coral">
                  {t("webNewTopicUpper", "NEW TOPIC")}
                </span>
                <h2 className="folio-display text-lg font-bold">
                  {t("webStartDiscussionTitle", "Start Discussion")}
                </h2>
              </div>
              <button
                type="button"
                onClick={() => setOpen(false)}
                aria-label={t("close", "Close")}
                className="rounded-lg p-1.5 text-ink-muted hover:text-ink-primary cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <form onSubmit={handleSubmit} className="space-y-4">
              <div>
                <label className="block text-xs font-semibold text-ink-secondary mb-1">
                  {t("webCategoryLabel", "Category")}
                </label>
                <select
                  value={category}
                  onChange={(e) => setCategory(e.target.value)}
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm text-ink-primary focus:border-coral focus:outline-none"
                >
                  {DISCUSSION_CATEGORIES.map((cat) => (
                    <option key={cat} value={cat}>
                      {getTranslatedCategory(cat, t)}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label className="block text-xs font-semibold text-ink-secondary mb-1">
                  {t("webTitleOptional", "Title (Optional)")}
                </label>
                <input
                  type="text"
                  value={title}
                  onChange={(e) => setTitle(e.target.value)}
                  placeholder={t("webTopicHeadlineHint", "Catchy topic title...")}
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm text-ink-primary focus:border-coral focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-ink-secondary mb-1">
                  {t("webContentLabel", "Content")}
                </label>
                <textarea
                  value={content}
                  onChange={(e) => setContent(e.target.value)}
                  rows={5}
                  required
                  placeholder={t(
                    "dusunceleriniTopluluklaPaylas",
                    "Share your thoughts, theories, or questions with the community..."
                  )}
                  className="w-full rounded-[12px] border border-border-subtle bg-canvas p-3 text-sm text-ink-primary focus:border-coral focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-ink-secondary mb-1">
                  {t("webLinkOptional", "Link (Optional)")}
                </label>
                <div className="relative">
                  <Link2 className="h-4 w-4 text-ink-muted absolute left-3 top-3" />
                  <input
                    type="url"
                    value={linkUrl}
                    onChange={(e) => setLinkUrl(e.target.value)}
                    placeholder="https://..."
                    className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm text-ink-primary focus:border-coral focus:outline-none"
                  />
                </div>
              </div>

              {imagePreview && (
                <div className="relative rounded-[12px] overflow-hidden border border-border-subtle max-h-48">
                  <SafeImg
                    src={imagePreview}
                    alt={t("webPreviewAlt", "Preview")}
                    className="w-full h-44 object-cover"
                  />
                  <button
                    type="button"
                    onClick={() => {
                      setImageFile(null);
                      setImagePreview("");
                    }}
                    className="absolute top-2 right-2 rounded-full bg-black/70 p-1.5 text-white cursor-pointer"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              )}

              {pickedStory && (
                <div className="flex items-center justify-between gap-3 rounded-[12px] border border-border-subtle bg-canvas p-2.5">
                  <div className="flex items-center gap-2.5 min-w-0">
                    <div className="h-11 w-8 rounded bg-elevated overflow-hidden shrink-0">
                      <SafeImg src={pickedStory.coverUrl} alt={pickedStory.title} className="h-full w-full object-cover" />
                    </div>
                    <div className="min-w-0">
                      <div className="text-xs font-bold truncate">{pickedStory.title}</div>
                      <div className="text-[11px] text-ink-muted truncate">{pickedStory.authorName}</div>
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={() => setPickedStory(null)}
                    className="text-ink-muted hover:text-ink-primary cursor-pointer"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              )}

              <div className="flex flex-wrap gap-2">
                <label className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer">
                  <ImageIcon className="h-3.5 w-3.5 text-coral" />
                  <span>{t("webAddImage", "Add Image")}</span>
                  <input type="file" accept="image/*" onChange={handleImagePick} className="sr-only" />
                </label>
                <button
                  type="button"
                  onClick={handleOpenStoryPicker}
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                >
                  <BookOpen className="h-3.5 w-3.5 text-petrol" />
                  <span>{t("webLinkStory", "Link Story")}</span>
                </button>
              </div>

              {error && <p className="text-xs text-[var(--status-danger)]">{error}</p>}

              <div className="flex items-center justify-between pt-2">
                <Link
                  prefetch={false}
                  href="/discussions"
                  onClick={() => setOpen(false)}
                  className="text-xs text-ink-muted hover:text-ink-primary"
                >
                  {t("cancel", "Cancel")}
                </Link>
                <button
                  type="submit"
                  disabled={!content.trim() || submitting}
                  className="folio-btn folio-btn-coral disabled:opacity-50"
                >
                  <Send className="h-4 w-4" />
                  <span>
                    {submitting ? t("webSharing", "Sharing...") : t("publish", "Publish")}
                  </span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Story Picker Modal */}
      {storyPickerOpen && (
        <div className="fixed inset-0 z-[60] flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-md max-h-[75vh] flex flex-col p-5 space-y-3">
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-base font-bold">
                {t("webSelectStory", "Select Story")}
              </h3>
              <button type="button" onClick={() => setStoryPickerOpen(false)} className="cursor-pointer">
                <X className="h-5 w-5" />
              </button>
            </div>
            <div className="relative">
              <Search className="h-4 w-4 text-ink-muted absolute left-3 top-2.5" />
              <input
                type="search"
                value={storyQuery}
                onChange={(e) => setStoryQuery(e.target.value)}
                placeholder={t("webSearchStoryOrAuthor", "Search story or author...")}
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas pl-9 pr-3 text-xs"
              />
            </div>
            <div className="flex-1 overflow-y-auto divide-y divide-border-subtle">
              {searchingStories ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t("loading", "Loading...")}
                </p>
              ) : filteredStories.length === 0 ? (
                <p className="py-6 text-center text-xs text-ink-muted">
                  {t("webNoMatchingStories", "No matching stories.")}
                </p>
              ) : (
                filteredStories.map((st) => (
                  <button
                    key={st.id}
                    type="button"
                    onClick={() => {
                      setPickedStory(st);
                      setStoryPickerOpen(false);
                    }}
                    className="w-full text-left py-2.5 flex items-center gap-3 hover:text-coral cursor-pointer"
                  >
                    <div className="h-11 w-8 rounded bg-elevated overflow-hidden shrink-0">
                      <SafeImg src={st.coverUrl} alt={st.title} className="h-full w-full object-cover" />
                    </div>
                    <div className="min-w-0">
                      <div className="text-xs font-bold truncate">{st.title}</div>
                      <div className="text-[11px] text-ink-muted truncate">{st.authorName}</div>
                    </div>
                  </button>
                ))
              )}
            </div>
          </div>
        </div>
      )}
    </>
  );
}
