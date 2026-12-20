export interface StoryStats {
  views: number;
  likes: number;
  comments: number;
  totalComments: number;
  chapters: number;
  totalWords: number;
  rating?: number;
  ratingCount?: number;
}

export interface Story {
  id: string;
  title: string;
  summary: string;
  coverUrl: string;
  authorId: string;
  authorName: string;
  authorUsername?: string;
  authorImage?: string;
  authorIsVerified?: boolean;
  authorIsFounder?: boolean;
  authorIsFoundingAuthor?: boolean;
  authorFoundingNumber?: number;
  authorIsPremium?: boolean;
  authorJoinIndex?: number;
  categories: string[];
  category: string;
  tags: string[];
  normalizedTags?: string[];
  moods?: string[];
  moodScores?: Record<string, number>;
  bestTagRank?: {
    tag: string;
    label: string;
    rank: number;
    total: number;
  };
  language: string;
  isPublished: boolean;
  isOriginal: boolean;
  isPaid?: boolean;
  isFeatured: boolean;
  isCompleted: boolean;
  isMature: boolean;
  hasAudio: boolean;
  storyFormat?: string;
  freeChapters: number;
  chapterPrice: number;
  buyAllDiscount?: number;
  worldMapUrl?: string;
  coAuthorIds?: string[];
  coAuthorNames?: Record<string, string>;
  coAuthorColors?: Record<string, string>;
  coAuthorList?: Array<{ uid: string; name: string; photoUrl?: string; color?: string }>;
  isDuet?: boolean;
  copyright: string;
  targetAudience: string;
  mainCharacters: string[];
  publishedDate: string;
  createdAt: string;
  updatedAt: string;
  stats: StoryStats;
}

export interface ChapterOption {
  id: string;
  text: string;
  targetNodeId: string;
}

export interface Chapter {
  id: string;
  storyId: string;
  title: string;
  content: string;
  wordCount: number;
  index: number;
  isPublished: boolean;
  hasPrivateContent: boolean;
  isPaidLocked: boolean;
  isPremiumOnly?: boolean;
  authorNoteAudioUrl?: string;
  isRoot?: boolean;
  isEndNode?: boolean;
  endingType?: "good" | "bad" | "secret" | "neutral";
  options?: ChapterOption[];
  views: number;
  likes: number;
  publishedDate: string;
}

export interface StoryComment {
  id: string;
  userId: string;
  userName: string;
  userPic: string;
  text: string;
  createdAt: string;
}

export interface Discussion {
  id: string;
  authorId: string;
  authorName: string;
  authorUsername: string;
  authorImage: string;
  isVerified: boolean;
  isFounder: boolean;
  isPremium: boolean;
  joinIndex?: number;
  title: string;
  content: string;
  category: string;
  tags: string[];
  imageUrl: string;
  linkUrl: string;
  storyId: string;
  storyTitle: string;
  storyCover: string;
  storyAuthor?: string;
  isQuote?: boolean;
  originalPostId?: string;
  originalPostData?: {
    authorId?: string;
    authorName?: string;
    authorImage?: string;
    content?: string;
    imageUrl?: string;
  };
  language: string;
  timestamp: string;
  likes: string[];
  reposts: string[];
  commentCount: number;
  views: number;
  popularityScore: number;
  isDeleted: boolean;
}

export interface DiscussionComment {
  id: string;
  authorId: string;
  authorName: string;
  authorImage: string;
  content: string;
  timestamp: string;
  likes: string[];
  replyCount: number;
}

export interface PublicProfileBundle {
  uid: string;
  name: string;
  username: string;
  bio: string;
  title?: string;
  location?: string;
  writingStyle?: string;
  genres?: string[];
  instagram?: string;
  twitter?: string;
  tiktok?: string;
  customUrl?: string;
  customUrlTitle?: string;
  profilePic: string;
  coverPic?: string;
  isVerified: boolean;
  isFounder: boolean;
  isFoundingAuthor?: boolean;
  foundingAuthorNumber?: number;
  isPremium?: boolean;
  joinIndex?: number;
  isSubscribedAuthor?: boolean;
  subscriptionPrice?: number;
  subscriptionBenefits?: string[];
  storiesCount: number;
  followersCount: number;
  followingCount?: number;
  totalViews: number;
  totalLikes: number;
  stats?: Record<string, unknown>;
  stories: Story[];
  discussions: Discussion[];
}

export const ALL_CATEGORIES: string[] = [
  "Aksiyon & Macera",
  "Bilim Kurgu",
  "Distopya",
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
  "Edebi Kurgu",
  "Fan Kurgu",
  "Dram",
  "Fütüristik",
  "Dünya Klasikleri",
  "Biyografi",
  "Felsefe",
  "Novella",
];

/**
 * Full canonical Firestore story category IDs matching mobile `allAppCategories`.
 * Always render user-facing labels via `getTranslatedCategory(categoryId, t)`.
 */
export const ALL_STORY_CATEGORIES: string[] = [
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

export const DISCUSSION_CATEGORIES: string[] = [
  "Kitap Kulübü",
  "Yazarlık Tavsiyeleri",
  "Karakter Analizi",
  "Teori & İnceleme",
  "Evren Tasarımı",
  "Sesli Hikayeler",
];
