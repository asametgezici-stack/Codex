import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class BadgeHelper {
  static Map<String, dynamic> createBadgeData({
    required String name,
    required String description,
    required IconData icon,
    required int currentValue,
    required List<int> thresholds,
  }) {
    int level = 0;
    int nextTarget = thresholds[0];

    for (int i = 0; i < thresholds.length; i++) {
      if (currentValue >= thresholds[i]) {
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
    if (level == thresholds.length || currentValue >= thresholds.last) {
      progress = 1.0;
    } else {
      int previousThreshold = level > 0 ? thresholds[level - 1] : 0;
      int range = nextTarget - previousThreshold;
      int currentInRange = currentValue - previousThreshold;
      progress = (currentInRange / range).clamp(0.0, 1.0);
    }

    return {
      "name": name,
      "description": description,
      "icon": icon,
      "level": level,
      "current": currentValue,
      "target": nextTarget,
      "progress": progress,
      "isMax": level == thresholds.length,
    };
  }

  static List<Map<String, dynamic>> calculateBadges(
    Map<String, dynamic> stats,
    AppLocalizations l10n,
    Map<String, dynamic> userData,
  ) {
    int wordsRead = (stats['words'] as num?)?.toInt() ?? 0;
    int chaptersRead = (stats['chapters'] as num?)?.toInt() ?? 0;
    int worksPublished = (stats['works'] as num?)?.toInt() ?? 0;
    int writtenWords = (stats['written_words'] as num?)?.toInt() ?? 0;
    int followerCount = (userData['followerCount'] as num?)?.toInt() ??
        (stats['followers'] as num?)?.toInt() ??
        0;
    int currentStreak = (stats['streak'] as num?)?.toInt() ?? 0;
    int libraryCount = (stats['library_count'] as num?)?.toInt() ?? 0;

    int genreCount = (stats['genre_count'] as num?)?.toInt() ?? 0;
    int totalReadMins = (stats['total_read_minutes'] as num?)?.toInt() ?? 0;
    int daysActive = (stats['days_active'] as num?)?.toInt() ?? 0;
    int maxStreak = (stats['max_streak'] as num?)?.toInt() ?? currentStreak;
    int totalSales = (stats['total_sales'] as num?)?.toInt() ?? 0;
    int giftsSent = (stats['gifts_sent'] as num?)?.toInt() ?? 0;
    int sharesCount = (stats['shares_count'] as num?)?.toInt() ?? 0;
    bool isFounder = userData['isFounder'] ?? false;

    return [
      createBadgeData(
        name: l10n.wordHunter,
        description: l10n.wordHunterDesc,
        icon: Icons.text_fields,
        currentValue: wordsRead,
        thresholds: [5000, 25000, 50000, 100000],
      ),
      createBadgeData(
        name: l10n.chapterBeast,
        description: l10n.chapterBeastDesc,
        icon: Icons.layers,
        currentValue: chaptersRead,
        thresholds: [5, 20, 50, 100],
      ),
      createBadgeData(
        name: l10n.genreTraveler,
        description: l10n.genreTravelerDesc,
        icon: Icons.explore,
        currentValue: genreCount,
        thresholds: [3, 5, 10, 15],
      ),
      createBadgeData(
        name: l10n.marathonRunner,
        description: l10n.marathonRunnerDesc,
        icon: Icons.directions_run,
        currentValue: totalReadMins,
        thresholds: [60, 300, 600, 1000],
      ),
      createBadgeData(
        name: l10n.speedReader,
        description: l10n.speedReaderDesc,
        icon: Icons.shutter_speed,
        currentValue: wordsRead,
        thresholds: [10000, 50000, 100000, 500000],
      ),
      createBadgeData(
        name: l10n.libraryWorm,
        description: l10n.libraryWormDesc,
        icon: Icons.menu_book,
        currentValue: libraryCount,
        thresholds: [10, 50, 100, 200],
      ),
      createBadgeData(
        name: l10n.loyalReader,
        description: l10n.loyalReaderDesc,
        icon: Icons.favorite,
        currentValue: daysActive,
        thresholds: [30, 90, 180, 365],
      ),
      createBadgeData(
        name: l10n.consistencyKing,
        description: l10n.consistencyKingDesc,
        icon: Icons.calendar_today,
        currentValue: maxStreak,
        thresholds: [7, 14, 30, 60],
      ),
      createBadgeData(
        name: l10n.bestSeller,
        description: l10n.bestSellerDesc,
        icon: Icons.monetization_on,
        currentValue: totalSales,
        thresholds: [1, 10, 50, 100],
      ),
      createBadgeData(
        name: l10n.lordOfWords,
        description: l10n.lordOfWordsDesc,
        icon: Icons.history_edu,
        currentValue: writtenWords,
        thresholds: [10000, 50000, 100000, 200000],
      ),
      createBadgeData(
        name: l10n.firstStep,
        description: l10n.firstStepDesc,
        icon: Icons.flag,
        currentValue: worksPublished,
        thresholds: [1, 2, 3, 4],
      ),
      createBadgeData(
        name: l10n.sharer,
        description: l10n.sharerDesc,
        icon: Icons.share,
        currentValue: sharesCount,
        thresholds: [5, 10, 25, 50],
      ),
      createBadgeData(
        name: l10n.patron,
        description: l10n.patronDesc,
        icon: Icons.card_giftcard,
        currentValue: giftsSent,
        thresholds: [1, 5, 10, 50],
      ),
      {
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
        return Colors.grey.withOpacity(0.3);
    }
  }

  static String getLevelName(int level, AppLocalizations l10n) {
    switch (level) {
      case 1:
        return "BRONZE";
      case 2:
        return "SILVER";
      case 3:
        return "GOLD";
      case 4:
        return "DIAMOND";
      default:
        return l10n.locked;
    }
  }
}
