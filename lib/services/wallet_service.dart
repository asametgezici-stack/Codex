import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import '../utils/firestore_constants.dart';
import 'economy_config_service.dart';

class WalletService {
  // Dual-Region Economy v3 defaults (can be overridden by dynamic EconomyConfig from app_config/economy)
  static const double giftTax = 0.0; // Çekimde ek kesinti yok (%0)
  static const double subTax = 0.30; // Legacy abonelik kesintisi
  static const double coinToTLRate = 1.225; // Standard TR net per paid coin (1.75 * 0.70)
  static const double coinToUSDRate = 0.1015; // Standard Global net per paid coin (0.145 * 0.70)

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
            : (data['name'] ?? 'Reader');
    final existingUsername = (data['username'] ?? '').toString().trim();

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
        'username': '',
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
      if (existingUsername.isNotEmpty &&
          existingUsername != FirestoreConstants.defaultUsername)
        'username': existingUsername,
      'bio': data['bio'] ?? FirestoreConstants.defaultBio,
      'profilePic': data['profilePic'] ?? FirestoreConstants.defaultProfilePic,
      'coverPic': data['coverPic'] ?? FirestoreConstants.defaultCoverPic,
      'joinedAt': data['joinedAt'] ?? FieldValue.serverTimestamp(),
      'genres': data['genres'] ?? FirestoreConstants.defaultGenres,
      'isDeleted': false,
    }, SetOptions(merge: true));
  }

  static Future<Map<String, dynamic>> submitWithdrawalRequest({
    required String uid,
    required String fullName,
    required String paymentInfo,
    required double amount,
    required String currency,
  }) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('requestWithdrawal')
        .call({
      'fullName': fullName.trim(),
      'paymentInfo': paymentInfo.trim(),
      'amount': amount,
      'currency': currency,
    });
    return Map<String, dynamic>.from(res.data as Map? ?? {});
  }

  static Future<bool> cancelWithdrawalRequest(String requestId) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('cancelWithdrawalRequest')
        .call({'requestId': requestId});
    final data = res.data as Map?;
    return data?['success'] == true;
  }

  static Map<String, double> calculateCoinEarnings(
      num earnedCoins, bool isLocalUser,
      {EconomyConfig? config}) {
    final cfg = config ?? EconomyConfigService.current;
    final double gross = isLocalUser
        ? (earnedCoins * cfg.coinPayoutTL)
        : (earnedCoins * cfg.coinPayoutUSD);
    final double taxRate = cfg.withdrawalTaxRate;
    final double net = gross * (1 - taxRate);
    final double taxAmount = gross * taxRate;
    return {'gross': gross, 'net': net, 'taxAmount': taxAmount};
  }

  static Future<Map<String, dynamic>> subscribeToWriterDetailed({
    required String readerId,
    required String writerId,
    required int expectedCoinPrice,
  }) async {
    if (readerId.isEmpty || writerId.isEmpty || readerId == writerId) {
      return {'success': false, 'error': 'INVALID_ARGUMENT'};
    }
    try {
      final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('subscribeToWriter')
          .call({
        'writerId': writerId,
        'expectedCoinPrice': expectedCoinPrice,
      });
      return Map<String, dynamic>.from(result.data as Map? ?? {});
    } on FirebaseFunctionsException catch (e) {
      debugPrint('subscribeToWriter error: ${e.code} ${e.message}');
      return {'success': false, 'error': e.code, 'message': e.message};
    } catch (e) {
      debugPrint('subscribeToWriter error: $e');
      return {'success': false, 'error': 'UNKNOWN'};
    }
  }

  static Future<bool> subscribeToWriter({
    required String readerId,
    required String writerId,
    required int coinPrice,
  }) async {
    final res = await subscribeToWriterDetailed(
      readerId: readerId,
      writerId: writerId,
      expectedCoinPrice: coinPrice,
    );
    return res['success'] == true;
  }
}
