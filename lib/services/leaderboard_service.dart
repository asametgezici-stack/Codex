import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import '../database/app_database.dart';
import '../database/models/cached_user.dart';

class LeaderboardStoryEntry {
  final String storyId;
  final String title;
  final String coverUrl;
  final String authorId;
  final String authorName;
  final String category;
  final int views;
  final int likes;
  final int comments;
  final int chapters;
  final double rating;
  final int engagementScore;

  const LeaderboardStoryEntry({
    required this.storyId,
    required this.title,
    required this.coverUrl,
    required this.authorId,
    required this.authorName,
    required this.category,
    required this.views,
    required this.likes,
    required this.comments,
    required this.chapters,
    required this.rating,
    required this.engagementScore,
  });
}

class LeaderboardService {
  static Map<String, dynamic>? _cachedServerSnapshot;
  static DateTime? _cachedSnapshotAt;

  static bool _isExcludedUser(String uid, Map<String, dynamic> data) {
    if (uid.isEmpty || uid == 'codex_library_official') return true;
    if (data['isDeleted'] == true ||
        data['deleted'] == true ||
        data['status'] == 'deleted' ||
        data['isBanned'] == true ||
        data['isTest'] == true) {
      return true;
    }
    final handle = (data['username'] ?? '')
        .toString()
        .trim()
        .toLowerCase()
        .replaceAll('@', '');
    return handle == 'codex' || handle == 'deleted';
  }

  static String _resolveRealName(Map<String, dynamic> data) {
    final rawName = (data['name'] ?? data['displayName'] ?? '').toString().trim();
    final rawUser =
        (data['username'] ?? '').toString().trim().replaceAll('@', '');
    final lower = rawName.toLowerCase();
    final invalid = rawName.isEmpty ||
        lower == 'user' ||
        lower == 'users' ||
        lower == 'okur' ||
        lower == 'anonim' ||
        lower == 'anonymous' ||
        lower == 'silinmiş kullanıcı' ||
        lower.startsWith('user_');
    if (!invalid) return rawName;
    if (rawUser.isNotEmpty &&
        !rawUser.toLowerCase().startsWith('user_') &&
        rawUser.toLowerCase() != 'deleted') {
      return rawUser;
    }
    return '';
  }

  static Future<Map<String, dynamic>?> _loadServerSnapshot({
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh &&
        _cachedServerSnapshot != null &&
        _cachedSnapshotAt != null &&
        DateTime.now().difference(_cachedSnapshotAt!).inMinutes < 5) {
      return _cachedServerSnapshot;
    }
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('leaderboards')
          .get();
      if (snap.exists && snap.data() != null) {
        _cachedServerSnapshot = snap.data();
        _cachedSnapshotAt = DateTime.now();
        return _cachedServerSnapshot;
      }
    } catch (e) {
      debugPrint('Leaderboard snapshot load fallback: $e');
    }
    return null;
  }

  /// Wattpad-grade Top Stories leaderboard (strictly real published user stories).
  static Future<List<LeaderboardStoryEntry>> getTopStories({
    bool forceRefresh = false,
  }) async {
    final snapshotData = await _loadServerSnapshot(forceRefresh: forceRefresh);
    if (snapshotData != null && snapshotData['top_stories'] is List) {
      final list = <LeaderboardStoryEntry>[];
      for (final raw in (snapshotData['top_stories'] as List)) {
        if (raw is! Map) continue;
        final m = Map<String, dynamic>.from(raw);
        final storyId = (m['storyId'] ?? '').toString().trim();
        final title = (m['title'] ?? '').toString().trim();
        final authorId = (m['authorId'] ?? '').toString().trim();
        final eng = (m['engagementScore'] as num?)?.toInt() ?? 0;
        if (storyId.isEmpty ||
            title.isEmpty ||
            authorId == 'codex_library_official' ||
            eng <= 0) {
          continue;
        }
        list.add(LeaderboardStoryEntry(
          storyId: storyId,
          title: title,
          coverUrl: (m['coverUrl'] ?? '').toString(),
          authorId: authorId,
          authorName: (m['authorName'] ?? '').toString(),
          category: (m['category'] ?? '').toString(),
          views: (m['views'] as num?)?.toInt() ?? 0,
          likes: (m['likes'] as num?)?.toInt() ?? 0,
          comments: (m['comments'] as num?)?.toInt() ?? 0,
          chapters: ((m['chapters'] as num?)?.toInt() ?? 1).clamp(1, 99999),
          rating: ((m['rating'] as num?)?.toDouble() ?? 0.0).clamp(0.0, 5.0),
          engagementScore: eng,
        ));
      }
      if (list.isNotEmpty) return list.take(25).toList();
    }

    // Live real-data fallback directly from published `stories`
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(100)
          .get();
      final list = <LeaderboardStoryEntry>[];
      for (final doc in snap.docs) {
        final s = doc.data();
        final authorId = (s['authorId'] ?? '').toString().trim();
        if (authorId.isEmpty || authorId == 'codex_library_official') continue;
        final st = (s['stats'] as Map<String, dynamic>?) ?? {};
        final views = (st['views'] as num?)?.toInt() ?? 0;
        final likes = (st['likes'] as num?)?.toInt() ?? 0;
        final comments =
            (st['totalComments'] as num?)?.toInt() ??
                (st['comments'] as num?)?.toInt() ??
                0;
        final rating = ((st['rating'] as num?)?.toDouble() ?? 0.0).clamp(0.0, 5.0);
        final ratingCount = (st['ratingCount'] as num?)?.toInt() ?? 0;
        final eng = (views +
                likes * 6 +
                comments * 8 +
                rating * ratingCount.clamp(0, 50) * 5)
            .round();
        if (eng <= 0) continue;
        final title = (s['title'] ?? '').toString().trim();
        if (title.isEmpty) continue;
        final cats = s['categories'] as List?;
        list.add(LeaderboardStoryEntry(
          storyId: doc.id,
          title: title,
          coverUrl: (s['coverUrl'] ?? '').toString(),
          authorId: authorId,
          authorName: (s['authorName'] ?? '').toString(),
          category: (s['category'] ?? (cats != null && cats.isNotEmpty ? cats.first : '') ?? '')
              .toString(),
          views: views,
          likes: likes,
          comments: comments,
          chapters: ((st['chapters'] as num?)?.toInt() ?? 1).clamp(1, 99999),
          rating: rating,
          engagementScore: eng,
        ));
      }
      list.sort((a, b) {
        final cmp = b.engagementScore.compareTo(a.engagementScore);
        return cmp != 0 ? cmp : b.views.compareTo(a.views);
      });
      return list.take(25).toList();
    } catch (e) {
      debugPrint('Error fetching top stories leaderboard: $e');
      return [];
    }
  }

  /// Get user leaderboard for a specific metric (100% real data, synced with Web).
  static Future<List<CachedUser>> getLeaderboard(
    String metricKey, {
    bool forceRefresh = false,
  }) async {
    final connectivity = await Connectivity().checkConnectivity();
    final isOffline = connectivity.contains(ConnectivityResult.none);

    if (!isOffline) {
      // 1. Fast path: Server-verified `app_config/leaderboards`
      final snapshotData = await _loadServerSnapshot(forceRefresh: forceRefresh);
      final serverBucketKey = _mapMetricToServerBucket(metricKey);
      if (snapshotData != null && snapshotData[serverBucketKey] is List) {
        final users = <CachedUser>[];
        for (final raw in (snapshotData[serverBucketKey] as List)) {
          if (raw is! Map) continue;
          final m = Map<String, dynamic>.from(raw);
          final uid = (m['uid'] ?? '').toString().trim();
          final score = (m['score'] as num?)?.toInt() ?? 0;
          final name = (m['name'] ?? '').toString().trim();
          if (uid.isEmpty ||
              uid == 'codex_library_official' ||
              score <= 0 ||
              name.isEmpty) {
            continue;
          }
          final user = CachedUser(
            uid: uid,
            username: (m['username'] ?? '').toString(),
            displayName: name,
            photoURL: (m['profilePic'] ?? '').toString(),
            isPremium: m['isPremium'] == true,
            isVerified: m['isVerified'] == true,
            stats: {
              'leaderboard_score': score,
              '_metric': serverBucketKey,
              if (m['rankDelta'] is num) 'rankDelta': (m['rankDelta'] as num).toInt(),
              if (m['isFounder'] == true) 'isFounder': true,
              if (m['isFoundingAuthor'] == true) 'isFoundingAuthor': true,
              if (m['foundingAuthorNumber'] is num)
                'foundingAuthorNumber': (m['foundingAuthorNumber'] as num).toInt(),
              if (m['joinIndex'] is num) 'joinIndex': (m['joinIndex'] as num).toInt(),
              if ((m['weeklyLaurelTier'] ?? '').toString().isNotEmpty)
                'weeklyLaurelTier': m['weeklyLaurelTier'].toString(),
              _extractStatSubKey(metricKey): score,
            },
            cachedAt: DateTime.now(),
            lastSyncedAt: DateTime.now(),
          );
          users.add(user);
          if (users.length >= 25) break;
        }
        if (users.isNotEmpty) return users;
      }

      // 2. Live real-data fallback if server snapshot hasn't run yet
      try {
        if (serverBucketKey == 'author_reads' || serverBucketKey == 'author_works') {
          final storiesSnap = await FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .orderBy('stats.views', descending: true)
              .limit(120)
              .get();

          final Map<String, Map<String, dynamic>> agg = {};
          for (final doc in storiesSnap.docs) {
            final s = doc.data();
            final authorId = (s['authorId'] ?? '').toString().trim();
            if (authorId.isEmpty || authorId == 'codex_library_official') continue;
            final st = (s['stats'] as Map<String, dynamic>?) ?? {};
            final views = (st['views'] as num?)?.toInt() ?? 0;
            final entry = agg.putIfAbsent(authorId, () => {
              'name': (s['authorName'] ?? '').toString().trim(),
              'pic': (s['authorImage'] ?? '').toString(),
              'views': 0,
              'works': 0,
            });
            entry['views'] = (entry['views'] as int) + views;
            entry['works'] = (entry['works'] as int) + 1;
          }

          final users = <CachedUser>[];
          for (final e in agg.entries) {
            final score = serverBucketKey == 'author_reads'
                ? (e.value['views'] as int)
                : (e.value['works'] as int);
            if (score <= 0) continue;
            final name = (e.value['name'] as String).trim();
            if (name.isEmpty) continue;
            users.add(CachedUser(
              uid: e.key,
              username: '',
              displayName: name,
              photoURL: (e.value['pic'] as String),
              isPremium: false,
              isVerified: false,
              stats: {
                'leaderboard_score': score,
                _extractStatSubKey(metricKey): score,
              },
              cachedAt: DateTime.now(),
              lastSyncedAt: DateTime.now(),
            ));
          }
          users.sort((a, b) => getScore(b, metricKey).compareTo(getScore(a, metricKey)));
          return users.take(25).toList();
        }

        final firestoreOrderField = _mapMetricToFirestoreField(metricKey);
        final snapshot = await FirebaseFirestore.instance
            .collection('users')
            .orderBy(firestoreOrderField, descending: true)
            .limit(40)
            .get();

        final users = <CachedUser>[];
        for (final doc in snapshot.docs) {
          final data = doc.data();
          if (_isExcludedUser(doc.id, data)) continue;
          final realName = _resolveRealName(data);
          if (realName.isEmpty) continue;

          final st = (data['stats'] as Map<String, dynamic>?) ?? {};
          int score = 0;
          if (serverBucketKey == 'top_followers') {
            final fc = (data['followerCount'] as num?)?.toInt() ?? 0;
            final sf = (st['followers'] as num?)?.toInt() ?? 0;
            score = fc > sf ? fc : sf;
          } else if (serverBucketKey == 'top_community') {
            score = ((st['comments'] as num?)?.toInt() ?? 0) +
                ((st['ratings'] as num?)?.toInt() ?? 0);
          } else {
            final subKey = firestoreOrderField.split('.').last;
            score = (st[subKey] as num?)?.toInt() ?? 0;
          }
          if (score <= 0) continue;

          final user = CachedUser.fromFirestore(data, doc.id);
          user.displayName = realName;
          user.stats = {
            ...(user.stats ?? {}),
            'leaderboard_score': score,
            if ((data['weeklyLaurelTier'] ?? '').toString().isNotEmpty)
              'weeklyLaurelTier': data['weeklyLaurelTier'].toString(),
            _extractStatSubKey(metricKey): score,
          };
          await AppDatabase.saveUser(user);
          users.add(user);
          if (users.length >= 25) break;
        }
        users.sort((a, b) => getScore(b, metricKey).compareTo(getScore(a, metricKey)));
        return users;
      } catch (e) {
        debugPrint('Error fetching leaderboard: $e');
      }
    }

    // 3. Offline Fallback: Local cache (still excluding system/deleted & 0-score!)
    final allUsers = AppDatabase.getAllUsers()
        .where((u) =>
            u.uid != 'codex_library_official' &&
            getScore(u, metricKey) > 0)
        .toList();
    allUsers.sort((a, b) => getScore(b, metricKey).compareTo(getScore(a, metricKey)));
    return allUsers.take(20).toList();
  }

  static String _mapMetricToServerBucket(String metricKey) {
    switch (metricKey) {
      case 'author_reads':
      case 'stats.views':
        return 'author_reads';
      case 'author_works':
      case 'stats.works':
        return 'author_works';
      case 'author_words':
      case 'stats.written_words':
        return 'author_words';
      case 'reader_words':
      case 'stats.words':
        return 'reader_words';
      case 'reader_chapters':
      case 'stats.chapters':
        return 'reader_chapters';
      case 'top_followers':
      case 'stats.followers':
        return 'top_followers';
      case 'top_community':
      case 'stats.comments':
      case 'stats.ratings':
        return 'top_community';
      case 'top_xp':
        return 'top_xp';
      case 'top_streaks':
        return 'top_streaks';
      case 'top_patrons':
        return 'top_patrons';
      case 'weekly_readers':
        return 'weekly_readers';
      case 'weekly_writers':
        return 'weekly_writers';
      case 'monthly_readers':
        return 'monthly_readers';
      case 'monthly_writers':
        return 'monthly_writers';
      default:
        return 'reader_words';
    }
  }

  static String _mapMetricToFirestoreField(String metricKey) {
    switch (_mapMetricToServerBucket(metricKey)) {
      case 'author_words':
        return 'stats.written_words';
      case 'reader_chapters':
        return 'stats.chapters';
      case 'top_followers':
        return 'followerCount';
      case 'top_community':
        return 'stats.comments';
      case 'top_xp':
        return 'xp';
      case 'top_streaks':
        return 'readingStreak';
      case 'top_patrons':
        return 'stats.gifts_sent';
      case 'weekly_readers':
      case 'monthly_readers':
        return 'stats.words';
      case 'weekly_writers':
      case 'monthly_writers':
        return 'stats.written_words';
      default:
        return 'stats.words';
    }
  }

  static String _extractStatSubKey(String metricKey) {
    if (metricKey.contains('.')) return metricKey.split('.')[1];
    return metricKey;
  }

  static int getScore(dynamic userOrMap, String metricKey) {
    try {
      Map<String, dynamic> stats;
      if (userOrMap is CachedUser) {
        stats = userOrMap.stats ?? {};
      } else if (userOrMap is Map<String, dynamic>) {
        stats = userOrMap['stats'] as Map<String, dynamic>? ?? {};
      } else {
        return 0;
      }

      final bucket = _mapMetricToServerBucket(metricKey);
      if (stats['leaderboard_score'] is num &&
          (stats['_metric'] == null || stats['_metric'] == bucket)) {
        return (stats['leaderboard_score'] as num).toInt();
      }
      final key = _extractStatSubKey(metricKey);
      if (key == 'published_stories' || key == 'books' || key == 'author_works') {
        return (stats['works'] as num?)?.toInt() ?? 0;
      }
      return (stats[key] as num?)?.toInt() ?? 0;
    } catch (_) {
      return 0;
    }
  }
}
