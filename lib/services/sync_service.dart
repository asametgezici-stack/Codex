import 'dart:async';
import 'dart:ui' show IsolateNameServer;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show compute, kIsWeb;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:workmanager/workmanager.dart';
import '../database/app_database.dart';
import '../database/models/cached_story.dart';
import '../database/models/cached_chapter.dart';
import '../database/models/cached_user.dart';
import '../database/models/sync_status.dart';
import '../firebase_options.dart';
import 'smart_retention_notification_service.dart';

/// Background synchronization service
/// Keeps local cache in sync with Firebase Firestore
class SyncService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  
  static bool _isSyncing = false;
  static DateTime? _lastFullSync;
  static DateTime? _lastIncrementalSync;
  static StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  // Sync intervals
  static const Duration _incrementalSyncInterval = Duration(hours: 2);
  static const Duration _fullSyncInterval = Duration(hours: 24);
  
  // Background task identifiers
  static const String _backgroundSyncTaskName = 'codex_background_sync';
  static const String foregroundIsolatePortName = 'codex_foreground_ui_alive';

  /// Initialize background sync with WorkManager
  static Future<void> initializeBackgroundSync() async {
    if (kIsWeb) return; 
    
    try {
      await Workmanager().initialize(
        _callbackDispatcher,
      );

      // Register periodic task every 6 hours to conserve battery and Firestore quota.
      // Keep existing schedule and defer initial execution so cold startup never contends on Hive/main thread.
      await Workmanager().registerPeriodicTask(
        _backgroundSyncTaskName,
        _backgroundSyncTaskName,
        frequency: const Duration(hours: 6),
        initialDelay: const Duration(hours: 6),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
        constraints: Constraints(
          networkType: NetworkType.connected,
        ),
        backoffPolicy: BackoffPolicy.exponential,
        backoffPolicyDelay: const Duration(minutes: 15),
      );

      debugPrint('📡 Background sync initialized');
    } catch (e) {
      debugPrint('❌ Background sync initialization error: $e');
    }
  }



  /// Cancel background sync
  static Future<void> cancelBackgroundSync() async {
    await Workmanager().cancelByUniqueName(_backgroundSyncTaskName);
    debugPrint('📴 Background sync cancelled');
  }

  // ==================== FULL SYNC ====================
  
  /// Perform full synchronization (initial load or manual refresh)
  /// Downloads all data from Firestore and replaces local cache
  static Future<void> fullSync() async {
    if (_isSyncing) {
      debugPrint('⏭️ Sync already in progress');
      return;
    }

    _isSyncing = true;
    debugPrint('🔄 Starting FULL SYNC...');

    try {
      final startTime = DateTime.now();

      // Check network
      final connectivity = await Connectivity().checkConnectivity();
      if (connectivity.contains(ConnectivityResult.none)) {
        debugPrint('📵 No internet connection');
        return;
      }

      int totalSynced = 0;

      // 1. Sync trending stories
      final storyCount = await _syncTrendingStories();
      totalSynced += storyCount;

      // 2. Sync user library
      final libraryCount = await _syncUserLibrary();
      totalSynced += libraryCount;

      // 3. Sync categories
      await _syncCategories();

      // 4. Sync user profile
      await _syncUserProfile();

      // 5. Clean up stale items
      await AppDatabase.evictStaleItems();

      // Update sync metadata
      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'full_sync',
        lastSyncTime: DateTime.now(),
        itemsSynced: totalSynced,
        isFullSync: true,
      ));

      _lastFullSync = DateTime.now();
      final duration = DateTime.now().difference(startTime);
      
      debugPrint('✅ FULL SYNC completed in ${duration.inSeconds}s');
      debugPrint('📊 Total items synced: $totalSynced');
    } catch (e) {
      debugPrint('❌ Full sync error: $e');
      
      // Save error status
      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'full_sync',
        lastSyncTime: DateTime.now(),
        itemsSynced: 0,
        isFullSync: true,
        errorMessage: e.toString(),
      ));
    } finally {
      _isSyncing = false;
    }
  }

  // ==================== INCREMENTAL SYNC ====================
  
  /// Perform incremental synchronization (periodic background updates)
  /// Only downloads items modified since last sync
  static Future<void> incrementalSync() async {
    if (_isSyncing) {
      debugPrint('⏭️ Sync already in progress');
      return;
    }

    // Check if we need to sync
    if (_lastIncrementalSync != null) {
      final timeSinceLastSync = DateTime.now().difference(_lastIncrementalSync!);
      if (timeSinceLastSync < _incrementalSyncInterval) {
        debugPrint('⏰ Too soon for incremental sync');
        return;
      }
    }

    _isSyncing = true;
    debugPrint('🔄 Starting INCREMENTAL SYNC...');

    try {
      final startTime = DateTime.now();

      // Check network
      final connectivity = await Connectivity().checkConnectivity();
      if (connectivity.contains(ConnectivityResult.none)) {
        debugPrint('📵 No internet connection');
        return;
      }

      // Get last sync time
      final lastSync = AppDatabase.getSyncStatus('incremental_sync')?.lastSyncTime 
          ?? DateTime.now().subtract(const Duration(hours: 1));

      int totalSynced = 0;

      // 1. Sync updated stories
      final storyCount = await _syncUpdatedStories(lastSync);
      totalSynced += storyCount;

      // 2. Sync user's library updates
      final libraryCount = await _syncUserLibraryUpdates(lastSync);
      totalSynced += libraryCount;

      // 3. Sync new chapters for saved stories
      final chapterCount = await _syncNewChapters(lastSync);
      totalSynced += chapterCount;

      // Update sync metadata
      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'incremental_sync',
        lastSyncTime: DateTime.now(),
        itemsSynced: totalSynced,
        isFullSync: false,
      ));

      _lastIncrementalSync = DateTime.now();
      final duration = DateTime.now().difference(startTime);
      
      debugPrint('✅ INCREMENTAL SYNC completed in ${duration.inSeconds}s');
      debugPrint('📊 Total items synced: $totalSynced');
    } catch (e) {
      debugPrint('❌ Incremental sync error: $e');
      
      // Save error status
      await AppDatabase.saveSyncStatus(SyncStatus(
        collectionName: 'incremental_sync',
        lastSyncTime: DateTime.now(),
        itemsSynced: 0,
        isFullSync: false,
        errorMessage: e.toString(),
      ));
    } finally {
      _isSyncing = false;
    }
  }

  // ==================== SELECTIVE SYNC ====================
  
  /// Sync a specific story (user opened it)
  static Future<void> syncStory(String storyId) async {
    try {
      debugPrint('🔄 Syncing story: $storyId');
      
      final doc = await _firestore.collection('stories').doc(storyId).get();
      
      if (doc.exists) {
        final cachedStory = CachedStory.fromFirestore(
          doc.data()!,
          doc.id,
        );
        await AppDatabase.saveStory(cachedStory);
        debugPrint('✅ Story synced: ${cachedStory.title}');
      }
    } catch (e) {
      debugPrint('❌ Story sync error: $e');
    }
  }

  /// Sync a specific chapter (user is reading it)
  static Future<void> syncChapter(String storyId, String chapterId) async {
    try {
      debugPrint('🔄 Syncing chapter: $storyId/$chapterId');
      
      final doc = await _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .get();
      
      if (doc.exists) {
        final cachedChapter = CachedChapter.fromFirestore(
          doc.data()!,
          doc.id,
          storyId,
        );
        await AppDatabase.saveChapter(cachedChapter);
        debugPrint('✅ Chapter synced');
      }
    } catch (e) {
      debugPrint('❌ Chapter sync error: $e');
    }
  }

  /// Sync user profile
  static Future<void> syncUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      await _syncUserProfile();
      debugPrint('✅ User profile synced');
    } catch (e) {
      debugPrint('❌ User profile sync error: $e');
    }
  }

  // ==================== HELPER METHODS ====================

  /// Helper for background processing of stories
  static List<CachedStory> _convertStories(List<Map<String, dynamic>> rawList) {
    return CachedStory.fromFirestoreList(rawList);
  }

  /// Sync trending stories
  static Future<int> _syncTrendingStories() async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(50)
          .get();

      if (snapshot.docs.isEmpty) return 0;

      final rawData = snapshot.docs.map((doc) => {
        'id': doc.id,
        'data': doc.data(),
      }).toList();

      final List<CachedStory> storiesToCache = await compute(_convertStories, rawData);
      final List<String> storyIds = storiesToCache.map((s) => s.id).toList();

      await AppDatabase.saveStories(storiesToCache);
      await AppDatabase.saveTrendingIds(storyIds);
      
      debugPrint('🔥 Synced ${storiesToCache.length} trending stories');
      return storiesToCache.length;
    } catch (e) {
      debugPrint('❌ Error syncing trending stories: $e');
      return 0;
    }
  }

  /// Sync user's library
  static Future<int> _syncUserLibrary() async {
    final user = _auth.currentUser;
    if (user == null) return 0;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('library')
          .get();

      final storyIds = snapshot.docs
          .map((doc) => doc.data()['storyId'] as String?)
          .where((id) => id != null)
          .cast<String>()
          .toSet()
          .toList();

      if (storyIds.isEmpty) return 0;

      final List<CachedStory> storiesToCache = [];
      for (var i = 0; i < storyIds.length; i += 10) {
        final batchIds = storyIds.sublist(i, (i + 10).clamp(0, storyIds.length));
        final storyDocs = await Future.wait(
          batchIds.map(
            (id) => _firestore
                .collection('stories')
                .doc(id)
                .get()
                .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
                .catchError((_) => null),
          ),
        );

        final rawData = storyDocs
            .where((doc) => doc != null && doc.exists && doc.data() != null)
            .map((doc) => {
                  'id': doc!.id,
                  'data': doc.data()!,
                })
            .toList();

        if (rawData.isNotEmpty) {
          final converted = await compute(_convertStories, rawData);
          storiesToCache.addAll(converted);
        }
      }

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('📚 Synced ${storiesToCache.length} library stories');
      return storiesToCache.length;
    } catch (e) {
      debugPrint('❌ Error syncing user library: $e');
      return 0;
    }
  }

  /// Sync categories
  static Future<void> _syncCategories() async {
    try {
      final snapshot = await _firestore
          .collection('categories')
          .orderBy('order')
          .get();

      final categories = snapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data()})
          .toList();

      await AppDatabase.saveCategories(categories);
      debugPrint('📂 Synced ${categories.length} categories');
    } catch (e) {
      debugPrint('❌ Error syncing categories: $e');
    }
  }

  /// Sync user profile
  static Future<void> _syncUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      
      if (doc.exists) {
        final cachedUser = CachedUser.fromFirestore(doc.data()!, user.uid);
        await AppDatabase.saveUser(cachedUser);
        debugPrint('👤 User profile synced');
      }
    } catch (e) {
      debugPrint('❌ Error syncing user profile: $e');
    }
  }

  /// Sync stories updated since last sync
  static Future<int> _syncUpdatedStories(DateTime since) async {
    try {
      final snapshot = await _firestore
          .collection('stories')
          .where('updatedAt', isGreaterThan: Timestamp.fromDate(since))
          .where('isPublished', isEqualTo: true)
          .limit(30)
          .get();

      final List<CachedStory> storiesToCache = [];
      for (var doc in snapshot.docs) {
        storiesToCache.add(CachedStory.fromFirestore(doc.data(), doc.id));
        if (kIsWeb) await Future.delayed(Duration.zero);
      }

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('📚 Synced ${snapshot.docs.length} updated stories');
      return snapshot.docs.length;
    } catch (e) {
      debugPrint('❌ Error syncing updated stories: $e');
      return 0;
    }
  }

  /// Sync user library updates
  /// OPTIMIZED: batch whereIn instead of N+1 individual gets
  static Future<int> _syncUserLibraryUpdates(DateTime since) async {
    final user = _auth.currentUser;
    if (user == null) return 0;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('library')
          .where('savedAt', isGreaterThan: Timestamp.fromDate(since))
          .limit(25)
          .get();

      // Collect all story IDs first
      final storyIds = snapshot.docs
          .map((doc) => doc.data()['storyId'] as String?)
          .where((id) => id != null)
          .cast<String>()
          .toSet()
          .toList();

      if (storyIds.isEmpty) return 0;

      // Fetch library stories via individual doc gets (allow get compatible)
      final List<CachedStory> storiesToCache = [];
      for (var i = 0; i < storyIds.length; i += 10) {
        final batch = storyIds.sublist(i, (i + 10).clamp(0, storyIds.length));
        final storyDocs = await Future.wait(
          batch.map(
            (id) => _firestore
                .collection('stories')
                .doc(id)
                .get()
                .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
                .catchError((_) => null),
          ),
        );
        for (final storyDoc in storyDocs) {
          if (storyDoc == null || !storyDoc.exists || storyDoc.data() == null) {
            continue;
          }
          storiesToCache.add(
              CachedStory.fromFirestore(storyDoc.data()!, storyDoc.id));
        }
        if (kIsWeb) await Future.delayed(Duration.zero);
      }

      if (storiesToCache.isNotEmpty) {
        await AppDatabase.saveStories(storiesToCache);
      }

      debugPrint('📚 Synced ${storiesToCache.length} new library items (batch)');
      return storiesToCache.length;
    } catch (e) {
      debugPrint('❌ Error syncing library updates: $e');
      return 0;
    }
  }

  /// Sync new chapters for saved stories
  static Future<int> _syncNewChapters(DateTime since) async {
    try {
      // Get trending and library stories (most relevant ones)
      final trendingIds = AppDatabase.getTrendingStoryIds();
      final libraryStories = AppDatabase.getAllStories().map((s) => s.id).toList();
      
      final Set<String> targetStoryIds = {...trendingIds, ...libraryStories};
      if (targetStoryIds.isEmpty) return 0;

      int count = 0;
      final List<CachedChapter> chaptersToCache = [];

      // Process in small batches to avoid blocking
      final storyList = targetStoryIds.take(15).toList();
      
      for (var storyId in storyList) {
        try {
          final snapshot = await _firestore
              .collection('stories')
              .doc(storyId)
              .collection('chapters')
              .where('publishedDate', isGreaterThan: Timestamp.fromDate(since))
              .limit(5)
              .get();

          for (var doc in snapshot.docs) {
            chaptersToCache.add(CachedChapter.fromFirestore(
              doc.data(),
              doc.id,
              storyId,
            ));
          }
        } catch (_) {
          // Skip stories that are no longer publicly readable
        }
        // Micro-delay between story queries
        await Future.delayed(const Duration(milliseconds: 100));
      }

      if (chaptersToCache.isNotEmpty) {
        await AppDatabase.saveChapters(chaptersToCache);
        count = chaptersToCache.length;
      }

      return count;
    } catch (e) {
      debugPrint('❌ Error syncing new chapters: $e');
      return 0;
    }
  }

  // ==================== AUTO SYNC ON NETWORK CHANGE ====================

  /// Start listening to network changes
  static void startNetworkListener() {
    _connectivitySub?.cancel();
    _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
      final hasNetwork =
          results.isNotEmpty && results.first != ConnectivityResult.none;

      if (hasNetwork) {
        if (!_shouldPerformIncrementalSync()) return;
        debugPrint('🌐 Network available - triggering sync');

        // Wait a bit for connection to stabilize
        Future.delayed(const Duration(seconds: 3), () {
          if (_shouldPerformIncrementalSync()) {
            incrementalSync();
          }
        });
      } else {
        debugPrint('📵 Network lost');
      }
    });
  }

  /// Stop listening to network changes
  static Future<void> stopNetworkListener() async {
    await _connectivitySub?.cancel();
    _connectivitySub = null;
  }

  // ==================== STATS ====================

  /// Get sync statistics
  static Map<String, dynamic> getStats() {
    final fullSyncStatus = AppDatabase.getSyncStatus('full_sync');
    final incrementalSyncStatus = AppDatabase.getSyncStatus('incremental_sync');

    return {
      'isSyncing': _isSyncing,
      'lastFullSync': _lastFullSync?.toIso8601String(),
      'lastIncrementalSync': _lastIncrementalSync?.toIso8601String(),
      'fullSyncStatus': fullSyncStatus?.toMap(),
      'incrementalSyncStatus': incrementalSyncStatus?.toMap(),
      'shouldFullSync': _shouldPerformFullSync(),
      'shouldIncrementalSync': _shouldPerformIncrementalSync(),
    };
  }

  /// Check if full sync is needed
  static bool _shouldPerformFullSync() {
    if (_lastFullSync == null) return true;
    final timeSince = DateTime.now().difference(_lastFullSync!);
    return timeSince > _fullSyncInterval;
  }

  /// Check if incremental sync is needed
  static bool _shouldPerformIncrementalSync() {
    if (_lastIncrementalSync == null) return true;
    final timeSince = DateTime.now().difference(_lastIncrementalSync!);
    return timeSince > _incrementalSyncInterval;
  }
}

/// WorkManager callback dispatcher (Must be top-level)
@pragma('vm:entry-point')
void _callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      // Never initialize Hive or open database boxes in a concurrent isolate while the foreground app is active.
      if (IsolateNameServer.lookupPortByName(SyncService.foregroundIsolatePortName) != null) {
        debugPrint('⏭️ Skipping background sync task ($task) while foreground app is running');
        return Future.value(true);
      }

      debugPrint('🔄 Background sync task started: $task');
      
      // Initialize Firebase & Hive in this isolate (required for background tasks)
      await Hive.initFlutter();
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      await AppDatabase.initialize(openAllSynchronously: true);

      // Perform incremental sync
      await SyncService.incrementalSync();

      // Check and dispatch smart retention & curiosity notifications if conditions match
      try {
        await SmartRetentionNotificationService.checkAndDispatchNotification();
      } catch (notifErr) {
        debugPrint('⚠️ Retention notification check error: $notifErr');
      }

      debugPrint('✅ Background sync completed');
      return Future.value(true);
    } catch (e) {
      debugPrint('❌ Background sync error: $e');
      return Future.value(false);
    }
  });
}
