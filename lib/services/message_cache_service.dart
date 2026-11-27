import 'package:hive_flutter/hive_flutter.dart';
import 'package:codex_app/models/chat_message.dart';
import 'package:codex_app/models/chat_summary.dart';

class MessageCacheService {
  static final MessageCacheService instance = MessageCacheService._();
  MessageCacheService._();

  static const String _boxPrefix = 'chat_messages_';
  static const String _summaryBox = 'chat_summaries';

  Future<void> saveMessages(String chatId, List<ChatMessage> messages) async {
    try {
      final box = await Hive.openBox<ChatMessage>(_boxPrefix + chatId);
      // Use message ID as key to prevent duplicates
      final Map<String, ChatMessage> messageMap = {
        for (var msg in messages) msg.id: msg
      };
      await box.putAll(messageMap);
    } catch (e) {
      // Silently catch cache errors on Web or uninitialized Hive
    }
  }

  Future<List<ChatMessage>> getCachedMessages(String chatId) async {
    try {
      final box = await Hive.openBox<ChatMessage>(_boxPrefix + chatId);
      final messages = box.values.toList();
      // Sort by timestamp descending to match Firebase order
      messages.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return messages;
    } catch (e) {
      return <ChatMessage>[];
    }
  }

  Future<void> clearCache(String chatId) async {
    try {
      final box = await Hive.openBox<ChatMessage>(_boxPrefix + chatId);
      await box.clear();
    } catch (_) {}
  }

  Future<void> deleteMessage(String chatId, String messageId) async {
    try {
      final box = await Hive.openBox<ChatMessage>(_boxPrefix + chatId);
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
    } catch (e) {
      return <ChatSummary>[];
    }
  }
}
