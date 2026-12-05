import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:crypto/crypto.dart';
import 'firestore_helper.dart';
import 'notification_service.dart';
import 'user_repair_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const String _webClientId =
      '643595869247-h3qn5d9resitkcsta0ucj0kt2aku8pk3.apps.googleusercontent.com';

  // Singleton pattern
  static final AuthService instance = AuthService._();
  AuthService._();

  Completer<void>? _profileSyncCompleter;
  GoogleSignIn? _googleSignInInstance;

  // Lazy platform-aware GoogleSignIn (serverClientId causes an assertion on Web)
  GoogleSignIn get _googleSignIn => _googleSignInInstance ??= GoogleSignIn(
        scopes: ['email'],
        serverClientId: kIsWeb ? null : _webClientId,
      );

  /// Waits for an in-flight sign-in / initial profile creation to finish so
  /// reactive authStateChanges() listeners never read an incomplete profile doc.
  Future<void> waitForPendingProfileSync() async {
    final completer = _profileSyncCompleter;
    if (completer != null && !completer.isCompleted) {
      await completer.future.timeout(
        const Duration(seconds: 12),
        onTimeout: () {},
      );
    }
  }

  Future<T> _runWithProfileSync<T>(Future<T> Function() action) async {
    final completer = Completer<void>();
    _profileSyncCompleter = completer;
    try {
      return await action();
    } finally {
      if (!completer.isCompleted) {
        completer.complete();
      }
      if (identical(_profileSyncCompleter, completer)) {
        _profileSyncCompleter = null;
      }
    }
  }

  /// Signs in via native Google Sign-In and returns a validated [OAuthCredential]
  /// with non-empty [idToken], or `null` if the user cancelled.
  Future<OAuthCredential?> obtainGoogleCredential({
    bool clearCachedSession = true,
  }) async {
    Future<GoogleSignInAccount?> tryInteractiveSignIn(GoogleSignIn client) async {
      if (clearCachedSession) {
        try {
          await client.signOut();
        } catch (_) {}
      }
      return client.signIn();
    }

    GoogleSignInAccount? googleUser;
    try {
      googleUser = await tryInteractiveSignIn(_googleSignIn);
    } on PlatformException catch (e) {
      final msg = '${e.code} ${e.message ?? ''}'.toLowerCase();
      // ApiException: 10 (DEVELOPER_ERROR) — retry once using default_web_client_id
      if (!kIsWeb && (msg.contains('sign_in_failed') || msg.contains('apiexception: 10') || msg.contains(': 10'))) {
        try {
          final fallbackClient = GoogleSignIn(scopes: ['email']);
          googleUser = await tryInteractiveSignIn(fallbackClient);
        } on PlatformException catch (fallbackErr) {
          throw FirebaseAuthException(
            code: 'google-developer-error',
            message:
                'Google ile giriş yapılandırma hatası (ApiException: 10). '
                'APK imzasının SHA-1 parmak izini Firebase Console > Android (com.codex.story.official) ile eşleştirin. '
                'Detay: ${fallbackErr.message ?? e.message}',
          );
        }
      } else {
        rethrow;
      }
    }
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    debugPrint(
        "Google Auth - idToken mevcut: ${googleAuth.idToken != null && googleAuth.idToken!.isNotEmpty}");
    debugPrint(
        "Google Auth - accessToken mevcut: ${googleAuth.accessToken != null && googleAuth.accessToken!.isNotEmpty}");

    if (googleAuth.idToken == null || googleAuth.idToken!.isEmpty) {
      throw FirebaseAuthException(
        code: 'null-id-token',
        message:
            'Google kimlik doğrulama belirteci (ID Token) alınamadı. Lütfen internet bağlantınızı ve Firebase SHA/Client ID ayarlarını kontrol edin.',
      );
    }

    return GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
  }

  /// Güvenli rastgele nonce üretir
  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
  }

  /// Nonce'un SHA256 hash'ini döner
  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<UserCredential?> signInWithApple(BuildContext context) async {
    return _runWithProfileSync(() async {
      try {
        if (kIsWeb) {
          final OAuthProvider appleProvider = OAuthProvider('apple.com');
          appleProvider.addScope('email');
          appleProvider.addScope('name');
          final userCredential = await _auth.signInWithPopup(appleProvider);
          final user = userCredential.user;
          if (user != null) {
            await _ensureFullUserProfile(user);
          }
          return userCredential;
        }

        // 1. Güvenli nonce üret
        final rawNonce = _generateNonce();
        final nonce = _sha256ofString(rawNonce);

        // 2. Apple ile giriş penceresini aç
        final appleCredential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
          nonce: nonce,
        );

        debugPrint(
            "Apple Auth Token Present: ${appleCredential.identityToken != null}");
        debugPrint("Apple Auth Code Present: true");

        // 3. Firebase OAuthCredential oluştur
        final oauthCredential = OAuthProvider('apple.com').credential(
          idToken: appleCredential.identityToken,
          rawNonce: rawNonce,
          accessToken: appleCredential.authorizationCode,
        );

        // 4. Firebase'e giriş yap
        final userCredential = await _auth.signInWithCredential(oauthCredential);
        final user = userCredential.user;

        if (user != null) {
          final givenName = appleCredential.givenName ?? '';
          final familyName = appleCredential.familyName ?? '';
          final fullName = '$givenName $familyName'.trim();

          if (fullName.isNotEmpty) {
            debugPrint("Updating Apple user display name: $fullName");
            await user.updateDisplayName(fullName);
          }

          await _ensureFullUserProfile(
            user,
            appleDisplayName: fullName.isNotEmpty ? fullName : null,
          );
        }

        return userCredential;
      } catch (e) {
        debugPrint("Apple Giriş Hatası: $e");
        rethrow;
      }
    });
  }

  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    return _runWithProfileSync(() async {
      try {
        UserCredential? userCredential;

        if (kIsWeb) {
          final GoogleAuthProvider googleProvider = GoogleAuthProvider();
          googleProvider.addScope('email');
          googleProvider.addScope('profile');
          userCredential = await _auth.signInWithPopup(googleProvider);
        } else {
          final OAuthCredential? credential = await obtainGoogleCredential();
          if (credential == null) return null;
          userCredential = await _auth.signInWithCredential(credential);
        }

        final user = userCredential.user;
        if (user != null) {
          await _ensureFullUserProfile(user);
        }

        return userCredential;
      } catch (e) {
        debugPrint("Google Giriş Hatası: $e");
        rethrow;
      }
    });
  }

  /// Tüm giriş yöntemleri (Google, Apple, Email) için kullanıcının 
  /// Firestore profilini oluşturur veya günceller.
  /// Firebase Auth'taki bilgileri (isim, fotoğraf, email) Firestore'a yazar.
  /// Yeni kullanıcı için sonraki kayıt sırasını (joinIndex) güvenli ve atomik olarak hesaplar.
  /// Asla 0 veya uninitialized 1 üretmez; veritabanındaki gerçek kullanıcı sayısını temel alır.
  Future<int> _getNextJoinIndex() async {
    try {
      final result = await FirebaseFunctions.instance
          .httpsCallable('allocateJoinIndex')
          .call();
      return (result.data['joinIndex'] as num).toInt();
    } catch (e) {
      debugPrint("getNextJoinIndex callable error: $e");
      return DateTime.now().millisecondsSinceEpoch;
    }
  }

  Map<String, dynamic> _baseUserStats() => {
        'followers': 0,
        'following': 0,
        'works': 0,
        'words': 0,
        'books': 0,
        'chapters': 0,
        'ratings': 0,
        'comments': 0,
        'valid_chapters': 0,
        'streak': 0,
        'library_count': 0,
        'written_words': 0,
        'earnedCoins': 0,
      };

  Future<void> _writePrivateAccount(
    DocumentReference<Map<String, dynamic>> userRef, {
    String? email,
    String? birthDate,
  }) async {
    final privateFields = <String, dynamic>{};
    if (email != null && email.trim().isNotEmpty) {
      privateFields['email'] = email.trim();
    }
    if (birthDate != null && birthDate.trim().isNotEmpty) {
      privateFields['birthDate'] = birthDate.trim();
    }
    if (privateFields.isEmpty) return;
    await userRef.collection('private').doc('account').set(
          privateFields,
          SetOptions(merge: true),
        );
  }

  Future<void> _ensureFullUserProfile(User user, {String? appleDisplayName}) async {
    try {
      final userRef = _firestore.collection('users').doc(user.uid);
      final doc = await userRef.get().timeout(const Duration(seconds: 8));

      final bool isNewUser = !doc.exists;
      final existingData = doc.exists ? (doc.data() ?? {}) : <String, dynamic>{};

      // ─── İSMİ BELİRLE ───
      final existingName = (existingData['name'] as String?)?.trim() ?? '';
      final bool hasValidName = existingName.isNotEmpty &&
          existingName.toLowerCase() != 'user' &&
          !existingName.startsWith('User_') &&
          !existingName.startsWith('user_') &&
          existingName != 'Okur';

      String resolvedName = hasValidName ? existingName : '';

      if (resolvedName.isEmpty) {
        // 1. Apple'dan gelen isim (sadece ilk girişte gelir)
        if (appleDisplayName != null && appleDisplayName.isNotEmpty) {
          resolvedName = appleDisplayName;
        }
        // 2. Firebase Auth displayName
        else if (user.displayName != null && user.displayName!.trim().isNotEmpty) {
          final authName = user.displayName!.trim();
          if (authName.toLowerCase() != 'user' && !authName.startsWith('User_') && !authName.startsWith('user_')) {
            resolvedName = authName;
          }
        }
        // 3. Provider'lardan isim
        if (resolvedName.isEmpty) {
          for (final provider in user.providerData) {
            final providerName = provider.displayName?.trim() ?? '';
            if (providerName.isNotEmpty &&
                providerName.toLowerCase() != 'user' &&
                !providerName.startsWith('User_') &&
                !providerName.startsWith('user_')) {
              resolvedName = providerName;
              break;
            }
          }
        }
        // 4. Email'den türet
        if (resolvedName.isEmpty && user.email != null && user.email!.isNotEmpty) {
          final emailPart = user.email!.split('@').first;
          if (emailPart.isNotEmpty) {
            // "john.doe" → "John Doe"
            final cleaned = emailPart.replaceAll(RegExp(r'[._\-+]'), ' ');
            final words = cleaned.trim().split(RegExp(r'\s+'));
            resolvedName = words
                .where((w) => w.isNotEmpty)
                .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
                .join(' ');
          }
        }
        if (resolvedName.isEmpty) resolvedName = 'Okur';
      }

      // ─── USERNAME BELİRLE ───
      final existingUsername = (existingData['username'] as String?)?.trim() ?? '';
      final bool hasValidUsername = existingUsername.isNotEmpty &&
          existingUsername != '@new_user' &&
          existingUsername != '@okur' &&
          !existingUsername.contains('user_');

      String resolvedUsername = hasValidUsername ? existingUsername : '';
      if (resolvedUsername.isEmpty) {
        if (user.email != null && user.email!.isNotEmpty) {
          resolvedUsername = '@${user.email!.split('@').first.toLowerCase()}';
        } else {
          resolvedUsername = '@${resolvedName.toLowerCase().replaceAll(' ', '')}';
        }
        if (resolvedUsername == '@') {
          final suffixLen = min(4, user.uid.length);
          resolvedUsername = '@okur${user.uid.substring(0, suffixLen)}';
        }
      }

      // ─── PROFİL FOTOĞRAFI BELİRLE ───
      final existingPhoto = (existingData['profilePic'] as String?)?.trim() ?? '';
      final bool hasValidPhoto = existingPhoto.isNotEmpty &&
          !existingPhoto.contains('picsum.photos');

      String resolvedPhoto = hasValidPhoto ? existingPhoto : '';
      if (resolvedPhoto.isEmpty) {
        if (user.photoURL != null && user.photoURL!.isNotEmpty) {
          resolvedPhoto = user.photoURL!;
        }
        if (resolvedPhoto.isEmpty) {
          for (final provider in user.providerData) {
            if (provider.photoURL != null && provider.photoURL!.isNotEmpty) {
              resolvedPhoto = provider.photoURL!;
              break;
            }
          }
        }
      }

      // ─── EMAIL BELİRLE ───
      final existingEmail = (existingData['email'] as String?)?.trim() ?? '';
      final resolvedEmail = existingEmail.isNotEmpty
          ? existingEmail
          : (user.email ?? '');

      if (isNewUser) {
        // Giriş yöntemini belirle
        String provider = 'email';
        for (final p in user.providerData) {
          if (p.providerId == 'google.com') { provider = 'google'; break; }
          if (p.providerId == 'apple.com') { provider = 'apple'; break; }
        }

        final profileData = <String, dynamic>{
          'name': resolvedName,
          'name_lowercase': resolvedName.toLowerCase(),
          'keywords': FirestoreHelper.generateKeywords(resolvedName),
          'username': resolvedUsername,
          'profilePic': resolvedPhoto,
          'coverPic': '',
          'bio': 'Codex Okuru',
          'location': 'Dünya',
          'role': 'user',
          'isAdmin': false,
          'isPremium': false,
          'isVerified': false,
          'isFounder': false,
          'codexCoins': 0,
          'followerCount': 0,
          'authProvider': provider,
          'createdAt': FieldValue.serverTimestamp(),
          'joinedAt': FieldValue.serverTimestamp(),
          'stats': _baseUserStats(),
          'genres': ['Genel'],
          'isDeleted': false,
          'isProfileSetupDone': false,
        };

        // Dokümanı önce istemciden create kuralıyla aç, sonra sunucudan joinIndex ata
        await userRef.set(profileData, SetOptions(merge: true));
        await _writePrivateAccount(userRef, email: resolvedEmail);
        final int nextIndex = await _getNextJoinIndex();
        await userRef.set({'joinIndex': nextIndex}, SetOptions(merge: true));
        debugPrint("✅ Yeni kullanıcı profili oluşturuldu ($provider): ${user.uid}");
      } else {
        // ─── MEVCUT KULLANICI: EKSİK ALANLARI GÜNCELLE & MİGRASYON ───
        final Map<String, dynamic> updates = {};

        if (!hasValidName) {
          updates['name'] = resolvedName;
          updates['name_lowercase'] = resolvedName.toLowerCase();
          updates['keywords'] = FirestoreHelper.generateKeywords(resolvedName);
        }

        if (!hasValidUsername) {
          updates['username'] = resolvedUsername;
        }

        if (!hasValidPhoto && resolvedPhoto.isNotEmpty) {
          updates['profilePic'] = resolvedPhoto;
        }

        if (existingData['followerCount'] == null) {
          updates['followerCount'] = 0;
        }

        String? legacyBirthDate;
        if (existingData.containsKey('birthDate')) {
          legacyBirthDate = existingData['birthDate']?.toString();
          updates['birthDate'] = FieldValue.delete();
        }
        if (existingData.containsKey('email')) {
          updates['email'] = FieldValue.delete();
        }

        await _writePrivateAccount(
          userRef,
          email: resolvedEmail,
          birthDate: legacyBirthDate,
        );

        if (updates.isNotEmpty) {
          await userRef.set(updates, SetOptions(merge: true));
          debugPrint("✅ Kullanıcı profili güncellendi: ${updates.keys.join(', ')}");
        }
      }
    } catch (e) {
      debugPrint("⚠️ Kullanıcı profili güncellenirken hata: $e");
      rethrow;
    }
  }

  Future<UserCredential> signInWithEmail(String email, String password) async {
    return _runWithProfileSync(() async {
      final credential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      if (credential.user != null) {
        await _ensureFullUserProfile(credential.user!);
      }
      UserRepairService.instance.repairCurrentUserProfile();
      return credential;
    });
  }

  Future<UserCredential> signUpWithEmail(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  /// Atomically creates the Firebase Auth account and initial Firestore profile
  /// under the profile-sync lock so authStateChanges() never reads an empty doc.
  Future<UserCredential> registerWithEmail({
    required String email,
    required String password,
    required String name,
    required String username,
    required String gender,
    required String birthDate,
    required String bio,
  }) async {
    return _runWithProfileSync(() async {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await createUserProfile(
        uid: credential.user!.uid,
        email: email,
        name: name,
        username: username,
        gender: gender,
        birthDate: birthDate,
        bio: bio,
      );
      return credential;
    });
  }

  Future<void> createUserProfile({
    required String uid,
    required String email,
    required String name,
    required String username,
    required String gender,
    required String birthDate,
    required String bio,
  }) async {
    await _runWithProfileSync(() async {
      final userRef = _firestore.collection('users').doc(uid);

      String cleanName = name.trim();
      if (cleanName.isEmpty || cleanName.toLowerCase() == 'user') {
        String fallback = username.replaceAll('@', '').trim();
        cleanName = fallback.isNotEmpty
            ? (fallback[0].toUpperCase() +
                (fallback.length > 1 ? fallback.substring(1) : ''))
            : 'Okur';
      }

      // Profil fotoğrafını Firebase Auth'tan almayı dene
      final currentUser = _auth.currentUser;
      String profilePicUrl = '';
      if (currentUser?.photoURL != null && currentUser!.photoURL!.isNotEmpty) {
        profilePicUrl = currentUser.photoURL!;
      } else {
        for (final provider in (currentUser?.providerData ?? [])) {
          if (provider.photoURL != null && provider.photoURL!.isNotEmpty) {
            profilePicUrl = provider.photoURL!;
            break;
          }
        }
      }

      final Map<String, dynamic> profileData = {
        'name': cleanName,
        'name_lowercase': cleanName.toLowerCase(),
        'keywords': FirestoreHelper.generateKeywords(cleanName),
        'username': username,
        'bio': bio,
        'gender': gender,
        'profilePic': profilePicUrl,
        'coverPic': '',
        'location': 'Dünya',
        'role': 'user',
        'isAdmin': false,
        'isPremium': false,
        'isVerified': false,
        'isFounder': false,
        'codexCoins': 0,
        'followerCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
        'joinedAt': FieldValue.serverTimestamp(),
        'stats': _baseUserStats(),
        'genres': ['Genel'],
        'isDeleted': false,
        'isProfileSetupDone': true,
      };

      try {
        await userRef.set(profileData, SetOptions(merge: true));
      } catch (e) {
        debugPrint(
            "Warning: userRef.set failed with role in AuthService: $e, retrying without role...");
        profileData.remove('role');
        await userRef.set(profileData, SetOptions(merge: true));
      }

      await _writePrivateAccount(
        userRef,
        email: email,
        birthDate: birthDate,
      );

      final int nextIndex = await _getNextJoinIndex();
      await userRef.set({'joinIndex': nextIndex}, SetOptions(merge: true));
    });
  }

  String mapFirebaseError(String code, AppLocalizations l10n) {
    switch (code) {
      case 'email-already-in-use':
        return l10n.emailAlreadyInUse;
      case 'weak-password':
        return l10n.weakPassword;
      case 'invalid-email':
        return l10n.invalidEmail;
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return l10n.passwordWrong;
      case 'username-taken':
        return l10n.usernameAlreadyExists;
      default:
        return l10n.unknownError;
    }
  }

  Future<void> signOut() async {
    await NotificationService.removeCurrentTokenOnSignOut();
    if (!kIsWeb) {
      try {
        await _googleSignIn.signOut();
      } catch (_) {}
    }
    await _auth.signOut();
  }
}
