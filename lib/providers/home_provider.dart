import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/firestore_helper.dart';
import 'locale_provider.dart';

import '../services/hive_cache_service.dart';
import '../services/reading_habit_service.dart';
import '../services/recommendation_engine.dart';
import '../services/user_session_stream.dart';

part 'home_provider.g.dart';

final Map<String, Future<Map<String, dynamic>?>> _inFlightFeedDocs = {};

Future<Map<String, dynamic>?> _getAggregatedHomeFeedDoc(String lang) async {
  final cacheKey = '${HiveCacheService.keyHome}aggregated_$lang';
  final cached = HiveCacheService.get(cacheKey, maxAgeMinutes: 3);
  if (cached != null && cached['_isStale'] != true) {
    return cached;
  }

  final existing = _inFlightFeedDocs[lang];
  if (existing != null) return existing;

  final future = () async {
    try {
      final doc = await FirestoreHelper.getSmartDoc(
        FirebaseFirestore.instance
            .collection('app_config')
            .doc('home_feed_$lang'),
        refreshInterval: const Duration(minutes: 2),
      );
      if (!doc.exists || doc.data() == null) return cached;
      final data = Map<String, dynamic>.from(doc.data()! as Map);
      await HiveCacheService.put(cacheKey, data);
      return data;
    } catch (e) {
      debugPrint('HomeProvider aggregated feed fetch failed ($lang): $e');
      return cached;
    } finally {
      _inFlightFeedDocs.remove(lang);
    }
  }();

  _inFlightFeedDocs[lang] = future;
  return future;
}

List<Map<String, dynamic>>? _extractAggregatedSection(
  Map<String, dynamic>? feedDoc,
  String sectionKey, {
  bool shuffle = false,
  int limit = 20,
}) {
  if (feedDoc == null) return null;
  final raw = feedDoc[sectionKey];
  if (raw is! List || raw.isEmpty) return null;
  final items = raw.whereType<Map>().map((entry) {
    final map = Map<String, dynamic>.from(entry);
    final resolvedId = (map['_id'] ?? map['id'] ?? '').toString();
    if (resolvedId.isNotEmpty) {
      map['_id'] = resolvedId;
      map['id'] = resolvedId;
    }
    for (final dateKey in ['publishedDate', 'createdAt', 'updatedAt', 'lastChapterAt']) {
      final v = map[dateKey];
      if (v is int) {
        map[dateKey] = DateTime.fromMillisecondsSinceEpoch(v).toIso8601String();
      }
    }
    return map;
  }).where((m) => (m['_id'] as String? ?? '').isNotEmpty).toList();
  if (items.isEmpty) return null;
  if (shuffle) items.shuffle();
  return items.take(limit).toList();
}

// --- Concurrency Limiter ---
// Prevents 12+ providers from making simultaneous Firestore calls
// when cache is empty (first launch or stale cache).
int _activeNetworkFetches = 0;
const int _maxConcurrentFetches = 3;
final List<Completer<void>> _fetchQueue = [];

Future<void> _acquireFetchSlot() async {
  if (_activeNetworkFetches < _maxConcurrentFetches) {
    _activeNetworkFetches++;
    return;
  }
  // Queue up and wait for a slot to open
  final completer = Completer<void>();
  _fetchQueue.add(completer);
  await completer.future;
  _activeNetworkFetches++;
}

void _releaseFetchSlot() {
  _activeNetworkFetches--;
  if (_fetchQueue.isNotEmpty) {
    _fetchQueue.removeAt(0).complete();
  }
}

/// Executes a Firestore fetch with concurrency limiting
Future<List<Map<String, dynamic>>> _executeThrottled(
    Future<List<Map<String, dynamic>>> Function() fetcher) async {
  await _acquireFetchSlot();
  try {
    return await fetcher();
  } finally {
    _releaseFetchSlot();
  }
}

/// Maps device locale / user Settings content language preference to all 60 supported Codex languages.
String _getDeviceLanguageCode([String? overrideCode]) {
  const supportedLanguages = [
    'tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'hi', 'ja', 'ko', 'ar',
    'af', 'am', 'az', 'bg', 'bn', 'bs', 'cs', 'da', 'el', 'fa', 'fi', 'fil', 'gu',
    'ha', 'he', 'hr', 'hu', 'id', 'ka', 'kk', 'km', 'kn', 'ky', 'ml', 'mr', 'ms',
    'my', 'ne', 'nl', 'no', 'pa', 'pl', 'ro', 'si', 'sk', 'sl', 'sq', 'sr', 'sv',
    'sw', 'ta', 'te', 'th', 'uk', 'ur', 'uz', 'vi',
  ];

  if (overrideCode != null) {
    final clean = overrideCode.toLowerCase().trim();
    if (clean == 'all') return 'all';
    if (supportedLanguages.contains(clean)) {
      return clean;
    }
  }

  try {
    String languageCode;
    if (kIsWeb) {
      languageCode = WidgetsBinding.instance.platformDispatcher.locale.languageCode.toLowerCase();
    } else {
      languageCode = Platform.localeName.split('_').first.split('-').first.toLowerCase();
    }

    if (supportedLanguages.contains(languageCode)) {
      return languageCode;
    }
    return 'en';
  } catch (e) {
    return 'en';
  }
}

@Riverpod(keepAlive: true)
Future<String> contentLanguage(Ref ref) async {
  final currentLocale = ref.watch(localeProvider);
  try {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('codex_content_language')?.trim().toLowerCase();
    if (saved != null && saved.isNotEmpty && saved != 'auto') {
      if (saved == 'all') {
        return _getDeviceLanguageCode(currentLocale?.languageCode);
      }
      return _getDeviceLanguageCode(saved);
    }
  } catch (_) {}
  return _getDeviceLanguageCode(currentLocale?.languageCode);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> editorsChoice(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}editorsChoice_$lang';

  // 1. Try Cache First for instant UI (even if stale)
  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) {
      return cached; // Return fresh cache and stop
    }
    // Return stale cache immediately, but trigger background refresh
    _refreshEditorsChoice(ref, lang, cacheKey);
    return cached;
  }

  // 2. Fetch if no cache
  return _fetchEditorsChoice(ref, lang, cacheKey);
}

Future<void> _refreshEditorsChoice(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    try {
      // Stagger background refresh to avoid startup congestion
      await Future.delayed(Duration(milliseconds: 500 + (lang.hashCode % 1000)));
      await _fetchEditorsChoice(ref, lang, cacheKey);
    } catch (_) {}
  });
}

Future<List<Map<String, dynamic>>> _fetchEditorsChoice(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    final doc = await FirebaseFirestore.instance
        .collection('app_config')
        .doc('featured')
        .get();
    final data = doc.data();
    if (data == null) return <Map<String, dynamic>>[];

    List<String> storyIds = [];
    if (data[lang] is List && (data[lang] as List).isNotEmpty) {
      storyIds = List<String>.from(data[lang]);
    } else if (data['tr'] is List && (data['tr'] as List).isNotEmpty) {
      storyIds = List<String>.from(data['tr']);
    }

    if (storyIds.isEmpty) return <Map<String, dynamic>>[];

    final List<DocumentSnapshot> fetchedDocs = [];
    for (int i = 0; i < storyIds.length; i += 30) {
      final chunk = storyIds.sublist(i, (i + 30).clamp(0, storyIds.length));
      final result = await FirestoreHelper.getSmartData(
        FirebaseFirestore.instance
            .collection('stories')
            .where(FieldPath.documentId, whereIn: chunk)
            .where('isPublished', isEqualTo: true),
        refreshInterval: const Duration(minutes: 20),
      );
      fetchedDocs.addAll(result.docs);
    }

    final storyMap = {for (var doc in fetchedDocs) doc.id: doc};
    final docs = storyIds
        .map((id) => storyMap[id])
        .where((doc) => doc != null)
        .cast<DocumentSnapshot>()
        .toList();

    final mapped = _processStories(docs, limit: docs.length);
    // 3. Save to cache
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> popularStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}popularStories_$lang';

  // 1. Try Cache First 
  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 5)) {
       return cached;
    }
    _refreshPopularStories(ref, lang, cacheKey);
    return cached;
  }

  return _fetchPopularStories(ref, lang, cacheKey);
}

Future<void> _refreshPopularStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 1000 + (lang.hashCode % 1000)));
    _fetchPopularStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchPopularStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    final feedDoc = await _getAggregatedHomeFeedDoc(lang);
    final agg = _extractAggregatedSection(feedDoc, 'popular', limit: 10);
    if (agg != null && agg.isNotEmpty) {
      HiveCacheService.putList(cacheKey, agg);
      return agg;
    }

    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('language', isEqualTo: lang)
        .orderBy('stats.views', descending: true)
        .limit(30));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(30));
    }
    final mapped = _processStories(result.docs, sortByScore: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> originalStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}originalStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshOriginalStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchOriginalStories(ref, lang, cacheKey);
}

Future<void> _refreshOriginalStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 1500 + (lang.hashCode % 1000)));
    _fetchOriginalStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchOriginalStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    final feedDoc = await _getAggregatedHomeFeedDoc(lang);
    final agg = _extractAggregatedSection(
      feedDoc,
      'originals',
      shuffle: true,
      limit: 10,
    );
    if (agg != null && agg.isNotEmpty) {
      HiveCacheService.putList(cacheKey, agg);
      return agg;
    }

    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('language', isEqualTo: lang)
        .where('isOriginal', isEqualTo: true)
        .limit(20));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('isOriginal', isEqualTo: true)
          .limit(20));
    }
    final mapped = _processStories(result.docs, shuffle: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@riverpod
Future<QuerySnapshot> writersOfTheDay(Ref ref) async {
  DateTime now = DateTime.now();
  DateTime startOfToday = DateTime(now.year, now.month, now.day);

  // 1. Önce bugün aktif olan kullanıcıları dene (FirestoreHelper cache throttle ile)
  try {
    final activeSnap = await FirestoreHelper.getSmartData(
      FirebaseFirestore.instance
          .collection('users')
          .where('stats.last_active_date', isGreaterThanOrEqualTo: startOfToday)
          .limit(50),
      refreshInterval: const Duration(minutes: 30),
    ).timeout(const Duration(seconds: 8));

    final validDocs = activeSnap.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>? ?? {};
      if (data['isDeleted'] == true || data['deleted'] == true) return false;
      final name = (data['name'] as String?)?.trim() ?? '';
      if (name.isEmpty || name.startsWith('User_') || name.startsWith('user_') || name.toLowerCase() == 'user') return false;
      return true;
    }).toList();

    if (validDocs.length >= 3) {
      return activeSnap;
    }
  } catch (e) {
    debugPrint('⚠️ [writersOfTheDay] Active users query failed: $e');
  }

  // 2. Fallback: Son 7 gün içinde katılan kullanıcılar
  try {
    DateTime sevenDaysAgo = now.subtract(const Duration(days: 7));
    final recentSnap = await FirestoreHelper.getSmartData(
      FirebaseFirestore.instance
          .collection('users')
          .where('joinedAt', isGreaterThanOrEqualTo: sevenDaysAgo)
          .orderBy('joinedAt', descending: true)
          .limit(50),
      refreshInterval: const Duration(minutes: 30),
    ).timeout(const Duration(seconds: 8));

    if (recentSnap.docs.isNotEmpty) {
      return recentSnap;
    }
  } catch (e) {
    debugPrint('⚠️ [writersOfTheDay] Recent users query failed: $e');
  }

  // 3. Son Fallback: En son katılan kullanıcılar (joinIndex ile)
  return FirestoreHelper.getSmartData(
    FirebaseFirestore.instance
        .collection('users')
        .orderBy('joinIndex', descending: true)
        .limit(50),
    refreshInterval: const Duration(minutes: 30),
  ).timeout(const Duration(seconds: 8));
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> storiesOfTheDay(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}storiesOfTheDay_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshStoriesOfTheDay(ref, lang, cacheKey);
    return cached;
  }
  return _fetchStoriesOfTheDay(ref, lang, cacheKey);
}

Future<void> _refreshStoriesOfTheDay(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 2000 + (lang.hashCode % 1000)));
    _fetchStoriesOfTheDay(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchStoriesOfTheDay(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    final feedDoc = await _getAggregatedHomeFeedDoc(lang);
    final agg = _extractAggregatedSection(
      feedDoc,
      'liked',
      shuffle: true,
      limit: 10,
    );
    if (agg != null && agg.isNotEmpty) {
      HiveCacheService.putList(cacheKey, agg);
      return agg;
    }

    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('language', isEqualTo: lang)
        .orderBy('stats.likes', descending: true)
        .limit(50));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.likes', descending: true)
          .limit(50));
    }
    final mapped = _processStories(result.docs, shuffle: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> narratedStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}narratedStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshNarratedStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchNarratedStories(ref, lang, cacheKey);
}

Future<void> _refreshNarratedStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 2500 + (lang.hashCode % 1000)));
    _fetchNarratedStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchNarratedStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('language', isEqualTo: lang)
        .where('podcast.isEnabled', isEqualTo: true)
        .limit(30));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('podcast.isEnabled', isEqualTo: true)
          .limit(30));
    }
    final mapped = _processStories(result.docs, shuffle: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> completedStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}completedStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshCompletedStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchCompletedStories(ref, lang, cacheKey);
}

Future<void> _refreshCompletedStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 3000 + (lang.hashCode % 1000)));
    _fetchCompletedStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchCompletedStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    final feedDoc = await _getAggregatedHomeFeedDoc(lang);
    final agg = _extractAggregatedSection(feedDoc, 'completed', limit: 10);
    if (agg != null && agg.isNotEmpty) {
      HiveCacheService.putList(cacheKey, agg);
      return agg;
    }

    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('language', isEqualTo: lang)
        .where('isPublished', isEqualTo: true)
        .where('isCompleted', isEqualTo: true)
        .limit(30));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('isCompleted', isEqualTo: true)
          .limit(30));
    }
    final mapped = _processStories(result.docs, sortByScore: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> randomStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}randomStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshRandomStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchRandomStories(ref, lang, cacheKey);
}

Future<void> _refreshRandomStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 3500 + (lang.hashCode % 1000)));
    _fetchRandomStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchRandomStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('language', isEqualTo: lang)
        .where('isPublished', isEqualTo: true)
        .limit(50));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .limit(50));
    }
    final mapped = _processStories(result.docs, shuffle: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> smartRecommendations(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}smartRecommendations_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 5)) return cached;
    _refreshSmartRecommendations(ref, cacheKey);
    return cached;
  }
  return _fetchSmartRecommendations(ref, cacheKey);
}

Future<void> _refreshSmartRecommendations(Ref ref, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    _fetchSmartRecommendations(ref, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchSmartRecommendations(Ref ref, String cacheKey) async {
  final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    try {
      final lang = await ref.watch(contentLanguageProvider.future);
      final habit = await ReadingHabitService.instance.getProfile(
        userId: currentUserId.isEmpty ? null : currentUserId,
      );
      Map<String, dynamic> affinity = {
        for (final e in habit.genreWeights.entries) e.key: e.value,
      };
      List<String> topGenres = habit.topGenres(limit: 8);
      final List<String> recentTags = habit.topTags(limit: 12);
      Set<String> libraryStoryIds = {};

      if (currentUserId.isNotEmpty) {
        try {
          Map<String, dynamic>? userData = UserSessionStream.instance.latestData;
          if (userData == null) {
            final userDoc = await FirestoreHelper.getSmartDoc(
              FirebaseFirestore.instance.collection('users').doc(currentUserId),
              refreshInterval: const Duration(minutes: 15),
            );
            userData = userDoc.data() as Map<String, dynamic>?;
          }

          final serverAffinity =
              userData?['stats']?['genre_affinity'] as Map<String, dynamic>? ?? {};
          serverAffinity.forEach((k, v) {
            if (v is num) {
              final existing = (affinity[k] as num?)?.toDouble() ?? 0.0;
              if (v.toDouble() > existing) affinity[k] = v.toDouble();
            }
          });

          if (topGenres.isEmpty && affinity.isNotEmpty) {
            var sortedEntries = affinity.entries.toList()
              ..sort((a, b) =>
                  ((b.value as num?) ?? 0).compareTo((a.value as num?) ?? 0));
            topGenres = sortedEntries.take(8).map((e) => e.key).toList();
          } else if (topGenres.isEmpty) {
            topGenres = (userData?['genres'] as List?)
                    ?.map((e) => e.toString())
                    .toList() ??
                [];
          }

          final libSnap = await FirestoreHelper.getSmartData(
            FirebaseFirestore.instance
                .collection('users')
                .doc(currentUserId)
                .collection('library')
                .limit(60),
            refreshInterval: const Duration(minutes: 10),
          );
          libraryStoryIds = libSnap.docs.map((d) => d.id).toSet();
        } catch (_) {}
      }

      if (topGenres.length > 10) topGenres = topGenres.sublist(0, 10);

      final feedDoc = await _getAggregatedHomeFeedDoc(lang);
      final aggTrend = _extractAggregatedSection(feedDoc, 'trendingNow', limit: 15) ??
          _extractAggregatedSection(feedDoc, 'popular', limit: 15);
      final aggRising = _extractAggregatedSection(feedDoc, 'risingStars', limit: 15) ?? [];
      final aggFreshAuthors = _extractAggregatedSection(feedDoc, 'freshAuthors', limit: 12) ?? [];
      final aggLatest = _extractAggregatedSection(feedDoc, 'latest', limit: 12) ?? [];
      final Map<String, Map<String, dynamic>> mergedFreshMap = {};
      for (final s in [...aggRising, ...aggFreshAuthors, ...aggLatest]) {
        final sid = (s['_id'] ?? s['id'] ?? '').toString();
        if (sid.isNotEmpty) mergedFreshMap.putIfAbsent(sid, () => s);
      }
      final List<Map<String, dynamic>>? aggFresh =
          mergedFreshMap.isNotEmpty ? mergedFreshMap.values.toList() : null;

      // 1. Aday Havuzu A: Kullanıcının okuma alışkanlıklarına uygun türler & favori yazarlar
      final List<DocumentSnapshot> affinityDocs = [];
      if (topGenres.isNotEmpty) {
        var affResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('language', isEqualTo: lang)
            .where('categories', arrayContainsAny: topGenres)
            .limit(35));
        if (affResult.docs.isEmpty) {
          affResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .where('categories', arrayContainsAny: topGenres)
              .limit(30));
        }
        affinityDocs.addAll(affResult.docs);
      }

      // Favori yazarların yeni hikayelerini aday havuzuna ekle
      final topAuthorIds = (habit.authorWeights.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value)))
          .take(5)
          .map((e) => e.key)
          .where((id) => id.isNotEmpty)
          .toList();
      if (topAuthorIds.isNotEmpty) {
        try {
          final authorSnap = await FirestoreHelper.getSmartData(
            FirebaseFirestore.instance
                .collection('stories')
                .where('authorId', whereIn: topAuthorIds)
                .where('isPublished', isEqualTo: true)
                .limit(12),
            refreshInterval: const Duration(minutes: 20),
          );
          affinityDocs.addAll(authorSnap.docs);
        } catch (_) {}
      }

      // 2. Aday Havuzu B: Trend hikayeler (alışkanlıklara göre yeniden sıralanır)
      List<Map<String, dynamic>> scoredTrending;
      if (aggTrend != null && aggTrend.isNotEmpty) {
        scoredTrending = _processStoryMaps(
          aggTrend,
          userGenreAffinity: affinity,
          userRecentTags: recentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habit,
          sortByScore: true,
          limit: 12,
        );
      } else {
        var trendResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('language', isEqualTo: lang)
            .orderBy('stats.views', descending: true)
            .limit(25));
        if (trendResult.docs.isEmpty) {
          trendResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .orderBy('stats.views', descending: true)
              .limit(25));
        }
        scoredTrending = _processStories(
          trendResult.docs,
          userGenreAffinity: affinity,
          userRecentTags: recentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habit,
          sortByScore: true,
          limit: 12,
        );
      }

      // 3. Aday Havuzu C: Taze / Yeni Keşfedilen hikayeler
      List<Map<String, dynamic>> scoredFresh;
      if (aggFresh != null && aggFresh.isNotEmpty) {
        scoredFresh = _processStoryMaps(
          aggFresh,
          userGenreAffinity: affinity,
          userRecentTags: recentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habit,
          sortByScore: true,
          limit: 12,
        );
      } else {
        var freshResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('language', isEqualTo: lang)
            .orderBy('publishedDate', descending: true)
            .limit(25));
        if (freshResult.docs.isEmpty) {
          freshResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .orderBy('publishedDate', descending: true)
              .limit(25));
        }
        scoredFresh = _processStories(
          freshResult.docs,
          userGenreAffinity: affinity,
          userRecentTags: recentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habit,
          sortByScore: true,
          limit: 12,
        );
      }

      final scoredAffinity = _processStories(
        affinityDocs,
        userGenreAffinity: affinity,
        userRecentTags: recentTags,
        libraryStoryIds: libraryStoryIds,
        habitProfile: habit,
        sortByScore: true,
        limit: 18,
      );

      final blended = RecommendationEngine.blendStories(
        affinityStories: scoredAffinity.isNotEmpty ? scoredAffinity : scoredTrending,
        trendingStories: scoredTrending,
        freshStories: scoredFresh,
        limit: 14,
      );

      HiveCacheService.putList(cacheKey, blended);
      return blended;
    } catch (e) {
      final lang = await ref.watch(contentLanguageProvider.future);
      var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('language', isEqualTo: lang)
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(25));
      if (result.docs.isEmpty) {
        result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('stats.views', descending: true)
            .limit(25));
      }
      final mapped = _processStories(result.docs, sortByScore: true, limit: 12);
      HiveCacheService.putList(cacheKey, mapped);
      return mapped;
    }
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> youngAdultStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}youngAdultStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshYoungAdultStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchYoungAdultStories(ref, lang, cacheKey);
}

Future<void> _refreshYoungAdultStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 4500 + (lang.hashCode % 1000)));
    _fetchYoungAdultStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchYoungAdultStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('language', isEqualTo: lang)
        .where('categories', arrayContains: 'Genç Yetişkin')
        .limit(30));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('categories', arrayContains: 'Genç Yetişkin')
          .limit(30));
    }
    final mapped = _processStories(result.docs, sortByScore: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@Riverpod(keepAlive: true)
Future<List<Map<String, dynamic>>> newAdultStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}newAdultStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshNewAdultStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchNewAdultStories(ref, lang, cacheKey);
}

Future<void> _refreshNewAdultStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 5000 + (lang.hashCode % 1000)));
    _fetchNewAdultStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchNewAdultStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('language', isEqualTo: lang)
        .where('categories', arrayContains: 'Yeni Yetişkin')
        .limit(30));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('categories', arrayContains: 'Yeni Yetişkin')
          .limit(30));
    }
    final mapped = _processStories(result.docs, sortByScore: true, limit: 10);
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

@riverpod
Future<List<Map<String, dynamic>>> freshAuthorsStories(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}freshAuthorsStories_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshFreshAuthorsStories(ref, lang, cacheKey);
    return cached;
  }
  return _fetchFreshAuthorsStories(ref, lang, cacheKey);
}

Future<void> _refreshFreshAuthorsStories(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 5500 + (lang.hashCode % 1000)));
    _fetchFreshAuthorsStories(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchFreshAuthorsStories(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    try {
      // 1. Prefer server-compiled Wattpad-grade Fresh Authors / Rising Stars pool
      final feedDoc = await _getAggregatedHomeFeedDoc(lang);
      final aggFreshAuthors = _extractAggregatedSection(
            feedDoc,
            'freshAuthors',
            limit: 12,
          ) ??
          _extractAggregatedSection(
            feedDoc,
            'risingStars',
            limit: 12,
          );
      if (aggFreshAuthors != null && aggFreshAuthors.isNotEmpty) {
        HiveCacheService.putList(cacheKey, aggFreshAuthors);
        return aggFreshAuthors;
      }

      // 2. Fallback: recently published books diversified 1 story per author
      final recentSnap = await FirestoreHelper.getSmartData(FirebaseFirestore
          .instance
          .collection('stories')
          .where('language', isEqualTo: lang)
          .where('isPublished', isEqualTo: true)
          .orderBy('publishedDate', descending: true)
          .limit(35));

      final Map<String, DocumentSnapshot> onePerAuthor = {};
      for (final doc in recentSnap.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final authorId = (data['authorId'] ?? '').toString();
        if (authorId.isEmpty || onePerAuthor.containsKey(authorId)) continue;
        onePerAuthor[authorId] = doc;
        if (onePerAuthor.length >= 10) break;
      }

      final mapped = onePerAuthor.values
          .map((e) => Map<String, dynamic>.from(e.data() as Map<String, dynamic>)..['_id'] = e.id)
          .toList();
      if (mapped.isNotEmpty) {
        HiveCacheService.putList(cacheKey, mapped);
        return mapped;
      }

      final fallback = await FirestoreHelper.getSmartData(FirebaseFirestore
          .instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('publishedDate', descending: true)
          .limit(10));
      final fallbackMapped = fallback.docs
          .map((e) => Map<String, dynamic>.from(e.data() as Map<String, dynamic>)..['_id'] = e.id)
          .toList();
      HiveCacheService.putList(cacheKey, fallbackMapped);
      return fallbackMapped;
    } catch (e) {
      debugPrint('💎 [DEBUG] freshAuthorsStories ERROR: $e');
      return [];
    }
  };

  return _executeThrottled(fetcher);
}

@riverpod
Future<List<Map<String, dynamic>>> waitingToBeDiscovered(Ref ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final cacheKey = '${HiveCacheService.keyHome}waitingToBeDiscovered_$lang';

  final cached = HiveCacheService.getList(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshWaitingToBeDiscovered(ref, lang, cacheKey);
    return cached;
  }
  return _fetchWaitingToBeDiscovered(ref, lang, cacheKey);
}

Future<void> _refreshWaitingToBeDiscovered(Ref ref, String lang, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(Duration(milliseconds: 6000 + (lang.hashCode % 1000)));
    _fetchWaitingToBeDiscovered(ref, lang, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchWaitingToBeDiscovered(Ref ref, String lang, String cacheKey) async {
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    final feedDoc = await _getAggregatedHomeFeedDoc(lang);
    final agg = _extractAggregatedSection(
      feedDoc,
      'hiddenGems',
      shuffle: true,
      limit: 10,
    );
    if (agg != null && agg.isNotEmpty) {
      HiveCacheService.putList(cacheKey, agg);
      return agg;
    }

    // 1. Fetch stories with low/medium views but published for some time
    var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
        .collection('stories')
        .where('language', isEqualTo: lang)
        .where('isPublished', isEqualTo: true)
        .where('stats.views', isLessThan: 2000)
        .limit(50));

    if (result.docs.isEmpty) {
      result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('stats.views', isLessThan: 2000)
          .limit(50));
    }

    // 2. Filter for "Hidden Gems" (Long time since release, but high engagement ratio)
    var filtered = result.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>;
      final publishedAt = (data['publishedDate'] as Timestamp?)?.toDate();
      if (publishedAt == null) return false;

      // Must be at least 7 days old
      final age = DateTime.now().difference(publishedAt).inDays;
      return age >= 7;
    }).toList();

    // 3. Fallback if no specific hidden gems found
    if (filtered.isEmpty) {
      final mapped = _processStories(result.docs, shuffle: true, limit: 10);
      HiveCacheService.putList(cacheKey, mapped);
      return mapped;
    }

    // 4. Sort by Engagement Efficiency
    filtered.sort((a, b) {
      final scoreA = _calculateEngagementScore(a.data() as Map<String, dynamic>);
      final scoreB = _calculateEngagementScore(b.data() as Map<String, dynamic>);
      return scoreB.compareTo(scoreA);
    });

    final mapped = filtered.take(10).map((e) => e.data() as Map<String, dynamic>..['_id'] = e.id).toList();
    HiveCacheService.putList(cacheKey, mapped);
    return mapped;
  };

  return _executeThrottled(fetcher);
}

double _calculateEngagementScore(Map<String, dynamic> data) {
  final stats = data['stats'] as Map<String, dynamic>? ?? {};

  final int views = stats['views'] ?? 0;
  final int likes = stats['likes'] ?? 0;
  final int comments = stats['comments'] ?? 0;

  // Engagement Ratio Algorithm
  // (Likes + Comments) / Views
  // Highly engaging books get higher scores even with low views
  if (views == 0) return 0.0;
  return (likes * 2.0 + comments * 5.0) / views;
}

// generalStories removed - no longer a valid audience category

@riverpod
Future<List<Map<String, dynamic>>?> adultStories(Ref ref) async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return Future.value(null); // Or empty snapshot

  final cachedUser = UserSessionStream.instance.latestData;
  if (cachedUser != null && cachedUser['isAdultMode'] == false) {
    return Future.value(null);
  }
  if (cachedUser == null) {
    try {
      final userDoc = await FirestoreHelper.getSmartDoc(
        FirebaseFirestore.instance.collection('users').doc(user.uid),
        refreshInterval: const Duration(hours: 6),
      );
      if ((userDoc.data() as Map<String, dynamic>?)?['isAdultMode'] == false) {
        return Future.value(null);
      }
    } catch (_) {}
  }

  String? birthDateStr;
  try {
    final privateDoc = await FirestoreHelper.getSmartDoc(
      FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('private')
          .doc('account'),
      refreshInterval: const Duration(hours: 6),
    );
    birthDateStr = (privateDoc.data() as Map<String, dynamic>?)?['birthDate']
        ?.toString();
  } catch (_) {}

  if (birthDateStr == null || birthDateStr.isEmpty) {
    final cachedUser = UserSessionStream.instance.latestData;
    if (cachedUser != null) {
      birthDateStr = cachedUser['birthDate']?.toString();
    } else {
      final userDoc = await FirestoreHelper.getSmartDoc(
        FirebaseFirestore.instance.collection('users').doc(user.uid),
        refreshInterval: const Duration(hours: 6),
      );
      if (!userDoc.exists) return Future.value(null);
      birthDateStr =
          (userDoc.data() as Map<String, dynamic>?)?['birthDate']?.toString();
    }
  }

  if (birthDateStr == null || birthDateStr.isEmpty) return Future.value(null);

  // Parse birthDate (Assuming DD/MM/YYYY or similar, need to be robust)
  // Register form uses: "${selectedBirthDate!.day}/${selectedBirthDate!.month}/${selectedBirthDate!.year}"
  // Edit profile uses: "DD/MM/YYYY" (padded)
  // Some old data might use '.'
  try {
    String cleanDate = birthDateStr.replaceAll('.', '/').replaceAll('-', '/');
    List<String> parts = cleanDate.split('/');

    int day, month, year;
    if (parts.length == 3) {
      if (int.parse(parts[0]) > 31) {
        year = int.parse(parts[0]);
        month = int.parse(parts[1]);
        day = int.parse(parts[2]);
      } else {
        day = int.parse(parts[0]);
        month = int.parse(parts[1]);
        year = int.parse(parts[2]);
      }

      final birthDate = DateTime(year, month, day);
      final now = DateTime.now();
      int age = now.year - birthDate.year;
      if (now.month < birthDate.month ||
          (now.month == birthDate.month && now.day < birthDate.day)) {
        age--;
      }

      if (age < 18) return Future.value(null);
    } else {
      return Future.value(null);
    }
  } catch (e) {
    return Future.value(null);
  }

// If over 18, return adult content
  try {
    final lang = await ref.watch(contentLanguageProvider.future);
    final cacheKey = '${HiveCacheService.keyHome}adultStories_$lang';
    
    final cached = HiveCacheService.getList(cacheKey);
    if (cached != null && cached.isNotEmpty) {
      if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
      _refreshAdultStories(ref, cacheKey);
      return cached;
    }
    return _fetchAdultStories(ref, cacheKey);
  } catch (e) {
    debugPrint('🔴 [DEBUG] adultStories ERROR: $e');
    return null;
  }
}

Future<void> _refreshAdultStories(Ref ref, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(const Duration(milliseconds: 6500));
    _fetchAdultStories(ref, cacheKey);
  });
}

Future<List<Map<String, dynamic>>?> _fetchAdultStories(Ref ref, String cacheKey) async {
  try {
    final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
      final lang = await ref.watch(contentLanguageProvider.future);
      var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('language', isEqualTo: lang)
          .where('categories', arrayContains: 'Yetişkin')
          .limit(30));

      if (result.docs.isEmpty) {
        result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: 'Yetişkin')
            .limit(30));
      }
      debugPrint(
          '🔴 [DEBUG] adultStories: Found ${result.docs.length} stories');
      final mapped = _processStories(result.docs, sortByScore: true, limit: 10);
      HiveCacheService.putList(cacheKey, mapped);
      return mapped;
    };

    return await _executeThrottled(fetcher);
  } catch (e) {
    debugPrint('🔴 [DEBUG] adultStories ERROR: $e');
    return null;
  }
}

/// --- ALGORITHM HELPERS ---

/// Calculates an algorithmic score using the habit-aware RecommendationEngine
double _calculateScore(
  Map<String, dynamic> data, {
  Map<String, dynamic>? userGenreAffinity,
  List<String>? userRecentTags,
  Set<String>? libraryStoryIds,
  UserHabitProfile? habitProfile,
}) {
  return RecommendationEngine.calculateStoryScore(
    data,
    userGenreAffinity: userGenreAffinity,
    userRecentTags: userRecentTags,
    libraryStoryIds: libraryStoryIds,
    habitProfile: habitProfile,
  );
}

/// Scores and sorts pre-serialized story maps from aggregated discovery feeds.
List<Map<String, dynamic>> _processStoryMaps(
  List<Map<String, dynamic>> maps, {
  bool shuffle = false,
  bool sortByScore = false,
  Map<String, dynamic>? userGenreAffinity,
  List<String>? userRecentTags,
  Set<String>? libraryStoryIds,
  UserHabitProfile? habitProfile,
  int limit = 10,
}) {
  final uniqueMaps = <String, Map<String, dynamic>>{};
  for (final m in maps) {
    final id = m['_id']?.toString() ?? '';
    if (id.isNotEmpty) uniqueMaps[id] = m;
  }
  final processed = uniqueMaps.values.toList();
  if (sortByScore) {
    processed.sort((a, b) => _calculateScore(
          b,
          userGenreAffinity: userGenreAffinity,
          userRecentTags: userRecentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habitProfile,
        ).compareTo(_calculateScore(
          a,
          userGenreAffinity: userGenreAffinity,
          userRecentTags: userRecentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habitProfile,
        )));
  } else if (shuffle) {
    processed.shuffle();
  }
  return processed.take(limit).toList();
}

/// Helper to process story lists: Deduplicate -> (Shuffle OR Sort) -> Limit -> convert to Map
List<Map<String, dynamic>> _processStories(
  List<DocumentSnapshot> docs, {
  bool shuffle = false,
  bool sortByScore = false,
  Map<String, dynamic>? userGenreAffinity,
  List<String>? userRecentTags,
  Set<String>? libraryStoryIds,
  UserHabitProfile? habitProfile,
  int limit = 10,
}) {
  // 1. Deduplication (just in case)
  final uniqueDocs = <String, DocumentSnapshot>{};
  for (var doc in docs) {
    uniqueDocs[doc.id] = doc;
  }

  // Convert to maps right away
  var processed = uniqueDocs.values.map((d) {
    final map = d.data() as Map<String, dynamic>;
    map['_id'] = d.id; // Store document ID inside map
    return map;
  }).toList();

  // 2. Scoring / Sorting
  if (sortByScore) {
    processed.sort((a, b) => _calculateScore(
          b,
          userGenreAffinity: userGenreAffinity,
          userRecentTags: userRecentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habitProfile,
        ).compareTo(_calculateScore(
          a,
          userGenreAffinity: userGenreAffinity,
          userRecentTags: userRecentTags,
          libraryStoryIds: libraryStoryIds,
          habitProfile: habitProfile,
        )));
  } else if (shuffle) {
    processed.shuffle();
  }

  // 3. Limit
  return processed.take(limit).toList();
}
