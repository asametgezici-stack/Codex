import 'package:hive_flutter/hive_flutter.dart';
import 'package:codex_app/models/chat_message.dart';
import 'package:codex_app/models/chat_summary.dart';

class MessageCacheService {
  static final MessageCacheService instance = MessageCacheService._();
  MessageCacheService._();

  static const String _boxPrefix = 'chat_messages_';
  static const String _summaryBox = 'chat_summaries';
  static const int _maxOpenChatBoxes = 5;
  static const int _maxMessagesPerChat = 200;

  final List<String> _openChatIds = [];

  Future<Box<ChatMessage>> _openChatBox(String chatId) async {
    final boxName = '$_boxPrefix$chatId';
    _openChatIds.remove(chatId);
    _openChatIds.add(chatId);

    while (_openChatIds.length > _maxOpenChatBoxes) {
      final evictedId = _openChatIds.removeAt(0);
      final evictedName = '$_boxPrefix$evictedId';
      if (Hive.isBoxOpen(evictedName)) {
        try {
          await Hive.box<ChatMessage>(evictedName).close();
        } catch (_) {}
      }
    }

    return Hive.openBox<ChatMessage>(boxName);
  }

  Future<void> saveMessages(String chatId, List<ChatMessage> messages) async {
    try {
      final box = await _openChatBox(chatId);
      // Use message ID as key to prevent duplicates
      final Map<String, ChatMessage> messageMap = {
        for (var msg in messages) msg.id: msg
      };
      await box.putAll(messageMap);

      // Keep bounded cache per conversation
      if (box.length > _maxMessagesPerChat) {
        final sorted = box.values.toList()
          ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
        final overflowKeys =
            sorted.skip(_maxMessagesPerChat).map((m) => m.id).toList();
        if (overflowKeys.isNotEmpty) {
          await box.deleteAll(overflowKeys);
        }
      }
    } catch (_) {
      // Silently catch cache errors on Web or uninitialized Hive
    }
  }

  Future<List<ChatMessage>> getCachedMessages(String chatId) async {
    try {
      final box = await _openChatBox(chatId);
      final messages = box.values.toList();
      // Sort by timestamp descending to match Firebase order
      messages.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return messages;
    } catch (_) {
      return <ChatMessage>[];
    }
  }

  Future<void> clearCache(String chatId) async {
    try {
      final box = await _openChatBox(chatId);
      await box.clear();
    } catch (_) {}
  }

  Future<void> deleteMessage(String chatId, String messageId) async {
    try {
      final box = await _openChatBox(chatId);
      await box.delete(messageId);
    } catch (_) {}
  }

  // --- Chat Summary (List) Methods ---

  Future<void> saveChatSummaries(List<ChatSummary> summaries) async {
    try {
      final box = await Hive.openBox<ChatSummary>(_summaryBox);
      final Map<String, ChatSummary> summaryMap = {
        for (var s in summaries) s.chatId: s
      };
      await box.putAll(summaryMap);
    } catch (_) {}
  }

  Future<List<ChatSummary>> getChatSummaries() async {
    try {
      final box = await Hive.openBox<ChatSummary>(_summaryBox);
      final summaries = box.values.toList();
      summaries.sort(
          (a, b) => b.lastMessageTimestamp.compareTo(a.lastMessageTimestamp));
      return summaries;
    } catch (_) {
      return <ChatSummary>[];
    }
  }

  /// Close open chat boxes to free memory.
  Future<void> closeAll() async {
    final ids = List<String>.from(_openChatIds);
    _openChatIds.clear();
    for (final id in ids) {
      final boxName = '$_boxPrefix$id';
      if (Hive.isBoxOpen(boxName)) {
        try {
          await Hive.box<ChatMessage>(boxName).close();
        } catch (_) {}
      }
    }
    if (Hive.isBoxOpen(_summaryBox)) {
      try {
        await Hive.box<ChatSummary>(_summaryBox).close();
      } catch (_) {}
    }
  }
}
