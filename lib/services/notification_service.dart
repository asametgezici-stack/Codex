import 'dart:async';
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

  static bool get _isApplePlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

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

    if (kIsWeb)
      return; // Local notifications are handled by browser on web usually, or skip mobile-only config

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'Yüksek Önemli Bildirimler',
      description: 'Bu kanal uygulama içi uyarılar içindir.',
      importance: Importance.max,
    );

    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        _localNotifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidImplementation != null) {
      await androidImplementation.createNotificationChannel(channel);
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
      },
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Ön planda mesaj alındı: ${message.notification?.title}");

      if (message.notification != null) {
        showForegroundNotification(message);
      }
    });
  }

  static Future<void> _persistFcmToken(String userId, String token) async {
    final langCode = ui.PlatformDispatcher.instance.locale.languageCode;
    await FirebaseFirestore.instance.collection('users').doc(userId).set(
      {
        'fcmToken': token,
        'deviceLanguage': langCode,
        'language': langCode,
      },
      SetOptions(merge: true),
    );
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

  static Future<void> saveTokenToDatabase() async {
    String? userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    _ensureTokenRefreshListener();

    try {
      if (_isApplePlatform) {
        // Wait briefly for APNs registration on iOS/macOS so getToken() avoids apns-token-not-set.
        String? apnsToken = await _firebaseMessaging.getAPNSToken();
        for (int i = 0; i < 3 && apnsToken == null; i++) {
          await Future.delayed(const Duration(milliseconds: 500));
          apnsToken = await _firebaseMessaging.getAPNSToken();
        }
        if (apnsToken == null) {
          debugPrint("APNs token henüz hazır değil; onTokenRefresh bekleniyor.");
          return;
        }
      }

      String? token = await _firebaseMessaging.getToken(
        // TODO: Web için VAPID Key gereklidir. Lütfen 'fcm_setup_guide.md' dosyasındaki adımları takip edin.
        // Firebase Console -> Project Settings -> Cloud Messaging -> Web Configuration -> Generate Key Pair
        vapidKey: kIsWeb
            ? "BNurNxPo2sEagyqSt6nH3QlQN1CZ-_XcSj-m0lcUjOAyNViCU51mMwc8vy63U8WwfGGfSVSw03q-8ca6-ReEfNQ"
            : null,
      );
      if (token != null) {
        await _persistFcmToken(userId, token);
      }
    } catch (e) {
      debugPrint("Token hatası: $e");
    }
  }

  static Future<void> resetBadgeCount() async {
    if (kIsWeb) return;
    try {
      bool isSupported = await AppBadgePlus.isSupported();
      if (isSupported) {
        AppBadgePlus.updateBadge(0);
      }

      String? userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .update({
          'unreadCount': 0,
        });
      }
    } catch (e) {
      debugPrint("Badge reset hatası: $e");
    }
  }

  static Future<void> subscribeToStory(String storyId) async {
    await _firebaseMessaging.subscribeToTopic("story_$storyId");
  }

  static Future<void> unsubscribeFromStory(String storyId) async {
    await _firebaseMessaging.unsubscribeFromTopic("story_$storyId");
  }

  static Future<void> showForegroundNotification(RemoteMessage message) async {
    // iOS/macOS displays foreground alerts via setForegroundNotificationPresentationOptions.
    if (_isApplePlatform) return;

    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null) {
      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'Yüksek Önemli Bildirimler',
            channelDescription: 'Bu kanal uygulama içi uyarılar içindir.',
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: message.data.toString(),
      );
    }
  }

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
  }) async {
    try {
      if (!allowSelfNotification &&
          targetUserId == FirebaseAuth.instance.currentUser?.uid) return;

      final batch = FirebaseFirestore.instance.batch();
      final userRef =
          FirebaseFirestore.instance.collection('users').doc(targetUserId);
      final notifRef = userRef.collection('notifications').doc();

      final notifData = {
        'senderId': FirebaseAuth.instance.currentUser?.uid,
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
        'timestamp': FieldValue.serverTimestamp(),
      };

      // Merge custom data if provided
      if (data != null) {
        notifData.addAll(data);
      }

      batch.set(notifRef, notifData);

      batch.update(userRef, {
        'unreadCount': FieldValue.increment(1),
      });

      await batch.commit();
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

  /// Yeni hikaye yayınlandığında takipçilere haber ver
  static Future<void> notifyFollowersOfNewStory({
    required String authorId,
    required String authorName,
    required String storyId,
    required String storyTitle,
    String? authorImg,
  }) async {
    try {
      final firestore = FirebaseFirestore.instance;
      // İlk 500 takipçiyi çek
      final followersSnap = await firestore
          .collection('users')
          .doc(authorId)
          .collection('followers')
          .limit(500)
          .get();

      if (followersSnap.docs.isEmpty) return;

      final batch = firestore.batch();
      for (var doc in followersSnap.docs) {
        final followerId = doc.id;
        final notifRef = firestore
            .collection('users')
            .doc(followerId)
            .collection('notifications')
            .doc();

        batch.set(notifRef, {
          'title': "Yeni Hikaye: $storyTitle",
          'body': "$authorName yeni bir hikaye yayınladı: $storyTitle",
          'type': 'new_story',
          'senderName': authorName,
          'senderImg': authorImg,
          'relatedId': storyId,
          'storyTitle': storyTitle,
          'timestamp': FieldValue.serverTimestamp(),
          'isRead': false,
        });

        batch.update(firestore.collection('users').doc(followerId), {
          'unreadCount': FieldValue.increment(1),
        });
      }
      await batch.commit();
    } catch (e) {
      debugPrint("Follower notification error: $e");
    }
  }

  /// Yeni bölüm eklendiğinde takipçilere haber ver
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
      final authorDoc = await firestore.collection('stories').doc(storyId).get();
      final authorId = authorDoc.data()?['authorId'];
      if (authorId == null) return;

      final followersSnap = await firestore
          .collection('users')
          .doc(authorId)
          .collection('followers')
          .limit(500)
          .get();

      if (followersSnap.docs.isEmpty) return;

      final batch = firestore.batch();
      for (var doc in followersSnap.docs) {
        final followerId = doc.id;
        final notifRef = firestore
            .collection('users')
            .doc(followerId)
            .collection('notifications')
            .doc();

        batch.set(notifRef, {
          'title': "$storyTitle - Yeni Bölüm!",
          'body': "$chapterTitle yayında! Hemen okumaya başla.",
          'type': 'new_chapter',
          'senderName': authorName,
          'senderImg': authorImg,
          'relatedId': storyId,
          'storyTitle': storyTitle,
          'chapterId': chapterId,
          'chapterTitle': chapterTitle,
          'timestamp': FieldValue.serverTimestamp(),
          'isRead': false,
        });

        batch.update(firestore.collection('users').doc(followerId), {
          'unreadCount': FieldValue.increment(1),
        });
      }
      await batch.commit();
    } catch (e) {
      debugPrint("Chapter notification error: $e");
    }
  }

  /// @mention tespiti ve bildirimi
  static Future<void> handleMentions({
    required String content,
    required String type, // 'post', 'comment'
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
                "$senderName senden bahsetti: ${content.length > 50 ? content.substring(0, 50) + '...' : content}",
            type: "mention",
            senderName: senderName,
            senderImg: senderImg,
            relatedId: relatedId,
          );
        }
      } catch (e) {
        debugPrint("Mention processing error for $username: $e");
      }
    }
  }
}
