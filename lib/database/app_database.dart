import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart';
import 'models/cached_story.dart';
import 'models/cached_chapter.dart';
import 'models/cached_user.dart';
import 'models/sync_status.dart';
import 'models/type_adapters.dart';

/// Central database class for managing local caching
/// Provides offline-first architecture with Hive
class AppDatabase {
  // Manual home caching removed to resolve lag issues.
  // We now rely on direct Firestore fetching with native persistence.

  // saveHomeCache and getHomeCache methods removed.

  static const String _storiesBoxName = 'cached_stories';
  static const String _chaptersBoxName = 'cached_chapters';
  static const String _usersBoxName = 'cached_users';
  static const String _syncBoxName = 'sync_metadata';
  static const String _trendingBoxName = 'trending_stories';
  static const String _categoriesBoxName = 'categories';
  static const String _searchHistoryBoxName = 'search_history';
  static const String _categoryCountsBoxName = 'category_counts';

  static Box<CachedStory>? _storiesBox;
  static Box<CachedChapter>? _chaptersBox;
  static Box<CachedUser>? _usersBox;
  static Box<SyncStatus>? _syncBox;
  static Box<dynamic>? _trendingBox;
  static Box<dynamic>? _categoriesBox;
  static Box<String>? _searchHistoryBox;
  static Box<int>? _categoryCountsBox;

  /// Initialize Hive and register adapters (Staggered for Performance)
  static Future<void> initialize() async {
    try {
      debugPrint('🗄️ Initializing AppDatabase (Staggered)...');
      
      // 1. Register type adapters
      _registerAdapters();

      // 2. Open CRITICAL boxes first (required for Splash/Home startup)
      await _openCriticalBoxes();
      
      // 3. Open REMAINING boxes in background (non-blocking)
      _openRemainingBoxesInBackground();

      debugPrint('✅ AppDatabase partial init (Critical boxes ready)');
    } catch (e) {
      debugPrint('❌ AppDatabase initialization error: $e');
      rethrow;
    }
  }

  static void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(CachedStoryAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(CachedChapterAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(CachedUserAdapter());
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(SyncStatusAdapter());
  }

  static Future<void> _openCriticalBoxes() async {
    final criticalFutures = [
      Hive.openBox<SyncStatus>(_syncBoxName),
      Hive.openBox(_categoriesBoxName),
      Hive.openBox('offline_stories'),
    ];
    final results = await Future.wait(criticalFutures);
    _syncBox = results[0] as Box<SyncStatus>;
    _categoriesBox = results[1];
  }

  static Future<void> _openRemainingBoxesInBackground() async {
    try {
      // Small delay to let the UI finish splash transitions
      await Future.delayed(const Duration(milliseconds: 500));
      
      final remainingFutures = [
        Hive.openBox<CachedStory>(_storiesBoxName),
        Hive.openBox<CachedChapter>(_chaptersBoxName),
        Hive.openBox<CachedUser>(_usersBoxName),
        Hive.openBox(_trendingBoxName),
        Hive.openBox<String>(_searchHistoryBoxName),
        Hive.openBox<int>(_categoryCountsBoxName),
        Hive.openBox<Map>(_discussionsBoxName),
      ];

      final results = await Future.wait(remainingFutures);
      
      _storiesBox = results[0] as Box<CachedStory>;
      _chaptersBox = results[1] as Box<CachedChapter>;
      _usersBox = results[2] as Box<CachedUser>;
      _trendingBox = results[3];
      _searchHistoryBox = results[4] as Box<String>;
      _categoryCountsBox = results[5] as Box<int>;
      _discussionsBox = results[6] as Box<Map>;

      debugPrint('📦 Remaining boxes opened in background');
      debugPrint('📊 Stats: Stories(${_storiesBox?.length}), Chapters(${_chaptersBox?.length}), Users(${_usersBox?.length})');
    } catch (e) {
      debugPrint('❌ Error opening remaining boxes: $e');
    }
  }

  // ==================== STORIES ====================

  /// Save or update a story in cache
  static Future<void> saveStory(CachedStory story) async {
    try {
      await _storiesBox?.put(story.id, story);
    } catch (e) {
      debugPrint('❌ Error saving story: $e');
    }
  }

  /// Save multiple stories at once (Performance optimized)
  static Future<void> saveStories(List<CachedStory> stories) async {
    if (stories.isEmpty) return;
    
    // Fallback: If storiesBox is not ready, wait a bit or open it
    if (_storiesBox == null) {
      debugPrint('⏳ storiesBox not ready, opening manually...');
      _storiesBox = await Hive.openBox<CachedStory>(_storiesBoxName);
    }

    try {
      final Map<String, CachedStory> entries = {
        for (var s in stories) s.id: s
      };
      await _storiesBox!.putAll(entries);
      debugPrint('💾 ${stories.length} stories cached (batch)');
    } catch (e) {
      debugPrint('❌ Error saving stories batch: $e');
    }
  }

  /// Get a story from cache
  static CachedStory? getStory(String storyId) {
    return _storiesBox?.get(storyId);
  }

  /// Get all cached stories
  static List<CachedStory> getAllStories() {
    return _storiesBox?.values.toList() ?? [];
  }

  /// Get trending stories (from separate box for quick access)
  static List<String> getTrendingStoryIds() {
    return List<String>.from(_trendingBox?.get('trending_ids') ?? []);
  }

  /// Save trending story IDs
  static Future<void> saveTrendingIds(List<String> storyIds) async {
    if (_trendingBox == null) {
      _trendingBox = await Hive.openBox(_trendingBoxName);
    }
    await _trendingBox?.put('trending_ids', storyIds);
  }

  /// Delete a story from cache
  static Future<void> deleteStory(String storyId) async {
    await _storiesBox?.delete(storyId);
  }

  /// Check if a story exists in cache and is fresh
  static bool hasValidStory(String storyId) {
    final story = getStory(storyId);
    return story != null && !story.isStale();
  }

  // ==================== CHAPTERS ====================

  /// Save or update a chapter in cache
  static Future<void> saveChapter(CachedChapter chapter) async {
    try {
      final key = '${chapter.storyId}_${chapter.id}';
      await _chaptersBox?.put(key, chapter);
    } catch (e) {
      debugPrint('❌ Error saving chapter: $e');
    }
  }

  /// Save multiple chapters at once (Performance optimized)
  static Future<void> saveChapters(List<CachedChapter> chapters) async {
    if (chapters.isEmpty || _chaptersBox == null) return;
    try {
      final Map<String, CachedChapter> entries = {
        for (var c in chapters) '${c.storyId}_${c.id}': c
      };
      await _chaptersBox!.putAll(entries);
      debugPrint('💾 ${chapters.length} chapters cached (batch)');
    } catch (e) {
      debugPrint('❌ Error saving chapters batch: $e');
    }
  }

  /// Get a chapter from cache
  static CachedChapter? getChapter(String storyId, String chapterId) {
    final key = '${storyId}_$chapterId';
    return _chaptersBox?.get(key);
  }

  /// Get all chapters for a story
  static List<CachedChapter> getStoryChapters(String storyId) {
    final chapters = _chaptersBox?.values
        .where((chapter) => chapter.storyId == storyId)
        .toList() ?? [];
    chapters.sort((a, b) => a.chapterNumber.compareTo(b.chapterNumber));
    return chapters;
  }

  /// Delete a chapter from cache
  static Future<void> deleteChapter(String storyId, String chapterId) async {
    final key = '${storyId}_$chapterId';
    await _chaptersBox?.delete(key);
  }

  /// Delete all chapters for a story
  static Future<void> deleteStoryChapters(String storyId) async {
    final keysToDelete = _chaptersBox?.keys
        .where((key) => key.toString().startsWith('${storyId}_'))
        .toList() ?? [];
    if (keysToDelete.isNotEmpty) {
      await _chaptersBox?.deleteAll(keysToDelete);
    }
  }

  /// Check if a chapter exists in cache and is fresh
  static bool hasValidChapter(String storyId, String chapterId) {
    final chapter = getChapter(storyId, chapterId);
    return chapter != null && !chapter.isStale();
  }

  // ==================== USERS ====================

  /// Save or update a user in cache
  static Future<void> saveUser(CachedUser user) async {
    try {
      await _usersBox?.put(user.uid, user);
    } catch (e) {
      debugPrint('❌ Error saving user: $e');
    }
  }

  /// Save multiple users at once (Performance optimized)
  static Future<void> saveUsers(List<CachedUser> users) async {
    if (users.isEmpty || _usersBox == null) return;
    try {
      final Map<String, CachedUser> entries = {
        for (var u in users) u.uid: u
      };
      await _usersBox!.putAll(entries);
      debugPrint('💾 ${users.length} users cached (batch)');
    } catch (e) {
      debugPrint('❌ Error saving users batch: $e');
    }
  }

  /// Get all cached users
  static List<CachedUser> getAllUsers() {
    return _usersBox?.values.toList() ?? [];
  }

  /// Get a user from cache
  static CachedUser? getUser(String uid) {
    return _usersBox?.get(uid);
  }

  /// Delete a user from cache
  static Future<void> deleteUser(String uid) async {
    await _usersBox?.delete(uid);
  }

  /// Check if a user exists in cache and is fresh
  static bool hasValidUser(String uid) {
    final user = getUser(uid);
    return user != null && !user.isStale();
  }

  // ==================== SYNC METADATA ====================

  /// Save sync status for a collection
  static Future<void> saveSyncStatus(SyncStatus status) async {
    await _syncBox?.put(status.collectionName, status);
    debugPrint('🔄 Sync status saved: ${status.collectionName}');
  }

  /// Get sync status for a collection
  static SyncStatus? getSyncStatus(String collectionName) {
    return _syncBox?.get(collectionName);
  }

  /// Check if a collection should sync (based on last sync time)
  static bool shouldSync(String collectionName) {
    final status = getSyncStatus(collectionName);
    return status == null || status.shouldSync();
  }

  // ==================== CATEGORIES ====================

  /// Save categories list
  static Future<void> saveCategories(List<Map<String, dynamic>> categories) async {
    await _categoriesBox?.put('all_categories', categories);
    debugPrint('💾 Categories cached: ${categories.length} items');
  }

  /// Get categories list
  static List<Map<String, dynamic>> getCategories() {
    final data = _categoriesBox?.get('all_categories');
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(data);
  }

  // ==================== SEARCH & DISCOVERY CACHE ====================

  /// Save category count
  static Future<void> saveCategoryCount(String category, int count) async {
    await _categoryCountsBox?.put(category, count);
  }

  /// Get cached category count
  static int? getCategoryCount(String category) {
    return _categoryCountsBox?.get(category);
  }

  /// Save a search term to history (keeps max 10)
  static Future<void> addSearchToHistory(String query) async {
    if (query.trim().isEmpty || _searchHistoryBox == null) return;
    
    final currentHistory = getSearchHistory();
    // Remove if already exists to move to top
    if (currentHistory.contains(query)) {
      currentHistory.remove(query);
    }
    
    currentHistory.insert(0, query);
    
    // Keep only last 10
    final limitedHistory = currentHistory.take(10).toList();
    
    // Clear and rewrite (Hive indexes)
    await _searchHistoryBox!.clear();
    await _searchHistoryBox!.addAll(limitedHistory);
  }

  /// Get search history
  static List<String> getSearchHistory() {
    return _searchHistoryBox?.values.toList() ?? [];
  }

  /// Clear search history
  static Future<void> clearSearchHistory() async {
    await _searchHistoryBox?.clear();
  }

  // ==================== DISCUSSIONS ====================

  static const String _discussionsBoxName = 'cached_discussions';
  static Box<Map>? _discussionsBox;

  /// Save a list of discussions (feed)
  static Future<void> saveDiscussions(String feedKey, List<Map<String, dynamic>> discussions) async {
    if (_discussionsBox == null) return;
    
    // Store as a list under the feed key
    await _discussionsBox!.put(feedKey, {
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'data': discussions,
    });
    debugPrint('💾 Discussions cached for $feedKey: ${discussions.length} items');
  }

  /// Get cached discussions for a feed
  static List<Map<String, dynamic>> getDiscussions(String feedKey) {
    if (_discussionsBox == null) return [];
    
    final data = _discussionsBox!.get(feedKey);
    if (data == null) return [];
    
    final list = data['data'] as List;
    // Need to cast properly
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  // ==================== MAINTENANCE ====================

  /// Get total cache size in bytes (approximate)
  static int getCacheSizeBytes() {
    int totalSize = 0;
    totalSize += (_storiesBox?.length ?? 0) * 10240; // ~10KB per story
    totalSize += (_chaptersBox?.length ?? 0) * 51200; // ~50KB per chapter
    totalSize += (_usersBox?.length ?? 0) * 5120; // ~5KB per user
    // Add discussions size roughly
    return totalSize;
  }

  /// Get cache size in MB
  static double getCacheSizeMB() {
    return getCacheSizeBytes() / (1024 * 1024);
  }

  /// Clear all caches
  static Future<void> clearAllCaches() async {
    debugPrint('🗑️ Clearing all caches...');
    await _storiesBox?.clear();
    await _chaptersBox?.clear();
    await _usersBox?.clear();
    await _syncBox?.clear();
    await _trendingBox?.clear();
    await _categoriesBox?.clear();
    await _searchHistoryBox?.clear();
    await _categoryCountsBox?.clear();
    await _discussionsBox?.clear();
    debugPrint('✅ All caches cleared');
  }

  /// Clear old/stale items (LRU strategy)
  static Future<void> evictStaleItems() async {
    debugPrint('🧹 Evicting stale cache items...');
    
    // Remove stale stories
    final staleStories = _storiesBox?.values
        .where((story) => story.isStale())
        .map((story) => story.id)
        .toList() ?? [];
    for (var id in staleStories) {
      await _storiesBox?.delete(id);
    }

    // Remove stale chapters
    final staleChapters = _chaptersBox?.keys
        .where((key) {
          final chapter = _chaptersBox?.get(key);
          return chapter != null && chapter.isStale();
        })
        .toList() ?? [];
    for (var key in staleChapters) {
      await _chaptersBox?.delete(key);
    }

    // Remove stale users
    final staleUsers = _usersBox?.values
        .where((user) => user.isStale())
        .map((user) => user.uid)
        .toList() ?? [];
    for (var uid in staleUsers) {
      await _usersBox?.delete(uid);
    }

    debugPrint('✅ Evicted ${staleStories.length} stories, ${staleChapters.length} chapters, ${staleUsers.length} users');
  }

  /// Close all boxes (call on app shutdown)
  static Future<void> close() async {
    await _storiesBox?.close();
    await _chaptersBox?.close();
    await _usersBox?.close();
    await _syncBox?.close();
    await _trendingBox?.close();
    await _categoriesBox?.close();
    await _discussionsBox?.close();
    debugPrint('📴 AppDatabase closed');
  }

  /// Get database statistics
  static Map<String, dynamic> getStats() {
    return {
      'stories': _storiesBox?.length ?? 0,
      'chapters': _chaptersBox?.length ?? 0,
      'users': _usersBox?.length ?? 0,
      'syncRecords': _syncBox?.length ?? 0,
      'cacheSizeMB': getCacheSizeMB(),
      'isInitialized': _storiesBox != null,
    };
  }
}
