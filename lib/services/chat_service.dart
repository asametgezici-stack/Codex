import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import '../services/age_eligibility_service.dart';
import '../services/notification_service.dart';
import 'package:codex_app/models/chat_message.dart';
import '../services/message_cache_service.dart';

class ChatRestrictedException implements Exception {
  final String code;
  const ChatRestrictedException(this.code);
  @override
  String toString() => 'ChatRestrictedException($code)';
}

class ChatService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const Duration _accessCacheTtl = Duration(seconds: 60);
  static const Duration _peerProfileCacheTtl = Duration(minutes: 5);

  static final Map<String, ({String? reason, bool involvesMinor, DateTime cachedAt})>
      _accessCache = {};
  static final Map<String, ({Map<String, dynamic> data, DateTime cachedAt})>
      _peerProfileCache = {};
  static final Map<String, Future<Map<String, dynamic>?>> _inflightProfileLoads = {};

  /// Clears cached DM access checks between two users (e.g. after block/unblock).
  static void invalidateAccessCache(String uidA, String uidB) {
    _accessCache.remove('$uidA::$uidB');
    _accessCache.remove('$uidB::$uidA');
  }

  /// Synchronous peek into the shared peer profile cache (0 Firestore reads).
  static Map<String, dynamic>? peekCachedUserProfile(String uid) {
    if (uid.isEmpty) return null;
    final entry = _peerProfileCache[uid];
    if (entry == null) return null;
    if (DateTime.now().difference(entry.cachedAt) > _peerProfileCacheTtl) {
      return null;
    }
    return entry.data;
  }

  /// Lightweight deduplicated one-shot `.get()` fallback for legacy chats
  /// missing denormalized `participantInfo`. Never opens a live `.snapshots()`.
  static Future<Map<String, dynamic>?> getCachedUserProfile(
    String uid, {
    bool forceRefresh = false,
  }) async {
    if (uid.isEmpty) return null;
    if (!forceRefresh) {
      final cached = peekCachedUserProfile(uid);
      if (cached != null) return cached;
      final inflight = _inflightProfileLoads[uid];
      if (inflight != null) return inflight;
    }

    final future = () async {
      try {
        final snap = await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .get();
        final data = snap.data();
        if (data != null) {
          final normalized = Map<String, dynamic>.from(data);
          _peerProfileCache[uid] = (
            data: normalized,
            cachedAt: DateTime.now(),
          );
          if (_peerProfileCache.length > 250) {
            final oldestKey = _peerProfileCache.keys.first;
            _peerProfileCache.remove(oldestKey);
          }
          return normalized;
        }
      } catch (_) {}
      return null;
    }();

    _inflightProfileLoads[uid] = future;
    try {
      return await future;
    } finally {
      _inflightProfileLoads.remove(uid);
    }
  }

  /// Detects off-platform messenger invites & phone numbers (anti-grooming guard for minors).
  static final RegExp _minorUnsafeContactPattern = RegExp(
    r'(?:https?:\/\/)?(?:wa\.me|chat\.whatsapp\.com|t\.me|telegram\.me|discord\.gg|discord\.com\/invite|snapchat\.com\/add)|(?:\+?\d[\d\s\-().]{8,}\d)',
    caseSensitive: false,
  );

  /// Evaluates child-safety (13–17 ↔ 18+ wall), mutual block list, and target `dmPolicy`.
  /// Uses a short-TTL in-memory cache so rapid messaging avoids 4–5 `.get()` calls per send.
  /// Returns `null` when allowed, or a reason code (`blocked`, `minor_restricted`,
  /// `dm_policy_none`, `dm_policy_following`).
  Future<({String? reason, bool involvesMinor})> checkDirectMessageAccess(
    String senderId,
    String targetId, {
    bool forceRefresh = false,
  }) async {
    if (senderId.isEmpty || targetId.isEmpty || senderId == targetId) {
      return (reason: 'invalid', involvesMinor: false);
    }
    final cacheKey = '$senderId::$targetId';
    if (!forceRefresh) {
      final cached = _accessCache[cacheKey];
      if (cached != null &&
          DateTime.now().difference(cached.cachedAt) < _accessCacheTtl) {
        return (reason: cached.reason, involvesMinor: cached.involvesMinor);
      }
    }
    try {
      final snaps = await Future.wait([
        _db.collection('users').doc(senderId).get(),
        _db.collection('users').doc(targetId).get(),
        _db
            .collection('users')
            .doc(senderId)
            .collection('blocked_users')
            .doc(targetId)
            .get(),
        _db
            .collection('users')
            .doc(targetId)
            .collection('blocked_users')
            .doc(senderId)
            .get(),
      ]);

      final senderData = snaps[0].data();
      final targetData = snaps[1].data();
      final now = DateTime.now();
      if (senderData != null) {
        _peerProfileCache[senderId] = (
          data: Map<String, dynamic>.from(senderData),
          cachedAt: now,
        );
      }
      if (targetData != null) {
        _peerProfileCache[targetId] = (
          data: Map<String, dynamic>.from(targetData),
          cachedAt: now,
        );
      }
      final senderBlockedTarget = snaps[2].exists;
      final targetBlockedSender = snaps[3].exists;

      final bool senderIsMinor =
          AgeEligibilityService.isMinorProfileData(senderData);
      final bool targetIsMinor =
          AgeEligibilityService.isMinorProfileData(targetData);
      final bool involvesMinor = senderIsMinor || targetIsMinor;

      String? reason;
      if (senderBlockedTarget || targetBlockedSender) {
        reason = 'blocked';
      } else if (senderIsMinor != targetIsMinor) {
        reason = 'minor_restricted';
      } else {
        final dmPolicy =
            (targetData?['dmPolicy'] ?? 'everyone').toString().trim().toLowerCase();
        if (dmPolicy == 'none') {
          reason = 'dm_policy_none';
        } else if (dmPolicy == 'following') {
          final targetFollowsSender = await _db
              .collection('users')
              .doc(targetId)
              .collection('following')
              .doc(senderId)
              .get();
          if (!targetFollowsSender.exists) {
            reason = 'dm_policy_following';
          }
        }
      }

      _accessCache[cacheKey] = (
        reason: reason,
        involvesMinor: involvesMinor || reason == 'minor_restricted',
        cachedAt: now,
      );
      if (_accessCache.length > 200) {
        _accessCache.remove(_accessCache.keys.first);
      }
      return (
        reason: reason,
        involvesMinor: involvesMinor || reason == 'minor_restricted',
      );
    } catch (_) {
      // Let Firestore security rules make the authoritative decision on error.
      return (reason: null, involvesMinor: false);
    }
  }

  String getChatId(String user1, String user2) {
    final ids = [user1, user2]..sort();
    return ids.join('_');
  }

  /// Ensures chat document exists before performing any operations.
  /// Also populates denormalized `participantInfo` & `participantsMeta` and initial `requestStatus`
  /// so the inbox renders with a SINGLE Firestore listener (zero N+1 queries).
  Future<void> ensureChatExists(
    String chatId,
    String currentUserId,
    String otherUserId, {
    String? currentUserName,
    String? currentUserImg,
    bool? currentUserVerified,
    String? otherUserName,
    String? otherUserImg,
    bool? otherUserVerified,
  }) async {
    final access = await checkDirectMessageAccess(currentUserId, otherUserId);
    if (access.reason != null) {
      throw ChatRestrictedException(access.reason!);
    }
    final chatRef = _db.collection('chats').doc(chatId);
    final chatDoc = await chatRef.get();
    if (!chatDoc.exists) {
      bool mutual = false;
      try {
        mutual = await isMutualFollow(currentUserId, otherUserId);
      } catch (_) {}

      final cachedMe = peekCachedUserProfile(currentUserId);
      final cachedOther = peekCachedUserProfile(otherUserId);

      final myName = (currentUserName ??
              cachedMe?['name']?.toString() ??
              FirebaseAuth.instance.currentUser?.displayName ??
              '')
          .trim();
      final myPic = (currentUserImg ??
              cachedMe?['profilePic']?.toString() ??
              FirebaseAuth.instance.currentUser?.photoURL ??
              '')
          .trim();
      final myVerified = currentUserVerified ?? (cachedMe?['isVerified'] == true);

      final peerName =
          (otherUserName ?? cachedOther?['name']?.toString() ?? '').trim();
      final peerPic =
          (otherUserImg ?? cachedOther?['profilePic']?.toString() ?? '').trim();
      final peerVerified =
          otherUserVerified ?? (cachedOther?['isVerified'] == true);

      final meta = <String, Map<String, String>>{
        currentUserId: {'name': myName, 'pic': myPic},
        otherUserId: {'name': peerName, 'pic': peerPic},
      };
      final participantInfo = <String, Map<String, dynamic>>{
        currentUserId: {
          'name': myName,
          'profilePic': myPic,
          'isVerified': myVerified,
        },
        otherUserId: {
          'name': peerName,
          'profilePic': peerPic,
          'isVerified': peerVerified,
        },
      };

      await chatRef.set({
        'participants': [currentUserId, otherUserId],
        'participantsMeta': meta,
        'participantInfo': participantInfo,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessage': '',
        'lastMessageType': 'text',
        'lastMessageTimestamp': FieldValue.serverTimestamp(),
        'typingUsers': <String>[],
        'unreadCounts': {currentUserId: 0, otherUserId: 0},
        'requestStatus': mutual ? 'accepted' : 'pending',
        'initiatedBy': currentUserId,
        'pinnedBy': <String>[],
        'mutedBy': <String>[],
        'archivedBy': <String>[],
      });
    }
  }

  Stream<QuerySnapshot> streamChats(
    String currentUserId, {
    bool isMatch = false,
    int limit = 50,
  }) {
    var query = _db
        .collection('chats')
        .where('participants', arrayContains: currentUserId);

    if (isMatch) {
      query = query.where('isMatch', isEqualTo: true);
    }

    return query
        .orderBy('lastMessageTimestamp', descending: true)
        .limit(limit)
        .snapshots();
  }

  /// Streams ONLY the newest [limit] messages to keep Firestore read costs flat.
  Stream<QuerySnapshot> streamMessages(String chatId, {int limit = 30}) {
    return _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots();
  }

  /// One-time cursor-based pagination for loading older message history without
  /// widening the active real-time listener.
  Future<QuerySnapshot> fetchOlderMessages(
    String chatId, {
    required DocumentSnapshot startAfterDoc,
    int limit = 30,
  }) {
    return _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .startAfterDocument(startAfterDoc)
        .limit(limit)
        .get();
  }

  /// Generates a new deterministic message document ID for optimistic UI.
  String generateMessageId(String chatId) {
    return _db.collection('chats').doc(chatId).collection('messages').doc().id;
  }

  /// Uploads a recorded voice note to Firebase Storage under `chat_audio/{chatId}/{senderId}_{ts}.m4a`.
  Future<String> uploadVoiceNote({
    required String chatId,
    required String senderId,
    required String filePath,
  }) async {
    final file = File(filePath);
    final fileName = '${senderId}_${DateTime.now().millisecondsSinceEpoch}.m4a';
    final ref =
        FirebaseStorage.instance.ref().child('chat_audio/$chatId/$fileName');
    await ref.putFile(
      file,
      SettableMetadata(contentType: 'audio/mp4'),
    );
    return ref.getDownloadURL();
  }

  String _previewForType(String type, String content, String? caption,
      String? storyTitle, String? quoteText) {
    switch (type) {
      case 'image':
        return (caption != null && caption.trim().isNotEmpty)
            ? '📷 ${caption.trim()}'
            : '📷';
      case 'audio':
        return '🎤';
      case 'video':
        return '🎬';
      case 'story':
        return (storyTitle?.trim().isNotEmpty == true)
            ? '📖 ${storyTitle!.trim()}'
            : (content.trim().isNotEmpty ? '📖 ${content.trim()}' : '📖');
      case 'teaser':
        return '✨';
      case 'quote':
        return (quoteText?.trim().isNotEmpty == true)
            ? '❝ ${quoteText!.trim()}'
            : (content.trim().isNotEmpty ? '❝ ${content.trim()}' : '❝');
      default:
        return content;
    }
  }

  Future<String> sendMessage({
    required String chatId,
    required String senderId,
    required String receiverId,
    required String content,
    required String type,
    Map<String, dynamic>? replyTo,
    String? senderName,
    String? senderImg,
    bool? senderVerified,
    String? receiverName,
    String? receiverImg,
    bool? receiverVerified,
    String? caption,
    String? audioUrl,
    int? audioDurationMs,
    List<double>? waveform,
    String? storyId,
    String? storyTitle,
    String? storyCover,
    String? storyAuthor,
    String? teaserId,
    String? quoteText,
    String? customMessageId,
    bool autoAcceptRequest = false,
  }) async {
    final access = await checkDirectMessageAccess(senderId, receiverId);
    if (access.reason != null) {
      throw ChatRestrictedException(access.reason!);
    }
    if (access.involvesMinor &&
        (type == 'text' || (caption != null && caption.isNotEmpty)) &&
        (_minorUnsafeContactPattern.hasMatch(content) ||
            (caption != null &&
                _minorUnsafeContactPattern.hasMatch(caption)))) {
      throw const ChatRestrictedException('minor_unsafe_contact');
    }

    final timestamp = FieldValue.serverTimestamp();
    final msgRef = (customMessageId != null && customMessageId.isNotEmpty)
        ? _db
            .collection('chats')
            .doc(chatId)
            .collection('messages')
            .doc(customMessageId)
        : _db.collection('chats').doc(chatId).collection('messages').doc();

    final messageData = <String, dynamic>{
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'timestamp': timestamp,
      'type': type,
      'isRead': false,
      'isDeleted': false,
      'isEdited': false,
      'reactions': <String>[],
      'reactionsMap': <String, String>{},
      if (replyTo != null) 'replyTo': replyTo,
      if (caption != null && caption.trim().isNotEmpty)
        'caption': caption.trim(),
      if (audioUrl != null && audioUrl.isNotEmpty) 'audioUrl': audioUrl,
      if (audioDurationMs != null) 'audioDurationMs': audioDurationMs,
      if (waveform != null && waveform.isNotEmpty)
        'waveform': waveform.take(64).toList(),
      if (storyId != null && storyId.isNotEmpty) 'storyId': storyId,
      if (storyTitle != null && storyTitle.isNotEmpty) 'storyTitle': storyTitle,
      if (storyCover != null && storyCover.isNotEmpty) 'storyCover': storyCover,
      if (storyAuthor != null && storyAuthor.isNotEmpty)
        'storyAuthor': storyAuthor,
      if (teaserId != null && teaserId.isNotEmpty) 'teaserId': teaserId,
      if (quoteText != null && quoteText.isNotEmpty) 'quoteText': quoteText,
    };

    final cachedSender = peekCachedUserProfile(senderId);
    final cachedReceiver = peekCachedUserProfile(receiverId);

    final resolvedSenderName = (senderName != null && senderName.trim().isNotEmpty)
        ? senderName.trim()
        : (cachedSender?['name']?.toString().trim().isNotEmpty == true
            ? cachedSender!['name'].toString().trim()
            : (FirebaseAuth.instance.currentUser?.displayName?.trim().isNotEmpty ==
                    true
                ? FirebaseAuth.instance.currentUser!.displayName!.trim()
                : ''));
    final resolvedSenderImg = (senderImg ??
            cachedSender?['profilePic']?.toString() ??
            FirebaseAuth.instance.currentUser?.photoURL ??
            '')
        .trim();
    final resolvedSenderVerified =
        senderVerified ?? (cachedSender?['isVerified'] == true);

    final resolvedReceiverName =
        (receiverName ?? cachedReceiver?['name']?.toString() ?? '').trim();
    final resolvedReceiverImg =
        (receiverImg ?? cachedReceiver?['profilePic']?.toString() ?? '').trim();
    final resolvedReceiverVerified =
        receiverVerified ?? (cachedReceiver?['isVerified'] == true);

    final preview =
        _previewForType(type, content, caption, storyTitle, quoteText);

    final chatUpdate = <String, dynamic>{
      'lastMessage': preview,
      'lastMessageType': type,
      'lastMessageTimestamp': timestamp,
      'lastSenderId': senderId,
      'participants': [senderId, receiverId],
      'unreadCounts': {
        receiverId: FieldValue.increment(1),
        senderId: 0,
      },
      'participantsMeta': {
        senderId: {
          'name': resolvedSenderName,
          'pic': resolvedSenderImg,
        },
        if (resolvedReceiverName.isNotEmpty)
          receiverId: {
            'name': resolvedReceiverName,
            'pic': resolvedReceiverImg,
          },
      },
      'participantInfo': {
        senderId: {
          'name': resolvedSenderName,
          'profilePic': resolvedSenderImg,
          'isVerified': resolvedSenderVerified,
        },
        if (resolvedReceiverName.isNotEmpty)
          receiverId: {
            'name': resolvedReceiverName,
            'profilePic': resolvedReceiverImg,
            'isVerified': resolvedReceiverVerified,
          },
      },
      // Un-archive for both participants on new message activity
      'archivedBy': FieldValue.arrayRemove([senderId, receiverId]),
      if (autoAcceptRequest) 'requestStatus': 'accepted',
      if (autoAcceptRequest) 'status': 'accepted',
      if (autoAcceptRequest) 'rejectedBy': FieldValue.arrayRemove([senderId]),
    };

    final batch = _db.batch();
    batch.set(msgRef, messageData);
    batch.set(
      _db.collection('chats').doc(chatId),
      chatUpdate,
      SetOptions(merge: true),
    );
    await batch.commit();

    // Update Local Hive Cache immediately
    final localMsg = ChatMessage(
      id: msgRef.id,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      timestamp: DateTime.now(),
      type: type,
      isRead: false,
      replyTo: replyTo,
      caption: caption,
      audioUrl: audioUrl,
      audioDurationMs: audioDurationMs,
      waveform: waveform ?? const [],
      storyId: storyId,
      storyTitle: storyTitle,
      storyCover: storyCover,
      storyAuthor: storyAuthor,
      teaserId: teaserId,
      quoteText: quoteText,
      localStatus: 'sent',
    );
    MessageCacheService.instance.saveMessages(chatId, [localMsg]);

    // Increment global unread badge safely (rules allow +1)
    try {
      await _db.collection('users').doc(receiverId).update({
        'unreadMessagesCount': FieldValue.increment(1),
      });
    } catch (e) {
      debugPrint('Unread counter update skipped: $e');
    }

    await NotificationService.sendInAppNotification(
      targetUserId: receiverId,
      title: resolvedSenderName.isNotEmpty ? resolvedSenderName : 'Codex',
      body: preview,
      type: 'chat',
      senderName: resolvedSenderName,
      senderImg: resolvedSenderImg.isNotEmpty ? resolvedSenderImg : null,
      relatedId: chatId,
      notificationId: 'chat_msg_${msgRef.id}',
      data: {'chatId': chatId},
    );

    return msgRef.id;
  }

  Future<void> resetUnreadMessagesCount(String userId) async {
    try {
      await _db.collection('users').doc(userId).update({
        'unreadMessagesCount': 0,
      });
    } catch (_) {}
  }

  Future<void> markMessagesAsRead(String chatId, String currentUserId) async {
    try {
      // Always zero this chat's per-user unread counter and record lastReadAt
      final chatRef = _db.collection('chats').doc(chatId);
      final snapshot = await chatRef
          .collection('messages')
          .where('receiverId', isEqualTo: currentUserId)
          .where('isRead', isEqualTo: false)
          .limit(50)
          .get();

      final batch = _db.batch();
      batch.set(
        chatRef,
        {
          'unreadCounts': {currentUserId: 0},
          'lastReadAt': {currentUserId: FieldValue.serverTimestamp()},
        },
        SetOptions(merge: true),
      );

      for (final doc in snapshot.docs) {
        batch.update(doc.reference, {'isRead': true});
      }

      await batch.commit();
    } catch (e) {
      debugPrint('markMessagesAsRead error: $e');
    }
  }

  /// Zero-read typing update: writes directly without an extra `.get()` read.
  /// Callers MUST throttle state transitions (false -> true once, idle -> false once).
  Future<void> setTypingStatus(
    String chatId,
    String userId,
    bool isTyping,
  ) async {
    if (chatId.isEmpty || userId.isEmpty) return;
    try {
      await _db.collection('chats').doc(chatId).update({
        'typingUsers': isTyping
            ? FieldValue.arrayUnion([userId])
            : FieldValue.arrayRemove([userId]),
      });
    } catch (_) {
      // Silently ignore if chat doc does not exist yet
    }
  }

  Future<void> acceptMessageRequest(String chatId, {String? userId}) async {
    final uid = (userId != null && userId.isNotEmpty)
        ? userId
        : (FirebaseAuth.instance.currentUser?.uid ?? '');
    await _db.collection('chats').doc(chatId).update({
      'requestStatus': 'accepted',
      'status': 'accepted',
      if (uid.isNotEmpty) 'rejectedBy': FieldValue.arrayRemove([uid]),
    });
  }

  /// Rejects a pending message request cleanly (`status: 'rejected'` + hide watermark)
  /// instead of merely archiving it, while keeping `requestStatus` schema-compliant.
  Future<void> rejectMessageRequest(String chatId, {String? userId}) async {
    final uid = (userId != null && userId.isNotEmpty)
        ? userId
        : (FirebaseAuth.instance.currentUser?.uid ?? '');
    if (chatId.isEmpty || uid.isEmpty) return;
    await _db.collection('chats').doc(chatId).update({
      'status': 'rejected',
      'rejectedBy': FieldValue.arrayUnion([uid]),
      'deletedAtMap.$uid': FieldValue.serverTimestamp(),
      'unreadCounts.$uid': 0,
      'archivedBy': FieldValue.arrayRemove([uid]),
      'pinnedBy': FieldValue.arrayRemove([uid]),
    });
    await MessageCacheService.instance.clearCache(chatId);
  }

  /// Soft-deletes the chat for the current user only (`deletedAtMap.${uid}` watermark)
  /// and zeroes their unread count. If a newer message arrives later, the thread resurfaces
  /// with only messages newer than `deletedAtMap.${uid}`.
  Future<void> deleteChatForMe(String chatId, {String? userId}) async {
    final uid = (userId != null && userId.isNotEmpty)
        ? userId
        : (FirebaseAuth.instance.currentUser?.uid ?? '');
    if (chatId.isEmpty || uid.isEmpty) return;
    await _db.collection('chats').doc(chatId).update({
      'deletedAtMap.$uid': FieldValue.serverTimestamp(),
      'unreadCounts.$uid': 0,
      'archivedBy': FieldValue.arrayRemove([uid]),
      'pinnedBy': FieldValue.arrayRemove([uid]),
    });
    await MessageCacheService.instance.clearCache(chatId);
  }

  Future<void> togglePinChat(String chatId, String userId, bool pin) async {
    await _db.collection('chats').doc(chatId).update({
      'pinnedBy': pin
          ? FieldValue.arrayUnion([userId])
          : FieldValue.arrayRemove([userId]),
    });
  }

  Future<void> toggleMuteChat(String chatId, String userId, bool mute) async {
    await _db.collection('chats').doc(chatId).update({
      'mutedBy': mute
          ? FieldValue.arrayUnion([userId])
          : FieldValue.arrayRemove([userId]),
    });
  }

  Future<void> toggleArchiveChat(
      String chatId, String userId, bool archive) async {
    await _db.collection('chats').doc(chatId).update({
      'archivedBy': archive
          ? FieldValue.arrayUnion([userId])
          : FieldValue.arrayRemove([userId]),
    });
  }

  /// "Delete for everyone" (sender only).
  Future<void> deleteMessage(
    String chatId,
    String messageId,
    String deletedText,
  ) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({
      'isDeleted': true,
      'content': deletedText,
      'type': 'text',
      'caption': null,
      'audioUrl': null,
    });
  }

  /// "Delete for me" (either participant hides the message locally & persistently).
  Future<void> deleteMessageForMe(
    String chatId,
    String messageId,
    String userId,
  ) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({
      'deletedFor': FieldValue.arrayUnion([userId]),
    });
  }

  Future<void> updateMessage(
    String chatId,
    String messageId,
    String newContent,
  ) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({
      'content': newContent,
      'isEdited': true,
      'editedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Multi-emoji reaction update (`emoji == null` removes caller's reaction).
  /// Safe for BOTH sender and recipient under updated Firestore rules.
  Future<void> setMessageReaction(
    String chatId,
    String messageId,
    String userId,
    String? emoji,
  ) async {
    final docRef = _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId);

    if (emoji == null || emoji.isEmpty) {
      await docRef.update({
        'reactionsMap.$userId': FieldValue.delete(),
        'reactions': FieldValue.arrayRemove([userId]),
      });
    } else {
      await docRef.update({
        'reactionsMap.$userId': emoji,
        'reactions': emoji == '❤️'
            ? FieldValue.arrayUnion([userId])
            : FieldValue.arrayRemove([userId]),
      });
    }
  }

  /// Backward-compatible quick double-tap heart toggle.
  Future<void> toggleReaction(
    String chatId,
    String messageId,
    String userId,
    dynamic currentReactions,
  ) async {
    bool hasHeart = false;
    if (currentReactions is Map) {
      hasHeart = currentReactions[userId] == '❤️';
    } else if (currentReactions is List) {
      hasHeart = currentReactions.contains(userId);
    }
    await setMessageReaction(chatId, messageId, userId, hasHeart ? null : '❤️');
  }

  Stream<int> getUnreadCount(String chatId, String currentUserId) {
    return _db.collection('chats').doc(chatId).snapshots().map((snap) {
      final data = snap.data();
      if (data == null) return 0;
      final counts = data['unreadCounts'];
      if (counts is Map && counts[currentUserId] is num) {
        return (counts[currentUserId] as num).toInt().clamp(0, 9999);
      }
      return 0;
    });
  }

  Future<bool> isMutualFollow(String currentUserId, String otherUserId) async {
    final snaps = await Future.wait([
      _db
          .collection('users')
          .doc(currentUserId)
          .collection('following')
          .doc(otherUserId)
          .get(),
      _db
          .collection('users')
          .doc(currentUserId)
          .collection('followers')
          .doc(otherUserId)
          .get(),
    ]);
    return snaps[0].exists && snaps[1].exists;
  }

  Future<bool> isRequest(String currentUserId, String otherUserId) async {
    final snaps = await Future.wait([
      _db
          .collection('users')
          .doc(currentUserId)
          .collection('following')
          .doc(otherUserId)
          .get(),
      _db
          .collection('users')
          .doc(currentUserId)
          .collection('followers')
          .doc(otherUserId)
          .get(),
    ]);
    return !snaps[0].exists && snaps[1].exists;
  }
}
