import 'dart:async';
import 'dart:math' show max;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../database/app_database.dart';
import 'hive_cache_service.dart';
import 'user_session_stream.dart';

/// Immutable snapshot of a reader's learned preferences and reading habits.
class UserHabitProfile {
  final Map<String, double> genreWeights;
  final Map<String, double> tagWeights;
  final Map<String, double> authorWeights;
  final Map<String, double> formatWeights;
  final double completedBias;
  final double shortReadBias;
  final Set<String> bouncedStoryIds;
  final Set<String> completedStoryIds;
  final Set<String> seenTeaserIds;
  final List<String> recentSearchTags;
  final DateTime updatedAt;

  const UserHabitProfile({
    this.genreWeights = const {},
    this.tagWeights = const {},
    this.authorWeights = const {},
    this.formatWeights = const {},
    this.completedBias = 0.0,
    this.shortReadBias = 0.0,
    this.bouncedStoryIds = const {},
    this.completedStoryIds = const {},
    this.seenTeaserIds = const {},
    this.recentSearchTags = const [],
    required this.updatedAt,
  });

  factory UserHabitProfile.empty() => UserHabitProfile(updatedAt: DateTime.now());

  List<String> topGenres({int limit = 6}) {
    final entries = genreWeights.entries
        .where((e) => e.value > 0.1)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(limit).map((e) => e.key).toList();
  }

  List<String> topTags({int limit = 12}) {
    final combined = <String, double>{...tagWeights};
    for (final q in recentSearchTags) {
      final clean = q.trim().toLowerCase().replaceAll('#', '');
      if (clean.length >= 2) {
        combined[clean] = (combined[clean] ?? 0.0) + 1.5;
      }
    }
    final entries = combined.entries
        .where((e) => e.value > 0.1)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(limit).map((e) => e.key).toList();
  }

  Map<String, dynamic> toJson() => {
        'genreWeights': genreWeights,
        'tagWeights': tagWeights,
        'authorWeights': authorWeights,
        'formatWeights': formatWeights,
        'completedBias': completedBias,
        'shortReadBias': shortReadBias,
        'bouncedStoryIds': bouncedStoryIds.take(60).toList(),
        'completedStoryIds': completedStoryIds.take(100).toList(),
        'seenTeaserIds': seenTeaserIds.take(80).toList(),
        'updatedAt': updatedAt.millisecondsSinceEpoch,
      };

  factory UserHabitProfile.fromMap(Map<String, dynamic> map) {
    Map<String, double> toDoubleMap(dynamic raw) {
      if (raw is! Map) return {};
      final out = <String, double>{};
      raw.forEach((k, v) {
        if (k != null && v is num && v.isFinite) {
          out[k.toString()] = v.toDouble();
        }
      });
      return out;
    }

    Set<String> toStrSet(dynamic raw) {
      if (raw is! List) return {};
      return raw.map((e) => e.toString()).where((s) => s.isNotEmpty).toSet();
    }

    final ts = map['updatedAt'];
    final updated = ts is int
        ? DateTime.fromMillisecondsSinceEpoch(ts)
        : DateTime.now();

    return UserHabitProfile(
      genreWeights: toDoubleMap(map['genreWeights']),
      tagWeights: toDoubleMap(map['tagWeights']),
      authorWeights: toDoubleMap(map['authorWeights']),
      formatWeights: toDoubleMap(map['formatWeights']),
      completedBias: (map['completedBias'] as num?)?.toDouble() ?? 0.0,
      shortReadBias: (map['shortReadBias'] as num?)?.toDouble() ?? 0.0,
      bouncedStoryIds: toStrSet(map['bouncedStoryIds']),
      completedStoryIds: toStrSet(map['completedStoryIds']),
      seenTeaserIds: toStrSet(map['seenTeaserIds']),
      updatedAt: updated,
    );
  }
}

/// Learns reading habits from dwell time, completions, likes, comments, audio
/// listening, quick bounces, and searches; stores instantaneously in Hive and
/// syncs periodically to Firestore without spamming network calls.
class ReadingHabitService {
  ReadingHabitService._();
  static final ReadingHabitService instance = ReadingHabitService._();

  static const String _cacheKeyPrefix = 'user_habit_profile_v2_';

  UserHabitProfile? _cachedProfile;
  String? _cachedUid;
  DateTime? _lastFirestoreSync;

  /// Invalidates smart recommendation feed caches on significant preference updates.
  int habitVersion = 0;

  String _uidOrGuest([String? uid]) =>
      uid ?? FirebaseAuth.instance.currentUser?.uid ?? 'guest';

  Future<UserHabitProfile> getProfile({String? userId}) async {
    final uid = _uidOrGuest(userId);
    if (_cachedProfile != null && _cachedUid == uid) {
      return _enrichWithSearchHistory(_cachedProfile!);
    }

    UserHabitProfile profile = UserHabitProfile.empty();

    // 1. Fast local Hive lookup
    final localMap = HiveCacheService.get(
      '$_cacheKeyPrefix$uid',
      maxAgeMinutes: 60 * 24 * 30,
    );
    if (localMap != null) {
      profile = UserHabitProfile.fromMap(localMap);
    }

    // 2. Merge Firestore genre_affinity & habitProfile if signed in
    if (uid != 'guest') {
      try {
        Map<String, dynamic>? userData = UserSessionStream.instance.latestData;
        if (userData == null) {
          final snap = await FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .get();
          userData = snap.data();
        }
        if (userData != null) {
          final remoteHabit = userData['habitProfile'];
          final mergedGenres = <String, double>{...profile.genreWeights};

          if (remoteHabit is Map) {
            final remoteParsed =
                UserHabitProfile.fromMap(Map<String, dynamic>.from(remoteHabit));
            if (remoteParsed.updatedAt.isAfter(profile.updatedAt) &&
                profile.genreWeights.isEmpty) {
              profile = remoteParsed;
            }
            remoteParsed.genreWeights.forEach((k, v) {
              mergedGenres[k] = max(mergedGenres[k] ?? 0.0, v);
            });
          }

          final legacyAffinity =
              userData['stats']?['genre_affinity'] as Map<String, dynamic>?;
          legacyAffinity?.forEach((k, v) {
            if (v is num) {
              mergedGenres[k] = max(mergedGenres[k] ?? 0.0, v.toDouble());
            }
          });

          final explicitGenres = userData['genres'] as List?;
          if (explicitGenres != null) {
            for (final g in explicitGenres) {
              final name = g.toString().trim();
              if (name.isNotEmpty) {
                mergedGenres.putIfAbsent(name, () => 1.5);
              }
            }
          }

          profile = UserHabitProfile(
            genreWeights: mergedGenres,
            tagWeights: profile.tagWeights,
            authorWeights: profile.authorWeights,
            formatWeights: profile.formatWeights,
            completedBias: profile.completedBias,
            shortReadBias: profile.shortReadBias,
            bouncedStoryIds: profile.bouncedStoryIds,
            completedStoryIds: profile.completedStoryIds,
            seenTeaserIds: profile.seenTeaserIds,
            updatedAt: profile.updatedAt,
          );
        }
      } catch (e) {
        debugPrint('ReadingHabitService.getProfile merge error: $e');
      }
    }

    _cachedProfile = profile;
    _cachedUid = uid;
    return _enrichWithSearchHistory(profile);
  }

  UserHabitProfile _enrichWithSearchHistory(UserHabitProfile profile) {
    try {
      final searches = AppDatabase.getSearchHistory();
      if (searches.isEmpty) return profile;
      return UserHabitProfile(
        genreWeights: profile.genreWeights,
        tagWeights: profile.tagWeights,
        authorWeights: profile.authorWeights,
        formatWeights: profile.formatWeights,
        completedBias: profile.completedBias,
        shortReadBias: profile.shortReadBias,
        bouncedStoryIds: profile.bouncedStoryIds,
        completedStoryIds: profile.completedStoryIds,
        seenTeaserIds: profile.seenTeaserIds,
        recentSearchTags: searches,
        updatedAt: profile.updatedAt,
      );
    } catch (_) {
      return profile;
    }
  }

  /// Records a meaningful reading or engagement event and adapts user weights.
  Future<void> recordStorySignal({
    required String storyId,
    String? authorId,
    List<dynamic> categories = const [],
    List<dynamic> tags = const [],
    String? storyFormat,
    bool isCompletedStory = false,
    bool hasAudio = false,
    int? wordCount,
    required String eventType, // open | deep_read | complete | like | comment | bookmark | tip | audio | bounce
  }) async {
    if (storyId.isEmpty) return;
    final uid = _uidOrGuest();
    final cur = await getProfile(userId: uid);

    final double delta = switch (eventType) {
      'open' => 0.8,
      'deep_read' => 3.0,
      'complete' => 4.2,
      'like' => 2.6,
      'comment' => 3.0,
      'bookmark' => 3.2,
      'tip' => 4.5,
      'audio' => 2.5,
      'bounce' => -1.6,
      _ => 0.5,
    };

    final genres = Map<String, double>.from(cur.genreWeights);
    final tagMap = Map<String, double>.from(cur.tagWeights);
    final authors = Map<String, double>.from(cur.authorWeights);
    final formats = Map<String, double>.from(cur.formatWeights);
    final bounced = Set<String>.from(cur.bouncedStoryIds);
    final completed = Set<String>.from(cur.completedStoryIds);

    // Subtle time-decay on positive actions so recent tastes stay sharp
    if (delta > 1.5) {
      genres.updateAll((_, v) => v * 0.97);
      tagMap.updateAll((_, v) => v * 0.96);
      authors.updateAll((_, v) => v * 0.97);
    }

    for (final raw in categories) {
      final cat = raw.toString().trim();
      if (cat.isEmpty) continue;
      genres[cat] = ((genres[cat] ?? 0.0) + delta).clamp(0.0, 200.0);
    }

    for (final raw in tags) {
      final tag = raw.toString().trim().toLowerCase().replaceAll('#', '');
      if (tag.length < 2) continue;
      tagMap[tag] = ((tagMap[tag] ?? 0.0) + (delta * 0.85)).clamp(0.0, 150.0);
    }

    if (authorId != null && authorId.isNotEmpty) {
      authors[authorId] =
          ((authors[authorId] ?? 0.0) + (delta * 0.9)).clamp(0.0, 100.0);
    }

    final resolvedFmt = (hasAudio || eventType == 'audio')
        ? 'audio'
        : (storyFormat?.trim().isNotEmpty == true ? storyFormat!.trim() : 'text');
    formats[resolvedFmt] =
        ((formats[resolvedFmt] ?? 0.0) + delta).clamp(0.0, 100.0);

    double compBias = cur.completedBias;
    if (isCompletedStory && delta > 0) {
      compBias = (compBias + 0.08).clamp(-1.0, 1.0);
    } else if (!isCompletedStory && delta > 0) {
      compBias = (compBias - 0.02).clamp(-1.0, 1.0);
    }

    double shortBias = cur.shortReadBias;
    if (wordCount != null && wordCount > 0 && delta > 0) {
      if (wordCount < 6000) {
        shortBias = (shortBias + 0.08).clamp(-1.0, 1.0);
      } else if (wordCount > 25000) {
        shortBias = (shortBias - 0.08).clamp(-1.0, 1.0);
      }
    }

    if (eventType == 'bounce') {
      bounced.add(storyId);
    } else if (delta >= 2.0) {
      bounced.remove(storyId);
    }
    if (eventType == 'complete') {
      completed.add(storyId);
    }

    // Trim maps so local & Firestore payloads remain small and bounded
    final trimmedGenres = _topMap(genres, 30);
    final trimmedTags = _topMap(tagMap, 40);
    final trimmedAuthors = _topMap(authors, 25);

    final updated = UserHabitProfile(
      genreWeights: trimmedGenres,
      tagWeights: trimmedTags,
      authorWeights: trimmedAuthors,
      formatWeights: formats,
      completedBias: compBias,
      shortReadBias: shortBias,
      bouncedStoryIds: bounced,
      completedStoryIds: completed,
      seenTeaserIds: cur.seenTeaserIds,
      recentSearchTags: cur.recentSearchTags,
      updatedAt: DateTime.now(),
    );

    _cachedProfile = updated;
    _cachedUid = uid;
    habitVersion++;

    await HiveCacheService.put('$_cacheKeyPrefix$uid', updated.toJson());
    _syncToFirestoreThrottled(uid, updated);
  }

  /// Records a viewed or liked Cody's teaser so feeds stay fresh without repeats.
  Future<void> recordTeaserSeen(String teaserId) async {
    if (teaserId.isEmpty) return;
    final uid = _uidOrGuest();
    final cur = await getProfile(userId: uid);
    if (cur.seenTeaserIds.contains(teaserId)) return;

    final nextSeen = Set<String>.from(cur.seenTeaserIds)..add(teaserId);
    if (nextSeen.length > 80) {
      nextSeen.remove(nextSeen.first);
    }

    final updated = UserHabitProfile(
      genreWeights: cur.genreWeights,
      tagWeights: cur.tagWeights,
      authorWeights: cur.authorWeights,
      formatWeights: cur.formatWeights,
      completedBias: cur.completedBias,
      shortReadBias: cur.shortReadBias,
      bouncedStoryIds: cur.bouncedStoryIds,
      completedStoryIds: cur.completedStoryIds,
      seenTeaserIds: nextSeen,
      recentSearchTags: cur.recentSearchTags,
      updatedAt: DateTime.now(),
    );
    _cachedProfile = updated;
    _cachedUid = uid;
    await HiveCacheService.put('$_cacheKeyPrefix$uid', updated.toJson());
  }

  Map<String, double> _topMap(Map<String, double> source, int maxEntries) {
    if (source.length <= maxEntries) return source;
    final sorted = source.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Map<String, double>.fromEntries(sorted.take(maxEntries));
  }

  void _syncToFirestoreThrottled(String uid, UserHabitProfile profile) {
    if (uid == 'guest') return;
    final now = DateTime.now();
    if (_lastFirestoreSync != null &&
        now.difference(_lastFirestoreSync!).inSeconds < 45) {
      return;
    }
    _lastFirestoreSync = now;

    FirebaseFirestore.instance.collection('users').doc(uid).set({
      'habitProfile': profile.toJson(),
    }, SetOptions(merge: true)).catchError((_) {});
  }

  void clearMemoryCache() {
    _cachedProfile = null;
    _cachedUid = null;
  }
}
