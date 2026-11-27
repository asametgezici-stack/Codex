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
    return ChatSummary(
      chatId: fields[0]?.toString() ?? '',
      lastMessage: fields[1]?.toString() ?? '',
      lastMessageTimestamp: _parseTimestamp(fields[2]),
      participants: (fields[3] as List?)?.cast<String>() ?? [],
      lastSenderId: fields[4]?.toString(),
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
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.chatId)
      ..writeByte(1)
      ..write(obj.lastMessage)
      ..writeByte(2)
      ..write(obj.lastMessageTimestamp.millisecondsSinceEpoch)
      ..writeByte(3)
      ..write(obj.participants)
      ..writeByte(4)
      ..write(obj.lastSenderId);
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
