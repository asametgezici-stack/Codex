import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/user_session_stream.dart';

part 'user_provider.g.dart';

@riverpod
Stream<DocumentSnapshot> userStream(Ref ref, String userId) {
  return UserSessionStream.instance.streamFor(userId);
}

@riverpod
Stream<int> chatUnreadCount(
  Ref ref, {
  required String chatId,
  required String userId,
}) {
  return FirebaseFirestore.instance
      .collection('chats')
      .doc(chatId)
      .collection('messages')
      .where('isRead', isEqualTo: false)
      .where('senderId', isNotEqualTo: userId)
      .snapshots()
      .map((snapshot) => snapshot.docs.length);
}
