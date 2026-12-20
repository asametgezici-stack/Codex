import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Generic Hive cache service for all screens.
/// Stores serializable data (Map/List) as JSON strings with timestamps.
/// Provides instant UI from cache -> then background refresh from Firestore.
class HiveCacheService {
  static const String _boxName = 'screen_cache';
  static Box<String>? _box;

  /// Cache keys for each screen
  static const String keyProfile = 'profile_';
  static const String keyPublicProfile = 'public_profile_';
  static const String keyNotifications = 'notifications_';
  static const String keyChatList = 'chat_list_';
  static const String keyChatMessages = 'chat_messages_';
  static const String keyExplore = 'explore_';
  static const String keyStoryDetail = 'story_detail_';
  static const String keyStoryDashboard = 'story_dashboard_';
  static const String keyStoryEditor = 'story_editor_';
  static const String keyDiscussionFeed = 'discussion_feed_';
  static const String keyDiscussionDetail = 'discussion_detail_';

  static const String keyHome = 'home_';
  // Missing keys fixed
  static const String keyUserProfile = 'user_profile_';
  static const String keyAuthorStories = 'author_stories_';
  static const String keyChapterDraft = 'chapter_draft_'; // New key for drafts

  // --- Draft Management ---
  static Future<void> saveChapterDraft(String storyId, String? chapterId, Map<String, dynamic> data) async {
    final key = '$keyChapterDraft${storyId}_${chapterId ?? "new"}';
    await put(key, data);
  }

  static Future<Map<String, dynamic>?> getChapterDraft(String storyId, String? chapterId) async {
    final key = '$keyChapterDraft${storyId}_${chapterId ?? "new"}';
    // Get draft even if it's old (forever valid until deleted or overwritten)
    return get(key, maxAgeMinutes: 525600); // 1 year validity
  }

  static Future<void> deleteChapterDraft(String storyId, String? chapterId) async {
    final key = '$keyChapterDraft${storyId}_${chapterId ?? "new"}';
    await delete(key);
  }

  static Future<List<Map<String, dynamic>>> getAllDraftsForStory(String storyId) async {
    try {
      if (_box == null || !_box!.isOpen) await initialize();
      if (_box == null || !_box!.isOpen) return [];

      final prefix = '$keyChapterDraft${storyId}_';
      final List<Map<String, dynamic>> drafts = [];

      for (final key in _box!.keys) {
        if (key is String && key.startsWith(prefix)) {
          try {
            final raw = _box!.get(key);
            if (raw != null) {
              final decoded = jsonDecode(raw);
              if (decoded is Map) {
                final d = decoded['d'];
                if (d is Map) {
                  final data = Map<String, dynamic>.from(d);
                  final chapterIdPart = key.replaceFirst(prefix, '');
                  data['chapterId'] = chapterIdPart == 'new' ? null : chapterIdPart;
                  drafts.add(data);
                }
              }
            }
          } catch (e) {
            debugPrint('❌ Error parsing draft $key: $e');
          }
        }
      }
      
      // Sort by updatedAt descending
      drafts.sort((a, b) {
        final aTime = (a['updatedAt'] is num) ? a['updatedAt'] as num : 0;
        final bTime = (b['updatedAt'] is num) ? b['updatedAt'] as num : 0;
        return bTime.compareTo(aTime);
      });

      return drafts;
    } catch (e) {
      debugPrint('❌ Error in getAllDraftsForStory: $e');
      return [];
    }
  }

  static Future<void>? _initFuture;

  /// Initialize the cache box (called once at startup)
  static Future<void> initialize() async {
    if (_box != null && _box!.isOpen) return;
    _initFuture ??= _openCacheBox();
    await _initFuture;
  }

  static Future<void> _openCacheBox() async {
    try {
      if (_box != null && _box!.isOpen) return;
      _box = await Hive.openBox<String>(_boxName);
      debugPrint('📦 HiveCacheService initialized (${_box!.length} entries)');
      startAutoCleanup(); // Auto-cleanup expired data
    } catch (e) {
      debugPrint('❌ HiveCacheService init error: $e');
      _initFuture = null;
    }
  }

  /// Helper: Recursively sanitize map for JSON (handle Timestamps etc)
  static Map<String, dynamic> _sanitizeMapForJson(Map<String, dynamic> map) {
    final sanitized = Map<String, dynamic>.from(map);
    
    sanitized.forEach((key, value) {
      if (value is Timestamp) {
        // Handle Firestore Timestamp -> String (obfuscation-safe type check)
        sanitized[key] = value.toDate().toIso8601String();
      } else if (value is DateTime) {
        sanitized[key] = value.toIso8601String();
      } else if (value is Map) {
        sanitized[key] = _sanitizeMapForJson(Map<String, dynamic>.from(value));
      } else if (value is List) {
        sanitized[key] = value.map((e) {
          if (e is Map) return _sanitizeMapForJson(Map<String, dynamic>.from(e));
          if (e is Timestamp) return e.toDate().toIso8601String();
          if (e is DateTime) return e.toIso8601String();
          return e;
        }).toList();
      }
    });

    return sanitized;
  }

  /// Save data with a key (auto-timestamps)
  static Future<void> put(String key, Map<String, dynamic> data) async {
    try {
      if (_box == null || !_box!.isOpen) await initialize();
      
      // Sanitize data before caching (fix Timestamp error)
      final cleanData = _sanitizeMapForJson(data);

      final wrapper = {
        'ts': DateTime.now().millisecondsSinceEpoch,
        'd': cleanData,
      };
      await _box!.put(key, jsonEncode(wrapper));
    } catch (e) {
      debugPrint('❌ Cache put error ($key): $e');
    }
  }

  /// Save a list of maps
  static Future<void> putList(String key, List<Map<String, dynamic>> data) async {
    try {
      if (_box == null || !_box!.isOpen) await initialize();
      
      // Sanitize list data
      final cleanList = data.map((e) => _sanitizeMapForJson(e)).toList();

      final wrapper = {
        'ts': DateTime.now().millisecondsSinceEpoch,
        'd': cleanList,
      };
      await _box!.put(key, jsonEncode(wrapper));
    } catch (e) {
      debugPrint('❌ Cache putList error ($key): $e');
    }
  }

  /// Get cached data (returns null if not found)
  /// Always returns data for instant UI, adds '_isStale' flag so caller can refresh in background
  static Map<String, dynamic>? get(String key, {int maxAgeMinutes = 30}) {
    try {
      if (_box == null || !_box!.isOpen) return null;
      final raw = _box!.get(key);
      if (raw == null) return null;

      final wrapper = jsonDecode(raw) as Map<String, dynamic>;
      final ts = wrapper['ts'] as int;
      final age = DateTime.now().millisecondsSinceEpoch - ts;
      final isStale = age > maxAgeMinutes * 60 * 1000;

      final data = wrapper['d'] as Map<String, dynamic>?;
      if (data != null) {
        // Inject stale flag so caller knows whether to background-refresh
        data['_isStale'] = isStale;
      }
      return data;
    } catch (e) {
      debugPrint('❌ Cache get error ($key): $e');
      return null;
    }
  }

  /// Get cached list of maps
  /// Returns data even if stale (for instant UI). Use isFresh() to check freshness.
  static List<Map<String, dynamic>>? getList(String key, {int maxAgeMinutes = 30}) {
    try {
      if (_box == null || !_box!.isOpen) return null;
      final raw = _box!.get(key);
      if (raw == null) return null;

      final wrapper = jsonDecode(raw) as Map<String, dynamic>;
      final ts = wrapper['ts'] as int;
      final age = DateTime.now().millisecondsSinceEpoch - ts;

      // If data is too old (beyond 2x maxAge), discard it entirely
      if (age > maxAgeMinutes * 2 * 60 * 1000) {
        return null;
      }

      final data = wrapper['d'];
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e as Map)).toList();
      }
      return null;
    } catch (e) {
      debugPrint('❌ Cache getList error ($key): $e');
      return null;
    }
  }

  /// Check if data is still fresh
  static bool isFresh(String key, {int maxAgeMinutes = 5}) {
    try {
      if (_box == null || !_box!.isOpen) return false;
      final raw = _box!.get(key);
      if (raw == null) return false;

      final wrapper = jsonDecode(raw) as Map<String, dynamic>;
      final ts = wrapper['ts'] as int;
      final age = DateTime.now().millisecondsSinceEpoch - ts;
      return age < maxAgeMinutes * 60 * 1000;
    } catch (e) {
      return false;
    }
  }

  /// Delete specific key
  static Future<void> delete(String key) async {
    try {
      await _box?.delete(key);
    } catch (e) {
      debugPrint('❌ Cache delete error ($key): $e');
    }
  }

  /// Delete all keys matching a prefix
  static Future<void> deleteByPrefix(String prefix) async {
    try {
      if (_box == null || !_box!.isOpen) return;
      final keysToDelete = _box!.keys
          .where((key) => key.toString().startsWith(prefix))
          .toList();
      if (keysToDelete.isNotEmpty) {
        await _box!.deleteAll(keysToDelete);
      }
    } catch (e) {
      debugPrint('❌ Cache deleteByPrefix error ($prefix): $e');
    }
  }

  /// Clear all cache
  static Future<void> clearAll() async {
    try {
      await _box?.clear();
      debugPrint('🗑️ HiveCacheService cleared');
    } catch (e) {
      debugPrint('❌ Cache clearAll error: $e');
    }
  }

  /// Clear all screen caches while preserving local unsaved author chapter drafts.
  static Future<void> clearNonDraftCache() async {
    try {
      if (_box == null || !_box!.isOpen) await initialize();
      if (_box == null || !_box!.isOpen) return;
      final keysToDelete = _box!.keys
          .where((k) => !k.toString().startsWith(keyChapterDraft))
          .toList();
      if (keysToDelete.isNotEmpty) {
        await _box!.deleteAll(keysToDelete);
      }
      debugPrint('🗑️ HiveCacheService cleared ${keysToDelete.length} non-draft entries');
    } catch (e) {
      debugPrint('❌ Cache clearNonDraftCache error: $e');
    }
  }

  /// Estimate total byte size of non-draft cached entries.
  static int getEstimatedCacheBytes() {
    try {
      if (_box == null || !_box!.isOpen) return 0;
      int totalBytes = 0;
      for (final key in _box!.keys) {
        if (key.toString().startsWith(keyChapterDraft)) continue;
        final raw = _box!.get(key);
        if (raw != null) totalBytes += raw.length * 2;
      }
      return totalBytes;
    } catch (_) {
      return 0;
    }
  }

  /// Get cache stats
  static Map<String, dynamic> getStats() {
    return {
      'totalEntries': _box?.length ?? 0,
      'isOpen': _box?.isOpen ?? false,
    };

  }

  /// Cleanup expired cache entries (older than maxAgeDays).
  /// Never removes [keyChapterDraft] entries during short-window sweeps,
  /// and yields between batches so UI frames remain responsive.
  static Future<void> startAutoCleanup({int maxAgeDays = 7}) async {
    // Run in background with delay to not affect startup performance
    Future.delayed(const Duration(seconds: 10), () async {
      try {
        if (_box == null || !_box!.isOpen) return;

        final keysToDelete = <String>[];
        final now = DateTime.now().millisecondsSinceEpoch;
        final maxAgeMs = maxAgeDays * 24 * 60 * 60 * 1000;
        const draftMaxAgeMs = 365 * 24 * 60 * 60 * 1000;
        final allKeys = List<dynamic>.from(_box!.keys);

        for (var i = 0; i < allKeys.length; i++) {
          final key = allKeys[i];
          final keyStr = key.toString();
          try {
            final raw = _box!.get(key);
            if (raw != null) {
              final wrapper = jsonDecode(raw) as Map<String, dynamic>;
              final ts = (wrapper['ts'] as num).toInt();
              final thresholdMs =
                  keyStr.startsWith(keyChapterDraft) ? draftMaxAgeMs : maxAgeMs;
              if (now - ts > thresholdMs) {
                keysToDelete.add(keyStr);
              }
            }
          } catch (_) {
            // Preserve valid drafts if only metadata is unusual? No, unreadable JSON cannot be parsed.
            keysToDelete.add(keyStr);
          }

          if ((i + 1) % 20 == 0) {
            await Future<void>.delayed(Duration.zero);
            if (_box == null || !_box!.isOpen) return;
          }
        }

        if (keysToDelete.isNotEmpty && _box != null && _box!.isOpen) {
          await _box!.deleteAll(keysToDelete);
          debugPrint('🧹 HiveCacheService: Auto-cleaned ${keysToDelete.length} expired entries');
        }
      } catch (e) {
        debugPrint('❌ Auto cleanup error: $e');
      }
    });
  }
}
