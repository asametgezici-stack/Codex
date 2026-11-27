import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class SettingsService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> logout() async {
    await _auth.signOut();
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

  Future<void> _reauthenticate(User user, String password) async {
    final providers = user.providerData.map((p) => p.providerId).toSet();

    if (password.trim().isNotEmpty ||
        (providers.contains('password') &&
            !providers.contains('apple.com') &&
            !providers.contains('google.com'))) {
      if (user.email == null) {
        throw FirebaseAuthException(
          code: 'missing-email',
          message: 'Kullanıcı e-postası bulunamadı.',
        );
      }
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
      return;
    }

    if (providers.contains('apple.com')) {
      if (kIsWeb) {
        await user.reauthenticateWithPopup(OAuthProvider('apple.com'));
        return;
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
      return;
    }

    if (providers.contains('google.com')) {
      if (kIsWeb) {
        await user.reauthenticateWithPopup(GoogleAuthProvider());
        return;
      }
      final googleUser = await GoogleSignIn(scopes: ['email']).signIn();
      if (googleUser == null) {
        throw FirebaseAuthException(
          code: 'cancelled-by-user',
          message: 'Doğrulama iptal edildi.',
        );
      }
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await user.reauthenticateWithCredential(credential);
    }
  }

  Future<void> deleteAccount([String password = '']) async {
    final User? user = _auth.currentUser;
    if (user == null) return;

    await _reauthenticate(user, password);

    final uid = user.uid;
    final userRef = _db.collection('users').doc(uid);

    // Özel hesap bilgilerini kaldır
    try {
      await userRef.collection('private').doc('account').delete();
    } catch (e) {
      debugPrint('Private account delete skipped: $e');
    }

    // Firestore belgesini kurallara uygun şekilde anonimleştir / silindi işaretle
    try {
      await userRef.update({
        'isDeleted': true,
        'deletedAt': FieldValue.serverTimestamp(),
        'scheduledPermanentDelete':
            DateTime.now().add(const Duration(days: 30)).toIso8601String(),
        'name': 'Silinmiş Kullanıcı',
        'username': '@deleted',
        'photoUrl': FieldValue.delete(),
        'bio': FieldValue.delete(),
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

    // Firebase Authentication kaydını kalıcı olarak sil (Apple Guideline 5.1.1(v))
    await user.delete();

    try {
      await GoogleSignIn().signOut();
    } catch (_) {}
    try {
      await _auth.signOut();
    } catch (_) {}
  }

  Future<void> requestVerification(String userId) async {
    await _db.collection('users').doc(userId).update({'verificationRequested': true});
  }

  Future<void> requestSubscription(String userId) async {
    await _db.collection('users').doc(userId).update({'subscriptionRequested': true});
  }
}
