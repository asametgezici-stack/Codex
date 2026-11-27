import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

enum PatronTier {
  silver,   // 100 Coin: Gümüş Destekçi
  gold,     // 250 Coin: Altın Melek Yatırımcı
  diamond   // 500 Coin: Elmas Baş Yapımcı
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
      userName: data['userName'] ?? 'Gizli Okur',
      userAvatar: data['userAvatar'] ?? 'https://picsum.photos/150',
      tier: parsedTier,
      coinsContributed: data['coins'] ?? 100,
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
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        // Return rich initial demo patrons
        return [
          StoryPatron(
            userId: 'demo_1',
            userName: 'Berk A.',
            userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100',
            tier: PatronTier.diamond,
            coinsContributed: 500,
            pledgedAt: DateTime.now().subtract(const Duration(days: 3)),
          ),
          StoryPatron(
            userId: 'demo_2',
            userName: 'Zeynep D.',
            userAvatar: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=100',
            tier: PatronTier.gold,
            coinsContributed: 250,
            pledgedAt: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ];
      }
      return snapshot.docs.map((doc) => StoryPatron.fromMap(doc.data())).toList();
    });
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
      return await _firestore.runTransaction<bool>((transaction) async {
        final userRef = _firestore.collection('users').doc(user.uid);
        final userDoc = await transaction.get(userRef);

        if (!userDoc.exists) return false;

        final currentCoins = (userDoc.data()?['codexCoins'] ?? 0) as int;
        if (currentCoins < coinAmount) {
          throw Exception("Yetersiz Codex Coin bakiyesi.");
        }

        // Deduct coins from user
        transaction.update(userRef, {
          'codexCoins': FieldValue.increment(-coinAmount),
        });

        // Add to story patrons subcollection
        final patronRef = _firestore
            .collection('stories')
            .doc(storyId)
            .collection('patrons')
            .doc(user.uid);

        transaction.set(patronRef, {
          'userId': user.uid,
          'userName': userDoc.data()?['name'] ?? userDoc.data()?['username'] ?? 'Okur',
          'userAvatar': userDoc.data()?['profileImg'] ?? userDoc.data()?['avatarUrl'] ?? '',
          'tier': tier.name,
          'coins': FieldValue.increment(coinAmount),
          'pledgedAt': FieldValue.serverTimestamp(),
          'storyTitle': storyTitle,
        }, SetOptions(merge: true));

        // Increment story total patronage pool
        final storyRef = _firestore.collection('stories').doc(storyId);
        transaction.set(storyRef, {
          'patronagePool': FieldValue.increment(coinAmount),
          'patronCount': FieldValue.increment(1),
        }, SetOptions(merge: true));

        return true;
      });
    } catch (e) {
      debugPrint("BecomePatron error: $e");
      return false;
    }
  }
}
