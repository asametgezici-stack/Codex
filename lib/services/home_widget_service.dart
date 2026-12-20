import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'user_session_stream.dart';

/// Manages syncing data to Android and iOS home screen widgets.
class HomeWidgetService {
  HomeWidgetService._();
  static final HomeWidgetService instance = HomeWidgetService._();

  static const String appGroupId = 'group.com.codex.story.official';
  static const String androidWidgetName = 'CodexContinueWidgetProvider';
  static const String iOSWidgetName = 'CodexContinueWidget';

  bool _initialized = false;
  DateTime? _lastUpdateAt;
  static const Duration _minUpdateInterval = Duration(minutes: 5);

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    try {
      await HomeWidget.setAppGroupId(appGroupId);
      _initialized = true;
    } catch (e) {
      debugPrint('HomeWidgetService.initialize error: $e');
    }
  }

  /// Updates all widget data with current streak and latest read chapter,
  /// throttled to avoid redundant Firestore reads unless [force] is true.
  Future<void> updateWidgetData({bool force = false}) async {
    if (kIsWeb) return;
    if (!force &&
        _lastUpdateAt != null &&
        DateTime.now().difference(_lastUpdateAt!) < _minUpdateInterval) {
      return;
    }
    await initialize();

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      await _clearWidget();
      return;
    }

    try {
      _lastUpdateAt = DateTime.now();

      // 1. Reuse active session user cache if available
      Map<String, dynamic> userData = {};
      final cached = UserSessionStream.instance.latestData;
      if (cached != null && UserSessionStream.instance.activeUid == uid) {
        userData = cached;
      } else {
        final userDoc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        userData = userDoc.data() ?? {};
      }

      final streaksMap = userData['streaks'] as Map<String, dynamic>?;
      final readingStreakMap = streaksMap?['reading'] as Map<String, dynamic>?;
      final statsMap = userData['stats'] as Map<String, dynamic>?;
      final streak = ((readingStreakMap?['current'] ??
                  userData['readingStreak'] ??
                  statsMap?['streak'] ??
                  userData['streak'] ??
                  0) as num)
              .toInt();
      final todayMinutes = ((userData['dailyReadingMinutes'] ??
                  userData['todayMinutes'] ??
                  0) as num)
              .toInt();
      final targetMinutes =
          ((statsMap?['dailyTargetMinutes'] ?? 25) as num).toInt().clamp(5, 300);

      // 2. Fetch last read story from library
      final librarySnap = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .limit(1)
          .get();

      String storyId = '';
      String chapterId = '';
      String storyTitle = '';
      String chapterTitle = '';
      String coverUrl = '';
      int progressPercent = 0;

      if (librarySnap.docs.isNotEmpty) {
        final libData = librarySnap.docs.first.data();
        storyId = libData['storyId'] as String? ?? librarySnap.docs.first.id;
        chapterId = libData['lastChapterId'] as String? ?? '';
        storyTitle = libData['title'] as String? ?? '';
        chapterTitle = libData['lastChapterTitle'] as String? ?? '';
        coverUrl = libData['coverUrl'] as String? ?? '';

        final readChapters = (libData['readChapters'] as List?)?.length ?? 0;
        final totalChapters = (libData['totalChapters'] as num?)?.toInt() ?? 0;
        if (totalChapters > 0) {
          progressPercent =
              ((readChapters / totalChapters) * 100).clamp(0, 100).toInt();
        } else {
          progressPercent = (libData['progress'] != null)
              ? ((libData['progress'] as num) * 100).clamp(0, 100).toInt()
              : 0;
        }
      }

      await HomeWidget.saveWidgetData<int>('streak', streak);
      await HomeWidget.saveWidgetData<int>('todayMinutes', todayMinutes);
      await HomeWidget.saveWidgetData<int>('targetMinutes', targetMinutes);
      await HomeWidget.saveWidgetData<String>('storyId', storyId);
      await HomeWidget.saveWidgetData<String>('chapterId', chapterId);
      await HomeWidget.saveWidgetData<String>('storyTitle', storyTitle);
      await HomeWidget.saveWidgetData<String>('chapterTitle', chapterTitle);
      await HomeWidget.saveWidgetData<String>('coverUrl', coverUrl);
      await HomeWidget.saveWidgetData<int>('progress', progressPercent);

      final deepLink = storyId.isNotEmpty && chapterId.isNotEmpty
          ? 'codexapp://read/$storyId/$chapterId'
          : 'codexapp://home';
      await HomeWidget.saveWidgetData<String>('deepLink', deepLink);

      await HomeWidget.updateWidget(
        name: androidWidgetName,
        iOSName: iOSWidgetName,
      );
    } catch (e) {
      debugPrint('HomeWidgetService.updateWidgetData error: $e');
    }
  }

  Future<void> _clearWidget() async {
    try {
      await HomeWidget.saveWidgetData<int>('streak', 0);
      await HomeWidget.saveWidgetData<int>('todayMinutes', 0);
      await HomeWidget.saveWidgetData<String>('storyId', '');
      await HomeWidget.saveWidgetData<String>('chapterId', '');
      await HomeWidget.saveWidgetData<String>('storyTitle', '');
      await HomeWidget.saveWidgetData<String>('chapterTitle', '');
      await HomeWidget.saveWidgetData<String>('deepLink', 'codexapp://home');
      await HomeWidget.updateWidget(
        name: androidWidgetName,
        iOSName: iOSWidgetName,
      );
    } catch (_) {}
  }
}
