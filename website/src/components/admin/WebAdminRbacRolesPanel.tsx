"use client";

import React, { useEffect, useState } from "react";
import { collection, getDocs, limit, query } from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { Check, Loader2, Search, Shield, ShieldCheck, Users } from "lucide-react";
import { useI18n } from "@/components/LocaleProvider";
import { db, functions } from "@/lib/firebase-client";
import {
  AdminRole,
  getAdminRoleLabel,
  getSupportCategoryLabel,
  SupportCategory,
  VALID_ADMIN_ROLES,
  VALID_SUPPORT_CATEGORIES,
} from "@/lib/admin-rbac";

interface StaffMember {
  uid: string;
  name: string;
  username: string;
  adminRoles: AdminRole[];
  supportCategories: SupportCategory[];
}

export function WebAdminRbacRolesPanel() {
  const { t } = useI18n();
  const [staffList, setStaffList] = useState<StaffMember[]>([]);
  const [loadingStaff, setLoadingStaff] = useState(true);

  const [searchTerm, setSearchTerm] = useState("");
  const [searching, setSearching] = useState(false);
  const [searchResults, setSearchResults] = useState<
    Array<{ id: string; name: string; username: string; adminRoles: string[]; supportCategories: string[] }>
  >([]);

  const [editingUid, setEditingUid] = useState<string>("");
  const [editingName, setEditingName] = useState<string>("");
  const [selectedRoles, setSelectedRoles] = useState<AdminRole[]>([]);
  const [selectedCats, setSelectedCats] = useState<SupportCategory[]>([]);
  const [saving, setSaving] = useState(false);
  const [feedback, setFeedback] = useState<{ type: "ok" | "err"; text: string } | null>(
    null
  );

  const loadStaff = async () => {
    setLoadingStaff(true);
    try {
      const snap = await getDocs(query(collection(db, "staff_directory"), limit(50)));
      setStaffList(
        snap.docs.map((d) => {
          const data = d.data();
          return {
            uid: d.id,
            name: String(data.name || "Codex Staff"),
            username: String(data.username || ""),
            adminRoles: Array.isArray(data.adminRoles) ? (data.adminRoles as AdminRole[]) : [],
            supportCategories: Array.isArray(data.supportCategories)
              ? (data.supportCategories as SupportCategory[])
              : [],
          };
        })
      );
    } catch {
      setStaffList([]);
    } finally {
      setLoadingStaff(false);
    }
  };

  useEffect(() => {
    loadStaff();
  }, []);

  const handleSearch = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!searchTerm.trim() || searching) return;
    setSearching(true);
    try {
      const fn = httpsCallable<
        { target: string; query: string; limit: number },
        { items: Array<Record<string, unknown>> }
      >(functions, "adminSearchDirectory");
      const res = await fn({ target: "users", query: searchTerm.trim(), limit: 15 });
      setSearchResults(
        (res.data.items || []).map((u) => ({
          id: String(u.id || ""),
          name: String(u.name || "Codex User"),
          username: String(u.username || ""),
          adminRoles: Array.isArray(u.adminRoles) ? u.adminRoles.map(String) : [],
          supportCategories: Array.isArray(u.supportCategories)
            ? u.supportCategories.map(String)
            : [],
        }))
      );
    } finally {
      setSearching(false);
    }
  };

  const selectForEdit = (member: {
    uid: string;
    name: string;
    adminRoles: string[];
    supportCategories: string[];
  }) => {
    setEditingUid(member.uid);
    setEditingName(member.name);
    setSelectedRoles(
      member.adminRoles.filter((r): r is AdminRole =>
        (VALID_ADMIN_ROLES as readonly string[]).includes(r)
      )
    );
    setSelectedCats(
      member.supportCategories.filter((c): c is SupportCategory =>
        (VALID_SUPPORT_CATEGORIES as readonly string[]).includes(c)
      )
    );
    setFeedback(null);
  };

  const handleSave = async () => {
    if (!editingUid || saving) return;
    setSaving(true);
    setFeedback(null);
    try {
      const fn = httpsCallable(functions, "adminAssignStaffRoles");
      await fn({
        targetUid: editingUid,
        adminRoles: selectedRoles,
        supportCategories: selectedCats,
      });
      setFeedback({
        type: "ok",
        text: t(
          "adminV2RolesSavedMsg",
          "Staff roles updated and security tokens synced."
        ),
      });
      await loadStaff();
    } catch (err) {
      setFeedback({
        type: "err",
        text: err instanceof Error ? err.message : "Could not update roles.",
      });
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="space-y-5">
      <div className="folio-bento p-5 sm:p-6 space-y-4">
        <div className="flex items-center gap-3">
          <div className="h-10 w-10 rounded-xl bg-coral/15 text-coral flex items-center justify-center">
            <ShieldCheck className="h-5 w-5" />
          </div>
          <div>
            <h2 className="folio-display text-lg font-bold">
              {t("adminV2AssignRolesTitle", "Staff Roles & Support Categories")}
            </h2>
            <p className="text-xs text-ink-secondary">
              {t(
                "adminV2AssignRolesSubtitle",
                "Assign least-privilege roles so each admin only sees their authorized workspace."
              )}
            </p>
          </div>
        </div>

        {/* Search any user on server */}
        <form onSubmit={handleSearch} className="flex gap-2">
          <div className="relative flex-1">
            <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-muted" />
            <input
              type="text"
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              placeholder="UID, @username, or name..."
              className="h-10 w-full rounded-[12px] border border-border-subtle bg-canvas pl-9 pr-3 text-sm"
            />
          </div>
          <button
            type="submit"
            disabled={searching}
            className="folio-btn folio-btn-coral !px-4 !text-xs"
          >
            {searching ? <Loader2 className="h-4 w-4 animate-spin" /> : t("search", "Search")}
          </button>
        </form>

        {searchResults.length > 0 && (
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
            {searchResults.map((u) => (
              <button
                key={u.id}
                type="button"
                onClick={() =>
                  selectForEdit({
                    uid: u.id,
                    name: u.name,
                    adminRoles: u.adminRoles,
                    supportCategories: u.supportCategories,
                  })
                }
                className="rounded-[12px] border border-border-subtle bg-elevated/60 hover:border-coral p-3 text-left flex items-center justify-between gap-2 cursor-pointer"
              >
                <div className="min-w-0">
                  <div className="font-bold text-xs truncate">{u.name}</div>
                  <div className="folio-mono text-[10px] text-ink-muted truncate">
                    {u.username || u.id}
                  </div>
                </div>
                <span className="folio-badge !text-[10px]">EDIT</span>
              </button>
            ))}
          </div>
        )}
      </div>

      {/* Role & Category Editor */}
      {editingUid && (
        <div className="folio-bento p-5 sm:p-6 border-coral/40 space-y-5">
          <div className="flex items-center justify-between gap-3">
            <div>
              <span className="folio-badge folio-badge-coral">RBAC EDITOR</span>
              <h3 className="folio-display text-base font-bold mt-1">
                {editingName}{" "}
                <span className="folio-mono text-xs text-ink-muted">
                  ({editingUid})
                </span>
              </h3>
            </div>
          </div>

          <div className="space-y-2">
            <div className="folio-mono text-[11px] font-bold uppercase text-coral">
              Admin Roles
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-2">
              {VALID_ADMIN_ROLES.map((role) => {
                const active = selectedRoles.includes(role);
                return (
                  <button
                    key={role}
                    type="button"
                    onClick={() =>
                      setSelectedRoles((prev) =>
                        prev.includes(role)
                          ? prev.filter((x) => x !== role)
                          : [...prev, role]
                      )
                    }
                    className={`rounded-[12px] border px-3 py-2.5 text-left text-xs font-bold flex items-center justify-between gap-2 cursor-pointer ${
                      active
                        ? "border-coral bg-[var(--signal-coral)]/15 text-coral"
                        : "border-border-subtle bg-elevated/50 text-ink-primary"
                    }`}
                  >
                    <span className="truncate">{getAdminRoleLabel(role, t)}</span>
                    {active && <Check className="h-3.5 w-3.5 shrink-0" />}
                  </button>
                );
              })}
            </div>
          </div>

          <div className="space-y-2">
            <div className="folio-mono text-[11px] font-bold uppercase text-petrol">
              {t("liveSupportSelectCategory", "Live Support Categories")}
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-2">
              {VALID_SUPPORT_CATEGORIES.map((cat) => {
                const active = selectedCats.includes(cat);
                return (
                  <button
                    key={cat}
                    type="button"
                    onClick={() =>
                      setSelectedCats((prev) =>
                        prev.includes(cat)
                          ? prev.filter((x) => x !== cat)
                          : [...prev, cat]
                      )
                    }
                    className={`rounded-[12px] border px-3 py-2.5 text-left text-xs font-semibold flex items-center justify-between gap-2 cursor-pointer ${
                      active
                        ? "border-petrol bg-petrol/15 text-petrol"
                        : "border-border-subtle bg-elevated/50 text-ink-primary"
                    }`}
                  >
                    <span className="truncate">
                      {getSupportCategoryLabel(cat, t)}
                    </span>
                    {active && <Check className="h-3.5 w-3.5 shrink-0" />}
                  </button>
                );
              })}
            </div>
          </div>

          {feedback && (
            <div
              className={`rounded-[12px] p-3 text-xs font-semibold ${
                feedback.type === "ok"
                  ? "bg-emerald-500/10 text-emerald-600 dark:text-emerald-400"
                  : "bg-rose-500/10 text-rose-500"
              }`}
            >
              {feedback.text}
            </div>
          )}

          <div className="flex justify-end gap-2">
            <button
              type="button"
              onClick={() => setEditingUid("")}
              className="folio-btn folio-btn-outline !text-xs"
            >
              {t("cancel", "Cancel")}
            </button>
            <button
              type="button"
              disabled={saving}
              onClick={handleSave}
              className="folio-btn folio-btn-coral !text-xs"
            >
              {saving
                ? t("saving", "Saving...")
                : t("adminV2SaveRolesBtn", "Save Staff Roles")}
            </button>
          </div>
        </div>
      )}

      {/* Active Staff Directory */}
      <div className="folio-bento p-5 space-y-3">
        <div className="flex items-center gap-2">
          <Users className="h-4.5 w-4.5 text-coral" />
          <h3 className="folio-display text-base font-bold">
            Active Staff ({staffList.length})
          </h3>
        </div>
        {loadingStaff ? (
          <p className="text-xs text-ink-muted py-4">{t("loading", "Loading...")}</p>
        ) : staffList.length === 0 ? (
          <p className="text-xs text-ink-muted py-2">
            Use the search above to assign roles to staff accounts.
          </p>
        ) : (
          <div className="divide-y divide-border-subtle">
            {staffList.map((st) => (
              <div
                key={st.uid}
                className="py-3 flex flex-wrap items-center justify-between gap-3"
              >
                <div className="space-y-1">
                  <div className="font-bold text-sm flex items-center gap-2">
                    <Shield className="h-3.5 w-3.5 text-coral" />
                    <span>{st.name}</span>
                    {st.username && (
                      <span className="folio-mono text-xs text-ink-muted">
                        @{st.username.replace(/^@/, "")}
                      </span>
                    )}
                  </div>
                  <div className="flex flex-wrap gap-1">
                    {st.adminRoles.map((r) => (
                      <span key={r} className="folio-badge folio-badge-coral !text-[10px]">
                        {getAdminRoleLabel(r, t)}
                      </span>
                    ))}
                    {st.supportCategories.map((c) => (
                      <span key={c} className="folio-badge !text-[10px]">
                        {getSupportCategoryLabel(c, t)}
                      </span>
                    ))}
                  </div>
                </div>
                <button
                  type="button"
                  onClick={() => selectForEdit(st)}
                  className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs"
                >
                  {t("edit", "Edit")}
                </button>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}
