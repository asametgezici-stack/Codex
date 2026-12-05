"use client";

import React, { useEffect, useMemo, useState } from "react";
import { addDoc, collection, serverTimestamp } from "firebase/firestore";
import {
  BookOpen,
  Check,
  Copyright,
  Globe,
  Image as ImageIcon,
  Info,
  Mic,
  GitBranch,
  Plus,
  Route,
  TriangleAlert,
  User,
  Hash,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { SafeImg } from "@/components/SafeImg";
import { db } from "@/lib/firebase-client";
import { generateKeywords } from "@/lib/auth-helpers";
import { uploadCompressedWebImage } from "@/lib/image-compression";

type StoryFormat = "text" | "audio" | "interactive";

const STORY_CATEGORIES = [
  "Aksiyon & Macera",
  "Bilim Kurgu",
  "Distopya",
  "Edebi Kurgu",
  "Fan Kurgu",
  "Fantastik",
  "Genç Kurgu",
  "Genç Kız Edebiyatı",
  "Gerilim",
  "Gizem & Polisiye",
  "Korku",
  "Kurt Adam",
  "Kurgu Olmayan",
  "Mizah",
  "Paranormal",
  "Romantik",
  "Spiritüel",
  "Şiir",
  "Tarihi Kurgu",
  "Vampir",
  "Genç Yetişkin",
  "Yeni Yetişkin",
  "Yetişkin",
  "Dram",
  "Fütüristik",
  "Dünya Klasikleri",
  "Biyografi",
  "Felsefe",
  "Novella",
];

const STORY_LANGUAGES = [
  { code: "tr", flag: "🇹🇷", name: "Türkçe" },
  { code: "en", flag: "🇬🇧", name: "İngilizce" },
  { code: "hi", flag: "🇮🇳", name: "Hintçe" },
  { code: "ja", flag: "🇯🇵", name: "Japonca" },
  { code: "ko", flag: "🇰🇷", name: "Korece" },
  { code: "pt", flag: "🇵🇹", name: "Portekizce" },
  { code: "zh", flag: "🇨🇳", name: "Çince" },
  { code: "ar", flag: "🇸🇦", name: "Arapça" },
  { code: "ru", flag: "🇷🇺", name: "Rusça" },
  { code: "de", flag: "🇩🇪", name: "Almanca" },
  { code: "fr", flag: "🇫🇷", name: "Fransızca" },
  { code: "es", flag: "🇪🇸", name: "İspanyolca" },
  { code: "it", flag: "🇮🇹", name: "İtalyanca" },
];

const COPYRIGHT_TYPES = [
  {
    id: "allRightsReserved",
    title: "Tüm Hakları Saklıdır",
    desc: "Yazar bu çalışmanın tüm haklarına sahiptir. İzin alınmadan hiçbir bölümü kopyalanamaz veya çoğaltılamaz.",
  },
  {
    id: "publicDomain",
    title: "Kamu Malı",
    desc: "Bu çalışma telif hakkı kısıtlamalarından muaftır. Herkes kullanabilir, değiştirebilir ve dağıtabilir.",
  },
  {
    id: "creativeCommonsAttribution",
    title: "Creative Commons (Atıf)",
    desc: "Yazara uygun atıf yapıldığı sürece başkaları bu çalışmayı paylaşabilir ve uyarlayabilir.",
  },
  {
    id: "creativeCommonsNonCommercial",
    title: "Creative Commons (Ticari Olmayan)",
    desc: "Başkaları bu çalışmayı yalnızca ticari olmayan amaçlarla ve atıf yaparak paylaşabilir ve uyarlayabilir.",
  },
];

function SectionTitle({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex items-center gap-2 mb-2.5">
      <span className="h-3.5 w-[3px] rounded-full bg-coral" />
      <span className="folio-mono text-[11px] font-bold uppercase tracking-wider text-ink-muted">
        {children}
      </span>
    </div>
  );
}

function ToggleSwitch({
  checked,
  onChange,
  danger = false,
}: {
  checked: boolean;
  onChange: (v: boolean) => void;
  danger?: boolean;
}) {
  const activeColor = danger ? "var(--status-danger)" : "var(--signal-coral)";
  return (
    <button
      type="button"
      role="switch"
      aria-checked={checked}
      onClick={() => onChange(!checked)}
      className="relative h-6 w-11 shrink-0 rounded-full border border-border-subtle transition-colors cursor-pointer"
      style={{ backgroundColor: checked ? activeColor : "var(--surface-elevated)" }}
    >
      <span
        className="absolute top-1/2 -translate-y-1/2 h-4.5 w-4.5 rounded-full bg-white shadow transition-all"
        style={{ left: checked ? "calc(100% - 21px)" : "3px" }}
      />
    </button>
  );
}

function ChipInput({
  items,
  onAdd,
  onRemove,
  placeholder,
  icon,
  isTag = false,
}: {
  items: string[];
  onAdd: (v: string) => void;
  onRemove: (v: string) => void;
  placeholder: string;
  icon: React.ReactNode;
  isTag?: boolean;
}) {
  const [value, setValue] = useState("");
  const submit = () => {
    const v = value.trim().replace(/^#/, "");
    if (v && !items.includes(v)) {
      onAdd(v);
      setValue("");
    }
  };
  return (
    <div className="rounded-[14px] border border-border-subtle bg-canvas p-3 space-y-2.5">
      <div className="flex items-center gap-2">
        <span className="text-coral">{icon}</span>
        <input
          type="text"
          value={value}
          onChange={(e) => setValue(e.target.value)}
          onKeyDown={(e) => {
            if (e.key === "Enter") {
              e.preventDefault();
              submit();
            }
          }}
          placeholder={placeholder}
          className="h-9 flex-1 bg-transparent text-sm outline-none placeholder:text-ink-muted"
        />
        <button
          type="button"
          onClick={submit}
          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
        >
          <Plus className="h-3.5 w-3.5" />
          <span>Ekle</span>
        </button>
      </div>
      {items.length > 0 && (
        <div className="flex flex-wrap gap-1.5">
          {items.map((item) => (
            <span key={item} className="folio-badge folio-badge-coral !text-[11px]">
              {isTag ? `#${item}` : item}
              <button
                type="button"
                onClick={() => onRemove(item)}
                className="cursor-pointer hover:opacity-70"
                aria-label={`${item} kaldır`}
              >
                <X className="h-3 w-3" />
              </button>
            </span>
          ))}
        </div>
      )}
    </div>
  );
}

interface CreateStoryModalProps {
  initialFormat?: StoryFormat;
  onClose: () => void;
  onCreated: (storyId: string) => void;
}

export function CreateStoryModal({
  initialFormat = "text",
  onClose,
  onCreated,
}: CreateStoryModalProps) {
  const { user, profile } = useAuth();

  const [title, setTitle] = useState("");
  const [summary, setSummary] = useState("");
  const [category, setCategory] = useState("");
  const [language, setLanguage] = useState("");
  const [storyFormat, setStoryFormat] = useState<StoryFormat>(initialFormat);
  const [isOriginal, setIsOriginal] = useState(false);
  const [isMature, setIsMature] = useState(false);
  const [freeChapters, setFreeChapters] = useState(3);
  const [isFanfic, setIsFanfic] = useState(false);
  const [fanficTitle, setFanficTitle] = useState("");
  const [tags, setTags] = useState<string[]>([]);
  const [mainCharacters, setMainCharacters] = useState<string[]>([]);
  const [copyrightType, setCopyrightType] = useState("");
  const [copyrightAccepted, setCopyrightAccepted] = useState(false);
  const [coverFile, setCoverFile] = useState<File | null>(null);
  const [creating, setCreating] = useState(false);
  const [error, setError] = useState("");

  const coverPreview = useMemo(
    () => (coverFile ? URL.createObjectURL(coverFile) : ""),
    [coverFile]
  );
  useEffect(() => {
    return () => {
      if (coverPreview) URL.revokeObjectURL(coverPreview);
    };
  }, [coverPreview]);

  if (!user) return null;

  const missingFields = [
    ...(!title.trim() ? ["Başlık"] : []),
    ...(!language ? ["Dil"] : []),
    ...(!category ? ["Kategori"] : []),
    ...(!copyrightAccepted ? ["Telif Onayı"] : []),
  ];
  const canCreate = missingFields.length === 0 && !creating;

  const handleCategoryChange = (cat: string) => {
    setCategory(cat);
    if (cat === "Yetişkin") setIsMature(true);
    else if (isMature) setIsMature(false);
  };

  const handleCreate = async () => {
    if (!canCreate) return;
    setCreating(true);
    setError("");
    try {
      let coverUrl = "";
      if (coverFile) {
        coverUrl = await uploadCompressedWebImage({
          file: coverFile,
          storagePath: `story_covers/${user.uid}_${Date.now()}.jpg`,
          preset: "cover",
        });
      }
      const isAdminUser =
        profile?.role === "admin" || profile?.isAdmin === true;
      const trimmedTitle = title.trim();
      const authorUsername = String(profile?.username || "")
        .trim()
        .replace(/^@+/, "")
        .toLowerCase();
      const isAudio = storyFormat === "audio";
      const ref = await addDoc(collection(db, "stories"), {
        title: trimmedTitle,
        title_lowercase: trimmedTitle.toLowerCase(),
        summary: summary.trim(),
        coverUrl,
        img: coverUrl,
        authorId: user.uid,
        authorName: profile?.name || user.displayName || "Codex Yazarı",
        authorUsername,
        authorImage: profile?.profilePic || user.photoURL || "",
        authorEmail: user.email || "",
        coAuthorIds: [],
        categories: [category],
        category,
        tags,
        mainCharacters,
        targetAudience: null,
        language: String(language || "tr").trim().toLowerCase() || "tr",
        storyFormat,
        isAudioStory: isAudio,
        hasAudio: isAudio,
        podcast: { isEnabled: isAudio },
        isMature,
        isOriginal: isAdminUser ? isOriginal : false,
        freeChapters,
        copyright: copyrightType || "allRightsReserved",
        isFanfic,
        originalStoryId: null,
        originalStoryTitle: isFanfic && fanficTitle.trim() ? fanficTitle.trim() : null,
        keywords: generateKeywords(trimmedTitle),
        isFeatured: false,
        isPublished: false,
        isCompleted: false,
        patronagePool: 0,
        patronCount: 0,
        stats: { views: 0, likes: 0, comments: 0, chapters: 0, totalWords: 0 },
        publishedDate: serverTimestamp(),
        createdAt: serverTimestamp(),
        updatedAt: serverTimestamp(),
      });
      if (mainCharacters.length > 0) {
        await Promise.all(
          mainCharacters.map((charName) =>
            addDoc(collection(db, "stories", ref.id, "characters"), {
              name: charName,
              role: "Ana Karakter",
              description: "",
              status: "alive",
              imageUrl: "",
              isHidden: false,
              createdAt: serverTimestamp(),
            }).catch(() => {})
          )
        );
      }
      onCreated(ref.id);
    } catch (err) {
      setError(
        err instanceof Error ? err.message : "Hikaye oluşturulurken bir hata oluştu."
      );
      setCreating(false);
    }
  };

  const summaryLen = summary.length;
  const summaryTone =
    summaryLen >= 500
      ? "text-[var(--status-danger)] border-[var(--status-danger)]"
      : summaryLen >= 450
        ? "text-coral border-coral"
        : "text-ink-secondary border-border-subtle";

  const formatOptions: Array<{
    key: StoryFormat;
    icon: React.ReactNode;
    title: string;
    subtitle: string;
  }> = [
    { key: "text", icon: <BookOpen className="h-6 w-6" />, title: "Yazılı Hikaye", subtitle: "METİN YAZ" },
    { key: "audio", icon: <Mic className="h-6 w-6" />, title: "Sesli Hikaye", subtitle: "SES KAYDET" },
    { key: "interactive", icon: <GitBranch className="h-6 w-6" />, title: "İnteraktif", subtitle: "DALLANAN KURGU" },
  ];

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
      <div className="folio-bento w-full max-w-2xl max-h-[92vh] flex flex-col overflow-hidden">
        <div className="flex items-center justify-between border-b border-border-subtle px-6 py-4">
          <span className="folio-badge folio-badge-coral">YENİ ESER OLUŞTUR</span>
          <button
            type="button"
            onClick={onClose}
            className="cursor-pointer text-ink-muted hover:text-ink-primary"
            aria-label="Kapat"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="folio-scroll flex-1 overflow-y-auto px-6 py-5 space-y-6">
          {/* Cover */}
          <label className="folio-bento-interactive block cursor-pointer overflow-hidden rounded-[18px] border border-dashed border-border-subtle bg-canvas">
            {coverPreview ? (
              <div className="relative h-44 w-full">
                <SafeImg
                  src={coverPreview}
                  alt="Kapak önizleme"
                  className="h-full w-full object-cover"
                  loading="eager"
                />
                <span className="absolute bottom-3 right-3 folio-badge folio-badge-coral">
                  <ImageIcon className="h-3 w-3" /> KAPAĞI DEĞİŞTİR
                </span>
              </div>
            ) : (
              <div className="flex h-44 w-full flex-col items-center justify-center gap-2 text-ink-muted">
                <ImageIcon className="h-8 w-8 text-coral" />
                <span className="text-sm font-semibold">Kapak Resmi Yükle</span>
                <span className="folio-mono text-[10px]">OTOMATİK SIKISTIRMA · JPG/PNG</span>
              </div>
            )}
            <input
              type="file"
              accept="image/*"
              onChange={(e) => setCoverFile(e.target.files?.[0] || null)}
              className="sr-only"
            />
          </label>

          {/* Title & Summary */}
          <div className="folio-bento-elevated p-4 space-y-4">
            <div>
              <div className="flex items-center justify-between mb-2">
                <span className="folio-badge folio-badge-coral !text-[10px]">HİKAYE BAŞLIĞI</span>
                <span
                  className={`folio-badge !text-[10px] ${title.length >= 75 ? "folio-badge-coral" : ""}`}
                >
                  {title.length}/80
                </span>
              </div>
              <input
                type="text"
                maxLength={80}
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                placeholder="Eserine unutulmaz bir başlık ver..."
                className="h-12 w-full rounded-[12px] border border-border-subtle bg-card px-3.5 folio-display text-lg font-bold outline-none focus:border-coral placeholder:font-normal placeholder:text-ink-muted"
              />
            </div>
            <div>
              <div className="flex items-center justify-between mb-2">
                <span className="folio-badge folio-badge-petrol !text-[10px]">TANITIM / ÖZET</span>
                <span className={`folio-badge !text-[10px] ${summaryTone}`}>
                  {summaryLen} / 500
                </span>
              </div>
              <textarea
                rows={4}
                maxLength={500}
                value={summary}
                onChange={(e) => setSummary(e.target.value)}
                placeholder="Arka kapak yazısı: okuru ilk cümlede yakala..."
                className="w-full rounded-[12px] border border-border-subtle bg-card p-3.5 text-sm leading-relaxed outline-none focus:border-coral placeholder:text-ink-muted"
              />
              <p className="mt-1.5 flex items-center gap-1.5 text-xs text-ink-muted">
                <Info className="h-3 w-3" />
                Tanıtım yazısı en fazla 500 karakter olabilir.
              </p>
            </div>
          </div>

          {/* Settings */}
          <div>
            <SectionTitle>Ayarlar</SectionTitle>
            <div className="rounded-[14px] border border-border-subtle bg-card p-4 space-y-4">
              <div className="flex items-center gap-3">
                <span className="flex h-9 w-9 items-center justify-center rounded-[10px] bg-coral/10 text-coral">
                  <Copyright className="h-4.5 w-4.5" />
                </span>
                <div className="flex-1">
                  <div className="text-sm font-bold">CODEX ORIGINALS</div>
                  <div className="text-xs text-ink-secondary">Bu hikaye ücretli olacak mı?</div>
                </div>
                <ToggleSwitch checked={isOriginal} onChange={setIsOriginal} />
              </div>
              {isOriginal && (
                <div className="space-y-3 border-t border-border-subtle pt-3">
                  <div className="flex items-center justify-between">
                    <span className="text-sm">Ücretsiz Bölüm Sayısı</span>
                    <span className="folio-badge folio-badge-coral">{freeChapters}</span>
                  </div>
                  <input
                    type="range"
                    min={1}
                    max={10}
                    step={1}
                    value={freeChapters}
                    onChange={(e) => setFreeChapters(Number(e.target.value))}
                    className="w-full accent-[var(--signal-coral)] cursor-pointer"
                  />
                  <div className="flex items-start gap-2.5 rounded-[10px] border border-petrol/35 bg-petrol/10 p-3 text-xs text-petrol">
                    <Info className="h-4 w-4 shrink-0" />
                    <span>
                      Codex Originals içerikleri için en az 3 bölümü ücretsiz bırakmanızı
                      öneririz. Okuyucular ilk bölümleri beğenirlerse hikayenin devamını
                      satın almak isteyeceklerdir.
                    </span>
                  </div>
                </div>
              )}
              <div className="flex items-center gap-3 border-t border-border-subtle pt-4">
                <span
                  className={`flex h-9 w-9 items-center justify-center rounded-[10px] text-sm font-black ${
                    isMature
                      ? "bg-[var(--status-danger)]/10 text-[var(--status-danger)]"
                      : "bg-elevated text-ink-muted"
                  }`}
                >
                  18+
                </span>
                <div className="flex-1">
                  <div className="text-sm font-bold">Yetişkin İçerik Uyarısı (+18)</div>
                  <div className="text-xs text-ink-secondary">
                    Bu hikaye yetişkin içerik (şiddet, argo veya cinsellik) içeriyor mu?
                  </div>
                </div>
                <ToggleSwitch checked={isMature} onChange={setIsMature} danger />
              </div>
            </div>
          </div>

          {/* Fanfic */}
          <div
            className={`rounded-[18px] border p-4 space-y-3 transition-colors ${
              isFanfic ? "border-petrol bg-petrol/8" : "border-border-subtle bg-card"
            }`}
          >
            <div className="flex items-center gap-3">
              <span
                className={`flex h-10 w-10 items-center justify-center rounded-[12px] ${
                  isFanfic ? "bg-petrol/12 text-petrol" : "bg-elevated text-ink-muted"
                }`}
              >
                <BookOpen className="h-5 w-5" />
              </span>
              <div className="flex-1">
                <div className="text-sm font-bold">Bu bir hayran kurgu mu?</div>
                <div className="text-xs text-ink-secondary">
                  Başka bir hikayeden ilham alındı
                </div>
              </div>
              <ToggleSwitch
                checked={isFanfic}
                onChange={(v) => {
                  setIsFanfic(v);
                  if (!v) setFanficTitle("");
                }}
              />
            </div>
            {isFanfic && (
              <div className="space-y-2">
                <input
                  type="text"
                  value={fanficTitle}
                  onChange={(e) => setFanficTitle(e.target.value)}
                  placeholder="Orijinal hikayeyi seçin / yazın..."
                  className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas px-3 text-sm outline-none focus:border-petrol placeholder:text-ink-muted"
                />
                {fanficTitle.trim() && (
                  <span className="folio-badge folio-badge-petrol !text-[10px]">FAN KURGU</span>
                )}
              </div>
            )}
          </div>

          {/* Format */}
          <div>
            <SectionTitle>Hikaye Formatı</SectionTitle>
            <div className="grid grid-cols-3 gap-1 rounded-[14px] border border-border-subtle bg-card p-1">
              {formatOptions.map((opt) => {
                const selected = storyFormat === opt.key;
                return (
                  <button
                    key={opt.key}
                    type="button"
                    onClick={() => setStoryFormat(opt.key)}
                    className={`flex flex-col items-center gap-1.5 rounded-[11px] px-2 py-3.5 transition-colors cursor-pointer ${
                      selected ? "bg-contrast-block" : "hover:bg-elevated"
                    }`}
                  >
                    <span className={selected ? "text-coral" : "text-ink-muted"}>{opt.icon}</span>
                    <span
                      className={`folio-display text-[13px] font-bold ${
                        selected ? "text-contrast-ink" : "text-ink-secondary"
                      }`}
                    >
                      {opt.title}
                    </span>
                    <span
                      className={`folio-mono text-[9px] ${
                        selected ? "text-contrast-ink/70" : "text-ink-muted"
                      }`}
                    >
                      {opt.subtitle}
                    </span>
                  </button>
                );
              })}
            </div>
            {storyFormat === "audio" && (
              <div className="mt-3 flex items-start gap-2.5 rounded-[14px] border border-petrol/30 bg-petrol/8 p-3 text-xs text-petrol">
                <Info className="h-4 w-4 shrink-0" />
                <span>Sesli Hikaye modunda her bölüm için kendi sesini kaydedebilirsin.</span>
              </div>
            )}
            {storyFormat === "interactive" && (
              <div className="mt-3 space-y-2 rounded-[14px] border border-coral/30 bg-coral/8 p-3">
                <div className="flex items-start gap-2.5 text-xs text-ink-primary">
                  <Route className="h-4 w-4 shrink-0 text-coral" />
                  <span>
                    İnteraktif hikayelerde okurlar yaptıkları seçimlerle hikayenin
                    gidişatını kendileri belirler.
                  </span>
                </div>
                <div className="flex items-start gap-2.5 text-xs font-bold text-coral">
                  <TriangleAlert className="h-4 w-4 shrink-0" />
                  <span>
                    Uyarı: Dallanan hikayeler yazmak ciddi bir odaklanma ve planlama
                    gerektirir. Çok zor bir türdür. Sadece deneyimli yazarlara tavsiye
                    edilir.
                  </span>
                </div>
              </div>
            )}
          </div>

          {/* Language */}
          <div>
            <SectionTitle>Hikaye Dili</SectionTitle>
            <div className="relative">
              <Globe className="pointer-events-none absolute left-3 top-1/2 h-4.5 w-4.5 -translate-y-1/2 text-petrol" />
              <select
                value={language}
                onChange={(e) => setLanguage(e.target.value)}
                className={`h-12 w-full rounded-[14px] border border-border-subtle bg-card pl-10 pr-3 text-sm outline-none focus:border-coral cursor-pointer ${
                  language ? "text-ink-primary" : "text-ink-muted"
                }`}
              >
                <option value="" disabled>
                  Dil seçin (zorunlu)
                </option>
                {STORY_LANGUAGES.map((l) => (
                  <option key={l.code} value={l.code}>
                    {l.flag} {l.name}
                  </option>
                ))}
              </select>
            </div>
          </div>

          {/* Category */}
          <div>
            <SectionTitle>Kategori</SectionTitle>
            <select
              value={category}
              onChange={(e) => handleCategoryChange(e.target.value)}
              className={`h-12 w-full rounded-[14px] border border-border-subtle bg-card px-3 text-sm outline-none focus:border-coral cursor-pointer ${
                category ? "font-bold text-ink-primary" : "text-ink-muted"
              }`}
            >
              <option value="" disabled>
                Kategori seçin (zorunlu)
              </option>
              {STORY_CATEGORIES.map((c) => (
                <option key={c} value={c}>
                  {c}
                </option>
              ))}
            </select>
            {category === "Yetişkin" && (
              <p className="mt-1.5 text-xs text-[var(--status-danger)]">
                Yetişkin kategorisi seçildi: +18 işaretlemesi otomatik açıldı.
              </p>
            )}
          </div>

          {/* Characters */}
          <div>
            <SectionTitle>Ana Karakterler</SectionTitle>
            <ChipInput
              items={mainCharacters}
              onAdd={(v) => setMainCharacters((prev) => [...prev, v])}
              onRemove={(v) => setMainCharacters((prev) => prev.filter((x) => x !== v))}
              placeholder="Karakter adı ekle..."
              icon={<User className="h-4 w-4" />}
            />
          </div>

          {/* Tags */}
          <div>
            <SectionTitle>Etiketler</SectionTitle>
            <ChipInput
              items={tags}
              onAdd={(v) => setTags((prev) => [...prev, v])}
              onRemove={(v) => setTags((prev) => prev.filter((x) => x !== v))}
              placeholder="Etiket ekle (örn. fantastik, macera)..."
              icon={<Hash className="h-4 w-4" />}
              isTag
            />
          </div>

          {/* Copyright */}
          <div>
            <SectionTitle>Telif Hakları</SectionTitle>
            <div className="space-y-2.5">
              {COPYRIGHT_TYPES.map((ct) => {
                const selected = copyrightType === ct.id;
                return (
                  <button
                    key={ct.id}
                    type="button"
                    onClick={() => setCopyrightType(ct.id)}
                    className={`flex w-full items-start gap-3.5 rounded-[14px] border p-3.5 text-left transition-colors cursor-pointer ${
                      selected
                        ? "border-petrol bg-petrol/8"
                        : "border-border-subtle bg-card hover:border-petrol/50"
                    }`}
                  >
                    {ct.id === "publicDomain" ? (
                      <Globe className={`h-5 w-5 shrink-0 ${selected ? "text-petrol" : "text-ink-muted"}`} />
                    ) : (
                      <Copyright className={`h-5 w-5 shrink-0 ${selected ? "text-petrol" : "text-ink-muted"}`} />
                    )}
                    <span className="flex-1">
                      <span className={`block folio-display text-sm font-bold ${selected ? "text-petrol" : ""}`}>
                        {ct.title}
                      </span>
                      <span className="mt-0.5 block text-xs leading-relaxed text-ink-secondary">
                        {ct.desc}
                      </span>
                    </span>
                    {selected && <Check className="h-5 w-5 shrink-0 text-petrol" />}
                  </button>
                );
              })}
              <label className="flex items-center gap-3 rounded-[14px] border border-border-subtle bg-card p-3.5 cursor-pointer">
                <input
                  type="checkbox"
                  checked={copyrightAccepted}
                  onChange={(e) => setCopyrightAccepted(e.target.checked)}
                  className="h-4 w-4 accent-[var(--signal-coral)] cursor-pointer"
                />
                <span className="text-xs font-semibold">
                  Telif haklarını ve kuralları kabul ediyorum.
                </span>
              </label>
            </div>
          </div>

          {missingFields.length > 0 && (
            <div className="flex items-start gap-2 rounded-[14px] border border-coral/30 bg-coral/8 p-3">
              <Info className="h-4 w-4 shrink-0 text-coral" />
              <span className="folio-mono text-[11px] text-coral">
                Devam etmek için: {missingFields.join(" · ")}
              </span>
            </div>
          )}
          {error && (
            <div className="rounded-[14px] border border-[var(--status-danger)]/40 bg-[var(--status-danger)]/8 p-3 text-xs font-semibold text-[var(--status-danger)]">
              {error}
            </div>
          )}
        </div>

        <div className="flex items-center justify-end gap-2 border-t border-border-subtle px-6 py-4">
          <button type="button" onClick={onClose} className="folio-btn folio-btn-outline">
            İptal
          </button>
          <button
            type="button"
            onClick={handleCreate}
            disabled={!canCreate}
            className={`folio-btn ${canCreate ? "folio-btn-coral" : "folio-btn-outline opacity-60"}`}
          >
            <Check className="h-4 w-4" />
            <span>{creating ? "Oluşturuluyor..." : "Oluştur ve Stüdyoda Aç"}</span>
          </button>
        </div>
      </div>
    </div>
  );
}