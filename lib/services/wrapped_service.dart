import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Service that generates Spotify Wrapped-style annual reading stats
class WrappedService {
  static final WrappedService _instance = WrappedService._();
  factory WrappedService() => _instance;
  WrappedService._();

  final _firestore = FirebaseFirestore.instance;

  /// Generate complete Wrapped data for current user
  Future<WrappedData?> generateWrapped({int? year}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    final targetYear = year ?? DateTime.now().year;

    try {
      // 1. Fetch user stats
      final userDoc = await _firestore.collection('users').doc(uid).get();
      if (!userDoc.exists) return null;
      final userData = userDoc.data()!;
      final stats = (userData['stats'] as Map<String, dynamic>?) ?? {};

      // 2. Fetch library (read stories)
      final librarySnap = await _firestore
          .collection('users')
          .doc(uid)
          .collection('library')
          .get();

      // Count stories read this year & explicitly saved library books separately
      int storiesRead = 0;
      int chaptersRead = 0;
      int savedBooksCount = 0;
      final Map<String, int> authorReadCounts = {};

      for (final doc in librarySnap.docs) {
        final data = doc.data();
        final isSaved = data['isSaved'] == true ||
            (data['isSaved'] != false && data['addedAt'] != null);
        if (isSaved) savedBooksCount++;

        final readChapters = (data['readChapters'] as List?) ?? const [];
        final lastReadAt =
            (data['lastReadAt'] ?? data['updatedAt']) as Timestamp?;
        final wasRead = readChapters.isNotEmpty ||
            data['lastChapterId'] != null ||
            lastReadAt != null;
        if (wasRead && (lastReadAt == null || lastReadAt.toDate().year == targetYear)) {
          storiesRead++;
          chaptersRead += readChapters.isNotEmpty ? readChapters.length : 1;
          final aid = (data['authorId'] ?? '').toString().trim();
          if (aid.isNotEmpty && aid != 'codex_library_official') {
            authorReadCounts[aid] = (authorReadCounts[aid] ?? 0) + 1;
          }
        }
      }

      // 3. Get genre affinity from stats
      final genreAffinity = (stats['genre_affinity'] as Map<String, dynamic>?) ?? {};
      String? topGenre;
      int maxGenreCount = 0;
      genreAffinity.forEach((genre, count) {
        final c = (count as num).toInt();
        if (c > maxGenreCount) {
          maxGenreCount = c;
          topGenre = genre;
        }
      });

      // 4. Calculate clean integer reading time (zero floating-point drift)
      final totalReadMinutes =
          ((stats['total_read_minutes'] as num?) ?? 0).toDouble().round().clamp(0, 10000000);
      final totalReadHours = (totalReadMinutes / 60).floor();

      // 5. Calculate words read
      final wordsRead = ((stats['words'] as num?) ?? 0).toInt();

      // 6. Calculate written words
      final writtenWords = ((stats['written_words'] as num?) ?? 0).toInt();

      // 7. Calculate percentile (rough estimate from leaderboard)
      final percentile = await _calculatePercentile(uid, wordsRead);

      // 8. Get streak info
      final maxStreak = ((stats['max_streak'] as num?) ?? (stats['streak'] as num?) ?? 0).toInt();
      final currentStreak = ((stats['streak'] as num?) ?? 0).toInt();

      // 9. Resolve most-read author name from real reading history
      String? topAuthor;
      if (authorReadCounts.isNotEmpty) {
        final sortedAuthors = authorReadCounts.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        final topAuthorId = sortedAuthors.first.key;
        try {
          final aDoc = await _firestore.collection('user_stats').doc(topAuthorId).get();
          final resolved = (aDoc.data()?['name'] ?? aDoc.data()?['username'] ?? '').toString().trim();
          if (resolved.isNotEmpty) topAuthor = resolved;
        } catch (_) {}
      }

      return WrappedData(
        year: targetYear,
        storiesRead: storiesRead,
        chaptersRead: chaptersRead,
        savedBooksCount: savedBooksCount,
        totalReadMinutes: totalReadMinutes,
        totalReadHours: totalReadHours,
        wordsRead: wordsRead,
        writtenWords: writtenWords,
        topGenre: topGenre ?? '',
        topAuthor: topAuthor,
        percentile: percentile,
        maxStreak: maxStreak,
        currentStreak: currentStreak,
        genreBreakdown: genreAffinity.map((k, v) => MapEntry(k, (v as num).toInt())),
      );
    } catch (e) {
      debugPrint('WrappedService error: $e');
      return null;
    }
  }

  /// Calculate user's percentile among all users based on words read
  Future<int> _calculatePercentile(String uid, int wordsRead) async {
    try {
      // Get total user count (approximate)
      final usersSnap = await _firestore
          .collection('users')
          .count()
          .get();
      final totalUsers = usersSnap.count ?? 1;

      // Get how many users have read more words
      final higherSnap = await _firestore
          .collection('users')
          .where('stats.words', isGreaterThan: wordsRead)
          .count()
          .get();
      final usersAbove = higherSnap.count ?? 0;

      if (totalUsers <= 1) return 1;
      final percentile = ((1 - (usersAbove / totalUsers)) * 100).round();
      return percentile.clamp(1, 100);
    } catch (e) {
      return 50; // Default to 50th percentile on error
    }
  }

  /// Check if wrapped is available for current year
  bool isWrappedAvailable() {
    final now = DateTime.now();
    // Available from December 1st onwards (or any month for testing)
    return now.month >= 11 || now.month <= 2;
  }
}

class WrappedData {
  final int year;
  final int storiesRead;
  final int chaptersRead;
  final int savedBooksCount;
  final int totalReadMinutes;
  final int totalReadHours;
  final int wordsRead;
  final int writtenWords;
  final String topGenre;
  final String? topAuthor;
  final int percentile;
  final int maxStreak;
  final int currentStreak;
  final Map<String, int> genreBreakdown;

  const WrappedData({
    required this.year,
    required this.storiesRead,
    required this.chaptersRead,
    this.savedBooksCount = 0,
    this.totalReadMinutes = 0,
    required this.totalReadHours,
    required this.wordsRead,
    required this.writtenWords,
    required this.topGenre,
    this.topAuthor,
    required this.percentile,
    required this.maxStreak,
    required this.currentStreak,
    required this.genreBreakdown,
  });

  String get formattedReadDuration {
    final hrs = totalReadMinutes ~/ 60;
    final mins = totalReadMinutes % 60;
    if (hrs <= 0) return '$totalReadMinutes dk';
    if (mins == 0) return '$hrs sa';
    return '$hrs sa $mins dk';
  }

  List<WrappedCard> toCards(AppLocalizations l10n) {
    return [
      WrappedCard(
        title: l10n.wrappedYourYear(year),
        value: '$storiesRead',
        subtitle: l10n.wrappedStoriesRead,
        gradient: ['#667eea', '#764ba2'],
        emoji: '📚',
      ),
      WrappedCard(
        title: l10n.wrappedTopGenre,
        value: topGenre.isEmpty ? l10n.wrappedKeepExploring : topGenre,
        subtitle: l10n.wrappedTopGenreDesc,
        gradient: ['#f093fb', '#f5576c'],
        emoji: '💜',
      ),
      WrappedCard(
        title: l10n.wrappedTotalReadTime,
        value: formattedReadDuration,
        subtitle: l10n.wrappedReadHoursDesc,
        gradient: ['#4facfe', '#00f2fe'],
        emoji: '⏳',
      ),
      WrappedCard(
        title: l10n.wrappedWordMarathon,
        value: _formatNumber(wordsRead),
        subtitle: l10n.wrappedWordsReadDesc,
        gradient: ['#43e97b', '#38f9d7'],
        emoji: '📝',
      ),
      if (writtenWords > 0)
        WrappedCard(
          title: l10n.wrappedAuthorSoul,
          value: _formatNumber(writtenWords),
          subtitle: l10n.wrappedWordsWrittenDesc,
          gradient: ['#fa709a', '#fee140'],
          emoji: '✍️',
        ),
      WrappedCard(
        title: l10n.wrappedPercentile(percentile),
        value: l10n.wrappedTopPercentile(percentile),
        subtitle: l10n.wrappedAmongReaders,
        gradient: ['#a18cd1', '#fbc2eb'],
        emoji: '🏆',
      ),
      if (maxStreak > 0)
        WrappedCard(
          title: l10n.wrappedLongestStreak,
          value: l10n.wrappedStreakDays(maxStreak),
          subtitle: l10n.wrappedStreakDesc,
          gradient: ['#ffecd2', '#fcb69f'],
          emoji: '🔥',
        ),
    ];
  }

  String _formatNumber(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}

class WrappedCard {
  final String title;
  final String value;
  final String subtitle;
  final List<String> gradient;
  final String emoji;

  const WrappedCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.gradient,
    required this.emoji,
  });
}
