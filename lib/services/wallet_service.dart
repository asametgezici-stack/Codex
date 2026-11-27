import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/firestore_constants.dart';

class WalletService {
  static const double giftTax = 0.20; // 20% Tax
  static const double subTax = 0.30; // 30% Tax
  static const double coinToTLRate = 1.0; // 1 Coin = 1 TL
  static const double coinToUSDRate = 0.02; // 1 Coin = 0.02 USD

  static Future<void> createWallet(
      String uid, String email, String? name) async {
    final userRef = FirebaseFirestore.instance.collection('users').doc(uid);
    final userSnap = await userRef.get();
    final data = userSnap.data() ?? {};

    String effectiveName = (name != null && name.trim().isNotEmpty && name != 'User')
        ? name.trim()
        : (data['name'] ?? 'Okur');
    String effectiveUsername = data['username'] ?? FirestoreConstants.defaultUsername;

    await userRef.set({
      'email': email,
      'name': effectiveName,
      'codexCoins': data['codexCoins'] ?? 0,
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
      'amount': amount,
      'currency': currency,
      'status': 'pending',
      'requestedAt': FieldValue.serverTimestamp(),
    });
  }

  static Map<String, double> calculateCoinEarnings(
      int earnedCoins, bool isLocalUser) {
    double gross = isLocalUser
        ? (earnedCoins * coinToTLRate)
        : (earnedCoins * coinToUSDRate);
    double net = gross * (1 - giftTax);
    double taxAmount = gross * giftTax;
    return {'gross': gross, 'net': net, 'taxAmount': taxAmount};
  }

  static Future<bool> subscribeToWriter({
    required String readerId,
    required String writerId,
    required int coinPrice,
  }) async {
    final firestore = FirebaseFirestore.instance;
    return await firestore.runTransaction((transaction) async {
      final readerRef = firestore.collection('users').doc(readerId);
      final writerRef = firestore.collection('users').doc(writerId);

      final readerDoc = await transaction.get(readerRef);
      if (!readerDoc.exists) return false;

      final currentCoins = readerDoc.data()?['codexCoins'] as int? ?? 0;
      if (currentCoins < coinPrice) return false; // Insufficient funds

      // Deduct from reader
      transaction.update(readerRef, {
        'codexCoins': currentCoins - coinPrice,
      });

      // Writer Revenue Calculation (Optional to compute fiat, keeping it simple by adding to earnedCoins)
      final writerDoc = await transaction.get(writerRef);
      if (writerDoc.exists) {
        final netCoins = (coinPrice * (1 - subTax)).round();
        transaction.update(writerRef, {
          'stats.earnedCoins': FieldValue.increment(netCoins),
          'stats.subscriptionRevenue': FieldValue.increment(netCoins.toDouble()),
        });
      }

      // Record subscription in reader's activeSubscriptions
      final subscriptionRef = readerRef.collection('activeSubscriptions').doc(writerId);
      transaction.set(subscriptionRef, {
        'writerId': writerId,
        'subscribedAt': FieldValue.serverTimestamp(),
        'expiryDate': Timestamp.fromDate(DateTime.now().add(const Duration(days: 30))),
        'price': coinPrice,
      });

      // Record subscription in writer's subscribers
      final writerSubscriberRef = writerRef.collection('subscribers').doc(readerId);
      transaction.set(writerSubscriberRef, {
        'readerId': readerId,
        'readerName': readerDoc.data()?['name'] ?? readerDoc.data()?['username'] ?? readerDoc.data()?['displayName'] ?? 'Anonim',
        'readerPic': readerDoc.data()?['profilePic'] ?? readerDoc.data()?['profilePicUrl'],
        'subscribedAt': FieldValue.serverTimestamp(),
        'expiryDate': Timestamp.fromDate(DateTime.now().add(const Duration(days: 30))),
        'price': coinPrice,
      });

      return true;
    });
  }
}
