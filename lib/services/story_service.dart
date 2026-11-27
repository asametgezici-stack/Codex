import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../database/app_database.dart';
import '../database/models/cached_story.dart';
import 'firestore_helper.dart';
import 'offline_service.dart';
import 'hive_cache_service.dart';

class StoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static final StoryService instance = StoryService._();
  StoryService._();

  // ==================== READ OPERATIONS (OFFLINE-FIRST) ====================

  /// Get a single story by ID
  /// Strategy: Cache First -> Network -> Update Cache
  Future<CachedStory?> getStory(String storyId) async {
    // 1. Try to get from local cache first
    final cachedStory = AppDatabase.getStory(storyId);

    // Check connectivity
    final connectivity = await Connectivity().checkConnectivity();
    final isOffline = connectivity.contains(ConnectivityResult.none);

    // If we have valid cache or we are offline, return cached data
    if (cachedStory != null && (isOffline || !cachedStory.isStale())) {
      return cachedStory;
    }

    // 2. If online, fetch from network
    if (!isOffline) {
      try {
        final doc = await _firestore.collection('stories').doc(storyId).get();
        if (doc.exists) {
          final newStory = CachedStory.fromFirestore(doc.data()!, doc.id);
          // 3. Update cache
          await AppDatabase.saveStory(newStory);
          return newStory;
        }
      } catch (e) {
        debugPrint("Error fetching story from network: $e");
        // Fallback to cache if network fails, even if stale
        return cachedStory;
      }
    }

    return cachedStory;
  }

  /// Get trending stories
  /// Strategy: Cache First -> Network -> Update Cache
  Future<List<CachedStory>> getTrendingStories({int limit = 20}) async {
    // 1. Try local cache if we have specific trending list
    final trendingIds = AppDatabase.getTrendingStoryIds();
    final connectivity = await Connectivity().checkConnectivity();
    final isOffline = connectivity.contains(ConnectivityResult.none);

    if (trendingIds.isNotEmpty && isOffline) {
      final stories = <CachedStory>[];
      for (var id in trendingIds) {
        final story = AppDatabase.getStory(id);
        if (story != null) stories.add(story);
      }
      if (stories.isNotEmpty) return stories;
    }

    // 2. Fetch from network
    if (!isOffline) {
      try {
        final snapshot = await _firestore
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('stats.views', descending: true)
            .limit(limit)
            .get();

        final stories = <CachedStory>[];
        final newIds = <String>[];

        for (var doc in snapshot.docs) {
          final story = CachedStory.fromFirestore(doc.data(), doc.id);
          await AppDatabase.saveStory(story);
          stories.add(story);
          newIds.add(doc.id);
        }

        await AppDatabase.saveTrendingIds(newIds);
        return stories;
      } catch (e) {
        debugPrint("Error fetching trending stories: $e");
        // Fallback to whatever is in cache
        return AppDatabase.getAllStories().take(limit).toList();
      }
    }

    // Fallback if offline and no specific trending list
    return AppDatabase.getAllStories().take(limit).toList();
  }

  /// Get stories by category
  Future<List<CachedStory>> getStoriesByCategory(String categoryId,
      {int limit = 20}) async {
    final connectivity = await Connectivity().checkConnectivity();
    final isOffline = connectivity.contains(ConnectivityResult.none);

    if (!isOffline) {
      try {
        final snapshot = await _firestore
            .collection('stories')
            .where('categories', arrayContains: categoryId)
            .where('isPublished', isEqualTo: true)
            .limit(limit)
            .get();

        final stories = <CachedStory>[];
        for (var doc in snapshot.docs) {
          final story = CachedStory.fromFirestore(doc.data(), doc.id);
          await AppDatabase.saveStory(story);
          stories.add(story);
        }
        return stories;
      } catch (e) {
        debugPrint("Error fetching category stories: $e");
      }
    }

    // Offline fallback: Filter local cache
    return AppDatabase.getAllStories()
        .where((s) => s.categories.contains(categoryId))
        .take(limit)
        .toList();
  }

  // ==================== WRITE OPERATIONS ====================

  Future<String> uploadCoverImage(dynamic file) async {
    String fileName =
        "story_covers/${DateTime.now().millisecondsSinceEpoch}.jpg";
    final ref = _storage.ref().child(fileName);
    
    if (file is Uint8List) {
      await ref.putData(file, SettableMetadata(contentType: 'image/jpeg'));
    } else if (file is XFile) {
      final bytes = await file.readAsBytes();
      await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    } else if (kIsWeb) {
      if (file is XFile) {
        final bytes = await file.readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        throw Exception("Web platformunda geçerli bir görsel dosyası seçilmedi.");
      }
    } else if (file is File) {
      await ref.putFile(file);
    } else {
      throw Exception("Desteklenmeyen dosya türü");
    }
    
    return await ref.getDownloadURL();
  }

  Future<void> createStory({
    required Map<String, dynamic> storyData,
    required String authorName,
    required bool isPublished,
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User session not found");

    String coverUrl = storyData["coverUrl"] ?? "https://picsum.photos/150";
    await _firestore.collection('stories').add({
      "title": storyData["title"],
      "title_lowercase": storyData["title"].toString().toLowerCase(),
      "summary": storyData["summary"],
      "categories": storyData["categories"],
      "tags": storyData["tags"],
      "targetAudience": storyData["targetAudience"],
      "isMature": storyData["isMature"],
      "copyright": storyData["copyright"],
      "isOriginal": storyData["isOriginal"] ?? false,
      "freeChapters": storyData["freeChapters"] ?? 3,
      "language": storyData["language"] ?? "tr",
      "authorId": user.uid,
      "authorName": authorName,
      "authorEmail": user.email,
      "coAuthorIds": [], // Duet Mode: Initial empty list
      "publishedDate": FieldValue.serverTimestamp(),
      "stats": {"views": 0, "likes": 0, "comments": 0, "chapters": 0},
      "coverUrl": coverUrl,
      "isPublished": isPublished,
      "isCompleted": false,
      "mainCharacters": storyData["mainCharacters"] ?? [],
      "keywords": FirestoreHelper.generateKeywords(storyData["title"]),
      "podcast": {"isEnabled": storyData["isAudioStory"] ?? false},
      "storyFormat": storyData["storyFormat"] ?? "text",
    });

    if (isPublished) {
      await _firestore.collection('users').doc(user.uid).set({
        "stats": {"works": FieldValue.increment(1)}
      }, SetOptions(merge: true));
    }

    // Invalidate/Update cache?
    // Since it's a new story, we might want to manually add it to cache immediately
    // or let the next sync handle it. For UX, let's cache it.
    // However, we need the ID. docRef.id gives us the ID.
    // The data we have here is partial (missing timestamp from server), so allow sync to handle it usually.
  }

  /// Check if a user is a co-author of a story
  Future<bool> isCoAuthor(String storyId, String userId) async {
    try {
      final doc = await _firestore.collection('stories').doc(storyId).get();
      if (!doc.exists) return false;
      final data = doc.data() as Map<String, dynamic>;
      final coAuthors = List<String>.from(data['coAuthorIds'] ?? []);
      return coAuthors.contains(userId);
    } catch (e) {
      debugPrint("Error checking co-author status: $e");
      return false;
    }
  }

  Stream<QuerySnapshot> getAuthorStories(String authorId) {
    // Streams are still useful for real-time updates when online
    // For offline support, one should use the getStory methods
    // Duet Mode: Fetch stories where user is author OR co-author
    return _firestore
        .collection('stories')
        .where(Filter.or(
          Filter('authorId', isEqualTo: authorId),
          Filter('coAuthorIds', arrayContains: authorId),
        ))
        .orderBy('publishedDate', descending: true)
        .snapshots();
  }

  /// Delete a story entirely (Firestore, Storage, and Cache)
  Future<void> deleteStory(String storyId) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User session not found");

    final docRef = _firestore.collection('stories').doc(storyId);
    final doc = await docRef.get();
    if (!doc.exists) return;

    final data = doc.data() as Map<String, dynamic>;
    final authorId = data['authorId'];

    // Security check: Only author can delete
    if (authorId != user.uid) throw Exception("Unauthorized deletion");

    // 1. Delete Chapters/Nodes (Firestore)
    final chapters = await docRef.collection('chapters').get();
    final batch = _firestore.batch();
    for (var chapterDoc in chapters.docs) {
      batch.delete(chapterDoc.reference);
    }

    // 2. Delete Story Document
    batch.delete(docRef);

    // 3. Update User Stats (Aggregation)
    batch.update(_firestore.collection('users').doc(user.uid), {
      "stats.works": FieldValue.increment(-1),
      "stats.chapters": FieldValue.increment(-chapters.docs.length),
    });

    await batch.commit();

    // 4. Delete Cover Image if it resides in Firebase Storage
    final coverUrl = data['coverUrl'] as String?;
    if (coverUrl != null &&
        coverUrl.contains("firebasestorage.googleapis.com")) {
      try {
        // Simple heuristic: Avoid deleting generic or external placeholders
        if (!coverUrl.contains("picsum.photos") &&
            !coverUrl.contains("placeholder")) {
          await _storage.refFromURL(coverUrl).delete();
        }
      } catch (e) {
        debugPrint("Error deleting cover image from storage: $e");
      }
    }

    // 5. Clear Caches (Hive, AppDatabase, OfflineService)
    try {
      await AppDatabase.deleteStory(storyId);
      await AppDatabase.deleteStoryChapters(storyId);
      await OfflineService.deleteStory(storyId);

      // HiveCacheService: Clear specific keys related to this story
      await HiveCacheService.delete(
          '${HiveCacheService.keyStoryDetail}$storyId');
      await HiveCacheService.delete(
          '${HiveCacheService.keyStoryDetail}${storyId}_chapters');
      await HiveCacheService.deleteByPrefix(
          '${HiveCacheService.keyStoryDashboard}$storyId');

      // Invalidate the author's story list cache to force a refresh on the Write screen
      await HiveCacheService.delete(
          '${HiveCacheService.keyAuthorStories}${user.uid}');
    } catch (e) {
      debugPrint("Error clearing caches after story deletion: $e");
    }
  }
}
