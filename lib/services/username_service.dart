import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class UsernameValidationResult {
  final bool valid;
  final String slug;
  final String? reason; // 'invalid_format' | 'reserved'

  const UsernameValidationResult({
    required this.valid,
    required this.slug,
    this.reason,
  });
}

class UsernameAvailabilityResult {
  final bool available;
  final String slug;
  final String? reason; // 'invalid_format' | 'reserved' | 'taken' | 'error'
  final List<String> suggestions;

  const UsernameAvailabilityResult({
    required this.available,
    required this.slug,
    this.reason,
    this.suggestions = const [],
  });
}

class ClaimUsernameResult {
  final bool ok;
  final String slug;
  final String? username;
  final String? reason; // 'invalid_format' | 'reserved' | 'taken' | 'cooldown' | 'error'
  final int? remainingDays;

  const ClaimUsernameResult({
    required this.ok,
    required this.slug,
    this.username,
    this.reason,
    this.remainingDays,
  });
}

/// Global canonical username validator, live availability checker, and
/// race-condition-proof atomic claim service matching Firestore Rules & Cloud Functions.
class UsernameService {
  UsernameService._();
  static final UsernameService instance = UsernameService._();

  static const int minLength = 4;
  static const int maxLength = 24;
  static const int cooldownDays = 14;
  static final RegExp slugRegex = RegExp(r'^[a-z0-9][a-z0-9._]{2,22}[a-z0-9]$');

  static const Set<String> reservedSlugs = {
    'codex',
    'codex_official',
    'codexofficial',
    'codexlibrary',
    'codex_library',
    'codexstories',
    'codex_stories',
    'admin',
    'administrator',
    'moderator',
    'mod',
    'support',
    'destek',
    'help',
    'yardim',
    'system',
    'sistem',
    'official',
    'resmi',
    'staff',
    'root',
    'deleted',
    'okur',
    'new_user',
    'user',
    'api',
    'login',
    'register',
    'signup',
    'signin',
    'explore',
    'studio',
    'settings',
    'wallet',
    'messages',
    'notifications',
    'library',
    'clubs',
    'codys',
    'leaderboard',
    'quote-studio',
    'quotestudio',
    'about',
    'privacy',
    'terms',
    'rules',
    'contact',
    'store',
    'wrapped',
    'challenges',
    'discussions',
    'discussion',
    'story',
    'stories',
    'read',
    'playlist',
  };

  static String normalizeSlug(String raw) {
    return raw
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'^@+'), '')
        .replaceAll(RegExp(r'\s+'), '');
  }

  static UsernameValidationResult validateFormat(String raw) {
    final slug = normalizeSlug(raw);
    if (slug.length < minLength || slug.length > maxLength) {
      return UsernameValidationResult(
        valid: false,
        slug: slug,
        reason: 'invalid_format',
      );
    }
    if (!slugRegex.hasMatch(slug) || slug.contains('..')) {
      return UsernameValidationResult(
        valid: false,
        slug: slug,
        reason: 'invalid_format',
      );
    }
    if (reservedSlugs.contains(slug)) {
      return UsernameValidationResult(
        valid: false,
        slug: slug,
        reason: 'reserved',
      );
    }
    return UsernameValidationResult(valid: true, slug: slug);
  }

  static int computePasswordStrength(String password) {
    if (password.isEmpty) return 0;
    int score = 0;
    if (password.length >= 6) score++;
    if (password.length >= 10) score++;
    if (RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'\d').hasMatch(password) &&
        RegExp(r'[^A-Za-z0-9]').hasMatch(password)) {
      score++;
    } else if (RegExp(r'\d').hasMatch(password) && password.length >= 8) {
      score++;
    }
    return score.clamp(0, 4);
  }

  static List<String> _buildLocalSuggestions(String rawSlug) {
    String base = rawSlug
        .toLowerCase()
        .replaceAll(RegExp(r'^@+'), '')
        .replaceAll('ğ', 'g')
        .replaceAll('ü', 'u')
        .replaceAll('ş', 's')
        .replaceAll('ı', 'i')
        .replaceAll('ö', 'o')
        .replaceAll('ç', 'c')
        .replaceAll(RegExp(r'[^a-z0-9._]'), '')
        .replaceAll(RegExp(r'\.{2,}'), '.')
        .replaceAll(RegExp(r'^[._]+|[._]+$'), '');
    if (base.length < 3) base = 'reader';
    if (base.length > 15) {
      base = base.substring(0, 15).replaceAll(RegExp(r'[._]+$'), '');
    }
    final yr = DateTime.now().year.toString().substring(2);
    final rand = 10 + Random().nextInt(89);
    return ['${base}_$yr', '$base.$rand', '${base}_reads']
        .where((s) => validateFormat(s).valid)
        .toList();
  }

  Future<UsernameAvailabilityResult> checkAvailability(
    String rawUsername, {
    String? requesterUid,
  }) async {
    final check = validateFormat(rawUsername);
    if (!check.valid) {
      return UsernameAvailabilityResult(
        available: false,
        slug: check.slug,
        reason: check.reason,
        suggestions: check.reason == 'reserved'
            ? _buildLocalSuggestions(check.slug)
            : const [],
      );
    }

    final slug = check.slug;

    // Primary path: Cloud Function callable
    try {
      final callable = FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('checkUsernameAvailability');
      final res = await callable.call({'username': slug});
      final data = Map<String, dynamic>.from(res.data as Map);
      final sugs = (data['suggestions'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const <String>[];
      return UsernameAvailabilityResult(
        available: data['available'] == true,
        slug: (data['slug'] ?? slug).toString(),
        reason: data['reason']?.toString(),
        suggestions: sugs,
      );
    } catch (_) {
      // Fall back to direct O(1) usernames/{slug} lookup if function not yet deployed
    }

    try {
      final db = FirebaseFirestore.instance;
      final regSnap = await db.collection('usernames').doc(slug).get();
      if (regSnap.exists) {
        final ownerUid = (regSnap.data()?['uid'] ?? '').toString();
        if (requesterUid != null && ownerUid == requesterUid) {
          return UsernameAvailabilityResult(available: true, slug: slug);
        }
        return UsernameAvailabilityResult(
          available: false,
          slug: slug,
          reason: 'taken',
          suggestions: _buildLocalSuggestions(slug),
        );
      }

      if (requesterUid != null && requesterUid.isNotEmpty) {
        final atSnap = await db
            .collection('users')
            .where('username', isEqualTo: '@$slug')
            .limit(2)
            .get();
        final lowSnap = await db
            .collection('users')
            .where('username_lowercase', isEqualTo: slug)
            .limit(2)
            .get();
        final conflict = [...atSnap.docs, ...lowSnap.docs].any(
          (d) => d.id != requesterUid && d.data()['isDeleted'] != true,
        );
        if (conflict) {
          return UsernameAvailabilityResult(
            available: false,
            slug: slug,
            reason: 'taken',
            suggestions: _buildLocalSuggestions(slug),
          );
        }
      }

      return UsernameAvailabilityResult(available: true, slug: slug);
    } catch (e) {
      debugPrint('UsernameService.checkAvailability error: $e');
      return UsernameAvailabilityResult(
        available: false,
        slug: slug,
        reason: 'error',
      );
    }
  }

  Future<ClaimUsernameResult> claimUsername(String rawUsername) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      return ClaimUsernameResult(
        ok: false,
        slug: normalizeSlug(rawUsername),
        reason: 'error',
      );
    }

    final check = validateFormat(rawUsername);
    if (!check.valid) {
      return ClaimUsernameResult(
        ok: false,
        slug: check.slug,
        reason: check.reason,
      );
    }

    final newSlug = check.slug;
    final newHandle = '@$newSlug';

    // Primary path: Cloud Function atomic transaction
    try {
      final callable = FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('claimUsername');
      final res = await callable.call({'username': newSlug});
      final data = Map<String, dynamic>.from(res.data as Map);
      if (data['ok'] == true) {
        return ClaimUsernameResult(
          ok: true,
          slug: (data['slug'] ?? newSlug).toString(),
          username: (data['username'] ?? newHandle).toString(),
        );
      }
    } on FirebaseFunctionsException catch (e) {
      final msg = (e.message ?? '').toString();
      if (msg.contains('username-taken') || e.code == 'already-exists') {
        return ClaimUsernameResult(ok: false, slug: newSlug, reason: 'taken');
      }
      if (msg.contains('username-reserved')) {
        return ClaimUsernameResult(ok: false, slug: newSlug, reason: 'reserved');
      }
      if (msg.contains('username-cooldown')) {
        final match = RegExp(r'username-cooldown:(\d+)').firstMatch(msg);
        return ClaimUsernameResult(
          ok: false,
          slug: newSlug,
          reason: 'cooldown',
          remainingDays: match != null ? int.tryParse(match.group(1)!) : 14,
        );
      }
      if (msg.contains('username-invalid')) {
        return ClaimUsernameResult(
          ok: false,
          slug: newSlug,
          reason: 'invalid_format',
        );
      }
      // If not-found / unavailable (function not yet deployed), continue to atomic client transaction
    } catch (_) {
      // Continue to atomic client transaction
    }

    // Fallback: Atomic Firestore Transaction (enforced by firestore.rules usernames/{slug})
    try {
      final db = FirebaseFirestore.instance;
      final userRef = db.collection('users').doc(uid);
      final newRegRef = db.collection('usernames').doc(newSlug);

      return await db.runTransaction<ClaimUsernameResult>((tx) async {
        final userSnap = await tx.get(userRef);
        final newRegSnap = await tx.get(newRegRef);

        final userData = userSnap.data() ?? <String, dynamic>{};
        final currentSlug = normalizeSlug(
          (userData['username_lowercase'] ?? userData['username'] ?? '')
              .toString(),
        );

        if (newRegSnap.exists &&
            (newRegSnap.data()?['uid'] ?? '').toString() != uid) {
          return ClaimUsernameResult(ok: false, slug: newSlug, reason: 'taken');
        }

        final isInitial = userData['isProfileSetupDone'] != true ||
            currentSlug.isEmpty ||
            currentSlug == 'okur' ||
            currentSlug == 'new_user';
        final isAdmin =
            userData['isAdmin'] == true || userData['role'] == 'admin';

        if (!isAdmin && !isInitial && userData['usernameLastChangedAt'] != null) {
          DateTime? lastChanged;
          final rawTs = userData['usernameLastChangedAt'];
          if (rawTs is Timestamp) {
            lastChanged = rawTs.toDate();
          } else if (rawTs is String) {
            lastChanged = DateTime.tryParse(rawTs);
          }
          if (lastChanged != null) {
            final elapsed = DateTime.now().difference(lastChanged);
            if (elapsed.inDays < cooldownDays) {
              return ClaimUsernameResult(
                ok: false,
                slug: newSlug,
                reason: 'cooldown',
                remainingDays: cooldownDays - elapsed.inDays,
              );
            }
          }
        }

        DocumentReference<Map<String, dynamic>>? oldRegRef;
        DocumentSnapshot<Map<String, dynamic>>? oldRegSnap;
        if (currentSlug.isNotEmpty && currentSlug != newSlug) {
          oldRegRef = db.collection('usernames').doc(currentSlug);
          oldRegSnap = await tx.get(oldRegRef);
        }

        final nowTs = FieldValue.serverTimestamp();
        if (!newRegSnap.exists) {
          tx.set(newRegRef, {
            'uid': uid,
            'username': newHandle,
            'updatedAt': nowTs,
          });
        }

        if (oldRegRef != null &&
            oldRegSnap != null &&
            oldRegSnap.exists &&
            (oldRegSnap.data()?['uid'] ?? '').toString() == uid) {
          tx.delete(oldRegRef);
        }

        final updates = <String, dynamic>{
          'username': newHandle,
          'username_lowercase': newSlug,
          'updatedAt': nowTs,
        };
        if (!isInitial && currentSlug.isNotEmpty && currentSlug != newSlug) {
          updates['usernameLastChangedAt'] = nowTs;
        }

        if (userSnap.exists) {
          tx.update(userRef, updates);
        } else {
          tx.set(userRef, updates, SetOptions(merge: true));
        }

        tx.set(
          db.collection('user_stats').doc(uid),
          {
            'username': newSlug,
            'username_lowercase': newSlug,
            'updatedAt': nowTs,
          },
          SetOptions(merge: true),
        );

        return ClaimUsernameResult(
          ok: true,
          slug: newSlug,
          username: newHandle,
        );
      });
    } catch (e) {
      debugPrint('UsernameService.claimUsername error: $e');
      return ClaimUsernameResult(ok: false, slug: newSlug, reason: 'error');
    }
  }
}
