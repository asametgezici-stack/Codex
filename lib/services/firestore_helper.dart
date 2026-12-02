import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class FirestoreHelper {
  static final Map<String, DateTime> _lastQueryRefresh = {};
  static final Map<String, DateTime> _lastDocRefresh = {};
  static final Map<String, Future<QuerySnapshot>> _inFlightQueries = {};
  static final Map<String, Future<DocumentSnapshot>> _inFlightDocs = {};

  /// Reads from Firestore local persistence cache first when available,
  /// and throttles background server refreshes by [refreshInterval] to
  /// prevent redundant reads on rapid screen rebuilds or re-navigation.
  static Future<QuerySnapshot> getSmartData(
    Query query, {
    Duration refreshInterval = const Duration(minutes: 10),
    bool forceRefresh = false,
  }) async {
    final key = query.parameters.toString();

    if (forceRefresh) {
      return _fetchQueryWithDedup(query, key);
    }

    try {
      final cacheResult =
          await query.get(const GetOptions(source: Source.cache));
      if (cacheResult.docs.isNotEmpty) {
        final lastRefresh = _lastQueryRefresh[key];
        final isStale = lastRefresh == null ||
            DateTime.now().difference(lastRefresh) >= refreshInterval;
        if (isStale) {
          _refreshInBackground(query, key);
        }
        return cacheResult;
      }
      return await _fetchQueryWithDedup(query, key);
    } catch (e) {
      debugPrint('FirestoreHelper cache read fallback for query: $e');
      try {
        return await _fetchQueryWithDedup(query, key);
      } catch (_) {
        return query.get();
      }
    }
  }

  static Future<QuerySnapshot> _fetchQueryWithDedup(
    Query query,
    String key,
  ) {
    final existing = _inFlightQueries[key];
    if (existing != null) return existing;

    final future = query.get(const GetOptions(source: Source.server)).then((res) {
      _lastQueryRefresh[key] = DateTime.now();
      return res;
    }).whenComplete(() {
      _inFlightQueries.remove(key);
    });

    _inFlightQueries[key] = future;
    return future;
  }

  /// Background refresh: fetch from server only if not already in flight.
  static void _refreshInBackground(Query query, String key) {
    if (_inFlightQueries.containsKey(key)) return;
    Future.microtask(() async {
      try {
        await _fetchQueryWithDedup(query, key);
      } catch (e) {
        debugPrint('FirestoreHelper background query refresh skipped: $e');
      }
    });
  }

  static Future<DocumentSnapshot> getSmartDoc(
    DocumentReference ref, {
    Duration refreshInterval = const Duration(minutes: 10),
    bool forceRefresh = false,
  }) async {
    final key = ref.path;

    if (forceRefresh) {
      return _fetchDocWithDedup(ref, key);
    }

    try {
      final cacheResult =
          await ref.get(const GetOptions(source: Source.cache));
      if (cacheResult.exists) {
        final lastRefresh = _lastDocRefresh[key];
        final isStale = lastRefresh == null ||
            DateTime.now().difference(lastRefresh) >= refreshInterval;
        if (isStale) {
          _refreshDocInBackground(ref, key);
        }
        return cacheResult;
      }
      return await _fetchDocWithDedup(ref, key);
    } catch (e) {
      debugPrint('FirestoreHelper cache read fallback for ${ref.path}: $e');
      try {
        return await _fetchDocWithDedup(ref, key);
      } catch (_) {
        return ref.get();
      }
    }
  }

  static Future<DocumentSnapshot> _fetchDocWithDedup(
    DocumentReference ref,
    String key,
  ) {
    final existing = _inFlightDocs[key];
    if (existing != null) return existing;

    final future = ref.get(const GetOptions(source: Source.server)).then((res) {
      _lastDocRefresh[key] = DateTime.now();
      return res;
    }).whenComplete(() {
      _inFlightDocs.remove(key);
    });

    _inFlightDocs[key] = future;
    return future;
  }

  static void _refreshDocInBackground(DocumentReference ref, String key) {
    if (_inFlightDocs.containsKey(key)) return;
    Future.microtask(() async {
      try {
        await _fetchDocWithDedup(ref, key);
      } catch (e) {
        debugPrint('FirestoreHelper background doc refresh skipped (${ref.path}): $e');
      }
    });
  }

  static List<String> generateKeywords(String text) {
    if (text.isEmpty) return [];

    final List<String> words = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s\u00C0-\u017F]+'), '')
        .split(' ');

    final List<String> keywords = [];

    for (final String word in words) {
      if (word.trim().isNotEmpty) {
        keywords.add(word.trim());
      }
    }

    return keywords;
  }
}
