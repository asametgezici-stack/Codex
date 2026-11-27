import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatSummary extends HiveObject {
  final String chatId;
  final String lastMessage;
  final DateTime lastMessageTimestamp;
  final List<String> participants;
  final String? lastSenderId;

  ChatSummary({
    required this.chatId,
    required this.lastMessage,
    required this.lastMessageTimestamp,
    required this.participants,
    this.lastSenderId,
  });

  factory ChatSummary.fromFirestore(String id, Map<String, dynamic> data) {
    DateTime time;
    if (data['lastMessageTimestamp'] != null) {
      if (data['lastMessageTimestamp'] is Timestamp) {
        time = (data['lastMessageTimestamp'] as Timestamp).toDate();
      } else if (data['lastMessageTimestamp'] is int) {
        time = DateTime.fromMillisecondsSinceEpoch(data['lastMessageTimestamp']);
      } else {
        time = DateTime.now();
      }
    } else {
      time = DateTime.now();
    }

    return ChatSummary(
      chatId: id,
      lastMessage: data['lastMessage'] ?? '',
      lastMessageTimestamp: time,
      participants: List<String>.from(data['participants'] ?? []),
      lastSenderId: data['lastSenderId'],
    );
  }
}
