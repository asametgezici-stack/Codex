import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'user_session_stream.dart';

/// XP actions and their point values
enum XpAction {
  readChapter(10),
  finishStory(50),
  writeComment(5),
  likeStory(2),
  publishChapter(30),
  dailyLogin(5),
  shareStory(8),
  completeChallenge(100),
  writingStreak7(75),
  writingStreak30(200),
  focusReading(25);

  final int points;
  const XpAction(this.points);
}

/// Reader level thresholds
class ReaderLevel {
  final int level;
  final String name;
  final String nameTr;
  final String framePath; // asset or icon identifier
  final int requiredXp;
  final int color; // hex color for the frame

  const ReaderLevel({
    required this.level,
    required this.name,
    required this.nameTr,
    required this.framePath,
    required this.requiredXp,
    required this.color,
  });

  /// All defined levels
  static const List<ReaderLevel> levels = [
    ReaderLevel(level: 1, name: 'Novice', nameTr: 'Çaylak', framePath: 'novice', requiredXp: 0, color: 0xFF9E9E9E),
    ReaderLevel(level: 2, name: 'Reader', nameTr: 'Okuyucu', framePath: 'reader', requiredXp: 100, color: 0xFF8D6E63),
    ReaderLevel(level: 3, name: 'Bookworm', nameTr: 'Kitap Kurdu', framePath: 'bookworm', requiredXp: 500, color: 0xFF66BB6A),
    ReaderLevel(level: 4, name: 'Scholar', nameTr: 'Bilgin', framePath: 'scholar', requiredXp: 1500, color: 0xFF42A5F5),
    ReaderLevel(level: 5, name: 'Silver', nameTr: 'Gümüş', framePath: 'silver', requiredXp: 3000, color: 0xFFB0BEC5),
    ReaderLevel(level: 6, name: 'Gold', nameTr: 'Altın', framePath: 'gold', requiredXp: 6000, color: 0xFFFFD54F),
    ReaderLevel(level: 7, name: 'Platinum', nameTr: 'Platin', framePath: 'platinum', requiredXp: 12000, color: 0xFF80DEEA),
    ReaderLevel(level: 8, name: 'Diamond', nameTr: 'Elmas', framePath: 'diamond', requiredXp: 25000, color: 0xFFB388FF),
    ReaderLevel(level: 9, name: 'Legend', nameTr: 'Efsane', framePath: 'legend', requiredXp: 50000, color: 0xFFFF8A65),
    ReaderLevel(level: 10, name: 'Mythic', nameTr: 'Mitik', framePath: 'mythic', requiredXp: 100000, color: 0xFFE040FB),
  ];

  /// Get level for a given XP total
  static ReaderLevel fromXp(int xp) {
    ReaderLevel result = levels.first;
    for (final level in levels) {
      if (xp >= level.requiredXp) {
        result = level;
      } else {
        break;
      }
    }
    return result;
  }

  /// Get next level (null if max)
  static ReaderLevel? nextLevel(int xp) {
    final current = fromXp(xp);
    final idx = levels.indexOf(current);
    if (idx < levels.length - 1) return levels[idx + 1];
    return null;
  }

  /// Localized display name for the current app locale
  String localizedName(AppLocalizations l10n) {
    switch (level) {
      case 1:
        return l10n.readerLevelNovice;
      case 2:
        return l10n.readerLevelReader;
      case 3:
        return l10n.readerLevelBookworm;
      case 4:
        return l10n.readerLevelScholar;
      case 5:
        return l10n.readerLevelSilver;
      case 6:
        return l10n.readerLevelGold;
      case 7:
        return l10n.readerLevelPlatinum;
      case 8:
        return l10n.readerLevelDiamond;
      case 9:
        return l10n.readerLevelLegend;
      case 10:
        return l10n.readerLevelMythic;
      default:
        return name;
    }
  }

  /// Progress to next level (0.0 - 1.0)
  static double progressToNext(int xp) {
    final current = fromXp(xp);
    final next = nextLevel(xp);
    if (next == null) return 1.0;
    final range = next.requiredXp - current.requiredXp;
    if (range <= 0) return 1.0;
    return ((xp - current.requiredXp) / range).clamp(0.0, 1.0);
  }
}

/// Service for managing reader XP and levels
class XpService {
  static final XpService _instance = XpService._();
  factory XpService() => _instance;
  XpService._();

  final _firestore = FirebaseFirestore.instance;

  /// Award XP for an action
  Future<XpResult?> awardXp(XpAction action) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    try {
      final userRef = _firestore.collection('users').doc(uid);

      // Transaction: only update the user stats (atomic read-modify-write)
      final result = await _firestore.runTransaction((tx) async {
        final userDoc = await tx.get(userRef);
        if (!userDoc.exists) return null;

        final data = userDoc.data()!;
        final stats = (data['stats'] as Map<String, dynamic>?) ?? {};
        final statsXp = ((stats['xp'] as num?) ?? 0).toInt();
        final topXp = ((data['xp'] as num?) ?? 0).toInt();
        final currentXp = statsXp > topXp ? statsXp : topXp;
        final newXp = currentXp + action.points;

        final oldLevel = ReaderLevel.fromXp(currentXp);
        final newLevel = ReaderLevel.fromXp(newXp);
        final leveledUp = newLevel.level > oldLevel.level;

        tx.update(userRef, {
          'xp': newXp,
          'stats.xp': newXp,
          'stats.level': newLevel.level,
          'stats.levelName': newLevel.name,
        });

        return XpResult(
          pointsEarned: action.points,
          totalXp: newXp,
          currentLevel: newLevel,
          leveledUp: leveledUp,
          previousLevel: leveledUp ? oldLevel : null,
        );
      });

      // Record XP history outside the transaction (non-critical, best-effort)
      if (result != null) {
        userRef.collection('xp_history').add({
          'action': action.name,
          'points': action.points,
          'totalXp': result.totalXp,
          'level': result.currentLevel.level,
          'timestamp': FieldValue.serverTimestamp(),
        }).then<void>(
          (_) {},
          onError: (e) => debugPrint('XP history write failed: $e'),
        );
      }

      return result;
    } catch (e) {
      debugPrint('XpService.awardXp error: $e');
      return null;
    }
  }

  /// Get current user's XP info (reuses cached session data when available)
  Future<XpInfo?> getCurrentXpInfo() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    try {
      final cachedData = UserSessionStream.instance.latestData;
      if (cachedData != null && UserSessionStream.instance.activeUid == uid) {
        final stats = (cachedData['stats'] as Map<String, dynamic>?) ?? {};
        final sXp = ((stats['xp'] as num?) ?? 0).toInt();
        final tXp = ((cachedData['xp'] as num?) ?? 0).toInt();
        final xp = sXp > tXp ? sXp : tXp;
        return XpInfo(
          totalXp: xp,
          level: ReaderLevel.fromXp(xp),
          nextLevel: ReaderLevel.nextLevel(xp),
          progress: ReaderLevel.progressToNext(xp),
        );
      }

      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) return null;

      final data = doc.data()!;
      final stats = (data['stats'] as Map<String, dynamic>?) ?? {};
      final sXp = ((stats['xp'] as num?) ?? 0).toInt();
      final tXp = ((data['xp'] as num?) ?? 0).toInt();
      final xp = sXp > tXp ? sXp : tXp;

      return XpInfo(
        totalXp: xp,
        level: ReaderLevel.fromXp(xp),
        nextLevel: ReaderLevel.nextLevel(xp),
        progress: ReaderLevel.progressToNext(xp),
      );
    } catch (e) {
      debugPrint('XpService.getCurrentXpInfo error: $e');
      return null;
    }
  }

  /// Stream XP updates in real-time via shared session listener
  Stream<XpInfo?> streamXpInfo(String userId) {
    return UserSessionStream.instance.streamFor(userId).map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      final data = doc.data()!;
      final stats = (data['stats'] as Map<String, dynamic>?) ?? {};
      final sXp = ((stats['xp'] as num?) ?? 0).toInt();
      final tXp = ((data['xp'] as num?) ?? 0).toInt();
      final xp = sXp > tXp ? sXp : tXp;
      return XpInfo(
        totalXp: xp,
        level: ReaderLevel.fromXp(xp),
        nextLevel: ReaderLevel.nextLevel(xp),
        progress: ReaderLevel.progressToNext(xp),
      );
    });
  }
}

/// Result of awarding XP
class XpResult {
  final int pointsEarned;
  final int totalXp;
  final ReaderLevel currentLevel;
  final bool leveledUp;
  final ReaderLevel? previousLevel;

  const XpResult({
    required this.pointsEarned,
    required this.totalXp,
    required this.currentLevel,
    required this.leveledUp,
    this.previousLevel,
  });
}

/// Current XP state
class XpInfo {
  final int totalXp;
  final ReaderLevel level;
  final ReaderLevel? nextLevel;
  final double progress; // 0.0 - 1.0 to next level

  const XpInfo({
    required this.totalXp,
    required this.level,
    this.nextLevel,
    required this.progress,
  });
}
