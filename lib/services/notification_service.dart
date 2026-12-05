import 'dart:async';
import 'dart:convert' show jsonDecode, jsonEncode;
import 'dart:ui' as ui;
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    // Ensure Firebase is initialized for background processes
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('Arka planda mesaj alındı: ${message.messageId}');
  } catch (e) {
    debugPrint('Arka plan mesaj işleyici hatası: $e');
  }
}

class NotificationService {
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  static StreamSubscription<String>? _tokenRefreshSubscription;
  static String? _lastSavedUid;
  static String? _lastSavedToken;
  static void Function(Map<String, dynamic> data)? onNotificationTap;

  static const String _vapidWebKey =
      "BNurNxPo2sEagyqSt6nH3QlQN1CZ-_XcSj-m0lcUjOAyNViCU51mMwc8vy63U8WwfGGfSVSw03q-8ca6-ReEfNQ";

  static bool get _isApplePlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  static String get _platformLabel {
    if (kIsWeb) return 'web';
    if (defaultTargetPlatform == TargetPlatform.iOS) return 'ios';
    if (defaultTargetPlatform == TargetPlatform.android) return 'android';
    return defaultTargetPlatform.name;
  }

  static Future<void> initialize() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    if (_isApplePlatform) {
      await _firebaseMessaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }

    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      debugPrint('Bildirim izni verildi!');
      await saveTokenToDatabase();
    }

    if (kIsWeb) {
      return;
    }

    const AndroidNotificationChannel highChannel = AndroidNotificationChannel(
      'high_importance_channel',
      'Yüksek Önemli Bildirimler',
      description: 'Bu kanal uygulama içi uyarılar içindir.',
      importance: Importance.max,
    );

    const AndroidNotificationChannel chatChannel = AndroidNotificationChannel(
      'chat_messages_channel',
      'Mesaj Bildirimleri',
      description: 'Yeni özel mesaj bildirimleri için yüksek öncelikli kanal.',
      importance: Importance.max,
    );

    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        _localNotifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidImplementation != null) {
      await androidImplementation.createNotificationChannel(highChannel);
      await androidImplementation.createNotificationChannel(chatChannel);
      try {
        await androidImplementation.requestNotificationsPermission();
      } catch (e) {
        debugPrint('Android bildirim izni isteme hatası: $e');
      }
    }

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        resetBadgeCount();
        final payload = response.payload;
        if (payload != null && payload.isNotEmpty) {
          try {
            final decoded = jsonDecode(payload);
            if (decoded is Map<String, dynamic>) {
              onNotificationTap?.call(decoded);
            } else if (decoded is Map) {
              onNotificationTap?.call(Map<String, dynamic>.from(decoded));
            }
          } catch (e) {
            debugPrint('Bildirim payload ayrıştırma hatası: $e');
          }
        }
      },
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Ön planda mesaj alındı: ${message.notification?.title ?? message.data['title']}");
      if (message.notification != null || message.data.isNotEmpty) {
        showForegroundNotification(message);
      }
    });
  }

  static Future<void> _persistFcmToken(String userId, String token) async {
    final langCode = ui.PlatformDispatcher.instance.locale.languageCode;
    await FirebaseFirestore.instance.collection('users').doc(userId).set(
      {
        'fcmToken': token,
        'fcmTokens': FieldValue.arrayUnion([token]),
        'deviceLanguage': langCode,
        'language': langCode,
        'devicePlatform': _platformLabel,
        'lastTokenUpdatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
    _lastSavedUid = userId;
    _lastSavedToken = token;
  }

  static void _ensureTokenRefreshListener() {
    _tokenRefreshSubscription ??=
        _firebaseMessaging.onTokenRefresh.listen((newToken) {
      final currentUid = FirebaseAuth.instance.currentUser?.uid;
      if (currentUid == null || newToken.isEmpty) return;
      _persistFcmToken(currentUid, newToken).catchError((e) {
        debugPrint("Token yenileme kayıt hatası: $e");
      });
    });
  }

  static Future<void> saveTokenToDatabase({
    bool force = false,
    int retryAttempt = 0,
  }) async {
    final String? userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    _ensureTokenRefreshListener();

    try {
      if (_isApplePlatform) {
        // Wait up to 6s for APNs registration on iOS/macOS so getToken() succeeds cleanly.
        String? apnsToken = await _firebaseMessaging.getAPNSToken();
        for (int i = 0; i < 10 && apnsToken == null; i++) {
          await Future.delayed(const Duration(milliseconds: 600));
          apnsToken = await _firebaseMessaging.getAPNSToken();
        }
        if (apnsToken == null) {
          debugPrint("APNs token henüz hazır değil; onTokenRefresh bekleniyor.");
          if (retryAttempt < 2) {
            Future.delayed(
              Duration(seconds: 8 * (retryAttempt + 1)),
              () => saveTokenToDatabase(
                force: force,
                retryAttempt: retryAttempt + 1,
              ),
            );
          }
          return;
        }
      }

      final String? token = await _firebaseMessaging.getToken(
        vapidKey: kIsWeb ? _vapidWebKey : null,
      );
      if (token != null && token.isNotEmpty) {
        if (!force && _lastSavedUid == userId && _lastSavedToken == token) {
          return;
        }
        await _persistFcmToken(userId, token);
      }
    } catch (e) {
      debugPrint("Token hatası (deneme ${retryAttempt + 1}): $e");
      if (retryAttempt < 3) {
        final delaySeconds = 6 * (retryAttempt + 1);
        Future.delayed(
          Duration(seconds: delaySeconds),
          () => saveTokenToDatabase(
            force: force,
            retryAttempt: retryAttempt + 1,
          ),
        );
      }
    }
  }

  /// Removes only this device's FCM token from the signed-out user record so
  /// logged-out devices stop receiving alerts while other active devices keep working.
  static Future<void> removeCurrentTokenOnSignOut() async {
    final String? userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;
    try {
      String? token = _lastSavedToken;
      if (token == null || token.isEmpty) {
        token = await _firebaseMessaging.getToken(
          vapidKey: kIsWeb ? _vapidWebKey : null,
        );
      }
      final userRef = FirebaseFirestore.instance.collection('users').doc(userId);
      final updates = <String, dynamic>{};
      if (token != null && token.isNotEmpty) {
        updates['fcmTokens'] = FieldValue.arrayRemove([token]);
        final doc = await userRef.get();
        if (doc.exists && doc.data()?['fcmToken'] == token) {
          updates['fcmToken'] = FieldValue.delete();
        }
      }
      if (updates.isNotEmpty) {
        await userRef.update(updates);
      }
    } catch (e) {
      debugPrint("Çıkış token temizleme hatası: $e");
    } finally {
      _lastSavedUid = null;
      _lastSavedToken = null;
    }
  }

  static Future<void> resetBadgeCount() async {
    if (kIsWeb) return;
    try {
      final bool isSupported = await AppBadgePlus.isSupported();
      if (isSupported) {
        AppBadgePlus.updateBadge(0);
      }

      final String? userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .set({'unreadCount': 0}, SetOptions(merge: true));
      }
    } catch (e) {
      debugPrint("Badge reset hatası: $e");
    }
  }

  static Future<void> subscribeToStory(String storyId) async {
    if (kIsWeb || storyId.isEmpty) return;
    try {
      await _firebaseMessaging.subscribeToTopic("story_$storyId");
    } catch (e) {
      debugPrint("Topic abonelik hatası: $e");
    }
  }

  static Future<void> unsubscribeFromStory(String storyId) async {
    if (kIsWeb || storyId.isEmpty) return;
    try {
      await _firebaseMessaging.unsubscribeFromTopic("story_$storyId");
    } catch (e) {
      debugPrint("Topic ayrılma hatası: $e");
    }
  }

  static Future<void> showForegroundNotification(RemoteMessage message) async {
    // iOS/macOS displays foreground alerts via setForegroundNotificationPresentationOptions.
    if (_isApplePlatform || kIsWeb) return;

    final RemoteNotification? notification = message.notification;
    final String? title =
        notification?.title ?? message.data['title']?.toString();
    final String? body =
        notification?.body ?? message.data['body']?.toString();

    if ((title == null || title.isEmpty) && (body == null || body.isEmpty)) {
      return;
    }

    final bool isChat = message.data['type'] == 'chat';
    final String channelId =
        isChat ? 'chat_messages_channel' : 'high_importance_channel';
    final String channelName =
        isChat ? 'Mesaj Bildirimleri' : 'Yüksek Önemli Bildirimler';

    final Map<String, dynamic> payloadMap = {
      ...message.data,
      if (title != null) '_title': title,
      if (body != null) '_body': body,
    };

    await _localNotifications.show(
      (message.messageId ?? '${title ?? ''}_${body ?? ''}').hashCode,
      title ?? 'Codex',
      body ?? '',
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          channelName,
          channelDescription: 'Bu kanal uygulama içi uyarılar içindir.',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: jsonEncode(payloadMap),
    );
  }

  static const Set<String> _storyNotificationTypes = {
    'story',
    'like',
    'comment',
    'inline_comment',
    'chapter',
    'new_chapter',
    'new_story',
    'story_like',
    'library_add',
    'gift',
    'gift_chapter',
    'co_author_invite',
    'like_comment',
  };

  static Future<void> sendInAppNotification({
    required String targetUserId,
    required String title,
    required String body,
    required String type,
    String? senderName,
    String? senderImg,
    String? relatedId,
    String? storyTitle,
    String? chapterTitle,
    String? authorName,
    String? chapterId,
    Map<String, dynamic>? data,
    bool allowSelfNotification = false,
    String? notificationId,
    bool skipClientUnreadIncrement = false,
  }) async {
    try {
      final currentUid = FirebaseAuth.instance.currentUser?.uid;
      if (targetUserId.isEmpty) return;
      if (!allowSelfNotification && targetUserId == currentUid) return;

      final userRef =
          FirebaseFirestore.instance.collection('users').doc(targetUserId);
      final notifRef = notificationId != null && notificationId.isNotEmpty
          ? userRef.collection('notifications').doc(notificationId)
          : userRef.collection('notifications').doc();

      bool clientIncrementedUnread = false;
      if (!skipClientUnreadIncrement) {
        try {
          await userRef.update({'unreadCount': FieldValue.increment(1)});
          clientIncrementedUnread = true;
        } catch (e) {
          // Non-fatal: server trigger falls back to incrementing unreadCount via Admin SDK
          debugPrint("İstemci okunmamış sayaç güncellemesi atlandı: $e");
        }
      }

      final Map<String, dynamic> notifData = {
        'senderId': currentUid,
        'title': title,
        'body': body,
        'type': type,
        'senderName': senderName,
        'senderImg': senderImg,
        'relatedId': relatedId,
        'storyTitle': storyTitle,
        'chapterTitle': chapterTitle,
        'authorName': authorName,
        'chapterId': chapterId,
        'isRead': false,
        'needsUnreadIncrement': !clientIncrementedUnread,
        'timestamp': FieldValue.serverTimestamp(),
      };

      if (data != null) {
        notifData.addAll(data);
      }

      if (relatedId != null && relatedId.isNotEmpty) {
        if ((notifData['storyId'] == null ||
                notifData['storyId'].toString().isEmpty) &&
            (_storyNotificationTypes.contains(type) ||
                notifData['mentionContext'] == 'story_comment')) {
          notifData['storyId'] = relatedId;
        }
        if (type == 'chat' &&
            (notifData['chatId'] == null ||
                notifData['chatId'].toString().isEmpty)) {
          notifData['chatId'] = relatedId;
        }
      }

      await notifRef.set(notifData);
    } catch (e) {
      debugPrint("Bildirim kaydetme hatası: $e");
    }
  }

  static Future<void> deleteNotification(String docId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .doc(docId)
        .delete();
  }

  static Future<void> markAsRead(String docId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .doc(docId)
        .update({'isRead': true});
  }

  static Future<void> markAllAsRead() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final batch = FirebaseFirestore.instance.batch();
    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .where('isRead', isEqualTo: false)
        .get();

    for (var doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }
    await batch.commit();

    await FirebaseFirestore.instance.collection('users').doc(uid).update({
      'unreadCount': 0,
    });
  }

  static Future<void> deleteAllNotifications() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final collectionRef = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications');

    final snapshot = await collectionRef.get();
    final batch = FirebaseFirestore.instance.batch();
    for (var doc in snapshot.docs) {
      if (doc.exists) {
        batch.delete(doc.reference);
      }
    }
    
    try {
      if (snapshot.docs.isNotEmpty) {
        await batch.commit();
      }
    } catch (e) {
      debugPrint("Toplu bildirim silme hatası (bazıları zaten silinmiş olabilir): \$e");
    }

    await FirebaseFirestore.instance.collection('users').doc(uid).update({
      'unreadCount': 0,
    });
  }

  static Future<void> toggleFollow({
    required String targetUserId,
    required bool isFollowing,
    required AppLocalizations l10n,
  }) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return;

    final firestore = FirebaseFirestore.instance;
    final currentUserRef = firestore.collection('users').doc(currentUserId);
    final targetUserRef = firestore.collection('users').doc(targetUserId);

    // Get current user info for notification
    final currentUserDoc = await currentUserRef.get();
    final senderName = currentUserDoc.data()?['name'] ?? l10n.anonymousLabel;
    final senderImg = currentUserDoc.data()?['profilePic'];

    await firestore.runTransaction((transaction) async {
      if (isFollowing) {
        transaction
            .delete(currentUserRef.collection('following').doc(targetUserId));
        transaction
            .delete(targetUserRef.collection('followers').doc(currentUserId));

        transaction.set(
            currentUserRef,
            {
              'stats': {'following': FieldValue.increment(-1)}
            },
            SetOptions(merge: true));

        transaction.set(
            targetUserRef,
            {
              'followerCount': FieldValue.increment(-1),
              'stats': {'followers': FieldValue.increment(-1)},
            },
            SetOptions(merge: true));
      } else {
        transaction.set(
            currentUserRef.collection('following').doc(targetUserId),
            {'timestamp': FieldValue.serverTimestamp()});
        transaction.set(
            targetUserRef.collection('followers').doc(currentUserId),
            {'timestamp': FieldValue.serverTimestamp()});

        transaction.set(
            currentUserRef,
            {
              'stats': {'following': FieldValue.increment(1)}
            },
            SetOptions(merge: true));

        transaction.set(
            targetUserRef,
            {
              'followerCount': FieldValue.increment(1),
              'stats': {'followers': FieldValue.increment(1)},
            },
            SetOptions(merge: true));
      }
    });

    if (!isFollowing) {
      await sendInAppNotification(
        targetUserId: targetUserId,
        title: l10n.newFollowerNotif(senderName),
        body: l10n.newFollowerNotif(senderName),
        type: "follow",
        senderName: senderName,
        senderImg: senderImg,
        relatedId: currentUserId,
      );
    }
  }

  /// Yeni hikaye yayınlandığında tüm takipçilere sayfalama ile güvenle haber ver
  static Future<void> notifyFollowersOfNewStory({
    required String authorId,
    required String authorName,
    required String storyId,
    required String storyTitle,
    String? authorImg,
  }) async {
    try {
      final firestore = FirebaseFirestore.instance;
      final currentUid = FirebaseAuth.instance.currentUser?.uid ?? authorId;
      DocumentSnapshot? lastDoc;

      while (true) {
        Query q = firestore
            .collection('users')
            .doc(authorId)
            .collection('followers')
            .limit(300);
        if (lastDoc != null) {
          q = q.startAfterDocument(lastDoc);
        }
        final followersSnap = await q.get();
        if (followersSnap.docs.isEmpty) break;

        final List<Future<void>> writes = [];
        for (final doc in followersSnap.docs) {
          final followerId = doc.id;
          if (followerId == authorId) continue;
          final notifRef = firestore
              .collection('users')
              .doc(followerId)
              .collection('notifications')
              .doc('new_story_${storyId}_$followerId');

          writes.add(
            notifRef.set({
              'senderId': currentUid,
              'title': "Yeni Hikaye: $storyTitle",
              'body': "$authorName yeni bir hikaye yayınladı: $storyTitle",
              'type': 'new_story',
              'senderName': authorName,
              'senderImg': authorImg,
              'relatedId': storyId,
              'storyId': storyId,
              'storyTitle': storyTitle,
              'timestamp': FieldValue.serverTimestamp(),
              'isRead': false,
              'needsUnreadIncrement': true,
            }).catchError((_) {}),
          );
        }
        if (writes.isNotEmpty) {
          await Future.wait(writes);
        }
        lastDoc = followersSnap.docs.last;
        if (followersSnap.docs.length < 300) break;
      }
    } catch (e) {
      debugPrint("Follower notification error: $e");
    }
  }

  /// Yeni bölüm eklendiğinde tüm takipçilere sayfalama ile güvenle haber ver
  static Future<void> notifySubscribersOfNewChapter({
    required String storyId,
    required String storyTitle,
    required String chapterId,
    required String chapterTitle,
    required String authorName,
    String? authorImg,
  }) async {
    try {
      final firestore = FirebaseFirestore.instance;
      final storyDoc = await firestore.collection('stories').doc(storyId).get();
      final authorId = storyDoc.data()?['authorId']?.toString();
      if (authorId == null || authorId.isEmpty) return;

      final currentUid = FirebaseAuth.instance.currentUser?.uid ?? authorId;
      DocumentSnapshot? lastDoc;

      while (true) {
        Query q = firestore
            .collection('users')
            .doc(authorId)
            .collection('followers')
            .limit(300);
        if (lastDoc != null) {
          q = q.startAfterDocument(lastDoc);
        }
        final followersSnap = await q.get();
        if (followersSnap.docs.isEmpty) break;

        final List<Future<void>> writes = [];
        for (final doc in followersSnap.docs) {
          final followerId = doc.id;
          if (followerId == currentUid) continue;
          final notifRef = firestore
              .collection('users')
              .doc(followerId)
              .collection('notifications')
              .doc('new_chapter_${chapterId}_$followerId');

          writes.add(
            notifRef.set({
              'senderId': currentUid,
              'title': "$storyTitle - Yeni Bölüm!",
              'body': "$chapterTitle yayında! Hemen okumaya başla.",
              'type': 'new_chapter',
              'senderName': authorName,
              'senderImg': authorImg,
              'relatedId': storyId,
              'storyId': storyId,
              'storyTitle': storyTitle,
              'chapterId': chapterId,
              'chapterTitle': chapterTitle,
              'timestamp': FieldValue.serverTimestamp(),
              'isRead': false,
              'needsUnreadIncrement': true,
            }).catchError((_) {}),
          );
        }
        if (writes.isNotEmpty) {
          await Future.wait(writes);
        }
        lastDoc = followersSnap.docs.last;
        if (followersSnap.docs.length < 300) break;
      }
    } catch (e) {
      debugPrint("Chapter notification error: $e");
    }
  }

  /// @mention tespiti ve bildirimi
  static Future<void> handleMentions({
    required String content,
    required String type, // 'post', 'comment', 'story_comment'
    required String senderId,
    required String senderName,
    String? senderImg,
    String? relatedId,
  }) async {
    final RegExp mentionRegExp = RegExp(r"@([a-zA-Z0-9_]+)");
    final Iterable<RegExpMatch> matches = mentionRegExp.allMatches(content);

    final Set<String> mentionedUsernames = {};
    for (final match in matches) {
      mentionedUsernames.add(match.group(1)!);
    }

    if (mentionedUsernames.isEmpty) return;

    for (final username in mentionedUsernames) {
      try {
        final userSnap = await FirebaseFirestore.instance
            .collection('users')
            .where('username', isEqualTo: "@$username")
            .limit(1)
            .get();

        if (userSnap.docs.isNotEmpty) {
          final targetUserId = userSnap.docs.first.id;
          if (targetUserId == senderId) continue;

          await sendInAppNotification(
            targetUserId: targetUserId,
            title: "Bahsedildin",
            body:
                "$senderName senden bahsetti: ${content.length > 50 ? '${content.substring(0, 50)}...' : content}",
            type: "mention",
            senderName: senderName,
            senderImg: senderImg,
            relatedId: relatedId,
            data: {'mentionContext': type},
          );
        }
      } catch (e) {
        debugPrint("Mention processing error for $username: $e");
      }
    }
  }
}
