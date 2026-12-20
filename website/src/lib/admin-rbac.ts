/**
 * Canonical Codex Multi-Role Admin RBAC & Live Support Categories
 * Shared across AuthProvider, Help Center, Live Support Desk, and Admin Command Studio.
 */

export const VALID_ADMIN_ROLES = [
  "super_admin",
  "support_agent",
  "moderation_admin",
  "finance_admin",
  "editorial_admin",
  "community_admin",
] as const;

export type AdminRole = (typeof VALID_ADMIN_ROLES)[number];

export const VALID_SUPPORT_CATEGORIES = [
  "account",
  "billing_payout",
  "moderation_copyright",
  "technical_audio",
  "community_clubs",
  "general",
] as const;

export type SupportCategory = (typeof VALID_SUPPORT_CATEGORIES)[number];

export const ACTIVE_TICKET_STATUSES = [
  "waiting",
  "in_progress",
  "waiting_user",
] as const;

const ROLE_IMPLICIT_CATEGORIES: Partial<Record<AdminRole, SupportCategory[]>> = {
  finance_admin: ["billing_payout"],
  moderation_admin: ["moderation_copyright"],
  community_admin: ["community_clubs"],
};

export interface StaffAccess {
  isSuperAdmin: boolean;
  isStaff: boolean;
  adminRoles: AdminRole[];
  supportCategories: SupportCategory[];
  effectiveSupportCategories: SupportCategory[];
}

export function resolveStaffAccess(params: {
  claims?: Record<string, unknown> | null;
  profile?: Record<string, unknown> | null;
}): StaffAccess {
  const c = params.claims || {};
  const p = params.profile || {};

  const parseRoles = (raw: unknown): AdminRole[] => {
    if (!Array.isArray(raw)) return [];
    return raw.filter((r): r is AdminRole =>
      (VALID_ADMIN_ROLES as readonly string[]).includes(String(r))
    );
  };
  const parseCats = (raw: unknown): SupportCategory[] => {
    if (!Array.isArray(raw)) return [];
    return raw.filter((cat): cat is SupportCategory =>
      (VALID_SUPPORT_CATEGORIES as readonly string[]).includes(String(cat))
    );
  };

  const mergedRoles = Array.from(
    new Set([...parseRoles(c.adminRoles), ...parseRoles(p.adminRoles)])
  );
  const mergedCats = Array.from(
    new Set([
      ...parseCats(c.supportCategories),
      ...parseCats(p.supportCategories),
    ])
  );

  const legacyAdmin =
    c.admin === true ||
    c.role === "admin" ||
    p.isAdmin === true ||
    p.role === "admin";

  const isSuperAdmin =
    c.isSuperAdmin === true ||
    mergedRoles.includes("super_admin") ||
    (legacyAdmin && mergedRoles.length === 0);

  const finalRoles: AdminRole[] =
    isSuperAdmin && !mergedRoles.includes("super_admin")
      ? ["super_admin", ...mergedRoles]
      : mergedRoles;

  const effectiveSet = new Set<SupportCategory>(
    isSuperAdmin ? VALID_SUPPORT_CATEGORIES : mergedCats
  );
  if (!isSuperAdmin) {
    for (const r of finalRoles) {
      for (const cat of ROLE_IMPLICIT_CATEGORIES[r] || []) {
        effectiveSet.add(cat);
      }
    }
  }

  return {
    isSuperAdmin,
    isStaff: isSuperAdmin || finalRoles.length > 0,
    adminRoles: finalRoles,
    supportCategories: mergedCats,
    effectiveSupportCategories: Array.from(effectiveSet),
  };
}

export function hasAdminRole(staff: StaffAccess, role: AdminRole): boolean {
  if (staff.isSuperAdmin) return true;
  return staff.adminRoles.includes(role);
}

export function hasAnyAdminRole(staff: StaffAccess, roles: AdminRole[]): boolean {
  if (staff.isSuperAdmin) return true;
  return roles.some((r) => staff.adminRoles.includes(r));
}

export function getSupportCategoryLabel(
  cat: string,
  t: (key: string, fallback?: string) => string
): string {
  switch (cat) {
    case "account":
      return t("liveSupportCatAccount", "Account, Login & Security");
    case "billing_payout":
      return t("liveSupportCatBilling", "Coins, Subscriptions & Payouts");
    case "moderation_copyright":
      return t("liveSupportCatModeration", "Reports, Copyright (DMCA) & Appeals");
    case "technical_audio":
      return t("liveSupportCatTechnical", "Technical Bug & Audio Studio");
    case "community_clubs":
      return t("liveSupportCatCommunity", "Book Clubs, Discussions & Badges");
    default:
      return t("liveSupportCatGeneral", "General Question & Suggestion");
  }
}

export function getSupportStatusLabel(
  status: string,
  t: (key: string, fallback?: string) => string
): string {
  switch (status) {
    case "waiting":
      return t("liveSupportStatusWaiting", "Waiting for Specialist");
    case "in_progress":
      return t("liveSupportStatusInProgress", "Agent Connected");
    case "waiting_user":
      return t("liveSupportStatusWaitingUser", "Replied — Awaiting You");
    case "resolved":
      return t("liveSupportStatusResolved", "Resolved");
    default:
      return t("liveSupportStatusClosed", "Closed");
  }
}

export function getAdminRoleLabel(
  role: AdminRole,
  t: (key: string, fallback?: string) => string
): string {
  switch (role) {
    case "super_admin":
      return t("adminV2RoleSuperAdmin", "Super Admin");
    case "support_agent":
      return t("adminV2RoleSupport", "Support Specialist");
    case "moderation_admin":
      return t("adminV2RoleModeration", "Moderation Admin");
    case "finance_admin":
      return t("adminV2RoleFinance", "Finance & Payouts Admin");
    case "editorial_admin":
      return t("adminV2RoleEditorial", "Editorial Admin");
    case "community_admin":
      return t("adminV2RoleCommunity", "Community Admin");
  }
}
