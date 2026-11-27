import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart' show compute, kIsWeb;
import '../database/app_database.dart';
import '../database/models/cached_story.dart';
import '../database/models/cached_chapter.dart';
import '../database/models/cached_user.dart';
import '../database/models/sync_status.dart';

/// Pre-loading service that loads critical data on app startup
/// Implements 3-phase loading strategy for optimal UX
class PreloadService {
  static FirebaseFirestore get _firestore => FirebaseFirestore.instance;
  static FirebaseAuth get _auth => FirebaseAuth.instance;
  
  static bool _isLoadingCritical = false;
  static bool _isLoadingExtended = false;
  static bool _criticalDataLoaded = false;
  
  static double _progress = 0.0;
  static String _currentTask = '';

  /// Get current loading progress (0.0 to 1.0)
  static double get progress => _progress;
  
  /// Get current loading task description
  static String get currentTask => _currentTask;
  
  /// Check if critical data has been loaded
  static bool get isCriticalDataLoaded => _criticalDataLoaded;

  // ==================== PHASE 1: CRITICAL DATA ====================
  // Loaded during splash screen (blocking)
  // Target: Essential data for app to function
  // Time: ~2-5 seconds

  /// Load critical data synchronously (blocks app startup)
  static Future<void> loadCriticalData() async {
    if (_isLoadingCritical || _criticalDataLoaded) {
      debugPrint('⏭️ Critical data already loading or loaded');
      return;
    }

    _isLoadingCritical = true;
    _progress = 0.0;
    
    try {
      debugPrint('🚀 Starting PHASE 1: Critical Data Loading (OPTIMIZED)...');
      
      // Quick check for network connectivity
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

      _currentTask = 'Loading vital data...';
      
      // 1. Profil ve Kategorileri paralel y\u00FCkle
      await Future.wait([
        _loadCurrentUserProfile().catchError((e) => debugPrint('Error user profile: $e')),
        _loadCategories().catchError((e) => debugPrint('Error categories: $e')),
      ]);
      _progress = 0.3;

      // 2. Dil tespiti (HomeProvider ile aynı mantık)
      final String lang = _getDeviceLanguageCode();
      debugPrint('🌍 Preloading content for language: $lang');

      _currentTask = 'Loading story feeds...';
      // 3. Ana Sayfa İçerikleri (HomeProvider'ın beklediği cache'i doldur)
      // Bu sayede HomeProvider veriyi Hive'dan anında çeker.
      await Future.wait([
        _loadTrendingStories(lang: lang, limit: 12).catchError((e) => debugPrint('Error trending: $e')),
        _loadFeaturedContent(lang: lang, limit: 12).catchError((e) => debugPrint('Error featured: $e')),
        _loadOriginalStories(lang: lang, limit: 12).catchError((e) => debugPrint('Error originals: $e')),
      ]);
      _progress = 0.8;

      _currentTask = 'Preparing reading environment...';
      
      // PHASE 1.5: Preload first chapters for top trending stories
      final trendingIds = AppDatabase.getTrendingStoryIds();
      if (trendingIds.isNotEmpty) {
        await _preloadStoryChapters(trendingIds.first, limit: 3);
      }

      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'critical_data',
        lastSyncTime: DateTime.now(),
        itemsSynced: 0,
        isFullSync: true,
      ));
      
      _progress = 1.0;
      _currentTask = 'Ready!';
      _criticalDataLoaded = true;
      
      debugPrint('✅ PHASE 1 Complete (Seeded Home Cache)');
    } catch (e) {
      debugPrint('❌ Error loading critical data: $e');
      _criticalDataLoaded = true;
    } finally {
      _isLoadingCritical = false;
    }
  }

  // ==================== PHASE 2: EXTENDED DATA ====================
  // Loaded in background after home screen shows (non-blocking)
  // Target: Enhanced UX with more content
  // Time: ~10-30 seconds

  /// Load extended data in background (non-blocking)
  static Future<void> loadExtendedDataInBackground() async {
    if (_isLoadingExtended) {
      debugPrint('⏭️ Extended data already loading');
      return;
    }

    _isLoadingExtended = true;

    try {
      debugPrint('🔄 Starting PHASE 2: Extended Data Loading (background)...');

      // Wait a bit to avoid overwhelming the network immediately
      await Future.delayed(const Duration(seconds: 2));

      // Check if user is on WiFi (be conservative on mobile data)
      final connectivity = await Connectivity().checkConnectivity();
      final isWiFi = connectivity.contains(ConnectivityResult.wifi);
      
      final int storyLimit = isWiFi ? 50 : 30; // More on WiFi, less on mobile

      // 1. Load more trending stories
      await _loadTrendingStories(limit: storyLimit, offset: 20);

      // 2. Load user's library (saved stories)
      await _loadUserLibrary();

      // 3. Load followed authors
      await _loadFollowedAuthors();

      // 4. Load recently read chapters
      await _loadRecentlyReadChapters();

      // 5. Load leaderboards/featured
      await _loadFeaturedContent();

      debugPrint('✅ PHASE 2 Complete: Extended data loaded');
    } catch (e) {
      debugPrint('❌ Error loading extended data: $e');
    } finally {
      _isLoadingExtended = false;
    }
  }

  // ==================== PHASE 3: PREDICTIVE LOADING ====================
  // Loaded based on user behavior
  // Target: Anticipate user needs
  // Time: Continuous

  /// Load data predictively based on user behavior
  static Future<void> loadPredictiveData({
    List<String>? categoryIds,
    List<String>? authorIds,
    List<String>? storyIds,
  }) async {
    try {
      debugPrint('🎯 PHASE 3: Predictive loading...');

      // Load stories from categories user browses
      if (categoryIds != null && categoryIds.isNotEmpty) {
        for (var categoryId in categoryIds.take(3)) {
          await _loadStoriesByCategory(categoryId, limit: 10);
        }
      }

      // Load more content from authors user likes
      if (authorIds != null && authorIds.isNotEmpty) {
        for (var authorId in authorIds.take(5)) {
          await _loadAuthorStories(authorId, limit: 5);
        }
      }

      // Pre-load chapters for stories user is reading
      if (storyIds != null && storyIds.isNotEmpty) {
        for (var storyId in storyIds.take(3)) {
          await _preloadStoryChapters(storyId, limit: 5);
        }
      }

      debugPrint('✅ PHASE 3: Predictive data loaded');
    } catch (e) {
      debugPrint('❌ Error in predictive loading: $e');
    }
  }

  // ==================== HELPER METHODS ====================

  /// Load current user's profile
  static Future<void> _loadCurrentUserProfile() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final cachedUser = CachedUser.fromFirestore(doc.data()!, user.uid);
        await AppDatabase.saveUser(cachedUser);
        debugPrint('👤 User profile cached: ${cachedUser.username}');
      }
    } catch (e) {
      debugPrint('❌ Error loading user profile: $e');
    }
  }

  /// Load app categories
  static Future<void> _loadCategories() async {
    try {
      final snapshot = await _firestore
          .collection('categories')
          .orderBy('order')
          .get();

      final categories = snapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data()})
          .toList();

      await AppDatabase.saveCategories(categories);
      debugPrint('📚 Categories cached: ${categories.length} items');
    } catch (e) {
      debugPrint('❌ Error loading categories: $e');
    }
  }
  
  /// Helper for background processing of stories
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
        // Fallback to global trending if language specific is empty
        return _loadTrendingStories(limit: limit, offset: offset);
      }

      if (snapshot.docs.isEmpty) return;

      // Save to Home Cache removed to resolve lag/freezing issues
      // Using direct Firestore fetching with native persistence instead.

      // Extract raw data for compute
      final rawData = snapshot.docs.map((doc) => {
        'id': doc.id,
        'data': doc.data() as Map<String, dynamic>,
      }).toList();

      // Offload conversion to background isolate
      final List<CachedStory> storiesToCache = await compute(_convertStories, rawData);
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

  /// Load popular stories
  static Future<void> _loadPopularStories({required int limit}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(limit)
          .get();
      
      if (snapshot.docs.isEmpty) return;

      final rawData = snapshot.docs.map((doc) => {
        'id': doc.id,
        'data': doc.data(),
      }).toList();

      final List<CachedStory> storiesToCache = await compute(_convertStories, rawData);
      await AppDatabase.saveStories(storiesToCache);
    } catch (e) {
      debugPrint('❌ Error loading popular stories: $e');
    }
  }

  /// Load original stories
  static Future<void> _loadOriginalStories({required int limit, String? lang}) async {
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

      // Save to Home Cache removed for performance reasons

      // Use compute for mapping to avoid main thread lag
      final rawData = snapshot.docs.map((doc) => {
        'id': doc.id,
        'data': doc.data() as Map<String, dynamic>,
      }).toList();

      final List<CachedStory> storiesToCache = await compute(_convertStories, rawData);
      
      await AppDatabase.saveStories(storiesToCache);
      debugPrint('✨ Original stories cached: ${storiesToCache.length}');
    } catch (e) {
      debugPrint('❌ Error loading original stories: $e');
    }
  }

  /// Load daily stories
  static Future<void> _loadDailyStories({required int limit}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.likes', descending: true)
          .limit(limit)
          .get();
      
      final List<CachedStory> storiesToCache = snapshot.docs
          .map((doc) => CachedStory.fromFirestore(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
      
      await AppDatabase.saveStories(storiesToCache);
      debugPrint('🌅 Daily stories cached: ${storiesToCache.length}');
    } catch (e) {
      debugPrint('❌ Error loading daily stories: $e');
    }
  }

  /// Load user's library (saved/bookmarked stories)
  /// OPTIMIZED: batch whereIn instead of N+1 individual gets
  static Future<void> _loadUserLibrary() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('library')
          .limit(30)
          .get();

      // Collect all story IDs first
      final storyIds = snapshot.docs
          .map((doc) => doc.data()['storyId'] as String?)
          .where((id) => id != null)
          .cast<String>()
          .toSet()
          .toList();

      if (storyIds.isEmpty) return;

      // Batch fetch stories using whereIn (max 10 per query)
      final List<CachedStory> storiesToCache = [];
      for (var i = 0; i < storyIds.length; i += 10) {
        final batch = storyIds.sublist(i, (i + 10).clamp(0, storyIds.length));
        final storySnap = await _firestore
            .collection('stories')
            .where(FieldPath.documentId, whereIn: batch)
            .get();
        for (var storyDoc in storySnap.docs) {
          storiesToCache.add(CachedStory.fromFirestore(storyDoc.data(), storyDoc.id));
        }
      }
      
      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('📖 User library cached: ${storyIds.length} stories (batch)');
    } catch (e) {
      debugPrint('❌ Error loading user library: $e');
    }
  }

  /// Load followed authors
  /// OPTIMIZED: batch whereIn instead of N+1 individual gets
  static Future<void> _loadFollowedAuthors() async {
    final user = _auth.currentUser;
    if (user == null || user.uid.isEmpty) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('following')
          .limit(20)
          .get();

      final authorIds = snapshot.docs.map((doc) => doc.id).toList();
      if (authorIds.isEmpty) return;

      // Batch fetch author profiles using whereIn (max 10 per query)
      final List<CachedUser> usersToCache = [];
      for (var i = 0; i < authorIds.length; i += 10) {
        final batch = authorIds.sublist(i, (i + 10).clamp(0, authorIds.length));
        final authorSnap = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: batch)
            .get();
        for (var authorDoc in authorSnap.docs) {
          usersToCache.add(CachedUser.fromFirestore(authorDoc.data(), authorDoc.id));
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

  /// Load recently read chapters
  /// OPTIMIZED: group by storyId and batch fetch chapters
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

      // Group chapter IDs by story ID for efficient fetching
      final Map<String, List<String>> storyChapterMap = {};
      for (var doc in snapshot.docs) {
        final storyId = doc.data()['storyId'] as String?;
        final chapterId = doc.data()['currentChapter'] as String?;
        if (storyId != null && chapterId != null) {
          storyChapterMap.putIfAbsent(storyId, () => []).add(chapterId);
        }
      }

      if (storyChapterMap.isEmpty) return;

      // Fetch chapters grouped by story (1 query per story instead of 1 per chapter)
      final List<CachedChapter> chaptersToCache = [];
      for (var entry in storyChapterMap.entries) {
        final storyId = entry.key;
        final chapterIds = entry.value;
        // Use whereIn for batch fetch (max 10 per query)
        for (var i = 0; i < chapterIds.length; i += 10) {
          final batch = chapterIds.sublist(i, (i + 10).clamp(0, chapterIds.length));
          final chapterSnap = await _firestore
              .collection('stories')
              .doc(storyId)
              .collection('chapters')
              .where(FieldPath.documentId, whereIn: batch)
              .get();
          for (var chapterDoc in chapterSnap.docs) {
            chaptersToCache.add(CachedChapter.fromFirestore(
              chapterDoc.data(),
              chapterDoc.id,
              storyId,
            ));
          }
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

  /// Load featured/editor's choice content
  static Future<void> _loadFeaturedContent({int limit = 15, String? lang}) async {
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
        // Fallback for featured
        return _loadFeaturedContent(limit: limit);
      }

      if (snapshot.docs.isEmpty) return;

      // Save to Home Cache removed for performance reasons

      final rawData = snapshot.docs.map((doc) => {
        'id': doc.id,
        'data': doc.data() as Map<String, dynamic>,
      }).toList();

      final List<CachedStory> storiesToCache = await compute(_convertStories, rawData);
      
      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('⭐ Featured content loaded: ${snapshot.docs.length} stories');
    } catch (e) {
      debugPrint('❌ Error loading featured content: $e');
    }
  }

  /// Load stories by category
  static Future<void> _loadStoriesByCategory(String categoryId, {int limit = 10}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('categories', arrayContains: categoryId)
          .where('isPublished', isEqualTo: true)
          .limit(limit)
          .get();

      final List<CachedStory> storiesToCache = [];
      for (var doc in snapshot.docs) {
        storiesToCache.add(CachedStory.fromFirestore(doc.data() as Map<String, dynamic>, doc.id));
      }
      
      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('📂 Category stories loaded: ${snapshot.docs.length} for $categoryId');
    } catch (e) {
      debugPrint('❌ Error loading category stories: $e');
    }
  }

  /// Load stories by author
  static Future<void> _loadAuthorStories(String authorId, {int limit = 5}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('authorId', isEqualTo: authorId)
          .where('isPublished', isEqualTo: true)
          .limit(limit)
          .get();

      final List<CachedStory> storiesToCache = [];
      for (var doc in snapshot.docs) {
        storiesToCache.add(CachedStory.fromFirestore(doc.data() as Map<String, dynamic>, doc.id));
      }
      
      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('✍️ Author stories loaded: ${snapshot.docs.length} for $authorId');
    } catch (e) {
      debugPrint('❌ Error loading author stories: $e');
    }
  }

  /// Pre-load next chapters of a story
  static Future<void> _preloadStoryChapters(String storyId, {int limit = 5}) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('chapterNumber')
          .limit(limit)
          .get();

      final List<CachedChapter> chaptersToCache = [];
      for (var doc in snapshot.docs) {
        chaptersToCache.add(CachedChapter.fromFirestore(
          doc.data() as Map<String, dynamic>,
          doc.id,
          storyId,
        ));
      }
      
      if (chaptersToCache.isNotEmpty) {
        await AppDatabase.saveChapters(chaptersToCache);
      }

      debugPrint('📚 Story chapters pre-loaded: ${snapshot.docs.length} for $storyId');
    } catch (e) {
      debugPrint('❌ Error pre-loading chapters: $e');
    }
  }

  /// Maps device locale to supported content language code
  static String _getDeviceLanguageCode() {
    try {
      final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale.toString();
      final languageCode = deviceLocale.split('_').first.split('-').first.toLowerCase();

      const supportedLanguages = ['tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'hi', 'ja', 'ko', 'ar'];
      if (supportedLanguages.contains(languageCode)) return languageCode;
      return 'en';
    } catch (e) {
      return 'en';
    }
  }

  /// Get loading statistics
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
