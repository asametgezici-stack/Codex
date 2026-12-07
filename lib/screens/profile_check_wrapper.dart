import '../gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:app_badge_plus/app_badge_plus.dart';

import 'main_screen.dart';
import 'complete_profile_screen.dart';
import 'auth_screen.dart';
import 'verify_email_screen.dart';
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
    final currentUid = widget.userId ?? FirebaseAuth.instance.currentUser?.uid;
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
        _resetNotificationBadge(user);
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
        if (data['platform'] != platformName) {
          syncMap['platform'] = platformName;
        }
        if (data['country'] == null || data['country'].toString().isEmpty || data['country'] == 'Belirtilmemiş') {
          syncMap['country'] = _getFallbackCountry(locale.countryCode);
        }

        if (syncMap.isNotEmpty) {
          await FirebaseFirestore.instance.collection('users').doc(uid).set(syncMap, SetOptions(merge: true));
        }
      }
    } catch (e) {
      debugPrint("Error syncing device language/platform info: $e");
    }
  }

  String _getFallbackCountry(String? countryCode) {
    if (countryCode == null || countryCode.isEmpty) return 'Türkiye';
    switch (countryCode.toUpperCase()) {
      case 'TR': return 'Türkiye';
      case 'US': return 'Amerika Birleşik Devletleri';
      case 'DE': return 'Almanya';
      case 'AZ': return 'Azerbaycan';
      case 'GB': case 'UK': return 'İngiltere';
      case 'FR': return 'Fransa';
      case 'NL': return 'Hollanda';
      case 'RU': return 'Rusya';
      case 'IT': return 'İtalya';
      case 'ES': return 'İspanya';
      case 'AT': return 'Avusturya';
      case 'CH': return 'İsviçre';
      case 'BE': return 'Belçika';
      case 'CA': return 'Kanada';
      case 'KZ': return 'Kazakistan';
      default: return 'Türkiye';
    }
  }

  Future<void> _resetNotificationBadge(User user) async {
    if (kIsWeb) return;
    try {
      if (await AppBadgePlus.isSupported()) {
        AppBadgePlus.updateBadge(0);
      }
      FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .update({'unreadCount': 0});
    } catch (e) {
      debugPrint("Badge reset error: $e");
    }
  }

  Future<void> _updateDailyStreak(User user, [Map<String, dynamic>? initialData]) async {
    try {
      final userRef = FirebaseFirestore.instance.collection('users').doc(user.uid);
      Map<String, dynamic>? data = initialData;
      if (data == null) {
        final doc = await userRef.get().timeout(const Duration(seconds: 8));
        if (!doc.exists) return;
        data = doc.data();
      }
      if (data == null) return;

      final stats = data['stats'] as Map<String, dynamic>? ?? {};
      Timestamp? lastActive = stats['last_active_date'];
      int currentStreak = stats['streak'] ?? 0;
      int maxStreak = stats['max_streak'] ?? 0;

      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);

      bool shouldUpdate = true;
      if (lastActive != null) {
        DateTime lastDateFull = lastActive.toDate();
        DateTime lastDate = DateTime(lastDateFull.year, lastDateFull.month, lastDateFull.day);
        final difference = today.difference(lastDate).inDays;
        
        if (difference == 0) {
          shouldUpdate = false; // Already active today
        } else if (difference == 1) {
          currentStreak++;
        } else {
          currentStreak = 1;
        }
      } else {
        currentStreak = 1;
      }

      if (shouldUpdate) {
        if (currentStreak > maxStreak) maxStreak = currentStreak;
        await userRef.set({
          'stats': {
            'last_active_date': FieldValue.serverTimestamp(),
            'streak': currentStreak,
            'max_streak': maxStreak,
            'days_active': FieldValue.increment(1),
          },
        }, SetOptions(merge: true)).timeout(const Duration(seconds: 5));
      }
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
                    onPressed: () => FirebaseAuth.instance.signOut(),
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

