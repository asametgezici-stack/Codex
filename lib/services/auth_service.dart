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
import 'age_eligibility_service.dart';
import 'firestore_helper.dart';
import 'notification_service.dart';
import 'username_service.dart';
import 'user_repair_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Active Web SDK Client ID configured in Firebase Authentication + auto-generated Firebase fallbacks.
  static const String _primaryWebClientId =
      '643595869247-i9v45e19s08gi1qc53otdt1d9biv20v2.apps.googleusercontent.com';
  static const String _secondaryWebClientId =
      '643595869247-e8abfonn6o4ulfpt43l2ivj0org7t9kc.apps.googleusercontent.com';
  static const List<String?> _androidWebClientCandidates = [
    _primaryWebClientId,
    _secondaryWebClientId,
  ];

  static GoogleAuthProvider _buildGoogleAuthProvider() {
    final provider = GoogleAuthProvider();
    provider.addScope('email');
    provider.addScope('profile');
    return provider;
  }

  static bool _isUserCancellationCode(String code) {
    return code == 'web-context-canceled' ||
        code == 'canceled' ||
        code == 'user-canceled' ||
        code == 'cancelled-by-user' ||
        code == 'popup-closed-by-user';
  }

  static bool _isGoogleConfigError(String code) {
    return code == 'operation-not-allowed' ||
        code == 'invalid-credential' ||
        code == 'invalid-oauth-client-id' ||
        code == 'invalid-cert-hash' ||
        code == 'google-developer-error' ||
        code == 'null-id-token';
  }

  static void _logJwtAudience(String? idToken) {
    if (idToken == null || idToken.isEmpty) return;
    try {
      final parts = idToken.split('.');
      if (parts.length < 2) return;
      final normalized = base64Url.normalize(parts[1]);
      final claims = jsonDecode(utf8.decode(base64Url.decode(normalized)));
      if (claims is Map) {
        debugPrint(
            'Google idToken claims -> aud=${claims['aud']}, azp=${claims['azp']}, iss=${claims['iss']}');
      }
    } catch (_) {}
  }

  // Singleton pattern
  static final AuthService instance = AuthService._();
  AuthService._();

  Completer<void>? _profileSyncCompleter;
  GoogleSignIn? _googleSignInInstance;

  // Lazy platform-aware GoogleSignIn (serverClientId causes an assertion on Web)
  GoogleSignIn get _googleSignIn => _googleSignInInstance ??= GoogleSignIn(
        scopes: ['email'],
        serverClientId: kIsWeb ? null : _primaryWebClientId,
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
    String? overrideServerClientId,
    bool useDefaultClient = false,
  }) async {
    Future<GoogleSignInAccount?> tryInteractiveSignIn(GoogleSignIn client) async {
      if (clearCachedSession) {
        try {
          await client.signOut();
        } catch (_) {}
      }
      return client.signIn();
    }

    if (kIsWeb) {
      final googleUser = await tryInteractiveSignIn(_googleSignIn);
      if (googleUser == null) return null;
      final googleAuth = await googleUser.authentication;
      if (googleAuth.idToken == null || googleAuth.idToken!.isEmpty) {
        throw FirebaseAuthException(
          code: 'null-id-token',
          message: 'Failed to obtain Google ID Token.',
        );
      }
      return GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
    }

    if (useDefaultClient || overrideServerClientId != null) {
      final client = GoogleSignIn(
        scopes: ['email'],
        serverClientId: useDefaultClient ? null : overrideServerClientId,
      );
      final googleUser = await tryInteractiveSignIn(client);
      if (googleUser == null) return null;
      final googleAuth = await googleUser.authentication;
      if (googleAuth.idToken == null || googleAuth.idToken!.isEmpty) {
        throw FirebaseAuthException(
          code: 'null-id-token',
          message: 'Failed to obtain Google ID Token.',
        );
      }
      return GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
    }

    final bool isAppleDevice = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    final List<String?> candidates = isAppleDevice
        ? [
            _primaryWebClientId,
            _secondaryWebClientId,
            null,
          ]
        : _androidWebClientCandidates;

    PlatformException? lastPlatformErr;
    for (int i = 0; i < candidates.length; i++) {
      final candidateId = candidates[i];
      final client = GoogleSignIn(
        scopes: ['email'],
        serverClientId: candidateId,
      );
      try {
        final googleUser = await tryInteractiveSignIn(client);
        if (googleUser == null) return null;

        final googleAuth = await googleUser.authentication;
        debugPrint(
            "Google Auth ($candidateId) - idToken mevcut: ${googleAuth.idToken != null && googleAuth.idToken!.isNotEmpty}");

        if (googleAuth.idToken == null || googleAuth.idToken!.isEmpty) {
          continue;
        }
        return GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
      } on PlatformException catch (e) {
        lastPlatformErr = e;
        final msg = '${e.code} ${e.message ?? ''}'.toLowerCase();
        final isDevConfigErr = msg.contains('sign_in_failed') ||
            msg.contains('apiexception: 10') ||
            msg.contains(': 10');
        if (!isDevConfigErr) rethrow;
        debugPrint('GoogleSignIn ApiException:10 with client=$candidateId, trying next candidate...');
      }
    }

    throw FirebaseAuthException(
      code: 'google-developer-error',
      message:
          'Google Sign-In configuration error (ApiException: 10). '
          'Match the signing SHA-1 fingerprint in Firebase Console > Android (com.codex.story.official). '
          'Detail: ${lastPlatformErr?.message ?? lastPlatformErr?.code ?? "unknown"}',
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
      } on SignInWithAppleAuthorizationException catch (e) {
        if (e.code == AuthorizationErrorCode.canceled) {
          debugPrint("Apple Girişi kullanıcı tarafından iptal edildi.");
          return null;
        }
        debugPrint("Apple Giriş Yetkilendirme Hatası: $e");
        rethrow;
      } catch (e) {
        debugPrint("Apple Giriş Hatası: $e");
        rethrow;
      }
    });
  }

  Future<UserCredential?> _signInWithGoogleHostedOAuth() async {
    final googleProvider = _buildGoogleAuthProvider();
    try {
      return kIsWeb
          ? await _auth.signInWithPopup(googleProvider)
          : await _auth.signInWithProvider(googleProvider);
    } on FirebaseAuthException catch (e) {
      if (_isUserCancellationCode(e.code)) return null;
      rethrow;
    }
  }

  Future<UserCredential?> _signInWithNativeGoogleFallback() async {
    OAuthCredential? credential;
    try {
      credential = await obtainGoogleCredential();
    } on FirebaseAuthException catch (e) {
      if (!_isGoogleConfigError(e.code)) rethrow;
      debugPrint(
          'Native Google credential failed (${e.code}), falling back to Firebase OAuth flow...');
      return _signInWithGoogleHostedOAuth();
    }

    if (credential == null) return null;

    try {
      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (authErr) {
      if (!_isGoogleConfigError(authErr.code)) rethrow;
      _logJwtAudience(credential.idToken);
      debugPrint(
          'FirebaseAuth signInWithCredential failed (${authErr.code}), trying idToken-only & OAuth fallback...');

      final String? rawIdToken = credential.idToken;
      if (rawIdToken != null && rawIdToken.isNotEmpty) {
        try {
          return await _auth.signInWithCredential(
            GoogleAuthProvider.credential(idToken: rawIdToken),
          );
        } on FirebaseAuthException catch (idOnlyErr) {
          if (!_isGoogleConfigError(idOnlyErr.code)) rethrow;
          debugPrint(
              'idToken-only signInWithCredential failed (${idOnlyErr.code}), trying hosted OAuth...');
        }
      }

      return _signInWithGoogleHostedOAuth();
    }
  }

  /// Re-authenticates an existing Google user, falling back to Firebase hosted
  /// OAuth if Play Services credential exchange hits a config mismatch.
  Future<void> reauthenticateWithGoogle(User user) async {
    final provider = _buildGoogleAuthProvider();
    if (kIsWeb) {
      await user.reauthenticateWithPopup(provider);
      return;
    }

    OAuthCredential? credential;
    try {
      credential = await obtainGoogleCredential(clearCachedSession: false);
    } on FirebaseAuthException catch (e) {
      if (!_isGoogleConfigError(e.code)) rethrow;
      await user.reauthenticateWithProvider(provider);
      return;
    }

    if (credential == null) {
      throw FirebaseAuthException(
        code: 'cancelled-by-user',
        message: 'Verification cancelled.',
      );
    }

    try {
      await user.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (authErr) {
      if (!_isGoogleConfigError(authErr.code)) rethrow;
      await user.reauthenticateWithProvider(provider);
    }
  }

  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    return _runWithProfileSync(() async {
      try {
        final UserCredential? userCredential = kIsWeb
            ? await _signInWithGoogleHostedOAuth()
            : await _signInWithNativeGoogleFallback();
        if (userCredential == null) return null;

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
        // 4. Email'den türet (Apple Private Relay rastgele dizelerini isim yapma)
        if (resolvedName.isEmpty && user.email != null && user.email!.isNotEmpty) {
          final lowerEmail = user.email!.toLowerCase();
          if (!lowerEmail.endsWith('@privaterelay.appleid.com')) {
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
        }
      }

      // ─── USERNAME DURUMU ───
      final existingUsername = (existingData['username'] as String?)?.trim() ?? '';
      final bool hasValidUsername = existingUsername.isNotEmpty &&
          existingUsername != '@new_user' &&
          existingUsername != '@okur' &&
          !existingUsername.contains('user_');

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
          // Yeni OAuth hesaplarında kullanıcı adı boş bırakılır; Step 2'de benzersiz olarak seçilir
          'username': '',
          'username_lowercase': '',
          'profilePic': resolvedPhoto,
          'coverPic': '',
          'bio': 'Codex Okuru',
          'location': '',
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
        await _getNextJoinIndex();
        debugPrint("✅ Yeni kullanıcı profili oluşturuldu ($provider): ${user.uid}");
      } else {
        // ─── MEVCUT KULLANICI: EKSİK ALANLARI GÜNCELLE & MİGRASYON ───
        final Map<String, dynamic> updates = {};

        if (!hasValidName && resolvedName.isNotEmpty) {
          updates['name'] = resolvedName;
          updates['name_lowercase'] = resolvedName.toLowerCase();
          updates['keywords'] = FirestoreHelper.generateKeywords(resolvedName);
        }

        // Not: Mevcut hesabı Step 2'den kaçırmak için asla otomatik username yazma!
        if (hasValidUsername &&
            (existingData['username_lowercase'] == null ||
                existingData['username_lowercase'].toString().isEmpty)) {
          // Sadece zaten geçerli username varsa arama alanı senkronu sunucuya bırakılır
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

        // Only write private/account when actually migrating legacy PII fields
        if (legacyBirthDate != null || existingData.containsKey('email')) {
          await _writePrivateAccount(
            userRef,
            email: resolvedEmail,
            birthDate: legacyBirthDate,
          );
        }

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

  /// Atomically creates the Firebase Auth account, initial Firestore profile,
  /// and globally unique `usernames/{slug}` lock under a single profile-sync lock.
  Future<UserCredential> registerWithEmail({
    required String email,
    required String password,
    required String name,
    required String username,
    String? gender,
    String? birthDate,
    required String bio,
  }) async {
    return _runWithProfileSync(() async {
      // 1. Pre-validate & pre-check global username availability BEFORE creating Auth account
      final format = UsernameService.validateFormat(username);
      if (!format.valid) {
        throw FirebaseAuthException(
          code: format.reason == 'reserved'
              ? 'username-reserved'
              : 'username-invalid',
        );
      }
      final avail = await UsernameService.instance.checkAvailability(format.slug);
      if (!avail.available) {
        throw FirebaseAuthException(
          code: avail.reason == 'reserved'
              ? 'username-reserved'
              : 'username-taken',
        );
      }

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      try {
        await _createUserProfileInternal(
          uid: credential.user!.uid,
          email: email,
          name: name,
          username: format.slug,
          gender: gender,
          birthDate: birthDate,
          bio: bio,
        );
      } catch (e) {
        // Roll back orphaned Auth user if Firestore creation or atomic username claim fails
        try {
          await credential.user?.delete();
        } catch (_) {}
        rethrow;
      }

      return credential;
    });
  }

  Future<void> createUserProfile({
    required String uid,
    required String email,
    required String name,
    required String username,
    String? gender,
    String? birthDate,
    required String bio,
  }) async {
    await _runWithProfileSync(
      () => _createUserProfileInternal(
        uid: uid,
        email: email,
        name: name,
        username: username,
        gender: gender,
        birthDate: birthDate,
        bio: bio,
      ),
    );
  }

  Future<void> recordAgeDeclaration(
    String uid, {
    required int minimumAge,
  }) async {
    final normalizedUid = uid.trim();
    if (normalizedUid.isEmpty) {
      throw ArgumentError.value(uid, 'uid', 'A user ID is required.');
    }
    if (minimumAge != 13 && minimumAge != 18) {
      throw ArgumentError.value(
        minimumAge,
        'minimumAge',
        'Only 13+ and 18+ declarations are supported.',
      );
    }
    await _firestore
        .collection('users')
        .doc(normalizedUid)
        .collection('private')
        .doc('account')
        .set({
      'ageDeclarationAccepted': true,
      'ageDeclarationVersion': 2,
      'ageDeclarationMinimum': minimumAge,
      'ageDeclarationLevel': minimumAge == 18 ? '18_plus' : '13_plus',
      'ageDeclarationAcceptedAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    await _firestore.collection('users').doc(normalizedUid).set({
      'hideFollowLists': minimumAge < 18,
    }, SetOptions(merge: true)).catchError((_) {});
  }

  Future<void> _createUserProfileInternal({
    required String uid,
    required String email,
    required String name,
    required String username,
    String? gender,
    String? birthDate,
    required String bio,
  }) async {
    final userRef = _firestore.collection('users').doc(uid);
    final slug = UsernameService.normalizeSlug(username);

    String cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.toLowerCase() == 'user') {
      cleanName = slug.isNotEmpty
          ? (slug[0].toUpperCase() + (slug.length > 1 ? slug.substring(1) : ''))
          : 'Okur';
    }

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

    // Create base profile with empty username first so firestore.rules create succeeds,
    // then atomically claim `usernames/{slug}` + `users/{uid}.username`.
    final Map<String, dynamic> profileData = {
      'name': cleanName,
      'name_lowercase': cleanName.toLowerCase(),
      'keywords': FirestoreHelper.generateKeywords(cleanName),
      'username': '',
      'username_lowercase': '',
      'bio': bio,
      if (gender != null &&
          gender.isNotEmpty &&
          gender != 'Belirtmek İstemiyorum')
        'gender': gender,
      'profilePic': profilePicUrl,
      'coverPic': '',
      'location': '',
      'role': 'user',
      'isAdmin': false,
      'isPremium': false,
      'isVerified': false,
      'isFounder': false,
      'codexCoins': 0,
      'followerCount': 0,
      'authProvider': 'email',
      'createdAt': FieldValue.serverTimestamp(),
      'joinedAt': FieldValue.serverTimestamp(),
      'stats': _baseUserStats(),
      'genres': ['Genel'],
      'isDeleted': false,
      'isProfileSetupDone': false,
    };

    try {
      await userRef.set(profileData, SetOptions(merge: true));
    } catch (e) {
      debugPrint(
          "Warning: userRef.set failed with role in AuthService: $e, retrying without role...");
      profileData.remove('role');
      await userRef.set(profileData, SetOptions(merge: true));
    }

    final claim = await UsernameService.instance.claimUsername(slug);
    if (!claim.ok) {
      throw FirebaseAuthException(
        code: claim.reason == 'taken'
            ? 'username-taken'
            : (claim.reason == 'reserved'
                ? 'username-reserved'
                : 'username-invalid'),
      );
    }

    await _writePrivateAccount(
      userRef,
      email: email,
      birthDate: birthDate,
    );

    final parsedAge =
        AgeEligibilityService.calculateAgeFromBirthDate(birthDate);
    final bool isMinorSignup = parsedAge != null && parsedAge < 18;
    await userRef.set({
      'isProfileSetupDone': true,
      if (parsedAge != null) 'hideFollowLists': isMinorSignup,
    }, SetOptions(merge: true));

    // Mirror basic public display fields to user_stats so Web SSR never falls back to generic label
    await _firestore.collection('user_stats').doc(uid).set({
      'uid': uid,
      'name': cleanName,
      'name_lowercase': cleanName.toLowerCase(),
      'username': '@$slug',
      'username_lowercase': slug,
      if (parsedAge != null) 'hideFollowLists': isMinorSignup,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true)).catchError((_) {});

    if (currentUser != null && cleanName.isNotEmpty) {
      try {
        await currentUser.updateDisplayName(cleanName);
      } catch (_) {}
    }

    await _getNextJoinIndex();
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
        return l10n.usernameTaken;
      case 'username-reserved':
        return l10n.usernameReserved;
      case 'username-invalid':
        return l10n.usernameFormatHint;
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
