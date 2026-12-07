import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'notification_service.dart';

class FeedbackService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Send feedback from user to admin
  Future<void> sendFeedback({
    required String message,
    String? userName,
    String? userProfilePic,
    String defaultUserName = 'User',
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null || message.trim().isEmpty) return;

    await _db.collection('user_feedback').add({
      'userId': userId,
      'userName': userName ?? defaultUserName,
      'userProfilePic': userProfilePic,
      'message': message.trim(),
      'isRead': false,
      'reply': null,
      'repliedAt': null,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Stream current user's feedback messages
  Stream<QuerySnapshot> streamUserFeedback({int limit = 30}) {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return const Stream.empty();
    
    return _db
        .collection('user_feedback')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  /// Get count of user's unread replies (for badge)
  Stream<int> getUserUnreadReplyCount() {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return Stream.value(0);
    
    return _db
        .collection('user_feedback')
        .where('userId', isEqualTo: userId)
        .where('reply', isNull: false)
        .where('userRead', isEqualTo: false)
        .limit(20)
        .snapshots()
        .map((snap) => snap.docs.length);
  }

  /// Mark user's feedback replies as read atomically via WriteBatch
  Future<void> markUserRepliesAsRead() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final docs = await _db
        .collection('user_feedback')
        .where('userId', isEqualTo: userId)
        .where('userRead', isEqualTo: false)
        .limit(50)
        .get();

    if (docs.docs.isEmpty) return;
    final batch = _db.batch();
    for (final doc in docs.docs) {
      batch.update(doc.reference, {'userRead': true});
    }
    await batch.commit();
  }

  /// Stream all feedback for admin
  Stream<QuerySnapshot> streamAllFeedback({int limit = 50}) {
    return _db
        .collection('user_feedback')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  /// Mark feedback as read
  Future<void> markAsRead(String feedbackId) async {
    await _db.collection('user_feedback').doc(feedbackId).update({
      'isRead': true,
    });
  }

  /// Reply to user feedback and send notification with original message reference
  Future<void> replyToFeedback({
    required String feedbackId,
    required String targetUserId,
    required String reply,
    required String originalMessage,
    String? notificationTitle,
  }) async {
    await _db.collection('user_feedback').doc(feedbackId).update({
      'reply': reply,
      'repliedAt': FieldValue.serverTimestamp(),
      'isRead': true,
      'userRead': false, // New field to track if user has seen the reply
    });

    // Send notification to user with original message reference
    await NotificationService.sendInAppNotification(
      targetUserId: targetUserId,
      title: notificationTitle ?? "Support Response",
      body: reply,
      type: 'feedback_reply',
      data: {
        'feedbackId': feedbackId,
        'originalMessage': originalMessage.length > 100 
            ? '${originalMessage.substring(0, 100)}...' 
            : originalMessage,
      },
    );
  }

  /// Delete feedback
  Future<void> deleteFeedback(String feedbackId) async {
    await _db.collection('user_feedback').doc(feedbackId).delete();
  }

  /// Get unread feedback count for admin badge
  Stream<int> getUnreadCount() {
    return _db
        .collection('user_feedback')
        .where('isRead', isEqualTo: false)
        .snapshots()
        .map((snap) => snap.docs.length);
  }
}

