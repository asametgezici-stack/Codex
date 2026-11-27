import 'dart:convert';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:crypto/crypto.dart';
import 'firestore_helper.dart';
import 'user_repair_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Singleton pattern
  static final AuthService instance = AuthService._();
  AuthService._();

  // GoogleSignIn nesnesi (Android/iOS google-services tarafından otomatik yönetilir)
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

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

      debugPrint("Apple Auth Token Present: ${appleCredential.identityToken != null}");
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
        // Apple isim bilgisi sadece İLK giriş'te gelir, hemen kaydet
        final givenName = appleCredential.givenName ?? '';
        final familyName = appleCredential.familyName ?? '';
        final fullName = '$givenName $familyName'.trim();

        if (fullName.isNotEmpty) {
          debugPrint("Updating Apple user display name: $fullName");
          await user.updateDisplayName(fullName);
        }

        // Tam profili oluştur/güncelle (email, fotoğraf, isim, username, stats)
        await _ensureFullUserProfile(user, appleDisplayName: fullName.isNotEmpty ? fullName : null);
      }

      return userCredential;
    } catch (e) {
      debugPrint("Apple Giriş Hatası: $e");
      rethrow;
    }
  }

  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    try {
      UserCredential? userCredential;

      if (kIsWeb) {
        final GoogleAuthProvider googleProvider = GoogleAuthProvider();
        googleProvider.addScope('email');
        googleProvider.addScope('profile');
        userCredential = await _auth.signInWithPopup(googleProvider);
      } else {
        // 0. Cihazdaki eski/bozuk token önbelleğini temizle (Taze idToken alınmasını sağlar)
        try {
          await _googleSignIn.signOut();
        } catch (_) {}

        // 1. Google ile giriş penceresini açar (Native Android / iOS)
        final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

        if (googleUser == null) return null;

        // 2. Kimlik doğrulama tokenlarını al
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        debugPrint("Google Auth - idToken mevcut: ${googleAuth.idToken != null && googleAuth.idToken!.isNotEmpty}");
        debugPrint("Google Auth - accessToken mevcut: ${googleAuth.accessToken != null && googleAuth.accessToken!.isNotEmpty}");

        // ID Token kontrolü: Firebase Auth için idToken ZORUNLUDUR!
        // idToken null olduğunda Firebase "The identity provider configuration is not found" hatası fırlatır.
        if (googleAuth.idToken == null || googleAuth.idToken!.isEmpty) {
          throw FirebaseAuthException(
            code: 'null-id-token',
            message: 'Google kimlik doğrulama belirteci (ID Token) alınamadı. Lütfen internet bağlantınızı kontrol edip tekrar deneyin.',
          );
        }

        // 3. Firebase kimlik bilgilerini oluşturur
        final OAuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await _auth.signInWithCredential(credential);
      }

      // 5. Google kullanıcı bilgilerini Firestore'a kaydet
      final user = userCredential.user;
      if (user != null) {
        await _ensureFullUserProfile(user);
      }

      return userCredential;
    } catch (e) {
      debugPrint("Google Giriş Hatası: $e");
      rethrow;
    }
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
        if (resolvedUsername == '@') resolvedUsername = '@okur${user.uid.substring(0, 4)}';
      }

      // ─── PROFİL FOTOĞRAFI BELİRLE ───
      final existingPhoto = (existingData['profilePic'] as String?)?.trim() ?? '';
      final bool hasValidPhoto = existingPhoto.isNotEmpty &&
          !existingPhoto.contains('picsum.photos');

      String resolvedPhoto = hasValidPhoto ? existingPhoto : '';
      if (resolvedPhoto.isEmpty) {
        // Firebase Auth photoURL
        if (user.photoURL != null && user.photoURL!.isNotEmpty) {
          resolvedPhoto = user.photoURL!;
        }
        // Provider'lardan fotoğraf (Google, Apple)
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
        // ─── YENİ KULLANICI: TAM PROFİL OLUŞTUR ───
        final int nextIndex = await _getNextJoinIndex();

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
          'profilePic': resolvedPhoto.isNotEmpty ? resolvedPhoto : 'https://picsum.photos/150',
          'coverPic': 'https://picsum.photos/600/300?blur=2',
          'bio': 'Codex Okuru',
          'location': 'Dünya',
          'role': 'user',
          'authProvider': provider,
          'createdAt': FieldValue.serverTimestamp(),
          'joinedAt': FieldValue.serverTimestamp(),
          'joinIndex': nextIndex,
          'stats': {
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
          },
          'genres': ['Genel'],
          'isDeleted': false,
          'isProfileSetupDone': false,
        };

        await userRef.set(profileData, SetOptions(merge: true));
        if (resolvedEmail.isNotEmpty) {
          await userRef.collection('private').doc('account').set(
            {'email': resolvedEmail},
            SetOptions(merge: true),
          );
        }
        debugPrint("✅ Yeni kullanıcı profili oluşturuldu ($provider): ${user.uid}");
      } else {
        // ─── MEVCUT KULLANICI: EKSİK ALANLARI GÜNCELLE ───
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

        final privateFields = <String, dynamic>{};
        if (resolvedEmail.isNotEmpty) {
          privateFields['email'] = resolvedEmail;
        }
        for (final field in ['birthDate']) {
          if (existingData.containsKey(field)) {
            privateFields[field] = existingData[field];
            updates[field] = FieldValue.delete();
          }
        }
        if (existingData.containsKey('email')) {
          updates['email'] = FieldValue.delete();
        }
        if (privateFields.isNotEmpty) {
          await userRef.collection('private').doc('account').set(
            privateFields,
            SetOptions(merge: true),
          );
        }

        if (updates.isNotEmpty) {
          await userRef.set(updates, SetOptions(merge: true));
          debugPrint("✅ Kullanıcı profili güncellendi: ${updates.keys.join(', ')}");
        }
      }
    } catch (e) {
      debugPrint("⚠️ Kullanıcı profili güncellenirken hata: $e");
    }
  }

  Future<UserCredential> signInWithEmail(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    if (credential.user != null) {
      await _ensureFullUserProfile(credential.user!);
    }
    // Email ile giriş yapanların profilini de kontrol et ve onar
    UserRepairService.instance.repairCurrentUserProfile();
    return credential;
  }

  Future<UserCredential> signUpWithEmail(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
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
    final userRef = _firestore.collection('users').doc(uid);

    final int nextIndex = await _getNextJoinIndex();

    String cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.toLowerCase() == 'user') {
      String fallback = username.replaceAll('@', '').trim();
      cleanName = fallback.isNotEmpty
          ? (fallback[0].toUpperCase() + fallback.substring(1))
          : 'Okur';
    }

    // Profil fotoğrafını Firebase Auth'tan almayı dene
    final currentUser = _auth.currentUser;
    String profilePicUrl = 'https://picsum.photos/150';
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
      'coverPic': 'https://picsum.photos/600/300?blur=2',
      'location': 'Dünya',
      'role': 'user',
      'createdAt': FieldValue.serverTimestamp(),
      'joinedAt': FieldValue.serverTimestamp(),
      'joinIndex': nextIndex,
      'stats': {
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
      },
      'genres': ['Genel'],
      'isDeleted': false,
      'isProfileSetupDone': true,
    };

    try {
      await userRef.set(profileData, SetOptions(merge: true));
      await userRef.collection('private').doc('account').set({
        'email': email,
        'birthDate': birthDate,
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Warning: userRef.set failed with role in AuthService: $e, retrying without role...");
      profileData.remove('role');
      await userRef.set(profileData, SetOptions(merge: true));
    }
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
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
