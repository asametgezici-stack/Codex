import 'package:hive/hive.dart';
import 'package:codex_app/models/chat_message.dart';

class ChatMessageAdapter extends TypeAdapter<ChatMessage> {
  @override
  final int typeId = 10;

  @override
  ChatMessage read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ChatMessage(
      id: fields[0]?.toString() ?? '',
      senderId: fields[1]?.toString() ?? '',
      receiverId: fields[2]?.toString() ?? '',
      content: fields[3]?.toString() ?? '',
      timestamp: _parseTimestamp(fields[4]),
      type: fields[5]?.toString() ?? 'text',
      isRead: fields[6] == true,
      reactions: (fields[7] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      replyTo: fields[8] is Map
          ? Map<String, dynamic>.from(fields[8] as Map)
          : null,
      isDeleted: fields[9] == true,
      isEdited: fields[10] == true,
      // Keep backward compatibility when reading legacy 11-field entries.
      teaserId: fields[11]?.toString(),
      storyId: fields[12]?.toString(),
      storyTitle: fields[13]?.toString(),
      storyCover: fields[14]?.toString(),
      storyAuthor: fields[15]?.toString(),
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
  void write(BinaryWriter writer, ChatMessage obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.senderId)
      ..writeByte(2)
      ..write(obj.receiverId)
      ..writeByte(3)
      ..write(obj.content)
      ..writeByte(4)
      ..write(obj.timestamp.millisecondsSinceEpoch)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.isRead)
      ..writeByte(7)
      ..write(obj.reactions)
      ..writeByte(8)
      ..write(obj.replyTo)
      ..writeByte(9)
      ..write(obj.isDeleted)
      ..writeByte(10)
      ..write(obj.isEdited)
      ..writeByte(11)
      ..write(obj.teaserId)
      ..writeByte(12)
      ..write(obj.storyId)
      ..writeByte(13)
      ..write(obj.storyTitle)
      ..writeByte(14)
      ..write(obj.storyCover)
      ..writeByte(15)
      ..write(obj.storyAuthor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatMessageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
