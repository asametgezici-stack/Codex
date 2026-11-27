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

  static const int targetMinutes = 25;

  /// Start tracking a reading session
  void startReadingSession({required String storyId, required String chapterId}) {
    stopReadingSession(); // Cancel any existing session first
    _activeStoryId = storyId;
    _activeChapterId = chapterId;
    _lastTick = DateTime.now();
    _sessionSeconds = 0;

    // Tick every 15 seconds to accumulate active seconds
    _sessionTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      _onTick();
    });
  }

  /// Stop current reading session and persist any remaining reading time
  Future<void> stopReadingSession() async {
    _sessionTimer?.cancel();
    _sessionTimer = null;
    if (_sessionSeconds >= 15) {
      await _flushReadingTime();
    }
    _activeStoryId = null;
    _activeChapterId = null;
    _sessionSeconds = 0;
  }

  void _onTick() {
    final now = DateTime.now();
    final elapsed = now.difference(_lastTick ?? now).inSeconds;
    _lastTick = now;

    // Only count realistic reading time (clamp if phone was sleeping)
    if (elapsed > 0 && elapsed < 60) {
      _sessionSeconds += elapsed;
    }

    // Flush every full minute (60 seconds)
    if (_sessionSeconds >= 60) {
      _flushReadingTime();
    }
  }

  String _dateKey(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }

  Future<void> _flushReadingTime() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _sessionSeconds < 15) return;

    final minutesToAdd = (_sessionSeconds / 60.0).ceil();
    _sessionSeconds = 0;

    final today = _dateKey(DateTime.now());
    final userRef = FirebaseFirestore.instance.collection('users').doc(uid);

    try {
      await FirebaseFirestore.instance.runTransaction((tx) async {
        final snap = await tx.get(userRef);
        if (!snap.exists) return;

        final data = snap.data() ?? {};
        final lastDate = data['lastReadingDate'] as String?;
        final currentStreak = (data['readingStreak'] ?? data['streak'] as num?)?.toInt() ?? 0;
        final currentTodayMinutes = (lastDate == today)
            ? ((data['dailyReadingMinutes'] ?? data['todayMinutes'] as num?)?.toInt() ?? 0)
            : 0;

        final newTodayMinutes = currentTodayMinutes + minutesToAdd;

        final yesterday = _dateKey(DateTime.now().subtract(const Duration(days: 1)));
        int newStreak = currentStreak;
        if (lastDate == today) {
          // Same day, streak already preserved
          newStreak = currentStreak > 0 ? currentStreak : 1;
        } else if (lastDate == yesterday) {
          // Consecutive reading day
          newStreak = currentStreak + 1;
        } else {
          // Streak broken or starting fresh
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

        // Also record daily log in reading_days subcollection for history/heatmap
        final dayRef = userRef.collection('reading_days').doc(today);
        tx.set(dayRef, {
          'date': today,
          'minutes': FieldValue.increment(minutesToAdd),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      });

      // Update home screen widget
      await HomeWidgetService.instance.updateWidgetData();
    } catch (e) {
      debugPrint('ReadingActivityService._flushReadingTime error: $e');
    }
  }

  /// Manual refresh for widget and UI
  Future<void> syncStats() async {
    await HomeWidgetService.instance.updateWidgetData();
  }
}
