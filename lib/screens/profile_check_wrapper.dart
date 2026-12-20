import '../gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import '../firebase_options.dart';
import 'package:app_badge_plus/app_badge_plus.dart';

import 'main_screen.dart';
import 'complete_profile_screen.dart';
import 'auth_screen.dart';
import 'verify_email_screen.dart';
import '../services/age_eligibility_service.dart';
import '../services/app_config_service.dart';
import '../services/auth_service.dart';
import '../services/version_service.dart';
import '../services/user_repair_service.dart';
import '../services/notification_service.dart';
import '../services/popup_announcement_service.dart';
import '../main.dart' show navigatorKey;
import '../theme/app_theme.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';

class ProfileCheckWrapper extends StatefulWidget {
  final String? userId;
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  const ProfileCheckWrapper(
    this.userId,
    this.isDarkMode,
    this.toggleTheme, {
    super.key,
  });

  @override
  State<ProfileCheckWrapper> createState() => _ProfileCheckWrapperState();
}

class _ProfileCheckWrapperState extends State<ProfileCheckWrapper> {
  bool _isProfileLoaded = false;
  bool _isSavingAgeDeclaration = false;
  Map<String, dynamic>? _profileData;
  String? _loadedUid;
  String? _loadingUid;

  @override
  void initState() {
    super.initState();
    _loadProfileAndInit();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Wait briefly so AppConfig Firestore listener hydrates before version comparison
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      await VersionService.checkUpdate(context);
      if (mounted) {
        await PopupAnnouncementService.checkAndShowPopup(context);
      }
      if (!kIsWeb && mounted) {
        PopupAnnouncementService.startRealtimePopupListener(
          () => navigatorKey.currentContext ?? (mounted ? context : null),
        );
      }
    });
  }

  @override
  void dispose() {
    if (!kIsWeb) {
      PopupAnnouncementService.stopRealtimePopupListener();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ProfileCheckWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    final currentUid = widget.userId ??
        (Firebase.apps.isNotEmpty ? FirebaseAuth.instance.currentUser?.uid : null);
    final alreadyLoadedOrLoading =
        _loadedUid == currentUid || (_loadingUid != null && _loadingUid == currentUid);
    if (oldWidget.userId != widget.userId || !alreadyLoadedOrLoading) {
      setState(() {
        _isProfileLoaded = false;
        _profileData = null;
        _loadedUid = null;
      });
      _loadProfileAndInit();
    }
  }

  Future<void> _loadProfileAndInit() async {
    if (Firebase.apps.isEmpty) {
      try {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ).timeout(const Duration(seconds: 12));
      } catch (e) {
        debugPrint('⚠️ ProfileCheckWrapper Firebase guard init failed: $e');
        if (mounted) setState(() => _isProfileLoaded = true);
        return;
      }
    }
    await AuthService.instance.waitForPendingProfileSync();
    final uid = widget.userId ?? FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      _loadingUid = null;
      if (mounted) {
        setState(() {
          _loadedUid = null;
          _profileData = null;
          _isProfileLoaded = true;
        });
      }
      return;
    }

    if (_loadingUid == uid) return;
    _loadingUid = uid;

    try {
      DocumentSnapshot<Map<String, dynamic>>? doc;
      DocumentSnapshot<Map<String, dynamic>>? privateDoc;

      await Future.wait([
        FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .get()
            .timeout(const Duration(seconds: 8))
            .then((d) => doc = d),
        FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('private')
            .doc('account')
            .get()
            .timeout(const Duration(seconds: 4))
            .then<void>((d) => privateDoc = d)
            .catchError((Object e) {
              debugPrint("Private account doc read non-fatal: $e");
            }),
      ]);

      final data = Map<String, dynamic>.from(doc?.data() ?? {});
      if (privateDoc != null && privateDoc!.exists && privateDoc!.data() != null) {
        data.addAll(privateDoc!.data()!);
      }

      if (mounted) {
        setState(() {
          _loadedUid = uid;
          _profileData = data;
          _isProfileLoaded = true;
        });
      }

      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final bool isSetupUnfinished = data['isProfileSetupDone'] == false;
        if (!isSetupUnfinished) {
          _syncDeviceInfo(uid, data);
          _updateDailyStreak(user, data);
          UserRepairService.instance.repairCurrentUserProfile();
        }
        // Silently backfill non-PII `hideFollowLists: true` once for 13–17 accounts
        final bool shouldHideFollowLists =
            AgeEligibilityService.isMinorProfileData(data);
        if (shouldHideFollowLists && doc?.data()?['hideFollowLists'] != true) {
          FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .set({'hideFollowLists': true}, SetOptions(merge: true))
              .catchError((_) {});
        }
        _resetNotificationBadge(user, data);
        NotificationService.saveTokenToDatabase();
      }
    } catch (e) {
      debugPrint("Profile init error: $e");
      if (mounted) {
        setState(() {
          _loadedUid = uid;
          _isProfileLoaded = true;
        });
      }
    } finally {
      if (_loadingUid == uid) {
        _loadingUid = null;
      }
    }
  }

  Future<bool> _acceptAgeDeclaration(String uid, int minimumAge) async {
    if (_isSavingAgeDeclaration) return false;
    setState(() => _isSavingAgeDeclaration = true);
    try {
      await AuthService.instance.recordAgeDeclaration(
        uid,
        minimumAge: minimumAge,
      );
      if (mounted) {
        setState(() {
          _profileData = {
            ...?_profileData,
            'ageDeclarationAccepted': true,
            'ageDeclarationVersion': 2,
            'ageDeclarationMinimum': minimumAge,
            'ageDeclarationLevel': minimumAge == 18 ? '18_plus' : '13_plus',
          };
        });
      }
      return true;
    } catch (e) {
      debugPrint('Age declaration save error: $e');
      return false;
    } finally {
      if (mounted) setState(() => _isSavingAgeDeclaration = false);
    }
  }

  Future<void> _syncDeviceInfo(String uid, Map<String, dynamic>? data) async {
    try {
      final locale = WidgetsBinding.instance.platformDispatcher.locale;
      final deviceLang = locale.languageCode;
      final platformName = kIsWeb ? 'Web' : (defaultTargetPlatform == TargetPlatform.iOS ? 'iOS' : 'Android');

      Map<String, dynamic> syncMap = {};
      if (data != null && data['isProfileSetupDone'] != false) {
        if (data['deviceLanguage'] != deviceLang || data['language'] == null) {
          syncMap['deviceLanguage'] = deviceLang;
          syncMap['language'] = deviceLang;
        }
        final prevPlatform = data['platform']?.toString().trim() ?? '';
        if (prevPlatform != platformName) {
          syncMap['platform'] = platformName;
          // Send a lightweight security alert when account switches to a new platform
          if (prevPlatform.isNotEmpty) {
            FirebaseFirestore.instance
                .collection('users')
                .doc(uid)
                .collection('notifications')
                .add({
              'type': 'security_login',
              'senderId': uid,
              'title': 'New Device Login',
              'body': platformName,
              'isRead': false,
              'createdAt': FieldValue.serverTimestamp(),
              'timestamp': FieldValue.serverTimestamp(),
            }).then((_) {}, onError: (_) {});
          }
        }

        if (syncMap.isNotEmpty) {
          await FirebaseFirestore.instance.collection('users').doc(uid).set(syncMap, SetOptions(merge: true));
        }
      }
    } catch (e) {
      debugPrint("Error syncing device language/platform info: $e");
    }
  }

  Future<void> _resetNotificationBadge(
    User user, [
    Map<String, dynamic>? initialData,
  ]) async {
    if (kIsWeb) return;
    try {
      if (await AppBadgePlus.isSupported()) {
        AppBadgePlus.updateBadge(0);
      }
      final currentUnread =
          (initialData?['unreadCount'] as num?)?.toInt() ?? 0;
      if (currentUnread > 0) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({'unreadCount': 0});
      }
    } catch (e) {
      debugPrint("Badge reset error: $e");
    }
  }

  Future<void> _updateDailyStreak(User user, [Map<String, dynamic>? initialData]) async {
    try {
      final now = DateTime.now();
      final todayKey =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final stats = initialData?['stats'] as Map<String, dynamic>?;
      final lastRaw = stats?['last_active_date'];
      if (lastRaw is String && lastRaw == todayKey) {
        return; // Already checked in today — 0 network calls
      }
      if (lastRaw is Timestamp) {
        final d = lastRaw.toDate();
        final lastKey =
            '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
        if (lastKey == todayKey) return;
      }

      final platformName = kIsWeb
          ? 'web'
          : (defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android');
      final deviceLang =
          WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('recordDailySessionCheckIn')
          .call({
        'dateKey': todayKey,
        'platform': platformName,
        'language': deviceLang,
      }).timeout(const Duration(seconds: 8));
    } catch (e) {
      debugPrint("Streak update error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    final currentUid = widget.userId ?? user?.uid;

    if (user == null || currentUid == null) {
      if (kIsWeb) {
        return MainScreen(
          toggleTheme: widget.toggleTheme,
          isDarkMode: widget.isDarkMode,
        );
      }
      return AuthScreen(
        isDarkMode: widget.isDarkMode,
        toggleTheme: widget.toggleTheme,
        onLoginSuccess: () {
          setState(() {
            _isProfileLoaded = false;
            _profileData = null;
            _loadedUid = null;
          });
          _loadProfileAndInit();
        },
      );
    }

    // Profil yüklenirken veya henüz bu kullanıcıya ait veri gelmemişse yükleniyor göster
    if (!_isProfileLoaded || _loadedUid != currentUid || _profileData == null) {
      if (!kIsWeb) {
        final t = context.folio;
        return Scaffold(
          backgroundColor: t.bgCanvas,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: FolioBentoCard(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FolioMonoBadge(
                      label: 'CODEX',
                      backgroundColor: t.contrastBlock,
                      textColor: t.contrastInk,
                    ),
                    const SizedBox(height: 18),
                    if (_isProfileLoaded && _loadedUid == currentUid && _profileData == null) ...[
                      Icon(Icons.cloud_off_rounded, size: 38, color: t.signalCoral),
                      const SizedBox(height: 12),
                      Text(
                        l10n.unknownError,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: t.signalCoral,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _isProfileLoaded = false;
                              _loadedUid = null;
                            });
                            _loadProfileAndInit();
                          },
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: Text(l10n.webTryAgainBtn),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => AuthService.instance.signOut(),
                        child: Text(l10n.logout),
                      ),
                    ] else ...[
                      CircularProgressIndicator(
                        color: t.signalCoral,
                        strokeWidth: 2.4,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.uploading,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      }
      final codex = CodexTokens.of(context);
      return Scaffold(
        backgroundColor: codex.bgCanvas,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: codex.accentPrimary),
              const SizedBox(height: 16),
              Text(
                l10n.uploading,
                style: TextStyle(color: codex.textPrimary),
              ),
            ],
          ),
        ),
      );
    }

    // Enforce real account ban / timed suspension before rendering app content
    final bool isProfileAdmin = _profileData?['role'] == 'admin' ||
        _profileData?['isAdmin'] == true;
    if (!isProfileAdmin && _profileData?['isBanned'] == true) {
      final rawUntil = _profileData?['bannedUntil'];
      DateTime? untilDt;
      if (rawUntil is Timestamp) untilDt = rawUntil.toDate();
      final bool isExpired =
          untilDt != null && DateTime.now().isAfter(untilDt);
      if (!isExpired) {
        final t = context.folio;
        final reason =
            (_profileData?['bannedReason'] ?? '').toString().trim();
        return Scaffold(
          backgroundColor: t.bgCanvas,
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: t.statusDanger.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(
                          Icons.block_rounded,
                          color: t.statusDanger,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.accountSuspendedTitle,
                        textAlign: TextAlign.center,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        reason.isNotEmpty
                            ? reason
                            : l10n.accountSuspendedSubtitle,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 13.5,
                          height: 1.5,
                        ),
                      ),
                      if (untilDt != null) ...[
                        const SizedBox(height: 10),
                        FolioMonoBadge(
                          label:
                              '${untilDt.year}-${untilDt.month.toString().padLeft(2, '0')}-${untilDt.day.toString().padLeft(2, '0')}',
                          backgroundColor: t.surfaceElevated,
                          textColor: t.inkPrimary,
                          borderColor: t.borderSubtle,
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: t.statusDanger,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                            ),
                          ),
                          onPressed: () => AuthService.instance.signOut(),
                          icon: const Icon(Icons.logout_rounded, size: 18),
                          label: Text(l10n.logout),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }

    if (_profileData?['ageDeclarationVersion'] != 2 ||
        !const {'13_plus', '18_plus'}
            .contains(_profileData?['ageDeclarationLevel'])) {
      return _AgeDeclarationScreen(
        isSaving: _isSavingAgeDeclaration,
        onAccept: (minimumAge) =>
            _acceptAgeDeclaration(currentUid, minimumAge),
        onSignOut: () => AuthService.instance.signOut(),
      );
    }

    final bool isAdminUser =
        _profileData?['isAdmin'] == true || _profileData?['role'] == 'admin';
    if (AppConfig.maintenanceMode && !isAdminUser) {
      final t = context.folio;
      final customMsg = AppConfig.maintenanceMessage;
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: FolioBentoCard(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FolioMonoBadge(
                    label: 'CODEX',
                    backgroundColor: t.contrastBlock,
                    textColor: t.contrastInk,
                  ),
                  const SizedBox(height: 18),
                  Icon(
                    Icons.build_circle_rounded,
                    size: 52,
                    color: t.signalCoral,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.webAdminConfigMaintenanceMode,
                    textAlign: TextAlign.center,
                    style: FolioTypography.display(
                      fontSize: 20,
                      color: t.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    customMsg.isNotEmpty
                        ? customMsg
                        : l10n.webAdminMaintenanceMsgPlaceholder,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(
                      fontSize: 14,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () => AuthService.instance.signOut(),
                    child: Text(l10n.logout),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final currentUser = FirebaseAuth.instance.currentUser;
    final isSocialUser = currentUser?.providerData.any(
          (p) => p.providerId == 'google.com' || p.providerId == 'apple.com',
        ) ??
        false;
    final isEmailOnlyUser = !isSocialUser &&
        (currentUser?.providerData.any((p) => p.providerId == 'password') ??
            false);

    if (currentUser != null && isEmailOnlyUser && !currentUser.emailVerified) {
      return VerifyEmailScreen(
        user: currentUser,
        onVerified: () {
          setState(() {
            _isProfileLoaded = false;
            _profileData = null;
            _loadedUid = null;
          });
          _loadProfileAndInit();
        },
      );
    }

    final rawSetupFlag = _profileData?['isProfileSetupDone'];
    final rawUsername = _profileData?['username']?.toString().trim() ?? '';
    final hasUsername = rawUsername.isNotEmpty &&
        !rawUsername.contains('user_') &&
        rawUsername != '@okur' &&
        rawUsername != '@new_user';

    final rawName = _profileData?['name']?.toString().trim() ?? '';
    final hasName = rawName.isNotEmpty &&
        rawName.toLowerCase() != 'user' &&
        !rawName.toLowerCase().startsWith('user_') &&
        rawName != 'Okur' &&
        rawName != 'Codex Üyesi';

    // Explicitly unfinished accounts (isProfileSetupDone == false, e.g. new Google/Apple)
    // MUST ALWAYS complete Step 2. Legacy accounts (null flag) pass if name+username exist.
    final bool canProceed;
    if (_profileData == null || _profileData!.isEmpty) {
      canProceed = false;
    } else if (rawSetupFlag == false) {
      canProceed = false;
    } else if (rawSetupFlag == true) {
      canProceed = true;
    } else {
      canProceed = hasName && hasUsername;
    }

    if (!canProceed) {
      debugPrint(
          '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> CompleteProfileScreen (username=$rawUsername, name=$rawName, setupFlag=$rawSetupFlag)');
      return CompleteProfileScreen(
        onComplete: () {
          setState(() {
            _isProfileLoaded = false;
            _profileData = null;
            _loadedUid = null;
          });
          _loadProfileAndInit();
        },
      );
    }

    debugPrint('🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning MainScreen!');
    return MainScreen(
      toggleTheme: widget.toggleTheme,
      isDarkMode: widget.isDarkMode,
    );
  }
}

class _AgeDeclarationScreen extends StatefulWidget {
  final bool isSaving;
  final Future<bool> Function(int minimumAge) onAccept;
  final Future<void> Function() onSignOut;

  const _AgeDeclarationScreen({
    required this.isSaving,
    required this.onAccept,
    required this.onSignOut,
  });

  @override
  State<_AgeDeclarationScreen> createState() => _AgeDeclarationScreenState();
}

class _AgeDeclarationScreenState extends State<_AgeDeclarationScreen> {
  int? _selectedMinimumAge;

  Future<void> _saveDeclaration() async {
    final minimumAge = _selectedMinimumAge;
    if (minimumAge == null || widget.isSaving) return;
    final saved = await widget.onAccept(minimumAge);
    if (!saved && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.unknownError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: t.bgCanvas,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.ageDeclarationTitle,
                        style: FolioTypography.display(
                          fontSize: 22,
                          color: t.inkPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.ageDeclarationIntro,
                        style: FolioTypography.body(
                          fontSize: 14,
                          color: t.inkSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      CheckboxListTile(
                        value: _selectedMinimumAge == 13,
                        onChanged: widget.isSaving
                            ? null
                            : (value) => setState(() =>
                                _selectedMinimumAge = value == true ? 13 : null),
                        activeColor: t.signalCoral,
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          l10n.ageDeclaration13Plus,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          l10n.ageDeclaration13Description,
                          style: FolioTypography.body(
                            color: t.inkSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      CheckboxListTile(
                        value: _selectedMinimumAge == 18,
                        onChanged: widget.isSaving
                            ? null
                            : (value) => setState(() =>
                                _selectedMinimumAge = value == true ? 18 : null),
                        activeColor: t.signalCoral,
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          l10n.ageDeclaration18Plus,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          l10n.ageDeclaration18Description,
                          style: FolioTypography.body(
                            color: t.inkSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _selectedMinimumAge == null || widget.isSaving
                              ? null
                              : _saveDeclaration,
                          child: widget.isSaving
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(l10n.continueAction),
                        ),
                      ),
                      TextButton(
                        onPressed: widget.isSaving ? null : widget.onSignOut,
                        child: Text(l10n.logout),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

