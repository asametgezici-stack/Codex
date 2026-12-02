import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'firestore_helper.dart';

/// Kullanıcı profillerini Firebase Auth bilgileriyle senkronize eden ve
/// "User_xxx" kalan bozuk profilleri onaran servis.
///
/// Google, Apple ve Email ile kayıt olan tüm kullanıcıların isim,
/// kullanıcı adı, profil fotoğrafı ve email bilgilerini Firestore'a
/// doğru şekilde yazar.
class UserRepairService {
  static final UserRepairService instance = UserRepairService._internal();
  UserRepairService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static final Set<String> _repairedUidsThisSession = {};

  /// Mevcut giriş yapmış kullanıcının profilini Firebase Auth ile senkronize eder.
  /// Her oturumda (veya kullanıcı değişiminde) en fazla bir kez çalışır.
  Future<void> repairCurrentUserProfile({bool force = false}) async {
    final user = _auth.currentUser;
    if (user == null) return;
    if (!force && _repairedUidsThisSession.contains(user.uid)) {
      return;
    }

    try {
      final docRef = _firestore.collection('users').doc(user.uid);
      final doc = await docRef.get().timeout(const Duration(seconds: 8));

      if (!doc.exists) {
        debugPrint('⚠️ [UserRepairService] User doc not found: ${user.uid}');
        return;
      }
      _repairedUidsThisSession.add(user.uid);

      final data = doc.data() ?? {};
      final updates = <String, dynamic>{};

      // ─── 1. İSİM KONTROLÜ ───
      final currentName = (data['name'] as String?)?.trim() ?? '';
      final bool hasInvalidName = currentName.isEmpty ||
          currentName.toLowerCase() == 'user' ||
          currentName.startsWith('User_') ||
          currentName.startsWith('user_') ||
          currentName == 'Okur' ||
          RegExp(r'^User_[A-Za-z0-9]{4,}$').hasMatch(currentName);

      if (hasInvalidName) {
        // Firebase Auth'tan gerçek ismi al
        String resolvedName = '';

        // a) Firebase Auth displayName
        if (user.displayName != null && user.displayName!.trim().isNotEmpty) {
          final authName = user.displayName!.trim();
          if (!authName.startsWith('User_') &&
              !authName.startsWith('user_') &&
              authName.toLowerCase() != 'user') {
            resolvedName = authName;
          }
        }

        // b) Provider-specific displayName (Google/Apple)
        if (resolvedName.isEmpty) {
          for (final provider in user.providerData) {
            final providerName = provider.displayName?.trim() ?? '';
            if (providerName.isNotEmpty &&
                !providerName.startsWith('User_') &&
                !providerName.startsWith('user_') &&
                providerName.toLowerCase() != 'user') {
              resolvedName = providerName;
              break;
            }
          }
        }

        // c) Email'den türet
        if (resolvedName.isEmpty && user.email != null && user.email!.isNotEmpty) {
          final emailName = user.email!.split('@').first;
          if (emailName.isNotEmpty) {
            // emailName'i düzgün formata çevir (örn: "john.doe" -> "John Doe")
            resolvedName = _formatEmailName(emailName);
          }
        }

        // d) Firestore'daki email'den türet
        if (resolvedName.isEmpty) {
          final firestoreEmail = (data['email'] as String?)?.trim() ?? '';
          if (firestoreEmail.isNotEmpty) {
            resolvedName = _formatEmailName(firestoreEmail.split('@').first);
          }
        }

        if (resolvedName.isNotEmpty) {
          updates['name'] = resolvedName;
          updates['name_lowercase'] = resolvedName.toLowerCase();
          updates['keywords'] = FirestoreHelper.generateKeywords(resolvedName);
          debugPrint('✅ [UserRepairService] Name repaired: "$currentName" → "$resolvedName"');
        }
      }

      // ─── 2. KULLANICI ADI KONTROLÜ ───
      final currentUsername = (data['username'] as String?)?.trim() ?? '';
      if (currentUsername.isEmpty ||
          currentUsername == '@new_user' ||
          currentUsername == '@okur' ||
          currentUsername.contains('user_')) {
        String newUsername = '';
        if (user.email != null && user.email!.isNotEmpty) {
          newUsername = '@${user.email!.split('@').first.toLowerCase()}';
        } else if (updates.containsKey('name')) {
          newUsername = '@${(updates['name'] as String).toLowerCase().replaceAll(' ', '')}';
        }
        if (newUsername.isNotEmpty && newUsername != '@') {
          updates['username'] = newUsername;
        }
      }

      // ─── 3. PROFİL FOTOĞRAFI KONTROLÜ ───
      final currentPhoto = (data['profilePic'] as String?)?.trim() ?? '';
      final bool hasInvalidPhoto = currentPhoto.isEmpty ||
          currentPhoto.contains('picsum.photos') ||
          currentPhoto == 'https://picsum.photos/150';

      if (hasInvalidPhoto) {
        String photoUrl = '';

        // Firebase Auth photoURL
        if (user.photoURL != null && user.photoURL!.isNotEmpty) {
          photoUrl = user.photoURL!;
        }

        // Provider-specific photo
        if (photoUrl.isEmpty) {
          for (final provider in user.providerData) {
            if (provider.photoURL != null && provider.photoURL!.isNotEmpty) {
              photoUrl = provider.photoURL!;
              break;
            }
          }
        }

        if (photoUrl.isNotEmpty) {
          updates['profilePic'] = photoUrl;
        }
      }

      // ─── 4. EMAIL & BIRTHDATE MİGRASYONU (private/account altına taşınır) ───
      final privateUpdates = <String, dynamic>{};
      final resolvedPrivateEmail =
          (user.email != null && user.email!.isNotEmpty)
              ? user.email!
              : ((data['email'] as String?)?.trim() ?? '');
      if (resolvedPrivateEmail.isNotEmpty) {
        privateUpdates['email'] = resolvedPrivateEmail;
      }
      if (data['birthDate'] != null &&
          data['birthDate'].toString().trim().isNotEmpty) {
        privateUpdates['birthDate'] = data['birthDate'].toString().trim();
      }
      if (privateUpdates.isNotEmpty) {
        try {
          await docRef.collection('private').doc('account').set(
                privateUpdates,
                SetOptions(merge: true),
              );
          if (data.containsKey('email')) {
            updates['email'] = FieldValue.delete();
          }
          if (data.containsKey('birthDate')) {
            updates['birthDate'] = FieldValue.delete();
          }
        } catch (_) {}
      }
      if (data['followerCount'] == null) {
        updates['followerCount'] = 0;
      }

      // ─── 5. GÜNCELLE ───
      if (updates.isNotEmpty) {
        await docRef.set(updates, SetOptions(merge: true));
        debugPrint('✅ [UserRepairService] Profile repaired for ${user.uid}: ${updates.keys.join(', ')}');
      }
    } catch (e) {
      debugPrint('⚠️ [UserRepairService] Error repairing current user: $e');
    }
  }

  /// Admin panelinden çalıştırılabilen toplu kullanıcı profil ve kayıt sırası (Öncü rozeti) onarımı.
  /// Firestore'daki TÜM kullanıcıları kronolojik olarak tarar, bozuk profilleri ve kayıt sıralarını düzeltir.
  /// 1 ile 1000 arasındaki kullanıcılara Öncü rozeti verir, 1000 sonrasına vermez.
  /// Admin panelinden çalıştırılabilen toplu kullanıcı profil ve kayıt sırası (Öncü rozeti) onarımı.
  /// Firestore'daki TÜM kullanıcıları kronolojik olarak tarar, bozuk profilleri ve kayıt sıralarını düzeltir.
  /// 1 ile 1000 arasındaki kullanıcılara Öncü rozeti verir, 1000 sonrasına vermez.
  Future<int> repairAllUserProfiles({
    Function(int current, int total)? onProgress,
  }) async {
    try {
      final usersSnap = await _firestore.collection('users').get();
      final storiesSnap = await _firestore.collection('stories').get();
      final docs = usersSnap.docs.toList();
      final totalUsers = docs.length;
      int repairedCount = 0;
      WriteBatch batch = _firestore.batch();
      int opCount = 0;

      debugPrint('🔧 [UserRepairService] Starting bulk repair & chronological joinIndex ranking for $totalUsers users...');

      // ─── 1. YAZAR EN ESKİ HİKAYE TARİHLERİNİ TOPLA ───
      final Map<String, DateTime> authorEarliestStoryMap = {};
      for (var sDoc in storiesSnap.docs) {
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

      // ─── 2. HER KULLANICI İÇİN EN ESKİ GERÇEK TARİHİ HESAPLA ───
      final Map<String, DateTime> userDates = {};
      for (var doc in docs) {
        userDates[doc.id] = _extractRegistrationDate(
          doc.data(),
          doc.id,
          earliestStoryDate: authorEarliestStoryMap[doc.id],
        );
      }

      // ─── 3. SABİTLENMİŞ VE SERBEST KULLANICILARI AYIR ───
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

      // ─── 4. KRONOLOJİK SIRALAMA (En eskiden en yeniye) ───
      unpinnedDocs.sort((a, b) {
        final dateA = userDates[a.id]!;
        final dateB = userDates[b.id]!;
        final cmp = dateA.compareTo(dateB);
        if (cmp != 0) return cmp;
        return a.id.compareTo(b.id);
      });

      // ─── 5. PROFİLLERİ ONAR VE SIRALARI ATAYIN ───
      int unpinnedIdx = 0;
      int currentRank = 1;

      // Sabitlenmiş kullanıcıların profil onarımı
      for (var entry in pinnedSlots.entries) {
        final doc = entry.value;
        final data = doc.data() as Map<String, dynamic>;
        final date = userDates[doc.id]!;
        final updates = _buildProfileRepairs(doc.id, data, entry.key, date);
        updates['joinIndexPinned'] = true;
        updates['pinnedJoinIndex'] = entry.key;

        batch.set(doc.reference, updates, SetOptions(merge: true));
        opCount++;
        repairedCount++;
      }

      while (unpinnedIdx < unpinnedDocs.length) {
        if (pinnedSlots.containsKey(currentRank)) {
          currentRank++;
          continue;
        }

        final doc = unpinnedDocs[unpinnedIdx];
        final data = doc.data() as Map<String, dynamic>;
        final date = userDates[doc.id]!;
        final updates = _buildProfileRepairs(doc.id, data, currentRank, date);

        batch.set(doc.reference, updates, SetOptions(merge: true));
        opCount++;
        repairedCount++;
        unpinnedIdx++;
        currentRank++;

        if (opCount >= 400) {
          await batch.commit();
          batch = _firestore.batch();
          opCount = 0;
        }

        if (onProgress != null && unpinnedIdx % 25 == 0) {
          onProgress(unpinnedIdx, totalUsers);
        }
      }

      if (opCount > 0) {
        await batch.commit();
      }

      // ─── SAYAÇLARI GÜNCELLE ───
      await _firestore.collection('app_config').doc('counters').set({
        'totalUsers': totalUsers,
        'lastUpdated': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      debugPrint('✅ [UserRepairService] Bulk repair complete: $repairedCount / $totalUsers users updated.');
      return repairedCount;
    } catch (e) {
      debugPrint('❌ [UserRepairService] Bulk repair error: $e');
      rethrow;
    }
  }

  Map<String, dynamic> _buildProfileRepairs(
    String docId,
    Map<String, dynamic> data,
    int correctJoinIndex,
    DateTime regDate,
  ) {
    final updates = <String, dynamic>{};

    final currentName = (data['name'] as String?)?.trim() ?? '';
    final currentUsername = (data['username'] as String?)?.trim() ?? '';
    final currentEmail = (data['email'] as String?)?.trim() ?? '';

    // 1. Sıralama ve Tarih
    updates['joinIndex'] = correctJoinIndex;
    updates['joinedAt'] = Timestamp.fromDate(regDate);
    updates['createdAt'] = Timestamp.fromDate(regDate);

    // 2. İsim Onarımı
    final bool needsNameRepair = currentName.isEmpty ||
        currentName.toLowerCase() == 'user' ||
        currentName.startsWith('User_') ||
        currentName.startsWith('user_') ||
        currentName == 'Okur' ||
        RegExp(r'^User_[A-Za-z0-9]{4,}$').hasMatch(currentName);

    if (needsNameRepair) {
      String resolvedName = '';
      if (currentEmail.isNotEmpty) {
        resolvedName = _formatEmailName(currentEmail.split('@').first);
      } else if (currentUsername.isNotEmpty &&
          currentUsername != '@new_user' &&
          currentUsername != '@okur' &&
          !currentUsername.contains('user_')) {
        String derived = currentUsername.replaceAll('@', '');
        if (derived.isNotEmpty) {
          resolvedName = derived[0].toUpperCase() + derived.substring(1);
        }
      } else {
        final displayName = (data['displayName'] as String?)?.trim() ?? '';
        if (displayName.isNotEmpty &&
            !displayName.startsWith('User_') &&
            displayName.toLowerCase() != 'user') {
          resolvedName = displayName;
        }
      }

      if (resolvedName.isNotEmpty) {
        updates['name'] = resolvedName;
        updates['name_lowercase'] = resolvedName.toLowerCase();
        updates['keywords'] = FirestoreHelper.generateKeywords(resolvedName);
      }
    }

    // 3. Kullanıcı Adı Onarımı
    if (currentUsername.isEmpty ||
        currentUsername == '@new_user' ||
        currentUsername == '@okur' ||
        currentUsername.contains('user_')) {
      if (currentEmail.isNotEmpty) {
        updates['username'] = '@${currentEmail.split('@').first.toLowerCase()}';
      } else {
        updates['username'] = '@okur${docId.substring(0, 4)}';
      }
    }

    // 4. Profil Fotoğrafı Onarımı
    final currentPhoto = (data['profilePic'] as String?)?.trim() ?? '';
    if (currentPhoto.contains('picsum.photos') || currentPhoto.isEmpty) {
      final photoUrl = (data['photoURL'] as String?)?.trim() ??
          (data['photoUrl'] as String?)?.trim() ??
          '';
      if (photoUrl.isNotEmpty && !photoUrl.contains('picsum.photos')) {
        updates['profilePic'] = photoUrl;
      }
    }

    // 5. İstatistikler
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

    // 6. Profil Kurulumu Bayrağı
    if (data['isProfileSetupDone'] != true) {
      updates['isProfileSetupDone'] = true;
    }

    return updates;
  }

  DateTime _extractRegistrationDate(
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

    // 1. Doğrudan alanları tara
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

    // 3. Yazarın ilk hikaye tarihi
    if (earliestStoryDate != null) {
      addCandidate(earliestStoryDate);
    }

    // 4. En eski (minimum) tarihi seç
    if (candidates.isNotEmpty) {
      candidates.sort();
      return candidates.first;
    }

    return DateTime(2025, 1, 1);
  }

  /// Email adresinin kullanıcı kısmını insan-okunabilir bir isme çevirir.
  /// Örnek: "john.doe" → "John Doe", "jane_smith123" → "Jane Smith"
  String _formatEmailName(String emailPart) {
    if (emailPart.isEmpty) return '';

    // Rakamları sondaki kısımdan temizle
    String cleaned = emailPart.replaceAll(RegExp(r'\d+$'), '');
    if (cleaned.isEmpty) cleaned = emailPart;

    // Ayırıcıları boşluğa çevir
    cleaned = cleaned.replaceAll(RegExp(r'[._\-+]'), ' ');

    // Her kelimenin baş harfini büyüt
    final words = cleaned.trim().split(RegExp(r'\s+'));
    final formatted = words
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
        .join(' ');

    return formatted.isNotEmpty ? formatted : emailPart;
  }
}
