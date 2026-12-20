import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import 'image_compression_service.dart';

class CachedClubsPage {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> docs;
  final DocumentSnapshot<Map<String, dynamic>>? lastDoc;
  final bool hasMore;
  final DateTime fetchedAt;

  CachedClubsPage({
    required this.docs,
    required this.lastDoc,
    required this.hasMore,
    required this.fetchedAt,
  });

  bool get isFresh =>
      DateTime.now().difference(fetchedAt) < const Duration(seconds: 90);
}

class ChannelService {
  static const int discoveryPageSize = 20;
  static const int maxMessageChars = 1500;
  static CachedClubsPage? _discoveryCache;
  static Set<String>? _myClubIdsCache;
  static String? _myClubIdsUid;
  static DateTime? _myClubIdsFetchedAt;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  static void invalidateDiscoveryCache() {
    _discoveryCache = null;
    _myClubIdsCache = null;
    _myClubIdsFetchedAt = null;
  }

  /// Detects external chat links / phone numbers for 13-17 minor safety in Book Club chats.
  static bool containsBlockedMinorContactInfo(String text) {
    final lower = text.toLowerCase();
    final linkRegex = RegExp(
      r'(https?:\/\/|www\.|t\.me\/|wa\.me\/|discord\.gg\/|discord\.com\/invite|instagram\.com\/|snapchat\.com\/|tiktok\.com\/|telegram\.me\/)',
      caseSensitive: false,
    );
    if (linkRegex.hasMatch(lower)) return true;
    final digitsOnly = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.length >= 10) return true;
    return false;
  }

  /// BILLING-SAFE: One-shot 90s-cached discovery page (ZERO live onSnapshot!)
  Future<CachedClubsPage> fetchClubsPage({bool forceRefresh = false}) async {
    if (!forceRefresh && _discoveryCache != null && _discoveryCache!.isFresh) {
      return _discoveryCache!;
    }
    final snap = await _firestore
        .collection('channels')
        .orderBy('createdAt', descending: true)
        .limit(discoveryPageSize)
        .get();
    final page = CachedClubsPage(
      docs: snap.docs,
      lastDoc: snap.docs.isNotEmpty ? snap.docs.last : null,
      hasMore: snap.docs.length >= discoveryPageSize,
      fetchedAt: DateTime.now(),
    );
    _discoveryCache = page;
    return page;
  }

  /// BILLING-SAFE: Cursor-paginated next 20 clubs.
  Future<CachedClubsPage> fetchMoreClubs(
      DocumentSnapshot<Map<String, dynamic>> lastDoc) async {
    final snap = await _firestore
        .collection('channels')
        .orderBy('createdAt', descending: true)
        .startAfterDocument(lastDoc)
        .limit(discoveryPageSize)
        .get();
    final merged = <QueryDocumentSnapshot<Map<String, dynamic>>>[
      ...(_discoveryCache?.docs ?? const []),
      ...snap.docs,
    ];
    final seen = <String>{};
    final deduped = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    for (final d in merged) {
      if (seen.add(d.id)) deduped.add(d);
    }
    final page = CachedClubsPage(
      docs: deduped,
      lastDoc: snap.docs.isNotEmpty ? snap.docs.last : lastDoc,
      hasMore: snap.docs.length >= discoveryPageSize,
      fetchedAt: DateTime.now(),
    );
    _discoveryCache = page;
    return page;
  }

  /// BILLING-SAFE: One-shot 90s-cached set of joined club IDs.
  Future<Set<String>> fetchMyClubIds({bool forceRefresh = false}) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return <String>{};
    if (!forceRefresh &&
        _myClubIdsUid == uid &&
        _myClubIdsCache != null &&
        _myClubIdsFetchedAt != null &&
        DateTime.now().difference(_myClubIdsFetchedAt!) <
            const Duration(seconds: 90)) {
      return Set<String>.from(_myClubIdsCache!);
    }
    final snap = await _firestore
        .collection('users')
        .doc(uid)
        .collection('myChannels')
        .limit(50)
        .get();
    final ids = snap.docs.map((d) => d.id).toSet();
    _myClubIdsUid = uid;
    _myClubIdsCache = ids;
    _myClubIdsFetchedAt = DateTime.now();
    return Set<String>.from(ids);
  }

  // Create a new Book Club (Using Batch for Atomicity)
  Future<String> createChannel({
    required String name,
    required String description,
    required String imageUrl,
    required String ownerId,
    List<String> initialMembers = const [],
    String type = 'general', // 'general' or 'announcement'
    String category = 'general',
    bool isPublic = true,
    bool isMature = false,
    bool isVip = false,
    int minCoinCost = 0,
  }) async {
    final docRef = _firestore.collection('channels').doc();
    final channelId = docRef.id;

    final batch = _firestore.batch();
    final safeName = name.trim().length > 80 ? name.trim().substring(0, 80) : name.trim();
    final safeDesc = description.trim().length > 500
        ? description.trim().substring(0, 500)
        : description.trim();
    final safeCategory = category.trim().isEmpty ? 'general' : category.trim();

    // Determine total member count (owner + initial members)
    final allMemberIds = {ownerId, ...initialMembers};

    // 1. Set Channel Data
    batch.set(docRef, {
      'id': channelId,
      'name': safeName,
      'description': safeDesc,
      'imageUrl': imageUrl,
      'ownerId': ownerId,
      'createdAt': FieldValue.serverTimestamp(),
      'membersCount': allMemberIds.length,
      'lastMessage': null,
      'type': type,
      'category': safeCategory,
      'isPublic': isPublic,
      if (isMature) 'isMature': true,
      if (isVip) 'isVip': true,
      if (minCoinCost > 0) 'minCoinCost': minCoinCost,
    });

    // 2. Add owner as admin
    final ownerMemberRef = docRef.collection('members').doc(ownerId);
    batch.set(ownerMemberRef, {
      'userId': ownerId,
      'role': 'admin',
      'joinedAt': FieldValue.serverTimestamp(),
    });

    // 3. Add channel to owner's myChannels
    final ownerMyChannelRef = _firestore
        .collection('users')
        .doc(ownerId)
        .collection('myChannels')
        .doc(channelId);
    batch.set(ownerMyChannelRef, {
      'joinedAt': FieldValue.serverTimestamp(),
    });

    // 4. Add initial members
    for (final memberId in initialMembers) {
      if (memberId == ownerId) continue;

      final memberRef = docRef.collection('members').doc(memberId);
      batch.set(memberRef, {
        'userId': memberId,
        'role': 'member',
        'joinedAt': FieldValue.serverTimestamp(),
      });

      final memberMyChannelRef = _firestore
          .collection('users')
          .doc(memberId)
          .collection('myChannels')
          .doc(channelId);
      batch.set(memberMyChannelRef, {
        'joinedAt': FieldValue.serverTimestamp(),
      });
    }

    await batch.commit();
    invalidateDiscoveryCache();

    return channelId;
  }

  // Delete Channel (Also cleans owner's myChannels record & invalidates cache)
  Future<void> deleteChannel(String channelId) async {
    final uid = _auth.currentUser?.uid;
    final batch = _firestore.batch();
    batch.delete(_firestore.collection('channels').doc(channelId));
    if (uid != null && uid.isNotEmpty) {
      batch.delete(_firestore
          .collection('users')
          .doc(uid)
          .collection('myChannels')
          .doc(channelId));
    }
    await batch.commit();
    invalidateDiscoveryCache();
  }

  // Upload File to Storage
  Future<String> uploadFile({
    required String channelId,
    required String filePath,
    required String fileName,
    String? contentType,
  }) async {
    final ref = _storage
        .ref()
        .child('channels')
        .child(channelId)
        .child('media')
        .child(fileName);
    
    final bool isImage = contentType == null || contentType.startsWith('image/');
    if (isImage) {
      final source = kIsWeb ? XFile(filePath) : File(filePath);
      return await ImageCompressionService.uploadImage(
        file: source,
        storagePath: 'channels/$channelId/media/$fileName',
        preset: ImageUploadPreset.post,
        storage: _storage,
      );
    }

    final metadata = SettableMetadata(
      contentType: contentType,
      cacheControl: 'public, max-age=31536000',
    );
    if (kIsWeb) {
      final xfile = XFile(filePath);
      final bytes = await xfile.readAsBytes();
      await ref.putData(bytes, metadata);
    } else {
      final uploadTask = ref.putFile(File(filePath), metadata);
      await uploadTask;
    }
    return await ref.getDownloadURL();
  }

  // Get all channels (for discovery)
  Stream<QuerySnapshot> streamValues({int limit = 50}) {
    return _firestore
        .collection('channels')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  // Get all channels (for discovery)
  Stream<QuerySnapshot> streamChannels({int limit = 50}) {
    return _firestore
        .collection('channels')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  // Get channels user has joined
  // Note: This requires a composite index or a different data structure if scaling.
  // For now, filtering client-side or separate 'user_channels' collection is common.
  // We'll use a simpler approach: Client checks membership or we query subcollection (expensive).
  // Better approach: 'users/{userId}/joinedChannels'
  Future<void> joinChannel(String channelId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final channelRef = _firestore.collection('channels').doc(channelId);
    final memberRef = channelRef.collection('members').doc(userId);

    await _firestore.runTransaction((transaction) async {
      final member = await transaction.get(memberRef);
      if (member.exists) return;
      transaction.set(memberRef, {
        'userId': userId,
        'role': 'member',
        'joinedAt': FieldValue.serverTimestamp(),
      });
      final chSnap = await transaction.get(channelRef);
      final currentCount =
          ((chSnap.data()?['membersCount'] as num?)?.toInt() ?? 0).clamp(0, 10000000);
      transaction.update(channelRef, {'membersCount': currentCount + 1});
      transaction.set(_firestore.collection('users').doc(userId)
          .collection('myChannels').doc(channelId), {
        'joinedAt': FieldValue.serverTimestamp(),
      });
    });
    _myClubIdsCache?.add(channelId);
    _discoveryCache = null;
  }

  Future<void> leaveChannel(String channelId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final channelRef = _firestore.collection('channels').doc(channelId);
    final memberRef = channelRef.collection('members').doc(userId);
    await _firestore.runTransaction((transaction) async {
      final member = await transaction.get(memberRef);
      if (!member.exists) return;
      final chSnap = await transaction.get(channelRef);
      final currentCount =
          ((chSnap.data()?['membersCount'] as num?)?.toInt() ?? 1);
      final nextCount = (currentCount - 1).clamp(0, 10000000);
      transaction.delete(memberRef);
      transaction.update(channelRef, {'membersCount': nextCount});
      transaction.delete(_firestore.collection('users').doc(userId)
          .collection('myChannels').doc(channelId));
    });
    _myClubIdsCache?.remove(channelId);
    _discoveryCache = null;
  }

  // Check if user is member
  Future<bool> isMember(String channelId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return false;

    final doc = await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId)
        .get();
    return doc.exists;
  }

  // Stream membership status for UI updates
  Stream<bool> streamIsMember(String channelId) {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return Stream.value(false);

    return _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId)
        .snapshots()
        .map((doc) => doc.exists);
  }

  // Kick Member (Atomic transaction — never drops membersCount below 0!)
  Future<void> kickMember(String channelId, String userId) async {
    final channelRef = _firestore.collection('channels').doc(channelId);
    final memberRef = channelRef.collection('members').doc(userId);
    final myChannelRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('myChannels')
        .doc(channelId);

    await _firestore.runTransaction((transaction) async {
      final memberSnap = await transaction.get(memberRef);
      if (!memberSnap.exists) return;
      final chSnap = await transaction.get(channelRef);
      final currentCount =
          ((chSnap.data()?['membersCount'] as num?)?.toInt() ?? 1);
      final nextCount = (currentCount - 1).clamp(0, 10000000);
      transaction.delete(memberRef);
      transaction.update(channelRef, {'membersCount': nextCount});
    });
    // Best-effort cleanup of target's myChannels mirror (rules allow admin/owner or self)
    await myChannelRef.delete().catchError((_) {});
    _discoveryCache = null;
  }

  // Get joined channels
  Stream<QuerySnapshot> streamJoinedChannels({int limit = 50}) {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return const Stream.empty();

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('myChannels')
        .limit(limit)
        .snapshots();
  }

  // Ban Member (Atomic transaction — never drops membersCount below 0!)
  Future<void> banMember(String channelId, String userId) async {
    final channelRef = _firestore.collection('channels').doc(channelId);
    final banRef = channelRef.collection('bans').doc(userId);
    final memberRef = channelRef.collection('members').doc(userId);
    final myChannelRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('myChannels')
        .doc(channelId);

    await _firestore.runTransaction((transaction) async {
      final memberSnap = await transaction.get(memberRef);
      final chSnap = await transaction.get(channelRef);
      final currentCount =
          ((chSnap.data()?['membersCount'] as num?)?.toInt() ?? 0);

      transaction.set(banRef, {
        'userId': userId,
        'bannedAt': FieldValue.serverTimestamp(),
        'bannedBy': _auth.currentUser?.uid,
      });

      if (memberSnap.exists) {
        transaction.delete(memberRef);
        transaction.update(
            channelRef, {'membersCount': (currentCount - 1).clamp(0, 10000000)});
      }
    });
    await myChannelRef.delete().catchError((_) {});
    _discoveryCache = null;
  }

  // Add Member (Admin Action)
  Future<void> addMember(String channelId, String userId) async {
    final batch = _firestore.batch();

    // Add to members
    final memberRef = _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId);
    batch.set(memberRef, {
      'userId': userId,
      'role': 'member',
      'joinedAt': FieldValue.serverTimestamp(),
    });

    // Add to user's myChannels
    final myChannelRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('myChannels')
        .doc(channelId);
    batch.set(myChannelRef, {
      'joinedAt': FieldValue.serverTimestamp(),
    });

    // Update count
    final channelRef = _firestore.collection('channels').doc(channelId);
    batch.update(channelRef, {
      'membersCount': FieldValue.increment(1),
    });

    await batch.commit();
  }

  // Mute Member
  Future<void> muteMember(
      String channelId, String userId, Duration duration) async {
    final muteUntil = DateTime.now().add(duration);

    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId)
        .update({
      'mutedUntil': Timestamp.fromDate(muteUntil),
    });
  }

  // Unmute Member
  Future<void> unmuteMember(String channelId, String userId) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId)
        .update({
      'mutedUntil': FieldValue.delete(),
    });
  }

  // --- Room Management ---

  Future<String> createRoom({
    required String channelId,
    required String name,
    required String type, // 'text', 'locked', 'broadcast'
    String? password,
    String? categoryId, // Optional category
    int maxCapacity = 0, // 0 means unlimited
  }) async {
    final docRef = _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc();
    final bool hasPassword = password != null && password.trim().isNotEmpty;
    final userId = _auth.currentUser?.uid;
    await docRef.set({
      'name': name,
      'type': hasPassword ? 'locked' : type,
      'isLocked': hasPassword,
      'isPasswordProtected': hasPassword,
      'categoryId': categoryId,
      'maxCapacity': maxCapacity,
      'membersCount': userId != null ? 1 : 0,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Automatically add creator to room members
    if (userId != null) {
      await docRef.collection('members').doc(userId).set({
        'userId': userId,
        'joinedAt': FieldValue.serverTimestamp(),
        'role': 'owner', // Optional: simpler permission
      });
    }

    // Store room password securely hashed on the server (never plaintext in Firestore)
    if (hasPassword) {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('setRoomPassword')
          .call({
        'channelId': channelId,
        'roomId': docRef.id,
        'password': password.trim(),
      });
    }

    return docRef.id;
  }

  Stream<QuerySnapshot> streamRooms(String channelId) {
    return _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  Future<void> deleteRoom(String channelId, String roomId) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .delete();
  }

  // Update Room Details (Name, Password, etc.)
  Future<void> updateRoomDetails(String channelId, String roomId, Map<String, dynamic> updates) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .update(updates);
  }

  // --- Category Management ---

  Future<String> createCategory(String channelId, String name) async {
    final docRef = _firestore
        .collection('channels')
        .doc(channelId)
        .collection('categories')
        .doc();
    await docRef.set({
      'name': name,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  Stream<QuerySnapshot> streamCategories(String channelId) {
    return _firestore
        .collection('channels')
        .doc(channelId)
        .collection('categories')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  Future<void> updateCategory(String channelId, String categoryId, String name) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('categories')
        .doc(categoryId)
        .update({'name': name});
  }

  Future<void> deleteCategory(String channelId, String categoryId) async {
    // Note: Rooms in this category should ideally be updated to null category
    // In a real app, a batch or cloud function would handle this.
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('categories')
        .doc(categoryId)
        .delete();
  }

  // Updated Send Message to support Rooms (BILLING-SAFE: avoids 2 redundant reads per message!)
  Future<void> sendMessage({
    required String channelId,
    required String content,
    required String type, // 'text', 'image', 'video', 'story'
    required String senderName,
    required String senderImage,
    String? roomId,
    Map<String, dynamic>? replyTo,
    Map<String, dynamic>? metadata,
    bool skipMembershipPrecheck = false,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    if (!skipMembershipPrecheck) {
      final memberDoc = await _firestore
          .collection('channels')
          .doc(channelId)
          .collection('members')
          .doc(userId)
          .get();
      if (memberDoc.exists) {
        final data = memberDoc.data();
        if (data != null && data['mutedUntil'] != null) {
          final Timestamp mutedUntil = data['mutedUntil'];
          if (mutedUntil.toDate().isAfter(DateTime.now())) {
            throw Exception("You are muted until ${mutedUntil.toDate()}");
          }
        }
      } else {
        throw Exception("You must be a member to send messages.");
      }

      final banDoc = await _firestore
          .collection('channels')
          .doc(channelId)
          .collection('bans')
          .doc(userId)
          .get();
      if (banDoc.exists) {
        throw Exception("You are banned from this channel.");
      }
    }

    // Enforce max length & profanity filter
    final trimmed = content.trim();
    final bounded = trimmed.length > maxMessageChars
        ? trimmed.substring(0, maxMessageChars)
        : trimmed;
    final filteredContent = filterProfanity(bounded);

    DocumentReference docRef;
    if (roomId != null) {
      docRef = _firestore
          .collection('channels')
          .doc(channelId)
          .collection('rooms')
          .doc(roomId)
          .collection('messages')
          .doc();
    } else {
      docRef = _firestore
          .collection('channels')
          .doc(channelId)
          .collection('messages')
          .doc();
    }

    final messageData = {
      'senderId': userId,
      'senderName': senderName,
      'senderImage': senderImage,
      'content': filteredContent,
      'type': type,
      'timestamp': FieldValue.serverTimestamp(),
      'replyTo': replyTo,
      'metadata': metadata,
      'reactions': {},
      'isPinned': false,
    };

    await docRef.set(messageData);

    if (roomId == null) {
      // Update channel's last message for indexing
      await _firestore.collection('channels').doc(channelId).update({
        'lastMessage': messageData,
      });
    }
  }

  Future<void> sendStoryMessage({
    required String channelId,
    required String storyId,
    required String storyTitle,
    required String storyCover,
    required String senderName,
    required String senderImage,
    String? roomId,
  }) async {
    await sendMessage(
      channelId: channelId,
      content: "Shared a story: $storyTitle",
      type: 'story',
      senderName: senderName,
      senderImage: senderImage,
      roomId: roomId,
      metadata: {
        'storyId': storyId,
        'storyTitle': storyTitle,
        'storyCover': storyCover,
      },
    );
  }

  // Stream Messages (Live tail capped at 30 for billing protection)
  Stream<QuerySnapshot> streamMessages(String channelId,
      {String? roomId, int limit = 30}) {
    if (roomId != null) {
      return _firestore
          .collection('channels')
          .doc(channelId)
          .collection('rooms')
          .doc(roomId)
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .limit(limit)
          .snapshots();
    } else {
      return _firestore
          .collection('channels')
          .doc(channelId)
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .limit(limit)
          .snapshots();
    }
  }

  /// BILLING-SAFE: Cursor-paginated one-shot fetch for older club messages.
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> fetchOlderMessages(
    String channelId, {
    String? roomId,
    required DocumentSnapshot lastDoc,
    int limit = 25,
  }) async {
    final col = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages');
    final snap = await col
        .orderBy('timestamp', descending: true)
        .startAfterDocument(lastDoc)
        .limit(limit)
        .get();
    return snap.docs;
  }

  /// BILLING-SAFE & BUG-FIXED: One-shot capped pinned messages query (correct path for general & rooms!).
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> fetchPinnedMessages(
    String channelId, {
    String? roomId,
  }) async {
    final col = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages');
    final snap = await col.where('isPinned', isEqualTo: true).limit(20).get();
    return snap.docs;
  }

  /// Pin or clear the Book Club's "Currently Reading" featured story.
  Future<void> setFeaturedStory({
    required String channelId,
    String? storyId,
    String? storyTitle,
    String? storyCover,
  }) async {
    await _firestore.collection('channels').doc(channelId).update({
      'featuredStoryId': storyId,
      'featuredStoryTitle': storyTitle,
      'featuredStoryCover': storyCover,
    });
    _discoveryCache = null;
  }

  // Stream User's Joined Channels
  Stream<List<String>> streamUserChannelIds({int limit = 50}) {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('myChannels')
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toList());
  }

  // --- Room Membership Management ---

  // Join a Room (Smart Join: Leaves other rooms, Checks capacity)
  Future<void> joinRoom(String channelId, String roomId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final roomRef = _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId);

    await _firestore.runTransaction((transaction) async {
       final roomSnap = await transaction.get(roomRef);
       if (!roomSnap.exists) throw Exception("Room does not exist");
       
       final data = roomSnap.data() as Map<String, dynamic>;
       final int maxCapacity = data['maxCapacity'] ?? 0;
       final int currentCount = data['membersCount'] ?? 0;

       // Check if already in this room
       final memberRef = roomRef.collection('members').doc(userId);
       final memberSnap = await transaction.get(memberRef);
       if (memberSnap.exists) return; // Already joined

       // Capacity Check
       if (maxCapacity > 0 && currentCount >= maxCapacity) {
          throw Exception("Room is full");
       }

       // Incremenet count
       transaction.update(roomRef, {'membersCount': FieldValue.increment(1)});
       transaction.set(memberRef, {
         'userId': userId,
         'joinedAt': FieldValue.serverTimestamp(),
       });
    });

    // Leave other rooms in this channel (Best effort, separate from transaction to avoid contention/limit updates)
    // We query all rooms where this user is a member and remove them
    // Note: optimization - we might track 'currentRoom' in user's channel presence later.
    // For now, we unfortunately have to query or just trust the client calling leaveRoom beforehand?
    // Client-side 'leaveRoom' on old room is safer, but let's try to enforce it here if possible.
    // Iterating all rooms is expensive. 
    // BETTER APPROACH: Client sends 'previousRoomId' if known. 
    // OR we just allow multiple room membership in Firestore but UI enforces one view.
    // The user requirement implies "User appears in ONE room".
    // Let's rely on UI/Client to call leaveRoom for the old room if strictly switching.
    // However, to satisfy "Member list shows where they are", we technically need to remove them from others.
    // Let's assume the Client will handle 'leaveRoom' for the previous room before 'joinRoom' for the new one 
    // OR we implement a 'switchRoom(oldId, newId)' method.
  }
  
  Future<void> switchRoom(String channelId, String newRoomId, String? oldRoomId) async {
      // 1. Leave old room if exists
      if (oldRoomId != null && oldRoomId != newRoomId) {
          await leaveRoom(channelId, oldRoomId);
      }
      // 2. Join new room
      await joinRoom(channelId, newRoomId);
  }

  Future<void> leaveRoom(String channelId, String roomId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final roomRef = _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId);
    final memberRef = roomRef.collection('members').doc(userId);

    await _firestore.runTransaction((transaction) async {
      final snap = await transaction.get(memberRef);
      if (!snap.exists) return;

      final roomSnap = await transaction.get(roomRef);
      final currentCount =
          ((roomSnap.data()?['membersCount'] as num?)?.toInt() ?? 0);

      transaction.delete(memberRef);
      if (currentCount > 0) {
        transaction.update(roomRef, {'membersCount': currentCount - 1});
      }
    });
  }

  // Add Member to Room (Owner/Admin action)
  Future<void> addRoomMember(
      String channelId, String roomId, String userId) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('members')
        .doc(userId)
        .set({
      'userId': userId,
      'joinedAt': FieldValue.serverTimestamp(),
    });
  }

  // Remove Member from Room
  Future<void> removeRoomMember(
      String channelId, String roomId, String userId) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('members')
        .doc(userId)
        .delete();
  }

  // Check if user is member of room
  Future<bool> isRoomMember(String channelId, String roomId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return false;

    final doc = await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('members')
        .doc(userId)
        .get();
    return doc.exists;
  }

  // Stream Room Members
  Stream<QuerySnapshot> streamRoomMembers(String channelId, String roomId,
      {int limit = 50}) {
    return _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('members')
        .orderBy('joinedAt', descending: true)
        .limit(limit)
        .snapshots();
  }
  // --- Advanced Management ---

  // Update Channel Details (Name, Image, Description, Category)
  Future<void> updateChannelDetails({
    required String channelId,
    String? name,
    String? imageUrl,
    String? description,
    String? category,
  }) async {
    final Map<String, dynamic> data = {};
    if (name != null) {
      final n = name.trim();
      data['name'] = n.length > 80 ? n.substring(0, 80) : n;
    }
    if (imageUrl != null) data['imageUrl'] = imageUrl;
    if (description != null) {
      final d = description.trim();
      data['description'] = d.length > 500 ? d.substring(0, 500) : d;
    }
    if (category != null && category.trim().isNotEmpty) {
      data['category'] = category.trim();
    }

    if (data.isNotEmpty) {
      await _firestore.collection('channels').doc(channelId).update(data);
      _discoveryCache = null;
    }
  }

  // Update Room Password securely via Cloud Function (hashed server-side)
  Future<void> updateRoomPassword(
      String channelId, String roomId, String newPassword) async {
    await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('setRoomPassword')
        .call({
      'channelId': channelId,
      'roomId': roomId,
      'password': newPassword.trim(),
    });
  }

  /// Verify password server-side and join a locked Book Club room.
  /// Returns true on success, false if password is wrong. Throws on banned/network error.
  Future<bool> verifyAndJoinLockedRoom({
    required String channelId,
    required String roomId,
    required String password,
  }) async {
    final cleanChannelId = channelId.trim();
    final cleanRoomId = roomId.trim();
    final cleanPassword = password.trim();
    if (cleanChannelId.isEmpty || cleanRoomId.isEmpty || cleanPassword.isEmpty) {
      return false;
    }

    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('verifyAndJoinLockedRoom')
        .call({
      'channelId': cleanChannelId,
      'roomId': cleanRoomId,
      'password': cleanPassword,
    });
    final data = res.data;
    if (data is Map && data['success'] == true) {
      return true;
    }
    return false;
  }

  // --- Club Polls (Server-validated via Cloud Functions) ---

  Stream<QuerySnapshot<Map<String, dynamic>>> streamPolls(
    String channelId, {
    int limit = 5,
  }) {
    return _firestore
        .collection('channels')
        .doc(channelId)
        .collection('polls')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  Future<String?> createClubPoll({
    required String channelId,
    required String question,
    required List<String> options,
    int durationHours = 72,
    bool isBookOfMonth = false,
  }) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('createClubPoll')
        .call({
      'channelId': channelId,
      'question': question.trim(),
      'options': options.map((o) => {'label': o.trim()}).toList(),
      'durationHours': durationHours,
      'isBookOfMonth': isBookOfMonth,
    });
    final data = res.data;
    return data is Map ? data['pollId']?.toString() : null;
  }

  Future<Map<String, dynamic>> voteClubPoll({
    required String channelId,
    required String pollId,
    required int optionIndex,
    bool closePoll = false,
  }) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('voteClubPoll')
        .call({
      'channelId': channelId,
      'pollId': pollId,
      'optionIndex': optionIndex,
      'closePoll': closePoll,
    });
    final data = res.data;
    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  // --- Reading Sprints (Server-validated via Cloud Functions) ---

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamActiveSprint(
    String channelId,
  ) {
    return _firestore
        .collection('channels')
        .doc(channelId)
        .collection('sprints')
        .doc('active')
        .snapshots();
  }

  Future<Map<String, dynamic>> startReadingSprint({
    required String channelId,
    required int durationMinutes,
    String goalLabel = '',
  }) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('startReadingSprint')
        .call({
      'channelId': channelId,
      'durationMinutes': durationMinutes,
      'goalLabel': goalLabel.trim(),
    });
    final data = res.data;
    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  Future<Map<String, dynamic>> checkInReadingSprint({
    required String channelId,
    int pagesRead = 10,
  }) async {
    final now = DateTime.now().toUtc();
    final dateKey =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('checkInReadingSprint')
        .call({
      'channelId': channelId,
      'pagesRead': pagesRead.clamp(1, 500),
      'dateKey': dateKey,
    });
    final data = res.data;
    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  // --- Club Host Tipping (Server-validated sendTip callable) ---

  Future<Map<String, dynamic>> sendClubHostTip({
    required String hostId,
    required int amount,
    required String clubName,
    String? storyId,
  }) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('sendTip')
        .call({
      'authorId': hostId,
      'amount': amount,
      if (storyId != null && storyId.isNotEmpty) 'storyId': storyId,
      'storyTitle': clubName,
      'chapterTitle': 'Book Club Host Tip',
    });
    final data = res.data;
    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  // --- VIP & Minor Safety Checks ---

  static bool isMatureChannel(Map<String, dynamic> data) {
    if (data['isMature'] == true || data['isAdult'] == true) return true;
    final ageRating = (data['ageRating'] ?? '').toString().toLowerCase();
    if (ageRating == '18+' || ageRating == '+18' || ageRating == 'mature') {
      return true;
    }
    final cat = (data['category'] ?? '').toString().toLowerCase();
    return cat == 'mature' || cat == '18+' || cat == '+18';
  }

  static bool isVipChannel(Map<String, dynamic> data) {
    if (data['isVip'] == true ||
        data['vipOnly'] == true ||
        data['requiresSubscription'] == true) {
      return true;
    }
    final cost = (data['minCoinCost'] as num?)?.toInt() ?? 0;
    return cost > 0;
  }

  static bool isActivePremiumData(Map<String, dynamic>? userData) {
    if (userData == null || userData['isPremium'] != true) return false;
    final exp = userData['premiumExpiryDate'];
    if (exp == null) return true;
    if (exp is Timestamp) return exp.toDate().isAfter(DateTime.now());
    if (exp is String) {
      final parsed = DateTime.tryParse(exp);
      return parsed != null && parsed.isAfter(DateTime.now());
    }
    return false;
  }

  static bool isMinorFromUserDocs(
    Map<String, dynamic>? u,
    Map<String, dynamic>? p,
  ) {
    if (p?['isMinor'] == true || u?['isMinor'] == true) return true;
    if (p?['ageDeclarationLevel'] == '13_plus' ||
        u?['ageDeclarationLevel'] == '13_plus') {
      return true;
    }
    if ((p?['ageDeclarationMinimum'] as num?)?.toInt() == 13 ||
        (u?['ageDeclarationMinimum'] as num?)?.toInt() == 13) {
      return true;
    }
    if (u?['ageGroup'] == 'minor' || p?['ageGroup'] == 'minor') return true;
    final rawAge = p?['age'] ?? u?['age'];
    if (rawAge is num && rawAge >= 13 && rawAge < 18) return true;
    final birth = p?['birthDate'] ??
        p?['birthday'] ??
        u?['birthDate'] ??
        u?['birthday'];
    DateTime? dob;
    if (birth is Timestamp) dob = birth.toDate();
    if (birth is String) {
      final s = birth.trim();
      dob = DateTime.tryParse(s);
      if (dob == null) {
        final parts = s.replaceAll('.', '/').replaceAll('-', '/').split('/');
        if (parts.length == 3) {
          final a = int.tryParse(parts[0]);
          final b = int.tryParse(parts[1]);
          final c = int.tryParse(parts[2]);
          if (a != null && b != null && c != null) {
            if (a > 1900) {
              dob = DateTime(a, b, c);
            } else if (c > 1900) {
              dob = DateTime(c, b, a);
            }
          }
        }
      }
    }
    if (dob != null) {
      final now = DateTime.now();
      int age = now.year - dob.year;
      if (now.month < dob.month ||
          (now.month == dob.month && now.day < dob.day)) {
        age--;
      }
      if (age < 18) return true;
    }
    return false;
  }

  Future<bool> hasActiveSubscriptionToHost(String hostId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null || hostId.isEmpty) return false;
    if (uid == hostId) return true;
    try {
      final subDoc = await _firestore
          .collection('users')
          .doc(uid)
          .collection('activeSubscriptions')
          .doc(hostId)
          .get();
      if (!subDoc.exists) return false;
      final exp = subDoc.data()?['expiryDate'];
      if (exp is Timestamp) return exp.toDate().isAfter(DateTime.now());
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> checkVipEligibility({
    required Map<String, dynamic> channelData,
    required Map<String, dynamic> userData,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return false;
    final ownerId = (channelData['ownerId'] ?? '').toString();
    if (uid == ownerId) return true;
    if (!isVipChannel(channelData)) return true;
    if (userData['isAdmin'] == true || userData['role'] == 'admin') return true;
    if (isActivePremiumData(userData)) return true;
    if (await hasActiveSubscriptionToHost(ownerId)) return true;
    final minCost = (channelData['minCoinCost'] as num?)?.toInt() ?? 0;
    if (minCost > 0) {
      final totalCoins = ((userData['codexCoins'] as num?)?.toInt() ?? 0) +
          ((userData['bonusCoins'] as num?)?.toInt() ?? 0);
      if (totalCoins >= minCost) return true;
    }
    return false;
  }

  /// Atomic toggle reaction (removes if user already reacted with same emoji, adds otherwise).
  Future<void> toggleReaction({
    required String channelId,
    required String messageId,
    required String emoji,
    String? roomId,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final docRef = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
            .doc(messageId)
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages')
            .doc(messageId);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final data = snapshot.data() ?? {};
      final reactions = Map<String, dynamic>.from(data['reactions'] ?? {});
      final reactionsMap =
          Map<String, dynamic>.from(data['reactionsMap'] ?? {});
      final userList = List<String>.from(reactions[emoji] ?? []);
      final alreadyReacted =
          reactionsMap[userId]?.toString() == emoji || userList.contains(userId);

      if (alreadyReacted) {
        userList.remove(userId);
        if (userList.isEmpty) {
          reactions.remove(emoji);
        } else {
          reactions[emoji] = userList;
        }
        transaction.update(docRef, {
          'reactions': reactions,
          'reactionsMap.$userId': FieldValue.delete(),
        });
      } else {
        // Note: Firestore rules enforce <= 1 modified key per update on `reactions`.
        if (!userList.contains(userId)) userList.add(userId);
        reactions[emoji] = userList;
        transaction.update(docRef, {
          'reactions': reactions,
          'reactionsMap.$userId': emoji,
        });
      }
    });
  }

  /// Delete a club message (allowed for sender, owner, or club admin/staff).
  Future<void> deleteMessage({
    required String channelId,
    required String messageId,
    String? roomId,
  }) async {
    final docRef = (roomId != null && roomId.isNotEmpty)
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
            .doc(messageId)
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages')
            .doc(messageId);
    await docRef.delete();
  }

  // Update Member Role
  Future<void> updateMemberRole(
      String channelId, String userId, String role) async {
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId)
        .update({'role': role});
  }

  // --- Social Features ---

  // Reactions
  Future<void> addReaction({
    required String channelId,
    required String messageId,
    required String emoji,
    String? roomId,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final docRef = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
            .doc(messageId)
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages')
            .doc(messageId);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      Map<String, dynamic> reactions =
          Map<String, dynamic>.from(snapshot.data()?['reactions'] ?? {});
      List<String> userList = List<String>.from(reactions[emoji] ?? []);

      if (!userList.contains(userId)) {
        userList.add(userId);
        reactions[emoji] = userList;
        transaction.update(docRef, {
          'reactions': reactions,
          'reactionsMap.$userId': emoji,
        });
      }
    });
  }

  Future<void> removeReaction({
    required String channelId,
    required String messageId,
    required String emoji,
    String? roomId,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final docRef = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
            .doc(messageId)
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages')
            .doc(messageId);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      Map<String, dynamic> reactions =
          Map<String, dynamic>.from(snapshot.data()?['reactions'] ?? {});
      List<String> userList = List<String>.from(reactions[emoji] ?? []);

      if (userList.contains(userId)) {
        userList.remove(userId);
        if (userList.isEmpty) {
          reactions.remove(emoji);
        } else {
          reactions[emoji] = userList;
        }
        transaction.update(docRef, {
          'reactions': reactions,
          'reactionsMap.$userId': FieldValue.delete(),
        });
      }
    });
  }

  // Pinning
  Future<void> togglePinMessage({
    required String channelId,
    required String messageId,
    required bool isPinned,
    String? roomId,
  }) async {
    final docRef = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
            .doc(messageId)
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages')
            .doc(messageId);

    await docRef.update({'isPinned': isPinned});
  }

  // Search
  Future<List<DocumentSnapshot>> searchMessages(String channelId, String query,
      {String? roomId}) async {
    final collection = roomId != null
        ? _firestore
            .collection('channels')
            .doc(channelId)
            .collection('rooms')
            .doc(roomId)
            .collection('messages')
        : _firestore
            .collection('channels')
            .doc(channelId)
            .collection('messages');

    // Simple search (case sensitive search starts with query)
    final snapshot = await collection
        .where('content', isGreaterThanOrEqualTo: query)
        .where('content', isLessThanOrEqualTo: '$query\uf8ff')
        .limit(20)
        .get();

    return snapshot.docs;
  }

  Future<bool> isMuted(String channelId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return false;

    final doc = await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('members')
        .doc(userId)
        .get();

    if (!doc.exists) return false;
    final data = doc.data()!;
    if (data['mutedUntil'] == null) return false;

    final Timestamp muteUntilToken = data['mutedUntil'];
    final muteUntil = muteUntilToken.toDate();

    return DateTime.now().isBefore(muteUntil);
  }

  // Profanity Filter (Basic)
  String filterProfanity(String text) {
    final badWords = [
      'küfür1',
      'küfür2',
      'badword1',
      'badword2'
    ]; // Example words, in a real app use a library or larger list
    String filtered = text;
    for (var word in badWords) {
      final regex = RegExp(RegExp.escape(word), caseSensitive: false);
      filtered = filtered.replaceAll(regex, '*' * word.length);
    }
    return filtered;
  }

  // Automation / Bot
  Future<void> broadcastAnnouncement({
    required String channelId,
    required String title,
    required String body,
    String type = 'announcement',
    String? imageUrl,
  }) async {
    // Send as System / Bot
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('messages')
        .add({
      'senderId': 'system_bot',
      'senderName': 'Codex Bot',
      'senderImage': '',
      'content': "$title\n$body",
      'type': type,
      'timestamp': FieldValue.serverTimestamp(),
      'metadata': {
        'imageUrl': imageUrl,
      },
      'reactions': {},
      'isPinned': false,
    });
  }

  // Slow Mode & Settings
  Future<void> updateChannelSettings(
      String channelId, Map<String, dynamic> settings) async {
    await _firestore.collection('channels').doc(channelId).update({
      'settings': settings,
    });
  }
}
