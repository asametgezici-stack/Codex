import 'package:hive/hive.dart';

class CachedChapter extends HiveObject {
  String id;
  String storyId;
  String title;
  String content;
  int chapterNumber;
  bool isLocked;
  int? coinPrice;
  DateTime? publishedDate;
  DateTime cachedAt;
  DateTime? lastSyncedAt;
  Map<String, dynamic>? stats;

  CachedChapter({
    required this.id,
    required this.storyId,
    required this.title,
    required this.content,
    required this.chapterNumber,
    required this.isLocked,
    this.coinPrice,
    this.publishedDate,
    required this.cachedAt,
    this.lastSyncedAt,
    this.stats,
  });

  // Check if cache is stale (older than 1 hour for chapters)
  bool isStale() {
    final now = DateTime.now();
    final age = now.difference(lastSyncedAt ?? cachedAt);
    return age.inHours > 1;
  }

  // Convert from Firestore DocumentSnapshot
  factory CachedChapter.fromFirestore(Map<String, dynamic> data, String id, String storyId) {
    // Sanitize stats map
    Map<String, dynamic>? sanitizedStats;
    if (data['stats'] != null) {
      sanitizedStats = Map<String, dynamic>.from(data['stats']);
      sanitizedStats.forEach((key, value) {
        if (value.runtimeType.toString() == 'Timestamp') {
          try {
            sanitizedStats![key] = (value as dynamic).toDate();
          } catch (e) {}
        }
      });
    }

    return CachedChapter(
      id: id,
      storyId: storyId,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      chapterNumber: data['chapterNumber'] ?? 0,
      isLocked: data['isLocked'] ?? false,
      coinPrice: data['coinPrice'],
      publishedDate: data['publishedDate']?.toDate(),
      stats: sanitizedStats,
      cachedAt: DateTime.now(),
      lastSyncedAt: DateTime.now(),
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'storyId': storyId,
      'title': title,
      'content': content,
      'chapterNumber': chapterNumber,
      'isLocked': isLocked,
      'coinPrice': coinPrice,
      'publishedDate': publishedDate?.toIso8601String(),
      'stats': stats,
      'cachedAt': cachedAt.toIso8601String(),
      'lastSyncedAt': lastSyncedAt?.toIso8601String(),
    };
  }
}
