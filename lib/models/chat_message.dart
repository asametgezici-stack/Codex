import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage extends HiveObject {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final DateTime timestamp;
  final String type;
  final bool isRead;
  final List<String> reactions;
  final Map<String, dynamic>? replyTo;
  final bool isDeleted;
  final bool isEdited;
  final String? teaserId;
  final String? storyId;
  final String? storyTitle;
  final String? storyCover;
  final String? storyAuthor;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.timestamp,
    required this.type,
    this.isRead = false,
    this.reactions = const [],
    this.replyTo,
    this.isDeleted = false,
    this.isEdited = false,
    this.teaserId,
    this.storyId,
    this.storyTitle,
    this.storyCover,
    this.storyAuthor,
  });

  factory ChatMessage.fromFirestore(String id, Map<String, dynamic> data) {
    DateTime time;
    if (data['timestamp'] != null) {
      if (data['timestamp'] is Timestamp) {
        time = (data['timestamp'] as Timestamp).toDate();
      } else if (data['timestamp'] is int) {
        time = DateTime.fromMillisecondsSinceEpoch(data['timestamp']);
      } else {
        time = DateTime.now();
      }
    } else {
      time = DateTime.now();
    }

    return ChatMessage(
      id: id,
      senderId: data['senderId'] ?? '',
      receiverId: data['receiverId'] ?? '',
      content: data['content'] ?? '',
      timestamp: time,
      type: data['type'] ?? 'text',
      isRead: data['isRead'] ?? false,
      reactions: List<String>.from(data['reactions'] ?? []),
      replyTo: data['replyTo'],
      isDeleted: data['isDeleted'] ?? false,
      isEdited: data['isEdited'] ?? false,
      teaserId: data['teaserId'],
      storyId: data['storyId'],
      storyTitle: data['storyTitle'],
      storyCover: data['storyCover'],
      storyAuthor: data['storyAuthor'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'type': type,
      'isRead': isRead,
      'reactions': reactions,
      'replyTo': replyTo,
      'isDeleted': isDeleted,
      'isEdited': isEdited,
      if (teaserId != null) 'teaserId': teaserId,
      if (storyId != null) 'storyId': storyId,
      if (storyTitle != null) 'storyTitle': storyTitle,
      if (storyCover != null) 'storyCover': storyCover,
      if (storyAuthor != null) 'storyAuthor': storyAuthor,
    };
  }
}
