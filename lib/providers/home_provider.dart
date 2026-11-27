import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/firestore_helper.dart';
import 'locale_provider.dart';

import '../services/hive_cache_service.dart';
import '../services/recommendation_engine.dart';

part 'home_provider.g.dart';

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

/// Maps device locale to supported content language code
String _getDeviceLanguageCode([String? overrideCode]) {
  const supportedLanguages = [
    'tr',
    'en',
    'de',
    'fr',
    'es',
    'it',
    'pt',
    'ru',
    'zh',
    'hi',
    'ja',
    'ko',
    'ar'
  ];

  if (overrideCode != null && supportedLanguages.contains(overrideCode)) {
    return overrideCode;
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

    final result = await FirebaseFirestore.instance
        .collection('stories')
        .where(FieldPath.documentId, whereIn: storyIds)
        .where('isPublished', isEqualTo: true)
        .get();

    final storyMap = {for (var doc in result.docs) doc.id: doc};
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
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) {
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

  // 1. Önce bugün aktif olan kullanıcıları dene
  try {
    final activeSnap = await FirebaseFirestore.instance
        .collection('users')
        .where('stats.last_active_date', isGreaterThanOrEqualTo: startOfToday)
        .limit(50)
        .get()
        .timeout(const Duration(seconds: 8));

    // Bozuk profilleri filtrele (User_xxx, silinmiş vb.)
    final validDocs = activeSnap.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>? ?? {};
      if (data['isDeleted'] == true || data['deleted'] == true) return false;
      final name = (data['name'] as String?)?.trim() ?? '';
      // User_xxx isimli bozuk profilleri gösterme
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
    final recentSnap = await FirebaseFirestore.instance
        .collection('users')
        .where('joinedAt', isGreaterThanOrEqualTo: sevenDaysAgo)
        .orderBy('joinedAt', descending: true)
        .limit(50)
        .get()
        .timeout(const Duration(seconds: 8));

    if (recentSnap.docs.isNotEmpty) {
      return recentSnap;
    }
  } catch (e) {
    debugPrint('⚠️ [writersOfTheDay] Recent users query failed: $e');
  }

  // 3. Son Fallback: En son katılan kullanıcılar (joinIndex ile)
  return FirebaseFirestore.instance
      .collection('users')
      .orderBy('joinIndex', descending: true)
      .limit(50)
      .get()
      .timeout(const Duration(seconds: 8));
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
    if (HiveCacheService.isFresh(cacheKey, maxAgeMinutes: 60)) return cached;
    _refreshSmartRecommendations(ref, cacheKey);
    return cached;
  }
  return _fetchSmartRecommendations(ref, cacheKey);
}

Future<void> _refreshSmartRecommendations(Ref ref, String cacheKey) async {
  Future.microtask(() async {
    await Future.delayed(const Duration(milliseconds: 4000));
    _fetchSmartRecommendations(ref, cacheKey);
  });
}

Future<List<Map<String, dynamic>>> _fetchSmartRecommendations(Ref ref, String cacheKey) async {
  final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final Future<List<Map<String, dynamic>>> Function() fetcher = () async {
    try {
      final lang = await ref.watch(contentLanguageProvider.future);
      Map<String, dynamic> affinity = {};
      List<String> topGenres = [];
      Set<String> libraryStoryIds = {};

      if (currentUserId.isNotEmpty) {
        try {
          final userDoc = await FirestoreHelper.getSmartDoc(
              FirebaseFirestore.instance.collection('users').doc(currentUserId));
          final userData = userDoc.data() as Map<String, dynamic>?;

          // Get genre affinity map
          affinity = userData?['stats']?['genre_affinity'] as Map<String, dynamic>? ?? {};

          if (affinity.isNotEmpty) {
            var sortedEntries = affinity.entries.toList()
              ..sort((a, b) => (b.value as int).compareTo(a.value as int));
            topGenres = sortedEntries.take(5).map((e) => e.key).toList();
          } else {
            topGenres = (userData?['genres'] as List?)?.map((e) => e.toString()).toList() ?? [];
          }

          // User's library stories to deprioritize already read
          final libSnap = await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .collection('library')
              .limit(40)
              .get();
          libraryStoryIds = libSnap.docs.map((d) => d.id).toSet();
        } catch (_) {}
      }

      if (topGenres.length > 10) topGenres = topGenres.sublist(0, 10);

      // 1. Aday Havuzu A: Kullanıcının ilgi duyduğu türler
      List<DocumentSnapshot> affinityDocs = [];
      if (topGenres.isNotEmpty) {
        var affResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('language', isEqualTo: lang)
            .where('categories', arrayContainsAny: topGenres)
            .limit(25));
        if (affResult.docs.isEmpty) {
          affResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .where('categories', arrayContainsAny: topGenres)
              .limit(25));
        }
        affinityDocs = affResult.docs;
      }

      // 2. Aday Havuzu B: Platform geneli en yüksek etkileşimli trend hikayeler
      var trendResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('language', isEqualTo: lang)
          .orderBy('stats.views', descending: true)
          .limit(20));
      if (trendResult.docs.isEmpty) {
        trendResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('stats.views', descending: true)
            .limit(20));
      }

      // 3. Aday Havuzu C: Taze / Yeni Keşfedilen hikayeler
      var freshResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('language', isEqualTo: lang)
          .orderBy('createdAt', descending: true)
          .limit(20));
      if (freshResult.docs.isEmpty) {
        freshResult = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('createdAt', descending: true)
            .limit(20));
      }

      // Her aday grubunu RecommendationEngine ile skorla
      final scoredAffinity = _processStories(
        affinityDocs,
        userGenreAffinity: affinity,
        libraryStoryIds: libraryStoryIds,
        sortByScore: true,
        limit: 15,
      );
      final scoredTrending = _processStories(
        trendResult.docs,
        userGenreAffinity: affinity,
        libraryStoryIds: libraryStoryIds,
        sortByScore: true,
        limit: 10,
      );
      final scoredFresh = _processStories(
        freshResult.docs,
        userGenreAffinity: affinity,
        libraryStoryIds: libraryStoryIds,
        sortByScore: true,
        limit: 10,
      );

      // TikTok & Instagram tarzı 80/20 kuralı ile çeşitlilik harmanlaması
      final blended = RecommendationEngine.blendStories(
        affinityStories: scoredAffinity.isNotEmpty ? scoredAffinity : scoredTrending,
        trendingStories: scoredTrending,
        freshStories: scoredFresh,
        limit: 12,
      );

      HiveCacheService.putList(cacheKey, blended);
      return blended;
    } catch (e) {
      // Fallback
      final lang = await ref.watch(contentLanguageProvider.future);
      var result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
          .collection('stories')
          .where('language', isEqualTo: lang)
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(20));
      if (result.docs.isEmpty) {
        result = await FirestoreHelper.getSmartData(FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('stats.views', descending: true)
            .limit(20));
      }
      final mapped = _processStories(result.docs, shuffle: true, limit: 10);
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
      // 1. Get recent authors (newly joined)
      final authorsSnap = await FirestoreHelper.getSmartData(FirebaseFirestore
          .instance
          .collection('users')
          .orderBy('joinedAt', descending: true)
          .limit(20));

      // 2. Collect author IDs that have works
      final authorIds = <String>[];
      for (var authorDoc in authorsSnap.docs) {
        final userData = authorDoc.data() as Map<String, dynamic>;
        final int worksCount = userData['stats']?['works'] ?? 0;
        if (worksCount > 0) {
          authorIds.add(authorDoc.id);
        }
      }

      if (authorIds.isEmpty) {
        final fallback = await FirestoreHelper.getSmartData(FirebaseFirestore
            .instance
            .collection('stories')
            .where('language', isEqualTo: lang)
            .where('isPublished', isEqualTo: true)
            .limit(10));
        final mapped = fallback.docs.map((e) => e.data() as Map<String, dynamic>..['_id'] = e.id).toList();
        HiveCacheService.putList(cacheKey, mapped);
        return mapped;
      }

      // 3. Batch fetch stories for all authors at once (whereIn max 30)
      // Split into chunks of 10 for whereIn limit
      List<DocumentSnapshot> allStories = [];
      for (int i = 0; i < authorIds.length; i += 10) {
        final chunk = authorIds.sublist(i, (i + 10).clamp(0, authorIds.length));
        final storySnap = await FirestoreHelper.getSmartData(FirebaseFirestore
            .instance
            .collection('stories')
            .where('authorId', whereIn: chunk)
            .where('isPublished', isEqualTo: true)
            .orderBy('publishedDate', descending: false)
            .limit(50));
        allStories.addAll(storySnap.docs);
      }

      // 4. Pick the earliest story per author (client-side)
      final Map<String, DocumentSnapshot> firstStoryPerAuthor = {};
      for (var doc in allStories) {
        final data = doc.data() as Map<String, dynamic>;
        final authorId = data['authorId'] as String? ?? '';
        if (!firstStoryPerAuthor.containsKey(authorId)) {
          firstStoryPerAuthor[authorId] = doc;
        }
      }

      final firstStories = firstStoryPerAuthor.values.take(10).toList();

      if (firstStories.isEmpty) {
        final fallback = await FirestoreHelper.getSmartData(FirebaseFirestore
            .instance
            .collection('stories')
            .where('language', isEqualTo: lang)
            .where('isPublished', isEqualTo: true)
            .limit(10));
        final mapped = fallback.docs.map((e) => e.data() as Map<String, dynamic>..['_id'] = e.id).toList();
        HiveCacheService.putList(cacheKey, mapped);
        return mapped;
      }

      final mapped = firstStories.map((e) => e.data() as Map<String, dynamic>..['_id'] = e.id).toList();
      HiveCacheService.putList(cacheKey, mapped);
      return mapped;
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

  final userDoc =
      await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
  if (!userDoc.exists) return Future.value(null);

  final data = userDoc.data();
  if (data == null || !data.containsKey('birthDate')) return Future.value(null);

  String? birthDateStr = data['birthDate'];
  if (birthDateStr == null) return Future.value(null);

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

/// Calculates an algorithmic score using the RecommendationEngine
double _calculateScore(
  Map<String, dynamic> data, {
  Map<String, dynamic>? userGenreAffinity,
  Set<String>? libraryStoryIds,
}) {
  return RecommendationEngine.calculateStoryScore(
    data,
    userGenreAffinity: userGenreAffinity,
    libraryStoryIds: libraryStoryIds,
  );
}

/// Helper to process story lists: Deduplicate -> (Shuffle OR Sort) -> Limit -> convert to Map
List<Map<String, dynamic>> _processStories(
  List<DocumentSnapshot> docs, {
  bool shuffle = false,
  bool sortByScore = false,
  Map<String, dynamic>? userGenreAffinity,
  Set<String>? libraryStoryIds,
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
          libraryStoryIds: libraryStoryIds,
        ).compareTo(_calculateScore(
          a,
          userGenreAffinity: userGenreAffinity,
          libraryStoryIds: libraryStoryIds,
        )));
  } else if (shuffle) {
    processed.shuffle();
  }

  // 3. Limit
  return processed.take(limit).toList();
}
