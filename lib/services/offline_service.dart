import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart';

class OfflineService {
  static Box? _boxInstance;

  static Box? get _box {
    try {
      if (_boxInstance == null || !_boxInstance!.isOpen) {
        if (Hive.isBoxOpen('offline_stories')) {
          _boxInstance = Hive.box('offline_stories');
        }
      }
      return _boxInstance;
    } catch (e) {
      debugPrint('OfflineService box access error: $e');
      return null;
    }
  }

  static Future<Box?> _ensureBox() async {
    final existing = _box;
    if (existing != null) return existing;
    try {
      _boxInstance = await Hive.openBox('offline_stories');
      return _boxInstance;
    } catch (e) {
      debugPrint('OfflineService box open error: $e');
      return null;
    }
  }

  static Future<void> saveChapter({
    required String storyId,
    required String chapterId,
    required String title,
    required String content,
    required bool isLocked,
  }) async {
    final box = await _ensureBox();
    if (box == null) return;

    final key = "${storyId}_$chapterId";

    await box.put(key, {
      'title': title,
      'content': isLocked ? "LOCKED_CONTENT" : content,
      'isLocked': isLocked,
      'savedAt': DateTime.now().toIso8601String(),
    });
  }

  static Future<void> saveStoryMetadata({
    required String storyId,
    required String title,
    required String coverUrl,
    required String authorName,
  }) async {
    final box = await _ensureBox();
    if (box == null) return;

    final key = "meta_$storyId";
    await box.put(key, {
      'storyId': storyId,
      'title': title,
      'coverUrl': coverUrl,
      'authorName': authorName,
      'downloadedAt': DateTime.now().toIso8601String(),
    });
  }

  static List<Map<String, dynamic>> getAllDownloadedStories() {
    final box = _box;
    if (box == null) return [];

    final List<Map<String, dynamic>> stories = [];

    for (final key in box.keys) {
      if (key.toString().startsWith("meta_")) {
        final data = box.get(key);
        if (data is Map) {
          stories.add(Map<String, dynamic>.from(data));
        }
      }
    }
    stories.sort((a, b) {
      final bDate = b['downloadedAt']?.toString() ?? '';
      final aDate = a['downloadedAt']?.toString() ?? '';
      return bDate.compareTo(aDate);
    });
    return stories;
  }

  static Map<String, dynamic>? getChapter(String storyId, String chapterId) {
    final box = _box;
    if (box == null) return null;

    final key = "${storyId}_$chapterId";
    final data = box.get(key);
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return null;
  }

  static bool isStoryDownloaded(String storyId) {
    final box = _box;
    if (box == null) return false;
    return box.containsKey("meta_$storyId");
  }

  static bool isChapterDownloaded(String storyId, String chapterId) {
    final box = _box;
    if (box == null) return false;
    final key = "${storyId}_$chapterId";
    return box.containsKey(key);
  }

  static Future<void> deleteStory(String storyId) async {
    final box = await _ensureBox();
    if (box == null) return;

    final keysToDelete = box.keys
        .where((k) =>
            k.toString().startsWith("${storyId}_") ||
            k.toString() == "meta_$storyId")
        .toList();
    if (keysToDelete.isNotEmpty) {
      await box.deleteAll(keysToDelete);
    }
  }

  static int getEstimatedCacheBytes() {
    final box = _box;
    if (box == null) return 0;
    int totalChars = 0;
    for (final key in box.keys) {
      final val = box.get(key);
      if (val is Map) {
        totalChars += (val['content']?.toString().length ?? 0);
        totalChars += (val['title']?.toString().length ?? 0);
      }
    }
    return totalChars * 2;
  }

  static Future<void> clearAll() async {
    final box = await _ensureBox();
    if (box == null) return;
    await box.clear();
  }
}
