import { httpsCallable } from "firebase/functions";
import { functions } from "./firebase-client";

export const FOUNDING_AUTHOR_PLATFORMS = [
  "Wattpad",
  "Kitappad",
  "Inkitt",
  "Royal Road",
  "Amazon KDP",
  "Webnovel",
  "GoodNovel",
  "Substack",
  "Print Publisher",
  "Codex",
] as const;

export interface FoundingAuthorApplicationData {
  status: "pending" | "approved" | "rejected" | "revoked" | string;
  previousBooks: string;
  socialLinks: string[];
  publishedPlatforms: string[];
  printBookSalesUrl: string;
  authorNote: string;
  foundingNumber: number | null;
  rejectionReason: string;
  createdAtMs: number | null;
  reviewedAtMs: number | null;
}

export interface FoundingAuthorStatusResponse {
  maxSlots: number;
  approvedCount: number;
  remainingSlots: number;
  isOpen: boolean;
  isFoundingAuthor: boolean;
  foundingAuthorNumber: number | null;
  foundingAuthorStatus: "none" | "pending" | "approved" | "rejected" | "revoked" | string;
  application: FoundingAuthorApplicationData | null;
}

export interface SubmitFoundingAuthorPayload {
  previousBooks: string;
  socialLinks: string[];
  publishedPlatforms: string[];
  printBookSalesUrl: string;
  authorNote: string;
  appliedFrom: "web" | "onboarding" | "drawer";
}

export interface SubmitFoundingAuthorResponse {
  success: boolean;
  status?: string;
  alreadyApproved?: boolean;
  foundingNumber?: number | null;
  remainingSlots?: number;
  error?: string;
}

export interface AdminFoundingAuthorItem {
  uid: string;
  userId: string;
  userName: string;
  userUsername: string;
  userEmail: string;
  userPic: string;
  previousBooks: string;
  socialLinks: string[];
  publishedPlatforms: string[];
  printBookSalesUrl: string;
  authorNote: string;
  appliedFrom: string;
  status: "pending" | "approved" | "rejected" | "revoked" | string;
  foundingNumber: number | null;
  rejectionReason: string;
  reviewedBy: string | null;
  createdAtMs: number;
  reviewedAtMs: number | null;
}

export interface AdminListFoundingAuthorsResponse {
  quota: {
    maxSlots: number;
    approvedCount: number;
    remainingSlots: number;
    isOpen: boolean;
  };
  items: AdminFoundingAuthorItem[];
}

export function parseSocialLinksInput(raw: string): string[] {
  const seen = new Set<string>();
  const out: string[] = [];
  for (const part of raw.split(/[\r\n,]+/)) {
    const clean = part.replace(/\s+/g, " ").trim().slice(0, 300);
    if (clean.length < 2) continue;
    const key = clean.toLowerCase();
    if (seen.has(key)) continue;
    seen.add(key);
    out.push(clean);
    if (out.length >= 8) break;
  }
  return out;
}

export function isValidHttpUrl(raw: string): boolean {
  try {
    const u = new URL(raw.trim());
    return u.protocol === "http:" || u.protocol === "https:";
  } catch {
    return false;
  }
}

export function toClickableExternalHref(raw: string): string | null {
  const clean = raw.trim();
  if (!clean) return null;
  if (/^https?:\/\//i.test(clean)) {
    return isValidHttpUrl(clean) ? clean : null;
  }
  if (/^[a-z0-9.-]+\.[a-z]{2,}(\/.*)?$/i.test(clean)) {
    const candidate = `https://${clean}`;
    return isValidHttpUrl(candidate) ? candidate : null;
  }
  return null;
}

export async function callGetFoundingAuthorStatus(): Promise<FoundingAuthorStatusResponse> {
  const fn = httpsCallable<Record<string, never>, FoundingAuthorStatusResponse>(
    functions,
    "getFoundingAuthorStatus"
  );
  const res = await fn({});
  return res.data;
}

export async function callSubmitFoundingAuthorApplication(
  payload: SubmitFoundingAuthorPayload
): Promise<SubmitFoundingAuthorResponse> {
  const fn = httpsCallable<SubmitFoundingAuthorPayload, SubmitFoundingAuthorResponse>(
    functions,
    "submitFoundingAuthorApplication"
  );
  const res = await fn(payload);
  return res.data;
}

export async function callAdminListFoundingAuthorApplications(params: {
  status: "pending" | "approved" | "rejected" | "revoked";
  limit?: number;
}): Promise<AdminListFoundingAuthorsResponse> {
  const fn = httpsCallable<
    { status: string; limit?: number },
    AdminListFoundingAuthorsResponse
  >(functions, "adminListFoundingAuthorApplications");
  const res = await fn(params);
  return res.data;
}

export async function callAdminReviewFoundingAuthorApplication(params: {
  targetUid: string;
  action: "approve" | "reject" | "revoke";
  rejectionReason?: string;
}): Promise<{
  success: boolean;
  action?: string;
  foundingNumber?: number | null;
  approvedCount?: number;
  remainingSlots?: number;
}> {
  const fn = httpsCallable<
    { targetUid: string; action: "approve" | "reject" | "revoke"; rejectionReason?: string },
    {
      success: boolean;
      action?: string;
      foundingNumber?: number | null;
      approvedCount?: number;
      remainingSlots?: number;
    }
  >(functions, "adminReviewFoundingAuthorApplication");
  const res = await fn(params);
  return res.data;
}
