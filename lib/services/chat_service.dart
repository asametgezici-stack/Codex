import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../services/notification_service.dart';
import 'package:codex_app/models/chat_message.dart';
import '../services/message_cache_service.dart';

class ChatService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String getChatId(String user1, String user2) {
    List<String> ids = [user1, user2];
    ids.sort();
    return ids.join("_");
  }

  /// Ensures chat document exists before performing any operations
  Future<void> ensureChatExists(
      String chatId, String currentUserId, String otherUserId) async {
    final chatRef = _db.collection('chats').doc(chatId);
    final chatDoc = await chatRef.get();
    if (!chatDoc.exists) {
      await chatRef.set({
        'participants': [currentUserId, otherUserId],
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessage': '',
        'lastMessageTimestamp': FieldValue.serverTimestamp(),
        'typingUsers': [],
      });
    }
  }

  Stream<QuerySnapshot> streamChats(String currentUserId,
      {bool isMatch = false, int limit = 40}) {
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

  Stream<QuerySnapshot> streamMessages(String chatId, {int limit = 20}) {
    return _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots();
  }

  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String receiverId,
    required String content,
    required String type,
    Map<String, dynamic>? replyTo,
    String? senderName,
    String? senderImg,
  }) async {
    final timestamp = FieldValue.serverTimestamp();
    final messageData = {
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'timestamp': timestamp,
      'type': type,
      'isRead': false,
      'reactions': [],
    };

    if (replyTo != null) {
      messageData['replyTo'] = replyTo;
    }

    final msgRef = _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc();
    await msgRef.set(messageData);

    // Update Local Cache Immediately
    final localMsg = ChatMessage(
      id: msgRef.id,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      timestamp: DateTime.now(),
      type: type,
      isRead: false,
      replyTo: replyTo,
    );
    MessageCacheService.instance.saveMessages(chatId, [localMsg]);

    await _db.collection('chats').doc(chatId).set({
      'lastMessage': type == 'image'
          ? '📸 Fotoğraf'
          : (type == 'teaser' ? 'Hikaye paylaştı' : content),
      'lastMessageTimestamp': timestamp,
      'lastSenderId': senderId,
      'participants': [senderId, receiverId],
    }, SetOptions(merge: true));

    // Send Notification (deterministic ID prevents duplicates with backend trigger)
    final resolvedSenderName = (senderName != null && senderName.trim().isNotEmpty)
        ? senderName.trim()
        : (FirebaseAuth.instance.currentUser?.displayName?.trim().isNotEmpty == true
            ? FirebaseAuth.instance.currentUser!.displayName!.trim()
            : 'Yeni Mesaj');

    try {
      await _db.collection('users').doc(receiverId).update({
        'unreadMessagesCount': FieldValue.increment(1),
      });
    } catch (e) {
      debugPrint('Okunmamış mesaj sayacı güncellenemedi: $e');
    }

    await NotificationService.sendInAppNotification(
      targetUserId: receiverId,
      title: resolvedSenderName,
      body: type == 'image'
          ? '📸 Fotoğraf gönderdi'
          : (type == 'teaser' ? 'Sana bir hikaye gönderdi.' : content),
      type: 'chat',
      senderName: resolvedSenderName,
      senderImg: senderImg ?? FirebaseAuth.instance.currentUser?.photoURL,
      relatedId: chatId,
      notificationId: 'chat_msg_${msgRef.id}',
      data: {'chatId': chatId},
    );
  }

  Future<void> resetUnreadMessagesCount(String userId) async {
    await _db.collection('users').doc(userId).update({
      'unreadMessagesCount': 0,
    });
  }

  Future<void> markMessagesAsRead(String chatId, String currentUserId) async {
    final snapshot = await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .where('receiverId', isEqualTo: currentUserId)
        .where('isRead', isEqualTo: false)
        .get();

    if (snapshot.docs.isEmpty) return;

    final batch = _db.batch();
    for (var doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    // Decrement the global unread count for the user
    final userRef = _db.collection('users').doc(currentUserId);
    batch.update(userRef, {
      'unreadMessagesCount': FieldValue.increment(-snapshot.docs.length),
    });

    await batch.commit();
  }

  Future<void> setTypingStatus(
      String chatId, String userId, bool isTyping) async {
    final chatRef = _db.collection('chats').doc(chatId);
    try {
      final chatDoc = await chatRef.get();
      if (!chatDoc.exists)
        return; // Don't update typing status if chat doesn't exist yet

      if (isTyping) {
        await chatRef.update({
          'typingUsers': FieldValue.arrayUnion([userId])
        });
      } else {
        await chatRef.update({
          'typingUsers': FieldValue.arrayRemove([userId])
        });
      }
    } catch (e) {
      // Silently fail - typing status is not critical
      debugPrint('setTypingStatus error: $e');
    }
  }

  Future<void> deleteMessage(
      String chatId, String messageId, String deletedText) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({
      'isDeleted': true,
      'content': deletedText,
      'type': 'text',
    });
  }

  Future<void> updateMessage(
      String chatId, String messageId, String newContent) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({
      'content': newContent,
      'isEdited': true,
    });
  }

  Future<void> toggleReaction(String chatId, String messageId, String userId,
      List<dynamic> currentReactions) async {
    final docRef = _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId);

    if (currentReactions.contains(userId)) {
      await docRef.update({
        'reactions': FieldValue.arrayRemove([userId])
      });
    } else {
      await docRef.update({
        'reactions': FieldValue.arrayUnion([userId])
      });
    }
  }

  Stream<int> getUnreadCount(String chatId, String currentUserId) {
    return _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .where('isRead', isEqualTo: false)
        .where('senderId', isNotEqualTo: currentUserId)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  Future<bool> isMutualFollow(String currentUserId, String otherUserId) async {
    final followingDoc = await _db
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .doc(otherUserId)
        .get();
    final followersDoc = await _db
        .collection('users')
        .doc(currentUserId)
        .collection('followers')
        .doc(otherUserId)
        .get();
    return followingDoc.exists && followersDoc.exists;
  }

  Future<bool> isRequest(String currentUserId, String otherUserId) async {
    final followingDoc = await _db
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .doc(otherUserId)
        .get();
    final followersDoc = await _db
        .collection('users')
        .doc(currentUserId)
        .collection('followers')
        .doc(otherUserId)
        .get();
    return !followingDoc.exists && followersDoc.exists;
  }
}
