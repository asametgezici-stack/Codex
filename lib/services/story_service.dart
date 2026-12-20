import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'image_compression_service.dart';
import '../database/app_database.dart';
import '../database/models/cached_story.dart';
import 'firestore_helper.dart';
import 'offline_service.dart';
import 'hive_cache_service.dart';
import 'chapter_version_service.dart';
import 'community_poll_service.dart';
import '../utils/chapter_text_utils.dart';
import '../utils/co_author_helper.dart';
import 'notification_service.dart';
import 'content_moderation_service.dart';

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
    final uid = _auth.currentUser?.uid ?? 'user';
    final fileName =
        "story_covers/${uid}_${DateTime.now().millisecondsSinceEpoch}.jpg";
    if (file == null) {
      throw Exception("No valid image file selected.");
    }
    return await ImageCompressionService.uploadImage(
      file: file,
      storagePath: fileName,
      preset: ImageUploadPreset.cover,
      storage: _storage,
    );
  }

  Future<void> createStory({
    required Map<String, dynamic> storyData,
    required String authorName,
    required bool isPublished,
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User session not found");

    String coverUrl = storyData["coverUrl"] ?? "";
    final List<dynamic> mainChars = storyData["mainCharacters"] is List
        ? List<dynamic>.from(storyData["mainCharacters"] as List)
        : <dynamic>[];
    final rawScheduled = storyData["scheduledPublishAt"];
    DateTime? scheduledDate;
    if (rawScheduled is DateTime) {
      scheduledDate = rawScheduled;
    } else if (rawScheduled is Timestamp) {
      scheduledDate = rawScheduled.toDate();
    } else if (rawScheduled is String) {
      scheduledDate = DateTime.tryParse(rawScheduled);
    }
    final bool isScheduled = !isPublished &&
        storyData["isScheduled"] == true &&
        scheduledDate != null;

    if ((isPublished || isScheduled) &&
        !ContentModerationService.isMatureStory(storyData) &&
        ContentModerationService.containsAdultLanguage([
          storyData['title']?.toString() ?? '',
          storyData['summary']?.toString() ?? '',
        ])) {
      throw StateError('CONTENT_SCREENING_REQUIRED');
    }

    final bool isAudio = storyData["isAudioStory"] == true ||
        storyData["storyFormat"] == "audio";
    final bool isFanfic = storyData["isFanfic"] == true;
    final createdStoryRef = await _firestore.collection('stories').add({
      "title": storyData["title"],
      "title_lowercase": storyData["title"].toString().toLowerCase(),
      "summary": storyData["summary"],
      "categories": storyData["categories"],
      "tags": storyData["tags"],
      "targetAudience": storyData["targetAudience"],
      "isMature": storyData["isMature"] == true,
      "copyright": storyData["copyright"],
      "isOriginal": storyData["isOriginal"] ?? false,
      "isPaid": storyData["isPaid"] ?? (storyData["isOriginal"] == true),
      "freeChapters": storyData["freeChapters"] ?? 3,
      "language": storyData["language"] ?? "tr",
      "authorId": user.uid,
      "authorName": authorName,
      "authorEmail": user.email,
      "coAuthorIds": [], // Duet Mode: Initial empty list
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
      "publishedDate": FieldValue.serverTimestamp(),
      "stats": {"views": 0, "likes": 0, "comments": 0, "chapters": 0},
      "coverUrl": coverUrl,
      "isPublished": isPublished,
      "isScheduled": isScheduled,
      if (isScheduled) "scheduledPublishAt": Timestamp.fromDate(scheduledDate),
      "isCompleted": false,
      "isFanfic": isFanfic,
      if (isFanfic && storyData["originalStoryId"] != null)
        "originalStoryId": storyData["originalStoryId"],
      if (isFanfic && storyData["originalStoryTitle"] != null)
        "originalStoryTitle": storyData["originalStoryTitle"],
      "mainCharacters": mainChars,
      "keywords": FirestoreHelper.generateKeywords(storyData["title"]),
      "isAudioStory": isAudio,
      "hasAudio": isAudio,
      "podcast": {"isEnabled": isAudio},
      "storyFormat": storyData["storyFormat"] ?? (isAudio ? "audio" : "text"),
    });

    for (final rawChar in mainChars) {
      final charName = rawChar.toString().trim();
      if (charName.isEmpty) continue;
      await createdStoryRef.collection('characters').add({
        "name": charName,
        "role": "protagonist",
        "description": "",
        "status": "alive",
        "imageUrl": "",
        "isHidden": false,
        "createdAt": FieldValue.serverTimestamp(),
      });
    }

    if (isPublished) {
      await _firestore.collection('users').doc(user.uid).set({
        "stats": {"works": FieldValue.increment(1)}
      }, SetOptions(merge: true));
    }
  }

  /// Persists a chapter result returned from [StoryEditorScreen] (or audio studio),
  /// handles optional voice note upload, counters, version snapshot, and poll sync.
  Future<String> saveChapterFromEditor({
    required String storyId,
    required Map<String, dynamic> storyData,
    required Map<String, dynamic> editorResult,
    required bool isPublished,
    String? chapterId,
    String? fallbackStoryTitle,
    String? fallbackChapterTitle,
    String? fallbackAuthorName,
  }) async {
    final currentUser = _auth.currentUser;
    final currentUid = currentUser?.uid ?? '';
    final String content = (editorResult['content'] ?? '').toString();
    if (editorResult['isPublishing'] == true &&
        !ContentModerationService.isMatureStory(storyData) &&
        ContentModerationService.containsAdultLanguage([
          editorResult['title']?.toString() ?? '',
          ContentModerationService.richTextToPlainText(content),
        ])) {
      throw StateError('CONTENT_SCREENING_REQUIRED');
    }
    final List<String> nextParagraphs =
        CoAuthorHelper.extractParagraphTexts(content);
    final int wc = ChapterTextUtils.wordCount(content);
    final chapterRef =
        _firestore.collection('stories').doc(storyId).collection('chapters');

    // Canonicalize chapter status (never leak localized "Taslak" as published on Web/Rules!)
    final rawStatus = (editorResult['status'] ?? 'published').toString().trim();
    final lowerStatus = rawStatus.toLowerCase();
    final rawPublishAt = editorResult['publishAt'];
    Timestamp? scheduledTs;
    if (rawPublishAt is Timestamp) {
      scheduledTs = rawPublishAt;
    } else if (rawPublishAt is DateTime) {
      scheduledTs = Timestamp.fromDate(rawPublishAt);
    } else if (rawPublishAt is String && rawPublishAt.trim().isNotEmpty) {
      final parsed = DateTime.tryParse(rawPublishAt.trim());
      if (parsed != null) scheduledTs = Timestamp.fromDate(parsed);
    }
    final bool isFutureScheduled = scheduledTs != null &&
        scheduledTs.toDate().isAfter(DateTime.now().add(const Duration(minutes: 1)));
    final bool isDraftStatus = !isFutureScheduled &&
        (lowerStatus == 'draft' ||
            lowerStatus == 'taslak' ||
            editorResult['isPublished'] == false);
    final String canonicalStatus = isFutureScheduled
        ? 'scheduled'
        : (isDraftStatus ? 'draft' : 'published');
    final bool isPublishedBool = canonicalStatus == 'published';

    final Map<String, dynamic> chapterData = {
      'title': editorResult['title'],
      'content': content,
      'wordCount': wc,
      'status': canonicalStatus,
      'isPublished': isPublishedBool,
      if (isFutureScheduled) 'scheduledPublishAt': scheduledTs,
      if (currentUid.isNotEmpty) 'lastEditedBy': currentUid,
      if (editorResult.containsKey('audioUrl'))
        'audioUrl': editorResult['audioUrl'],
      if (editorResult.containsKey('storagePath'))
        'storagePath': editorResult['storagePath'],
      if (editorResult.containsKey('duration'))
        'duration': editorResult['duration'],
      if (editorResult.containsKey('narratorId'))
        'narratorId': editorResult['narratorId'],
      if (editorResult.containsKey('isPremiumOnly'))
        'isPremiumOnly': editorResult['isPremiumOnly'],
      if (editorResult.containsKey('hasPoll'))
        'hasPoll': editorResult['hasPoll'],
      if (editorResult.containsKey('pollQuestion'))
        'pollQuestion': editorResult['pollQuestion'],
      if (editorResult.containsKey('pollOptions'))
        'pollOptions': editorResult['pollOptions'],
    };

    if (editorResult['deleteVoiceNote'] == true) {
      chapterData['authorNoteAudioUrl'] = FieldValue.delete();
    } else if (editorResult['authorVoiceNotePath'] != null &&
        editorResult['authorVoiceNotePath'].toString().trim().isNotEmpty) {
      final rawPath = editorResult['authorVoiceNotePath'].toString().trim();
      try {
        final lower = rawPath.toLowerCase();
        final ext = kIsWeb
            ? 'webm'
            : (lower.endsWith('.wav')
                ? 'wav'
                : lower.endsWith('.mp3')
                    ? 'mp3'
                    : lower.endsWith('.ogg')
                        ? 'ogg'
                        : 'm4a');
        final contentType = kIsWeb
            ? 'audio/webm'
            : (ext == 'wav'
                ? 'audio/wav'
                : ext == 'mp3'
                    ? 'audio/mpeg'
                    : ext == 'ogg'
                        ? 'audio/ogg'
                        : 'audio/mp4');
        final folderChapterId =
            (chapterId != null && chapterId.trim().isNotEmpty)
                ? chapterId.trim()
                : 'draft_${DateTime.now().millisecondsSinceEpoch}';
        final ref = _storage.ref().child(
            'stories/$storyId/chapters/$folderChapterId/author_note_${DateTime.now().millisecondsSinceEpoch}.$ext');
        final metadata = SettableMetadata(
          contentType: contentType,
          cacheControl: 'public, max-age=31536000',
        );

        if (kIsWeb) {
          final xfile = XFile(rawPath);
          final bytes = await xfile.readAsBytes();
          if (bytes.isNotEmpty) {
            await ref.putData(bytes, metadata);
            chapterData['authorNoteAudioUrl'] = await ref.getDownloadURL();
          }
        } else {
          final file = File(rawPath);
          if (await file.exists() && await file.length() > 0) {
            await ref.putFile(file, metadata);
            chapterData['authorNoteAudioUrl'] = await ref.getDownloadURL();
          } else {
            debugPrint('Sesli not dosyası boş veya bulunamadı: $rawPath');
          }
        }
      } catch (e) {
        debugPrint('Sesli not yükleme hatası: $e');
      }
    }

    final bool isOriginalStory =
        storyData['isOriginal'] == true && storyData['isPaid'] != false;
    final int freeChapters = (storyData['freeChapters'] as num?)?.toInt() ?? 3;

    Future<bool> resolveIsPaidChapter(String? targetId) async {
      if (!isOriginalStory) return false;
      if (targetId == null) {
        final countSnap = await chapterRef.count().get();
        return (countSnap.count ?? 0) >= freeChapters;
      }
      final ordered = await chapterRef.orderBy('publishedDate').get();
      final idx = ordered.docs.indexWhere((d) => d.id == targetId);
      return idx >= freeChapters;
    }

    final bool isPaidChapter = await resolveIsPaidChapter(chapterId);
    if (isPaidChapter) {
      chapterData['hasPrivateContent'] = true;
      chapterData['isPaidLocked'] = true;
      if (chapterId != null) {
        chapterData['content'] = FieldValue.delete();
      } else {
        chapterData.remove('content');
      }
    } else {
      chapterData['hasPrivateContent'] = false;
      chapterData['isPaidLocked'] = false;
    }

    String targetChapterId;
    if (chapterId != null) {
      targetChapterId = chapterId;
      final old = await chapterRef.doc(chapterId).get();
      final oldData = old.data();
      final int diff = wc - ((oldData?['wordCount'] as num?)?.toInt() ?? 0);

      String prevContent = (oldData?['content'] ?? '').toString();
      List<String> prevAuthors = oldData?['paragraphAuthors'] is List
          ? List<String>.from(
              (oldData!['paragraphAuthors'] as List).map((e) => e.toString()))
          : <String>[];
      if ((prevContent.trim().isEmpty || prevAuthors.isEmpty) &&
          (oldData?['hasPrivateContent'] == true || isPaidChapter)) {
        try {
          final prevPriv = await chapterRef
              .doc(chapterId)
              .collection('private')
              .doc('content')
              .get();
          final pData = prevPriv.data();
          if (prevContent.trim().isEmpty && pData?['content'] != null) {
            prevContent = pData!['content'].toString();
          }
          if (prevAuthors.isEmpty && pData?['paragraphAuthors'] is List) {
            prevAuthors = List<String>.from(
                (pData!['paragraphAuthors'] as List).map((e) => e.toString()));
          }
        } catch (_) {}
      }

      final fallbackAuthor =
          (oldData?['authorId']?.toString().trim().isNotEmpty ?? false)
              ? oldData!['authorId'].toString().trim()
              : (storyData['authorId']?.toString().trim() ?? currentUid);
      final computedAuthors = CoAuthorHelper.computeParagraphAuthors(
        prevParagraphs: CoAuthorHelper.extractParagraphTexts(prevContent),
        prevAuthors: prevAuthors,
        nextParagraphs: nextParagraphs,
        editorUid: currentUid,
        fallbackAuthorUid: fallbackAuthor,
      );
      chapterData['paragraphAuthors'] = computedAuthors;
      if (oldData?['authorId'] == null && fallbackAuthor.isNotEmpty) {
        chapterData['authorId'] = fallbackAuthor;
      }

      if (editorResult['hasPoll'] == true && oldData?['pollVotes'] == null) {
        final opts = (editorResult['pollOptions'] as List?) ?? const [];
        chapterData['pollVotes'] = {
          for (int i = 0; i < opts.length; i++) i.toString(): 0,
        };
      }

      await chapterRef.doc(chapterId).update(chapterData);
      if (isPaidChapter) {
        await chapterRef
            .doc(chapterId)
            .collection('private')
            .doc('content')
            .set({
          'content': content,
          'paragraphAuthors': computedAuthors,
          'lastEditedBy': currentUid,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
      if (diff != 0) {
        await _firestore
            .collection('stories')
            .doc(storyId)
            .update({'stats.totalWords': FieldValue.increment(diff)});
      }
    } else {
      final countSnap = await chapterRef.count().get();
      final nextIdx = countSnap.count ?? 0;
      chapterData['index'] = nextIdx;
      chapterData['order'] = nextIdx;
      chapterData['publishedDate'] =
          isFutureScheduled ? scheduledTs : Timestamp.now();
      chapterData['createdAt'] = Timestamp.now();
      chapterData['views'] = 0;
      chapterData['likes'] = 0;
      chapterData['comments'] = 0;
      if (currentUid.isNotEmpty) {
        chapterData['authorId'] = currentUid;
      }
      final initialAuthors = List<String>.filled(
        nextParagraphs.length,
        currentUid.isNotEmpty
            ? currentUid
            : (storyData['authorId']?.toString() ?? ''),
      );
      chapterData['paragraphAuthors'] = initialAuthors;

      if (editorResult['hasPoll'] == true) {
        final opts = (editorResult['pollOptions'] as List?) ?? const [];
        chapterData['pollVotes'] = {
          for (int i = 0; i < opts.length; i++) i.toString(): 0,
        };
      }

      final newChapterDoc = await chapterRef.add(chapterData);
      targetChapterId = newChapterDoc.id;

      if (isPaidChapter) {
        await newChapterDoc.collection('private').doc('content').set({
          'content': content,
          'paragraphAuthors': initialAuthors,
          'authorId': currentUid,
          'lastEditedBy': currentUid,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      final bool isPrimaryAuthor =
          storyData['authorId']?.toString() == currentUid;
      await _firestore.collection('stories').doc(storyId).update({
        'stats.chapters': FieldValue.increment(1),
        'stats.totalWords': FieldValue.increment(wc),
        'updatedAt': FieldValue.serverTimestamp(),
        if (isPrimaryAuthor && isPublished)
          'lastChapterAt': FieldValue.serverTimestamp(),
        if (isPrimaryAuthor && editorResult.containsKey('audioUrl'))
          'podcast.isEnabled': true,
      });

      if (currentUid.isNotEmpty) {
        await _firestore.collection('users').doc(currentUid).update({
          'stats.chapters': FieldValue.increment(1),
        });
      }

      if (isPublished) {
        NotificationService.notifySubscribersOfNewChapter(
          storyId: storyId,
          storyTitle:
              storyData['title']?.toString() ?? fallbackStoryTitle ?? 'Story',
          chapterId: newChapterDoc.id,
          chapterTitle: editorResult['title']?.toString() ??
              fallbackChapterTitle ??
              'New Chapter',
          authorName:
              currentUser?.displayName ?? fallbackAuthorName ?? 'Author',
          authorImg: currentUser?.photoURL,
        );
      }
    }

    await ChapterVersionService.instance.snapshot(
      storyId: storyId,
      chapterId: targetChapterId,
      title: (editorResult['title'] as String?) ?? '',
      content: content,
      status: (editorResult['status'] as String?) ?? '',
      baseContent:
          chapterId != null ? editorResult['originalContent'] as String? : null,
      baseTitle: editorResult['originalTitle'] as String?,
      source: (editorResult['versionSource'] as String?) ?? 'save',
    );

    final pollQuestion =
        (editorResult['pollQuestion'] as String?)?.trim() ?? '';
    if (editorResult['hasPoll'] == true && pollQuestion.isNotEmpty) {
      await CommunityPollService.instance.createOrUpdatePoll(
        storyId: storyId,
        chapterId: targetChapterId,
        question: editorResult['pollQuestion'],
        options: List<String>.from(editorResult['pollOptions'] ?? const []),
      );
    } else if (editorResult['hasPoll'] == false && chapterId != null) {
      await CommunityPollService.instance.deletePoll(
        storyId: storyId,
        chapterId: chapterId,
      );
    }

    if (currentUid.isNotEmpty) {
      await HiveCacheService.delete(
          '${HiveCacheService.keyAuthorStories}$currentUid');
    }

    return targetChapterId;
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
        .limit(60)
        .snapshots();
  }

  /// Delete a story entirely via server-side cascading delete (handles >500 chapters & nested subcollections)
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

    await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('deleteStoryCascade')
        .call({'storyId': storyId});

    // Delete Cover Image if it resides in Firebase Storage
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
