import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import 'user_session_stream.dart';

/// Service for one-time story purchases (e-book model)
class PurchaseService {
  static final PurchaseService _instance = PurchaseService._();
  factory PurchaseService() => _instance;
  PurchaseService._();

  final _firestore = FirebaseFirestore.instance;

  /// Calculate remaining full story price (only locked paid chapters)
  Future<int> calculateStoryPrice(String storyId) async {
    try {
      final storyDoc = await _firestore.collection('stories').doc(storyId).get();
      if (!storyDoc.exists) return 0;

      final data = storyDoc.data()!;
      final isOriginal = data['isOriginal'] == true;
      final isPaid = data['isPaid'] != false;
      if (!isOriginal || !isPaid) return 0; // Free or non-paid stories

      final freeChapters = ((data['freeChapters'] as num?)?.toInt() ?? 3).clamp(0, 50);
      final totalChapters = ((data['stats'] as Map?)?['chapters'] as num?)?.toInt() ?? 0;
      int unlockedForThisStory = 0;
      final cachedMe = UserSessionStream.instance.latestData;
      final unlockedMap = cachedMe?['unlockedChapters'];
      if (unlockedMap is Map) {
        final prefix = '${storyId}_';
        for (final entry in unlockedMap.entries) {
          if (entry.key.toString().startsWith(prefix) && entry.value != null && entry.value != false) {
            unlockedForThisStory++;
          }
        }
      }
      final premiumChapters =
          (totalChapters - freeChapters - unlockedForThisStory).clamp(0, 999);
      if (premiumChapters <= 0) return 0;

      final int customChapterPrice =
          ((data['customChapterPrice'] as num?)?.toInt() ?? 5).clamp(1, 100);
      final int buyAllDiscount =
          ((data['buyAllDiscount'] as num?)?.toInt() ?? 20).clamp(0, 50);
      final double discountMultiplier = 1.0 - (buyAllDiscount / 100.0);

      final basePrice = premiumChapters * customChapterPrice;
      final discountedPrice = (basePrice * discountMultiplier).round();

      return discountedPrice > 0 ? discountedPrice : 0;
    } catch (e) {
      debugPrint('PurchaseService price error: $e');
      return 0;
    }
  }

  /// Purchase entire story (unlock all remaining chapters at once)
  Future<PurchaseResult> purchaseStory({
    required String storyId,
    required String storyTitle,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return PurchaseResult.notLoggedIn;

    try {
      final response = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('purchaseStory')
          .call({'storyId': storyId});
      final data = response.data as Map;
      if (data['success'] == true) return PurchaseResult.success;
      if (data['error'] == 'INSUFFICIENT_FUNDS') {
        return PurchaseResult.insufficientFunds;
      }
      return PurchaseResult.error;
    } catch (e) {
      debugPrint('PurchaseService error: $e');
      return PurchaseResult.error;
    }
  }

  /// Check if user owns the full story
  Future<bool> isStoryPurchased(String storyId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    try {
      final snap = await _firestore
          .collection('purchases')
          .where('userId', isEqualTo: uid)
          .where('storyId', isEqualTo: storyId)
          .where('type', isEqualTo: 'full_purchase')
          .limit(1)
          .get();
      return snap.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Get purchase history
  Stream<QuerySnapshot> streamPurchaseHistory() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return const Stream.empty();

    return _firestore
        .collection('purchases')
        .where('userId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots();
  }
}

enum PurchaseResult {
  success,
  insufficientFunds,
  freeStory,
  notLoggedIn,
  error,
}
