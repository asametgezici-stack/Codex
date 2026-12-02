import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Model for a user collection
class StoryCollection {
  final String id;
  final String name;
  final String? coverUrl;
  final List<String> storyIds;
  final DateTime createdAt;
  final bool isPublic;

  StoryCollection({
    required this.id,
    required this.name,
    this.coverUrl,
    required this.storyIds,
    required this.createdAt,
    this.isPublic = false,
  });

  factory StoryCollection.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return StoryCollection(
      id: doc.id,
      name: data['name'] ?? 'Koleksiyon',
      coverUrl: data['coverUrl'],
      storyIds: List<String>.from(data['storyIds'] ?? []),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isPublic: data['isPublic'] ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'coverUrl': coverUrl,
    'storyIds': storyIds,
    'createdAt': Timestamp.fromDate(createdAt),
    'isPublic': isPublic,
  };
}

/// Service for managing user story collections
class CollectionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  String? get _userId => FirebaseAuth.instance.currentUser?.uid;

  /// Get reference to user's collections
  CollectionReference<Map<String, dynamic>> get _collectionsRef {
    if (_userId == null) throw Exception('User not authenticated');
    return _firestore.collection('users').doc(_userId).collection('collections');
  }

  /// Stream all collections for current user
  Stream<List<StoryCollection>> streamCollections() {
    if (_userId == null) return Stream.value([]);
    
    return _collectionsRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => StoryCollection.fromFirestore(doc))
            .toList());
  }

  /// Get a single collection by ID
  Future<StoryCollection?> getCollection(String collectionId) async {
    if (_userId == null) return null;
    
    final doc = await _collectionsRef.doc(collectionId).get();
    if (!doc.exists) return null;
    return StoryCollection.fromFirestore(doc);
  }

  /// Create a new collection
  Future<String?> createCollection({
    required String name,
    String? coverUrl,
    List<String> storyIds = const [],
    bool isPublic = false,
  }) async {
    if (_userId == null) return null;

    final docRef = await _collectionsRef.add({
      'name': name,
      'coverUrl': coverUrl,
      'storyIds': storyIds,
      'createdAt': FieldValue.serverTimestamp(),
      'isPublic': isPublic,
    });

    return docRef.id;
  }

  /// Update collection details
  Future<void> updateCollection({
    required String collectionId,
    String? name,
    String? coverUrl,
    bool? isPublic,
  }) async {
    if (_userId == null) return;

    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (coverUrl != null) updates['coverUrl'] = coverUrl;
    if (isPublic != null) updates['isPublic'] = isPublic;

    if (updates.isNotEmpty) {
      await _collectionsRef.doc(collectionId).update(updates);
    }
  }

  /// Delete a collection
  Future<void> deleteCollection(String collectionId) async {
    if (_userId == null) return;
    await _collectionsRef.doc(collectionId).delete();
  }

  /// Add a story to a collection
  Future<void> addStoryToCollection({
    required String collectionId,
    required String storyId,
  }) async {
    if (_userId == null) return;

    await _collectionsRef.doc(collectionId).update({
      'storyIds': FieldValue.arrayUnion([storyId]),
    });
  }

  /// Remove a story from a collection
  Future<void> removeStoryFromCollection({
    required String collectionId,
    required String storyId,
  }) async {
    if (_userId == null) return;

    await _collectionsRef.doc(collectionId).update({
      'storyIds': FieldValue.arrayRemove([storyId]),
    });
  }

  /// Check if a story is in any collection
  Future<List<String>> getCollectionsContainingStory(String storyId) async {
    if (_userId == null) return [];

    final snapshot = await _collectionsRef
        .where('storyIds', arrayContains: storyId)
        .get();

    return snapshot.docs.map((doc) => doc.id).toList();
  }

  /// Add story to multiple collections at once
  Future<void> addStoryToMultipleCollections({
    required String storyId,
    required List<String> collectionIds,
  }) async {
    if (_userId == null) return;

    final batch = _firestore.batch();
    for (final collectionId in collectionIds) {
      batch.update(_collectionsRef.doc(collectionId), {
        'storyIds': FieldValue.arrayUnion([storyId]),
      });
    }
    await batch.commit();
  }

  /// Toggle story in collection
  Future<bool> toggleStoryInCollection({
    required String collectionId,
    required String storyId,
  }) async {
    if (_userId == null) return false;

    final doc = await _collectionsRef.doc(collectionId).get();
    if (!doc.exists) return false;

    final storyIds = List<String>.from(doc.data()?['storyIds'] ?? []);
    final isInCollection = storyIds.contains(storyId);

    if (isInCollection) {
      await removeStoryFromCollection(collectionId: collectionId, storyId: storyId);
    } else {
      await addStoryToCollection(collectionId: collectionId, storyId: storyId);
    }

    return !isInCollection; // Return new state
  }

  /// Get public collections from a user
  Stream<List<StoryCollection>> streamUserPublicCollections(String userId,
      {int limit = 30}) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('collections')
        .where('isPublic', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => StoryCollection.fromFirestore(doc))
            .toList());
  }

  // ──────────────────────────────────────────────────────────────────────
  // Featured / Editorial Playlists
  // Stored at top-level `featured_playlists` collection so multiple users
  // (and editors) can curate themed reading lists shown on the discover tab.
  // ──────────────────────────────────────────────────────────────────────

  /// Stream all featured/editor-curated playlists, newest first.
  Stream<List<FeaturedPlaylist>> streamFeaturedPlaylists({int limit = 20}) {
    return _firestore
        .collection('featured_playlists')
        .where('isActive', isEqualTo: true)
        .orderBy('priority', descending: true)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => FeaturedPlaylist.fromFirestore(d)).toList());
  }

  /// One-shot fetch — useful for caching.
  Future<List<FeaturedPlaylist>> getFeaturedPlaylists({int limit = 20}) async {
    final snap = await _firestore
        .collection('featured_playlists')
        .where('isActive', isEqualTo: true)
        .orderBy('priority', descending: true)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .get();
    return snap.docs.map((d) => FeaturedPlaylist.fromFirestore(d)).toList();
  }

  /// Get a single featured playlist by ID.
  Future<FeaturedPlaylist?> getFeaturedPlaylist(String id) async {
    final doc = await _firestore.collection('featured_playlists').doc(id).get();
    if (!doc.exists) return null;
    return FeaturedPlaylist.fromFirestore(doc);
  }

  /// Stream featured playlists with fallback to public reading_lists.
  /// When the `featured_playlists` collection is empty (no editorial content
  /// yet), we surface public user-created reading lists instead so the
  /// carousel section is never blank.
  Stream<List<FeaturedPlaylist>> streamFeaturedWithFallback({int limit = 10}) {
    return streamFeaturedPlaylists(limit: limit).asyncExpand((featured) {
      if (featured.isNotEmpty) {
        return Stream.value(featured);
      }
      // Fallback: use public reading_lists that have at least 1 story
      return _firestore
          .collection('reading_lists')
          .where('isPublic', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(limit)
          .snapshots()
          .map((snap) => snap.docs
              .where((d) {
                final ids = d.data()['storyIds'];
                return ids is List && ids.isNotEmpty;
              })
              .map((d) => FeaturedPlaylist.fromReadingList(d))
              .toList());
    });
  }
}

/// Editor-curated themed playlist (e.g. "Best Sci-Fi of 2025",
/// "Cozy Reads for Rainy Days"). Created via Firestore admin console
/// or a future admin panel. Differs from user collections by living at
/// the top-level `featured_playlists` collection.
class FeaturedPlaylist {
  final String id;
  final String title;
  final String? subtitle;
  final String? description;
  final String? coverUrl;
  final String curator; // editor display name
  final String? curatorId;
  final List<String> storyIds;
  final List<String> tags; // e.g. ["sci-fi", "cozy"]
  final int priority; // higher = shown first
  final bool isActive;
  final DateTime createdAt;

  FeaturedPlaylist({
    required this.id,
    required this.title,
    this.subtitle,
    this.description,
    this.coverUrl,
    required this.curator,
    this.curatorId,
    required this.storyIds,
    this.tags = const [],
    this.priority = 0,
    this.isActive = true,
    required this.createdAt,
  });

  factory FeaturedPlaylist.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FeaturedPlaylist(
      id: doc.id,
      title: data['title'] ?? '',
      subtitle: data['subtitle'],
      description: data['description'],
      coverUrl: data['coverUrl'],
      curator: data['curator'] ?? 'Codex Editors',
      curatorId: data['curatorId'],
      storyIds: List<String>.from(data['storyIds'] ?? []),
      tags: List<String>.from(data['tags'] ?? []),
      priority: ((data['priority'] as num?) ?? 0).toInt(),
      isActive: data['isActive'] ?? true,
      createdAt:
          (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// Create a [FeaturedPlaylist] from a `reading_lists` document.
  /// Maps `name` → `title`, `creatorName` → `curator`, etc.
  factory FeaturedPlaylist.fromReadingList(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FeaturedPlaylist(
      id: doc.id,
      title: data['name'] ?? '',
      subtitle: data['description'],
      description: data['description'],
      coverUrl: data['coverUrl'],
      curator: data['creatorName'] ?? 'Anonim',
      curatorId: data['creatorId'],
      storyIds: List<String>.from(data['storyIds'] ?? []),
      tags: const [],
      priority: 0,
      isActive: true,
      createdAt:
          (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
