import 'package:hive/hive.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:codex_app/utils/co_author_helper.dart';

class CachedStory extends HiveObject {
  String id;
  String title;
  String summary;
  String coverUrl;
  String authorId;
  String authorName;
  List<String> coAuthorIds; // New field
  List<String> coAuthorNames; // Denormalized name field
  List<String> categories;
  List<String> tags;
  String language;
  bool isOriginal;
  bool isMature;
  bool isCompleted;
  int freeChapters;
  Map<String, dynamic> stats;
  DateTime publishedDate;
  DateTime cachedAt;
  DateTime? lastSyncedAt;

  CachedStory({
    required this.id,
    required this.title,
    required this.summary,
    required this.coverUrl,
    required this.authorId,
    required this.authorName,
    required this.coAuthorIds, // New field
    required this.coAuthorNames,
    required this.categories,
    required this.tags,
    required this.language,
    required this.isOriginal,
    required this.isMature,
    required this.isCompleted,
    required this.freeChapters,
    required this.stats,
    required this.publishedDate,
    required this.cachedAt,
    this.lastSyncedAt,
  });

  // Check if cache is stale (older than 30 minutes)
  bool isStale() {
    final now = DateTime.now();
    final age = now.difference(lastSyncedAt ?? cachedAt);
    return age.inMinutes > 30;
  }

  // Convert from Firestore DocumentSnapshot
  factory CachedStory.fromFirestore(Map<String, dynamic> data, String id) {
    // Sanitize stats map
    Map<String, dynamic> sanitizedStats =
        Map<String, dynamic>.from(data['stats'] ?? {});
    sanitizedStats.forEach((key, value) {
      if (value.runtimeType.toString() == 'Timestamp') {
        try {
          sanitizedStats[key] = (value as dynamic).toDate();
        } catch (e) {
          debugPrint('Error parsing stats timestamp: $e');
        }
      }
    });

    return CachedStory(
      id: id,
      title: data['title'] ?? '',
      summary: data['summary'] ?? '',
      coverUrl: data['coverUrl'] ?? '',
      authorId: data['authorId'] ?? '',
      authorName: data['authorName'] ?? '',
      coAuthorIds: CoAuthorHelper.parseCoAuthorIds(data),
      coAuthorNames: CoAuthorHelper.parseCoAuthorNamesList(data['coAuthorNames']),
      categories: List<String>.from(data['categories'] ?? []),
      tags: List<String>.from(data['tags'] ?? []),
      language: data['language'] ?? 'tr',
      isOriginal: data['isOriginal'] ?? false,
      isMature: data['isMature'] ?? false,
      isCompleted: data['isCompleted'] ?? false,
      freeChapters: data['freeChapters'] ?? 3,
      stats: sanitizedStats,
      publishedDate: data['publishedDate']?.toDate() ?? DateTime.now(),
      cachedAt: DateTime.now(),
      lastSyncedAt: DateTime.now(),
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'coverUrl': coverUrl,
      'authorId': authorId,
      'authorName': authorName,
      'coAuthorIds': coAuthorIds, // New field
      'coAuthorNames': coAuthorNames,
      'categories': categories,
      'tags': tags,
      'language': language,
      'isOriginal': isOriginal,
      'isMature': isMature,
      'isCompleted': isCompleted,
      'freeChapters': freeChapters,
      'stats': stats,
      'publishedDate': publishedDate.toIso8601String(),
      'cachedAt': cachedAt.toIso8601String(),
      'lastSyncedAt': lastSyncedAt?.toIso8601String(),
    };
  }

  // Batch convert from Firestore data list (Used for compute)
  static List<CachedStory> fromFirestoreList(List<Map<String, dynamic>> list) {
    return list.map((item) {
      final data = Map<String, dynamic>.from(item['data']);
      final id = item['id'] as String;
      return CachedStory.fromFirestore(data, id);
    }).toList();
  }
}
