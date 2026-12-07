import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class BadgeHelper {
  /// Resolves true user XP by taking the max of top-level `xp` and `stats.xp`
  /// (eliminates historical mobile `stats.xp` vs web `xp` split-brain).
  static int resolveXp(Map<String, dynamic> userData, Map<String, dynamic> stats) {
    final topXp = (userData['xp'] as num?)?.toInt() ?? 0;
    final statsXp = (stats['xp'] as num?)?.toInt() ?? 0;
    return topXp > statsXp ? topXp : statsXp;
  }

  /// Resolves true Pioneer/Founder eligibility (`isFounder == true` OR `joinIndex` in 1..1000).
  static bool isFounderEligible(Map<String, dynamic> userData) {
    if (userData['isFounder'] == true) return true;
    final rawJoin = userData['joinIndex'];
    int? joinIdx;
    if (rawJoin is int) {
      joinIdx = rawJoin;
    } else if (rawJoin is num) {
      joinIdx = rawJoin.toInt();
    } else if (rawJoin is String) {
      joinIdx = int.tryParse(rawJoin);
    }
    return joinIdx != null && joinIdx > 0 && joinIdx <= 1000;
  }

  /// Computes distinct genres explored from `stats.genre_affinity` (count > 0)
  /// union `userData['read_genres_list']` — NEVER the inflated `stats.genre_count` click counter.
  static int countDistinctGenres(
    Map<String, dynamic> stats,
    Map<String, dynamic> userData,
  ) {
    final distinct = <String>{};
    final affinity = stats['genre_affinity'];
    if (affinity is Map) {
      affinity.forEach((k, v) {
        if (v is num && v > 0 && k.toString().trim().isNotEmpty) {
          distinct.add(k.toString().trim().toLowerCase());
        }
      });
    }
    final readGenres = userData['read_genres_list'];
    if (readGenres is List) {
      for (final g in readGenres) {
        final clean = g?.toString().trim().toLowerCase() ?? '';
        if (clean.isNotEmpty) distinct.add(clean);
      }
    }
    return distinct.length;
  }

  static Map<String, dynamic> createBadgeData({
    required String id,
    required String name,
    required String description,
    required IconData icon,
    required int currentValue,
    required List<int> thresholds,
  }) {
    final safeCurrent = currentValue < 0 ? 0 : currentValue;
    int level = 0;
    int nextTarget = thresholds[0];

    for (int i = 0; i < thresholds.length; i++) {
      if (safeCurrent >= thresholds[i]) {
        level = i + 1;
        if (i + 1 < thresholds.length) {
          nextTarget = thresholds[i + 1];
        } else {
          nextTarget = thresholds.last;
        }
      } else {
        nextTarget = thresholds[i];
        break;
      }
    }

    double progress;
    if (level == thresholds.length || safeCurrent >= thresholds.last) {
      progress = 1.0;
    } else {
      final int previousThreshold = level > 0 ? thresholds[level - 1] : 0;
      final int range = nextTarget - previousThreshold;
      final int currentInRange = safeCurrent - previousThreshold;
      progress = range > 0 ? (currentInRange / range).clamp(0.0, 1.0) : 0.0;
    }

    return {
      "id": id,
      "name": name,
      "description": description,
      "icon": icon,
      "level": level,
      "current": safeCurrent,
      "target": nextTarget,
      "progress": progress,
      "isMax": level == thresholds.length,
    };
  }

  static List<Map<String, dynamic>> calculateBadges(
    Map<String, dynamic> stats,
    AppLocalizations l10n,
    Map<String, dynamic> userData, {
    int? liveSavedLibraryCount,
    int? liveBooksReadCount,
    int? liveChaptersReadCount,
    int? liveWorksCount,
    int? liveWrittenWordsCount,
  }) {
    final int wordsRead = ((stats['words'] as num?)?.toInt() ?? 0).clamp(0, 1000000000);
    final int statsChapters = ((stats['chapters'] as num?)?.toInt() ?? 0).clamp(0, 1000000);
    final int chaptersRead = (liveChaptersReadCount != null && liveChaptersReadCount > statsChapters)
        ? liveChaptersReadCount
        : statsChapters;

    final int statsWorks = ((stats['works'] as num?)?.toInt() ?? 0).clamp(0, 100000);
    final int worksPublished = (liveWorksCount != null && liveWorksCount > statsWorks)
        ? liveWorksCount
        : statsWorks;

    final int statsWrittenWords = ((stats['written_words'] as num?)?.toInt() ?? 0).clamp(0, 1000000000);
    final int writtenWords = (liveWrittenWordsCount != null && liveWrittenWordsCount > statsWrittenWords)
        ? liveWrittenWordsCount
        : statsWrittenWords;

    final int currentStreak = ((stats['streak'] as num?)?.toInt() ?? 0).clamp(0, 100000);
    final int storedMaxStreak = ((stats['max_streak'] as num?)?.toInt() ?? 0).clamp(0, 100000);
    final int maxStreak = storedMaxStreak > currentStreak ? storedMaxStreak : currentStreak;

    final int statsLibraryCount = ((stats['library_count'] as num?)?.toInt() ?? 0).clamp(0, 100000);
    final int libraryCount = liveSavedLibraryCount ?? statsLibraryCount;

    final int statsBooks = ((stats['books'] as num?)?.toInt() ?? 0).clamp(0, 100000);
    final int booksRead = (liveBooksReadCount != null && liveBooksReadCount > statsBooks)
        ? liveBooksReadCount
        : statsBooks;

    final int distinctGenres = countDistinctGenres(stats, userData);
    final int totalReadMins =
        ((stats['total_read_minutes'] as num?)?.toDouble().round() ?? 0).clamp(0, 10000000);

    final int storedDaysActive = ((stats['days_active'] as num?)?.toInt() ?? 0).clamp(0, 100000);
    final int daysActive = [
      storedDaysActive,
      maxStreak,
      currentStreak,
      if (wordsRead > 0 || chaptersRead > 0) 1,
    ].reduce((a, b) => a > b ? a : b);

    final int totalSales = ((stats['total_sales'] as num?)?.toInt() ?? 0).clamp(0, 1000000);
    final int giftsSent = ((stats['gifts_sent'] as num?)?.toInt() ?? 0).clamp(0, 1000000);
    final int sharesCount = ((stats['shares_count'] as num?)?.toInt() ?? 0).clamp(0, 1000000);
    final bool isFounder = isFounderEligible(userData);

    return [
      createBadgeData(
        id: 'word_hunter',
        name: l10n.wordHunter,
        description: l10n.wordHunterDesc,
        icon: Icons.text_fields,
        currentValue: wordsRead,
        thresholds: [5000, 25000, 100000, 250000],
      ),
      createBadgeData(
        id: 'chapter_beast',
        name: l10n.chapterBeast,
        description: l10n.chapterBeastDesc,
        icon: Icons.layers,
        currentValue: chaptersRead,
        thresholds: [5, 20, 50, 150],
      ),
      createBadgeData(
        id: 'genre_traveler',
        name: l10n.genreTraveler,
        description: l10n.genreTravelerDesc,
        icon: Icons.explore,
        currentValue: distinctGenres,
        thresholds: [2, 4, 7, 12],
      ),
      createBadgeData(
        id: 'marathon_runner',
        name: l10n.marathonRunner,
        description: l10n.marathonRunnerDesc,
        icon: Icons.directions_run,
        currentValue: totalReadMins,
        thresholds: [60, 180, 600, 1500],
      ),
      createBadgeData(
        id: 'speed_reader',
        name: l10n.speedReader,
        description: l10n.speedReaderDesc,
        icon: Icons.shutter_speed,
        currentValue: booksRead,
        thresholds: [1, 5, 15, 30],
      ),
      createBadgeData(
        id: 'library_worm',
        name: l10n.libraryWorm,
        description: l10n.libraryWormDesc,
        icon: Icons.menu_book,
        currentValue: libraryCount,
        thresholds: [3, 10, 25, 50],
      ),
      createBadgeData(
        id: 'loyal_reader',
        name: l10n.loyalReader,
        description: l10n.loyalReaderDesc,
        icon: Icons.favorite,
        currentValue: daysActive,
        thresholds: [7, 30, 90, 180],
      ),
      createBadgeData(
        id: 'consistency_king',
        name: l10n.consistencyKing,
        description: l10n.consistencyKingDesc,
        icon: Icons.calendar_today,
        currentValue: maxStreak,
        thresholds: [7, 14, 30, 60],
      ),
      createBadgeData(
        id: 'best_seller',
        name: l10n.bestSeller,
        description: l10n.bestSellerDesc,
        icon: Icons.monetization_on,
        currentValue: totalSales,
        thresholds: [1, 10, 50, 100],
      ),
      createBadgeData(
        id: 'lord_of_words',
        name: l10n.lordOfWords,
        description: l10n.lordOfWordsDesc,
        icon: Icons.history_edu,
        currentValue: writtenWords,
        thresholds: [5000, 25000, 100000, 250000],
      ),
      createBadgeData(
        id: 'first_step',
        name: l10n.firstStep,
        description: l10n.firstStepDesc,
        icon: Icons.flag,
        currentValue: worksPublished,
        thresholds: [1, 2, 5, 10],
      ),
      createBadgeData(
        id: 'sharer',
        name: l10n.sharer,
        description: l10n.sharerDesc,
        icon: Icons.share,
        currentValue: sharesCount,
        thresholds: [1, 5, 15, 40],
      ),
      createBadgeData(
        id: 'patron',
        name: l10n.patron,
        description: l10n.patronDesc,
        icon: Icons.card_giftcard,
        currentValue: giftsSent,
        thresholds: [1, 5, 10, 50],
      ),
      {
        "id": "founder",
        "name": l10n.founder,
        "description": l10n.founderDesc,
        "icon": Icons.verified_user,
        "level": isFounder ? 4 : 0,
        "current": isFounder ? 1 : 0,
        "target": 1,
        "progress": isFounder ? 1.0 : 0.0,
        "isMax": isFounder,
      }
    ];
  }

  static Color getBorderColor(int level) {
    switch (level) {
      case 1:
        return const Color(0xFFCD7F32);
      case 2:
        return const Color(0xFFC0C0C0);
      case 3:
        return const Color(0xFFFFD700);
      case 4:
        return const Color(0xFF00E5FF);
      default:
        return Colors.grey.withValues(alpha: 0.3);
    }
  }

  static String getLevelName(int level, AppLocalizations l10n) {
    switch (level) {
      case 1:
        return l10n.webTierBronze;
      case 2:
        return l10n.silver;
      case 3:
        return l10n.webTierGold;
      case 4:
        return l10n.tierDiamond.toUpperCase();
      default:
        return l10n.locked;
    }
  }
}
