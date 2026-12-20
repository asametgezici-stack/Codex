/**
 * Codex Multi-Role Admin RBAC, Scoped Live Support Desk & Pre-Aggregated Admin Stats
 *
 * Security invariants:
 * - Client SDK can NEVER assign or revoke staff roles (`adminRoles`, `supportCategories`).
 * - Revoking or downgrading any staff role immediately revokes Firebase Auth refresh tokens.
 * - Support Agents can ONLY inspect users who have an ACTIVE Live Support ticket assigned to
 *   them (or super_admin), strictly via `getSupportTicketContext({ ticketId })` which returns
 *   category-scoped, privacy-masked diagnostics and writes an immutable `admin_logs` entry.
 * - Closing/resolving a ticket immediately deletes `support_active_access/{uid}` and terminates access.
 */

const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const admin = require("firebase-admin");
const { getNotifText } = require("./notification_i18n");

const VALID_ADMIN_ROLES = [
  "super_admin",
  "support_agent",
  "moderation_admin",
  "finance_admin",
  "editorial_admin",
  "community_admin",
];

const VALID_SUPPORT_CATEGORIES = [
  "account",
  "billing_payout",
  "moderation_copyright",
  "technical_audio",
  "community_clubs",
  "general",
];

const ROLE_IMPLICIT_SUPPORT_CATEGORIES = {
  finance_admin: ["billing_payout"],
  moderation_admin: ["moderation_copyright"],
  community_admin: ["community_clubs"],
};

const ACTIVE_TICKET_STATUSES = ["waiting", "in_progress", "waiting_user"];

function normalizeStringArray(raw, allowedSet) {
  if (!Array.isArray(raw)) return [];
  const out = [];
  for (const item of raw) {
    const val = String(item || "").trim();
    if (allowedSet.includes(val) && !out.includes(val)) {
      out.push(val);
    }
  }
  return out;
}

function resolveUserRolesFromDoc(userData) {
  if (!userData || typeof userData !== "object") {
    return { isSuperAdmin: false, adminRoles: [], supportCategories: [] };
  }
  const explicitRoles = normalizeStringArray(userData.adminRoles, VALID_ADMIN_ROLES);
  const legacyAdmin = userData.role === "admin" || userData.isAdmin === true;
  const isSuperAdmin =
    explicitRoles.includes("super_admin") ||
    (legacyAdmin && explicitRoles.length === 0);

  const adminRoles = isSuperAdmin && !explicitRoles.includes("super_admin")
    ? ["super_admin", ...explicitRoles]
    : explicitRoles;

  const supportCategories = normalizeStringArray(
    userData.supportCategories,
    VALID_SUPPORT_CATEGORIES,
  );
  return { isSuperAdmin, adminRoles, supportCategories };
}

function getEffectiveSupportCategories({ isSuperAdmin, adminRoles, supportCategories }) {
  if (isSuperAdmin) return [...VALID_SUPPORT_CATEGORIES];
  const merged = new Set(supportCategories || []);
  for (const role of adminRoles || []) {
    const implicit = ROLE_IMPLICIT_SUPPORT_CATEGORIES[role] || [];
    for (const cat of implicit) merged.add(cat);
  }
  return Array.from(merged);
}

function canHandleSupportCategory(staffCtx, category) {
  if (!staffCtx || !category) return false;
  if (staffCtx.isSuperAdmin) return true;
  return getEffectiveSupportCategories(staffCtx).includes(category);
}

function maskIban(raw) {
  const clean = String(raw || "").replace(/\s+/g, "").trim();
  if (!clean) return "";
  if (clean.length <= 6) return "****";
  return `${clean.slice(0, 4)}****${clean.slice(-4)}`;
}

function maskEmail(raw) {
  const s = String(raw || "").trim();
  const at = s.indexOf("@");
  if (at <= 1) return s ? "***" : "";
  return `${s.slice(0, 2)}***${s.slice(at)}`;
}

function createAdminRbacSupportModule({
  db,
  verifyUser,
  writeAdminAuditLog,
  createIdempotentNotification,
  extractUserLang,
}) {
  /**
   * Role-aware staff authorization check.
   * Returns `{ uid, isSuperAdmin, adminRoles, supportCategories, effectiveSupportCategories }`.
   */
  async function requireAdminRole(request, allowedRoles = ["super_admin"]) {
    const uid = verifyUser(request);
    const token = request.auth.token || {};

    let isSuperAdmin =
      token.isSuperAdmin === true ||
      (Array.isArray(token.adminRoles) && token.adminRoles.includes("super_admin")) ||
      ((token.admin === true || token.role === "admin") &&
        (!Array.isArray(token.adminRoles) || token.adminRoles.length === 0));

    let adminRoles = normalizeStringArray(token.adminRoles, VALID_ADMIN_ROLES);
    let supportCategories = normalizeStringArray(
      token.supportCategories,
      VALID_SUPPORT_CATEGORIES,
    );

    if (isSuperAdmin && !adminRoles.includes("super_admin")) {
      adminRoles = ["super_admin", ...adminRoles];
    }

    const matchesClaim = () => {
      if (isSuperAdmin) return true;
      if (allowedRoles.includes("any_staff")) return adminRoles.length > 0;
      return allowedRoles.some((r) => adminRoles.includes(r));
    };

    if (!matchesClaim()) {
      // Fallback to authoritative Firestore user doc (handles freshly assigned roles before JWT refresh)
      const userSnap = await db.collection("users").doc(uid).get();
      const resolved = resolveUserRolesFromDoc(userSnap.data());
      isSuperAdmin = resolved.isSuperAdmin;
      adminRoles = resolved.adminRoles;
      supportCategories = resolved.supportCategories;
    }

    const authorized = isSuperAdmin ||
      (allowedRoles.includes("any_staff")
        ? adminRoles.length > 0
        : allowedRoles.some((r) => adminRoles.includes(r)));

    if (!authorized) {
      throw new HttpsError(
        "permission-denied",
        "Insufficient role privileges for this operation.",
      );
    }

    return {
      uid,
      isSuperAdmin,
      adminRoles,
      supportCategories,
      effectiveSupportCategories: getEffectiveSupportCategories({
        isSuperAdmin,
        adminRoles,
        supportCategories,
      }),
    };
  }

  /**
   * Synchronizes custom claims from `users/{uid}` and revokes tokens on downgrade.
   */
  async function syncStaffClaimsForUser(userId, beforeData, afterData) {
    const prev = resolveUserRolesFromDoc(beforeData);
    const next = resolveUserRolesFromDoc(afterData);

    const sameRoles =
      prev.isSuperAdmin === next.isSuperAdmin &&
      JSON.stringify([...prev.adminRoles].sort()) ===
        JSON.stringify([...next.adminRoles].sort()) &&
      JSON.stringify([...prev.supportCategories].sort()) ===
        JSON.stringify([...next.supportCategories].sort());

    if (sameRoles) return false;

    const userRecord = await admin.auth().getUser(userId);
    const existingClaims = { ...(userRecord.customClaims || {}) };

    if (next.isSuperAdmin) {
      existingClaims.admin = true;
      existingClaims.role = "admin";
      existingClaims.isSuperAdmin = true;
      existingClaims.adminRoles = next.adminRoles;
      existingClaims.supportCategories = next.supportCategories;
    } else if (next.adminRoles.length > 0) {
      delete existingClaims.admin;
      existingClaims.role = "staff";
      existingClaims.isSuperAdmin = false;
      existingClaims.adminRoles = next.adminRoles;
      existingClaims.supportCategories = next.supportCategories;
    } else {
      delete existingClaims.admin;
      delete existingClaims.isSuperAdmin;
      delete existingClaims.adminRoles;
      delete existingClaims.supportCategories;
      if (existingClaims.role === "admin" || existingClaims.role === "staff") {
        delete existingClaims.role;
      }
    }

    await admin.auth().setCustomUserClaims(userId, existingClaims);

    // Revoke refresh tokens immediately on ANY privilege downgrade or removal
    const lostSuperAdmin = prev.isSuperAdmin && !next.isSuperAdmin;
    const lostAnyRole = prev.adminRoles.some((r) => !next.adminRoles.includes(r));
    const lostAnyCat = prev.supportCategories.some(
      (c) => !next.supportCategories.includes(c),
    );
    if (lostSuperAdmin || lostAnyRole || lostAnyCat) {
      await admin.auth().revokeRefreshTokens(userId).catch(() => {});
    }
    return true;
  }

  /**
   * Super Admin only: Assign or revoke granular staff roles and Live Support categories.
   */
  const adminAssignStaffRoles = onCall(async (request) => {
    const actor = await requireAdminRole(request, ["super_admin"]);
    const targetUid = String(request.data?.targetUid || "").trim();
    if (!targetUid) {
      throw new HttpsError("invalid-argument", "targetUid is required.");
    }

    const adminRoles = normalizeStringArray(
      request.data?.adminRoles,
      VALID_ADMIN_ROLES,
    );
    const supportCategories = normalizeStringArray(
      request.data?.supportCategories,
      VALID_SUPPORT_CATEGORIES,
    );

    if (targetUid === actor.uid && !adminRoles.includes("super_admin")) {
      throw new HttpsError(
        "failed-precondition",
        "You cannot remove your own super_admin privilege.",
      );
    }

    const userRef = db.collection("users").doc(targetUid);
    const userSnap = await userRef.get();
    if (!userSnap.exists) {
      throw new HttpsError("not-found", "Target user not found.");
    }
    const beforeData = userSnap.data() || {};

    const isSuper = adminRoles.includes("super_admin");
    const isStaff = adminRoles.length > 0;
    const nextRoleField = isSuper ? "admin" : isStaff ? "staff" : "user";

    const updatePayload = {
      role: nextRoleField,
      isAdmin: isSuper,
      adminRoles,
      supportCategories,
      staffUpdatedAt: admin.firestore.FieldValue.serverTimestamp(),
      staffUpdatedBy: actor.uid,
    };

    await userRef.set(updatePayload, { merge: true });

    // Maintain compact `staff_directory/{uid}` for O(staff) notification routing
    const staffRef = db.collection("staff_directory").doc(targetUid);
    if (isStaff) {
      await staffRef.set(
        {
          uid: targetUid,
          name: String(beforeData.name || "Codex Staff").slice(0, 120),
          username: String(beforeData.username || "").slice(0, 60),
          profilePic: String(beforeData.profilePic || "").slice(0, 2048),
          isSuperAdmin: isSuper,
          adminRoles,
          supportCategories,
          effectiveSupportCategories: getEffectiveSupportCategories({
            isSuperAdmin: isSuper,
            adminRoles,
            supportCategories,
          }),
          active: true,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          updatedBy: actor.uid,
        },
        { merge: true },
      );
    } else {
      await staffRef.delete().catch(() => {});
    }

    await syncStaffClaimsForUser(targetUid, beforeData, {
      ...beforeData,
      ...updatePayload,
    });

    await writeAdminAuditLog({
      adminUid: actor.uid,
      action: "assign_staff_roles",
      targetType: "user",
      targetId: targetUid,
      details: {
        adminRoles,
        supportCategories,
        role: nextRoleField,
      },
    });

    return {
      success: true,
      targetUid,
      role: nextRoleField,
      adminRoles,
      supportCategories,
    };
  });

  /**
   * Resolves all active staff UIDs eligible to receive notifications for a given support category.
   */
  async function findEligibleStaffForCategory(category) {
    const eligible = new Map(); // uid -> { lang }

    // 1. Compact staff_directory lookup
    const [catSnap, superDirSnap, legacySuperSnap] = await Promise.all([
      db
        .collection("staff_directory")
        .where("active", "==", true)
        .where("effectiveSupportCategories", "array-contains", category)
        .limit(40)
        .get()
        .catch(() => ({ docs: [] })),
      db
        .collection("staff_directory")
        .where("active", "==", true)
        .where("isSuperAdmin", "==", true)
        .limit(20)
        .get()
        .catch(() => ({ docs: [] })),
      db
        .collection("users")
        .where("role", "==", "admin")
        .limit(20)
        .get()
        .catch(() => ({ docs: [] })),
    ]);

    for (const d of [...catSnap.docs, ...superDirSnap.docs]) {
      eligible.set(d.id, true);
    }
    for (const d of legacySuperSnap.docs) {
      const resolved = resolveUserRolesFromDoc(d.data());
      if (canHandleSupportCategory(resolved, category)) {
        eligible.set(d.id, true);
      }
    }

    return Array.from(eligible.keys());
  }

  /**
   * Synchronizes `support_active_access/{userId}` based on user's currently active tickets.
   */
  async function refreshSupportActiveAccess(userId) {
    const activeSnap = await db
      .collection("support_tickets")
      .where("userId", "==", userId)
      .where("status", "in", ACTIVE_TICKET_STATUSES)
      .limit(5)
      .get();

    const accessRef = db.collection("support_active_access").doc(userId);
    if (activeSnap.empty) {
      await accessRef.delete().catch(() => {});
      return;
    }

    const activeTicketIds = [];
    const activeCategories = [];
    const assignedAdminIds = [];
    const assignedByTicket = {};

    for (const d of activeSnap.docs) {
      const data = d.data() || {};
      activeTicketIds.push(d.id);
      if (data.category && !activeCategories.includes(data.category)) {
        activeCategories.push(data.category);
      }
      if (data.assignedAdminId) {
        assignedByTicket[d.id] = data.assignedAdminId;
        if (!assignedAdminIds.includes(data.assignedAdminId)) {
          assignedAdminIds.push(data.assignedAdminId);
        }
      }
    }

    await accessRef.set({
      userId,
      activeTicketIds,
      activeCategories,
      assignedAdminIds,
      assignedByTicket,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  }

  /**
   * User callable: Opens a categorized Live Support ticket (max 1 active per user)
   * and immediately alerts all eligible category admins + Super Admins via Push + In-App.
   */
  const createSupportTicket = onCall(async (request) => {
    const uid = verifyUser(request);
    const category = String(request.data?.category || "general").trim();
    if (!VALID_SUPPORT_CATEGORIES.includes(category)) {
      throw new HttpsError("invalid-argument", "Invalid support category.");
    }
    const subject = String(request.data?.subject || "").trim().slice(0, 200);
    const initialMessage = String(request.data?.message || "").trim().slice(0, 15000);
    const platform = String(request.data?.platform || "web").trim().slice(0, 30);
    const appVersion = String(request.data?.appVersion || "").trim().slice(0, 40);

    if (initialMessage.length < 3) {
      throw new HttpsError("invalid-argument", "Message must be at least 3 characters.");
    }

    // Enforce max 1 active live support ticket per user (anti-spam & billing shield)
    const existingSnap = await db
      .collection("support_tickets")
      .where("userId", "==", uid)
      .where("status", "in", ACTIVE_TICKET_STATUSES)
      .limit(1)
      .get();

    if (!existingSnap.empty) {
      const existing = existingSnap.docs[0];
      return {
        success: true,
        ticketId: existing.id,
        alreadyActive: true,
        status: existing.data()?.status || "waiting",
      };
    }

    const userSnap = await db.collection("users").doc(uid).get();
    const uData = userSnap.data() || {};
    const userName = String(uData.name || "Codex User").trim().slice(0, 120);
    const userUsername = String(uData.username || "").trim().slice(0, 60);
    const userPic = String(uData.profilePic || "").trim().slice(0, 2048);
    const userLang = extractUserLang(uData);

    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    const ticketRef = db.collection("support_tickets").doc();
    const ticketId = ticketRef.id;

    const batch = db.batch();
    batch.set(ticketRef, {
      ticketId,
      userId: uid,
      userName,
      userUsername,
      userProfilePic: userPic,
      userLanguage: userLang,
      category,
      subject: subject || category,
      status: "waiting",
      assignedAdminId: null,
      assignedAdminName: null,
      lastMessageText: initialMessage.slice(0, 300),
      lastSenderRole: "user",
      lastMessageAt: nowTs,
      unreadByAdmin: true,
      unreadByUser: false,
      messageCount: 1,
      platform,
      appVersion,
      createdAt: nowTs,
      updatedAt: nowTs,
    });

    const firstMsgRef = ticketRef.collection("messages").doc();
    batch.set(firstMsgRef, {
      senderId: uid,
      senderRole: "user",
      senderName: userName,
      text: initialMessage,
      createdAt: nowTs,
    });

    await batch.commit();
    await refreshSupportActiveAccess(uid);

    // Notify ONLY eligible category admins + super admins (FCM Push + In-App)
    const staffUids = await findEligibleStaffForCategory(category);
    const notifyTargets = staffUids.filter((sid) => sid !== uid);

    await Promise.all(
      notifyTargets.map(async (adminUid) => {
        try {
          const adminDoc = await db.collection("users").doc(adminUid).get();
          const aLang = extractUserLang(adminDoc.data() || {});
          const title = getNotifText(aLang, "fnNotifLiveSupportWaitingTitle");
          const body = getNotifText(aLang, "fnNotifLiveSupportWaitingBody", {
            userName,
            category,
            subject: initialMessage.slice(0, 120),
          });
          await createIdempotentNotification({
            targetUserId: adminUid,
            docId: `live_support_${ticketId}_${adminUid}`,
            type: "live_support_request",
            title,
            body,
            relatedId: ticketId,
            extra: {
              route: "live_support",
              ticketId,
              supportCategory: category,
              senderId: uid,
              senderImg: userPic,
            },
          });
        } catch (err) {
          console.warn("Live support admin notify error:", adminUid, err?.message);
        }
      }),
    );

    return {
      success: true,
      ticketId,
      alreadyActive: false,
      status: "waiting",
      notifiedAdmins: notifyTargets.length,
    };
  });

  /**
   * Staff callable: Claims a waiting Live Support ticket (binds `assignedAdminId` for scoped context).
   */
  const claimSupportTicket = onCall(async (request) => {
    const staff = await requireAdminRole(request, ["any_staff"]);
    const ticketId = String(request.data?.ticketId || "").trim();
    if (!ticketId) {
      throw new HttpsError("invalid-argument", "ticketId is required.");
    }

    const ticketRef = db.collection("support_tickets").doc(ticketId);
    const adminSnap = await db.collection("users").doc(staff.uid).get();
    const adminName = String(adminSnap.data()?.name || "Codex Support").slice(0, 120);

    const txResult = await db.runTransaction(async (tx) => {
      const tSnap = await tx.get(ticketRef);
      if (!tSnap.exists) {
        throw new HttpsError("not-found", "Support ticket not found.");
      }
      const tData = tSnap.data() || {};
      if (!canHandleSupportCategory(staff, tData.category)) {
        throw new HttpsError(
          "permission-denied",
          "You do not have access to this support category.",
        );
      }
      if (!ACTIVE_TICKET_STATUSES.includes(tData.status)) {
        throw new HttpsError("failed-precondition", "Ticket is already closed.");
      }
      if (
        tData.assignedAdminId &&
        tData.assignedAdminId !== staff.uid &&
        !staff.isSuperAdmin
      ) {
        throw new HttpsError(
          "failed-precondition",
          "Ticket is already claimed by another support agent.",
        );
      }

      const nowTs = admin.firestore.FieldValue.serverTimestamp();
      tx.update(ticketRef, {
        status: "in_progress",
        assignedAdminId: staff.uid,
        assignedAdminName: adminName,
        claimedAt: nowTs,
        unreadByAdmin: false,
        updatedAt: nowTs,
      });

      const sysMsgRef = ticketRef.collection("messages").doc();
      tx.set(sysMsgRef, {
        senderId: staff.uid,
        senderRole: "system",
        senderName: adminName,
        text: `${adminName} joined the live support chat.`,
        systemCode: "agent_joined",
        createdAt: nowTs,
      });

      return { userId: tData.userId, category: tData.category, userLang: tData.userLanguage || "en" };
    });

    await refreshSupportActiveAccess(txResult.userId);

    const uLang = txResult.userLang || "en";
    await createIdempotentNotification({
      targetUserId: txResult.userId,
      docId: `live_support_claim_${ticketId}_${staff.uid}`,
      type: "live_support_reply",
      title: getNotifText(uLang, "fnNotifLiveSupportJoinedTitle"),
      body: getNotifText(uLang, "fnNotifLiveSupportJoinedBody", {
        agentName: adminName,
      }),
      relatedId: ticketId,
      extra: {
        route: "live_support",
        ticketId,
        supportCategory: txResult.category,
      },
    }).catch(() => {});

    await writeAdminAuditLog({
      adminUid: staff.uid,
      action: "support_ticket_claimed",
      targetType: "support_ticket",
      targetId: ticketId,
      details: { category: txResult.category, targetUserId: txResult.userId },
    });

    return { success: true, ticketId, assignedAdminId: staff.uid, assignedAdminName: adminName };
  });

  /**
   * User OR eligible Staff callable: Sends a message inside an active Live Support ticket.
   */
  const sendSupportMessage = onCall(async (request) => {
    const uid = verifyUser(request);
    const ticketId = String(request.data?.ticketId || "").trim();
    const text = String(request.data?.text || "").trim().slice(0, 15000);
    const isInternalNote = request.data?.isInternalNote === true;
    if (!ticketId || !text) {
      throw new HttpsError("invalid-argument", "ticketId and text are required.");
    }

    const ticketRef = db.collection("support_tickets").doc(ticketId);
    const ticketSnap = await ticketRef.get();
    if (!ticketSnap.exists) {
      throw new HttpsError("not-found", "Support ticket not found.");
    }
    const tData = ticketSnap.data() || {};
    if (!ACTIVE_TICKET_STATUSES.includes(tData.status)) {
      throw new HttpsError("failed-precondition", "Cannot send messages to a closed ticket.");
    }

    const isTicketOwner = tData.userId === uid;
    let senderRole = "user";
    let senderName = tData.userName || "Codex User";

    if (!isTicketOwner) {
      const staff = await requireAdminRole(request, ["any_staff"]);
      if (!canHandleSupportCategory(staff, tData.category)) {
        throw new HttpsError("permission-denied", "No access to this support category.");
      }
      // Enforce assigned agent ownership lock (super_admin may always assist/override)
      if (tData.assignedAdminId && tData.assignedAdminId !== uid && !staff.isSuperAdmin) {
        throw new HttpsError(
          "failed-precondition",
          "This ticket is currently assigned to another support agent.",
        );
      }
      senderRole = "admin";
      const adminDoc = await db.collection("users").doc(uid).get();
      senderName = String(adminDoc.data()?.name || "Codex Support").slice(0, 120);
    } else if (isInternalNote) {
      throw new HttpsError("permission-denied", "Only support staff can add internal notes.");
    }

    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    if (isInternalNote) {
      // Dedicated staff-only subcollection so users can NEVER read internal notes
      const noteRef = ticketRef.collection("internal_notes").doc();
      await noteRef.set({
        senderId: uid,
        senderName,
        text,
        createdAt: nowTs,
      });
      await ticketRef.update({ updatedAt: nowTs }).catch(() => {});
      return { success: true, messageId: noteRef.id, senderRole: "internal_note", isInternalNote: true };
    }

    const msgRef = ticketRef.collection("messages").doc();
    const batch = db.batch();

    batch.set(msgRef, {
      senderId: uid,
      senderRole,
      senderName,
      text,
      createdAt: nowTs,
    });

    const ticketPatch = {
      lastMessageText: text.slice(0, 300),
      lastSenderRole: senderRole,
      lastMessageAt: nowTs,
      updatedAt: nowTs,
      messageCount: admin.firestore.FieldValue.increment(1),
    };

    if (senderRole === "admin") {
      ticketPatch.status = "waiting_user";
      ticketPatch.unreadByUser = true;
      ticketPatch.unreadByAdmin = false;
      if (!tData.assignedAdminId) {
        ticketPatch.assignedAdminId = uid;
        ticketPatch.assignedAdminName = senderName;
      }
    } else {
      ticketPatch.status = tData.assignedAdminId ? "in_progress" : "waiting";
      ticketPatch.unreadByAdmin = true;
      ticketPatch.unreadByUser = false;
    }

    batch.update(ticketRef, ticketPatch);
    await batch.commit();

    if (senderRole === "admin" && !tData.assignedAdminId) {
      await refreshSupportActiveAccess(tData.userId);
    }

    // Notify opposite party
    if (senderRole === "admin") {
      const uLang = tData.userLanguage || "en";
      await createIdempotentNotification({
        targetUserId: tData.userId,
        docId: `live_support_msg_${msgRef.id}`,
        type: "live_support_reply",
        title: getNotifText(uLang, "fnNotifLiveSupportReplyTitle"),
        body: `${senderName}: ${text.slice(0, 140)}`,
        relatedId: ticketId,
        extra: {
          route: "live_support",
          ticketId,
          supportCategory: tData.category,
        },
      }).catch(() => {});
    } else if (tData.assignedAdminId && tData.assignedAdminId !== uid) {
      const adminDoc = await db.collection("users").doc(tData.assignedAdminId).get();
      const aLang = extractUserLang(adminDoc.data() || {});
      await createIdempotentNotification({
        targetUserId: tData.assignedAdminId,
        docId: `live_support_msg_${msgRef.id}`,
        type: "live_support_request",
        title: getNotifText(aLang, "fnNotifLiveSupportUserMsgTitle"),
        body: `${senderName}: ${text.slice(0, 140)}`,
        relatedId: ticketId,
        extra: {
          route: "live_support",
          ticketId,
          supportCategory: tData.category,
          senderId: uid,
        },
      }).catch(() => {});
    }

    return { success: true, messageId: msgRef.id, senderRole };
  });

  /**
   * Staff callable: Transfers an active ticket to another support category.
   */
  const transferSupportTicket = onCall(async (request) => {
    const staff = await requireAdminRole(request, ["any_staff"]);
    const ticketId = String(request.data?.ticketId || "").trim();
    const targetCategory = String(request.data?.targetCategory || "").trim();
    const note = String(request.data?.note || "").trim().slice(0, 400);

    if (!ticketId || !VALID_SUPPORT_CATEGORIES.includes(targetCategory)) {
      throw new HttpsError("invalid-argument", "Valid ticketId and targetCategory required.");
    }

    const ticketRef = db.collection("support_tickets").doc(ticketId);
    const tSnap = await ticketRef.get();
    if (!tSnap.exists) throw new HttpsError("not-found", "Ticket not found.");
    const tData = tSnap.data() || {};
    if (!canHandleSupportCategory(staff, tData.category)) {
      throw new HttpsError("permission-denied", "No access to this ticket.");
    }

    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    await ticketRef.update({
      category: targetCategory,
      status: "waiting",
      assignedAdminId: null,
      assignedAdminName: null,
      unreadByAdmin: true,
      updatedAt: nowTs,
    });

    await ticketRef.collection("messages").add({
      senderId: staff.uid,
      senderRole: "system",
      senderName: "System",
      text: `Ticket transferred to ${targetCategory}${note ? `: ${note}` : "."}`,
      systemCode: "ticket_transferred",
      createdAt: nowTs,
    });

    await refreshSupportActiveAccess(tData.userId);

    // Alert destination category staff
    const staffUids = await findEligibleStaffForCategory(targetCategory);
    await Promise.all(
      staffUids
        .filter((sid) => sid !== tData.userId)
        .map(async (adminUid) => {
          const aDoc = await db.collection("users").doc(adminUid).get().catch(() => null);
          const aLang = extractUserLang(aDoc?.data() || {});
          return createIdempotentNotification({
            targetUserId: adminUid,
            docId: `live_support_xfer_${ticketId}_${targetCategory}_${adminUid}`,
            type: "live_support_request",
            title: getNotifText(aLang, "fnNotifLiveSupportTransferTitle"),
            body: `${tData.userName || "User"} (${targetCategory}): ${tData.subject || ""}`,
            relatedId: ticketId,
            extra: {
              route: "live_support",
              ticketId,
              supportCategory: targetCategory,
            },
          }).catch(() => {});
        }),
    );

    await writeAdminAuditLog({
      adminUid: staff.uid,
      action: "support_ticket_transferred",
      targetType: "support_ticket",
      targetId: ticketId,
      details: { fromCategory: tData.category, toCategory: targetCategory, note },
    });

    return { success: true, ticketId, category: targetCategory };
  });

  /**
   * User OR eligible Staff callable: Closes/resolves a ticket and IMMEDIATELY revokes
   * `support_active_access/{uid}` so staff can no longer inspect that user's data.
   */
  const closeSupportTicket = onCall(async (request) => {
    const uid = verifyUser(request);
    const ticketId = String(request.data?.ticketId || "").trim();
    const resolutionNote = String(request.data?.resolutionNote || "").trim().slice(0, 500);
    if (!ticketId) {
      throw new HttpsError("invalid-argument", "ticketId is required.");
    }

    const ticketRef = db.collection("support_tickets").doc(ticketId);
    const tSnap = await ticketRef.get();
    if (!tSnap.exists) throw new HttpsError("not-found", "Ticket not found.");
    const tData = tSnap.data() || {};

    const isOwner = tData.userId === uid;
    if (!isOwner) {
      const staff = await requireAdminRole(request, ["any_staff"]);
      if (!canHandleSupportCategory(staff, tData.category)) {
        throw new HttpsError("permission-denied", "No access to this ticket.");
      }
    }

    const nowTs = admin.firestore.FieldValue.serverTimestamp();
    const nextStatus = isOwner ? "closed" : "resolved";

    await ticketRef.update({
      status: nextStatus,
      closedBy: uid,
      closedByRole: isOwner ? "user" : "admin",
      resolutionNote: resolutionNote || null,
      closedAt: nowTs,
      unreadByAdmin: false,
      updatedAt: nowTs,
    });

    await ticketRef.collection("messages").add({
      senderId: uid,
      senderRole: "system",
      senderName: "System",
      text: resolutionNote || (isOwner ? "User closed the support ticket." : "Support ticket resolved."),
      systemCode: "ticket_closed",
      createdAt: nowTs,
    });

    // CRITICAL PRIVACY SHIELD: Immediately revoke scoped user inspection access
    await refreshSupportActiveAccess(tData.userId);

    if (!isOwner) {
      await writeAdminAuditLog({
        adminUid: uid,
        action: "support_ticket_closed",
        targetType: "support_ticket",
        targetId: ticketId,
        details: { category: tData.category, targetUserId: tData.userId, resolutionNote },
      });
    }

    return { success: true, ticketId, status: nextStatus };
  });

  /**
   * User callable: Rates a resolved/closed support ticket (1–5 stars).
   */
  const rateSupportTicket = onCall(async (request) => {
    const uid = verifyUser(request);
    const ticketId = String(request.data?.ticketId || "").trim();
    const rating = Math.round(Number(request.data?.rating || 0));
    const comment = String(request.data?.comment || "").trim().slice(0, 500);
    if (!ticketId || rating < 1 || rating > 5) {
      throw new HttpsError("invalid-argument", "Valid ticketId and rating (1-5) required.");
    }
    const ticketRef = db.collection("support_tickets").doc(ticketId);
    const tSnap = await ticketRef.get();
    if (!tSnap.exists || tSnap.data()?.userId !== uid) {
      throw new HttpsError("permission-denied", "Not your support ticket.");
    }
    await ticketRef.update({
      rating,
      ratingComment: comment || null,
      ratedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    return { success: true, rating };
  });

  /**
   * ZERO-TRUST SCOPED USER CONTEXT INSPECTOR:
   * - Accepts ONLY `ticketId` (never an arbitrary `userId`).
   * - Requires caller to be `super_admin` OR the ASSIGNED agent for that ACTIVE ticket's category.
   * - Once the ticket is closed/resolved, non-super-admins are immediately denied.
   * - Returns strictly category-scoped, privacy-masked diagnostics.
   * - Logs EVERY inspection to immutable `admin_logs`.
   */
  const getSupportTicketContext = onCall(async (request) => {
    const staff = await requireAdminRole(request, ["any_staff"]);
    const ticketId = String(request.data?.ticketId || "").trim();
    if (!ticketId) {
      throw new HttpsError("invalid-argument", "ticketId is required.");
    }

    const ticketSnap = await db.collection("support_tickets").doc(ticketId).get();
    if (!ticketSnap.exists) {
      throw new HttpsError("not-found", "Support ticket not found.");
    }
    const ticket = ticketSnap.data() || {};

    if (!staff.isSuperAdmin) {
      if (!canHandleSupportCategory(staff, ticket.category)) {
        throw new HttpsError(
          "permission-denied",
          "You do not have permission for this support category.",
        );
      }
      if (!ACTIVE_TICKET_STATUSES.includes(ticket.status)) {
        throw new HttpsError(
          "permission-denied",
          "User diagnostics access expires immediately once the ticket is closed.",
        );
      }
      if (ticket.assignedAdminId !== staff.uid) {
        throw new HttpsError(
          "failed-precondition",
          "Claim this ticket first to inspect the requester's scoped diagnostics.",
        );
      }
    }

    const targetUid = String(ticket.userId || "").trim();
    if (!targetUid) {
      throw new HttpsError("not-found", "Ticket has no requester userId.");
    }

    const [userSnap, privSnap, statsSnap] = await Promise.all([
      db.collection("users").doc(targetUid).get(),
      db.collection("users").doc(targetUid).collection("private").doc("account").get(),
      db.collection("user_stats").doc(targetUid).get(),
    ]);

    const u = userSnap.data() || {};
    const p = privSnap.data() || {};
    const s = statsSnap.data() || {};

    const ageTier =
      p.ageDeclarationLevel === "13_plus" ||
      Number(p.ageDeclarationMinimum) === 13 ||
      u.isMinor === true
        ? "13_17_minor"
        : "18_plus";

    const context = {
      ticketId,
      category: ticket.category,
      userId: targetUid,
      profile: {
        name: u.name || "",
        username: u.username || "",
        profilePic: u.profilePic || "",
        language: u.language || u.deviceLanguage || "",
        isVerified: u.isVerified === true,
        isPremium: u.isPremium === true,
        isSubscribedAuthor: u.isSubscribedAuthor === true,
        isBanned: u.isBanned === true,
        bannedReason: u.bannedReason || null,
        isDeleted: u.isDeleted === true,
        ageTier,
        hideFollowLists: u.hideFollowLists === true,
        publishedStories: Number(s.published_stories ?? s.works ?? 0) || 0,
        followers: Number(u.followerCount ?? s.followers ?? 0) || 0,
      },
    };

    const cat = ticket.category;

    if (cat === "account" || staff.isSuperAdmin) {
      let authInfo = {};
      try {
        const rec = await admin.auth().getUser(targetUid);
        authInfo = {
          emailMasked: maskEmail(rec.email || p.email || ""),
          emailVerified: rec.emailVerified === true,
          disabled: rec.disabled === true,
          providers: (rec.providerData || []).map((pd) => pd.providerId),
          lastSignInTime: rec.metadata?.lastSignInTime || null,
          creationTime: rec.metadata?.creationTime || null,
        };
      } catch (_) {}
      context.accountDiagnostics = {
        ...authInfo,
        dmPolicy: u.dmPolicy || "everyone",
        platform: ticket.platform || u.devicePlatform || "",
        appVersion: ticket.appVersion || "",
      };
    }

    if (cat === "billing_payout" || staff.isSuperAdmin) {
      const [txSnap, wdSnap, subsSnap, purchasesSnap] = await Promise.all([
        db
          .collection("transactions")
          .where("userId", "==", targetUid)
          .orderBy("createdAt", "desc")
          .limit(15)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("withdrawal_requests")
          .where("userId", "==", targetUid)
          .orderBy("requestedAt", "desc")
          .limit(10)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("users")
          .doc(targetUid)
          .collection("activeSubscriptions")
          .limit(15)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("store_sales")
          .where("userId", "==", targetUid)
          .orderBy("timestamp", "desc")
          .limit(10)
          .get()
          .catch(() => ({ docs: [] })),
      ]);

      context.financeDiagnostics = {
        codexCoins: Number(u.codexCoins || 0),
        bonusCoins: Number(u.bonusCoins || 0),
        earnedCoins: Number(u.stats?.earnedCoins ?? u.earnedCoins ?? 0),
        pendingWithdrawalTL: Number(u.stats?.pendingWithdrawalTL || 0),
        isPremium: u.isPremium === true,
        premiumExpiryDate: u.premiumExpiryDate?.toDate?.()?.toISOString?.() || null,
        activeSubscriptions: subsSnap.docs.map((d) => {
          const sd = d.data() || {};
          return {
            writerId: d.id,
            writerName: sd.writerName || sd.authorName || d.id,
            expiryDate: sd.expiryDate?.toDate?.()?.toISOString?.() || null,
          };
        }),
        recentPurchases: purchasesSnap.docs.map((d) => {
          const pd = d.data() || {};
          return {
            id: d.id,
            productId: pd.productId || "",
            amount: pd.price ?? pd.amount ?? 0,
            currency: pd.currency || "TRY",
            platform: pd.platform || "",
            createdAtMs: pd.timestamp?.toMillis?.() || 0,
          };
        }),
        recentTransactions: txSnap.docs.map((d) => {
          const td = d.data() || {};
          return {
            id: d.id,
            type: td.type || "",
            amount: td.amount ?? td.coins ?? 0,
            currency: td.currency || "COIN",
            createdAtMs: td.createdAt?.toMillis?.() || td.timestamp?.toMillis?.() || 0,
          };
        }),
        recentWithdrawals: wdSnap.docs.map((d) => {
          const wd = d.data() || {};
          return {
            id: d.id,
            status: wd.status || "pending",
            amount: wd.amount ?? wd.amountTL ?? 0,
            currency: wd.currency || "TL",
            ibanMasked: maskIban(wd.paymentInfo || wd.iban || wd.bankAccount || ""),
            requestedAtMs: wd.requestedAt?.toMillis?.() || 0,
          };
        }),
      };
    }

    if (cat === "moderation_copyright" || staff.isSuperAdmin) {
      const [storiesSnap, reportsAgainstSnap, reportsBySnap] = await Promise.all([
        db
          .collection("stories")
          .where("authorId", "==", targetUid)
          .limit(15)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("reports")
          .where("reportedUserId", "==", targetUid)
          .limit(10)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("reports")
          .where("reporterId", "==", targetUid)
          .limit(10)
          .get()
          .catch(() => ({ docs: [] })),
      ]);

      context.moderationDiagnostics = {
        bannedUntil: u.bannedUntil?.toDate?.()?.toISOString?.() || null,
        stories: storiesSnap.docs.map((d) => {
          const sd = d.data() || {};
          return {
            id: d.id,
            title: sd.title || "",
            isPublished: sd.isPublished === true,
            moderationHidden: sd.moderationHidden === true,
            isMature: sd.isMature === true,
            views: Number(sd.stats?.views ?? sd.views ?? 0),
          };
        }),
        reportsAgainstCount: reportsAgainstSnap.docs.length,
        reportsFiledCount: reportsBySnap.docs.length,
        recentReports: reportsAgainstSnap.docs.map((d) => {
          const rd = d.data() || {};
          return {
            id: d.id,
            targetType: rd.targetType || "",
            reason: rd.reason || "",
            status: rd.status || "pending",
          };
        }),
        filedReports: reportsBySnap.docs.map((d) => {
          const rd = d.data() || {};
          return {
            id: d.id,
            targetType: rd.targetType || "",
            reason: rd.reason || "",
            status: rd.status || "pending",
          };
        }),
      };
    }

    if (
      cat === "technical_audio" ||
      cat === "community_clubs" ||
      cat === "general" ||
      staff.isSuperAdmin
    ) {
      const [clubsSnap, prevTicketsSnap, authoredStoriesSnap] = await Promise.all([
        db
          .collection("users")
          .doc(targetUid)
          .collection("myChannels")
          .limit(15)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("support_tickets")
          .where("userId", "==", targetUid)
          .orderBy("createdAt", "desc")
          .limit(8)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("stories")
          .where("authorId", "==", targetUid)
          .limit(20)
          .get()
          .catch(() => ({ docs: [] })),
      ]);
      const totalChapters = authoredStoriesSnap.docs.reduce((sum, d) => {
        const sd = d.data() || {};
        return sum + Number(sd.stats?.chapters ?? sd.chapterCount ?? 0);
      }, 0);

      context.technicalDiagnostics = {
        platform: ticket.platform || u.devicePlatform || "",
        appVersion: ticket.appVersion || "",
        hasFcmToken: Boolean(
          u.fcmToken || (Array.isArray(u.fcmTokens) && u.fcmTokens.length > 0),
        ),
        deviceLanguage: u.deviceLanguage || "",
        contentLanguage: u.contentLanguage || "all",
        badges: Array.isArray(u.badges) ? u.badges.slice(0, 20) : [],
        readingStreak: Number(u.streaks?.reading?.current ?? u.readingStreak ?? 0),
        writingStreak: Number(u.streaks?.writing?.current ?? u.stats?.streak ?? 0),
        totalAuthoredChapters: totalChapters,
        joinedClubs: clubsSnap.docs.map((d) => ({
          id: d.id,
          name: String(d.data()?.name || d.id),
          role: String(d.data()?.role || "member"),
        })),
        previousTickets: prevTicketsSnap.docs
          .filter((d) => d.id !== ticketId)
          .map((d) => ({
            id: d.id,
            category: String(d.data()?.category || ""),
            status: String(d.data()?.status || ""),
            subject: String(d.data()?.subject || "").slice(0, 100),
          })),
      };
    }

    // Mandatory forensic audit log on EVERY inspection
    await writeAdminAuditLog({
      adminUid: staff.uid,
      action: "support_context_viewed",
      targetType: "user",
      targetId: targetUid,
      details: {
        ticketId,
        category: cat,
        isSuperAdmin: staff.isSuperAdmin,
      },
    });

    return { success: true, context };
  });

  /**
   * Server-side paginated directory search for Admin (replaces 1000-doc client listeners).
   * Explicitly DENIED to pure `support_agent` (they cannot browse arbitrary users!).
   */
  const adminSearchDirectory = onCall(async (request) => {
    await requireAdminRole(request, [
      "super_admin",
      "moderation_admin",
      "finance_admin",
      "editorial_admin",
      "community_admin",
    ]);
    const target = String(request.data?.target || "users").trim();
    const rawQuery = String(request.data?.query || "").trim();
    const limitNum = Math.min(40, Math.max(5, Number(request.data?.limit || 25)));

    if (target === "users") {
      if (!rawQuery) {
        const snap = await db
          .collection("users")
          .orderBy("createdAt", "desc")
          .limit(limitNum)
          .get();
        return {
          items: snap.docs.map((d) => ({ id: d.id, ...d.data() })),
        };
      }

      const clean = rawQuery.replace(/^@+/, "").toLowerCase();
      const resultsMap = new Map();

      // 1. Direct UID hit
      const byUid = await db.collection("users").doc(rawQuery).get().catch(() => null);
      if (byUid && byUid.exists) {
        resultsMap.set(byUid.id, { id: byUid.id, ...byUid.data() });
      }

      // 2. Prefix search on username_lowercase and name_lowercase
      const [uByHandle, uByName] = await Promise.all([
        db
          .collection("users")
          .where("username_lowercase", ">=", clean)
          .where("username_lowercase", "<=", `${clean}\uf8ff`)
          .limit(limitNum)
          .get()
          .catch(() => ({ docs: [] })),
        db
          .collection("users")
          .where("name_lowercase", ">=", clean)
          .where("name_lowercase", "<=", `${clean}\uf8ff`)
          .limit(limitNum)
          .get()
          .catch(() => ({ docs: [] })),
      ]);

      for (const d of [...uByHandle.docs, ...uByName.docs]) {
        if (!resultsMap.has(d.id)) {
          resultsMap.set(d.id, { id: d.id, ...d.data() });
        }
      }

      return { items: Array.from(resultsMap.values()).slice(0, limitNum) };
    }

    if (target === "stories") {
      if (!rawQuery) {
        const snap = await db
          .collection("stories")
          .orderBy("createdAt", "desc")
          .limit(limitNum)
          .get();
        return {
          items: snap.docs.map((d) => ({ id: d.id, ...d.data() })),
        };
      }
      const resultsMap = new Map();
      const byId = await db.collection("stories").doc(rawQuery).get().catch(() => null);
      if (byId && byId.exists) {
        resultsMap.set(byId.id, { id: byId.id, ...byId.data() });
      }
      const clean = rawQuery.toLowerCase();
      const byTitle = await db
        .collection("stories")
        .where("title_lowercase", ">=", clean)
        .where("title_lowercase", "<=", `${clean}\uf8ff`)
        .limit(limitNum)
        .get()
        .catch(() => ({ docs: [] }));
      for (const d of byTitle.docs) {
        if (!resultsMap.has(d.id)) {
          resultsMap.set(d.id, { id: d.id, ...d.data() });
        }
      }
      return { items: Array.from(resultsMap.values()).slice(0, limitNum) };
    }

    throw new HttpsError("invalid-argument", "Invalid target.");
  });

  /**
   * Unified creator application review (Verified Writer / Writer Subscription).
   * Writes immutable `admin_logs` and sends localized notification to the writer.
   */
  const adminReviewCreatorApplication = onCall(async (request) => {
    const staff = await requireAdminRole(request, ["editorial_admin", "super_admin"]);
    const targetUid = String(request.data?.targetUid || "").trim();
    const kind = String(request.data?.kind || "").trim(); // 'verification' | 'subscription'
    const approve = request.data?.approve === true;
    const reason = String(request.data?.reason || "").trim().slice(0, 300);

    if (!targetUid || !["verification", "subscription"].includes(kind)) {
      throw new HttpsError("invalid-argument", "Valid targetUid and kind required.");
    }

    const userRef = db.collection("users").doc(targetUid);
    const uSnap = await userRef.get();
    if (!uSnap.exists) throw new HttpsError("not-found", "User not found.");
    const uData = uSnap.data() || {};
    const uLang = extractUserLang(uData);

    if (kind === "verification") {
      await userRef.set(
        {
          isVerified: approve,
          verificationRequested: false,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        },
        { merge: true },
      );
      await db
        .collection("user_stats")
        .doc(targetUid)
        .set({ isVerified: approve }, { merge: true })
        .catch(() => {});
    } else {
      await userRef.set(
        {
          isSubscribedAuthor: approve,
          subscriptionRequested: false,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        },
        { merge: true },
      );
      await db
        .collection("user_stats")
        .doc(targetUid)
        .set({ isSubscribedAuthor: approve }, { merge: true })
        .catch(() => {});
    }

    const reasonSuffix = reason
      ? getNotifText(uLang, "fnNotifWithdrawalReasonPrefix", { reason })
      : "";
    const title =
      kind === "verification"
        ? approve
          ? getNotifText(uLang, "fnNotifCreatorVerifiedApprovedTitle")
          : getNotifText(uLang, "fnNotifCreatorReviewRejectedTitle")
        : approve
          ? getNotifText(uLang, "fnNotifCreatorSubApprovedTitle")
          : getNotifText(uLang, "fnNotifCreatorReviewRejectedTitle");

    const body = approve
      ? getNotifText(uLang, "fnNotifCreatorReviewApprovedBody")
      : getNotifText(uLang, "fnNotifCreatorReviewRejectedBody", {
          reasonSuffix,
        });

    await createIdempotentNotification({
      targetUserId: targetUid,
      docId: `creator_review_${kind}_${targetUid}_${Date.now()}`,
      type: "system",
      title,
      body,
      relatedId: targetUid,
      extra: { route: "settings" },
    }).catch(() => {});

    await writeAdminAuditLog({
      adminUid: staff.uid,
      action: `${kind}_${approve ? "approved" : "rejected"}`,
      targetType: "user",
      targetId: targetUid,
      details: { approve, reason },
    });

    return { success: true, kind, approve, targetUid };
  });

  /**
   * Computes pre-aggregated `app_config/admin_stats` using cheap `.count()` queries.
   * Replaces catastrophic full-collection `Source.server` scans on Mobile & Web Admin!
   */
  async function computeAndStoreAdminPlatformStats() {
    const [
      usersCount,
      storiesCount,
      publishedStoriesCount,
      pendingReportsCount,
      pendingWithdrawalsCount,
      waitingSupportCount,
      unreadFeedbackCount,
      pendingVerifCount,
      pendingSubCount,
      bookClubsCount,
      discussionsCount,
      retryQueueCount,
      topStoriesSnap,
      topWritersSnap,
    ] = await Promise.all([
      db.collection("users").count().get(),
      db.collection("stories").count().get(),
      db.collection("stories").where("isPublished", "==", true).count().get(),
      db.collection("reports").where("status", "==", "pending").count().get(),
      db.collection("withdrawal_requests").where("status", "==", "pending").count().get(),
      db.collection("support_tickets").where("status", "==", "waiting").count().get(),
      db.collection("user_feedback").where("isRead", "==", false).count().get(),
      db.collection("users").where("verificationRequested", "==", true).count().get(),
      db.collection("users").where("subscriptionRequested", "==", true).count().get(),
      db.collection("book_clubs").count().get(),
      db.collection("discussions").count().get(),
      db.collection("notification_retry_queue").count().get(),
      db
        .collection("stories")
        .where("isPublished", "==", true)
        .orderBy("stats.views", "desc")
        .limit(15)
        .get()
        .catch(() => ({ docs: [] })),
      db
        .collection("user_stats")
        .orderBy("followers", "desc")
        .limit(15)
        .get()
        .catch(() => ({ docs: [] })),
    ]);

    const payload = {
      counts: {
        users: usersCount.data().count,
        stories: storiesCount.data().count,
        publishedStories: publishedStoriesCount.data().count,
        pendingReports: pendingReportsCount.data().count,
        pendingWithdrawals: pendingWithdrawalsCount.data().count,
        waitingSupport: waitingSupportCount.data().count,
        unreadFeedback: unreadFeedbackCount.data().count,
        pendingVerifications: pendingVerifCount.data().count,
        pendingSubscriptions: pendingSubCount.data().count,
        bookClubs: bookClubsCount.data().count,
        discussions: discussionsCount.data().count,
        retryQueue: retryQueueCount.data().count,
      },
      topStories: topStoriesSnap.docs.map((d) => {
        const s = d.data() || {};
        return {
          id: d.id,
          title: String(s.title || ""),
          authorName: String(s.authorName || ""),
          views: Number(s.stats?.views ?? s.views ?? 0),
          likes: Number(s.stats?.likes ?? s.likes ?? 0),
          language: String(s.language || "tr"),
          category: String(s.category || ""),
        };
      }),
      topWriters: topWritersSnap.docs.map((d) => {
        const w = d.data() || {};
        return {
          id: d.id,
          name: String(w.name || ""),
          username: String(w.username || ""),
          followers: Number(w.followers ?? w.followerCount ?? 0),
          views: Number(w.views ?? 0),
          works: Number(w.published_stories ?? w.works ?? 0),
        };
      }),
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    };

    await db.collection("app_config").doc("admin_stats").set(payload, { merge: true });
    return payload;
  }

  const adminRefreshPlatformStats = onCall(async (request) => {
    await requireAdminRole(request, ["any_staff"]);
    const stats = await computeAndStoreAdminPlatformStats();
    return { success: true, counts: stats.counts };
  });

  const rebuildAdminPlatformStats = onSchedule("every 6 hours", async () => {
    await computeAndStoreAdminPlatformStats();
    // Auto-close idle waiting_user support tickets older than 48 hours
    const cutoff = admin.firestore.Timestamp.fromMillis(
      Date.now() - 48 * 60 * 60 * 1000,
    );
    const staleSnap = await db
      .collection("support_tickets")
      .where("status", "==", "waiting_user")
      .where("updatedAt", "<", cutoff)
      .limit(50)
      .get()
      .catch(() => ({ docs: [] }));

    for (const d of staleSnap.docs) {
      const tData = d.data() || {};
      await d.ref.update({
        status: "closed",
        closedByRole: "system_timeout",
        closedAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      if (tData.userId) {
        await refreshSupportActiveAccess(tData.userId).catch(() => {});
      }
    }
  });

  /**
   * Unified schema-safe content moderation callable (fixes Mobile/Web report & archive drift).
   */
  const adminModerateReport = onCall(async (request) => {
    const staff = await requireAdminRole(request, [
      "moderation_admin",
      "community_admin",
      "super_admin",
    ]);
    const reportId = String(request.data?.reportId || "").trim();
    const action = String(request.data?.action || "").trim(); // 'hide' | 'restore' | 'resolve' | 'dismiss' | 'delete_report' | 'warn_user'
    const note = String(request.data?.note || "").trim().slice(0, 400);
    const labelTag = String(request.data?.labelTag || "").trim().slice(0, 40); // e.g. 'dmca' | 'ban_appeal'

    if (
      !reportId ||
      !["hide", "restore", "resolve", "dismiss", "delete_report", "warn_user"].includes(action)
    ) {
      throw new HttpsError("invalid-argument", "Valid reportId and action required.");
    }

    const reportRef = db.collection("reports").doc(reportId);
    const rSnap = await reportRef.get();
    if (!rSnap.exists) throw new HttpsError("not-found", "Report not found.");
    const rData = rSnap.data() || {};
    const nowTs = admin.firestore.FieldValue.serverTimestamp();

    if (action === "warn_user") {
      const targetUserId = String(rData.reportedUserId || rData.targetUserId || "").trim();
      if (!targetUserId) {
        throw new HttpsError("failed-precondition", "No target user on report.");
      }
      await db.collection("users").doc(targetUserId).update({
        warningsCount: admin.firestore.FieldValue.increment(1),
        lastWarningAt: nowTs,
        lastWarningReason: note || rData.reason || "Community guidelines warning",
      }).catch(() => {});
      await createIdempotentNotification({
        targetUserId,
        docId: `mod_warn_${reportId}`,
        type: "system",
        title: "Moderation Notice",
        body: note || "Your content was flagged under Codex Community Guidelines.",
        relatedId: reportId,
      }).catch(() => {});
      await reportRef.update({
        status: "resolved",
        moderationAction: "warned",
        ...(labelTag ? { labelTag } : {}),
        resolvedBy: staff.uid,
        resolvedAt: nowTs,
        moderationNote: note || null,
      });
      await writeAdminAuditLog({
        adminUid: staff.uid,
        action: "report_warn_user",
        targetType: "user",
        targetId: targetUserId,
        details: { reportId, note, labelTag },
      });
      return { success: true, action };
    }

    if (action === "delete_report") {
      await reportRef.delete();
      await writeAdminAuditLog({
        adminUid: staff.uid,
        action: "report_deleted",
        targetType: "report",
        targetId: reportId,
        details: { note },
      });
      return { success: true, action };
    }

    if (action === "resolve" || action === "dismiss") {
      await reportRef.update({
        status: action === "resolve" ? "resolved" : "dismissed",
        ...(labelTag ? { labelTag } : {}),
        resolvedBy: staff.uid,
        resolvedAt: nowTs,
        moderationNote: note || null,
      });
      await writeAdminAuditLog({
        adminUid: staff.uid,
        action: `report_${action}`,
        targetType: "report",
        targetId: reportId,
        details: { note, labelTag },
      });
      return { success: true, action };
    }

    // Resolve target reference across top-level & nested Mobile/Web report schemas
    const rawType = String(rData.targetType || rData.type || "").toLowerCase();
    const targetId = String(rData.targetId || rData.storyId || rData.targetUserId || "").trim();
    const storyId = String(rData.storyId || "").trim();
    const chapterId = String(rData.chapterId || "").trim();
    const discussionId = String(rData.discussionId || "").trim();
    const channelId = String(rData.channelId || "").trim();

    const colMap = {
      story: "stories",
      discussion: "discussions",
      discussion_post: "discussions",
      post: "discussions",
      teaser: "story_teasers",
      story_teaser: "story_teasers",
      book_club: "book_clubs",
      club: "book_clubs",
      channel: "channels",
    };
    const targetCol = colMap[rawType];

    let targetRef = null;
    let archiveDocId = "";
    if (targetCol && targetId) {
      targetRef = db.collection(targetCol).doc(targetId);
      archiveDocId = `${targetCol}_${targetId}`;
    } else if (rawType === "chapter" && storyId && targetId) {
      targetRef = db.collection("stories").doc(storyId).collection("chapters").doc(targetId);
      archiveDocId = `chapter_${storyId}_${targetId}`;
    } else if (rawType === "comment" && storyId && chapterId && targetId) {
      targetRef = db
        .collection("stories").doc(storyId)
        .collection("chapters").doc(chapterId)
        .collection("comments").doc(targetId);
      archiveDocId = `ch_comment_${targetId}`;
    } else if (rawType === "comment" && discussionId && targetId) {
      targetRef = db.collection("discussions").doc(discussionId).collection("comments").doc(targetId);
      archiveDocId = `disc_comment_${targetId}`;
    } else if (rawType === "message" && channelId && targetId) {
      targetRef = db.collection("channels").doc(channelId).collection("messages").doc(targetId);
      archiveDocId = `ch_msg_${targetId}`;
    }

    if (targetRef) {
      const tSnap = await targetRef.get();
      if (tSnap.exists) {
        const tDoc = tSnap.data() || {};
        if (action === "hide") {
          await db.collection("moderation_archives").doc(archiveDocId).set(
            {
              targetCollection: targetCol || rawType,
              targetPath: targetRef.path,
              targetType: rawType,
              targetId,
              reportId,
              title: String(tDoc.title || tDoc.name || tDoc.content || tDoc.text || "").slice(0, 160),
              reason: String(note || rData.reason || "Moderation hidden").slice(0, 300),
              ...(labelTag ? { labelTag } : {}),
              archivedBy: staff.uid,
              archivedAt: nowTs,
              createdAt: nowTs,
              previousState: {
                isPublished: tDoc.isPublished ?? null,
                moderationHidden: tDoc.moderationHidden ?? false,
                content: tDoc.content ?? null,
                title: tDoc.title ?? null,
              },
            },
            { merge: true },
          );
          await targetRef.update({
            moderationHidden: true,
            ...(targetCol === "stories" || rawType === "chapter" ? { isPublished: false } : {}),
            moderatedAt: nowTs,
            moderatedBy: staff.uid,
          });
        } else if (action === "restore") {
          const archRef = db.collection("moderation_archives").doc(archiveDocId);
          const archSnap = await archRef.get().catch(() => null);
          const prev = archSnap?.data()?.previousState || {};
          const restorePayload = {
            moderationHidden: false,
            autoQuarantinedAt: null,
            restoredAt: nowTs,
            restoredBy: staff.uid,
          };
          if ((targetCol === "stories" || rawType === "chapter") && prev.isPublished !== false) {
            restorePayload.isPublished = true;
          }
          if (targetCol === "discussions") {
            if (prev.content && !tDoc.content) restorePayload.content = prev.content;
            if (prev.title && !tDoc.title) restorePayload.title = prev.title;
          }
          await targetRef.update(restorePayload);
          await archRef.delete().catch(() => {});
        }
      }
    }

    await reportRef.update({
      status: "resolved",
      moderationAction: action === "hide" ? "hidden" : "restored",
      ...(labelTag ? { labelTag } : {}),
      autoQuarantined: action === "restore" ? false : rData.autoQuarantined === true,
      resolvedBy: staff.uid,
      resolvedAt: nowTs,
      moderationNote: note || null,
    });

    await writeAdminAuditLog({
      adminUid: staff.uid,
      action: action === "hide" ? "content_hidden" : "content_restored",
      targetType: rawType || "report",
      targetId: targetId || reportId,
      details: { reportId, targetCol: targetCol || null, note },
    });

    return { success: true, action, targetId };
  });

  /**
   * Server-side RBAC-guarded batch translator for Platform News & App Popups.
   * Replaces unsafe client-side browser/device scraping loops with paced,
   * server-originated translation in chunks.
   */
  const adminTranslateBatch = onCall({ timeoutSeconds: 180 }, async (request) => {
    await requireAdminRole(request, ["editorial_admin", "super_admin"]);
    const sourceLang = String(request.data?.sourceLang || "tr").trim().toLowerCase();
    const rawTargets = Array.isArray(request.data?.targetLanguages)
      ? request.data.targetLanguages.map((l) => String(l).trim().toLowerCase()).filter(Boolean)
      : [];
    const targetLanguages = [...new Set(rawTargets)].filter((l) => l !== sourceLang).slice(0, 60);
    const fields = (request.data?.fields && typeof request.data.fields === "object")
      ? request.data.fields
      : {};
    const fieldKeys = Object.keys(fields).filter((k) => typeof fields[k] === "string" && fields[k].trim());

    const result = {};
    for (const key of fieldKeys) {
      result[key] = { [sourceLang]: String(fields[key]).trim() };
    }
    if (targetLanguages.length === 0 || fieldKeys.length === 0) {
      return { success: true, translations: result };
    }

    const mapLang = (code) => {
      if (code === "fil") return "tl";
      if (code === "nb") return "no";
      if (code === "he") return "iw";
      if (code === "zh") return "zh-CN";
      return code;
    };

    const translateSingle = async (text, targetCode) => {
      const tl = mapLang(targetCode);
      const sl = mapLang(sourceLang);
      // Primary: MyMemory official REST endpoint (no scraping headers required)
      try {
        const mmUrl = `https://api.mymemory.translated.net/get?q=${encodeURIComponent(text.slice(0, 500))}&langpair=${encodeURIComponent(sl)}|${encodeURIComponent(tl)}`;
        const mmRes = await fetch(mmUrl, { signal: AbortSignal.timeout(5000) });
        if (mmRes.ok) {
          const mmJson = await mmRes.json();
          const translated = String(mmJson?.responseData?.translatedText || "").trim();
          if (translated && !translated.toUpperCase().includes("MYMEMORY WARNING")) {
            return translated;
          }
        }
      } catch (_) {}
      // Secondary fallback: Google Translate JSON endpoint (server-paced)
      try {
        const gUrl = `https://translate.googleapis.com/translate_a/single?client=gtx&sl=${encodeURIComponent(sl)}&tl=${encodeURIComponent(tl)}&dt=t&q=${encodeURIComponent(text.slice(0, 1500))}`;
        const gRes = await fetch(gUrl, { signal: AbortSignal.timeout(5000) });
        if (gRes.ok) {
          const gJson = await gRes.json();
          if (Array.isArray(gJson) && Array.isArray(gJson[0])) {
            const joined = gJson[0]
              .map((p) => (Array.isArray(p) && typeof p[0] === "string" ? p[0] : ""))
              .join("")
              .trim();
            if (joined) return joined;
          }
        }
      } catch (_) {}
      return text;
    };

    for (let i = 0; i < targetLanguages.length; i += 6) {
      const chunk = targetLanguages.slice(i, i + 6);
      await Promise.all(
        chunk.map(async (lang) => {
          for (const key of fieldKeys) {
            const src = String(fields[key]).trim();
            result[key][lang] = await translateSingle(src, lang);
          }
        })
      );
    }

    return { success: true, translations: result };
  });

  return {
    VALID_ADMIN_ROLES,
    VALID_SUPPORT_CATEGORIES,
    resolveUserRolesFromDoc,
    getEffectiveSupportCategories,
    canHandleSupportCategory,
    requireAdminRole,
    syncStaffClaimsForUser,
    adminAssignStaffRoles,
    createSupportTicket,
    claimSupportTicket,
    sendSupportMessage,
    transferSupportTicket,
    closeSupportTicket,
    rateSupportTicket,
    getSupportTicketContext,
    adminSearchDirectory,
    adminReviewCreatorApplication,
    adminRefreshPlatformStats,
    rebuildAdminPlatformStats,
    adminModerateReport,
    adminTranslateBatch,
  };
}

module.exports = {
  VALID_ADMIN_ROLES,
  VALID_SUPPORT_CATEGORIES,
  resolveUserRolesFromDoc,
  getEffectiveSupportCategories,
  canHandleSupportCategory,
  createAdminRbacSupportModule,
};
