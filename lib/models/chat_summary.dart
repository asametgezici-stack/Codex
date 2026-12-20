import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatSummary extends HiveObject {
  final String chatId;
  final String lastMessage;
  final DateTime lastMessageTimestamp;
  final List<String> participants;
  final String? lastSenderId;
  final String lastMessageType;
  final Map<String, int> unreadCounts;
  final Map<String, Map<String, String>> participantsMeta;
  final String requestStatus; // 'accepted' | 'pending'
  final String? initiatedBy;
  final List<String> pinnedBy;
  final List<String> mutedBy;
  final List<String> archivedBy;
  final List<String> typingUsers;
  final bool isMatch;

  ChatSummary({
    required this.chatId,
    required this.lastMessage,
    required this.lastMessageTimestamp,
    required this.participants,
    this.lastSenderId,
    this.lastMessageType = 'text',
    this.unreadCounts = const {},
    this.participantsMeta = const {},
    this.requestStatus = 'accepted',
    this.initiatedBy,
    this.pinnedBy = const [],
    this.mutedBy = const [],
    this.archivedBy = const [],
    this.typingUsers = const [],
    this.isMatch = false,
  });

  String otherParticipantId(String currentUserId) {
    for (final uid in participants) {
      if (uid != currentUserId && uid.isNotEmpty) return uid;
    }
    return currentUserId;
  }

  int unreadFor(String currentUserId) {
    final count = unreadCounts[currentUserId] ?? 0;
    return count < 0 ? 0 : count;
  }

  bool isPinnedBy(String currentUserId) => pinnedBy.contains(currentUserId);
  bool isMutedBy(String currentUserId) => mutedBy.contains(currentUserId);
  bool isArchivedBy(String currentUserId) => archivedBy.contains(currentUserId);

  bool isOtherTyping(String currentUserId) {
    final other = otherParticipantId(currentUserId);
    return typingUsers.contains(other);
  }

  /// True if this chat should appear in the "Requests" tab for [currentUserId].
  bool isPendingRequestFor(String currentUserId) {
    if (requestStatus != 'pending') return false;
    // The user who initiated the request sees it in Primary; only recipient sees it in Requests.
    if (initiatedBy == currentUserId) return false;
    if (initiatedBy == null && lastSenderId == currentUserId) return false;
    return true;
  }

  Map<String, String> otherMeta(String currentUserId) {
    final otherId = otherParticipantId(currentUserId);
    return participantsMeta[otherId] ?? const {};
  }

  factory ChatSummary.fromFirestore(String id, Map<String, dynamic> data) {
    DateTime time;
    if (data['lastMessageTimestamp'] != null) {
      if (data['lastMessageTimestamp'] is Timestamp) {
        time = (data['lastMessageTimestamp'] as Timestamp).toDate();
      } else if (data['lastMessageTimestamp'] is int) {
        time = DateTime.fromMillisecondsSinceEpoch(
            data['lastMessageTimestamp'] as int);
      } else {
        time = DateTime.now();
      }
    } else if (data['createdAt'] is Timestamp) {
      time = (data['createdAt'] as Timestamp).toDate();
    } else {
      time = DateTime.now();
    }

    final parsedUnread = <String, int>{};
    if (data['unreadCounts'] is Map) {
      (data['unreadCounts'] as Map).forEach((k, v) {
        if (k != null && v is num) {
          parsedUnread[k.toString()] = v.toInt().clamp(0, 9999);
        }
      });
    }

    final parsedMeta = <String, Map<String, String>>{};
    if (data['participantsMeta'] is Map) {
      (data['participantsMeta'] as Map).forEach((k, v) {
        if (k != null && v is Map) {
          parsedMeta[k.toString()] = {
            'name': v['name']?.toString() ?? '',
            'pic': v['pic']?.toString() ?? '',
          };
        }
      });
    }

    return ChatSummary(
      chatId: id,
      lastMessage: data['lastMessage']?.toString() ?? '',
      lastMessageTimestamp: time,
      participants: (data['participants'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      lastSenderId: data['lastSenderId']?.toString(),
      lastMessageType: data['lastMessageType']?.toString() ?? 'text',
      unreadCounts: parsedUnread,
      participantsMeta: parsedMeta,
      requestStatus: data['requestStatus']?.toString() ?? 'accepted',
      initiatedBy: data['initiatedBy']?.toString(),
      pinnedBy: (data['pinnedBy'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      mutedBy: (data['mutedBy'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      archivedBy:
          (data['archivedBy'] as List?)?.map((e) => e.toString()).toList() ??
              const [],
      typingUsers:
          (data['typingUsers'] as List?)?.map((e) => e.toString()).toList() ??
              const [],
      isMatch: data['isMatch'] == true,
    );
  }
}
