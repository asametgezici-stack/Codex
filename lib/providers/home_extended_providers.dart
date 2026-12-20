import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/firestore_helper.dart';
import '../services/hive_cache_service.dart';
import 'home_provider.dart';

/// Represents an auto-generated populated genre shelf on Mobile Home.
class MobileCategoryShelf {
  final String category;
  final int count;
  final List<Map<String, dynamic>> stories;

  const MobileCategoryShelf({
    required this.category,
    required this.count,
    required this.stories,
  });
}

Map<String, dynamic> _normalizeStoryMap(
  String docId,
  Map<String, dynamic> raw,
) {
  final map = Map<String, dynamic>.from(raw);
  map['_id'] = docId;
  map['id'] = docId;
  for (final k in ['publishedDate', 'createdAt', 'updatedAt', 'lastChapterAt']) {
    final v = map[k];
    if (v is Timestamp) {
      map[k] = v.toDate().toIso8601String();
    } else if (v is int) {
      map[k] = DateTime.fromMillisecondsSinceEpoch(v).toIso8601String();
    }
  }
  return map;
}

bool _isMatureStory(Map<String, dynamic> data) {
  if (data['isMature'] == true) return true;
  final cats = (data['categories'] as List?)?.map((e) => e.toString()) ?? [];
  return cats.contains('Yetişkin');
}

List<Map<String, dynamic>> _extractFeedList(
  Map<String, dynamic>? feedDoc,
  String key, {
  int limit = 20,
}) {
  if (feedDoc == null) return const [];
  final raw = feedDoc[key];
  if (raw is! List) return const [];
  final out = <Map<String, dynamic>>[];
  final seen = <String>{};
  for (final item in raw) {
    if (item is! Map) continue;
    final map = Map<String, dynamic>.from(item);
    final id = (map['_id'] ?? map['id'] ?? '').toString();
    if (id.isEmpty || seen.contains(id) || _isMatureStory(map)) continue;
    seen.add(id);
    out.add(_normalizeStoryMap(id, map));
    if (out.length >= limit) break;
  }
  return out;
}

Future<Map<String, dynamic>?> _fetchHomeFeedDoc(String lang) async {
  final cacheKey = '${HiveCacheService.keyHome}aggregated_$lang';
  final cached = HiveCacheService.get(cacheKey, maxAgeMinutes: 3);
  if (cached != null && cached['_isStale'] != true) {
    return cached;
  }
  try {
    final doc = await FirestoreHelper.getSmartDoc(
      FirebaseFirestore.instance.collection('app_config').doc('home_feed_$lang'),
      refreshInterval: const Duration(minutes: 2),
    );
    if (doc.exists && doc.data() != null) {
      final data = Map<String, dynamic>.from(doc.data()! as Map);
      await HiveCacheService.put(cacheKey, data);
      return data;
    }
  } catch (e) {
    debugPrint('home_extended_providers feed fetch error ($lang): $e');
  }
  return cached;
}

/// Freshly Updated / Newly Published stories (up to 20)
final homeLatestStoriesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final fromFeed = _extractFeedList(feedDoc, 'latest', limit: 20);
  if (fromFeed.length >= 6) return fromFeed;

  try {
    final snap = await FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .orderBy('publishedDate', descending: true)
        .limit(24)
        .get();
    final merged = <Map<String, dynamic>>[...fromFeed];
    final seen = merged.map((e) => e['_id'].toString()).toSet();
    for (final d in snap.docs) {
      if (seen.contains(d.id)) continue;
      final m = _normalizeStoryMap(d.id, d.data());
      if (_isMatureStory(m)) continue;
      seen.add(d.id);
      merged.add(m);
      if (merged.length >= 20) break;
    }
    return merged;
  } catch (e) {
    debugPrint('homeLatestStoriesProvider fallback error: $e');
    return fromFeed;
  }
});

/// Audio Stories Studio shelf (up to 18)
final homeAudioStoriesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final fromFeed = _extractFeedList(feedDoc, 'audioStories', limit: 18);
  if (fromFeed.length >= 6) return fromFeed;

  try {
    final snap = await FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('hasAudio', isEqualTo: true)
        .limit(20)
        .get();
    final merged = <Map<String, dynamic>>[...fromFeed];
    final seen = merged.map((e) => e['_id'].toString()).toSet();
    for (final d in snap.docs) {
      if (seen.contains(d.id)) continue;
      final m = _normalizeStoryMap(d.id, d.data());
      if (_isMatureStory(m)) continue;
      seen.add(d.id);
      merged.add(m);
    }
    return merged;
  } catch (e) {
    debugPrint('homeAudioStoriesProvider fallback error: $e');
    return fromFeed;
  }
});

/// Interactive Branching Stories shelf (up to 18)
final homeInteractiveStoriesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final fromFeed = _extractFeedList(feedDoc, 'interactiveStories', limit: 18);
  if (fromFeed.length >= 6) return fromFeed;

  try {
    final snap = await FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .where('storyFormat', isEqualTo: 'interactive')
        .limit(20)
        .get();
    final merged = <Map<String, dynamic>>[...fromFeed];
    final seen = merged.map((e) => e['_id'].toString()).toSet();
    for (final d in snap.docs) {
      if (seen.contains(d.id)) continue;
      final m = _normalizeStoryMap(d.id, d.data());
      if (_isMatureStory(m)) continue;
      seen.add(d.id);
      merged.add(m);
    }
    return merged;
  } catch (e) {
    debugPrint('homeInteractiveStoriesProvider fallback error: $e');
    return fromFeed;
  }
});

/// Quick Reads / Finish in One Sitting shelf (up to 18)
final homeShortReadsProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final fromFeed = _extractFeedList(feedDoc, 'shortReads', limit: 18);
  if (fromFeed.length >= 4) return fromFeed;

  final catalog = await ref.watch(homeCatalogInitialProvider.future);
  return catalog.where((m) {
    final stats = m['stats'] as Map<String, dynamic>? ?? {};
    final chapters =
        (stats['chapters'] as num?)?.toInt() ?? (m['chapterCount'] as num?)?.toInt() ?? 0;
    final words =
        (stats['totalWords'] as num?)?.toInt() ?? (m['totalWords'] as num?)?.toInt() ?? 0;
    return (words > 0 && words < 12000) || (chapters > 0 && chapters <= 10);
  }).take(18).toList();
});

/// Initial broad published catalog pool (up to 50 stories) for bottom Explorer Grid
/// and fallback category derivation.
final homeCatalogInitialProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final merged = <Map<String, dynamic>>[];
  final seen = <String>{};

  for (final key in [
    'popular',
    'trendingNow',
    'latest',
    'liked',
    'completed',
    'originals',
    'risingStars',
    'hiddenGems',
  ]) {
    for (final item in _extractFeedList(feedDoc, key, limit: 24)) {
      final id = item['_id'].toString();
      if (seen.contains(id)) continue;
      seen.add(id);
      merged.add(item);
    }
  }

  if (merged.length < 30) {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(50)
          .get();
      for (final d in snap.docs) {
        if (seen.contains(d.id)) continue;
        final m = _normalizeStoryMap(d.id, d.data());
        if (_isMatureStory(m)) continue;
        seen.add(d.id);
        merged.add(m);
      }
    } catch (e) {
      debugPrint('homeCatalogInitialProvider fallback error: $e');
    }
  }
  return merged.take(60).toList();
});

/// Book of the Week — full-width editorial magazine spotlight
final homeBookOfTheWeekProvider =
    FutureProvider<Map<String, dynamic>?>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final rawBow = feedDoc?['bookOfTheWeek'];
  if (rawBow is Map) {
    final m = Map<String, dynamic>.from(rawBow);
    final id = (m['_id'] ?? m['id'] ?? '').toString();
    if (id.isNotEmpty && !_isMatureStory(m)) {
      return _normalizeStoryMap(id, m);
    }
  }
  final catalog = await ref.watch(homeCatalogInitialProvider.future);
  if (catalog.isEmpty) return null;
  final candidates = catalog.where((m) {
    final cover = (m['coverUrl'] ?? '').toString().trim();
    final summary = (m['summary'] ?? m['synopsis'] ?? '').toString().trim();
    return cover.isNotEmpty && summary.length >= 25;
  }).toList();
  final pool = candidates.isNotEmpty ? candidates : catalog;
  final weekIndex =
      DateTime.now().toUtc().millisecondsSinceEpoch ~/ (7 * 86400000);
  // Offset by 1 so it stays distinct from top Hero #1 when multiple books exist
  final idx = pool.length > 1 ? ((weekIndex + 1) % pool.length) : 0;
  return pool[idx];
});

/// Auto-generated Top 3 Populated Genre Shelves
final homeCategoryShelvesProvider =
    FutureProvider<List<MobileCategoryShelf>>((ref) async {
  final lang = await ref.watch(contentLanguageProvider.future);
  final feedDoc = await _fetchHomeFeedDoc(lang);
  final shelves = <MobileCategoryShelf>[];
  final rawShelves = feedDoc?['categoryShelves'];
  if (rawShelves is List) {
    for (final entry in rawShelves) {
      if (entry is! Map) continue;
      final cat = (entry['category'] ?? '').toString().trim();
      if (cat.isEmpty || cat == 'Yetişkin') continue;
      final rawList = entry['stories'];
      if (rawList is! List) continue;
      final stories = <Map<String, dynamic>>[];
      for (final s in rawList) {
        if (s is! Map) continue;
        final m = Map<String, dynamic>.from(s);
        final id = (m['_id'] ?? m['id'] ?? '').toString();
        if (id.isEmpty || _isMatureStory(m)) continue;
        stories.add(_normalizeStoryMap(id, m));
      }
      if (stories.length >= 3) {
        shelves.add(MobileCategoryShelf(
          category: cat,
          count: (entry['count'] as num?)?.toInt() ?? stories.length,
          stories: stories.take(14).toList(),
        ));
      }
    }
  }
  if (shelves.length >= 3) return shelves.take(3).toList();

  final existingCats = shelves.map((e) => e.category).toSet();
  final catalog = await ref.watch(homeCatalogInitialProvider.future);
  final byCat = <String, List<Map<String, dynamic>>>{};
  for (final story in catalog) {
    final cats = (story['categories'] as List?)?.map((e) => e.toString()).toList() ?? [];
    final primary = cats.isNotEmpty
        ? cats.first.trim()
        : (story['category'] ?? '').toString().trim();
    if (primary.isEmpty || primary == 'Yetişkin' || existingCats.contains(primary)) {
      continue;
    }
    byCat.putIfAbsent(primary, () => []).add(story);
  }
  final sortedEntries = byCat.entries.where((e) => e.value.length >= 3).toList()
    ..sort((a, b) => b.value.length.compareTo(a.value.length));
  for (final e in sortedEntries.take(3 - shelves.length)) {
    shelves.add(MobileCategoryShelf(
      category: e.key,
      count: e.value.length,
      stories: e.value.take(14).toList(),
    ));
  }
  return shelves.take(3).toList();
});

/// Live Cody's Visual Quote Cards (9:16 mini-reels strip)
final homeTeasersProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  try {
    final snap = await FirebaseFirestore.instance
        .collection('story_teasers')
        .orderBy('createdAt', descending: true)
        .limit(12)
        .get();
    return snap.docs.map((d) {
      final m = Map<String, dynamic>.from(d.data());
      m['_id'] = d.id;
      return m;
    }).where((m) {
      if (m['moderationHidden'] == true) return false;
      final q = (m['teaserText'] ?? m['quoteText'] ?? m['text'] ?? '')
          .toString()
          .trim();
      return q.isNotEmpty;
    }).toList();
  } catch (e) {
    debugPrint('homeTeasersProvider error: $e');
    return const [];
  }
});
