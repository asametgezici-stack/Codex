import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

enum PatronTier {
  silver, // 100 Coin: Gümüş Destekçi
  gold, // 250 Coin: Altın Melek Yatırımcı
  diamond // 500 Coin: Elmas Baş Yapımcı
}

class StoryPatron {
  final String userId;
  final String userName;
  final String userAvatar;
  final PatronTier tier;
  final int coinsContributed;
  final DateTime pledgedAt;

  const StoryPatron({
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.tier,
    required this.coinsContributed,
    required this.pledgedAt,
  });

  factory StoryPatron.fromMap(Map<String, dynamic> data) {
    PatronTier parsedTier;
    switch (data['tier']) {
      case 'diamond':
        parsedTier = PatronTier.diamond;
        break;
      case 'gold':
        parsedTier = PatronTier.gold;
        break;
      case 'silver':
      default:
        parsedTier = PatronTier.silver;
        break;
    }

    final timestamp = data['pledgedAt'] as Timestamp?;
    return StoryPatron(
      userId: data['userId'] ?? '',
      userName: (data['userName'] ?? '').toString(),
      userAvatar: data['userAvatar'] ?? '',
      tier: parsedTier,
      coinsContributed: (data['coins'] as num?)?.toInt() ?? 100,
      pledgedAt: timestamp?.toDate() ?? DateTime.now(),
    );
  }
}

class PatronageService {
  static final PatronageService instance = PatronageService._();
  PatronageService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<StoryPatron>> streamStoryPatrons(String storyId) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('patrons')
        .orderBy('coins', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => StoryPatron.fromMap(doc.data())).toList());
  }

  Future<bool> becomePatron({
    required String storyId,
    required String storyTitle,
    required PatronTier tier,
    required int coinAmount,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;

    try {
      final response = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('becomePatron')
          .call({
        'storyId': storyId,
        'storyTitle': storyTitle,
        'tier': tier.name,
        'coinAmount': coinAmount,
      });
      final data = response.data as Map?;
      return data?['success'] == true;
    } catch (e) {
      debugPrint('BecomePatron error: $e');
      return false;
    }
  }
}
