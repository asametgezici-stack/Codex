import 'package:hive/hive.dart';
import 'package:codex_app/models/chat_summary.dart';

class ChatSummaryAdapter extends TypeAdapter<ChatSummary> {
  @override
  final int typeId = 11;

  @override
  ChatSummary read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };

    final parsedUnread = <String, int>{};
    if (fields[6] is Map) {
      (fields[6] as Map).forEach((k, v) {
        if (k != null && v is num) parsedUnread[k.toString()] = v.toInt();
      });
    }

    final parsedMeta = <String, Map<String, String>>{};
    if (fields[7] is Map) {
      (fields[7] as Map).forEach((k, v) {
        if (k != null && v is Map) {
          parsedMeta[k.toString()] = {
            'name': v['name']?.toString() ?? '',
            'pic': v['pic']?.toString() ?? '',
          };
        }
      });
    }

    return ChatSummary(
      chatId: fields[0]?.toString() ?? '',
      lastMessage: fields[1]?.toString() ?? '',
      lastMessageTimestamp: _parseTimestamp(fields[2]),
      participants:
          (fields[3] as List?)?.map((e) => e.toString()).toList() ?? const [],
      lastSenderId: fields[4]?.toString(),
      // Backward compatible with legacy 5-field Hive caches.
      lastMessageType: fields[5]?.toString() ?? 'text',
      unreadCounts: parsedUnread,
      participantsMeta: parsedMeta,
      requestStatus: fields[8]?.toString() ?? 'accepted',
      initiatedBy: fields[9]?.toString(),
      pinnedBy:
          (fields[10] as List?)?.map((e) => e.toString()).toList() ?? const [],
      mutedBy:
          (fields[11] as List?)?.map((e) => e.toString()).toList() ?? const [],
      archivedBy:
          (fields[12] as List?)?.map((e) => e.toString()).toList() ?? const [],
      typingUsers:
          (fields[13] as List?)?.map((e) => e.toString()).toList() ?? const [],
      isMatch: fields[14] == true,
    );
  }

  DateTime _parseTimestamp(dynamic value) {
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    } else if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    } else if (value is DateTime) {
      return value;
    }
    return DateTime.now();
  }

  @override
  void write(BinaryWriter writer, ChatSummary obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.chatId)
      ..writeByte(1)
      ..write(obj.lastMessage)
      ..writeByte(2)
      ..write(obj.lastMessageTimestamp.millisecondsSinceEpoch)
      ..writeByte(3)
      ..write(obj.participants)
      ..writeByte(4)
      ..write(obj.lastSenderId)
      ..writeByte(5)
      ..write(obj.lastMessageType)
      ..writeByte(6)
      ..write(obj.unreadCounts)
      ..writeByte(7)
      ..write(obj.participantsMeta)
      ..writeByte(8)
      ..write(obj.requestStatus)
      ..writeByte(9)
      ..write(obj.initiatedBy)
      ..writeByte(10)
      ..write(obj.pinnedBy)
      ..writeByte(11)
      ..write(obj.mutedBy)
      ..writeByte(12)
      ..write(obj.archivedBy)
      ..writeByte(13)
      ..write(obj.typingUsers)
      ..writeByte(14)
      ..write(obj.isMatch);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatSummaryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
