import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'home_widget_service.dart';

/// Tracks active reading time and manages reader streaks and daily reading goals.
class ReadingActivityService {
  ReadingActivityService._();
  static final ReadingActivityService instance = ReadingActivityService._();

  Timer? _sessionTimer;
  DateTime? _lastTick;
  String? _activeStoryId;
  String? _activeChapterId;
  String? get activeStoryId => _activeStoryId;
  String? get activeChapterId => _activeChapterId;
  int _sessionSeconds = 0;
  bool _isFlushing = false;

  static const int targetMinutes = 25;
  static const int _periodicFlushSeconds = 300; // Flush at most every 5 minutes

  /// Start tracking a reading session
  void startReadingSession({required String storyId, required String chapterId}) {
    stopReadingSession();
    _activeStoryId = storyId;
    _activeChapterId = chapterId;
    _lastTick = DateTime.now();
    _sessionSeconds = 0;

    // Tick every 30 seconds to accumulate active reading time
    _sessionTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _onTick();
    });
  }

  /// Stop current reading session and persist any remaining reading time
  Future<void> stopReadingSession() async {
    _sessionTimer?.cancel();
    _sessionTimer = null;
    if (_sessionSeconds >= 30) {
      await _flushReadingTime(isSessionEnd: true);
    }
    _activeStoryId = null;
    _activeChapterId = null;
    _sessionSeconds = 0;
  }

  void _onTick() {
    final now = DateTime.now();
    final elapsed = now.difference(_lastTick ?? now).inSeconds;
    _lastTick = now;

    // Ignore idle/background sleep jumps
    if (elapsed > 0 && elapsed < 90) {
      _sessionSeconds += elapsed;
    }

    if (_sessionSeconds >= _periodicFlushSeconds) {
      _flushReadingTime();
    }
  }

  String _dateKey(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }

  Future<void> _flushReadingTime({bool isSessionEnd = false}) async {
    if (_isFlushing) return;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final int wholeMinutes = _sessionSeconds ~/ 60;
    final int minutesToAdd =
        (isSessionEnd && wholeMinutes == 0 && _sessionSeconds >= 30)
            ? 1
            : wholeMinutes;

    if (minutesToAdd <= 0) return;

    final int secondsToConsume =
        wholeMinutes > 0 ? wholeMinutes * 60 : _sessionSeconds;

    _isFlushing = true;
    final today = _dateKey(DateTime.now());
    final userRef = FirebaseFirestore.instance.collection('users').doc(uid);

    try {
      await FirebaseFirestore.instance.runTransaction((tx) async {
        final snap = await tx.get(userRef);
        if (!snap.exists) return;

        final data = snap.data() ?? {};
        final lastDate = data['lastReadingDate'] as String?;
        final currentStreak =
            (data['readingStreak'] ?? data['streak'] as num?)?.toInt() ?? 0;
        final currentTodayMinutes = (lastDate == today)
            ? ((data['dailyReadingMinutes'] ?? data['todayMinutes'] as num?)
                    ?.toInt() ??
                0)
            : 0;

        final newTodayMinutes = currentTodayMinutes + minutesToAdd;

        final yesterday =
            _dateKey(DateTime.now().subtract(const Duration(days: 1)));
        int newStreak = currentStreak;
        if (lastDate == today) {
          newStreak = currentStreak > 0 ? currentStreak : 1;
        } else if (lastDate == yesterday) {
          newStreak = currentStreak + 1;
        } else {
          newStreak = 1;
        }

        tx.update(userRef, {
          'dailyReadingMinutes': newTodayMinutes,
          'todayMinutes': newTodayMinutes,
          'readingStreak': newStreak,
          'streak': newStreak,
          'lastReadingDate': today,
          'lastReadingAt': FieldValue.serverTimestamp(),
        });

        final dayRef = userRef.collection('reading_days').doc(today);
        tx.set(dayRef, {
          'date': today,
          'minutes': FieldValue.increment(minutesToAdd),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      });

      // Only consume seconds after Firestore transaction succeeds
      _sessionSeconds = (_sessionSeconds - secondsToConsume).clamp(0, 86400);

      // HomeWidgetService enforces its own 5-minute update throttle
      await HomeWidgetService.instance.updateWidgetData();
    } catch (e) {
      debugPrint('ReadingActivityService._flushReadingTime error: $e');
    } finally {
      _isFlushing = false;
    }
  }

  /// Manual refresh for widget and UI
  Future<void> syncStats() async {
    await HomeWidgetService.instance.updateWidgetData(force: true);
  }
}
