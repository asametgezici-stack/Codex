import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart' show compute;
import '../database/app_database.dart';
import '../database/models/cached_story.dart';
import '../database/models/cached_chapter.dart';
import '../database/models/cached_user.dart';
import '../database/models/sync_status.dart';
import 'firestore_helper.dart';
import 'hive_cache_service.dart';
import 'user_session_stream.dart';

/// Pre-loading service that warms local caches on app startup
/// while sharing aggregated feed documents with [HomeProvider] and UI grids.
class PreloadService {
  static FirebaseFirestore get _firestore => FirebaseFirestore.instance;
  static FirebaseAuth get _auth => FirebaseAuth.instance;

  static bool _isLoadingCritical = false;
  static bool _isLoadingExtended = false;
  static bool _criticalDataLoaded = false;

  static double _progress = 0.0;
  static String _currentTask = '';

  static double get progress => _progress;
  static String get currentTask => _currentTask;
  static bool get isCriticalDataLoaded => _criticalDataLoaded;

  // ==================== PHASE 1: CRITICAL DATA ====================

  /// Warms essential caches without blocking UI startup.
  static Future<void> loadCriticalData() async {
    if (_isLoadingCritical || _criticalDataLoaded) {
      debugPrint('⏭️ Critical data already loading or loaded');
      return;
    }

    _isLoadingCritical = true;
    _progress = 0.0;

    try {
      debugPrint('🚀 Starting PHASE 1: Critical Data Loading (OPTIMIZED)...');

      final connectivity = await Connectivity().checkConnectivity().timeout(
        const Duration(seconds: 2),
        onTimeout: () => [ConnectivityResult.wifi],
      );

      if (connectivity.contains(ConnectivityResult.none)) {
        debugPrint('📵 No internet - using cached data only');
        _criticalDataLoaded = true;
        _isLoadingCritical = false;
        return;
      }

      final String lang = _getDeviceLanguageCode();
      final bool hasFreshHomeCache = HiveCacheService.isFresh(
        '${HiveCacheService.keyHome}popularStories_$lang',
        maxAgeMinutes: 45,
      );
      final bool needsCriticalSync = AppDatabase.shouldSync('critical_data');

      if (!needsCriticalSync &&
          hasFreshHomeCache &&
          AppDatabase.getCategories().isNotEmpty) {
        debugPrint('⏭️ PHASE 1 skipped — critical cache already fresh');
        _progress = 1.0;
        _currentTask = 'Ready!';
        _criticalDataLoaded = true;
        return;
      }

      _currentTask = 'Loading vital data...';

      await Future.wait([
        _loadCurrentUserProfile()
            .catchError((e) => debugPrint('Error user profile: $e')),
        _loadCategories().catchError((e) => debugPrint('Error categories: $e')),
        _loadAggregatedCategoryCounts()
            .catchError((e) => debugPrint('Error category counts: $e')),
      ]);
      _progress = 0.35;

      _currentTask = 'Loading story feeds...';
      final bool seededFromAggregate =
          await _loadAggregatedHomeFeed(lang: lang);

      if (!seededFromAggregate) {
        await Future.wait([
          _loadTrendingStories(lang: lang, limit: 12)
              .catchError((e) => debugPrint('Error trending: $e')),
          _loadFeaturedContent(lang: lang, limit: 12)
              .catchError((e) => debugPrint('Error featured: $e')),
          _loadOriginalStories(lang: lang, limit: 12)
              .catchError((e) => debugPrint('Error originals: $e')),
        ]);
      }
      _progress = 0.8;

      _currentTask = 'Preparing reading environment...';
      final trendingIds = AppDatabase.getTrendingStoryIds();
      if (trendingIds.isNotEmpty) {
        await _preloadStoryChapters(trendingIds.first, limit: 3);
      }

      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'critical_data',
        lastSyncTime: DateTime.now(),
        itemsSynced: trendingIds.length,
        isFullSync: true,
      ));

      _progress = 1.0;
      _currentTask = 'Ready!';
      _criticalDataLoaded = true;

      debugPrint('✅ PHASE 1 Complete (Seeded Unified Home & AppDatabase Cache)');
    } catch (e) {
      debugPrint('❌ Error loading critical data: $e');
      _criticalDataLoaded = true;
    } finally {
      _isLoadingCritical = false;
    }
  }

  /// Reads the single pre-compiled `app_config/home_feed_{lang}` document
  /// and seeds both [HiveCacheService] (for HomeProvider) and [AppDatabase].
  static Future<bool> _loadAggregatedHomeFeed({required String lang}) async {
    try {
      final doc = await FirestoreHelper.getSmartDoc(
        _firestore.collection('app_config').doc('home_feed_$lang'),
        refreshInterval: const Duration(minutes: 30),
      );
      if (!doc.exists || doc.data() == null) return false;

      final data = Map<String, dynamic>.from(doc.data()! as Map);
      await HiveCacheService.put(
        '${HiveCacheService.keyHome}aggregated_$lang',
        data,
      );

      final sections = <String, String>{
        'popular': '${HiveCacheService.keyHome}popularStories_$lang',
        'liked': '${HiveCacheService.keyHome}storiesOfTheDay_$lang',
        'originals': '${HiveCacheService.keyHome}originalStories_$lang',
        'completed': '${HiveCacheService.keyHome}completedStories_$lang',
        'hiddenGems': '${HiveCacheService.keyHome}waitingToBeDiscovered_$lang',
      };

      final List<CachedStory> toCache = [];
      final Set<String> seenIds = {};
      final List<String> trendingIds = [];

      for (final entry in sections.entries) {
        final rawList = data[entry.key];
        if (rawList is! List || rawList.isEmpty) continue;

        final normalized = rawList
            .whereType<Map>()
            .map((e) => _normalizeFeedItem(Map<String, dynamic>.from(e)))
            .toList();

        if (normalized.isNotEmpty) {
          await HiveCacheService.putList(entry.value, normalized);
          for (final item in normalized) {
            final id = item['_id']?.toString() ?? '';
            if (id.isEmpty) continue;
            if (entry.key == 'popular' && trendingIds.length < 15) {
              trendingIds.add(id);
            }
            if (seenIds.add(id)) {
              toCache.add(CachedStory.fromFirestore(item, id));
            }
          }
        }
      }

      if (toCache.isNotEmpty) {
        await AppDatabase.saveStories(toCache);
      }
      if (trendingIds.isNotEmpty) {
        await AppDatabase.saveTrendingIds(trendingIds);
      }

      return toCache.isNotEmpty;
    } catch (e) {
      debugPrint('⚠️ Aggregated home_feed_$lang preload unavailable: $e');
      return false;
    }
  }

  static Future<void> _loadAggregatedCategoryCounts() async {
    try {
      final doc = await FirestoreHelper.getSmartDoc(
        _firestore.collection('app_config').doc('category_counts'),
        refreshInterval: const Duration(minutes: 60),
      );
      if (!doc.exists || doc.data() == null) return;
      final data = Map<String, dynamic>.from(doc.data()! as Map);
      final rawCounts = data['counts'];
      if (rawCounts is Map) {
        final parsed = <String, int>{};
        rawCounts.forEach((key, value) {
          if (value is num) parsed[key.toString()] = value.toInt();
        });
        await AppDatabase.saveCategoryCounts(parsed);
        await HiveCacheService.put('category_counts_doc', {
          'counts': parsed,
          'totalPublished': data['totalPublished'] ?? 0,
        });
      }
    } catch (e) {
      debugPrint('⚠️ Category counts preload failed: $e');
    }
  }

  static Map<String, dynamic> _normalizeFeedItem(Map<String, dynamic> item) {
    final normalized = Map<String, dynamic>.from(item);
    for (final key in ['publishedDate', 'createdAt']) {
      final val = normalized[key];
      if (val is int) {
        normalized[key] =
            DateTime.fromMillisecondsSinceEpoch(val).toIso8601String();
      }
    }
    return normalized;
  }

  // ==================== PHASE 2: EXTENDED DATA ====================

  static Future<void> loadExtendedDataInBackground() async {
    if (_isLoadingExtended) {
      debugPrint('⏭️ Extended data already loading');
      return;
    }

    // Throttle extended background prefetch to at most once every 6 hours.
    final extStatus = AppDatabase.getSyncStatus('extended_data');
    if (extStatus != null &&
        DateTime.now().difference(extStatus.lastSyncTime) <
            const Duration(hours: 6)) {
      debugPrint('⏭️ Extended data cache still within 6h window');
      return;
    }

    _isLoadingExtended = true;

    try {
      debugPrint('🔄 Starting PHASE 2: Extended Data Loading (background)...');

      await Future.delayed(const Duration(seconds: 2));

      final connectivity = await Connectivity().checkConnectivity();
      if (connectivity.contains(ConnectivityResult.none)) return;

      await _loadUserLibrary();
      await _loadFollowedAuthors();
      await _loadRecentlyReadChapters();

      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'extended_data',
        lastSyncTime: DateTime.now(),
        itemsSynced: 1,
        isFullSync: false,
      ));

      debugPrint('✅ PHASE 2 Complete: Extended data loaded');
    } catch (e) {
      debugPrint('❌ Error loading extended data: $e');
    } finally {
      _isLoadingExtended = false;
    }
  }

  // ==================== PHASE 3: PREDICTIVE LOADING ====================

  static Future<void> loadPredictiveData({
    List<String>? categoryIds,
    List<String>? authorIds,
    List<String>? storyIds,
  }) async {
    try {
      debugPrint('🎯 PHASE 3: Predictive loading...');

      if (categoryIds != null && categoryIds.isNotEmpty) {
        for (final categoryId in categoryIds.take(3)) {
          await _loadStoriesByCategory(categoryId, limit: 10);
        }
      }

      if (authorIds != null && authorIds.isNotEmpty) {
        for (final authorId in authorIds.take(5)) {
          await _loadAuthorStories(authorId, limit: 5);
        }
      }

      if (storyIds != null && storyIds.isNotEmpty) {
        for (final storyId in storyIds.take(3)) {
          await _preloadStoryChapters(storyId, limit: 5);
        }
      }

      debugPrint('✅ PHASE 3: Predictive data loaded');
    } catch (e) {
      debugPrint('❌ Error in predictive loading: $e');
    }
  }

  // ==================== HELPER METHODS ====================

  static Future<void> _loadCurrentUserProfile() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      // Reuse already-active shared session snapshot if present
      final cachedData = UserSessionStream.instance.latestData;
      if (cachedData != null) {
        await AppDatabase.saveUser(
            CachedUser.fromFirestore(cachedData, user.uid));
        return;
      }

      final doc = await FirestoreHelper.getSmartDoc(
        _firestore.collection('users').doc(user.uid),
        refreshInterval: const Duration(minutes: 15),
      );
      if (doc.exists && doc.data() != null) {
        final cachedUser = CachedUser.fromFirestore(
            doc.data()! as Map<String, dynamic>, user.uid);
        await AppDatabase.saveUser(cachedUser);
        debugPrint('👤 User profile cached: ${cachedUser.username}');
      }
    } catch (e) {
      debugPrint('❌ Error loading user profile: $e');
    }
  }

  static Future<void> _loadCategories() async {
    try {
      if (AppDatabase.getCategories().isNotEmpty &&
          !AppDatabase.shouldSync('categories_meta')) {
        return;
      }
      final snapshot = await FirestoreHelper.getSmartData(
        _firestore.collection('categories').orderBy('order'),
        refreshInterval: const Duration(hours: 12),
      );

      final categories = snapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data() as Map<String, dynamic>})
          .toList();

      await AppDatabase.saveCategories(categories);
      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'categories_meta',
        lastSyncTime: DateTime.now(),
        itemsSynced: categories.length,
        isFullSync: false,
      ));
      debugPrint('📚 Categories cached: ${categories.length} items');
    } catch (e) {
      debugPrint('❌ Error loading categories: $e');
    }
  }

  static List<CachedStory> _convertStories(List<Map<String, dynamic>> rawList) {
    return CachedStory.fromFirestoreList(rawList);
  }

  static Future<void> _loadTrendingStories({
    required int limit,
    String? lang,
    int offset = 0,
  }) async {
    try {
      Query query = _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true);

      if (lang != null) {
        query = query.where('language', isEqualTo: lang);
      }

      query = query.orderBy('stats.views', descending: true).limit(limit);

      final snapshot = await query.get();
      if (snapshot.docs.isEmpty && lang != null) {
        return _loadTrendingStories(limit: limit, offset: offset);
      }

      if (snapshot.docs.isEmpty) return;

      final rawData = snapshot.docs
          .map((doc) => {
                'id': doc.id,
                'data': doc.data() as Map<String, dynamic>,
              })
          .toList();

      final List<CachedStory> storiesToCache =
          await compute(_convertStories, rawData);
      final List<String> storyIds = storiesToCache.map((s) => s.id).toList();

      await AppDatabase.saveStories(storiesToCache);

      if (offset == 0) {
        await AppDatabase.saveTrendingIds(storyIds);
      }
      debugPrint('🔥 Trending stories loaded: ${storiesToCache.length}');
    } catch (e) {
      debugPrint('❌ Error loading trending stories: $e');
    }
  }

  static Future<void> _loadOriginalStories(
      {required int limit, String? lang}) async {
    try {
      Query query = _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('isOriginal', isEqualTo: true);

      if (lang != null) {
        query = query.where('language', isEqualTo: lang);
      }

      final snapshot = await query.limit(limit).get();
      if (snapshot.docs.isEmpty) return;

      final rawData = snapshot.docs
          .map((doc) => {
                'id': doc.id,
                'data': doc.data() as Map<String, dynamic>,
              })
          .toList();

      final List<CachedStory> storiesToCache =
          await compute(_convertStories, rawData);

      await AppDatabase.saveStories(storiesToCache);
      debugPrint('✨ Original stories cached: ${storiesToCache.length}');
    } catch (e) {
      debugPrint('❌ Error loading original stories: $e');
    }
  }

  /// Load user's library (batched in chunks of 30 per Firestore limit).
  static Future<void> _loadUserLibrary() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('library')
          .limit(20)
          .get();

      final storyIds = snapshot.docs
          .map((doc) => doc.data()['storyId'] as String?)
          .where((id) => id != null)
          .cast<String>()
          .toSet()
          .toList();

      if (storyIds.isEmpty) return;

      final List<CachedStory> storiesToCache = [];
      for (var i = 0; i < storyIds.length; i += 30) {
        final batch = storyIds.sublist(i, (i + 30).clamp(0, storyIds.length));
        try {
          final storySnap = await _firestore
              .collection('stories')
              .where(FieldPath.documentId, whereIn: batch)
              .get();
          for (final storyDoc in storySnap.docs) {
            storiesToCache
                .add(CachedStory.fromFirestore(storyDoc.data(), storyDoc.id));
          }
        } catch (_) {}
      }

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('📖 User library cached: ${storyIds.length} stories (batch)');
    } catch (e) {
      debugPrint('❌ Error loading user library: $e');
    }
  }

  /// Load followed authors (batched in chunks of 30 per Firestore limit).
  static Future<void> _loadFollowedAuthors() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('following')
          .limit(30)
          .get();

      final authorIds = snapshot.docs.map((doc) => doc.id).toList();
      if (authorIds.isEmpty) return;

      final List<CachedUser> usersToCache = [];
      for (var i = 0; i < authorIds.length; i += 30) {
        final batch = authorIds.sublist(i, (i + 30).clamp(0, authorIds.length));
        final authorSnap = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: batch)
            .get();
        for (final authorDoc in authorSnap.docs) {
          usersToCache
              .add(CachedUser.fromFirestore(authorDoc.data(), authorDoc.id));
        }
      }

      if (usersToCache.isNotEmpty) {
        await AppDatabase.saveUsers(usersToCache);
      }

      debugPrint('👥 Followed authors cached: ${authorIds.length} users (batch)');
    } catch (e) {
      debugPrint('❌ Error loading followed authors: $e');
    }
  }

  static Future<void> _loadRecentlyReadChapters() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('reading_progress')
          .orderBy('lastReadAt', descending: true)
          .limit(10)
          .get();

      final Map<String, List<String>> storyChapterMap = {};
      for (final doc in snapshot.docs) {
        final storyId = doc.data()['storyId'] as String?;
        final chapterId = doc.data()['currentChapter'] as String?;
        if (storyId != null && chapterId != null) {
          storyChapterMap.putIfAbsent(storyId, () => []).add(chapterId);
        }
      }

      if (storyChapterMap.isEmpty) return;

      final List<CachedChapter> chaptersToCache = [];
      for (final entry in storyChapterMap.entries) {
        final storyId = entry.key;
        final chapterIds = entry.value;
        final chapterDocs = await Future.wait(
          chapterIds.take(10).map(
                (chapterId) => _firestore
                    .collection('stories')
                    .doc(storyId)
                    .collection('chapters')
                    .doc(chapterId)
                    .get()
                    .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
                    .catchError((_) => null),
              ),
        );
        for (final chapterDoc in chapterDocs) {
          if (chapterDoc == null ||
              !chapterDoc.exists ||
              chapterDoc.data() == null) {
            continue;
          }
          chaptersToCache.add(CachedChapter.fromFirestore(
            chapterDoc.data()!,
            chapterDoc.id,
            storyId,
          ));
        }
      }

      if (chaptersToCache.isNotEmpty) {
        await AppDatabase.saveChapters(chaptersToCache);
      }

      debugPrint('📄 Recent chapters cached (batch by story)');
    } catch (e) {
      debugPrint('❌ Error loading recent chapters: $e');
    }
  }

  static Future<void> _loadFeaturedContent(
      {int limit = 15, String? lang}) async {
    try {
      Query query = _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('isFeatured', isEqualTo: true);

      if (lang != null) {
        query = query.where('language', isEqualTo: lang);
      }

      final snapshot = await query.limit(limit).get();
      if (snapshot.docs.isEmpty && lang != null) {
        return _loadFeaturedContent(limit: limit);
      }

      if (snapshot.docs.isEmpty) return;

      final rawData = snapshot.docs
          .map((doc) => {
                'id': doc.id,
                'data': doc.data() as Map<String, dynamic>,
              })
          .toList();

      final List<CachedStory> storiesToCache =
          await compute(_convertStories, rawData);

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('⭐ Featured content loaded: ${snapshot.docs.length} stories');
    } catch (e) {
      debugPrint('❌ Error loading featured content: $e');
    }
  }

  static Future<void> _loadStoriesByCategory(String categoryId,
      {int limit = 10}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('categories', arrayContains: categoryId)
          .where('isPublished', isEqualTo: true)
          .limit(limit)
          .get();

      final List<CachedStory> storiesToCache = snapshot.docs
          .map((doc) =>
              CachedStory.fromFirestore(doc.data(), doc.id))
          .toList();

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint(
          '📂 Category stories loaded: ${snapshot.docs.length} for $categoryId');
    } catch (e) {
      debugPrint('❌ Error loading category stories: $e');
    }
  }

  static Future<void> _loadAuthorStories(String authorId,
      {int limit = 5}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('authorId', isEqualTo: authorId)
          .where('isPublished', isEqualTo: true)
          .limit(limit)
          .get();

      final List<CachedStory> storiesToCache = snapshot.docs
          .map((doc) =>
              CachedStory.fromFirestore(doc.data(), doc.id))
          .toList();

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint(
          '✍️ Author stories loaded: ${snapshot.docs.length} for $authorId');
    } catch (e) {
      debugPrint('❌ Error loading author stories: $e');
    }
  }

  static Future<void> _preloadStoryChapters(String storyId,
      {int limit = 5}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('chapterNumber')
          .limit(limit)
          .get();

      final List<CachedChapter> chaptersToCache = snapshot.docs
          .map((doc) => CachedChapter.fromFirestore(
                doc.data(),
                doc.id,
                storyId,
              ))
          .toList();

      if (chaptersToCache.isNotEmpty) {
        await AppDatabase.saveChapters(chaptersToCache);
      }

      debugPrint(
          '📚 Story chapters pre-loaded: ${snapshot.docs.length} for $storyId');
    } catch (e) {
      debugPrint('❌ Error pre-loading chapters: $e');
    }
  }

  static String _getDeviceLanguageCode() {
    try {
      final deviceLocale =
          WidgetsBinding.instance.platformDispatcher.locale.toString();
      final languageCode =
          deviceLocale.split('_').first.split('-').first.toLowerCase();

      const supportedLanguages = {
        'tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'hi', 'ja', 'ko',
        'ar', 'nl', 'pl', 'sv', 'da', 'nb', 'fi', 'el', 'cs', 'ro', 'hu', 'uk',
        'bg', 'hr', 'sr', 'bs', 'sk', 'sl', 'sq', 'id', 'ms', 'vi', 'th', 'fil',
        'he', 'fa', 'az', 'uz', 'kk', 'ky', 'tk', 'ka', 'bn', 'ur', 'ta', 'te',
        'mr', 'gu', 'kn', 'ml', 'pa', 'my', 'km', 'sw', 'af', 'am', 'ha', 'yo',
      };
      if (supportedLanguages.contains(languageCode)) return languageCode;
      return 'en';
    } catch (e) {
      return 'en';
    }
  }

  static Map<String, dynamic> getStats() {
    return {
      'criticalLoaded': _criticalDataLoaded,
      'isLoadingCritical': _isLoadingCritical,
      'isLoadingExtended': _isLoadingExtended,
      'progress': _progress,
      'currentTask': _currentTask,
    };
  }
}
