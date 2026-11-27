import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/notification_service.dart';

/// Service for gifting chapters to friends
class GiftService {
  static final GiftService _instance = GiftService._();
  factory GiftService() => _instance;
  GiftService._();

  final _firestore = FirebaseFirestore.instance;

  /// Gift a premium chapter to another user
  /// Deducts coins from sender, unlocks chapter for receiver
  Future<GiftResult> giftChapter({
    required String receiverId,
    required String storyId,
    required String chapterId,
    required String chapterTitle,
    required String storyTitle,
    int price = 5,
  }) async {
    final senderId = FirebaseAuth.instance.currentUser?.uid;
    if (senderId == null) return GiftResult.error('Giriş yapılmamış');
    if (senderId == receiverId) return GiftResult.error('Kendinize hediye edemezsiniz');

    try {
      final response = await FirebaseFunctions.instance.httpsCallable('giftChapter').call({
        'receiverId': receiverId,
        'storyId': storyId,
        'chapterId': chapterId,
      });
      final result = response.data as Map;
      if (result['success'] == true) return GiftResult.success;
      if (result['error'] == 'INSUFFICIENT_FUNDS') return GiftResult.insufficientFunds;
      if (result['error'] == 'ALREADY_OWNED') return GiftResult.alreadyOwned;
      return GiftResult.errorGeneric;
    } catch (e) {
      return GiftResult.error(e.toString());
    }
  }

  /// Send gift notification after successful gift
  Future<void> sendGiftNotification({
    required String receiverId,
    required String storyTitle,
    required String chapterTitle,
    required String storyId,
    required String chapterId,
    AppLocalizations? l10n,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final senderName = user.displayName ?? (l10n?.birOkur ?? 'Bir Okur');

    await NotificationService.sendInAppNotification(
      targetUserId: receiverId,
      title: l10n?.bolumHediyesi ?? '🎁 Bölüm Hediyesi!',
      body: l10n != null
          ? l10n.bolumHediyesiBody(senderName, chapterTitle)
          : '$senderName sana "$chapterTitle" bölümünü hediye etti!',
      type: 'gift_chapter',
      relatedId: storyId,
      chapterId: chapterId,
      storyTitle: storyTitle,
      senderName: senderName,
      senderImg: user.photoURL,
    );

  }

  /// Get gift history for current user
  Stream<QuerySnapshot> streamGiftHistory() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return const Stream.empty();

    return _firestore
        .collection('gift_transactions')
        .where('senderId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots();
  }
}

enum GiftResult {
  success,
  insufficientFunds,
  alreadyOwned,
  errorGeneric;

  static GiftResult error(String msg) {
    // For now, map all errors to generic
    return GiftResult.errorGeneric;
  }
}
