import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'reading_habit_service.dart';

/// Codex Habit-Aware Recommendation & Ranking Engine
/// Blends personal reading habits (dwell time, completion rate, format affinity,
/// favorite authors, recent searches, bounce avoidance) with engagement velocity
/// and time-decay diversity re-ranking.
class RecommendationEngine {
  RecommendationEngine._();
  static final RecommendationEngine instance = RecommendationEngine._();

  // -------------------------------------------------------------
  // 1. GRAVITY TIME DECAY
  // -------------------------------------------------------------

  static double calculateTimeDecay({
    required DateTime? timestamp,
    double gravity = 1.25,
    int offsetHours = 4,
  }) {
    if (timestamp == null) return 0.15;
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    final hours = max(0.0, difference.inMinutes / 60.0);
    return 1.0 / pow(hours + offsetHours, gravity);
  }

  // -------------------------------------------------------------
  // 2. HABIT-AWARE STORY SCORING (CODEX SMART SCORE)
  // -------------------------------------------------------------

  static double calculateStoryScore(
    Map<String, dynamic> data, {
    Map<String, dynamic>? userGenreAffinity,
    List<String>? userRecentTags,
    Set<String>? libraryStoryIds,
    UserHabitProfile? habitProfile,
    int? timeOfDayHour,
  }) {
    final storyId = (data['_id'] ?? data['id'] ?? '').toString();

    // Negative signals: bounced or already-completed stories drop sharply
    if (habitProfile != null) {
      if (habitProfile.bouncedStoryIds.contains(storyId)) return 0.05;
      if (habitProfile.completedStoryIds.contains(storyId)) return 0.12;
    }

    final bool isAlreadyInLibrary =
        libraryStoryIds != null && libraryStoryIds.contains(storyId);
    final double libraryPenalty = isAlreadyInLibrary ? 0.35 : 1.0;

    // --- A. Engagement & Completion Quality ---
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final int views = (stats['views'] as num?)?.toInt() ?? 0;
    final int likes = (stats['likes'] as num?)?.toInt() ?? 0;
    final int comments = (stats['comments'] as num?)?.toInt() ?? 0;
    final int shares = (stats['shares'] as num?)?.toInt() ??
        (data['shareCount'] as num?)?.toInt() ??
        0;
    final int completions = (stats['completions'] as num?)?.toInt() ?? 0;
    final double rating = (stats['rating'] as num?)?.toDouble() ??
        (data['rating'] as num?)?.toDouble() ??
        0.0;
    final int ratingCount = (stats['ratingCount'] as num?)?.toInt() ?? 0;

    double engagementScore = (views * 0.8) +
        (likes * 8.0) +
        (comments * 18.0) +
        (shares * 24.0) +
        (completions * 15.0);

    // Quality efficiency bonus (readers who start actually finish/engage)
    if (views >= 15) {
      final completionRatio = (completions / views).clamp(0.0, 1.0);
      final interactionRatio = ((likes + comments * 2) / views).clamp(0.0, 1.0);
      engagementScore *=
          1.0 + (completionRatio * 0.55) + (interactionRatio * 0.45);
    }

    if (ratingCount > 0 && rating > 0) {
      final ratingBoost = (rating - 3.1) * log(ratingCount + 1) * 18.0;
      engagementScore += ratingBoost;
    }
    engagementScore = max(12.0, engagementScore);

    // --- B. Multi-Signal Habit Affinity (Genres + Tags + Authors + Searches) ---
    final Map<String, double> mergedGenres = {};
    if (userGenreAffinity != null) {
      userGenreAffinity.forEach((k, v) {
        if (v is num) mergedGenres[k.toString()] = v.toDouble();
      });
    }
    if (habitProfile != null) {
      habitProfile.genreWeights.forEach((k, v) {
        mergedGenres[k] = max(mergedGenres[k] ?? 0.0, v);
      });
    }

    double matchScore = 0.0;
    final categories = (data['categories'] as List?)
            ?.map((e) => e.toString().trim())
            .where((s) => s.isNotEmpty)
            .toList() ??
        [];

    if (mergedGenres.isNotEmpty) {
      for (final cat in categories) {
        final w = mergedGenres[cat] ?? 0.0;
        if (w > 0) {
          matchScore += log(w + 1.0) * 0.72;
        }
      }
    }

    // Tag & search keyword affinity
    final storyTags = (data['tags'] as List?)
            ?.map((e) => e.toString().toLowerCase().replaceAll('#', '').trim())
            .where((s) => s.isNotEmpty)
            .toSet() ??
        {};

    if (userRecentTags != null && userRecentTags.isNotEmpty) {
      for (final tag in userRecentTags) {
        final clean = tag.toLowerCase().replaceAll('#', '').trim();
        if (storyTags.contains(clean)) matchScore += 0.85;
      }
    }

    if (habitProfile != null) {
      for (final t in storyTags) {
        final tw = habitProfile.tagWeights[t] ?? 0.0;
        if (tw > 0) matchScore += min(1.5, log(tw + 1.0) * 0.55);
      }

      // Search keyword affinity against title/summary/tags
      final titleLower = (data['title'] ?? '').toString().toLowerCase();
      for (final q in habitProfile.recentSearchTags.take(6)) {
        final needle = q.trim().toLowerCase().replaceAll('#', '');
        if (needle.length >= 3 &&
            (titleLower.contains(needle) || storyTags.contains(needle))) {
          matchScore += 0.75;
        }
      }

      // Favorite Author Affinity
      final authorId = (data['authorId'] ?? '').toString();
      final authorWeight = habitProfile.authorWeights[authorId] ?? 0.0;
      if (authorWeight > 0) {
        matchScore += min(2.2, log(authorWeight + 1.0) * 0.85);
      }
    }

    final double affinityMultiplier = 1.0 + min(4.2, matchScore);

    // --- C. Format, Completion, Length & Context Fit ---
    double contextMultiplier = 1.0;
    final bool isCompleted = data['isCompleted'] == true;
    final int chapterCount =
        (data['chapterCount'] as num?)?.toInt() ??
        (stats['chapters'] as num?)?.toInt() ??
        0;
    final int totalWords = (stats['totalWords'] as num?)?.toInt() ?? 0;

    if (isCompleted) contextMultiplier += 0.14;
    if (chapterCount >= 4) contextMultiplier += 0.16;

    if (habitProfile != null) {
      // Learned format match (audio vs interactive vs duet vs text)
      final bool isAudio = (data['podcast'] is Map &&
              (data['podcast'] as Map)['isEnabled'] == true) ||
          data['storyFormat'] == 'audio';
      final bool isInteractive = data['storyFormat'] == 'interactive';
      final bool isDuet =
          data['coAuthorIds'] is List && (data['coAuthorIds'] as List).isNotEmpty;
      final String fmtKey = isAudio
          ? 'audio'
          : (isInteractive ? 'interactive' : (isDuet ? 'duet' : 'text'));

      final fmtWeight = habitProfile.formatWeights[fmtKey] ?? 0.0;
      if (fmtWeight > 1.5) {
        contextMultiplier += min(0.45, log(fmtWeight + 1.0) * 0.16);
      }

      // Completed vs Ongoing bias
      if (habitProfile.completedBias > 0.25 && isCompleted) {
        contextMultiplier += 0.22;
      }

      // Length & time-of-day context fit (night/commute favors audio & concise reads)
      final hour = timeOfDayHour ?? DateTime.now().hour;
      final bool isShortStory =
          (totalWords > 0 && totalWords < 7000) ||
          (chapterCount > 0 && chapterCount <= 8);
      if (habitProfile.shortReadBias > 0.25 && isShortStory) {
        contextMultiplier += 0.18;
      } else if (habitProfile.shortReadBias < -0.25 && chapterCount >= 10) {
        contextMultiplier += 0.18;
      }
      if ((hour >= 22 || hour < 7) && (isAudio || isShortStory)) {
        contextMultiplier += 0.12;
      }
    }

    // --- D. Recency Decay (prefers recently updated active stories) ---
    DateTime? releaseDate;
    final timeRef = data['lastChapterAt'] ??
        data['updatedAt'] ??
        data['publishedDate'] ??
        data['createdAt'];

    if (timeRef is Timestamp) {
      releaseDate = timeRef.toDate();
    } else if (timeRef is String) {
      releaseDate = DateTime.tryParse(timeRef);
    } else if (timeRef is int) {
      releaseDate = DateTime.fromMillisecondsSinceEpoch(timeRef);
    }

    final double decay = calculateTimeDecay(
      timestamp: releaseDate,
      gravity: 1.05,
      offsetHours: 8,
    );

    return (engagementScore *
            affinityMultiplier *
            contextMultiplier *
            libraryPenalty) *
        decay;
  }

  /// Scores Cody's teasers (`story_teasers`) based on user's habit profile,
  /// engagement velocity, author preference, and seen suppression.
  static double calculateTeaserScore({
    required String id,
    required String authorId,
    required String text,
    String? title,
    String? description,
    bool hasAudio = false,
    required int likesCount,
    required int viewsCount,
    required DateTime createdAt,
    required UserHabitProfile habit,
  }) {
    final double seenPenalty = habit.seenTeaserIds.contains(id) ? 0.18 : 1.0;

    final double velocity =
        20.0 + (likesCount * 9.0) + (viewsCount * 0.45);
    final double decay = calculateTimeDecay(
      timestamp: createdAt,
      gravity: 1.15,
      offsetHours: 4,
    );

    double personalBoost = 1.0;
    final double authorW = habit.authorWeights[authorId] ?? 0.0;
    if (authorW > 0) {
      personalBoost += min(1.8, log(authorW + 1.0) * 0.65);
    }

    final searchable =
        '${title ?? ''} ${description ?? ''} $text'.toLowerCase();
    for (final tag in habit.topTags(limit: 10)) {
      if (tag.length >= 3 && searchable.contains(tag)) {
        personalBoost += 0.45;
      }
    }
    for (final genre in habit.topGenres(limit: 4)) {
      if (searchable.contains(genre.toLowerCase())) {
        personalBoost += 0.35;
      }
    }

    if (hasAudio && (habit.formatWeights['audio'] ?? 0.0) > 2.0) {
      personalBoost += 0.30;
    }

    return velocity * decay * personalBoost * seenPenalty;
  }

  // -------------------------------------------------------------
  // 3. DISCUSSION VELOCITY SCORE (DVS)
  // -------------------------------------------------------------

  static double calculateDiscussionVelocity(Map<String, dynamic> data) {
    final likesList = data['likes'] as List? ?? [];
    final int likeCount = likesList.length;
    final int commentCount = (data['commentCount'] as num?)?.toInt() ?? 0;
    final repostsList = data['reposts'] as List? ?? [];
    final int repostCount = repostsList.length;
    final int viewCount = (data['views'] as num?)?.toInt() ?? 0;

    final double interactionSum = (likeCount * 2.0) +
        (commentCount * 4.5) +
        (repostCount * 6.0) +
        (viewCount * 0.1);

    DateTime? timestamp;
    final timeRaw = data['timestamp'] ?? data['createdAt'];
    if (timeRaw is Timestamp) {
      timestamp = timeRaw.toDate();
    } else if (timeRaw is String) {
      timestamp = DateTime.tryParse(timeRaw);
    } else if (timeRaw is int) {
      timestamp = DateTime.fromMillisecondsSinceEpoch(timeRaw);
    }

    final double decay =
        calculateTimeDecay(timestamp: timestamp, gravity: 1.35, offsetHours: 2);

    return interactionSum * decay;
  }

  // -------------------------------------------------------------
  // 4. HYBRID BLENDER (DIVERSITY + ANTI-CLUMPING)
  // -------------------------------------------------------------

  static List<Map<String, dynamic>> blendStories({
    required List<Map<String, dynamic>> affinityStories,
    required List<Map<String, dynamic>> trendingStories,
    required List<Map<String, dynamic>> freshStories,
    int limit = 15,
  }) {
    final Map<String, Map<String, dynamic>> seen = {};
    final List<Map<String, dynamic>> result = [];

    bool isUnique(Map<String, dynamic> s) {
      final id = (s['_id'] ?? s['id'] ?? '').toString();
      if (id.isEmpty || seen.containsKey(id)) return false;
      return true;
    }

    int affIdx = 0;
    int trendIdx = 0;
    int freshIdx = 0;

    while (result.length < limit &&
        (affIdx < affinityStories.length ||
            trendIdx < trendingStories.length ||
            freshIdx < freshStories.length)) {
      int addedAff = 0;
      while (addedAff < 3 && affIdx < affinityStories.length) {
        final item = affinityStories[affIdx++];
        if (isUnique(item) && _passesDiversityCheck(result, item)) {
          seen[(item['_id'] ?? item['id']).toString()] = item;
          result.add(item);
          addedAff++;
        }
      }

      if (trendIdx < trendingStories.length) {
        final item = trendingStories[trendIdx++];
        if (isUnique(item) && _passesDiversityCheck(result, item)) {
          seen[(item['_id'] ?? item['id']).toString()] = item;
          result.add(item);
        }
      }

      if (freshIdx < freshStories.length) {
        final item = freshStories[freshIdx++];
        if (isUnique(item) && _passesDiversityCheck(result, item)) {
          seen[(item['_id'] ?? item['id']).toString()] = item;
          result.add(item);
        }
      }

      if (addedAff == 0 &&
          trendIdx >= trendingStories.length &&
          freshIdx >= freshStories.length) {
        while (result.length < limit && affIdx < affinityStories.length) {
          final item = affinityStories[affIdx++];
          if (isUnique(item)) {
            seen[(item['_id'] ?? item['id']).toString()] = item;
            result.add(item);
          }
        }
        break;
      }
    }

    return result.take(limit).toList();
  }

  static bool _passesDiversityCheck(
      List<Map<String, dynamic>> currentList, Map<String, dynamic> candidate) {
    if (currentList.isEmpty) return true;

    final candidateAuthor =
        candidate['authorId'] ?? candidate['authorName'] ?? '';
    final lastItem = currentList.last;
    final lastAuthor = lastItem['authorId'] ?? lastItem['authorName'] ?? '';

    if (candidateAuthor.isNotEmpty && candidateAuthor == lastAuthor) {
      return false;
    }

    if (currentList.length >= 2) {
      final prev1Cat = _getFirstCategory(currentList[currentList.length - 1]);
      final prev2Cat = _getFirstCategory(currentList[currentList.length - 2]);
      final candidateCat = _getFirstCategory(candidate);

      if (candidateCat.isNotEmpty &&
          prev1Cat == candidateCat &&
          prev2Cat == candidateCat) {
        return false;
      }
    }

    return true;
  }

  static String _getFirstCategory(Map<String, dynamic> item) {
    final cats = item['categories'] as List?;
    if (cats != null && cats.isNotEmpty) {
      return cats.first.toString();
    }
    return '';
  }
}
