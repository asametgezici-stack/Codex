import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/offline_service.dart';
import '../services/notification_service.dart';

part 'story_provider.g.dart';

class StoryDetailsState {
  final bool isInLibrary;
  final bool isDownloaded;
  final bool isDownloading;
  final bool isLoading;

  StoryDetailsState({
    this.isInLibrary = false,
    this.isDownloaded = false,
    this.isDownloading = false,
    this.isLoading = true,
  });

  StoryDetailsState copyWith({
    bool? isInLibrary,
    bool? isDownloaded,
    bool? isDownloading,
    bool? isLoading,
  }) {
    return StoryDetailsState(
      isInLibrary: isInLibrary ?? this.isInLibrary,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      isDownloading: isDownloading ?? this.isDownloading,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
class StoryDetails extends _$StoryDetails {
  @override
  StoryDetailsState build(String storyId) {
    // build metodu içinde asenkron başlatma yapmak için microtask kullanıyoruz
    Future.microtask(() => _initStatus());
    return StoryDetailsState();
  }

  Future<void> _initStatus() async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
    bool downloaded = OfflineService.isStoryDownloaded(storyId);

    bool inLibrary = false;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .doc(storyId)
          .get();
      if (!ref.mounted) return;
      final data = doc.data();
      inLibrary = doc.exists &&
          data != null &&
          (data['isSaved'] == true ||
              (data['isSaved'] != false && data['addedAt'] != null));
    } catch (e) {
      debugPrint("Kütüphane kontrol hatası: $e");
    }
    state = state.copyWith(
      isDownloaded: downloaded,
      isInLibrary: inLibrary,
      isLoading: false,
    );
  }

  Future<void> toggleLibrary(
    String title,
    String coverUrl, {
    String? authorName,
    int? totalChapters,
    String? storyFormat,
    bool? hasAudio,
  }) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
    final libraryRef = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('library')
        .doc(storyId);

    try {
      if (state.isInLibrary) {
        final curSnap = await libraryRef.get();
        final curData = curSnap.data();
        final hasHistory = curData != null &&
            (curData['lastChapterId'] != null ||
                curData['lastReadAt'] != null ||
                ((curData['readChapters'] as List?)?.isNotEmpty ?? false));
        if (hasHistory) {
          await libraryRef.update({
            'isSaved': false,
            'addedAt': FieldValue.delete(),
          });
        } else {
          await libraryRef.delete();
        }
        if (!ref.mounted) return;
        await NotificationService.unsubscribeFromStory(storyId);
        FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .update({'stats.library_count': FieldValue.increment(-1)})
            .catchError((_) {});
        if (!ref.mounted) return;
        state = state.copyWith(isInLibrary: false);
      } else {
        final payload = <String, dynamic>{
          'title': title,
          'coverUrl': coverUrl,
          'storyId': storyId,
          'isSaved': true,
          'addedAt': FieldValue.serverTimestamp(),
        };
        if (authorName != null && authorName.trim().isNotEmpty) {
          payload['authorName'] = authorName.trim();
        }
        if (totalChapters != null && totalChapters > 0) {
          payload['totalChapters'] = totalChapters;
        }
        if (storyFormat != null && storyFormat.trim().isNotEmpty) {
          payload['storyFormat'] = storyFormat.trim();
        }
        if (hasAudio != null) {
          payload['hasAudio'] = hasAudio;
        }
        await libraryRef.set(payload, SetOptions(merge: true));
        if (!ref.mounted) return;
        await NotificationService.subscribeToStory(storyId);
        FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .update({'stats.library_count': FieldValue.increment(1)})
            .catchError((_) {});
        if (!ref.mounted) return;
        state = state.copyWith(isInLibrary: true);
      }
    } catch (e) {
      debugPrint("Kütüphane işlemi hatası: $e");
      rethrow;
    }
  }

  Future<void> downloadStory({
    required String title,
    required String coverUrl,
    required String authorName,
    required int freeChapters,
    required bool isOriginal,
    required String authorId,
    String defaultChapterTitle = 'CHAPTER',
  }) async {
    state = state.copyWith(isDownloading: true);
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      final Map<String, dynamic> unlockedChapters =
          userDoc.data()?['unlockedChapters'] ?? {};
      final storyDocSnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .get();
      final coIds = storyDocSnap.data()?['coAuthorIds'];
      final bool isCoAuthor =
          coIds is List && coIds.contains(currentUserId);

      final chaptersSnapshot = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .get();

      bool hasAnyAudio = storyDocSnap.data()?['storyFormat'] == 'audio' ||
          storyDocSnap.data()?['hasAudio'] == true;
      for (int i = 0; i < chaptersSnapshot.docs.length; i++) {
        final doc = chaptersSnapshot.docs[i];
        final data = doc.data();

        bool isChapterLocked = false;
        if (isOriginal &&
            i >= freeChapters &&
            authorId != currentUserId &&
            !isCoAuthor) {
          String unlockKey = "${storyId}_${doc.id}";
          if (!unlockedChapters.containsKey(unlockKey)) {
            isChapterLocked = true;
          }
        }

        dynamic chapterContent = '';
        if (!isChapterLocked) {
          chapterContent = data['content'] ?? '';
          final bool hasPrivate =
              data['hasPrivateContent'] == true || data['isPaidLocked'] == true;
          if ((chapterContent.toString().trim().isEmpty) && hasPrivate) {
            final privateDoc = await doc.reference
                .collection('private')
                .doc('content')
                .get();
            chapterContent = privateDoc.data()?['content'] ?? '';
          }
        }

        final audioUrl = (data['audioUrl'] ?? data['narrationUrl'] ?? '').toString().trim();
        if (audioUrl.isNotEmpty) hasAnyAudio = true;

        await OfflineService.saveChapter(
          storyId: storyId,
          chapterId: doc.id,
          title: data['title'] ?? defaultChapterTitle,
          content: chapterContent.toString(),
          isLocked: isChapterLocked,
          order: (data['order'] as num?)?.toInt() ?? i,
          audioUrl: audioUrl.isNotEmpty ? audioUrl : null,
        );
        if (!ref.mounted) return;
      }

      await OfflineService.saveStoryMetadata(
        storyId: storyId,
        title: title,
        coverUrl: coverUrl,
        authorName: authorName,
        hasAudio: hasAnyAudio,
      );
      if (!ref.mounted) return;

      state = state.copyWith(isDownloading: false, isDownloaded: true);
    } catch (e) {
      state = state.copyWith(isDownloading: false);
      rethrow;
    }
  }

  Future<void> deleteDownload() async {
    await OfflineService.deleteStory(storyId);
    if (!ref.mounted) return;
    state = state.copyWith(isDownloaded: false);
  }

  static final Set<String> _countedViewStoryIds = {};

  void incrementViewCount() {
    if (FirebaseAuth.instance.currentUser == null || storyId.isEmpty) return;
    if (_countedViewStoryIds.length > 500) _countedViewStoryIds.clear();
    if (!_countedViewStoryIds.add(storyId)) return;
    FirebaseFirestore.instance.collection('stories').doc(storyId).update({
      'stats.views': FieldValue.increment(1),
      'stats.totalReadSeconds': FieldValue.increment(60),
    }).catchError((e) {
      _countedViewStoryIds.remove(storyId);
      debugPrint("View count error: $e");
    });
  }

  Future<void> sendTip({
    required String authorId,
    required int amount,
    required String storyTitle,
  }) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) throw Exception("NOT_SIGNED_IN");
    final response = await FirebaseFunctions.instance
        .httpsCallable('sendTip')
        .call({
      'authorId': authorId,
      'amount': amount,
      'storyTitle': storyTitle,
    });
    if (response.data is Map && response.data['success'] != true) {
      if (response.data['error'] == 'INSUFFICIENT_FUNDS') {
        throw Exception("INSUFFICIENT_BALANCE");
      }
      throw Exception(response.data['message'] ?? "TIP_FAILED");
    }
  }

  Future<void> unlockChapter({
    required String chapterId,
    required String authorId,
    required String chapterTitle,
    required String storyTitle,
  }) async {
    final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('unlockChapter')
        .call({
      'storyId': storyId,
      'chapterId': chapterId,
      'authorId': authorId,
      'storyTitle': storyTitle,
      'chapterTitle': chapterTitle,
      'price': 5,
    });

    if (result.data['success'] != true) {
      if (result.data['error'] == 'INSUFFICIENT_FUNDS') {
        throw Exception("INSUFFICIENT_BALANCE");
      } else {
        throw Exception(result.data['message']);
      }
    }
  }
}
