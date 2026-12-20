import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Service for managing writing streaks (Duolingo-style)
class StreakService {
  static final StreakService _instance = StreakService._();
  factory StreakService() => _instance;
  StreakService._();

  final _firestore = FirebaseFirestore.instance;

  /// Record today's writing activity via server-validated Cloud Function
  Future<void> recordWritingDay({required int wordsWritten}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || wordsWritten <= 0) return;

    final today = _dateKey(DateTime.now());
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('recordWritingProgress')
          .call({
        'wordDelta': wordsWritten.clamp(1, 50000),
        'dateKey': today,
      });
    } catch (e) {
      debugPrint('StreakService error: $e');
    }
  }

  /// Get writing days for heatmap calendar (last N days, bounded)
  Future<Map<String, int>> getWritingDays({int days = 118}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return {};

    final cappedDays = days.clamp(7, 366);
    final startDate = DateTime.now().subtract(Duration(days: cappedDays));
    final startKey = _dateKey(startDate);

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('writing_days')
          .where('date', isGreaterThanOrEqualTo: startKey)
          .orderBy('date')
          .limit(cappedDays + 2)
          .get();

      final result = <String, int>{};
      for (final doc in snapshot.docs) {
        final data = doc.data();
        final k = (data['date'] ?? doc.id).toString();
        result[k] = (data['words'] as num?)?.toInt() ?? 0;
      }
      return result;
    } catch (e) {
      debugPrint('StreakService getWritingDays error: $e');
      return {};
    }
  }

  /// Rescue a frozen streak using coins (server-validated Cloud Function)
  Future<bool> rescueStreak({int coinCost = 10, String streakType = 'writing'}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    try {
      final today = _dateKey(DateTime.now());
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('rescueWritingStreak')
          .call({
        'dateKey': today,
        'streakType': streakType,
      });
      final data = res.data as Map?;
      return data?['success'] == true;
    } catch (e) {
      debugPrint('StreakService rescueStreak error: $e');
      return false;
    }
  }

  /// Get current streak info
  Future<StreakInfo> getStreakInfo() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return StreakInfo.empty;

    try {
      final userDoc = await _firestore.collection('users').doc(uid).get();
      if (!userDoc.exists) return StreakInfo.empty;

      final stats = (userDoc.data()?['stats'] as Map<String, dynamic>?) ?? {};
      return StreakInfo(
        currentStreak: (stats['streak'] as num?)?.toInt() ?? 0,
        maxStreak: (stats['max_streak'] as num?)?.toInt() ?? 0,
        lastWriteDate: stats['last_write_date'] as String?,
        totalWrittenWords: (stats['written_words'] as num?)?.toInt() ?? 0,
        dailyGoal: (stats['daily_goal'] as num?)?.toInt() ?? 200,
      );
    } catch (e) {
      return StreakInfo.empty;
    }
  }

  /// Check if streak is at risk (no writing today and yesterday was active)
  Future<bool> isStreakAtRisk() async {
    final info = await getStreakInfo();
    if (info.currentStreak == 0) return false;
    
    final today = _dateKey(DateTime.now());
    return info.lastWriteDate != today && info.currentStreak > 0;
  }

  String _dateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

class StreakInfo {
  final int currentStreak;
  final int maxStreak;
  final String? lastWriteDate;
  final int totalWrittenWords;
  final int dailyGoal;

  const StreakInfo({
    required this.currentStreak,
    required this.maxStreak,
    this.lastWriteDate,
    required this.totalWrittenWords,
    required this.dailyGoal,
  });

  static const empty = StreakInfo(
    currentStreak: 0, maxStreak: 0, totalWrittenWords: 0, dailyGoal: 200,
  );

  bool get isActiveToday {
    if (lastWriteDate == null) return false;
    final now = DateTime.now();
    final today = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    return lastWriteDate == today;
  }
}
