import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'hive_cache_service.dart';
import '../providers/locale_provider.dart';
import '../widgets/announcement/popup_announcement_dialog.dart';

class PopupAnnouncement {
  final String id;
  final String title;
  final String message;
  final String? imageUrl;
  final String? actionButtonText;
  final String? actionUrl;
  final String announcementType; // 'info' | 'update'
  final String? updateVersion;
  final String? androidUrl;
  final String? iosUrl;
  final bool isForceUpdate;
  final int revision;
  final bool isActive;
  final int activeDays; // 0 = sınırsız
  final DateTime createdAt;
  final DateTime? expiresAt;
  final String targetLanguage; // 'all', 'tr', 'en', vb.
  final String targetPlatform; // 'all', 'mobile', 'web', 'android', 'ios'
  final int viewCount;
  final int clickCount;
  final String? authorName;

  // Multi-language maps: {'tr': '...', 'en': '...', 'de': '...', ...}
  final Map<String, String> titles;
  final Map<String, String> messages;
  final Map<String, String> actionButtonTexts;

  PopupAnnouncement({
    required this.id,
    required this.title,
    required this.message,
    this.imageUrl,
    this.actionButtonText,
    this.actionUrl,
    this.announcementType = 'info',
    this.updateVersion,
    this.androidUrl,
    this.iosUrl,
    this.isForceUpdate = false,
    this.revision = 1,
    required this.isActive,
    this.activeDays = 7,
    required this.createdAt,
    this.expiresAt,
    this.targetLanguage = 'all',
    this.targetPlatform = 'all',
    this.viewCount = 0,
    this.clickCount = 0,
    this.authorName,
    this.titles = const {},
    this.messages = const {},
    this.actionButtonTexts = const {},
  });

  bool get isUpdate => announcementType == 'update';

  String get seenStorageKey => revision > 1 ? '${id}_r$revision' : id;

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  int get remainingDays {
    if (expiresAt == null) return -1;
    final diff = expiresAt!.difference(DateTime.now()).inDays;
    return diff < 0 ? 0 : diff;
  }

  String get clickThroughRate {
    if (viewCount <= 0) return "0.0%";
    final rate = (clickCount / viewCount) * 100;
    return "${rate.toStringAsFixed(1)}%";
  }

  /// Resolves the store or action URL strictly for the current device OS.
  /// Android never sees the iOS link and iOS never sees the Android link.
  String? resolveActionUrlForCurrentDevice({String? forceOs}) {
    final String os = forceOs ??
        (kIsWeb
            ? 'web'
            : (defaultTargetPlatform == TargetPlatform.android
                ? 'android'
                : (defaultTargetPlatform == TargetPlatform.iOS
                    ? 'ios'
                    : 'other')));

    if (os == 'android') {
      final url = (androidUrl ?? '').trim();
      if (url.isNotEmpty) return url;
      return isUpdate ? null : (actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null);
    }

    if (os == 'ios') {
      final url = (iosUrl ?? '').trim();
      if (url.isNotEmpty) return url;
      return isUpdate ? null : (actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null);
    }

    return actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null;
  }

  /// Get localized title according to device/browser preferred languages
  String getLocalizedTitle(String langCode, [List<String>? preferredLangs]) {
    final candidateLangs = <String>[
      langCode,
      if (preferredLangs != null) ...preferredLangs,
      'en',
      'tr',
    ];

    for (final raw in candidateLangs) {
      final lang = raw.toLowerCase().split(RegExp(r'[-_]')).first;
      if (titles.containsKey(lang) && titles[lang]!.trim().isNotEmpty) {
        return titles[lang]!;
      }
    }
    return title;
  }

  /// Get localized message according to device/browser preferred languages
  String getLocalizedMessage(String langCode, [List<String>? preferredLangs]) {
    final candidateLangs = <String>[
      langCode,
      if (preferredLangs != null) ...preferredLangs,
      'en',
      'tr',
    ];

    for (final raw in candidateLangs) {
      final lang = raw.toLowerCase().split(RegExp(r'[-_]')).first;
      if (messages.containsKey(lang) && messages[lang]!.trim().isNotEmpty) {
        return messages[lang]!;
      }
    }
    return message;
  }

  /// Get localized button text according to device/browser preferred languages
  String getLocalizedActionButtonText(String langCode, [List<String>? preferredLangs]) {
    final candidateLangs = <String>[
      langCode,
      if (preferredLangs != null) ...preferredLangs,
      'en',
      'tr',
    ];

    for (final raw in candidateLangs) {
      final lang = raw.toLowerCase().split(RegExp(r'[-_]')).first;
      if (actionButtonTexts.containsKey(lang) && actionButtonTexts[lang]!.trim().isNotEmpty) {
        return actionButtonTexts[lang]!;
      }
    }
    if (actionButtonText != null && actionButtonText!.trim().isNotEmpty) {
      return actionButtonText!.trim();
    }
    return isUpdate ? "Update Now" : "View";
  }

  List<String> get availableLanguages {
    final Set<String> langs = {};
    if (titles.isNotEmpty) langs.addAll(titles.keys.where((k) => titles[k]!.trim().isNotEmpty));
    if (messages.isNotEmpty) langs.addAll(messages.keys.where((k) => messages[k]!.trim().isNotEmpty));
    if (langs.isEmpty) langs.add(targetLanguage == 'all' ? 'tr' : targetLanguage);
    return langs.toList();
  }

  factory PopupAnnouncement.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    DateTime created = DateTime.now();
    if (data['createdAt'] is Timestamp) {
      created = (data['createdAt'] as Timestamp).toDate();
    }

    DateTime? expires;
    if (data['expiresAt'] is Timestamp) {
      expires = (data['expiresAt'] as Timestamp).toDate();
    }

    Map<String, String> titlesMap = {};
    if (data['titles'] is Map) {
      (data['titles'] as Map).forEach((k, v) {
        if (v != null) titlesMap[k.toString()] = v.toString();
      });
    }

    Map<String, String> messagesMap = {};
    if (data['messages'] is Map) {
      (data['messages'] as Map).forEach((k, v) {
        if (v != null) messagesMap[k.toString()] = v.toString();
      });
    }

    Map<String, String> buttonsMap = {};
    if (data['actionButtonTexts'] is Map) {
      (data['actionButtonTexts'] as Map).forEach((k, v) {
        if (v != null) buttonsMap[k.toString()] = v.toString();
      });
    }

    return PopupAnnouncement(
      id: doc.id,
      title: data['title'] ?? '',
      message: data['message'] ?? '',
      imageUrl: data['imageUrl'],
      actionButtonText: data['actionButtonText'],
      actionUrl: data['actionUrl'],
      announcementType: (data['announcementType'] as String?)?.trim().isNotEmpty == true
          ? data['announcementType'].toString().trim()
          : 'info',
      updateVersion: data['updateVersion']?.toString(),
      androidUrl: data['androidUrl']?.toString(),
      iosUrl: data['iosUrl']?.toString(),
      isForceUpdate: data['isForceUpdate'] == true,
      revision: (data['revision'] as num?)?.toInt() ?? 1,
      isActive: data['isActive'] ?? true,
      activeDays: (data['activeDays'] as num?)?.toInt() ?? 7,
      createdAt: created,
      expiresAt: expires,
      targetLanguage: data['targetLanguage'] ?? 'all',
      targetPlatform: data['targetPlatform'] ?? 'all',
      viewCount: (data['viewCount'] as num?)?.toInt() ?? 0,
      clickCount: (data['clickCount'] as num?)?.toInt() ?? 0,
      authorName: data['authorName'],
      titles: titlesMap,
      messages: messagesMap,
      actionButtonTexts: buttonsMap,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'message': message,
      'imageUrl': imageUrl,
      'actionButtonText': actionButtonText,
      'actionUrl': actionUrl,
      'announcementType': announcementType,
      'updateVersion': updateVersion,
      'androidUrl': androidUrl,
      'iosUrl': iosUrl,
      'isForceUpdate': isForceUpdate,
      'revision': revision,
      'isActive': isActive,
      'activeDays': activeDays,
      'createdAt': Timestamp.fromDate(createdAt),
      'expiresAt': expiresAt != null ? Timestamp.fromDate(expiresAt!) : null,
      'targetLanguage': targetLanguage,
      'targetPlatform': targetPlatform,
      'viewCount': viewCount,
      'clickCount': clickCount,
      'authorName': authorName,
      'titles': titles,
      'messages': messages,
      'actionButtonTexts': actionButtonTexts,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}

class PopupAnnouncementService {
  static final PopupAnnouncementService instance = PopupAnnouncementService._internal();
  factory PopupAnnouncementService() => instance;
  PopupAnnouncementService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static bool _hasCheckedInSession = false;

  /// Detects the user's primary device or browser language code (e.g. 'tr', 'en', 'de', 'fr', 'es', etc.)
  static String getDeviceOrBrowserLanguage([BuildContext? context]) {
    // 1. Check if Localizations is active in context
    if (context != null) {
      try {
        final loc = Localizations.maybeLocaleOf(context);
        if (loc != null && loc.languageCode.isNotEmpty) {
          final code = loc.languageCode.toLowerCase().split(RegExp(r'[-_]')).first;
          if (kSupportedLanguageCodes.contains(code)) {
            return code;
          }
        }
      } catch (_) {}
    }

    // 2. Check PlatformDispatcher (Browser languages on Web, System languages on Mobile/Desktop)
    try {
      final platformLocales = WidgetsBinding.instance.platformDispatcher.locales;
      for (final loc in platformLocales) {
        final code = loc.languageCode.toLowerCase().split(RegExp(r'[-_]')).first;
        if (kSupportedLanguageCodes.contains(code)) {
          return code;
        }
      }
      final primary = WidgetsBinding.instance.platformDispatcher.locale;
      final primaryCode = primary.languageCode.toLowerCase().split(RegExp(r'[-_]')).first;
      if (kSupportedLanguageCodes.contains(primaryCode)) {
        return primaryCode;
      }
    } catch (_) {}

    return 'en';
  }

  /// Returns the full list of preferred device/browser language codes in order of preference
  static List<String> getPreferredLanguages([BuildContext? context]) {
    final List<String> list = [];

    if (context != null) {
      try {
        final loc = Localizations.maybeLocaleOf(context);
        if (loc != null && loc.languageCode.isNotEmpty) {
          final code = loc.languageCode.toLowerCase().split(RegExp(r'[-_]')).first;
          if (!list.contains(code)) list.add(code);
        }
      } catch (_) {}
    }

    try {
      final platformLocales = WidgetsBinding.instance.platformDispatcher.locales;
      for (final loc in platformLocales) {
        final code = loc.languageCode.toLowerCase().split(RegExp(r'[-_]')).first;
        if (!list.contains(code)) list.add(code);
      }
    } catch (_) {}

    if (list.isEmpty) {
      list.add('en');
    }
    return list;
  }

  /// Translates a single string to target language via official MyMemory REST API
  /// (never scrapes unauthenticated Google Translate web endpoints).
  static Future<String> translateText(String text, String targetLang,
      {String sourceLang = 'tr'}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return text;
    try {
      final sl = sourceLang == 'fil'
          ? 'tl'
          : (sourceLang == 'nb'
              ? 'no'
              : (sourceLang == 'zh' ? 'zh-CN' : sourceLang));
      final tl = targetLang == 'fil'
          ? 'tl'
          : (targetLang == 'nb'
              ? 'no'
              : (targetLang == 'zh' ? 'zh-CN' : targetLang));
      if (sl == tl) return text;
      final uri = Uri.parse(
        'https://api.mymemory.translated.net/get?q=${Uri.encodeComponent(trimmed.length > 500 ? trimmed.substring(0, 500) : trimmed)}&langpair=$sl|$tl',
      );
      final response = await http.get(uri).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data =
            jsonDecode(response.body) as Map<String, dynamic>;
        final translated =
            (data['responseData']?['translatedText'] ?? '').toString().trim();
        if (translated.isNotEmpty &&
            !translated.toUpperCase().contains('MYMEMORY WARNING')) {
          return translated;
        }
      }
    } catch (e) {
      debugPrint("Translation error for $targetLang: $e");
    }
    return text;
  }

  /// Automatically translate title, message, and button text to all supported 60 languages
  /// via the server-side RBAC-guarded `adminTranslateBatch` Cloud Function.
  static Future<Map<String, dynamic>> autoTranslateAllLanguages({
    required String title,
    required String message,
    String? actionButtonText,
    String sourceLang = 'tr',
    List<String>? targetLanguages,
    void Function(int completed, int total)? onProgress,
  }) async {
    final Map<String, String> translatedTitles = {sourceLang: title};
    final Map<String, String> translatedMessages = {sourceLang: message};
    final Map<String, String> translatedButtons = {};
    if (actionButtonText != null && actionButtonText.isNotEmpty) {
      translatedButtons[sourceLang] = actionButtonText;
    }

    final allTargets = (targetLanguages ?? kSupportedLanguageCodes)
        .where((lang) => lang != sourceLang)
        .toList();

    final callable = FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('adminTranslateBatch');
    int completedCount = 0;
    const chunkSize = 20;
    for (int i = 0; i < allTargets.length; i += chunkSize) {
      final chunk = allTargets.sublist(
        i,
        i + chunkSize > allTargets.length ? allTargets.length : i + chunkSize,
      );
      try {
        final res = await callable.call({
          'sourceLang': sourceLang,
          'targetLanguages': chunk,
          'fields': {
            'title': title,
            'message': message,
            if (actionButtonText != null && actionButtonText.isNotEmpty)
              'actionButtonText': actionButtonText,
          },
        });
        final data = res.data is Map ? Map<String, dynamic>.from(res.data) : {};
        final trMap = data['translations'] is Map
            ? Map<String, dynamic>.from(data['translations'])
            : <String, dynamic>{};
        final tTitles = trMap['title'] is Map ? trMap['title'] as Map : const {};
        final tMsgs = trMap['message'] is Map ? trMap['message'] as Map : const {};
        final tBtns = trMap['actionButtonText'] is Map
            ? trMap['actionButtonText'] as Map
            : const {};

        for (final lang in chunk) {
          translatedTitles[lang] = (tTitles[lang] ?? title).toString();
          translatedMessages[lang] = (tMsgs[lang] ?? message).toString();
          if (actionButtonText != null && actionButtonText.isNotEmpty) {
            translatedButtons[lang] =
                (tBtns[lang] ?? actionButtonText).toString();
          }
        }
      } catch (e) {
        debugPrint("Server batch translation fallback for chunk: $e");
        for (final lang in chunk) {
          translatedTitles[lang] = title;
          translatedMessages[lang] = message;
          if (actionButtonText != null && actionButtonText.isNotEmpty) {
            translatedButtons[lang] = actionButtonText;
          }
        }
      } finally {
        completedCount += chunk.length;
        onProgress?.call(completedCount, allTargets.length);
      }
    }

    return {
      'titles': translatedTitles,
      'messages': translatedMessages,
      'actionButtonTexts': translatedButtons,
    };
  }

  /// Firestore stream for all announcements in Admin Panel
  Stream<List<PopupAnnouncement>> getAnnouncementsStream() {
    return _firestore
        .collection('app_popups')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((doc) => PopupAnnouncement.fromFirestore(doc)).toList());
  }

  /// Create new popup announcement or app update notice
  Future<void> createAnnouncement({
    required String title,
    required String message,
    String? imageUrl,
    String? actionButtonText,
    String? actionUrl,
    String announcementType = 'info',
    String? updateVersion,
    String? androidUrl,
    String? iosUrl,
    bool isForceUpdate = false,
    int activeDays = 7,
    String targetLanguage = 'all',
    String targetPlatform = 'all',
    bool isActive = true,
    Map<String, String> titles = const {},
    Map<String, String> messages = const {},
    Map<String, String> actionButtonTexts = const {},
  }) async {
    final now = DateTime.now();
    DateTime? expires;
    if (activeDays > 0) {
      expires = now.add(Duration(days: activeDays));
    }

    final currentUser = _auth.currentUser;
    final String authorName = currentUser?.displayName ?? "Admin";

    final docRef = _firestore.collection('app_popups').doc();
    final announcement = PopupAnnouncement(
      id: docRef.id,
      title: title.trim(),
      message: message.trim(),
      imageUrl: imageUrl?.trim().isNotEmpty == true ? imageUrl!.trim() : null,
      actionButtonText: actionButtonText?.trim().isNotEmpty == true ? actionButtonText!.trim() : null,
      actionUrl: actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null,
      announcementType: announcementType,
      updateVersion: updateVersion?.trim().isNotEmpty == true ? updateVersion!.trim() : null,
      androidUrl: androidUrl?.trim().isNotEmpty == true ? androidUrl!.trim() : null,
      iosUrl: iosUrl?.trim().isNotEmpty == true ? iosUrl!.trim() : null,
      isForceUpdate: isForceUpdate,
      revision: 1,
      isActive: isActive,
      activeDays: activeDays,
      createdAt: now,
      expiresAt: expires,
      targetLanguage: targetLanguage,
      targetPlatform: targetPlatform,
      viewCount: 0,
      clickCount: 0,
      authorName: authorName,
      titles: titles,
      messages: messages,
      actionButtonTexts: actionButtonTexts,
    );

    await docRef.set(announcement.toMap());
  }

  /// Update an existing announcement or app update notice
  Future<void> updateAnnouncement({
    required String id,
    required String title,
    required String message,
    String? imageUrl,
    String? actionButtonText,
    String? actionUrl,
    String announcementType = 'info',
    String? updateVersion,
    String? androidUrl,
    String? iosUrl,
    bool isForceUpdate = false,
    bool reBroadcast = false,
    required int activeDays,
    required String targetLanguage,
    required String targetPlatform,
    required bool isActive,
    required DateTime createdAt,
    Map<String, String> titles = const {},
    Map<String, String> messages = const {},
    Map<String, String> actionButtonTexts = const {},
  }) async {
    DateTime? expires;
    if (activeDays > 0) {
      expires = createdAt.add(Duration(days: activeDays));
    }

    final updates = <String, dynamic>{
      'title': title.trim(),
      'message': message.trim(),
      'imageUrl': imageUrl?.trim().isNotEmpty == true ? imageUrl!.trim() : null,
      'actionButtonText': actionButtonText?.trim().isNotEmpty == true ? actionButtonText!.trim() : null,
      'actionUrl': actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null,
      'announcementType': announcementType,
      'updateVersion': updateVersion?.trim().isNotEmpty == true ? updateVersion!.trim() : null,
      'androidUrl': androidUrl?.trim().isNotEmpty == true ? androidUrl!.trim() : null,
      'iosUrl': iosUrl?.trim().isNotEmpty == true ? iosUrl!.trim() : null,
      'isForceUpdate': isForceUpdate,
      'activeDays': activeDays,
      'expiresAt': expires != null ? Timestamp.fromDate(expires) : null,
      'targetLanguage': targetLanguage,
      'targetPlatform': targetPlatform,
      'isActive': isActive,
      'titles': titles,
      'messages': messages,
      'actionButtonTexts': actionButtonTexts,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (reBroadcast) {
      updates['revision'] = FieldValue.increment(1);
    }

    await _firestore.collection('app_popups').doc(id).update(updates);
  }

  /// Toggle active / inactive status
  Future<void> toggleStatus(String id, bool newStatus) async {
    await _firestore.collection('app_popups').doc(id).update({
      'isActive': newStatus,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Reset views and clicks statistics (and bump revision so users can re-see)
  Future<void> resetStats(String id) async {
    await _firestore.collection('app_popups').doc(id).update({
      'viewCount': 0,
      'clickCount': 0,
      'revision': FieldValue.increment(1),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Delete announcement
  Future<void> deleteAnnouncement(String id) async {
    await _firestore.collection('app_popups').doc(id).delete();
  }

  /// Record user impression & mark as seen (local cache FIRST so guests never loop!)
  Future<void> recordImpression(String popupId, {String? seenKey}) async {
    final key = seenKey ?? popupId;
    try {
      await HiveCacheService.put('seen_popup_$key', {
        'seenAt': DateTime.now().toIso8601String(),
      });

      final uid = _auth.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        await Future.wait([
          _firestore.collection('app_popups').doc(popupId).update({
            'viewCount': FieldValue.increment(1),
          }).catchError((_) {}),
          _firestore
              .collection('users')
              .doc(uid)
              .collection('seen_popups')
              .doc(key)
              .set({
            'seenAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true)),
        ]);
      }
    } catch (e) {
      debugPrint("Error recording popup impression: $e");
    }
  }

  /// Record user CTA click
  Future<void> recordClick(String popupId) async {
    try {
      await _firestore.collection('app_popups').doc(popupId).update({
        'clickCount': FieldValue.increment(1),
      });
    } catch (e) {
      debugPrint("Error recording popup click: $e");
    }
  }

  /// Check if user has already seen this popup revision
  Future<bool> hasUserSeenPopup(String popupId, {String? seenKey}) async {
    final key = seenKey ?? popupId;
    try {
      final local = HiveCacheService.get('seen_popup_$key');
      if (local != null) return true;

      final uid = _auth.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final doc = await _firestore
            .collection('users')
            .doc(uid)
            .collection('seen_popups')
            .doc(key)
            .get();
        if (doc.exists) {
          HiveCacheService.put('seen_popup_$key', {
            'seenAt': DateTime.now().toIso8601String(),
          });
          return true;
        }
      }
      return false;
    } catch (e) {
      debugPrint("Error checking if popup seen: $e");
      return false;
    }
  }

  static StreamSubscription<QuerySnapshot>? _livePopupSub;
  static bool _isDialogShowing = false;
  static final Set<String> _handledSessionKeys = {};
  static String? _cachedInstalledVersion;

  static Future<String> _getInstalledAppVersion() async {
    if (_cachedInstalledVersion != null) return _cachedInstalledVersion!;
    try {
      final info = await PackageInfo.fromPlatform();
      _cachedInstalledVersion = info.version;
    } catch (_) {
      _cachedInstalledVersion = '0.0.0';
    }
    return _cachedInstalledVersion!;
  }

  static bool _isInstalledVersionLowerThan(String installed, String target) {
    List<int> parse(String raw) {
      final cleaned = raw.replaceAll(RegExp(r'[^0-9.]'), '');
      if (cleaned.isEmpty) return const [0];
      return cleaned
          .split('.')
          .map((e) => int.tryParse(e.trim()) ?? 0)
          .toList();
    }

    final curParts = parse(installed);
    final tgtParts = parse(target);
    final maxLen =
        curParts.length > tgtParts.length ? curParts.length : tgtParts.length;
    for (int i = 0; i < maxLen; i++) {
      final cur = i < curParts.length ? curParts[i] : 0;
      final tgt = i < tgtParts.length ? tgtParts[i] : 0;
      if (tgt > cur) return true;
      if (tgt < cur) return false;
    }
    return false;
  }

  static bool _matchesPlatform(PopupAnnouncement popup) {
    final target = popup.targetPlatform;
    if (target != 'all') {
      if (target == 'web' && !kIsWeb) return false;
      if (target == 'mobile' && kIsWeb) return false;
      if (target == 'android' &&
          (kIsWeb || defaultTargetPlatform != TargetPlatform.android)) {
        return false;
      }
      if (target == 'ios' &&
          (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS)) {
        return false;
      }
    }

    if (popup.isUpdate && !kIsWeb) {
      final hasAnyMobileStoreLink =
          (popup.androidUrl ?? '').trim().isNotEmpty ||
              (popup.iosUrl ?? '').trim().isNotEmpty;
      if (hasAnyMobileStoreLink &&
          popup.resolveActionUrlForCurrentDevice() == null) {
        return false;
      }
    }
    return true;
  }

  static bool _matchesLanguage(
    PopupAnnouncement popup,
    String currentLang,
    List<String> preferredLangs,
  ) {
    if (popup.targetLanguage == 'all') return true;
    final target = popup.targetLanguage.toLowerCase().split(RegExp(r'[-_]')).first;
    return target == currentLang ||
        preferredLangs.contains(target) ||
        popup.availableLanguages.contains(currentLang) ||
        preferredLangs.any((l) => popup.availableLanguages.contains(l));
  }

  /// Reset session flag for testing
  static void resetSessionCheck() {
    _hasCheckedInSession = false;
    _handledSessionKeys.clear();
  }

  static Future<void> _evaluatePopupDocs(
    BuildContext? context,
    List<QueryDocumentSnapshot> docs, {
    bool bypassSessionCheck = false,
  }) async {
    if (context == null || !context.mounted || docs.isEmpty) return;
    if (_isDialogShowing) return;

    final currentLang = getDeviceOrBrowserLanguage(context);
    final preferredLangs = getPreferredLanguages(context);

    for (final doc in docs) {
      final popup = PopupAnnouncement.fromFirestore(doc);
      if (!popup.isActive || popup.isExpired) continue;
      if (!_matchesPlatform(popup)) continue;
      if (!_matchesLanguage(popup, currentLang, preferredLangs)) continue;

      if (popup.isUpdate &&
          (popup.updateVersion ?? '').trim().isNotEmpty &&
          !kIsWeb) {
        final installed = await _getInstalledAppVersion();
        if (!_isInstalledVersionLowerThan(installed, popup.updateVersion!.trim())) {
          continue;
        }
      }

      final seenKey = popup.seenStorageKey;
      if (_handledSessionKeys.contains(seenKey) && !bypassSessionCheck) {
        continue;
      }

      if (!(popup.isUpdate && popup.isForceUpdate)) {
        final alreadySeen =
            await instance.hasUserSeenPopup(popup.id, seenKey: seenKey);
        if (alreadySeen) continue;
      }

      if (!context.mounted || _isDialogShowing) return;

      _hasCheckedInSession = true;
      _handledSessionKeys.add(seenKey);
      _isDialogShowing = true;
      instance.recordImpression(popup.id, seenKey: seenKey);

      try {
        await showDialog(
          context: context,
          barrierDismissible: !(popup.isUpdate && popup.isForceUpdate),
          builder: (ctx) => PopupAnnouncementDialog(
            popup: popup,
            onActionTap: () async {
              await instance.recordClick(popup.id);
              final targetUrl = popup.resolveActionUrlForCurrentDevice();
              if (targetUrl != null && targetUrl.isNotEmpty) {
                final uri = Uri.tryParse(targetUrl);
                if (uri != null) {
                  try {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } catch (e) {
                    debugPrint("Store/action URL launch error: $e");
                  }
                }
              }
            },
          ),
        );
      } finally {
        _isDialogShowing = false;
      }
      break;
    }
  }

  /// Starts a real-time Firestore listener on mobile so active users immediately
  /// receive new announcements and app update popups without restarting the app.
  static void startRealtimePopupListener(BuildContext? Function() getContext) {
    if (kIsWeb || _livePopupSub != null) return;
    _livePopupSub = FirebaseFirestore.instance
        .collection('app_popups')
        .orderBy('createdAt', descending: true)
        .limit(10)
        .snapshots()
        .listen(
      (snap) {
        final ctx = getContext();
        if (ctx == null || !ctx.mounted) return;
        _evaluatePopupDocs(ctx, snap.docs);
      },
      onError: (e) {
        debugPrint("Realtime popup listener error: $e");
      },
    );
  }

  static Future<void> stopRealtimePopupListener() async {
    await _livePopupSub?.cancel();
    _livePopupSub = null;
  }

  /// Check for active unread popup on app/web launch and show dialog
  static Future<void> checkAndShowPopup(BuildContext context, {bool force = false}) async {
    if (_hasCheckedInSession && !force) return;

    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_popups')
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get()
          .timeout(const Duration(seconds: 8));

      if (!context.mounted) return;
      await _evaluatePopupDocs(
        context,
        snap.docs,
        bypassSessionCheck: force,
      );
    } catch (e) {
      debugPrint("Popup announcement check error: $e");
    }
  }
}
