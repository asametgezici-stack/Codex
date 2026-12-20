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
  final Map<String, String> reactionsMap;
  final Map<String, dynamic>? replyTo;
  final bool isDeleted;
  final bool isEdited;
  final DateTime? editedAt;
  final String? teaserId;
  final String? storyId;
  final String? storyTitle;
  final String? storyCover;
  final String? storyAuthor;
  final String? caption;
  final String? audioUrl;
  final int? audioDurationMs;
  final List<double> waveform;
  final List<String> deletedFor;
  final String? quoteText;
  /// Local-only optimistic send status: 'sending' | 'sent' | 'failed'
  final String localStatus;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.timestamp,
    required this.type,
    this.isRead = false,
    this.reactions = const [],
    this.reactionsMap = const {},
    this.replyTo,
    this.isDeleted = false,
    this.isEdited = false,
    this.editedAt,
    this.teaserId,
    this.storyId,
    this.storyTitle,
    this.storyCover,
    this.storyAuthor,
    this.caption,
    this.audioUrl,
    this.audioDurationMs,
    this.waveform = const [],
    this.deletedFor = const [],
    this.quoteText,
    this.localStatus = 'sent',
  });

  /// Effective reactions merging modern `reactionsMap` with legacy `reactions` list.
  Map<String, String> get effectiveReactions {
    if (reactionsMap.isNotEmpty) return reactionsMap;
    if (reactions.isEmpty) return const {};
    return {for (final uid in reactions) uid: '❤️'};
  }

  bool isHiddenFor(String userId) => deletedFor.contains(userId);

  ChatMessage copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? content,
    DateTime? timestamp,
    String? type,
    bool? isRead,
    List<String>? reactions,
    Map<String, String>? reactionsMap,
    Map<String, dynamic>? replyTo,
    bool? isDeleted,
    bool? isEdited,
    DateTime? editedAt,
    String? teaserId,
    String? storyId,
    String? storyTitle,
    String? storyCover,
    String? storyAuthor,
    String? caption,
    String? audioUrl,
    int? audioDurationMs,
    List<double>? waveform,
    List<String>? deletedFor,
    String? quoteText,
    String? localStatus,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      reactions: reactions ?? this.reactions,
      reactionsMap: reactionsMap ?? this.reactionsMap,
      replyTo: replyTo ?? this.replyTo,
      isDeleted: isDeleted ?? this.isDeleted,
      isEdited: isEdited ?? this.isEdited,
      editedAt: editedAt ?? this.editedAt,
      teaserId: teaserId ?? this.teaserId,
      storyId: storyId ?? this.storyId,
      storyTitle: storyTitle ?? this.storyTitle,
      storyCover: storyCover ?? this.storyCover,
      storyAuthor: storyAuthor ?? this.storyAuthor,
      caption: caption ?? this.caption,
      audioUrl: audioUrl ?? this.audioUrl,
      audioDurationMs: audioDurationMs ?? this.audioDurationMs,
      waveform: waveform ?? this.waveform,
      deletedFor: deletedFor ?? this.deletedFor,
      quoteText: quoteText ?? this.quoteText,
      localStatus: localStatus ?? this.localStatus,
    );
  }

  static DateTime _parseDate(dynamic raw) {
    if (raw is Timestamp) return raw.toDate();
    if (raw is int) return DateTime.fromMillisecondsSinceEpoch(raw);
    if (raw is DateTime) return raw;
    return DateTime.now();
  }

  factory ChatMessage.fromFirestore(String id, Map<String, dynamic> data) {
    final legacyReactions = (data['reactions'] as List?)
            ?.map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList() ??
        const <String>[];

    final parsedReactionsMap = <String, String>{};
    if (data['reactionsMap'] is Map) {
      (data['reactionsMap'] as Map).forEach((k, v) {
        final key = k?.toString() ?? '';
        final val = v?.toString() ?? '';
        if (key.isNotEmpty && val.isNotEmpty) {
          parsedReactionsMap[key] = val;
        }
      });
    }
    if (parsedReactionsMap.isEmpty && legacyReactions.isNotEmpty) {
      for (final uid in legacyReactions) {
        parsedReactionsMap[uid] = '❤️';
      }
    }

    final parsedWaveform = (data['waveform'] as List?)
            ?.map((e) => (e is num) ? e.toDouble().clamp(0.05, 1.0) : 0.3)
            .toList() ??
        const <double>[];

    final parsedDeletedFor = (data['deletedFor'] as List?)
            ?.map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList() ??
        const <String>[];

    return ChatMessage(
      id: id,
      senderId: data['senderId']?.toString() ?? '',
      receiverId: data['receiverId']?.toString() ?? '',
      content: data['content']?.toString() ?? '',
      timestamp: _parseDate(data['timestamp']),
      type: data['type']?.toString() ?? 'text',
      isRead: data['isRead'] == true,
      reactions: legacyReactions,
      reactionsMap: parsedReactionsMap,
      replyTo: data['replyTo'] is Map
          ? Map<String, dynamic>.from(data['replyTo'] as Map)
          : null,
      isDeleted: data['isDeleted'] == true,
      isEdited: data['isEdited'] == true,
      editedAt: data['editedAt'] != null ? _parseDate(data['editedAt']) : null,
      teaserId: data['teaserId']?.toString(),
      storyId: data['storyId']?.toString(),
      storyTitle: data['storyTitle']?.toString(),
      storyCover: data['storyCover']?.toString(),
      storyAuthor: data['storyAuthor']?.toString(),
      caption: data['caption']?.toString(),
      audioUrl: data['audioUrl']?.toString(),
      audioDurationMs: (data['audioDurationMs'] is num)
          ? (data['audioDurationMs'] as num).toInt()
          : null,
      waveform: parsedWaveform,
      deletedFor: parsedDeletedFor,
      quoteText: data['quoteText']?.toString(),
      localStatus: 'sent',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'type': type,
      'isRead': isRead,
      'reactions': reactions,
      'reactionsMap': effectiveReactions,
      'replyTo': replyTo,
      'isDeleted': isDeleted,
      'isEdited': isEdited,
      if (editedAt != null) 'editedAt': editedAt!.millisecondsSinceEpoch,
      if (teaserId != null) 'teaserId': teaserId,
      if (storyId != null) 'storyId': storyId,
      if (storyTitle != null) 'storyTitle': storyTitle,
      if (storyCover != null) 'storyCover': storyCover,
      if (storyAuthor != null) 'storyAuthor': storyAuthor,
      if (caption != null) 'caption': caption,
      if (audioUrl != null) 'audioUrl': audioUrl,
      if (audioDurationMs != null) 'audioDurationMs': audioDurationMs,
      if (waveform.isNotEmpty) 'waveform': waveform,
      if (deletedFor.isNotEmpty) 'deletedFor': deletedFor,
      if (quoteText != null) 'quoteText': quoteText,
      'localStatus': localStatus,
    };
  }
}
