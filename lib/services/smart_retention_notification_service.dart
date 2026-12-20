import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'notification_service.dart';
import 'smart_notification_translations.dart';

/// 🧠 Smart Retention & Discovery Local Notification Service v2 (60 Languages)
///
/// Rotates across 18 rich, non-repeating categories (unfinished story resume,
/// reading streaks, audio cinema, interactive fate, Book Clubs, Cody's quotes,
/// Quote Studio, writer sparks, community debates, weekly leaderboard,
/// weekend marathons, midnight mystery & Founding Author invites) while
/// honoring quiet hours, cooldowns, and rolling 12-item anti-repeat memory.
class SmartRetentionNotificationService {
  static const String _prefLastAppOpen = 'smart_notif_last_app_open';
  static const String _prefLastNotifSent = 'smart_notif_last_sent_time';
  static const String _prefLastStoryId = 'smart_notif_last_story_id';
  static const String _prefLastStoryTitle = 'smart_notif_last_story_title';
  static const String _prefRecentKeys = 'smart_notif_recent_keys_v2';
  static const String _prefEnabled = 'smart_notif_retention_enabled';

  static const String channelId = 'codex_retention_reminders';
  static const String channelName = 'Codex Reading Reminders & Picks';
  static const String channelDescription =
      'Daily reading streaks, unfinished stories, book clubs, and engaging literary hooks.';

  static Future<void> _ensureInitialized() async {
    // Shared plugin & channels are managed centrally in NotificationService.
  }

  static Future<void> recordAppOpen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(
          _prefLastAppOpen, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      debugPrint('⚠️ recordAppOpen error: $e');
    }
  }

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

  static Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefEnabled, enabled);
  }

  static Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_prefEnabled) ?? true;
  }

  static Future<bool> checkAndDispatchNotification() async {
    try {
      final enabled = await isEnabled();
      if (!enabled) return false;

      final now = DateTime.now();
      final prefs = await SharedPreferences.getInstance();

      // 1. Quiet Hours Check (Do NOT disturb between 23:00 and 10:59)
      if (now.hour >= 23 || now.hour < 11) {
        debugPrint('🌙 SmartNotification: Quiet hours, skipping.');
        return false;
      }

      // 2. Cooldown Check (Maximum 1 local notification per 20 hours)
      final lastNotifMillis = prefs.getInt(_prefLastNotifSent) ?? 0;
      if (lastNotifMillis > 0) {
        final lastNotifTime =
            DateTime.fromMillisecondsSinceEpoch(lastNotifMillis);
        if (now.difference(lastNotifTime).inHours < 20) {
          debugPrint('⏳ SmartNotification: Sent within last 20h.');
          return false;
        }
      }

      // 3. Inactivity Check (User must be inactive for at least 4 hours)
      final lastOpenMillis = prefs.getInt(_prefLastAppOpen) ?? 0;
      if (lastOpenMillis > 0) {
        final lastOpenTime =
            DateTime.fromMillisecondsSinceEpoch(lastOpenMillis);
        if (now.difference(lastOpenTime).inHours < 4) {
          debugPrint('🟢 SmartNotification: User was recently active.');
          return false;
        }
      }

      // 4. Prime Reading Windows: 12:30-14:00 (Break) or 19:30-22:59 (Evening)
      final isLunchTime =
          (now.hour == 12 && now.minute >= 30) || (now.hour == 13);
      final isEveningTime =
          (now.hour == 19 && now.minute >= 30) ||
              (now.hour >= 20 && now.hour <= 22);
      if (!isLunchTime && !isEveningTime) {
        return false;
      }

      // 5. Select diverse, non-repeating notification
      final notifContent = await _selectSmartNotification(prefs, now);
      if (notifContent == null) return false;

      // 6. Dispatch & persist anti-repeat history
      await _ensureInitialized();
      await _showLocalNotification(
        id: 7001,
        title: notifContent.title,
        body: notifContent.body,
        payload: notifContent.payload,
      );

      await prefs.setInt(_prefLastNotifSent, now.millisecondsSinceEpoch);
      await _recordUsedTemplateKey(prefs, notifContent.key);
      debugPrint(
          '🚀 SmartNotification sent [${notifContent.key}]: ${notifContent.title}');
      return true;
    } catch (e) {
      debugPrint('❌ checkAndDispatchNotification error: $e');
      return false;
    }
  }

  static Future<void> sendTestNotification({
    String? languageCode,
    String? customTitle,
    String? customBody,
  }) async {
    await _ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    if (languageCode != null && languageCode.isNotEmpty) {
      final pack = SmartNotificationTranslations.getPack(languageCode);
      final candidates = pack.hooks
          .where((h) => h.window != 'resume' && h.window != 'streak')
          .toList();
      final picked = candidates[Random().nextInt(candidates.length)];
      await _showLocalNotification(
        id: 9999,
        title: customTitle ?? picked.title,
        body: customBody ?? picked.body,
        payload: _routeToPayload(picked.route),
      );
      return;
    }

    final content = await _selectSmartNotification(prefs, DateTime.now());
    if (content != null) {
      await _recordUsedTemplateKey(prefs, content.key);
    }

    await _showLocalNotification(
      id: 9999,
      title: customTitle ?? (content?.title ?? '✨ Codex'),
      body: customBody ?? (content?.body ?? ''),
      payload: content?.payload ?? 'codex://home',
    );
  }

  static Future<void> _recordUsedTemplateKey(
      SharedPreferences prefs, String key) async {
    if (key.isEmpty) return;
    final prev = prefs.getStringList(_prefRecentKeys) ?? const <String>[];
    final next = <String>[key, ...prev.where((k) => k != key)];
    await prefs.setStringList(_prefRecentKeys, next.take(12).toList());
  }

  static String _routeToPayload(String route, {String? storyId}) {
    switch (route) {
      case 'story':
        return (storyId != null && storyId.isNotEmpty)
            ? 'codex://story/$storyId'
            : 'codex://home';
      case 'clubs':
        return 'codex://clubs';
      case 'discussion':
        return 'codex://discussion';
      case 'leaderboard':
        return 'codex://leaderboard';
      case 'quote_studio':
        return 'codex://quote-studio';
      case 'founding_author':
        return 'codex://founding-author';
      default:
        return 'codex://home';
    }
  }

  static Future<String> _resolveUserLanguage(SharedPreferences prefs) async {
    final savedCode = prefs.getString('codex.selectedLocale');
    if (savedCode != null && savedCode.trim().isNotEmpty) {
      return savedCode.trim().toLowerCase();
    }

    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final doc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (doc.exists) {
          final firestoreLang =
              (doc.data()?['language'] ?? doc.data()?['deviceLanguage'])
                  as String?;
          if (firestoreLang != null && firestoreLang.trim().isNotEmpty) {
            return firestoreLang.trim().toLowerCase();
          }
        }
      }
    } catch (_) {}

    try {
      final sysLang = ui.PlatformDispatcher.instance.locale.languageCode;
      if (sysLang.isNotEmpty) return sysLang.toLowerCase();
    } catch (_) {}

    return 'en';
  }

  static Future<_NotificationContent?> _selectSmartNotification(
    SharedPreferences prefs,
    DateTime now,
  ) async {
    final random = Random();
    final lastStoryId = prefs.getString(_prefLastStoryId);
    final lastStoryTitle = prefs.getString(_prefLastStoryTitle);
    final recentKeys =
        (prefs.getStringList(_prefRecentKeys) ?? const <String>[]).toSet();

    final langCode = await _resolveUserLanguage(prefs);
    final pack = SmartNotificationTranslations.getPack(langCode);

    int streak = 0;
    bool alreadyReadToday = false;
    bool isFoundingAuthor = false;
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final doc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (doc.exists) {
          final d = doc.data() ?? {};
          isFoundingAuthor = d['isFoundingAuthor'] == true;
          final rStreak = d['streaks']?['reading'] as Map<String, dynamic>?;
          streak = ((rStreak?['current'] ??
                      d['readingStreak'] ??
                      d['streak'] ??
                      0) as num)
              .toInt();
          final todayKey =
              '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
          final lastRead =
              (rStreak?['lastDate'] ?? d['lastReadingDate'] ?? '').toString();
          alreadyReadToday = lastRead == todayKey;
        }
      }
    } catch (_) {}

    // 1. Streak rescue (evening >= 20:00 if active streak is at risk; alternates 2 styles)
    if (streak > 0 && !alreadyReadToday && now.hour >= 20) {
      final streakOptions =
          pack.hooks.where((h) => h.window == 'streak').toList();
      final fresh =
          streakOptions.where((h) => !recentKeys.contains(h.key)).toList();
      final pool = fresh.isNotEmpty ? fresh : streakOptions;
      if (pool.isNotEmpty) {
        final picked = pool[random.nextInt(pool.length)];
        return _NotificationContent(
          key: picked.key,
          title: picked.title,
          body: picked.body,
          payload: _routeToPayload(picked.route),
        );
      }
    }

    // 2. Unfinished story cliffhanger (~35% chance if user has a recent story & not just sent)
    final lastWasResume = recentKeys.isNotEmpty &&
        (prefs.getStringList(_prefRecentKeys)?.firstOrNull ?? '')
            .startsWith('cliffhanger_resume');
    if (lastStoryTitle != null &&
        lastStoryTitle.isNotEmpty &&
        !lastWasResume &&
        random.nextInt(100) < 35) {
      final resumeOptions =
          pack.hooks.where((h) => h.window == 'resume').toList();
      final fresh =
          resumeOptions.where((h) => !recentKeys.contains(h.key)).toList();
      final pool = fresh.isNotEmpty ? fresh : resumeOptions;
      if (pool.isNotEmpty) {
        final picked = pool[random.nextInt(pool.length)];
        return _NotificationContent(
          key: picked.key,
          title: picked.title.replaceAll('{storyTitle}', lastStoryTitle),
          body: picked.body.replaceAll('{storyTitle}', lastStoryTitle),
          payload: _routeToPayload('story', storyId: lastStoryId),
        );
      }
    }

    // 3. Rich multi-category discovery pool (time, weekend & Founding Author aware, anti-repeat!)
    final isWeekend =
        now.weekday == DateTime.saturday || now.weekday == DateTime.sunday;
    final isEvening = now.hour >= 19;
    final isDaytime = now.hour >= 11 && now.hour <= 16;

    final eligible = pack.hooks.where((h) {
      if (h.window == 'resume' || h.window == 'streak') return false;
      if (h.window == 'weekend' && !isWeekend) return false;
      if (h.window == 'evening' && !isEvening) return false;
      if (h.window == 'day' && !isDaytime) return false;
      if (h.window == 'founding' && isFoundingAuthor) return false;
      return true;
    }).toList();

    final fresh = eligible.where((h) => !recentKeys.contains(h.key)).toList();
    final pool = fresh.isNotEmpty
        ? fresh
        : (eligible.isNotEmpty
            ? eligible
            : pack.hooks.where((h) => h.window == 'any').toList());

    final picked = pool[random.nextInt(pool.length)];
    return _NotificationContent(
      key: picked.key,
      title: picked.title,
      body: picked.body,
      payload: _routeToPayload(picked.route),
    );
  }

  static Future<void> _showLocalNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    await NotificationService.showLocalRetentionNotification(
      id: id,
      title: title,
      body: body,
      payload: payload,
    );
  }
}

class _NotificationContent {
  final String key;
  final String title;
  final String body;
  final String payload;

  const _NotificationContent({
    required this.key,
    required this.title,
    required this.body,
    required this.payload,
  });
}
