import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'app_config_service.dart';
import 'package:flutter/material.dart'; // Color sınıfı için

class AdminService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Sistem onarımı yapar ve sonuçları döndürür.
  /// UYARI: Bu işlem N+1 Firestore okuması yapar. Büyük kullanıcı tabanlarında
  /// istemci tarafında değil Cloud Function olarak veya sayfalama ile çalıştırılmalıdır.
  Future<Map<String, int>> comprehensiveSystemRepair() async {
    // 1. Tüm Gerçek Kullanıcıları ve Eserleri Al
    final usersSnap = await _firestore.collection('users').get();
    final storiesSnap = await _firestore.collection('stories').get();

    final Set<String> validUserIds = usersSnap.docs
        .map((doc) => doc.id)
        .toSet();

    final Set<String> validStoryIds =
        storiesSnap.docs.map((doc) => doc.id).toSet();

    int deletedRefs = 0;
    int fixedUsers = 0;

    // 2. Gerçek Kullanıcıların Verilerini Onar (Stats Aggregation)
    for (String userId in validUserIds) {
      final userRef = _firestore.collection('users').doc(userId);

      // A. Takipçileri temizle ve say
      final followersSnap = await userRef.collection('followers').get();
      int realFollowerCount = 0;
      for (var fDoc in followersSnap.docs) {
        if (!validUserIds.contains(fDoc.id)) {
          await fDoc.reference.delete();
          deletedRefs++;
        } else {
          realFollowerCount++;
        }
      }

      // B. Takip edilenleri temizle ve say
      final followingSnap = await userRef.collection('following').get();
      int realFollowingCount = 0;
      for (var fDoc in followingSnap.docs) {
        if (!validUserIds.contains(fDoc.id)) {
          await fDoc.reference.delete();
          deletedRefs++;
        } else {
          realFollowingCount++;
        }
      }

      // C. Hikaye bazlı istatistikleri topla (Aggregation)
      final userStoriesSnap = await _firestore
          .collection('stories')
          .where('authorId', isEqualTo: userId)
          .where('isPublished', isEqualTo: true)
          .get();

      int totalViews = 0;
      int totalChapters = 0;
      int worksCount = userStoriesSnap.docs.length;

      for (var sDoc in userStoriesSnap.docs) {
        final sData = sDoc.data();
        final sStats = sData['stats'] as Map<String, dynamic>? ?? {};
        totalViews += (sStats['views'] as num? ?? 0).toInt();
        totalChapters += (sStats['chapters'] as num? ?? 0).toInt();
      }

      await userRef.update({
        'followerCount': realFollowerCount,
        'stats.followers': realFollowerCount,
        'stats.following': realFollowingCount,
        'stats.works': worksCount,
        'stats.views': totalViews,
        'stats.chapters': totalChapters,
      });
      fixedUsers++;
    }

    // 4. Sahibi Olmayan Hikayeleri ve Tartışmaları Temizle
    final discussionsSnap = await _firestore.collection('discussions').get();
    for (var doc in storiesSnap.docs) {
      final data = doc.data();
      if (!validUserIds.contains(data['authorId'])) {
        await doc.reference.delete();
        deletedRefs++;
      }
    }
    for (var doc in discussionsSnap.docs) {
      final data = doc.data();
      if (!validUserIds.contains(data['authorId'])) {
        await doc.reference.delete();
        deletedRefs++;
      }
    }

    // 5. Okuma Listelerindeki Silinmiş Kitapları Temizle
    final readingListsSnap = await _firestore.collection('reading_lists').get();
    for (var doc in readingListsSnap.docs) {
      final data = doc.data();
      List<dynamic> storyIds = data['storyIds'] ?? [];
      List<String> filteredIds = storyIds
          .where((id) => validStoryIds.contains(id))
          .cast<String>()
          .toList();

      if (!validUserIds.contains(data['creatorId'])) {
        await doc.reference.delete();
        deletedRefs++;
      } else if (storyIds.length != filteredIds.length) {
        await doc.reference.update({'storyIds': filteredIds});
      }
    }

    // 6. Eksik / 'User' kalan profilleri onar ve kayıt sıralarını güncelle
    final repairedProfiles = await repairAllMissingUserProfiles();
    await createJoinIndexes();

    return {'fixedUsers': fixedUsers + repairedProfiles, 'deletedRefs': deletedRefs};
  }

  Future<void> deleteUser(String userId) async {
    final currentAuthUid = _auth.currentUser?.uid;
    if (userId == currentAuthUid) {
      throw Exception('Kendi yönetici hesabınızı silemezsiniz.');
    }
    // Cloud Functions (onUserDelete) diğer temizlikleri yapacaktır.
    await _firestore.collection('users').doc(userId).delete();
    await _firestore.collection('user_stats').doc(userId).delete();
  }

  /// Kullanıcının Firestore belgesindeki TÜM olası tarih alanlarını (createdAt, created_at, joinedAt, registeredAt,
  /// stats içindeki tarihler vb.) ve opsiyonel olarak yazarın yayınladığı en eski hikaye tarihini tarar,
  /// en eski (en erken / minimum) geçerli tarihi döndürür.
  DateTime _extractUserRegistrationDate(
    Map<String, dynamic> data,
    String docId, {
    DateTime? earliestStoryDate,
  }) {
    final List<DateTime> candidates = [];

    void addCandidate(dynamic val) {
      if (val == null) return;
      if (val is Timestamp) {
        final d = val.toDate();
        if (d.year >= 2020 && d.isBefore(DateTime.now().add(const Duration(days: 2)))) {
          candidates.add(d);
        }
      } else if (val is int) {
        DateTime d;
        if (val > 1000000000000) {
          d = DateTime.fromMillisecondsSinceEpoch(val);
        } else if (val > 1000000000) {
          d = DateTime.fromMillisecondsSinceEpoch(val * 1000);
        } else {
          return;
        }
        if (d.year >= 2020 && d.isBefore(DateTime.now().add(const Duration(days: 2)))) {
          candidates.add(d);
        }
      } else if (val is num) {
        addCandidate(val.toInt());
      } else if (val is String) {
        final parsed = DateTime.tryParse(val);
        if (parsed != null && parsed.year >= 2020 && parsed.isBefore(DateTime.now().add(const Duration(days: 2)))) {
          candidates.add(parsed);
        } else {
          final intVal = int.tryParse(val);
          if (intVal != null) addCandidate(intVal);
        }
      }
    }

    // 1. Kullanıcı belgesindeki direkt tarih alanlarını tara
    final dateKeys = [
      'createdAt', 'created_at',
      'registeredAt', 'registered_at',
      'registrationDate', 'registration_date',
      'signupDate', 'signup_date',
      'dateJoined', 'date_joined',
      'timestamp',
      'joinedAt', 'joined_at',
      'creationTime', 'creation_time',
    ];

    for (final key in dateKeys) {
      if (data.containsKey(key)) {
        addCandidate(data[key]);
      }
    }

    // 2. İstatistikler altındaki tarihleri tara
    if (data['stats'] is Map) {
      final stats = data['stats'] as Map;
      final statsKeys = ['createdAt', 'created_at', 'joinedAt', 'joined_at', 'last_active_date', 'lastLogin'];
      for (final key in statsKeys) {
        addCandidate(stats[key]);
      }
    }

    // 3. Yazarın yayınladığı en eski hikaye tarihi (hikayeden önce kayıtlı olmalıdır)
    if (earliestStoryDate != null) {
      addCandidate(earliestStoryDate);
    }

    // 4. En eski (minimum) tarihi seç
    if (candidates.isNotEmpty) {
      candidates.sort();
      return candidates.first;
    }

    // 5. Fallback
    return DateTime(2025, 1, 1);
  }

  /// Belirli bir kullanıcının Öncü kayıt sırasını (joinIndex) manuel olarak günceller ve sabitler.
  Future<void> updateUserJoinIndex(String userId, int newIndex, {bool isPinned = true}) async {
    final userRef = _firestore.collection('users').doc(userId);
    await userRef.set({
      'joinIndex': newIndex,
      'joinIndexPinned': isPinned,
      'pinnedJoinIndex': isPinned ? newIndex : null,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    debugPrint("✅ [AdminService] Kullanıcı $userId için joinIndex=$newIndex (Sabitlendi: $isPinned)");
  }

  /// Tüm kullanıcıları gerçek ve en eski kayıt tarihlerine göre kronolojik olarak sıralar.
  /// Sabitlenmiş (pinned) kullanıcıların sıralarını korur, diğer kullanıcıları açık slotlara dağıtır.
  Future<int> createJoinIndexes() async {
    final usersSnapshot = await _firestore.collection('users').get();
    final storiesSnapshot = await _firestore.collection('stories').get();

    // 1. Yazar bazlı en erken hikaye tarihlerini eşle
    final Map<String, DateTime> authorEarliestStoryMap = {};
    for (var sDoc in storiesSnapshot.docs) {
      final sData = sDoc.data();
      final authorId = sData['authorId']?.toString();
      if (authorId == null || authorId.isEmpty) continue;

      DateTime? sDate;
      final pub = sData['publishedDate'] ?? sData['createdAt'];
      if (pub is Timestamp) {
        sDate = pub.toDate();
      } else if (pub is int) {
        sDate = DateTime.fromMillisecondsSinceEpoch(pub > 1000000000000 ? pub : pub * 1000);
      }

      if (sDate != null && sDate.year >= 2020) {
        if (!authorEarliestStoryMap.containsKey(authorId) || sDate.isBefore(authorEarliestStoryMap[authorId]!)) {
          authorEarliestStoryMap[authorId] = sDate;
        }
      }
    }

    final docs = usersSnapshot.docs.toList();
    
    // 2. Her kullanıcı için en eski gerçek tarihi hesapla
    final Map<String, DateTime> userDates = {};
    for (var doc in docs) {
      userDates[doc.id] = _extractUserRegistrationDate(
        doc.data(),
        doc.id,
        earliestStoryDate: authorEarliestStoryMap[doc.id],
      );
    }

    // 3. Sabitlenmiş (pinned) ve serbest kullanıcıları ayır
    final Map<int, DocumentSnapshot> pinnedSlots = {};
    final List<DocumentSnapshot> unpinnedDocs = [];

    for (var doc in docs) {
      final data = doc.data();
      final isPinned = data['joinIndexPinned'] == true;
      final dynamic rawPinned = data['pinnedJoinIndex'] ?? (isPinned ? data['joinIndex'] : null);
      int? pinnedIndex;
      if (rawPinned is int && rawPinned > 0) {
        pinnedIndex = rawPinned;
      } else if (rawPinned is num && rawPinned > 0) {
        pinnedIndex = rawPinned.toInt();
      }

      if (pinnedIndex != null && pinnedIndex > 0) {
        pinnedSlots[pinnedIndex] = doc;
      } else {
        unpinnedDocs.add(doc);
      }
    }

    // 4. Serbest kullanıcıları en eski tarihten en yeniye sırala
    unpinnedDocs.sort((a, b) {
      final aDate = userDates[a.id]!;
      final bDate = userDates[b.id]!;
      final cmp = aDate.compareTo(bDate);
      if (cmp != 0) return cmp;
      return a.id.compareTo(b.id);
    });

    // 5. Sıraları 1'den N'e kadar dağıt
    WriteBatch batch = _firestore.batch();
    int opCount = 0;
    int unpinnedIdx = 0;
    int currentRank = 1;

    // Sabitlenmiş kullanıcıları da güncelleme listesine ekle
    for (var entry in pinnedSlots.entries) {
      final doc = entry.value;
      final date = userDates[doc.id]!;
      batch.set(doc.reference, {
        'joinIndex': entry.key,
        'joinIndexPinned': true,
        'pinnedJoinIndex': entry.key,
        'joinedAt': Timestamp.fromDate(date),
        'createdAt': Timestamp.fromDate(date),
      }, SetOptions(merge: true));
      opCount++;
    }

    while (unpinnedIdx < unpinnedDocs.length) {
      // Eğer bu slot sabitlenmiş bir kullanıcıya aitse, atla
      if (pinnedSlots.containsKey(currentRank)) {
        currentRank++;
        continue;
      }

      final doc = unpinnedDocs[unpinnedIdx];
      final date = userDates[doc.id]!;

      final updates = <String, dynamic>{
        'joinIndex': currentRank,
        'joinedAt': Timestamp.fromDate(date),
        'createdAt': Timestamp.fromDate(date),
      };

      batch.set(doc.reference, updates, SetOptions(merge: true));
      opCount++;
      unpinnedIdx++;
      currentRank++;

      if (opCount >= 400) {
        await batch.commit();
        batch = _firestore.batch();
        opCount = 0;
      }
    }
    if (opCount > 0) await batch.commit();

    await _firestore
        .collection('app_config')
        .doc('counters')
        .set({
          'totalUsers': docs.length,
          'lastUpdated': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

    debugPrint("✅ [AdminService] createJoinIndexes: ${docs.length} kullanıcı akıllı kronolojik sıralandı. (${pinnedSlots.length} sabitlenmiş)");
    return docs.length;
  }

  /// 1000. kullanıcıdan sonra veya herhangi bir aşamada adı/kullanıcı adı/istatistikleri eksik kalan
  /// profilleri onarır ve 'User' kalmasını engeller.
  Future<int> repairAllMissingUserProfiles() async {
    final snapshot = await _firestore.collection('users').get();
    int repairedCount = 0;
    WriteBatch batch = _firestore.batch();
    int opCount = 0;

    for (int i = 0; i < snapshot.docs.length; i++) {
      final doc = snapshot.docs[i];
      final data = doc.data();
      final updates = <String, dynamic>{};

      final currentName = data['name']?.toString().trim();
      final currentUsername = data['username']?.toString().trim();
      final currentEmail = data['email']?.toString().trim();

      // Kullanıcı adı düzeltmesi
      String effectiveUsername = currentUsername ?? '';
      if (effectiveUsername.isEmpty || effectiveUsername == '@new_user' || effectiveUsername == '@okur' || effectiveUsername.contains('user_')) {
        if (currentEmail != null && currentEmail.isNotEmpty) {
          effectiveUsername = '@${currentEmail.split('@').first.toLowerCase()}';
        } else {
          effectiveUsername = '@okur${doc.id.substring(0, 4)}';
        }
        updates['username'] = effectiveUsername;
      }

      // İsim düzeltmesi ('User', 'user_xxx' veya boşsa email/username'den türet)
      if (currentName == null ||
          currentName.isEmpty ||
          currentName.toLowerCase() == 'user' ||
          currentName.startsWith('user_') ||
          currentName == 'Okur') {
        // Önce email'den türet
        if (currentEmail != null && currentEmail.isNotEmpty) {
          String emailName = currentEmail.split('@').first;
          if (emailName.isNotEmpty) {
            updates['name'] = emailName[0].toUpperCase() + emailName.substring(1);
            updates['name_lowercase'] = emailName.toLowerCase();
          }
        } else {
          String derived = effectiveUsername.replaceAll('@', '');
          if (derived.isNotEmpty) {
            updates['name'] = derived[0].toUpperCase() + derived.substring(1);
            updates['name_lowercase'] = derived.toLowerCase();
          } else {
            updates['name'] = 'Okur';
            updates['name_lowercase'] = 'okur';
          }
        }
      }

      // İstatistikler eksikse varsayılan 0 ata
      if (data['stats'] == null) {
        updates['stats'] = {
          'followers': data['followerCount'] ?? 0,
          'following': 0,
          'works': 0,
          'words': 0,
          'books': 0,
          'chapters': 0,
          'ratings': 0,
          'comments': 0,
          'valid_chapters': 0,
          'streak': 0,
          'library_count': 0,
          'written_words': 0,
        };
      }

      // Biyografi eksikse
      if (data['bio'] == null || data['bio'].toString().isEmpty) {
        updates['bio'] = 'Codex Okuru';
      }

      // joinIndex eksikse
      if (data['joinIndex'] == null) {
        updates['joinIndex'] = i + 1;
      }

      // Profil kurulumu tamamlandı bayrağı
      if (data['isProfileSetupDone'] != true) {
        updates['isProfileSetupDone'] = true;
      }

      if (updates.isNotEmpty) {
        batch.set(doc.reference, updates, SetOptions(merge: true));
        opCount++;
        repairedCount++;

        if (opCount >= 400) {
          await batch.commit();
          batch = _firestore.batch();
          opCount = 0;
        }
      }
    }

    if (opCount > 0) {
      await batch.commit();
    }

    return repairedCount;
  }

  Future<int> _dispatchBulkSystemNotification(
    Map<String, dynamic> payload,
  ) async {
    final result = await FirebaseFunctions.instance
        .httpsCallable('sendBulkSystemNotification')
        .call(payload);
    final data = result.data as Map?;
    return (data?['sent'] as num?)?.toInt() ?? 0;
  }

  Future<int> sendSystemNotification({
    List<String>? targetUserIds,
    required String title,
    required String message,
  }) async {
    return _dispatchBulkSystemNotification({
      if (targetUserIds != null && targetUserIds.isNotEmpty)
        'targetUserIds': targetUserIds,
      'title': title,
      'message': message,
    });
  }

  Future<int> sendSystemNotificationByLanguage({
    required String language,
    required String title,
    required String message,
  }) async {
    return _dispatchBulkSystemNotification({
      'language': language,
      'title': title,
      'message': message,
    });
  }

  Future<int> sendMultiLanguageNotification({
    required Map<String, String> titles,
    required Map<String, String> messages,
    String defaultLanguage = 'tr',
  }) async {
    return _dispatchBulkSystemNotification({
      'titles': titles,
      'messages': messages,
      'defaultLanguage': defaultLanguage,
    });
  }


  Future<void> cleanupInvalidFeaturedStories(String language, List<String> currentIds) async {
    List<String> idsToProcess = currentIds;
    List<String> validIds = [];

    if (idsToProcess.isEmpty) {
      final snap =
          await _firestore.collection('app_config').doc('featured').get();
      idsToProcess =
          (snap.data()?[language] as List<dynamic>?)?.cast<String>() ?? [];
    }
    for (String id in idsToProcess) {
      if (id.trim().isEmpty) continue;
      final doc = await _firestore.collection('stories').doc(id).get();
      if (doc.exists && doc.data()?['title'] != null) validIds.add(id);
    }
    await _firestore.collection('app_config').doc('featured').set(
        {language: validIds, 'updatedAt': FieldValue.serverTimestamp()},
        SetOptions(merge: true));
  }

  Future<void> uploadLogo(dynamic file) async {
    String fileName =
        "app_assets/logo_${DateTime.now().millisecondsSinceEpoch}.jpg";
    final ref = _storage.ref().child(fileName);
    
    if (kIsWeb) {
      final bytes = await (file as XFile).readAsBytes();
      await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    } else {
      await ref.putFile(file as File);
    }
    String downloadUrl = await ref.getDownloadURL();
    await _firestore
        .collection('app_config')
        .doc('general')
        .set({'logoUrl': downloadUrl}, SetOptions(merge: true));
  }

  Future<void> resetLogo() async {
    await _firestore
        .collection('app_config')
        .doc('general')
        .set({'logoUrl': null}, SetOptions(merge: true));
  }

  Future<void> approveWithdrawal(
      String requestId, String userId, double amountTL) async {
    if (amountTL <= 0 || userId.trim().isEmpty) {
      throw Exception("Geçersiz ödeme talebi.");
    }
    int coinAmount = (amountTL / 0.5).round();
    await _firestore.runTransaction((transaction) async {
      DocumentReference requestRef =
          _firestore.collection('withdrawal_requests').doc(requestId);
      DocumentSnapshot reqSnapshot = await transaction.get(requestRef);
      if (!reqSnapshot.exists) throw Exception("Talep bulunamadı!");
      if (reqSnapshot.get('status') != 'pending') return;

      DocumentReference userRef = _firestore.collection('users').doc(userId);
      DocumentSnapshot userSnapshot = await transaction.get(userRef);
      if (!userSnapshot.exists) throw Exception("Kullanıcı yok!");
      int currentCoins =
          ((userSnapshot.data() as Map<String, dynamic>?)?['codexCoins'] as num?)
                  ?.toInt() ??
              0;
      if (currentCoins < coinAmount) {
        throw Exception("Yetersiz coin bakiyesi ($currentCoins < $coinAmount)");
      }
      transaction.update(userRef, {'codexCoins': currentCoins - coinAmount});
      transaction.update(requestRef,
          {'status': 'paid', 'processedAt': FieldValue.serverTimestamp()});
    });
  }

  Future<void> rejectWithdrawal(String id) async {
    await _firestore
        .collection('withdrawal_requests')
        .doc(id)
        .update({'status': 'rejected'});
  }

  Future<void> approveVerification(String userId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .update({'isVerified': true, 'verificationRequested': false});
  }

  Future<void> approveWriterSubscription(String userId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .update({'isSubscribedAuthor': true, 'subscriptionRequested': false});
  }

  Future<void> rejectWriterSubscription(String userId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .update({'subscriptionRequested': false});
  }

  Future<bool> toggleFeaturedStory(
      String language, String storyId, List<dynamic> currentIds) async {
    if (storyId.trim().isEmpty) return false;

    List<String> updatedIds = currentIds
        .where((id) => id != null && id.toString().trim().isNotEmpty)
        .cast<String>()
        .toList();

    bool isAdded = false;
    if (updatedIds.contains(storyId)) {
      updatedIds.remove(storyId);
    } else {
      if (updatedIds.length >= 5) {
        throw Exception("VİTRİNE EN FAZLA 5 KİTAP KOYABİLİRSİNİZ.");
      }
      updatedIds.add(storyId);
      isAdded = true;
    }

    await _firestore.collection('app_config').doc('featured').set(
        {language: updatedIds, 'updatedAt': FieldValue.serverTimestamp()},
        SetOptions(merge: true));
    return isAdded;
  }

  Future<void> addOrUpdateCoinPackage({
    String? docId,
    required int coins,
    required double price,
    double? priceUSD,
    String? productId,
  }) async {
    final data = {
      'amount': coins,
      'price': price,
      'priceUSD': priceUSD,
      'productId': productId,
    };

    if (docId == null) {
      data['createdAt'] = FieldValue.serverTimestamp(); // Sadece yeni eklerken
      await _firestore.collection('coin_packages').add(data);
    } else {
      await _firestore.collection('coin_packages').doc(docId).update(data);
    }
  }

  Future<void> deleteCoinPackage(String docId) async {
    await _firestore.collection('coin_packages').doc(docId).delete();
  }

  Future<void> updateGeneralConfig(String key, dynamic value) async {
    await _firestore
        .collection('app_config')
        .doc('general')
        .set({key: value}, SetOptions(merge: true));
  }

  Future<void> updateColorConfig(String key, Color color) async {
    await updateGeneralConfig(key, AppConfig.colorToHex(color));
  }
}
