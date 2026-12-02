import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import '../utils/firestore_constants.dart';

class WalletService {
  static const double giftTax = 0.20; // 20% Tax
  static const double subTax = 0.30; // 30% Tax
  static const double coinToTLRate = 1.0; // 1 Coin = 1 TL
  static const double coinToUSDRate = 0.02; // 1 Coin = 0.02 USD

  static Future<void> createWallet(
      String uid, String email, String? name) async {
    final firestore = FirebaseFirestore.instance;
    final userRef = firestore.collection('users').doc(uid);
    final userSnap = await userRef.get();
    final data = userSnap.data() ?? {};

    final trimmedEmail = email.trim();
    if (trimmedEmail.isNotEmpty) {
      await userRef.collection('private').doc('account').set({
        'email': trimmedEmail,
      }, SetOptions(merge: true));
    }

    final effectiveName =
        (name != null && name.trim().isNotEmpty && name != 'User')
            ? name.trim()
            : (data['name'] ?? 'Okur');
    final effectiveUsername =
        data['username'] ?? FirestoreConstants.defaultUsername;

    if (!userSnap.exists) {
      await userRef.set({
        'name': effectiveName,
        'codexCoins': 0,
        'followerCount': 0,
        'stats': {
          'earnedCoins': 0,
          'subscriptionRevenue': 0.0,
          'works': 0,
          'followers': 0,
          'following': 0,
          'words': 0,
          'books': 0,
          'chapters': 0,
          'ratings': 0,
          'comments': 0,
          'valid_chapters': 0,
          'streak': 0,
          'library_count': 0,
          'written_words': 0,
        },
        'username': effectiveUsername,
        'bio': FirestoreConstants.defaultBio,
        'profilePic': FirestoreConstants.defaultProfilePic,
        'coverPic': FirestoreConstants.defaultCoverPic,
        'joinedAt': FieldValue.serverTimestamp(),
        'genres': FirestoreConstants.defaultGenres,
        'isDeleted': false,
      });
      return;
    }

    await userRef.set({
      'name': effectiveName,
      'username': effectiveUsername,
      'bio': data['bio'] ?? FirestoreConstants.defaultBio,
      'profilePic': data['profilePic'] ?? FirestoreConstants.defaultProfilePic,
      'coverPic': data['coverPic'] ?? FirestoreConstants.defaultCoverPic,
      'joinedAt': data['joinedAt'] ?? FieldValue.serverTimestamp(),
      'genres': data['genres'] ?? FirestoreConstants.defaultGenres,
      'isDeleted': false,
    }, SetOptions(merge: true));
  }

  static Future<void> submitWithdrawalRequest({
    required String uid,
    required String fullName,
    required String paymentInfo,
    required double amount,
    required String currency,
  }) async {
    await FirebaseFirestore.instance.collection('withdrawal_requests').add({
      'userId': uid,
      'fullName': fullName,
      'paymentInfo': paymentInfo,
      'iban': paymentInfo,
      'amount': amount,
      'currency': currency,
      'status': 'pending',
      'requestedAt': FieldValue.serverTimestamp(),
    });
  }

  static Map<String, double> calculateCoinEarnings(
      int earnedCoins, bool isLocalUser) {
    final double gross = isLocalUser
        ? (earnedCoins * coinToTLRate)
        : (earnedCoins * coinToUSDRate);
    final double net = gross * (1 - giftTax);
    final double taxAmount = gross * giftTax;
    return {'gross': gross, 'net': net, 'taxAmount': taxAmount};
  }

  static Future<bool> subscribeToWriter({
    required String readerId,
    required String writerId,
    required int coinPrice,
  }) async {
    if (readerId.isEmpty || writerId.isEmpty || readerId == writerId) {
      return false;
    }
    try {
      final result = await FirebaseFunctions.instance
          .httpsCallable('subscribeToWriter')
          .call({
        'writerId': writerId,
        'coinPrice': coinPrice,
      });
      final data = result.data as Map?;
      return data?['success'] == true;
    } catch (e) {
      debugPrint('subscribeToWriter error: $e');
      return false;
    }
  }
}
