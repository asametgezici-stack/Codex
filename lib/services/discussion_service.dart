import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/notification_service.dart';
import '../services/recommendation_engine.dart';
import '../widgets/user_badge_widget.dart';

class DiscussionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // OPTIMIZATION: Cache blocked IDs and following IDs to avoid repeated Firestore reads
  static List<String>? _cachedBlockedIds;
  static DateTime? _blockedIdsCacheTime;
  static List<String>? _cachedFollowingIds;
  static DateTime? _followingIdsCacheTime;
  static const _cacheDuration = Duration(minutes: 5);

  /// Clear caches (call after block/unblock/follow/unfollow actions)
  static void clearCache() {
    _cachedBlockedIds = null;
    _blockedIdsCacheTime = null;
    _cachedFollowingIds = null;
    _followingIdsCacheTime = null;
  }

  /// Resolves the current user's author identity with fallback chain
  Map<String, String> _resolveCurrentUserIdentity(
      Map<String, dynamic> userData, User user) {
    final rawName = userData['name']?.toString().trim() ?? '';
    final rawDisplayName = userData['displayName']?.toString().trim() ?? '';
    final rawFullName = userData['fullName']?.toString().trim() ?? '';
    final authDisplayName = user.displayName?.trim() ?? '';
    final rawUsername = userData['username']?.toString().trim() ?? '';
    final emailName = (user.email != null && user.email!.contains('@'))
        ? user.email!.split('@')[0].trim()
        : '';

    bool isGeneric(String s) {
      final l = s.toLowerCase();
      return s.isEmpty ||
          l == 'user' ||
          l == 'users' ||
          l == 'anonim' ||
          l == 'anonymous' ||
          l == 'bir kullanıcı' ||
          s == '@new_user';
    }

    String authorName = 'Okur';
    if (!isGeneric(rawName)) {
      authorName = rawName;
    } else if (!isGeneric(rawDisplayName)) {
      authorName = rawDisplayName;
    } else if (!isGeneric(rawFullName)) {
      authorName = rawFullName;
    } else if (!isGeneric(authDisplayName)) {
      authorName = authDisplayName;
    } else if (!isGeneric(rawUsername)) {
      authorName = rawUsername.replaceAll('@', '');
    } else if (!isGeneric(emailName)) {
      authorName = emailName;
    }

    String authorUsername = rawUsername.isNotEmpty
        ? rawUsername
        : (emailName.isNotEmpty ? '@$emailName' : '@okur');
    if (!authorUsername.startsWith('@')) {
      authorUsername = '@$authorUsername';
    }

    final authorImage = (userData['profilePic'] ??
            userData['photoURL'] ??
            userData['photoUrl'] ??
            userData['profileImageUrl'] ??
            userData['avatarUrl'] ??
            userData['avatar'] ??
            user.photoURL ??
            '')
        .toString();

    return {
      'name': authorName,
      'username': authorUsername,
      'image': authorImage,
    };
  }

  Future<void> createPost(
    String content, {
    Map<String, dynamic>? storyData,
    String? imageUrl,
    String? linkUrl,
    String? languageCode,
    String? title,
    String? category,
    List<String>? tags,
    String? attachedStoryId,
    String? attachedStoryTitle,
    String? attachedStoryCover,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final userDoc = await _firestore.collection('users').doc(user.uid).get();
    final userData = userDoc.data() ?? {};
    final String lang = (languageCode != null && languageCode.isNotEmpty)
        ? languageCode.toLowerCase()
        : (userData['language'] ?? 'tr');

    final resolved = _resolveCurrentUserIdentity(userData, user);
    final String authorName = resolved['name']!;
    final String authorUsername = resolved['username']!;
    final String authorImage = resolved['image']!;

    Map<String, dynamic> postData = {
      'authorId': user.uid,
      'authorName': authorName,
      'authorUsername': authorUsername,
      'authorImage': authorImage,
      'isVerified': userData['isVerified'] ?? false,
      'isFounder': userData['isFounder'] ?? false,
      if (userData['isFoundingAuthor'] == true) 'isFoundingAuthor': true,
      if (userData['foundingAuthorNumber'] != null)
        'foundingAuthorNumber': userData['foundingAuthorNumber'],
      'isPremium': UserBadgeWidget.isActivePremium(userData),
      'content': content,
      'timestamp': FieldValue.serverTimestamp(),
      'likes': [],
      'reposts': [],
      'commentCount': 0,
      'views': 0,
      'popularityScore': 0,
      'language': lang,
      'languageCode': lang,
      'imageUrl': imageUrl,
      if (title != null && title.isNotEmpty) 'title': title,
      if (category != null && category.isNotEmpty) 'category': category,
      if (tags != null && tags.isNotEmpty) 'tags': tags,
      if (linkUrl != null) 'linkUrl': linkUrl,
      if (attachedStoryId != null) 'attachedStoryId': attachedStoryId,
      if (attachedStoryTitle != null) 'attachedStoryTitle': attachedStoryTitle,
      if (attachedStoryCover != null) 'attachedStoryCover': attachedStoryCover,
    };

    if (storyData != null) {
      postData['storyId'] = storyData['id'];
      postData['storyTitle'] = storyData['title'];
      postData['storyAuthor'] = storyData['author'];
      postData['storyCover'] = storyData['coverUrl'];
    }

    final docRef = await _firestore.collection('discussions').add(postData);

    // MENTION: Kullanıcılardan bahsedilmişse bildir
    NotificationService.handleMentions(
      content: content,
      type: 'post',
      senderId: user.uid,
      senderName: authorName,
      senderImg: authorImage,
      relatedId: docRef.id,
    );

    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({'stats.discussions': FieldValue.increment(1)});

    final RegExp tagRegExp = RegExp(r"#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+");
    final Iterable<RegExpMatch> matches = tagRegExp.allMatches(content);

    for (final match in matches.take(5)) {
      String tag = match.group(0)!;
      try {
        await FirebaseFunctions.instanceFor(region: 'us-central1')
            .httpsCallable('incrementHashtagCount')
            .call({'tag': tag});
      } catch (_) {}
    }
  }

  /// Get top trending discussions filtered by language, ordered by view count (and popularity)
  static Future<List<DocumentSnapshot>> getTrendingDiscussionsByLanguage(
      String langCode,
      {int limit = 5}) async {
    final db = FirebaseFirestore.instance;
    final normalizedLang = langCode.trim().toLowerCase();

    try {
      // 1. Fetch posts explicitly tagged with this language
      QuerySnapshot snapshot = await db
          .collection('discussions')
          .where('language', isEqualTo: normalizedLang)
          .limit(50)
          .get();

      List<DocumentSnapshot> docs = snapshot.docs;

      // 2. If docs is empty and it's Turkish or default, also include legacy untagged posts
      if (docs.isEmpty && (normalizedLang == 'tr' || normalizedLang.isEmpty)) {
        final fallbackSnap = await db.collection('discussions').limit(50).get();
        docs = fallbackSnap.docs.where((d) {
          final data = d.data() as Map<String, dynamic>?;
          final l = data?['language'] ?? data?['languageCode'];
          return l == null || l == 'tr' || l == '';
        }).toList();
      }

      // 3. Sort by views (descending), then popularityScore (descending), then comments
      docs.sort((a, b) {
        final dataA = a.data() as Map<String, dynamic>? ?? {};
        final dataB = b.data() as Map<String, dynamic>? ?? {};

        final viewsA = (dataA['views'] ?? dataA['viewsCount'] ?? 0) as num;
        final viewsB = (dataB['views'] ?? dataB['viewsCount'] ?? 0) as num;

        if (viewsB != viewsA) {
          return viewsB.compareTo(viewsA);
        }

        final popA = (dataA['popularityScore'] ?? 0) as num;
        final popB = (dataB['popularityScore'] ?? 0) as num;
        if (popB != popA) {
          return popB.compareTo(popA);
        }

        final commentsA = (dataA['commentCount'] ?? 0) as num;
        final commentsB = (dataB['commentCount'] ?? 0) as num;
        return commentsB.compareTo(commentsA);
      });

      return docs.take(limit).toList();
    } catch (e) {
      debugPrint("Trending discussions fetch error: $e");
      return [];
    }
  }

  /// Algoritmik Trend & Popüler Akış: Zaman erimesi ve viral hız (Velocity) ile anlık puanlanır
  Future<List<DocumentSnapshot>> getPopularPosts(
      {DocumentSnapshot? lastDoc}) async {
    try {
      final blockedIds = await _getBlockedIds();

      Query query = _firestore
          .collection('discussions')
          .orderBy('popularityScore', descending: true)
          .limit(40);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      QuerySnapshot snapshot = await query.get();
      var docs = snapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return !blockedIds.contains(data['authorId']);
      }).toList();

      // Cihaz üzerinde Reddit/Twitter 'Hot Velocity' algoritması ile zaman erimeli sırala
      docs.sort((a, b) {
        final scoreA = RecommendationEngine.calculateDiscussionVelocity(a.data() as Map<String, dynamic>);
        final scoreB = RecommendationEngine.calculateDiscussionVelocity(b.data() as Map<String, dynamic>);
        return scoreB.compareTo(scoreA);
      });

      return docs;
    } catch (e) {
      debugPrint("Popüler Akış Hatası: $e");
      return [];
    }
  }

  /// TikTok / Twitter tarzı "Sizin İçin" Tartışma Akışı
  /// Kullanıcının okuma afinitesi ve son etkileşimlerine göre önceliklendirilir
  Future<List<DocumentSnapshot>> getForYouDiscussions(
      {DocumentSnapshot? lastDoc}) async {
    try {
      final user = _auth.currentUser;
      final blockedIds = await _getBlockedIds();

      Query query = _firestore
          .collection('discussions')
          .orderBy('timestamp', descending: true)
          .limit(40);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      QuerySnapshot snapshot = await query.get();
      var docs = snapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return !blockedIds.contains(data['authorId']);
      }).toList();

      if (user != null) {
        try {
          final userDoc = await _firestore.collection('users').doc(user.uid).get();
          final userData = userDoc.data() ?? {};
          final affinityMap = userData['stats']?['genre_affinity'] as Map<String, dynamic>? ?? {};

          docs.sort((a, b) {
            final dataA = a.data() as Map<String, dynamic>;
            final dataB = b.data() as Map<String, dynamic>;

            double scoreA = RecommendationEngine.calculateDiscussionVelocity(dataA);
            double scoreB = RecommendationEngine.calculateDiscussionVelocity(dataB);

            final catA = dataA['category']?.toString() ?? '';
            final catB = dataB['category']?.toString() ?? '';
            if (affinityMap.containsKey(catA)) scoreA *= 1.45;
            if (affinityMap.containsKey(catB)) scoreB *= 1.45;

            return scoreB.compareTo(scoreA);
          });
        } catch (_) {}
      }

      return docs;
    } catch (e) {
      debugPrint("Sizin İçin Akış Hatası: $e");
      return [];
    }
  }
  
  /// Belirli bir kullanıcının postlarını getirir (Profil sekmesi için)
  Future<List<DocumentSnapshot>> getUserPosts({
    required String userId,
    DocumentSnapshot? lastDoc,
  }) async {
    try {
      Query query = _firestore
          .collection('discussions')
          .where('authorId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .limit(20);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      QuerySnapshot snapshot = await query.get();
      return snapshot.docs;
    } catch (e) {
      debugPrint("Kullanıcı Postları Getirme Hatası: $e");
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> searchStories(String query) async {
    try {
      if (query.isEmpty) {
        QuerySnapshot snapshot = await _firestore
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('createdAt', descending: true)
            .limit(20)
            .get();

        return snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return {
            'id': doc.id,
            'title': data['title'] ?? 'Untitled',
            'author': data['authorName'] ?? 'Codex Author',
            'coverUrl': data['coverUrl'] ?? data['imageUrl'] ?? '',
          };
        }).toList();
      }

      String searchText = query.trim();
      String capitalized = searchText.isNotEmpty
          ? searchText[0].toUpperCase() + searchText.substring(1)
          : searchText;

      QuerySnapshot snapshot = await _firestore
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('title', isGreaterThanOrEqualTo: capitalized)
          .where('title', isLessThanOrEqualTo: '$capitalized\uf8ff')
          .limit(20)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': doc.id,
          'title': data['title'] ?? 'Untitled',
          'author': data['authorName'] ?? 'Codex Author',
          'coverUrl': data['coverUrl'] ?? data['imageUrl'] ?? '',
        };
      }).toList();
    } catch (e) {
      debugPrint("Hikaye Arama Hatası: $e");
      return [];
    }
  }

  Future<List<DocumentSnapshot>> searchDiscussions(String query) async {
    if (query.isEmpty) return [];
    try {
      final blockedIds = await _getBlockedIds();

      QuerySnapshot snapshot = await _firestore
          .collection('discussions')
          .where('content', isGreaterThanOrEqualTo: query)
          .where('content', isLessThanOrEqualTo: '$query\uf8ff')
          .limit(40)
          .get();

      return snapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return !blockedIds.contains(data['authorId']);
      }).toList();
    } catch (e) {
      debugPrint("Münakaşa Arama Hatası: $e");
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getTrendingTags() async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('hashtags')
          .orderBy('count', descending: true)
          .limit(6)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'tag': doc.id,
          'count': data['count'] ?? 0,
        };
      }).toList();
    } catch (e) {
      debugPrint("Trend Getirme Hatası: $e");
      return [];
    }
  }

  Future<void> blockUser(String blockedUserId, String blockedUserName,
      String? blockedUserImg) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final batch = _firestore.batch();

    // 1. Subcollection'a ekle
    final subRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('blocked_users')
        .doc(blockedUserId);

    batch.set(subRef, {
      'blockedAt': FieldValue.serverTimestamp(),
      'userId': blockedUserId,
      'userName': blockedUserName,
      'profilePic': blockedUserImg,
    });

    // 2. Ana doküman array'ine ekle (kolay filtreleme için)
    final userRef = _firestore.collection('users').doc(user.uid);
    batch.update(userRef, {
      'blockedUsers': FieldValue.arrayUnion([blockedUserId])
    });

    await batch.commit();
    clearCache(); // Invalidate blocked IDs cache
  }

  Future<void> unblockUser(String blockedUserId) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final batch = _firestore.batch();

    // 1. Subcollection'dan sil
    final subRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('blocked_users')
        .doc(blockedUserId);
    batch.delete(subRef);

    // 2. Ana dokümandan sil
    final userRef = _firestore.collection('users').doc(user.uid);
    batch.update(userRef, {
      'blockedUsers': FieldValue.arrayRemove([blockedUserId])
    });

    await batch.commit();
    clearCache(); // Invalidate blocked IDs cache
  }

  Future<bool> isUserBlocked(String otherUserId) async {
    final user = _auth.currentUser;
    if (user == null) return false;

    // Hem subcollection hem array kontrol edilebilir, array daha hızlı
    final doc = await _firestore.collection('users').doc(user.uid).get();
    final List blocked = doc.data()?['blockedUsers'] ?? [];
    return blocked.contains(otherUserId);
  }

  Future<List<String>> _getBlockedIds() async {
    // Return cached if still valid
    if (_cachedBlockedIds != null &&
        _blockedIdsCacheTime != null &&
        DateTime.now().difference(_blockedIdsCacheTime!) < _cacheDuration) {
      return _cachedBlockedIds!;
    }
    final user = _auth.currentUser;
    if (user == null) return [];

    final doc = await _firestore.collection('users').doc(user.uid).get();
    final List blocked = doc.data()?['blockedUsers'] ?? [];
    _cachedBlockedIds = blocked.map((e) => e.toString()).toList();
    _blockedIdsCacheTime = DateTime.now();
    return _cachedBlockedIds!;
  }

  Future<void> createQuotePost({
    required String content,
    required Map<String, dynamic> originalPostData,
    required String originalPostId,
    String? notificationTitle,
    String? notificationBody,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final userDoc = await _firestore.collection('users').doc(user.uid).get();
    final userData = userDoc.data() ?? {};
    final resolved = _resolveCurrentUserIdentity(userData, user);
    final String authorName = resolved['name']!;
    final String authorUsername = resolved['username']!;
    final String authorImage = resolved['image']!;

    final docRef = await _firestore.collection('discussions').add({
      'authorId': user.uid,
      'authorName': authorName,
      'authorUsername': authorUsername,
      'authorImage': authorImage,
      'isVerified': userData['isVerified'] ?? false,
      'content': content,
      'timestamp': FieldValue.serverTimestamp(),
      'likes': [],
      'reposts': [],
      'commentCount': 0,
      'popularityScore': 0,
      'isQuote': true,
      'originalPostId': originalPostId,
      'originalAuthorId': originalPostData['authorId'],
      'originalAuthorName': originalPostData['authorName'],
      'originalAuthorUsername': originalPostData['authorUsername'],
      'originalContent': originalPostData['content'],
      'originalAuthorImage': originalPostData['authorImage'],
      // Mirror nested originalPostData so Web renders Mobile quote posts seamlessly
      'originalPostData': {
        'authorId': originalPostData['authorId'] ?? '',
        'authorName': originalPostData['authorName'] ?? '',
        'authorUsername': originalPostData['authorUsername'] ?? '',
        'authorImage': originalPostData['authorImage'] ?? '',
        'content': originalPostData['content'] ?? '',
        'imageUrl': originalPostData['imageUrl'] ?? '',
      },
    });

    // MENTION: Kullanıcılardan bahsedilmişse bildir
    NotificationService.handleMentions(
      content: content,
      type: 'quote',
      senderId: user.uid,
      senderName: authorName,
      senderImg: authorImage,
      relatedId: docRef.id,
    );

    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({'stats.discussions': FieldValue.increment(1)});

    await _firestore.collection('discussions').doc(originalPostId).update({
      'reposts': FieldValue.arrayUnion([user.uid]),
      'popularityScore': FieldValue.increment(2),
    }).catchError((_) {});

    if (originalPostData['authorId'] != user.uid) {
      NotificationService.sendInAppNotification(
        targetUserId: originalPostData['authorId'],
        title: notificationTitle ?? "Quoted",
        body: notificationBody ??
            "$authorName quoted your post: $content",
        type: 'social_interaction',
        senderName: authorName,
        senderImg: authorImage,
        relatedId: originalPostId,
      );
    }
  }

  Future<void> reportPost(String postId, String reason) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('reports').add({
      'userId': user.uid,
      'reporterId': user.uid,
      'postId': postId,
      'targetId': postId,
      'targetType': 'discussion_post',
      'reason': reason,
      'timestamp': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'type': 'discussion_post',
      'status': 'pending'
    });
  }

  Future<void> reportContent({
    required String targetType,
    required String targetId,
    required String storyId,
    String? chapterId,
    required String reason,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final normalizedType = targetType.trim().toLowerCase();
    if (!const {'story', 'chapter'}.contains(normalizedType)) {
      throw ArgumentError.value(
          targetType, 'targetType', 'Unsupported content type');
    }
    if (targetId.trim().isEmpty || storyId.trim().isEmpty || reason.trim().isEmpty) {
      throw ArgumentError('A content ID, story ID, and report reason are required.');
    }

    await _firestore.collection('reports').add({
      'userId': user.uid,
      'reporterId': user.uid,
      'targetType': normalizedType,
      'targetId': targetId.trim(),
      'storyId': storyId.trim(),
      if (chapterId != null && chapterId.trim().isNotEmpty)
        'chapterId': chapterId.trim(),
      'reason': reason.trim(),
      'timestamp': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'type': '${normalizedType}_report',
      'status': 'pending',
    });
  }

  Future<List<DocumentSnapshot>> getDiscoveryPosts(
      {DocumentSnapshot? lastDoc, String? category}) async {
    final blockedIds = await _getBlockedIds();

    try {
      Query query = _firestore.collection('discussions');

      if (category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }

      query = query.orderBy('timestamp', descending: true).limit(20);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      QuerySnapshot snapshot = await query.get();

      return snapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return !blockedIds.contains(data['authorId']);
      }).toList();
    } catch (e) {
      debugPrint("Keşfet Hatası: $e");
      return [];
    }
  }

  Future<List<DocumentSnapshot>> getFollowingPosts(
      {DocumentSnapshot? lastDoc}) async {
    final user = _auth.currentUser;
    if (user == null) return [];

    try {
      final blockedIds = await _getBlockedIds();

      // OPTIMIZATION: Cache following IDs to avoid re-reading on every page
      List<String> followingIds;
      if (_cachedFollowingIds != null &&
          _followingIdsCacheTime != null &&
          DateTime.now().difference(_followingIdsCacheTime!) < _cacheDuration) {
        followingIds = List<String>.from(_cachedFollowingIds!);
      } else {
        final followingSnapshot = await _firestore
            .collection('users')
            .doc(user.uid)
            .collection('following')
            .get();
        followingIds = followingSnapshot.docs.map((doc) => doc.id).toList();
        _cachedFollowingIds = List<String>.from(followingIds);
        _followingIdsCacheTime = DateTime.now();
      }

      if (!followingIds.contains(user.uid)) {
        followingIds.add(user.uid);
      }

      if (followingIds.isEmpty) return [];

      followingIds.removeWhere((id) => blockedIds.contains(id));

      if (followingIds.isEmpty) return [];

      // Desteklenen 30'arlı gruplar halinde paralel sorgula (Firestore whereIn limiti 30'dur)
      final List<DocumentSnapshot> combinedDocs = [];
      final List<List<String>> chunks = [];
      for (int i = 0; i < followingIds.length && i < 60; i += 30) {
        chunks.add(followingIds.sublist(
            i, (i + 30 < followingIds.length) ? i + 30 : followingIds.length));
      }

      final snapshots = await Future.wait(chunks.map((ch) {
        Query q = _firestore
            .collection('discussions')
            .where('authorId', whereIn: ch)
            .orderBy('timestamp', descending: true)
            .limit(20);
        if (lastDoc != null) {
          q = q.startAfterDocument(lastDoc);
        }
        return q.get();
      }));

      for (var snap in snapshots) {
        combinedDocs.addAll(snap.docs);
      }

      // Tarihe göre birleşik sırala
      combinedDocs.sort((a, b) {
        final timeA =
            (a.data() as Map<String, dynamic>)['timestamp'] as Timestamp?;
        final timeB =
            (b.data() as Map<String, dynamic>)['timestamp'] as Timestamp?;
        if (timeA == null || timeB == null) return 0;
        return timeB.compareTo(timeA);
      });

      return combinedDocs.take(20).toList();
    } catch (e) {
      debugPrint("Takip Akışı Hatası: $e");
      return [];
    }
  }

  Future<void> toggleLike({
    required String postId,
    required String postOwnerId,
    required bool isLiked,
    String? notificationTitle,
    String? notificationBody,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;
    if (isLiked) {
      await _firestore.collection('discussions').doc(postId).update({
        'likes': FieldValue.arrayRemove([user.uid]),
        'popularityScore': FieldValue.increment(-1)
      });
    } else {
      await _firestore.collection('discussions').doc(postId).update({
        'likes': FieldValue.arrayUnion([user.uid]),
        'popularityScore': FieldValue.increment(1)
      });
      if (postOwnerId != user.uid) {
        final userDoc =
            await _firestore.collection('users').doc(user.uid).get();
        final userData = userDoc.data() ?? {};
        final resolved = _resolveCurrentUserIdentity(userData, user);
        NotificationService.sendInAppNotification(
            targetUserId: postOwnerId,
            title: notificationTitle ?? "Like",
            body: notificationBody ??
                "${resolved['name']} liked your post.",
            type: 'social_interaction',
            senderName: resolved['name'],
            senderImg: resolved['image'],
            relatedId: postId);
      }
    }
  }

  static final Set<String> _viewedPostIds = {};

  Future<void> incrementViewCount(String postId) async {
    if (_auth.currentUser == null || postId.isEmpty) return;
    if (_viewedPostIds.length > 500) _viewedPostIds.clear();
    if (!_viewedPostIds.add(postId)) return;
    try {
      await _firestore.collection('discussions').doc(postId).update({
        'views': FieldValue.increment(1),
        'popularityScore': FieldValue.increment(1)
      });
    } catch (e) {
      _viewedPostIds.remove(postId);
      debugPrint('incrementViewCount error: $e');
    }
  }

  Future<void> toggleRepost({
    required String postId,
    required String postOwnerId,
    required bool isReposted,
    String? notificationTitle,
    String? notificationBody,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;
    final uid = user.uid;
    if (isReposted) {
      await _firestore.collection('discussions').doc(postId).update({
        'reposts': FieldValue.arrayRemove([uid]),
        'popularityScore': FieldValue.increment(-2)
      });
    } else {
      await _firestore.collection('discussions').doc(postId).update({
        'reposts': FieldValue.arrayUnion([uid]),
        'popularityScore': FieldValue.increment(2)
      });

      if (postOwnerId != uid) {
        final userDoc = await _firestore.collection('users').doc(uid).get();
        final userData = userDoc.data() ?? {};
        final resolved = _resolveCurrentUserIdentity(userData, user);
        NotificationService.sendInAppNotification(
          targetUserId: postOwnerId,
          title: notificationTitle ?? "Reposted",
          body: notificationBody ??
              "${resolved['name']} reposted your post.",
          type: 'social_interaction',
          senderName: resolved['name'],
          senderImg: resolved['image'],
          relatedId: postId,
        );
      }
    }
  }

  Future<void> deletePost(String postId) async {
    await _firestore.collection('discussions').doc(postId).delete();
  }

  Future<void> updatePost(String postId, String newContent) async {
    await _firestore.collection('discussions').doc(postId).update({
      'content': newContent,
      'isEdited': true,
      'editedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> addComment({
    required String postId,
    required String postOwnerId,
    required String commentText,
    String? notificationTitle,
    String? notificationBody,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;
    final userDoc = await _firestore.collection('users').doc(user.uid).get();
    final userData = userDoc.data() ?? {};
    final resolved = _resolveCurrentUserIdentity(userData, user);
    final String authorName = resolved['name']!;
    final String authorImage = resolved['image']!;

    await _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .add({
      'authorId': user.uid,
      'authorName': authorName,
      'authorImage': authorImage,
      'content': commentText,
      'timestamp': FieldValue.serverTimestamp(),
      'likes': [],
      'replyCount': 0
    });

    // MENTION: Kullanıcılardan bahsedilmişse bildir
    NotificationService.handleMentions(
      content: commentText,
      type: 'comment',
      senderId: user.uid,
      senderName: authorName,
      senderImg: authorImage,
      relatedId: postId,
    );

    await _firestore.collection('discussions').doc(postId).update({
      'commentCount': FieldValue.increment(1),
      'popularityScore': FieldValue.increment(2)
    });
    if (postOwnerId != user.uid) {
      NotificationService.sendInAppNotification(
          targetUserId: postOwnerId,
          title: notificationTitle ?? "New Comment",
          body: notificationBody ??
              "$authorName commented on your post: $commentText",
          type: 'social_reply',
          senderName: authorName,
          senderImg: authorImage,
          relatedId: postId);
    }
  }

  Stream<QuerySnapshot> getComments(String postId) {
    return _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .orderBy('timestamp', descending: true)
        .limit(60)
        .snapshots();
  }

  Future<void> toggleCommentLike(
      String postId,
      String commentId,
      String commentOwnerId,
      bool isLiked,
      {String? notificationTitle,
      String? notificationBody}) async {
    final user = _auth.currentUser;
    if (user == null) return;
    final docRef = _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId);
    if (isLiked) {
      await docRef.update({
        'likes': FieldValue.arrayRemove([user.uid])
      });
    } else {
      await docRef.update({
        'likes': FieldValue.arrayUnion([user.uid])
      });
      if (commentOwnerId != user.uid) {
        final userDoc =
            await _firestore.collection('users').doc(user.uid).get();
        final userData = userDoc.data() ?? {};
        final resolved = _resolveCurrentUserIdentity(userData, user);
        NotificationService.sendInAppNotification(
            targetUserId: commentOwnerId,
            title: notificationTitle ?? "Comment Like",
            body: notificationBody ?? "${resolved['name']} liked your comment.",
            type: 'like_comment',
            senderName: resolved['name'],
            senderImg: resolved['image'],
            relatedId: postId);
      }
    }
  }

  Stream<QuerySnapshot> getReplies(String postId, String commentId) {
    return _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .collection('replies')
        .orderBy('timestamp', descending: false)
        .limit(30)
        .snapshots();
  }

  /// One-shot bounded replies fetch (avoids N simultaneous live streams per comment).
  Future<QuerySnapshot> getRepliesOnce(String postId, String commentId) {
    return _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .collection('replies')
        .orderBy('timestamp', descending: false)
        .limit(30)
        .get();
  }

  Future<void> toggleReplyLike(
    String postId,
    String commentId,
    String replyId,
    String replyOwnerId,
    bool isLiked, {
    String? notificationTitle,
    String? notificationBody,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;
    final docRef = _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .collection('replies')
        .doc(replyId);
    if (isLiked) {
      await docRef.update({
        'likes': FieldValue.arrayRemove([user.uid])
      });
    } else {
      await docRef.update({
        'likes': FieldValue.arrayUnion([user.uid])
      });
      if (replyOwnerId.isNotEmpty && replyOwnerId != user.uid) {
        final userDoc =
            await _firestore.collection('users').doc(user.uid).get();
        final userData = userDoc.data() ?? {};
        final resolved = _resolveCurrentUserIdentity(userData, user);
        NotificationService.sendInAppNotification(
          targetUserId: replyOwnerId,
          title: notificationTitle ?? 'Reply Like',
          body: notificationBody ?? '${resolved['name']} liked your reply.',
          type: 'like_comment',
          senderName: resolved['name'],
          senderImg: resolved['image'],
          relatedId: postId,
        );
      }
    }
  }

  Future<void> deleteComment(String postId, String commentId) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .delete();
    await _firestore.collection('discussions').doc(postId).update({
      'commentCount': FieldValue.increment(-1),
    }).catchError((_) {});
  }

  Future<void> deleteReply(
    String postId,
    String commentId,
    String replyId,
  ) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .collection('replies')
        .doc(replyId)
        .delete();
    await _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .update({'replyCount': FieldValue.increment(-1)}).catchError((_) {});
  }

  Future<void> replyToComment(
      String postId,
      String parentCommentId,
      String parentOwnerId,
      String content,
      {String? notificationTitle,
      String? notificationBody}) async {
    final user = _auth.currentUser;
    if (user == null) return;
    final userDoc = await _firestore.collection('users').doc(user.uid).get();
    final userData = userDoc.data() ?? {};
    final resolved = _resolveCurrentUserIdentity(userData, user);
    final String authorName = resolved['name']!;
    final String authorImage = resolved['image']!;

    await _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(parentCommentId)
        .collection('replies')
        .add({
      'content': content,
      'authorId': user.uid,
      'authorName': authorName,
      'authorImage': authorImage,
      'timestamp': FieldValue.serverTimestamp(),
      'likes': [],
      'parentOwnerId': parentOwnerId
    });

    // MENTION: Kullanıcılardan bahsedilmişse bildir
    NotificationService.handleMentions(
      content: content,
      type: 'reply',
      senderId: user.uid,
      senderName: authorName,
      senderImg: authorImage,
      relatedId: postId,
    );

    await _firestore
        .collection('discussions')
        .doc(postId)
        .collection('comments')
        .doc(parentCommentId)
        .update({'replyCount': FieldValue.increment(1)});
    if (parentOwnerId != user.uid) {
      NotificationService.sendInAppNotification(
          targetUserId: parentOwnerId,
          title: notificationTitle ?? "New Reply",
          body: notificationBody ?? "$authorName replied to your comment: $content",
          type: 'social_reply',
          senderName: authorName,
          senderImg: authorImage,
          relatedId: postId);
    }
  }

  Future<List<Map<String, dynamic>>> getBlockedUsers() async {
    final user = _auth.currentUser;
    if (user == null) return [];

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('blocked_users')
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return {
        'uid': doc.id,
        'name': (data['userName'] ?? '').toString().trim(),
        'profilePic': data['profilePic'] ?? '',
        'username': (data['username'] ?? '').toString().trim(),
      };
    }).toList();
  }

  Future<void> reportUser(String reportedUserId, String reason) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('reports').add({
      'userId': user.uid,
      'reporterId': user.uid,
      'reportedUserId': reportedUserId,
      'targetId': reportedUserId,
      'targetType': 'user',
      'reason': reason,
      'timestamp': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'type': 'user_report',
      'status': 'pending'
    });
  }
}
