import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Service for managing writing streaks (Duolingo-style)
class StreakService {
  static final StreakService _instance = StreakService._();
  factory StreakService() => _instance;
  StreakService._();

  final _firestore = FirebaseFirestore.instance;

  /// Record today's writing activity
  Future<void> recordWritingDay({required int wordsWritten}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || wordsWritten <= 0) return;

    final today = _dateKey(DateTime.now());
    final dayRef = _firestore
        .collection('users')
        .doc(uid)
        .collection('writing_days')
        .doc(today);

    try {
      await _firestore.runTransaction((tx) async {
        final dayDoc = await tx.get(dayRef);
        
        if (dayDoc.exists) {
          // Update existing day
          tx.update(dayRef, {
            'words': FieldValue.increment(wordsWritten),
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        } else {
          // New day entry
          tx.set(dayRef, {
            'date': today,
            'words': wordsWritten,
            'createdAt': FieldValue.serverTimestamp(),
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        }

        // Update streak in user stats
        final userRef = _firestore.collection('users').doc(uid);
        final userDoc = await tx.get(userRef);
        if (userDoc.exists) {
          final stats = (userDoc.data()?['stats'] as Map<String, dynamic>?) ?? {};
          final lastWriteDate = stats['last_write_date'] as String?;
          final currentStreak = (stats['streak'] as num?)?.toInt() ?? 0;
          final maxStreak = (stats['max_streak'] as num?)?.toInt() ?? 0;
          
          final yesterday = _dateKey(DateTime.now().subtract(const Duration(days: 1)));
          
          int newStreak;
          if (lastWriteDate == today) {
            newStreak = currentStreak; // Same day, no change
          } else if (lastWriteDate == yesterday) {
            newStreak = currentStreak + 1; // Consecutive day
          } else {
            newStreak = 1; // Streak broken, start fresh
          }
          
          tx.update(userRef, {
            'stats.streak': newStreak,
            'stats.max_streak': newStreak > maxStreak ? newStreak : maxStreak,
            'stats.last_write_date': today,
            'stats.written_words': FieldValue.increment(wordsWritten),
          });
        }
      });
    } catch (e) {
      debugPrint('StreakService error: $e');
    }
  }

  /// Get writing days for heatmap calendar (last N days)
  Future<Map<String, int>> getWritingDays({int days = 365}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return {};

    final startDate = DateTime.now().subtract(Duration(days: days));
    final startKey = _dateKey(startDate);

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('writing_days')
          .where('date', isGreaterThanOrEqualTo: startKey)
          .orderBy('date')
          .get();

      final result = <String, int>{};
      for (final doc in snapshot.docs) {
        final data = doc.data();
        result[data['date'] as String] = (data['words'] as num?)?.toInt() ?? 0;
      }
      return result;
    } catch (e) {
      debugPrint('StreakService getWritingDays error: $e');
      return {};
    }
  }

  /// Rescue a frozen streak using coins
  Future<bool> rescueStreak({int coinCost = 10}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    try {
      return await _firestore.runTransaction((tx) async {
        final userRef = _firestore.collection('users').doc(uid);
        final userDoc = await tx.get(userRef);
        if (!userDoc.exists) return false;

        final data = userDoc.data()!;
        final coins = (data['codexCoins'] as num?)?.toInt() ?? 0;
        if (coins < coinCost) return false;

        final stats = (data['stats'] as Map<String, dynamic>?) ?? {};
        final currentStreak = (stats['streak'] as num?)?.toInt() ?? 0;

        // Deduct coins and restore streak
        tx.update(userRef, {
          'codexCoins': coins - coinCost,
          'stats.streak': currentStreak,
          'stats.last_write_date': _dateKey(DateTime.now()),
          'stats.streak_rescued': FieldValue.increment(1),
        });

        // Record the rescue day
        final today = _dateKey(DateTime.now());
        final dayRef = userRef.collection('writing_days').doc(today);
        tx.set(dayRef, {
          'date': today,
          'words': 0,
          'rescued': true,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        return true;
      });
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
