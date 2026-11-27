import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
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
  final bool isActive;
  final int activeDays; // 0 = sınırsız
  final DateTime createdAt;
  final DateTime? expiresAt;
  final String targetLanguage; // 'all', 'tr', 'en', vb.
  final String targetPlatform; // 'all', 'mobile', 'web'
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

  /// Get localized title according to device/browser preferred languages
  String getLocalizedTitle(String langCode, [List<String>? preferredLangs]) {
    final candidateLangs = <String>[
      langCode,
      if (preferredLangs != null) ...preferredLangs,
      'tr',
      'en',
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
      'tr',
      'en',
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
      'tr',
      'en',
    ];

    for (final raw in candidateLangs) {
      final lang = raw.toLowerCase().split(RegExp(r'[-_]')).first;
      if (actionButtonTexts.containsKey(lang) && actionButtonTexts[lang]!.trim().isNotEmpty) {
        return actionButtonTexts[lang]!;
      }
    }
    return actionButtonText ?? "İncele";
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

    return 'tr';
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
      list.add('tr');
    }
    return list;
  }

  /// Translates a string to target language using Google Translate API
  static Future<String> translateText(String text, String targetLang) async {
    if (text.trim().isEmpty) return text;
    try {
      final uri = Uri.parse(
        'https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=$targetLang&dt=t&q=${Uri.encodeComponent(text)}'
      );
      final response = await http.get(uri).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        if (data.isNotEmpty && data[0] is List) {
          final buffer = StringBuffer();
          for (var part in data[0]) {
            if (part is List && part.isNotEmpty && part[0] is String) {
              buffer.write(part[0]);
            }
          }
          if (buffer.isNotEmpty) return buffer.toString();
        }
      }
    } catch (e) {
      debugPrint("Translation error for $targetLang: $e");
    }
    return text;
  }

  /// Automatically translate title, message, and button text to all supported 60 languages in parallel chunks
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

    int completedCount = 0;
    const chunkSize = 8;
    for (int i = 0; i < allTargets.length; i += chunkSize) {
      final chunk = allTargets.sublist(
        i,
        i + chunkSize > allTargets.length ? allTargets.length : i + chunkSize,
      );

      final chunkFutures = chunk.map((lang) async {
        try {
          final tTitle = await translateText(title, lang);
          final tMessage = await translateText(message, lang);
          String? tBtn;
          if (actionButtonText != null && actionButtonText.isNotEmpty) {
            tBtn = await translateText(actionButtonText, lang);
          }

          translatedTitles[lang] = tTitle;
          translatedMessages[lang] = tMessage;
          if (tBtn != null) translatedButtons[lang] = tBtn;
        } catch (e) {
          debugPrint("Error translating for $lang: $e");
          translatedTitles[lang] = title;
          translatedMessages[lang] = message;
        } finally {
          completedCount++;
          onProgress?.call(completedCount, allTargets.length);
        }
      });

      await Future.wait(chunkFutures);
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

  /// Create new popup announcement
  Future<void> createAnnouncement({
    required String title,
    required String message,
    String? imageUrl,
    String? actionButtonText,
    String? actionUrl,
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
    String authorName = currentUser?.displayName ?? "Admin";

    final docRef = _firestore.collection('app_popups').doc();
    final announcement = PopupAnnouncement(
      id: docRef.id,
      title: title.trim(),
      message: message.trim(),
      imageUrl: imageUrl?.trim().isNotEmpty == true ? imageUrl!.trim() : null,
      actionButtonText: actionButtonText?.trim().isNotEmpty == true ? actionButtonText!.trim() : null,
      actionUrl: actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null,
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

  /// Update an existing announcement
  Future<void> updateAnnouncement({
    required String id,
    required String title,
    required String message,
    String? imageUrl,
    String? actionButtonText,
    String? actionUrl,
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

    await _firestore.collection('app_popups').doc(id).update({
      'title': title.trim(),
      'message': message.trim(),
      'imageUrl': imageUrl?.trim().isNotEmpty == true ? imageUrl!.trim() : null,
      'actionButtonText': actionButtonText?.trim().isNotEmpty == true ? actionButtonText!.trim() : null,
      'actionUrl': actionUrl?.trim().isNotEmpty == true ? actionUrl!.trim() : null,
      'activeDays': activeDays,
      'expiresAt': expires != null ? Timestamp.fromDate(expires) : null,
      'targetLanguage': targetLanguage,
      'targetPlatform': targetPlatform,
      'isActive': isActive,
      'titles': titles,
      'messages': messages,
      'actionButtonTexts': actionButtonTexts,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Toggle active / inactive status
  Future<void> toggleStatus(String id, bool newStatus) async {
    await _firestore.collection('app_popups').doc(id).update({
      'isActive': newStatus,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Reset views and clicks statistics
  Future<void> resetStats(String id) async {
    await _firestore.collection('app_popups').doc(id).update({
      'viewCount': 0,
      'clickCount': 0,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Delete announcement
  Future<void> deleteAnnouncement(String id) async {
    await _firestore.collection('app_popups').doc(id).delete();
  }

  /// Record user impression & mark as seen
  Future<void> recordImpression(String popupId) async {
    try {
      // 1. Increment Firestore counter
      await _firestore.collection('app_popups').doc(popupId).update({
        'viewCount': FieldValue.increment(1),
      });

      // 2. Mark seen in Hive local storage
      HiveCacheService.put('seen_popup_$popupId', {
        'seenAt': DateTime.now().toIso8601String(),
      });

      // 3. If user is authenticated, also mark in Firestore user subcollection
      final uid = _auth.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('seen_popups')
            .doc(popupId)
            .set({
          'seenAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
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

  /// Check if user has already seen this popup
  Future<bool> hasUserSeenPopup(String popupId) async {
    try {
      // Check local cache first (fastest)
      final local = HiveCacheService.get('seen_popup_$popupId');
      if (local != null) return true;

      // If authenticated, check Firestore
      final uid = _auth.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final doc = await _firestore
            .collection('users')
            .doc(uid)
            .collection('seen_popups')
            .doc(popupId)
            .get();
        if (doc.exists) {
          HiveCacheService.put('seen_popup_$popupId', {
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

  /// Reset session flag for testing
  static void resetSessionCheck() {
    _hasCheckedInSession = false;
  }

  /// Check for active unread popup on app/web launch and show dialog
  static Future<void> checkAndShowPopup(BuildContext context, {bool force = false}) async {
    if (_hasCheckedInSession && !force) return;

    try {
      // Fetch without composite query to avoid missing Firestore index errors
      final snap = await FirebaseFirestore.instance
          .collection('app_popups')
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get()
          .timeout(const Duration(seconds: 8));

      if (snap.docs.isEmpty) return;
      if (!context.mounted) return;

      final currentPlatform = kIsWeb ? 'web' : 'mobile';
      final currentLang = getDeviceOrBrowserLanguage(context);
      final preferredLangs = getPreferredLanguages(context);

      for (var doc in snap.docs) {
        final popup = PopupAnnouncement.fromFirestore(doc);

        // 0. Active check
        if (!popup.isActive) continue;

        // 1. Expiration check
        if (popup.isExpired) continue;

        // 2. Platform match check
        if (popup.targetPlatform != 'all' && popup.targetPlatform != currentPlatform) {
          continue;
        }

        // 3. Language match check
        if (popup.targetLanguage != 'all') {
          final target = popup.targetLanguage.toLowerCase().split(RegExp(r'[-_]')).first;
          final matchesTarget = target == currentLang ||
              preferredLangs.contains(target) ||
              popup.availableLanguages.contains(currentLang) ||
              preferredLangs.any((l) => popup.availableLanguages.contains(l));
          if (!matchesTarget) continue;
        }

        // 4. Seen check (whether user logged in 1 day, 3 months, or 1 year later)
        final bool alreadySeen = await instance.hasUserSeenPopup(popup.id);
        if (alreadySeen) continue;

        // Valid unread popup found! Show it
        if (context.mounted) {
          _hasCheckedInSession = true;
          // Record view in background
          instance.recordImpression(popup.id);

          await showDialog(
            context: context,
            barrierDismissible: true,
            builder: (ctx) => PopupAnnouncementDialog(
              popup: popup,
              onActionTap: () async {
                await instance.recordClick(popup.id);
                if (popup.actionUrl != null && popup.actionUrl!.isNotEmpty) {
                  final uri = Uri.tryParse(popup.actionUrl!);
                  if (uri != null && await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                }
              },
            ),
          );
          break; // Show one announcement per launch
        }
      }
    } catch (e) {
      debugPrint("Popup announcement check error: $e");
    }
  }
}
