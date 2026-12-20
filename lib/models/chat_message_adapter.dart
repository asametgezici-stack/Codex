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

    final legacyReactions = (fields[7] as List?)
            ?.map((e) => e.toString())
            .toList() ??
        const <String>[];

    final parsedReactionsMap = <String, String>{};
    if (fields[16] is Map) {
      (fields[16] as Map).forEach((k, v) {
        final key = k?.toString() ?? '';
        final val = v?.toString() ?? '';
        if (key.isNotEmpty && val.isNotEmpty) {
          parsedReactionsMap[key] = val;
        }
      });
    } else if (legacyReactions.isNotEmpty) {
      for (final uid in legacyReactions) {
        parsedReactionsMap[uid] = '❤️';
      }
    }

    return ChatMessage(
      id: fields[0]?.toString() ?? '',
      senderId: fields[1]?.toString() ?? '',
      receiverId: fields[2]?.toString() ?? '',
      content: fields[3]?.toString() ?? '',
      timestamp: _parseTimestamp(fields[4]),
      type: fields[5]?.toString() ?? 'text',
      isRead: fields[6] == true,
      reactions: legacyReactions,
      replyTo: fields[8] is Map
          ? Map<String, dynamic>.from(fields[8] as Map)
          : null,
      isDeleted: fields[9] == true,
      isEdited: fields[10] == true,
      // Backward compatible with 11-field and 16-field Hive caches.
      teaserId: fields[11]?.toString(),
      storyId: fields[12]?.toString(),
      storyTitle: fields[13]?.toString(),
      storyCover: fields[14]?.toString(),
      storyAuthor: fields[15]?.toString(),
      reactionsMap: parsedReactionsMap,
      caption: fields[17]?.toString(),
      audioUrl: fields[18]?.toString(),
      audioDurationMs: (fields[19] is num) ? (fields[19] as num).toInt() : null,
      waveform: (fields[20] as List?)
              ?.map((e) => (e is num) ? e.toDouble() : 0.3)
              .toList() ??
          const [],
      deletedFor: (fields[21] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      editedAt: fields[22] != null ? _parseTimestamp(fields[22]) : null,
      quoteText: fields[23]?.toString(),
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
      ..writeByte(24)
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
      ..write(obj.storyAuthor)
      ..writeByte(16)
      ..write(obj.effectiveReactions)
      ..writeByte(17)
      ..write(obj.caption)
      ..writeByte(18)
      ..write(obj.audioUrl)
      ..writeByte(19)
      ..write(obj.audioDurationMs)
      ..writeByte(20)
      ..write(obj.waveform)
      ..writeByte(21)
      ..write(obj.deletedFor)
      ..writeByte(22)
      ..write(obj.editedAt?.millisecondsSinceEpoch)
      ..writeByte(23)
      ..write(obj.quoteText);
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
