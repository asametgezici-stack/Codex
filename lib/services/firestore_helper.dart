import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreHelper {
  /// Tries server first, falls back to Firestore's own cache.
  /// Firestore SDK already caches documents locally — this leverages that
  /// for offline-first behavior across all home screen providers.
  static Future<QuerySnapshot> getSmartData(Query query) async {
    try {
      // First try cache for instant response
      final cacheResult = await query.get(const GetOptions(source: Source.cache));
      if (cacheResult.docs.isNotEmpty) {
        // Return cache immediately, then trigger background refresh
        _refreshInBackground(query);
        return cacheResult;
      }
      // Cache empty → fetch from server
      return await query.get(const GetOptions(source: Source.server));
    } catch (_) {
      try {
        return await query.get(const GetOptions(source: Source.server));
      } catch (_) {
        return await query.get();
      }
    }
  }

  /// Background refresh: fetch from server to update Firestore's local cache
  /// Next time getSmartData is called, it gets fresh data from local cache
  static void _refreshInBackground(Query query) {
    Future.microtask(() async {
      try {
        await query.get(const GetOptions(source: Source.server));
      } catch (_) {
        // Silent — background refresh, no UI impact
      }
    });
  }

  static Future<DocumentSnapshot> getSmartDoc(DocumentReference ref) async {
    try {
      // Try cache first for instant UI
      final cacheResult = await ref.get(const GetOptions(source: Source.cache));
      if (cacheResult.exists) {
        _refreshDocInBackground(ref);
        return cacheResult;
      }
      return await ref.get(const GetOptions(source: Source.server));
    } catch (_) {
      try {
        return await ref.get(const GetOptions(source: Source.server));
      } catch (_) {
        return await ref.get();
      }
    }
  }

  static void _refreshDocInBackground(DocumentReference ref) {
    Future.microtask(() async {
      try {
        await ref.get(const GetOptions(source: Source.server));
      } catch (_) {}
    });
  }

  static List<String> generateKeywords(String text) {
    if (text.isEmpty) return [];

    List<String> words = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s\u00C0-\u017F]+'), '')
        .split(' ');

    List<String> keywords = [];

    for (String word in words) {
      if (word.trim().isNotEmpty) {
        keywords.add(word.trim());
      }
    }

    return keywords;
  }
}
