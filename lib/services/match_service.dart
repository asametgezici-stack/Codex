import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'dart:math' as math;
import 'package:codex_app/gen_l10n/app_localizations.dart';

class MatchService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<Map<String, dynamic>?> getCurrentUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    return doc.data();
  }

  Future<void> setMatchStatus(bool isActive) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('users').doc(user.uid).update({
      'isMatchActive': isActive,
    });
  }

  Future<void> updateMatchProfile(Map<String, dynamic> profileData) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('users').doc(user.uid).set({
      'matchProfile': profileData,
      'isMatchActive': true, // Auto-activate on profile save
    }, SetOptions(merge: true));
  }

  Future<void> resetSwipes() async {
    final currentUserId = _auth.currentUser?.uid;
    if (currentUserId == null) return;

    final swipesRef =
        _firestore.collection('users').doc(currentUserId).collection('swipes');

    final snapshot = await swipesRef.get();
    if (snapshot.docs.isEmpty) return;

    final batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }

  Future<void> undoSwipe() async {
    final currentUserId = _auth.currentUser?.uid;
    if (currentUserId == null) return;

    final lastSwipe = await _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('swipes')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .get();

    if (lastSwipe.docs.isNotEmpty) {
      await lastSwipe.docs.first.reference.delete();
    }
  }

  Future<List<Map<String, dynamic>>> getPotentialMatches({
    required AppLocalizations l10n,
    String? genderPreference,
    double? maxDistanceKm, // Mesafe filtresi eklendi
  }) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) return [];

    final myDoc =
        await _firestore.collection('users').doc(currentUser.uid).get();
    if (!myDoc.exists) return [];

    final myData = myDoc.data();
    if (myData is! Map<String, dynamic>) return [];

    if (myData['isMatchActive'] != true) return [];

    List<dynamic> myGenres = myData['genres'] ?? [];
    String? currentBookId = myData['currentBookId'];
    List<dynamic> myTags = myData['interestedTags'] ?? [];

    // Mevcut kullanıcının konumu
    double? myLat = myData['latitude'];
    double? myLng = myData['longitude'];

    List<String> swipedUserIds = [currentUser.uid];
    try {
      final swipedDocs = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .collection('swipes')
          .get();
      swipedUserIds.addAll(swipedDocs.docs.map((d) => d.id));
    } catch (e) {
      // İzin hatası durumunda uygulamayı çökertme, sadece logla
      debugPrint("MatchService: Swipes okuma hatası (Kuralları kontrol edin): $e");
    }

    Query query =
        _firestore.collection('users').where('isMatchActive', isEqualTo: true);

    if (genderPreference != null && genderPreference != "Herkes") {
      query = query.where('gender', isEqualTo: genderPreference);
    }

    query = query.limit(50);

    QuerySnapshot result;
    try {
      result = await query.get();
    } catch (e) {
      return []; // İzin hatası veya index eksikliğinde boş liste dönerek çökmeyi engelle
    }
    List<Map<String, dynamic>> matches = [];

    for (var doc in result.docs) {
      if (swipedUserIds.contains(doc.id)) continue;

      final userData = doc.data() as Map<String, dynamic>;
      userData['uid'] = doc.id;

      // Mesafe Hesaplama ve Filtreleme
      if (myLat != null &&
          myLng != null &&
          userData['latitude'] != null &&
          userData['longitude'] != null) {
        double distance = _calculateDistance(
            myLat, myLng, userData['latitude'], userData['longitude']);

        // Eğer mesafe sınırı varsa ve bu sınır aşılmışsa listeye ekleme
        if (maxDistanceKm != null && distance > maxDistanceKm) continue;

        userData['distance'] = "${distance.toStringAsFixed(1)} km";
      } else {
        userData['distance'] = null;
      }

      int matchScore = 0;
      String? matchReason;

      // --- MATCH PROFILE LOGIC ---
      final myMatchProfile = myData['matchProfile'] as Map<String, dynamic>?;
      final userMatchProfile = userData['matchProfile'] as Map<String, dynamic>?;

      if (myMatchProfile != null && userMatchProfile != null) {
        // 1. Favorite Book Match (High Value)
        String? myFav = myMatchProfile['favoriteBook']?.toString().toLowerCase().trim();
        String? userFav = userMatchProfile['favoriteBook']?.toString().toLowerCase().trim();
        if (myFav != null && userFav != null && myFav.isNotEmpty && myFav == userFav) {
          matchScore += 100;
          matchReason = l10n.reasonSameFavBook;
        }

        // 2. Top 10 Books Overlap
        List<dynamic> myTop = myMatchProfile['topBooks'] ?? [];
        List<dynamic> userTop = userMatchProfile['topBooks'] ?? [];
        List<String> commonBooks = [];
        for (var book in myTop) {
           String b1 = book.toString().toLowerCase().trim();
           for (var uBook in userTop) {
             if (b1 == uBook.toString().toLowerCase().trim()) {
               commonBooks.add(book.toString());
               matchScore += 50;
             }
           }
        }
        if (matchReason == null && commonBooks.isNotEmpty) {
           matchReason = l10n.reasonCommonBooks(commonBooks.take(2).join(', '));
        }

        // 3. Genres Match (Profile Based)
        List<dynamic> myGenres = myMatchProfile['genres'] ?? [];
        List<dynamic> userGenres = userMatchProfile['genres'] ?? [];
        List<String> commonProfileGenres = [];
        for (var g in myGenres) {
          if (userGenres.contains(g)) {
            matchScore += 20;
            commonProfileGenres.add(g.toString());
          }
        }
        if (matchReason == null && commonProfileGenres.isNotEmpty) {
          matchReason = l10n.reasonCommonGenres(commonProfileGenres.take(2).join(', '));
        }

      } else {
        // Fallback to Old Logic if profiles not set
        if (currentBookId != null && userData['currentBookId'] == currentBookId) {
          matchScore += 100;
          matchReason = l10n.reasonReadingSameBook;
        }

        List<dynamic> userGenres = userData['genres'] ?? [];
        List<String> commonGenres = [];
        for (var genre in myGenres) {
          if (userGenres.contains(genre)) commonGenres.add(genre.toString());
        }
        if (commonGenres.isNotEmpty) {
          matchScore += (commonGenres.length * 10);
           if (matchReason == null) {
            String genreStr = commonGenres.take(2).join(", ");
             if (commonGenres.length > 2) genreStr += " +${commonGenres.length - 2}";
            matchReason = l10n.matchScoreCommon(genreStr);
          }
        }
      }

      // Interest Tags (Always check these as supplemental)
      List<dynamic> userTags = userData['interestedTags'] ?? [];
      for (var tag in myTags) {
        if (userTags.contains(tag)) matchScore += 5;
      }

      if (matchScore == 0) {
        matchReason = l10n.reasonNewDiscovery;
      }

      userData['matchScore'] = matchScore;
      userData['matchReason'] = matchReason; // Assign calculated reason

      matches.add(userData);
    }

    // Fotoğrafları paralel olarak çekerek hızı artırıyoruz
    await Future.wait(matches.map((user) async {
      try {
        final boardSnapshot = await _firestore
            .collection('users')
            .doc(user['uid'])
            .collection('boards')
            .orderBy('uploadedAt', descending: true)
            .limit(5)
            .get();

        user['boardImages'] =
            boardSnapshot.docs.map((b) => b['imageUrl'] as String).toList();
      } catch (e) {
        user['boardImages'] = [];
      }
    }));

    matches.sort(
      (a, b) => (b['matchScore'] ?? 0).compareTo(a['matchScore'] ?? 0),
    );

    return matches;
  }

  Future<bool> swipeUser({
    required String targetUserId,
    required bool isLike,
    required String initialMessage,
    bool isSuperLike = false,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return false;
    final currentUserId = user.uid;
    final userRef = _firestore.collection('users').doc(currentUserId);

    // Transaction ile limit ve coin kontrolü
    final bool canSwipe = await _firestore.runTransaction((transaction) async {
      final userSnap = await transaction.get(userRef);
      if (!userSnap.exists) return false;

      final userData = userSnap.data();
      if (userData is! Map<String, dynamic>) return false;

      // 1. Limit Kontrolü (12 saatte 25 kaydırma)
      Map<String, dynamic> limitData =
          Map<String, dynamic>.from(userData['swipeLimit'] ?? {});
      int count = limitData['count'] ?? 0;
      Timestamp lastReset = limitData['lastReset'] ?? Timestamp.now();

      if (DateTime.now().difference(lastReset.toDate()).inHours >= 12) {
        count = 0;
        lastReset = Timestamp.now();
      }

      if (count >= 25) throw Exception("limit_reached");

      // 2. Super Like için Coin Kontrolü (2 Coin)
      if (isSuperLike) {
        int coins = userData['codexCoins'] ?? 0;
        if (coins < 2) throw Exception("insufficient_coins");
        transaction.update(userRef, {'codexCoins': FieldValue.increment(-2)});
      }

      // 3. Limit ve Swipe Kaydı
      transaction.update(userRef, {
        'swipeLimit': {'count': count + 1, 'lastReset': lastReset}
      });

      transaction.set(userRef.collection('swipes').doc(targetUserId), {
        'type': isLike ? (isSuperLike ? 'superLike' : 'like') : 'pass',
        'timestamp': FieldValue.serverTimestamp(),
      });

      return true;
    });

    if (!canSwipe || !isLike) return false;

    try {
      final targetSwipe = await _firestore
          .collection('users')
          .doc(targetUserId)
          .collection('swipes')
          .doc(currentUserId)
          .get();

      if (targetSwipe.exists &&
          (targetSwipe.data()?['type'] == 'like' ||
              targetSwipe.data()?['type'] == 'superLike')) {
        await _createMatchChat(currentUserId, targetUserId, initialMessage);
        return true;
      }
    } catch (e) {
      debugPrint("Match check error: $e");
    }

    return false;
  }

  Future<void> _createMatchChat(String user1, String user2, String initialMessage) async {
    List<String> ids = [user1, user2];
    ids.sort();
    String chatId = ids.join("_");

    try {
      final doc1 = await _firestore.collection('users').doc(user1).get();
      final doc2 = await _firestore.collection('users').doc(user2).get();
      final data1 = doc1.data();
      final data2 = doc2.data();

      if (data1 is! Map<String, dynamic> || data2 is! Map<String, dynamic>) {
        debugPrint("Chat oluşturma hatası: Kullanıcı verisi bulunamadı");
        return;
      }

      await _firestore.collection('chats').doc(chatId).set({
        'participants': [user1, user2],
        'lastMessage': initialMessage,
        'lastMessageTimestamp': FieldValue.serverTimestamp(),
        'isMatch': true,
        'userNames': {
          user1: (data1['name'] is String ? data1['name'] as String : null) ??
              "Kullanıcı",
          user2: (data2['name'] is String ? data2['name'] as String : null) ??
              "Kullanıcı",
        },
        'userImages': {
          user1: (data1['profilePic'] is String
                  ? data1['profilePic'] as String
                  : null) ??
              "https://picsum.photos/150",
          user2: (data2['profilePic'] is String
                  ? data2['profilePic'] as String
                  : null) ??
              "https://picsum.photos/150",
        },
      });

      // Sohbetin boş görünmemesi için ilk sistem mesajını ekliyoruz
      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .add({
        'senderId': 'system',
        'text': initialMessage,
        'type': 'system',
        'timestamp': FieldValue.serverTimestamp(),
        'isRead': false,
      });
    } catch (e) {
      debugPrint("Chat oluşturma hatası: $e");
    }
  }

  // Haversine Formülü ile iki koordinat arası mesafe (km)
  double _calculateDistance(
      double lat1, double lon1, double lat2, double lon2) {
    const p = 0.017453292519943295; // Math.PI / 180
    final a = 0.5 -
        math.cos((lat2 - lat1) * p) / 2 +
        math.cos(lat1 * p) *
            math.cos(lat2 * p) *
            (1 - math.cos((lon2 - lon1) * p)) /
            2;
    return 12742 * math.asin(math.sqrt(a)); // 2 * R; R = 6371 km
  }
}
