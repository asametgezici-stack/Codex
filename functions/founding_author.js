/**
 * Codex Founding Author Program (First 100 Verified Authors)
 *
 * Security & Business Invariants:
 * - Strictly capped at `maxSlots = 100` approved Founding Authors via atomic Firestore Transaction.
 * - Completely separate from legacy `isFounder` (first 1,000 early-bird members).
 *   Uses server-protected `isFoundingAuthor`, `foundingAuthorNumber` (1..100),
 *   `foundingAuthorStatus` (`none | pending | approved | rejected | revoked`),
 *   and `foundingAuthorApprovedAt`.
 * - Benefits of Verified Founding Author:
 *     1. Verified Founding Author seal/badge on profile, stories & comments (`#1..#100`)
 *     2. 0% Codex platform commission on paid earnings (100% of post-store/tax net revenue!)
 *     3. Ad-free experience across Mobile (AdMob) & Web (AdSense)
 * - Only `super_admin` and `editorial_admin` can list/approve/reject/revoke applications.
 */

const { onCall, HttpsError } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");
const { getNotifText } = require("./notification_i18n");

const FOUNDING_AUTHOR_MAX_SLOTS = 100;

function normalizeStringList(raw, maxItems, maxLen) {
  let items = [];
  if (Array.isArray(raw)) {
    items = raw.map((x) => String(x || "").trim());
  } else if (typeof raw === "string") {
    items = raw.split(/[\r\n,]+/).map((s) => s.trim());
  }
  const seen = new Set();
  const out = [];
  for (const item of items) {
    const clean = item.replace(/\s+/g, " ").trim().slice(0, maxLen);
    if (clean.length < 2) continue;
    const key = clean.toLowerCase();
    if (seen.has(key)) continue;
    seen.add(key);
    out.push(clean);
    if (out.length >= maxItems) break;
  }
  return out;
}

function isValidHttpUrl(raw) {
  try {
    const u = new URL(raw);
    return u.protocol === "http:" || u.protocol === "https:";
  } catch (_) {
    return false;
  }
}

function createFoundingAuthorModule({
  db,
  verifyUser,
  requireAdminRole,
  writeAdminAuditLog,
  createIdempotentNotification,
  extractUserLang,
}) {
  const quotaRef = () => db.collection("app_config").doc("founding_authors");
  const appRef = (uid) => db.collection("founding_author_applications").doc(uid);

  async function notifyEditorialStaff(applicantName, applicantUid, appliedFrom) {
    try {
      const [superSnap, editSnap] = await Promise.all([
        db.collection("users").where("adminRoles", "array-contains", "super_admin").limit(15).get(),
        db.collection("users").where("adminRoles", "array-contains", "editorial_admin").limit(15).get(),
      ]);
      const targets = new Map();
      for (const doc of [...superSnap.docs, ...editSnap.docs]) {
        if (doc.id !== applicantUid) targets.set(doc.id, doc.data() || {});
      }
      if (targets.size === 0) {
        const legacyAdmins = await db.collection("users").where("role", "==", "admin").limit(10).get();
        for (const doc of legacyAdmins.docs) {
          if (doc.id !== applicantUid) targets.set(doc.id, doc.data() || {});
        }
      }
      const writes = [];
      for (const [staffUid, staffData] of targets.entries()) {
        const lang = extractUserLang(staffData);
        const title = getNotifText(lang, "fnNotifFoundingAppNewTitle") || "Yeni Kurucu Yazar Başvurusu";
        const body = getNotifText(lang, "fnNotifFoundingAppNewBody", { authorName: applicantName }) ||
          `${applicantName} Kurucu Yazar (İlk 100) programına başvurdu.`;
        writes.push(
          createIdempotentNotification({
            targetUserId: staffUid,
            dedupeKey: `founding_app_${applicantUid}_${Date.now().toString().slice(0, 8)}`,
            title,
            body,
            type: "admin_founding_author",
            data: {
              type: "admin_founding_author",
              applicantUid,
              appliedFrom,
            },
          }).catch(() => {}),
        );
      }
      await Promise.all(writes);
    } catch (err) {
      console.warn("notifyEditorialStaff error:", err?.message || err);
    }
  }

  /**
   * Public/authenticated lightweight status endpoint (1-2 doc reads).
   */
  const getFoundingAuthorStatus = onCall(async (request) => {
    const uid = request.auth?.uid || null;
    const reads = [quotaRef().get()];
    if (uid) {
      reads.push(db.collection("users").doc(uid).get());
      reads.push(appRef(uid).get());
    }
    const [qSnap, uSnap, aSnap] = await Promise.all(reads);
    const qData = qSnap.exists ? qSnap.data() || {} : {};
    const maxSlots = Number(qData.maxSlots || FOUNDING_AUTHOR_MAX_SLOTS);
    const approvedCount = Math.max(0, Number(qData.approvedCount || 0));
    const remainingSlots = Math.max(0, maxSlots - approvedCount);
    const isOpen = qData.isOpen !== false && remainingSlots > 0;

    const uData = uSnap && uSnap.exists ? uSnap.data() || {} : {};
    const aData = aSnap && aSnap.exists ? aSnap.data() || {} : null;

    return {
      maxSlots,
      approvedCount,
      remainingSlots,
      isOpen,
      isFoundingAuthor: uData.isFoundingAuthor === true,
      foundingAuthorNumber: uData.foundingAuthorNumber || null,
      foundingAuthorStatus: uData.foundingAuthorStatus || (aData?.status || "none"),
      application: aData ? {
        status: aData.status || "pending",
        previousBooks: aData.previousBooks || "",
        socialLinks: Array.isArray(aData.socialLinks) ? aData.socialLinks : [],
        publishedPlatforms: Array.isArray(aData.publishedPlatforms) ? aData.publishedPlatforms : [],
        printBookSalesUrl: aData.printBookSalesUrl || "",
        authorNote: aData.authorNote || "",
        foundingNumber: aData.foundingNumber || null,
        rejectionReason: aData.rejectionReason || "",
        createdAtMs: aData.createdAt?.toMillis ? aData.createdAt.toMillis() : null,
        reviewedAtMs: aData.reviewedAt?.toMillis ? aData.reviewedAt.toMillis() : null,
      } : null,
    };
  });

  /**
   * Submits or re-submits (after rejection) a Founding Author application.
   */
  const submitFoundingAuthorApplication = onCall(async (request) => {
    const uid = verifyUser(request);
    const data = request.data || {};

    const previousBooks = String(data.previousBooks || "").trim().slice(0, 2000);
    const socialLinks = normalizeStringList(data.socialLinks, 8, 300);
    const publishedPlatforms = normalizeStringList(data.publishedPlatforms, 12, 100);
    const printBookSalesUrl = String(data.printBookSalesUrl || "").trim().slice(0, 500);
    const authorNote = String(data.authorNote || "").trim().slice(0, 1000);
    const appliedFromRaw = String(data.appliedFrom || "drawer").trim().toLowerCase();
    const appliedFrom = ["onboarding", "drawer", "web"].includes(appliedFromRaw)
      ? appliedFromRaw
      : "drawer";

    if (previousBooks.length < 3) {
      throw new HttpsError(
        "invalid-argument",
        "Please list the book(s) or stories you have previously written.",
        { code: "PREVIOUS_BOOKS_REQUIRED" },
      );
    }
    if (socialLinks.length === 0) {
      throw new HttpsError(
        "invalid-argument",
        "Please enter at least one social media account or author link.",
        { code: "SOCIAL_LINKS_REQUIRED" },
      );
    }
    if (publishedPlatforms.length === 0) {
      throw new HttpsError(
        "invalid-argument",
        "Please specify at least one platform where your books are published.",
        { code: "PLATFORMS_REQUIRED" },
      );
    }
    if (printBookSalesUrl && !isValidHttpUrl(printBookSalesUrl)) {
      throw new HttpsError(
        "invalid-argument",
        "Print book sales link must be a valid https:// or http:// URL.",
        { code: "INVALID_SALES_URL" },
      );
    }

    const userRef = db.collection("users").doc(uid);
    const qRef = quotaRef();
    const aRef = appRef(uid);

    const txResult = await db.runTransaction(async (tx) => {
      const [qSnap, uSnap, aSnap] = await Promise.all([
        tx.get(qRef),
        tx.get(userRef),
        tx.get(aRef),
      ]);

      if (!uSnap.exists) {
        throw new HttpsError("not-found", "User profile not found.", {
          code: "USER_NOT_FOUND",
        });
      }

      const uData = uSnap.data() || {};
      if (uData.isBanned === true) {
        throw new HttpsError("permission-denied", "Suspended accounts cannot apply.", {
          code: "ACCOUNT_SUSPENDED",
        });
      }
      if (uData.isFoundingAuthor === true) {
        return {
          success: true,
          alreadyApproved: true,
          foundingNumber: uData.foundingAuthorNumber || null,
        };
      }

      const qData = qSnap.exists ? qSnap.data() || {} : {
        maxSlots: FOUNDING_AUTHOR_MAX_SLOTS,
        approvedCount: 0,
        isOpen: true,
      };
      const maxSlots = Number(qData.maxSlots || FOUNDING_AUTHOR_MAX_SLOTS);
      const approvedCount = Math.max(0, Number(qData.approvedCount || 0));
      if (qData.isOpen === false || approvedCount >= maxSlots) {
        return {
          success: false,
          error: "SLOTS_FULL",
          maxSlots,
          approvedCount,
        };
      }

      if (aSnap.exists) {
        const prev = aSnap.data() || {};
        if (prev.status === "pending") {
          return {
            success: false,
            error: "ALREADY_PENDING",
          };
        }
        if (prev.status === "approved") {
          return {
            success: true,
            alreadyApproved: true,
            foundingNumber: prev.foundingNumber || uData.foundingAuthorNumber || null,
          };
        }
      }

      const nowTs = admin.firestore.FieldValue.serverTimestamp();
      const userName = String(
        uData.name || uData.displayName || uData.username || "Codex Author",
      ).trim();
      const userUsername = String(uData.username || "").trim();
      const userEmail = String(uData.email || request.auth?.token?.email || "").trim();
      const userPic = String(uData.profilePic || uData.profileImg || uData.avatarUrl || "").trim();

      if (!qSnap.exists) {
        tx.set(qRef, {
          maxSlots: FOUNDING_AUTHOR_MAX_SLOTS,
          approvedCount: 0,
          isOpen: true,
          updatedAt: nowTs,
        }, { merge: true });
      }

      tx.set(aRef, {
        userId: uid,
        userName,
        userUsername,
        userEmail,
        userPic,
        previousBooks,
        socialLinks,
        publishedPlatforms,
        printBookSalesUrl,
        authorNote,
        appliedFrom,
        status: "pending",
        rejectionReason: "",
        foundingNumber: null,
        createdAt: nowTs,
        updatedAt: nowTs,
      }, { merge: true });

      tx.update(userRef, {
        foundingAuthorStatus: "pending",
      });

      return {
        success: true,
        status: "pending",
        userName,
        remainingSlots: Math.max(0, maxSlots - approvedCount),
      };
    });

    if (txResult.success && txResult.status === "pending") {
      await notifyEditorialStaff(txResult.userName || "Author", uid, appliedFrom);
    }

    return txResult;
  });

  /**
   * Staff-only listing of Founding Author applications (`editorial_admin` or `super_admin`).
   */
  const adminListFoundingAuthorApplications = onCall(async (request) => {
    await requireAdminRole(request, ["editorial_admin", "super_admin"]);
    const data = request.data || {};
    const status = String(data.status || "pending").trim().toLowerCase();
    const limit = Math.min(100, Math.max(1, Number(data.limit || 60)));

    const qSnap = await quotaRef().get();
    const qData = qSnap.exists ? qSnap.data() || {} : {};
    const maxSlots = Number(qData.maxSlots || FOUNDING_AUTHOR_MAX_SLOTS);
    const approvedCount = Math.max(0, Number(qData.approvedCount || 0));

    let query = db.collection("founding_author_applications");
    if (["pending", "approved", "rejected", "revoked"].includes(status)) {
      query = query.where("status", "==", status);
    }
    const snap = await query.limit(limit).get();

    const items = snap.docs.map((doc) => {
      const d = doc.data() || {};
      return {
        uid: doc.id,
        userId: d.userId || doc.id,
        userName: d.userName || "",
        userUsername: d.userUsername || "",
        userEmail: d.userEmail || "",
        userPic: d.userPic || "",
        previousBooks: d.previousBooks || "",
        socialLinks: Array.isArray(d.socialLinks) ? d.socialLinks : [],
        publishedPlatforms: Array.isArray(d.publishedPlatforms) ? d.publishedPlatforms : [],
        printBookSalesUrl: d.printBookSalesUrl || "",
        authorNote: d.authorNote || "",
        appliedFrom: d.appliedFrom || "drawer",
        status: d.status || "pending",
        foundingNumber: d.foundingNumber || null,
        rejectionReason: d.rejectionReason || "",
        reviewedBy: d.reviewedBy || null,
        createdAtMs: d.createdAt?.toMillis ? d.createdAt.toMillis() : 0,
        reviewedAtMs: d.reviewedAt?.toMillis ? d.reviewedAt.toMillis() : null,
      };
    });

    items.sort((a, b) => {
      if (status === "approved") {
        return (a.foundingNumber || 999) - (b.foundingNumber || 999);
      }
      return (b.createdAtMs || 0) - (a.createdAtMs || 0);
    });

    return {
      quota: {
        maxSlots,
        approvedCount,
        remainingSlots: Math.max(0, maxSlots - approvedCount),
        isOpen: qData.isOpen !== false && approvedCount < maxSlots,
      },
      items,
    };
  });

  /**
   * Staff-only review action: `approve` | `reject` | `revoke`.
   * Enforces the strict 100-slot cap atomically in a Firestore Transaction.
   */
  const adminReviewFoundingAuthorApplication = onCall(async (request) => {
    const { uid: adminUid } = await requireAdminRole(request, ["editorial_admin", "super_admin"]);
    const data = request.data || {};
    const targetUid = String(data.targetUid || data.uid || "").trim();
    const action = String(data.action || "").trim().toLowerCase();
    const rejectionReason = String(data.rejectionReason || data.reason || "").trim().slice(0, 500);

    if (!targetUid || !["approve", "reject", "revoke"].includes(action)) {
      throw new HttpsError(
        "invalid-argument",
        "Valid targetUid and action (approve/reject/revoke) are required.",
      );
    }

    const qRef = quotaRef();
    const aRef = appRef(targetUid);
    const userRef = db.collection("users").doc(targetUid);
    const statsRef = db.collection("user_stats").doc(targetUid);

    const outcome = await db.runTransaction(async (tx) => {
      const [qSnap, aSnap, uSnap] = await Promise.all([
        tx.get(qRef),
        tx.get(aRef),
        tx.get(userRef),
      ]);

      if (!aSnap.exists) {
        throw new HttpsError("not-found", "Founding Author application not found.");
      }
      if (!uSnap.exists) {
        throw new HttpsError("not-found", "Applicant user profile not found.");
      }

      const qData = qSnap.exists ? qSnap.data() || {} : {
        maxSlots: FOUNDING_AUTHOR_MAX_SLOTS,
        approvedCount: 0,
        nextSlotNumber: 1,
        isOpen: true,
      };
      const maxSlots = Number(qData.maxSlots || FOUNDING_AUTHOR_MAX_SLOTS);
      const currentApproved = Math.max(0, Number(qData.approvedCount || 0));
      const aData = aSnap.data() || {};
      const uData = uSnap.data() || {};
      const nowTs = admin.firestore.FieldValue.serverTimestamp();

      if (action === "approve") {
        if (uData.isFoundingAuthor === true && aData.status === "approved") {
          return {
            success: true,
            alreadyApproved: true,
            foundingNumber: uData.foundingAuthorNumber || aData.foundingNumber || 1,
            approvedCount: currentApproved,
            userData: uData,
          };
        }
        if (currentApproved >= maxSlots) {
          throw new HttpsError(
            "failed-precondition",
            `Founding Author quota is full (${maxSlots}/${maxSlots}).`,
            { code: "SLOTS_FULL" },
          );
        }
        const assignedNumber = Math.min(
          maxSlots,
          Math.max(1, Number(qData.nextSlotNumber || (currentApproved + 1))),
        );
        const nextApproved = currentApproved + 1;
        const nextSlotNumber = assignedNumber + 1;

        tx.set(qRef, {
          maxSlots,
          approvedCount: nextApproved,
          nextSlotNumber,
          isOpen: nextApproved < maxSlots,
          updatedAt: nowTs,
        }, { merge: true });

        tx.update(aRef, {
          status: "approved",
          foundingNumber: assignedNumber,
          rejectionReason: "",
          reviewedBy: adminUid,
          reviewedAt: nowTs,
          updatedAt: nowTs,
        });

        tx.update(userRef, {
          isFoundingAuthor: true,
          foundingAuthorNumber: assignedNumber,
          foundingAuthorStatus: "approved",
          foundingAuthorApprovedAt: nowTs,
        });

        tx.set(statsRef, {
          isFoundingAuthor: true,
          foundingAuthorNumber: assignedNumber,
        }, { merge: true });

        return {
          success: true,
          action: "approve",
          foundingNumber: assignedNumber,
          approvedCount: nextApproved,
          remainingSlots: Math.max(0, maxSlots - nextApproved),
          userData: uData,
        };
      }

      if (action === "reject") {
        const wasApproved = uData.isFoundingAuthor === true || aData.status === "approved";
        const nextApproved = wasApproved ? Math.max(0, currentApproved - 1) : currentApproved;

        if (wasApproved) {
          tx.set(qRef, {
            maxSlots,
            approvedCount: nextApproved,
            isOpen: nextApproved < maxSlots,
            updatedAt: nowTs,
          }, { merge: true });
        }

        tx.update(aRef, {
          status: "rejected",
          rejectionReason,
          reviewedBy: adminUid,
          reviewedAt: nowTs,
          updatedAt: nowTs,
        });

        tx.update(userRef, {
          isFoundingAuthor: false,
          foundingAuthorNumber: null,
          foundingAuthorStatus: "rejected",
        });

        tx.set(statsRef, {
          isFoundingAuthor: false,
          foundingAuthorNumber: null,
        }, { merge: true });

        return {
          success: true,
          action: "reject",
          approvedCount: nextApproved,
          remainingSlots: Math.max(0, maxSlots - nextApproved),
          userData: uData,
        };
      }

      // action === "revoke"
      const wasApproved = uData.isFoundingAuthor === true || aData.status === "approved";
      const nextApproved = wasApproved ? Math.max(0, currentApproved - 1) : currentApproved;

      tx.set(qRef, {
        maxSlots,
        approvedCount: nextApproved,
        isOpen: nextApproved < maxSlots,
        updatedAt: nowTs,
      }, { merge: true });

      tx.update(aRef, {
        status: "revoked",
        rejectionReason,
        reviewedBy: adminUid,
        reviewedAt: nowTs,
        updatedAt: nowTs,
      });

      tx.update(userRef, {
        isFoundingAuthor: false,
        foundingAuthorNumber: null,
        foundingAuthorStatus: "revoked",
      });

      tx.set(statsRef, {
        isFoundingAuthor: false,
        foundingAuthorNumber: null,
      }, { merge: true });

      return {
        success: true,
        action: "revoke",
        approvedCount: nextApproved,
        remainingSlots: Math.max(0, maxSlots - nextApproved),
        userData: uData,
      };
    });

    await writeAdminAuditLog({
      adminUid,
      action: `founding_author_${action}`,
      targetType: "user",
      targetId: targetUid,
      details: {
        foundingNumber: outcome.foundingNumber || null,
        rejectionReason: rejectionReason || null,
        approvedCount: outcome.approvedCount,
      },
    }).catch(() => {});

    // Notify applicant in their own language
    try {
      const lang = extractUserLang(outcome.userData || {});
      if (action === "approve") {
        const title = getNotifText(lang, "fnNotifFoundingApprovedTitle") ||
          "Kurucu Yazar Rozetiniz Onaylandı!";
        const body = getNotifText(lang, "fnNotifFoundingApprovedBody", {
          number: String(outcome.foundingNumber || ""),
        }) ||
          `Tebrikler! #${outcome.foundingNumber} numaralı Onaylı Kurucu Yazar oldunuz. %0 platform komisyonu ve reklamsız deneyim aktif!`;
        await createIdempotentNotification({
          targetUserId: targetUid,
          dedupeKey: `founding_approved_${targetUid}_${outcome.foundingNumber || 1}`,
          title,
          body,
          type: "founding_author_approved",
          data: {
            type: "founding_author_approved",
            foundingNumber: String(outcome.foundingNumber || ""),
          },
        });
      } else if (action === "reject") {
        const reasonSuffix = rejectionReason
          ? (getNotifText(lang, "fnNotifWithdrawalReasonPrefix", { reason: rejectionReason }) ||
              ` Sebep: ${rejectionReason}`)
          : "";
        const title = getNotifText(lang, "fnNotifFoundingRejectedTitle") ||
          "Kurucu Yazar Başvuru Güncellemesi";
        const body = getNotifText(lang, "fnNotifFoundingRejectedBody", { reasonSuffix }) ||
          `Kurucu Yazar başvurunuz şu an onaylanamadı.${reasonSuffix}`;
        await createIdempotentNotification({
          targetUserId: targetUid,
          dedupeKey: `founding_rejected_${targetUid}_${Date.now().toString().slice(0, 8)}`,
          title,
          body,
          type: "founding_author_rejected",
          data: { type: "founding_author_rejected" },
        });
      }
    } catch (err) {
      console.warn("founding author applicant notify error:", err?.message || err);
    }

    return {
      success: true,
      action,
      foundingNumber: outcome.foundingNumber || null,
      approvedCount: outcome.approvedCount,
      remainingSlots: outcome.remainingSlots,
    };
  });

  return {
    getFoundingAuthorStatus,
    submitFoundingAuthorApplication,
    adminListFoundingAuthorApplications,
    adminReviewFoundingAuthorApplication,
  };
}

module.exports = {
  FOUNDING_AUTHOR_MAX_SLOTS,
  createFoundingAuthorModule,
};
