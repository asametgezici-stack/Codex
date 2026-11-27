import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum CommunityActivityType {
  userJoined,
  firstStoryPublished,
  newStoryPublished,
  storyTrending,
}

class CommunityActivityItem {
  final String id;
  final CommunityActivityType type;
  final String userName;
  final String? userAvatar;
  final String? userId;
  final String? storyTitle;
  final String? storyId;
  final String? storyCover;
  final DateTime timestamp;

  const CommunityActivityItem({
    required this.id,
    required this.type,
    required this.userName,
    this.userAvatar,
    this.userId,
    this.storyTitle,
    this.storyId,
    this.storyCover,
    required this.timestamp,
  });

  factory CommunityActivityItem.fromUserDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final rawCreatedAt = data['joinedAt'] ?? data['createdAt'];
    DateTime date = DateTime.now();
    if (rawCreatedAt is Timestamp) {
      date = rawCreatedAt.toDate();
    } else if (rawCreatedAt is int) {
      date = DateTime.fromMillisecondsSinceEpoch(rawCreatedAt);
    }

    final name = (data['name'] as String?)?.trim();
    final username = (data['username'] as String?)?.trim();
    final email = (data['email'] as String?)?.trim();

    // İsmi düzgün şekilde belirle - user_ ile başlayan veya bot gibi görünen isimleri reddet
    String displayName;
    if (name != null && name.isNotEmpty && name.toLowerCase() != 'user' && !name.startsWith('user_') && name != 'Okur') {
      displayName = name;
    } else if (username != null && username.isNotEmpty && username != '@new_user' && username != '@okur' && !username.contains('user_')) {
      displayName = username.replaceAll('@', '');
      if (displayName.isNotEmpty) {
        displayName = displayName[0].toUpperCase() + displayName.substring(1);
      }
    } else if (email != null && email.isNotEmpty) {
      final emailName = email.split('@').first;
      displayName = emailName.isNotEmpty
          ? (emailName[0].toUpperCase() + emailName.substring(1))
          : 'Okur';
    } else {
      displayName = 'Okur';
    }

    return CommunityActivityItem(
      id: 'user_${doc.id}',
      type: CommunityActivityType.userJoined,
      userName: displayName,
      userAvatar: data['profilePic'] as String?,
      userId: doc.id,
      timestamp: date,
    );
  }

  factory CommunityActivityItem.fromStoryDoc(
    DocumentSnapshot doc, {
    bool isFirstStory = false,
  }) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final rawCreatedAt = data['createdAt'];
    DateTime date = DateTime.now();
    if (rawCreatedAt is Timestamp) {
      date = rawCreatedAt.toDate();
    } else if (rawCreatedAt is int) {
      date = DateTime.fromMillisecondsSinceEpoch(rawCreatedAt);
    }

    final authorName = (data['authorName'] as String?)?.trim() ?? 'Yazar';
    final title = (data['title'] as String?)?.trim() ?? 'Yeni Eser';
    final isExplicitFirst = data['isFirstStory'] == true || isFirstStory;

    return CommunityActivityItem(
      id: 'story_${doc.id}',
      type: isExplicitFirst
          ? CommunityActivityType.firstStoryPublished
          : CommunityActivityType.newStoryPublished,
      userName: authorName,
      userAvatar: data['authorProfilePic'] as String?,
      userId: data['authorId'] as String?,
      storyTitle: title,
      storyId: doc.id,
      storyCover: data['coverUrl'] as String?,
      timestamp: date,
    );
  }
}

/// Sahte veri yok — gerçek Firestore verisine dayalı boş fallback
final List<CommunityActivityItem> defaultCommunityActivities = [];

class CommunityActivityService {
  static final CommunityActivityService instance =
      CommunityActivityService._internal();
  CommunityActivityService._internal();

  List<CommunityActivityItem>? _cachedActivities;
  DateTime? _lastFetchTime;

  /// Fetches real-time recent community activities:
  /// - New users joining (Google, Apple, Email — hepsini gösterir)
  /// - Newly published stories (first books / updates)
  Future<List<CommunityActivityItem>> fetchRecentActivities({
    bool forceRefresh = false,
  }) async {
    final now = DateTime.now();
    if (!forceRefresh &&
        _cachedActivities != null &&
        _cachedActivities!.isNotEmpty &&
        _lastFetchTime != null &&
        now.difference(_lastFetchTime!).inMinutes < 5) {
      return _cachedActivities!;
    }

    try {
      final List<CommunityActivityItem> items = [];

      // 1. Fetch recent users — önce joinedAt, yoksa joinIndex fallback
      QuerySnapshot usersSnap;
      try {
        usersSnap = await FirebaseFirestore.instance
            .collection('users')
            .orderBy('joinedAt', descending: true)
            .limit(12)
            .get()
            .timeout(const Duration(seconds: 10));
      } catch (e) {
        debugPrint('⚠️ [CommunityActivity] joinedAt query failed, using joinIndex fallback: $e');
        // Fallback: joinIndex ile sırala (composite index gerektirmez)
        usersSnap = await FirebaseFirestore.instance
            .collection('users')
            .orderBy('joinIndex', descending: true)
            .limit(12)
            .get()
            .timeout(const Duration(seconds: 10));
      }

      for (var doc in usersSnap.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        // Silinen veya bozuk kullanıcıları filtrele
        if (data['isDeleted'] == true || data['deleted'] == true) continue;
        items.add(CommunityActivityItem.fromUserDoc(doc));
      }

      // 2. Fetch recent published stories
      QuerySnapshot storiesSnap;
      try {
        storiesSnap = await FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('createdAt', descending: true)
            .limit(12)
            .get()
            .timeout(const Duration(seconds: 10));
      } catch (e) {
        debugPrint('⚠️ [CommunityActivity] Stories query failed: $e');
        // Fallback: basit sorgu
        storiesSnap = await FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .limit(12)
            .get()
            .timeout(const Duration(seconds: 10));
      }

      for (var doc in storiesSnap.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final authorStoryCount = data['authorStoryCount'] as int?;
        final isFirst = authorStoryCount == 1 || data['isFirstStory'] == true;
        items.add(CommunityActivityItem.fromStoryDoc(doc, isFirstStory: isFirst));
      }

      if (items.isNotEmpty) {
        // Sort newest first
        items.sort((a, b) => b.timestamp.compareTo(a.timestamp));
        _cachedActivities = items;
      }

      _lastFetchTime = now;
      return _cachedActivities ?? [];
    } catch (e) {
      debugPrint('⚠️ [CommunityActivityService] Fetch error: $e');
      return _cachedActivities ?? [];
    }
  }

  /// Stream of real-time community activities
  Stream<List<CommunityActivityItem>> getActivitiesStream() {
    return Stream.periodic(const Duration(minutes: 3))
        .asyncMap((_) => fetchRecentActivities(forceRefresh: true))
        .asBroadcastStream();
  }
}

/// Riverpod provider for live community activity ticker
final communityActivityProvider =
    FutureProvider.autoDispose<List<CommunityActivityItem>>((ref) async {
  return CommunityActivityService.instance.fetchRecentActivities();
});
