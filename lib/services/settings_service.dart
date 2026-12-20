import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:flutter/painting.dart' show PaintingBinding;
// ignore: depend_on_referenced_packages
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'auth_service.dart';
import 'discussion_service.dart';
import 'hive_cache_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_io/io.dart';

class SettingsService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> logout() async {
    await AuthService.instance.signOut();
  }

  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    return sha256.convert(bytes).toString();
  }

  Future<String?> _reauthenticate(User user, String password) async {
    final providers = user.providerData.map((p) => p.providerId).toSet();

    if (password.trim().isNotEmpty ||
        (providers.contains('password') &&
            !providers.contains('apple.com') &&
            !providers.contains('google.com'))) {
      if (user.email == null) {
        throw FirebaseAuthException(
          code: 'missing-email',
          message: 'User email not found.',
        );
      }
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
      return null;
    }

    if (providers.contains('apple.com')) {
      if (kIsWeb) {
        await user.reauthenticateWithPopup(OAuthProvider('apple.com'));
        return null;
      }
      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );
      final oauthCredential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
        accessToken: appleCredential.authorizationCode,
      );
      await user.reauthenticateWithCredential(oauthCredential);
      return appleCredential.authorizationCode;
    }

    if (providers.contains('google.com')) {
      await AuthService.instance.reauthenticateWithGoogle(user);
    }
    return null;
  }

  Future<void> deleteAccount([String password = '']) async {
    final User? user = _auth.currentUser;
    if (user == null) return;

    final appleAuthCode = await _reauthenticate(user, password);

    // 0. Revoke Sign in with Apple OAuth token (Apple Guideline 5.1.1(v))
    if (appleAuthCode != null && appleAuthCode.trim().isNotEmpty) {
      try {
        await FirebaseFunctions.instanceFor(region: 'us-central1')
            .httpsCallable('revokeAppleSignInToken')
            .call({'authorizationCode': appleAuthCode.trim()});
      } catch (e) {
        debugPrint('Apple token revocation non-fatal: $e');
      }
    }

    final uid = user.uid;
    final userRef = _db.collection('users').doc(uid);

    // 1. Capture username slug so we release it cleanly from usernames/
    String oldSlug = '';
    try {
      final snap = await userRef.get();
      final rawUsername = (snap.data()?['username'] ?? '').toString().trim();
      oldSlug = rawUsername
          .replaceAll(RegExp(r'^@+'), '')
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9._-]'), '');
    } catch (e) {
      debugPrint('Username pre-read skipped: $e');
    }

    // 2. Delete private/account subdoc (PII)
    try {
      await userRef.collection('private').doc('account').delete();
    } catch (e) {
      debugPrint('Private account delete skipped: $e');
    }

    // 3. Soft-delete & wipe all PII fields (including profilePic & coverPic!)
    try {
      await userRef.update({
        'isDeleted': true,
        'deletedAt': FieldValue.serverTimestamp(),
        'scheduledPermanentDelete':
            DateTime.now().add(const Duration(days: 30)).toIso8601String(),
        'name': 'Deleted User',
        'name_lowercase': 'deleted user',
        'username': '@deleted',
        'username_lowercase': '',
        'profilePic': FieldValue.delete(),
        'coverPic': FieldValue.delete(),
        'photoUrl': FieldValue.delete(),
        'bio': FieldValue.delete(),
        'location': FieldValue.delete(),
        'fcmToken': FieldValue.delete(),
        'email': FieldValue.delete(),
        'birthDate': FieldValue.delete(),
      });
    } catch (_) {
      try {
        await userRef.delete();
      } catch (e) {
        debugPrint('User doc delete non-fatal: $e');
      }
    }

    // 4. Release username reservation & remove public user_stats entry
    if (oldSlug.isNotEmpty && oldSlug != 'deleted') {
      try {
        await _db.collection('usernames').doc(oldSlug).delete();
      } catch (e) {
        debugPrint('Username doc delete non-fatal: $e');
      }
    }
    try {
      await _db.collection('user_stats').doc(uid).delete();
    } catch (e) {
      debugPrint('User stats doc delete non-fatal: $e');
    }

    // 5. Permanently delete Firebase Auth user (Apple Guideline 5.1.1(v))
    await user.delete();

    try {
      await AuthService.instance.signOut();
    } catch (_) {}
  }

  /// Export user's account & preference data as formatted JSON (KVKK/GDPR).
  /// Strictly reads only 2 docs (`users/{uid}` + `private/account`) — billing safe.
  Future<String> exportAccountDataJson() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('Not signed in');
    }
    final results = await Future.wait([
      _db.collection('users').doc(user.uid).get(),
      _db
          .collection('users')
          .doc(user.uid)
          .collection('private')
          .doc('account')
          .get()
          .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
          .catchError((_) => null),
    ]);

    dynamic sanitize(dynamic value) {
      if (value is Timestamp) return value.toDate().toIso8601String();
      if (value is Map) {
        return value.map((k, v) => MapEntry(k.toString(), sanitize(v)));
      }
      if (value is List) return value.map(sanitize).toList();
      return value;
    }

    final payload = <String, dynamic>{
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'platform': 'Codex',
      'auth': {
        'uid': user.uid,
        'email': user.email,
        'emailVerified': user.emailVerified,
        'displayName': user.displayName,
        'providers': user.providerData.map((p) => p.providerId).toList(),
      },
      'profile': sanitize(results[0]?.data() ?? <String, dynamic>{}),
      'privateAccount': sanitize(results[1]?.data() ?? <String, dynamic>{}),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Estimates local cache size (image cache dir + Hive screen cache + decoded image RAM).
  Future<int> estimateCacheSizeBytes() async {
    int total = 0;
    try {
      total += PaintingBinding.instance.imageCache.currentSizeBytes;
    } catch (_) {}
    try {
      total += HiveCacheService.getEstimatedCacheBytes();
    } catch (_) {}
    if (!kIsWeb) {
      try {
        final tempDir = await getTemporaryDirectory();
        if (await tempDir.exists()) {
          await for (final entity in tempDir.list(recursive: true, followLinks: false)) {
            if (entity is File) {
              try {
                total += await entity.length();
              } catch (_) {}
            }
          }
        }
      } catch (_) {}
    }
    return total;
  }

  /// Clears decoded image memory cache, disk cached images, Hive screen cache, and in-memory caches.
  Future<void> clearAppCache() async {
    try {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
    } catch (_) {}
    try {
      await DefaultCacheManager().emptyCache();
    } catch (e) {
      debugPrint('DefaultCacheManager clear skipped: $e');
    }
    try {
      await HiveCacheService.clearNonDraftCache();
    } catch (e) {
      debugPrint('HiveCacheService clear skipped: $e');
    }
    try {
      DiscussionService.clearCache();
    } catch (_) {}
  }

  Future<void> requestVerification(String userId) async {
    await _db.collection('users').doc(userId).update({'verificationRequested': true});
  }

  Future<void> requestSubscription(String userId) async {
    await _db.collection('users').doc(userId).update({'subscriptionRequested': true});
  }
}
