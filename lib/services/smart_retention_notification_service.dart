import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'smart_notification_translations.dart';

/// 🧠 Smart Retention & Curiosity Push Notification Service
///
/// Sends automated, curiosity-inducing, streak-preserving, and cliffhanger notifications
/// to inactive users at optimal hours without spamming or disturbing late-night sleep.
class SmartRetentionNotificationService {
  static const String _prefLastAppOpen = 'smart_notif_last_app_open';
  static const String _prefLastNotifSent = 'smart_notif_last_sent_time';
  static const String _prefLastStoryId = 'smart_notif_last_story_id';
  static const String _prefLastStoryTitle = 'smart_notif_last_story_title';
  static const String _prefEnabled = 'smart_notif_retention_enabled';

  static const String channelId = 'codex_retention_reminders';
  static const String channelName = 'Codex Okuma Hatırlatıcıları & Öneriler';
  static const String channelDescription =
      'Günlük okuma serileri, yarım kalan hikayeler ve sürükleyici edebi kancalar.';

  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  static bool _isPluginInitialized = false;

  /// Ensures FlutterLocalNotificationsPlugin is initialized (safe to call in background isolates)
  static Future<void> _ensureInitialized() async {
    if (_isPluginInitialized) return;

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _localNotifications.initialize(initSettings);

    final androidImplementation =
        _localNotifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidImplementation != null) {
      const channel = AndroidNotificationChannel(
        channelId,
        channelName,
        description: channelDescription,
        importance: Importance.high,
      );
      await androidImplementation.createNotificationChannel(channel);
    }

    _isPluginInitialized = true;
  }

  /// Records when the user opens the application.
  /// Call this on app launch (e.g. in MyApp or MainScreen).
  static Future<void> recordAppOpen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(
          _prefLastAppOpen, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      debugPrint('⚠️ recordAppOpen error: $e');
    }
  }

  /// Records the story the user was last reading.
  /// Call this when ReadingScreen opens.
  static Future<void> recordLastReadStory({
    required String storyId,
    required String title,
  }) async {
    try {
      if (storyId.isEmpty || title.isEmpty) return;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefLastStoryId, storyId);
      await prefs.setString(_prefLastStoryTitle, title);
    } catch (e) {
      debugPrint('⚠️ recordLastReadStory error: $e');
    }
  }

  /// Enables or disables retention push notifications.
  static Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefEnabled, enabled);
  }

  /// Checks if retention notifications are enabled (default: true).
  static Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_prefEnabled) ?? true;
  }

  /// Evaluates user activity, current time, and dispatches a notification if criteria match.
  /// Safe to invoke from Workmanager background task periodically.
  static Future<bool> checkAndDispatchNotification() async {
    try {
      final enabled = await isEnabled();
      if (!enabled) return false;

      final now = DateTime.now();
      final prefs = await SharedPreferences.getInstance();

      // 1. Quiet Hours Check (Do NOT disturb between 22:30 and 11:30)
      if (now.hour >= 23 || now.hour < 11) {
        debugPrint('🌙 SmartNotification: Sessiz saatler, bildirim atlanıyor.');
        return false;
      }

      // 2. Cooldown Check (Maximum 1 notification per 20 hours to prevent spam)
      final lastNotifMillis = prefs.getInt(_prefLastNotifSent) ?? 0;
      if (lastNotifMillis > 0) {
        final lastNotifTime =
            DateTime.fromMillisecondsSinceEpoch(lastNotifMillis);
        if (now.difference(lastNotifTime).inHours < 20) {
          debugPrint(
              '⏳ SmartNotification: Son 20 saat içinde bildirim gönderilmiş.');
          return false;
        }
      }

      // 3. Inactivity Check (User must be inactive for at least 4 hours)
      final lastOpenMillis = prefs.getInt(_prefLastAppOpen) ?? 0;
      if (lastOpenMillis > 0) {
        final lastOpenTime =
            DateTime.fromMillisecondsSinceEpoch(lastOpenMillis);
        if (now.difference(lastOpenTime).inHours < 4) {
          debugPrint('🟢 SmartNotification: Kullanıcı yakın zamanda aktifti.');
          return false;
        }
      }

      // 4. Time Window Check:
      // Prime reading window 1: 12:30 - 14:00 (Lunch / Coffee break)
      // Prime reading window 2: 19:30 - 22:30 (Evening / Bedtime mystery)
      final isLunchTime = (now.hour == 12 && now.minute >= 30) || (now.hour == 13);
      final isEveningTime = (now.hour >= 19 && now.minute >= 30) || (now.hour >= 20 && now.hour <= 22);

      if (!isLunchTime && !isEveningTime) {
        debugPrint('⏰ SmartNotification: İdeal bildirim saati aralığı dışında (${now.hour}:${now.minute}).');
        return false;
      }

      // 5. Select Best Notification Content
      final notifContent = await _selectSmartNotification(prefs, now);
      if (notifContent == null) return false;

      // 6. Show the notification
      await _ensureInitialized();
      await _showLocalNotification(
        id: 7001,
        title: notifContent.title,
        body: notifContent.body,
        payload: notifContent.payload,
      );

      // Record sent timestamp
      await prefs.setInt(_prefLastNotifSent, now.millisecondsSinceEpoch);
      debugPrint('🚀 SmartNotification gönderildi: ${notifContent.title}');
      return true;
    } catch (e) {
      debugPrint('❌ checkAndDispatchNotification error: $e');
      return false;
    }
  }

  /// Sends an immediate test notification for developer preview.
  /// You can optionally pass [languageCode] to test any of the 60 languages (e.g. 'de', 'ja', 'fr', 'ar').
  static Future<void> sendTestNotification({
    String? languageCode,
    String? customTitle,
    String? customBody,
  }) async {
    await _ensureInitialized();
    if (languageCode != null && languageCode.isNotEmpty) {
      final pack = SmartNotificationTranslations.getPack(languageCode);
      await _showLocalNotification(
        id: 9999,
        title: customTitle ?? pack.doorTitle,
        body: customBody ?? pack.doorBody,
        payload: 'codex://home',
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final content = await _selectSmartNotification(prefs, DateTime.now());

    await _showLocalNotification(
      id: 9999,
      title: customTitle ?? (content?.title ?? '🔥 Okuma serin sönmek üzere!'),
      body: customBody ?? (content?.body ?? 'Bugünkü serini korumak için 5 dakikalık bir hikaye molası ver.'),
      payload: content?.payload ?? 'codex://home',
    );
  }

  /// Automatically resolves the user's active language from:
  /// 1. Explicit app selection (SharedPreferences 'codex.selectedLocale')
  /// 2. User Firestore profile ('language' or 'deviceLanguage')
  /// 3. Device OS locale via PlatformDispatcher
  static Future<String> _resolveUserLanguage(SharedPreferences prefs) async {
    // 1. In-app language preference
    final savedCode = prefs.getString('codex.selectedLocale');
    if (savedCode != null && savedCode.trim().isNotEmpty) {
      return savedCode.trim().toLowerCase();
    }

    // 2. User document in Firestore
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (doc.exists) {
          final firestoreLang = (doc.data()?['language'] ?? doc.data()?['deviceLanguage']) as String?;
          if (firestoreLang != null && firestoreLang.trim().isNotEmpty) {
            return firestoreLang.trim().toLowerCase();
          }
        }
      }
    } catch (_) {}

    // 3. System device locale
    try {
      final sysLang = ui.PlatformDispatcher.instance.locale.languageCode;
      if (sysLang.isNotEmpty) {
        return sysLang.toLowerCase();
      }
    } catch (_) {}

    return 'en';
  }

  /// Determines the most suitable notification based on user context and their selected language
  static Future<_NotificationContent?> _selectSmartNotification(
    SharedPreferences prefs,
    DateTime now,
  ) async {
    final random = Random();
    final lastStoryId = prefs.getString(_prefLastStoryId);
    final lastStoryTitle = prefs.getString(_prefLastStoryTitle);

    // Resolve user's language pack across all 60 supported languages
    final langCode = await _resolveUserLanguage(prefs);
    final pack = SmartNotificationTranslations.getPack(langCode);

    // Scenario 1: Streak preservation (if evening after 20:00)
    int streak = 0;
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (doc.exists) {
          streak = (doc.data()?['streak'] ?? doc.data()?['readingStreak'] ?? 0) as int;
        }
      }
    } catch (_) {}

    if (streak > 0 && now.hour >= 20) {
      return _NotificationContent(
        title: pack.streakTitle,
        body: pack.streakBody,
        payload: 'codex://home',
      );
    }

    // Scenario 2: Unfinished story cliffhanger (if user has read a story recently)
    if (lastStoryTitle != null && lastStoryTitle.isNotEmpty && random.nextBool()) {
      final title = pack.cliffhangerTitle.replaceAll('{storyTitle}', lastStoryTitle);
      return _NotificationContent(
        title: title,
        body: pack.cliffhangerBody,
        payload: 'codex://story/$lastStoryId',
      );
    }

    // Scenario 3: Curiosity Hooks & Literary Teasers (Multi-language in all 60 languages)
    final curiosityHooks = [
      _NotificationContent(
        title: pack.doorTitle,
        body: pack.doorBody,
        payload: 'codex://home',
      ),
      _NotificationContent(
        title: pack.whisperTitle,
        body: pack.whisperBody,
        payload: 'codex://home',
      ),
      _NotificationContent(
        title: pack.coffeeTitle,
        body: pack.coffeeBody,
        payload: 'codex://home',
      ),
      _NotificationContent(
        title: pack.debateTitle,
        body: pack.debateBody,
        payload: 'codex://discussion',
      ),
    ];

    return curiosityHooks[random.nextInt(curiosityHooks.length)];
  }

  static Future<void> _showLocalNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      styleInformation: BigTextStyleInformation(body),
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    await _localNotifications.show(
      id,
      title,
      body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
      payload: payload,
    );
  }
}

class _NotificationContent {
  final String title;
  final String body;
  final String payload;

  const _NotificationContent({
    required this.title,
    required this.body,
    required this.payload,
  });
}
