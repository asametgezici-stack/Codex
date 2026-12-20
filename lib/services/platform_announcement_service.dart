import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'hive_cache_service.dart';
import 'popup_announcement_service.dart';

/// Official platform update, changelog, feature release, or news entry
/// published by admins in `platform_announcements`, localized across all 60
/// supported languages.
class PlatformAnnouncement {
  final String id;
  final String title;
  final String body;
  final String sourceLang;
  final String category; // 'update' | 'feature' | 'news' | 'maintenance'
  final String? versionTag;
  final String? imageUrl;
  final String? actionUrl;
  final String? actionLabel;
  final Map<String, String> titles;
  final Map<String, String> bodies;
  final Map<String, String> actionLabels;
  final bool isPublished;
  final bool isPinned;
  final bool sendPush;
  final DateTime? pushSentAt;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? authorName;

  const PlatformAnnouncement({
    required this.id,
    required this.title,
    required this.body,
    this.sourceLang = 'tr',
    this.category = 'update',
    this.versionTag,
    this.imageUrl,
    this.actionUrl,
    this.actionLabel,
    this.titles = const {},
    this.bodies = const {},
    this.actionLabels = const {},
    this.isPublished = true,
    this.isPinned = false,
    this.sendPush = false,
    this.pushSentAt,
    required this.createdAt,
    this.updatedAt,
    this.authorName,
  });

  bool hasDirectTranslation(String langCode) {
    final norm = _normalizeLang(langCode);
    final t = titles[norm];
    final b = bodies[norm];
    return (t != null && t.trim().isNotEmpty) &&
        (b != null && b.trim().isNotEmpty);
  }

  String resolveTitle(String langCode, [List<String>? preferredLangs]) {
    for (final code in _candidateLangs(langCode, preferredLangs)) {
      final value = titles[code];
      if (value != null && value.trim().isNotEmpty) return value.trim();
    }
    return title;
  }

  String resolveBody(String langCode, [List<String>? preferredLangs]) {
    for (final code in _candidateLangs(langCode, preferredLangs)) {
      final value = bodies[code];
      if (value != null && value.trim().isNotEmpty) return value.trim();
    }
    return body;
  }

  String? resolveActionLabel(String langCode, [List<String>? preferredLangs]) {
    for (final code in _candidateLangs(langCode, preferredLangs)) {
      final value = actionLabels[code];
      if (value != null && value.trim().isNotEmpty) return value.trim();
    }
    if (actionLabel != null && actionLabel!.trim().isNotEmpty) {
      return actionLabel!.trim();
    }
    return null;
  }

  static String _normalizeLang(String raw) {
    return raw.trim().toLowerCase().split(RegExp(r'[-_]')).first;
  }

  List<String> _candidateLangs(String langCode, List<String>? preferredLangs) {
    final result = <String>[];
    void add(String raw) {
      final norm = _normalizeLang(raw);
      if (norm.isNotEmpty && !result.contains(norm)) result.add(norm);
    }

    add(langCode);
    if (preferredLangs != null) {
      for (final p in preferredLangs) {
        add(p);
      }
    }
    add('en');
    add(sourceLang);
    add('tr');
    return result;
  }

  factory PlatformAnnouncement.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    DateTime created = DateTime.now();
    if (data['createdAt'] is Timestamp) {
      created = (data['createdAt'] as Timestamp).toDate();
    }

    DateTime? updated;
    if (data['updatedAt'] is Timestamp) {
      updated = (data['updatedAt'] as Timestamp).toDate();
    }

    DateTime? pushSent;
    if (data['pushSentAt'] is Timestamp) {
      pushSent = (data['pushSentAt'] as Timestamp).toDate();
    }

    Map<String, String> readMap(dynamic raw) {
      final out = <String, String>{};
      if (raw is Map) {
        raw.forEach((k, v) {
          if (v != null && v.toString().trim().isNotEmpty) {
            out[k.toString().toLowerCase()] = v.toString();
          }
        });
      }
      return out;
    }

    final rawCat = (data['category'] ?? 'update').toString().trim().toLowerCase();
    final validCategory = const {'update', 'feature', 'news', 'maintenance'}
            .contains(rawCat)
        ? rawCat
        : 'update';

    return PlatformAnnouncement(
      id: doc.id,
      title: (data['title'] ?? '').toString(),
      body: (data['body'] ?? '').toString(),
      sourceLang: (data['sourceLang'] ?? 'tr').toString().trim().toLowerCase(),
      category: validCategory,
      versionTag: (data['versionTag']?.toString().trim().isNotEmpty ?? false)
          ? data['versionTag'].toString().trim()
          : null,
      imageUrl: (data['imageUrl']?.toString().trim().isNotEmpty ?? false)
          ? data['imageUrl'].toString().trim()
          : null,
      actionUrl: (data['actionUrl']?.toString().trim().isNotEmpty ?? false)
          ? data['actionUrl'].toString().trim()
          : null,
      actionLabel: (data['actionLabel']?.toString().trim().isNotEmpty ?? false)
          ? data['actionLabel'].toString().trim()
          : null,
      titles: readMap(data['titles']),
      bodies: readMap(data['bodies']),
      actionLabels: readMap(data['actionLabels']),
      isPublished: data['isPublished'] != false,
      isPinned: data['isPinned'] == true,
      sendPush: data['sendPush'] == true,
      pushSentAt: pushSent,
      createdAt: created,
      updatedAt: updated,
      authorName: data['authorName']?.toString(),
    );
  }

  Map<String, dynamic> toCreateMap() {
    return {
      'title': title.trim(),
      'body': body.trim(),
      'sourceLang': sourceLang,
      'category': category,
      'versionTag': versionTag?.trim().isNotEmpty == true ? versionTag!.trim() : null,
      'imageUrl': imageUrl?.trim().isNotEmpty == true ? imageUrl!.trim() : null,
      'actionUrl': actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null,
      'actionLabel': actionLabel?.trim().isNotEmpty == true ? actionLabel!.trim() : null,
      'titles': titles,
      'bodies': bodies,
      'actionLabels': actionLabels,
      'isPublished': isPublished,
      'isPinned': isPinned,
      'sendPush': sendPush,
      'authorName': authorName ?? 'Codex',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}

class PlatformAnnouncementService {
  static final PlatformAnnouncementService instance =
      PlatformAnnouncementService._();
  PlatformAnnouncementService._();

  static const String _collectionName = 'platform_announcements';
  static const String _lastSeenHiveKey = 'platform_announcements_last_seen_ms';
  static const Duration _cacheTtl = Duration(minutes: 15);

  /// Live unread count listened to by the top-right drawer button and drawer row.
  static final ValueNotifier<int> unreadCountNotifier = ValueNotifier<int>(0);

  static List<PlatformAnnouncement>? _cachedPublished;
  static DateTime? _cachedAt;
  static Future<List<PlatformAnnouncement>>? _inFlight;
  static int? _lastSeenMsCache;

  /// Runtime fallback translation cache for any item missing a device language.
  static final Map<String, ({String title, String body, String? actionLabel})>
      _runtimeTranslations = {};

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  int getLastSeenMs() {
    if (_lastSeenMsCache != null) return _lastSeenMsCache!;
    try {
      final raw = HiveCacheService.get(
        _lastSeenHiveKey,
        maxAgeMinutes: 525600,
      );
      if (raw != null && raw['ms'] is num) {
        final ms = (raw['ms'] as num).toInt();
        _lastSeenMsCache = ms;
        return ms;
      }
    } catch (_) {}
    return 0;
  }

  bool isUnread(PlatformAnnouncement item, {int? baselineMs}) {
    final seen = baselineMs ?? getLastSeenMs();
    return item.createdAt.millisecondsSinceEpoch > seen;
  }

  void _recomputeUnread(List<PlatformAnnouncement> items) {
    final seen = getLastSeenMs();
    final count = items
        .where((item) => item.createdAt.millisecondsSinceEpoch > seen)
        .length;
    if (unreadCountNotifier.value != count) {
      unreadCountNotifier.value = count;
    }
  }

  Future<void> markAllAsRead([List<PlatformAnnouncement>? items]) async {
    int latestMs = DateTime.now().millisecondsSinceEpoch;
    final list = items ?? _cachedPublished ?? const <PlatformAnnouncement>[];
    for (final item in list) {
      final ms = item.createdAt.millisecondsSinceEpoch;
      if (ms > latestMs) latestMs = ms;
    }
    _lastSeenMsCache = latestMs;
    unreadCountNotifier.value = 0;
    try {
      await HiveCacheService.put(_lastSeenHiveKey, {'ms': latestMs});
    } catch (e) {
      debugPrint('PlatformAnnouncement markAllAsRead error: $e');
    }
  }

  static void invalidateCache() {
    _cachedPublished = null;
    _cachedAt = null;
    _inFlight = null;
  }

  /// Fetches published platform announcements with a 15-minute TTL cache +
  /// singleflight deduplication so opening the drawer or screen stays cost-safe.
  Future<List<PlatformAnnouncement>> getPublishedAnnouncements({
    bool forceRefresh = false,
  }) {
    final now = DateTime.now();
    if (!forceRefresh &&
        _cachedPublished != null &&
        _cachedAt != null &&
        now.difference(_cachedAt!) < _cacheTtl) {
      _recomputeUnread(_cachedPublished!);
      return Future.value(_cachedPublished!);
    }
    if (!forceRefresh && _inFlight != null) {
      return _inFlight!;
    }

    final future = () async {
      try {
        final snap = await _firestore
            .collection(_collectionName)
            .where('isPublished', isEqualTo: true)
            .orderBy('createdAt', descending: true)
            .limit(25)
            .get()
            .timeout(const Duration(seconds: 10));

        final items = snap.docs
            .map((doc) => PlatformAnnouncement.fromFirestore(doc))
            .toList();

        // Pinned announcements appear at the top, followed by newest first.
        items.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return b.createdAt.compareTo(a.createdAt);
        });

        _cachedPublished = items;
        _cachedAt = DateTime.now();
        _recomputeUnread(items);
        return items;
      } catch (e) {
        debugPrint('PlatformAnnouncement fetch error: $e');
        return _cachedPublished ?? const <PlatformAnnouncement>[];
      } finally {
        _inFlight = null;
      }
    }();

    _inFlight = future;
    return future;
  }

  /// Lightweight unread badge refresh (served from 15-min cache when warm).
  Future<int> refreshUnreadCount({bool forceRefresh = false}) async {
    final items = await getPublishedAnnouncements(forceRefresh: forceRefresh);
    _recomputeUnread(items);
    return unreadCountNotifier.value;
  }

  /// Resolves localized content for [item] in [langCode]. If the Firestore
  /// document is missing [langCode] (e.g. created before translation completed),
  /// translates it on-device and caches the result for the session.
  Future<({String title, String body, String? actionLabel, bool autoTranslated})>
      resolveLocalizedContent(
    PlatformAnnouncement item,
    String langCode,
    List<String> preferredLangs,
  ) async {
    final cleanLang =
        langCode.trim().toLowerCase().split(RegExp(r'[-_]')).first;

    if (item.hasDirectTranslation(cleanLang) || cleanLang == item.sourceLang) {
      return (
        title: item.resolveTitle(cleanLang, preferredLangs),
        body: item.resolveBody(cleanLang, preferredLangs),
        actionLabel: item.resolveActionLabel(cleanLang, preferredLangs),
        autoTranslated: cleanLang != item.sourceLang,
      );
    }

    final cacheKey = '${item.id}:$cleanLang';
    final cached = _runtimeTranslations[cacheKey];
    if (cached != null) {
      return (
        title: cached.title,
        body: cached.body,
        actionLabel: cached.actionLabel,
        autoTranslated: true,
      );
    }

    try {
      final baseTitle = item.resolveTitle(item.sourceLang);
      final baseBody = item.resolveBody(item.sourceLang);
      final baseAction = item.resolveActionLabel(item.sourceLang);

      final translatedTitle =
          await PopupAnnouncementService.translateText(baseTitle, cleanLang);
      final translatedBody =
          await PopupAnnouncementService.translateText(baseBody, cleanLang);
      final translatedAction =
          (baseAction != null && baseAction.isNotEmpty)
              ? await PopupAnnouncementService.translateText(
                  baseAction, cleanLang)
              : null;

      _runtimeTranslations[cacheKey] = (
        title: translatedTitle,
        body: translatedBody,
        actionLabel: translatedAction,
      );
      return (
        title: translatedTitle,
        body: translatedBody,
        actionLabel: translatedAction,
        autoTranslated: true,
      );
    } catch (_) {
      return (
        title: item.resolveTitle(cleanLang, preferredLangs),
        body: item.resolveBody(cleanLang, preferredLangs),
        actionLabel: item.resolveActionLabel(cleanLang, preferredLangs),
        autoTranslated: false,
      );
    }
  }

  /// Admin stream listing latest 50 announcements (published + drafts).
  Stream<List<PlatformAnnouncement>> getAdminAnnouncementsStream() {
    return _firestore
        .collection(_collectionName)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => PlatformAnnouncement.fromFirestore(doc))
            .toList());
  }

  /// Creates an announcement, automatically translating to all 60 supported
  /// languages, and optionally triggers the localized FCM topic broadcast.
  Future<({String id, bool pushDispatched, int pushTopics})>
      publishAnnouncement({
    required String title,
    required String body,
    String sourceLang = 'tr',
    String category = 'update',
    String? versionTag,
    String? imageUrl,
    String? actionUrl,
    String? actionLabel,
    bool isPublished = true,
    bool isPinned = false,
    bool sendPush = false,
    Map<String, String>? preTranslatedTitles,
    Map<String, String>? preTranslatedBodies,
    Map<String, String>? preTranslatedActionLabels,
    void Function(int completed, int total)? onTranslateProgress,
  }) async {
    Map<String, String> titles = Map<String, String>.from(
      preTranslatedTitles ?? const {},
    );
    Map<String, String> bodies = Map<String, String>.from(
      preTranslatedBodies ?? const {},
    );
    Map<String, String> actionLabels = Map<String, String>.from(
      preTranslatedActionLabels ?? const {},
    );

    titles[sourceLang] = title.trim();
    bodies[sourceLang] = body.trim();
    if (actionLabel != null && actionLabel.trim().isNotEmpty) {
      actionLabels[sourceLang] = actionLabel.trim();
    }

    // Automatically translate into all 60 supported languages if not already populated.
    if (titles.length < 50 || bodies.length < 50) {
      final translated =
          await PopupAnnouncementService.autoTranslateAllLanguages(
        title: title.trim(),
        message: body.trim(),
        actionButtonText: actionLabel?.trim(),
        sourceLang: sourceLang,
        onProgress: onTranslateProgress,
      );
      titles.addAll(Map<String, String>.from(translated['titles'] ?? {}));
      bodies.addAll(Map<String, String>.from(translated['messages'] ?? {}));
      actionLabels.addAll(
        Map<String, String>.from(translated['actionButtonTexts'] ?? {}),
      );
    }

    final docRef = _firestore.collection(_collectionName).doc();
    final announcement = PlatformAnnouncement(
      id: docRef.id,
      title: title.trim(),
      body: body.trim(),
      sourceLang: sourceLang,
      category: category,
      versionTag: versionTag,
      imageUrl: imageUrl,
      actionUrl: actionUrl,
      actionLabel: actionLabel,
      titles: titles,
      bodies: bodies,
      actionLabels: actionLabels,
      isPublished: isPublished,
      isPinned: isPinned,
      sendPush: sendPush,
      createdAt: DateTime.now(),
      authorName: _auth.currentUser?.displayName ?? 'Codex Admin',
    );

    await docRef.set(announcement.toCreateMap());
    invalidateCache();

    bool pushDispatched = false;
    int pushTopics = 0;
    if (sendPush && isPublished) {
      final pushRes = await sendPushBroadcast(docRef.id);
      pushDispatched = pushRes.success;
      pushTopics = pushRes.sentTopics;
    }

    return (
      id: docRef.id,
      pushDispatched: pushDispatched,
      pushTopics: pushTopics,
    );
  }

  /// Updates an existing announcement (re-translating into all 60 languages when
  /// source text changed or requested) and optionally sends push broadcast.
  Future<({bool pushDispatched, int pushTopics})> updateAnnouncement({
    required String id,
    required String title,
    required String body,
    String sourceLang = 'tr',
    String category = 'update',
    String? versionTag,
    String? imageUrl,
    String? actionUrl,
    String? actionLabel,
    required bool isPublished,
    required bool isPinned,
    bool sendPush = false,
    bool retranslateAll = true,
    Map<String, String>? existingTitles,
    Map<String, String>? existingBodies,
    Map<String, String>? existingActionLabels,
    void Function(int completed, int total)? onTranslateProgress,
  }) async {
    Map<String, String> titles = Map<String, String>.from(existingTitles ?? {});
    Map<String, String> bodies = Map<String, String>.from(existingBodies ?? {});
    Map<String, String> actionLabels =
        Map<String, String>.from(existingActionLabels ?? {});

    titles[sourceLang] = title.trim();
    bodies[sourceLang] = body.trim();
    if (actionLabel != null && actionLabel.trim().isNotEmpty) {
      actionLabels[sourceLang] = actionLabel.trim();
    }

    if (retranslateAll || titles.length < 50 || bodies.length < 50) {
      final translated =
          await PopupAnnouncementService.autoTranslateAllLanguages(
        title: title.trim(),
        message: body.trim(),
        actionButtonText: actionLabel?.trim(),
        sourceLang: sourceLang,
        onProgress: onTranslateProgress,
      );
      titles = Map<String, String>.from(translated['titles'] ?? titles);
      bodies = Map<String, String>.from(translated['messages'] ?? bodies);
      actionLabels = Map<String, String>.from(
        translated['actionButtonTexts'] ?? actionLabels,
      );
    }

    await _firestore.collection(_collectionName).doc(id).update({
      'title': title.trim(),
      'body': body.trim(),
      'sourceLang': sourceLang,
      'category': category,
      'versionTag': versionTag?.trim().isNotEmpty == true ? versionTag!.trim() : null,
      'imageUrl': imageUrl?.trim().isNotEmpty == true ? imageUrl!.trim() : null,
      'actionUrl': actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null,
      'actionLabel': actionLabel?.trim().isNotEmpty == true ? actionLabel!.trim() : null,
      'titles': titles,
      'bodies': bodies,
      'actionLabels': actionLabels,
      'isPublished': isPublished,
      'isPinned': isPinned,
      'sendPush': sendPush,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    invalidateCache();

    bool pushDispatched = false;
    int pushTopics = 0;
    if (sendPush && isPublished) {
      final pushRes = await sendPushBroadcast(id);
      pushDispatched = pushRes.success;
      pushTopics = pushRes.sentTopics;
    }

    return (pushDispatched: pushDispatched, pushTopics: pushTopics);
  }

  Future<({bool success, int sentTopics})> sendPushBroadcast(
    String announcementId,
  ) async {
    try {
      final callable = FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('broadcastPlatformAnnouncement');
      final response = await callable.call({'announcementId': announcementId});
      final data = response.data;
      if (data is Map) {
        return (
          success: data['success'] == true,
          sentTopics: (data['sentTopics'] as num?)?.toInt() ?? 0,
        );
      }
      return (success: true, sentTopics: 0);
    } catch (e) {
      debugPrint('broadcastPlatformAnnouncement callable error: $e');
      return (success: false, sentTopics: 0);
    }
  }

  Future<void> togglePublished(String id, bool isPublished) async {
    await _firestore.collection(_collectionName).doc(id).update({
      'isPublished': isPublished,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    invalidateCache();
  }

  Future<void> togglePinned(String id, bool isPinned) async {
    await _firestore.collection(_collectionName).doc(id).update({
      'isPinned': isPinned,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    invalidateCache();
  }

  Future<void> deleteAnnouncement(String id) async {
    await _firestore.collection(_collectionName).doc(id).delete();
    invalidateCache();
  }
}
